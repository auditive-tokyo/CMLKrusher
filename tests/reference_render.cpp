// Renders a scenario through camelcrusher-rebuilt's C++ DSP (ModernProcessor),
// the reference that dsp/cmlkrusher.genexpr is ported from.
//
// Input (stdin), one item per line:
//   sr <sample rate>
//   set <gen param name> <value>     applies from the next frame on
//   <left> <right>                   one input frame
// Output (stdout): "<left> <right>" per frame.
//
// Frames are processed in 64-frame blocks with the controls as they were at
// the start of the block, which matches the gen~ code latching its controls
// once per 64-frame slice. Parameter changes must fall on multiples of 64.

#include "camelcrusher_recalled/ModernProcessor.h"

#include <cstdio>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

using camelcrusher_recalled::ModernAudioBlock;
using camelcrusher_recalled::ModernPluginState;
using camelcrusher_recalled::ModernProcessor;
using camelcrusher_recalled::ModernProcessSpec;

namespace {

void setParam(ModernPluginState& state, const std::string& name, float value) {
  auto& s = state.state;
  if (name == "dist_on") s.dist_on = value;
  else if (name == "mech") s.dist_mech = value;
  else if (name == "tube") s.dist_tube = value;
  else if (name == "filter_on") s.mm_filter_on = value;
  else if (name == "cutoff") s.mm_filter_cutoff = value;
  else if (name == "res") s.mm_filter_res = value;
  else if (name == "comp_on") s.compress_on = value;
  else if (name == "comp") s.compress_amount = value;
  else if (name == "phat") s.compress_mode = value;
  else if (name == "drywet") s.master_mix = value;
  else if (name == "volume") s.master_volume = value;
  else if (name == "master_on") s.master_on = value;
  else {
    std::cerr << "unknown parameter " << name << "\n";
    std::exit(2);
  }
}

}  // namespace

int main() {
  ModernPluginState state;
  // Same defaults as the Params in dsp/cmlkrusher.genexpr.
  for (const auto& [name, value] :
       std::vector<std::pair<std::string, float>>{
           {"dist_on", 1}, {"mech", 0}, {"tube", 0}, {"filter_on", 0},
           {"cutoff", 1}, {"res", 0}, {"comp_on", 0}, {"comp", 0},
           {"phat", 0}, {"drywet", 1}, {"volume", 1}}) {
    setParam(state, name, value);
  }
  state.state.master_on = 1.0F;

  double sample_rate = 44100.0;
  ModernProcessor processor;
  bool prepared = false;
  std::vector<float> left;
  std::vector<float> right;
  std::vector<ModernPluginState> block_states;

  std::string line;
  while (std::getline(std::cin, line)) {
    std::istringstream words(line);
    std::string first;
    words >> first;
    if (first == "sr") {
      words >> sample_rate;
    } else if (first == "set") {
      std::string name;
      float value = 0;
      words >> name >> value;
      if (left.size() % 64 != 0) {
        std::cerr << "set must fall on a 64-frame boundary\n";
        return 2;
      }
      setParam(state, name, value);
    } else if (!first.empty()) {
      if (left.size() % 64 == 0) block_states.push_back(state);
      left.push_back(std::stof(first));
      float r = 0;
      words >> r;
      right.push_back(r);
    }
  }

  if (!prepared) {
    processor.prepare(ModernProcessSpec{sample_rate, 64, 2});
    prepared = true;
  }
  for (std::size_t start = 0, block = 0; start < left.size();
       start += 64, ++block) {
    const auto count = std::min<std::size_t>(64, left.size() - start);
    processor.processBlock(
        ModernAudioBlock{std::span<float>(left.data() + start, count),
                         std::span<float>(right.data() + start, count)},
        block_states[block]);
  }
  for (std::size_t i = 0; i < left.size(); ++i) {
    std::printf("%.9g %.9g\n", left[i], right[i]);
  }
  return 0;
}
