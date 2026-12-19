{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 8,
			"minor": 6,
			"revision": 4,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			100.0,
			100.0,
			960.0,
			640.0
		],
		"boxes": [
			{
				"box": {
					"id": "obj-plugin",
					"maxclass": "newobj",
					"patching_rect": [
						30.0,
						420.0,
						60.0,
						22.0
					],
					"text": "plugin~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					]
				}
			},
			{
				"box": {
					"id": "obj-gen",
					"maxclass": "newobj",
					"patching_rect": [
						30.0,
						470.0,
						400.0,
						22.0
					],
					"text": "gen~ cmlkrusher",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					]
				}
			},
			{
				"box": {
					"id": "obj-plugout",
					"maxclass": "newobj",
					"patching_rect": [
						30.0,
						520.0,
						60.0,
						22.0
					],
					"text": "plugout~",
					"numinlets": 2,
					"numoutlets": 0,
					"outlettype": []
				}
			},
			{
				"box": {
					"id": "obj-loaded",
					"maxclass": "newobj",
					"patching_rect": [
						460.0,
						220.0,
						90.0,
						22.0
					],
					"text": "live.thisdevice",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"int",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-dist_on",
					"maxclass": "live.text",
					"patching_rect": [
						33.0,
						7.0,
						44.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						33.0,
						7.0,
						44.0,
						15.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"varname": "Dist",
					"text": "Dist",
					"texton": "Dist",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Dist",
							"parameter_shortname": "Dist",
							"parameter_type": 2,
							"parameter_enum": [
								"off",
								"on"
							],
							"parameter_mmax": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-prepend-dist_on",
					"maxclass": "newobj",
					"patching_rect": [
						30.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend dist_on",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-mech",
					"maxclass": "live.dial",
					"patching_rect": [
						8.0,
						30.0,
						44.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						8.0,
						30.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"varname": "Mech",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Mech",
							"parameter_shortname": "Mech",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_unitstyle": 5,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-scale-mech",
					"maxclass": "newobj",
					"patching_rect": [
						140.0,
						300.0,
						45.0,
						22.0
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-prepend-mech",
					"maxclass": "newobj",
					"patching_rect": [
						140.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend mech",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-tube",
					"maxclass": "live.dial",
					"patching_rect": [
						58.0,
						30.0,
						44.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						58.0,
						30.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"varname": "Tube",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Tube",
							"parameter_shortname": "Tube",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_unitstyle": 5,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-scale-tube",
					"maxclass": "newobj",
					"patching_rect": [
						250.0,
						300.0,
						45.0,
						22.0
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-prepend-tube",
					"maxclass": "newobj",
					"patching_rect": [
						250.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend tube",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-filter_on",
					"maxclass": "live.text",
					"patching_rect": [
						140.0,
						7.0,
						44.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						140.0,
						7.0,
						44.0,
						15.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"varname": "Filter",
					"text": "Filter",
					"texton": "Filter",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Filter",
							"parameter_shortname": "Filter",
							"parameter_type": 2,
							"parameter_enum": [
								"off",
								"on"
							],
							"parameter_mmax": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-prepend-filter_on",
					"maxclass": "newobj",
					"patching_rect": [
						360.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend filter_on",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-cutoff",
					"maxclass": "live.dial",
					"patching_rect": [
						115.0,
						30.0,
						44.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						115.0,
						30.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"varname": "Cutoff",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Cutoff",
							"parameter_shortname": "Cutoff",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_unitstyle": 5,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								100.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-scale-cutoff",
					"maxclass": "newobj",
					"patching_rect": [
						470.0,
						300.0,
						45.0,
						22.0
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-prepend-cutoff",
					"maxclass": "newobj",
					"patching_rect": [
						470.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend cutoff",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-res",
					"maxclass": "live.dial",
					"patching_rect": [
						165.0,
						30.0,
						44.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						165.0,
						30.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"varname": "Res",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Res",
							"parameter_shortname": "Res",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_unitstyle": 5,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-scale-res",
					"maxclass": "newobj",
					"patching_rect": [
						580.0,
						300.0,
						45.0,
						22.0
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-prepend-res",
					"maxclass": "newobj",
					"patching_rect": [
						580.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend res",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-comp_on",
					"maxclass": "live.text",
					"patching_rect": [
						246.0,
						7.0,
						44.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						246.0,
						7.0,
						44.0,
						15.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"varname": "Comp",
					"text": "Comp",
					"texton": "Comp",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Comp",
							"parameter_shortname": "Comp",
							"parameter_type": 2,
							"parameter_enum": [
								"off",
								"on"
							],
							"parameter_mmax": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-prepend-comp_on",
					"maxclass": "newobj",
					"patching_rect": [
						690.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend comp_on",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-comp",
					"maxclass": "live.dial",
					"patching_rect": [
						221.0,
						30.0,
						44.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						221.0,
						30.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"varname": "Amount",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Amount",
							"parameter_shortname": "Amount",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_unitstyle": 5,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-scale-comp",
					"maxclass": "newobj",
					"patching_rect": [
						800.0,
						300.0,
						45.0,
						22.0
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-prepend-comp",
					"maxclass": "newobj",
					"patching_rect": [
						800.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend comp",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-phat",
					"maxclass": "live.text",
					"patching_rect": [
						271.0,
						46.5,
						44.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						271.0,
						46.5,
						44.0,
						15.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"varname": "Phat",
					"text": "Phat",
					"texton": "Phat",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Phat",
							"parameter_shortname": "Phat",
							"parameter_type": 2,
							"parameter_enum": [
								"off",
								"on"
							],
							"parameter_mmax": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-prepend-phat",
					"maxclass": "newobj",
					"patching_rect": [
						910.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend phat",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-master_on",
					"maxclass": "live.text",
					"patching_rect": [
						350.5,
						82.0,
						44.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						350.5,
						82.0,
						44.0,
						15.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"varname": "Master",
					"text": "Master",
					"texton": "Master",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Master",
							"parameter_shortname": "Master",
							"parameter_type": 2,
							"parameter_enum": [
								"off",
								"on"
							],
							"parameter_mmax": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-prepend-master_on",
					"maxclass": "newobj",
					"patching_rect": [
						1020.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend master_on",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-volume",
					"maxclass": "live.dial",
					"patching_rect": [
						326.0,
						101.0,
						44.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						326.0,
						101.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"varname": "Volume",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Volume",
							"parameter_shortname": "Volume",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_unitstyle": 5,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								100.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-scale-volume",
					"maxclass": "newobj",
					"patching_rect": [
						1130.0,
						300.0,
						45.0,
						22.0
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-prepend-volume",
					"maxclass": "newobj",
					"patching_rect": [
						1130.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend volume",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-ui-drywet",
					"maxclass": "live.dial",
					"patching_rect": [
						375.0,
						101.0,
						44.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						375.0,
						101.0,
						44.0,
						48.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"varname": "Dry/Wet",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Dry/Wet",
							"parameter_shortname": "Dry/Wet",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_unitstyle": 5,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								100.0
							]
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-scale-drywet",
					"maxclass": "newobj",
					"patching_rect": [
						1240.0,
						300.0,
						45.0,
						22.0
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-prepend-drywet",
					"maxclass": "newobj",
					"patching_rect": [
						1240.0,
						340.0,
						100.0,
						22.0
					],
					"text": "prepend drywet",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-menu",
					"maxclass": "live.menu",
					"patching_rect": [
						470.0,
						6.0,
						110.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						326.0,
						7.0,
						110.0,
						15.0
					],
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"varname": "Preset",
					"items": [
						"—",
						"Annihilate",
						"American Crunch",
						"American HiGain",
						"British Clean",
						"British Crunch",
						"British HiGain",
						"Bass Maker",
						"Clean Rainbow",
						"Tube Warmth",
						"Dark Crunch",
						"Destroyer",
						"Ultra Phat",
						"Distort",
						"Dream",
						"More Beef",
						"Santana Row",
						"Fuzz Filter",
						"Subtle Master",
						"YouWereWarned",
						"Turn it to 11"
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Preset",
							"parameter_shortname": "Preset",
							"parameter_type": 2,
							"parameter_enum": [
								"—",
								"Annihilate",
								"American Crunch",
								"American HiGain",
								"British Clean",
								"British Crunch",
								"British HiGain",
								"Bass Maker",
								"Clean Rainbow",
								"Tube Warmth",
								"Dark Crunch",
								"Destroyer",
								"Ultra Phat",
								"Distort",
								"Dream",
								"More Beef",
								"Santana Row",
								"Fuzz Filter",
								"Subtle Master",
								"YouWereWarned",
								"Turn it to 11"
							],
							"parameter_mmax": 20,
							"parameter_invisible": 2
						}
					}
				}
			},
			{
				"box": {
					"id": "obj-preset-sel",
					"maxclass": "newobj",
					"patching_rect": [
						1300.0,
						60.0,
						400.0,
						22.0
					],
					"text": "sel 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20",
					"numinlets": 1,
					"numoutlets": 21,
					"outlettype": [
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-unpack",
					"maxclass": "newobj",
					"patching_rect": [
						1300.0,
						660.0,
						400.0,
						22.0
					],
					"text": "unpack 0 0. 0. 0 0. 0. 0 0. 0 0 0. 0.",
					"numinlets": 1,
					"numoutlets": 12,
					"outlettype": [
						"int",
						"float",
						"float",
						"int",
						"float",
						"float",
						"int",
						"float",
						"int",
						"int",
						"float",
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-1",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						100.0,
						300.0,
						22.0
					],
					"text": "1 0 34 0 35 5 1 90.5 1 1 78 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-2",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						127.0,
						300.0,
						22.0
					],
					"text": "1 28 100 1 100 47.5 1 81.5 1 1 65.5 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-3",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						154.0,
						300.0,
						22.0
					],
					"text": "1 100 100 1 44.5 72.5 1 81.5 1 1 60.5 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-4",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						181.0,
						300.0,
						22.0
					],
					"text": "1 5 7.5 1 100 0 1 71 0 1 84 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-5",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						208.0,
						300.0,
						22.0
					],
					"text": "1 28 100 1 100 5 1 81.5 1 1 64.5 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-6",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						235.0,
						300.0,
						22.0
					],
					"text": "1 100 100 1 100 100 1 100 1 1 64 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-7",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						262.0,
						300.0,
						22.0
					],
					"text": "1 2 62.5 1 17 12.5 1 72.5 1 1 77.5 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-8",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						289.0,
						300.0,
						22.0
					],
					"text": "0 2 0 1 82.5 100 1 91 0 1 70 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-9",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						316.0,
						300.0,
						22.0
					],
					"text": "1 0 37 1 100 19 0 0 0 1 100 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-10",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						343.0,
						300.0,
						22.0
					],
					"text": "1 89.5 0 1 94.5 17 1 91 0 1 61.5 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-11",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						370.0,
						300.0,
						22.0
					],
					"text": "1 80 94 1 58 100 1 91 1 1 60 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-12",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						397.0,
						300.0,
						22.0
					],
					"text": "1 18 98.5 0 100 17.5 1 67 0 1 66.5 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-13",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						424.0,
						300.0,
						22.0
					],
					"text": "1 100 100 1 69 100 1 91 1 1 59.5 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-14",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						451.0,
						300.0,
						22.0
					],
					"text": "0 2 0 1 76.5 93.5 1 91 0 1 65 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-15",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						478.0,
						300.0,
						22.0
					],
					"text": "1 0 20 0 50 0 1 78 0 1 76 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-16",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						505.0,
						300.0,
						22.0
					],
					"text": "1 44 58 1 61.5 93.5 0 91 0 1 70 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-17",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						532.0,
						300.0,
						22.0
					],
					"text": "1 20.5 76 1 43 38 1 43.28 1 1 100 27",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-18",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						559.0,
						300.0,
						22.0
					],
					"text": "1 0 10.5 1 100 9.5 1 10 0 1 100 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-19",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						586.0,
						300.0,
						22.0
					],
					"text": "1 94 96.5 1 71 34.5 1 39 1 1 64.5 68.5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-preset-20",
					"maxclass": "message",
					"patching_rect": [
						1300.0,
						613.0,
						300.0,
						22.0
					],
					"text": "1 100 100 1 69.5 100 1 100 1 1 55.5 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-random-button",
					"maxclass": "live.text",
					"patching_rect": [
						690.0,
						180.0,
						44.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						350.5,
						30.0,
						44.0,
						15.0
					],
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"mode": 0,
					"text": "Random",
					"parameter_enable": 0,
					"varname": "Random"
				}
			},
			{
				"box": {
					"id": "obj-random-trigger",
					"maxclass": "newobj",
					"patching_rect": [
						690.0,
						220.0,
						40.0,
						22.0
					],
					"text": "t b b",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-random-menu-reset",
					"maxclass": "message",
					"patching_rect": [
						740.0,
						250.0,
						40.0,
						22.0
					],
					"text": "set 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-random",
					"maxclass": "newobj",
					"patching_rect": [
						690.0,
						280.0,
						160.0,
						22.0
					],
					"text": "js cmlkrusher_random.js",
					"numinlets": 1,
					"numoutlets": 6,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-display-dist",
					"maxclass": "jsui",
					"patching_rect": [
						30.0,
						580.0,
						94.0,
						76.0
					],
					"presentation": 1,
					"presentation_rect": [
						8.0,
						87.0,
						94.0,
						76.0
					],
					"filename": "cmlkrusher_display.js",
					"jsarguments": [
						"dist"
					],
					"border": 0,
					"ignoreclick": 1,
					"parameter_enable": 0,
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-display-filter",
					"maxclass": "jsui",
					"patching_rect": [
						140.0,
						580.0,
						94.0,
						76.0
					],
					"presentation": 1,
					"presentation_rect": [
						115.0,
						87.0,
						94.0,
						76.0
					],
					"filename": "cmlkrusher_display.js",
					"jsarguments": [
						"filter"
					],
					"border": 0,
					"ignoreclick": 1,
					"parameter_enable": 0,
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-display-comp",
					"maxclass": "jsui",
					"patching_rect": [
						250.0,
						580.0,
						94.0,
						76.0
					],
					"presentation": 1,
					"presentation_rect": [
						221.0,
						87.0,
						94.0,
						76.0
					],
					"filename": "cmlkrusher_display.js",
					"jsarguments": [
						"comp"
					],
					"border": 0,
					"ignoreclick": 1,
					"parameter_enable": 0,
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-dspstate",
					"maxclass": "newobj",
					"patching_rect": [
						580.0,
						220.0,
						70.0,
						22.0
					],
					"text": "dspstate~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"int",
						"float",
						"int",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-prepend-sr",
					"maxclass": "newobj",
					"patching_rect": [
						580.0,
						260.0,
						70.0,
						22.0
					],
					"text": "prepend sr",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-plugin",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-plugin",
						1
					],
					"destination": [
						"obj-gen",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-gen",
						0
					],
					"destination": [
						"obj-plugout",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-gen",
						1
					],
					"destination": [
						"obj-plugout",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-dist_on",
						0
					],
					"destination": [
						"obj-prepend-dist_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-dist_on",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-dist_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-mech",
						0
					],
					"destination": [
						"obj-scale-mech",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scale-mech",
						0
					],
					"destination": [
						"obj-prepend-mech",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-mech",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-mech",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-tube",
						0
					],
					"destination": [
						"obj-scale-tube",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scale-tube",
						0
					],
					"destination": [
						"obj-prepend-tube",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-tube",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-tube",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-filter_on",
						0
					],
					"destination": [
						"obj-prepend-filter_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-filter_on",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-filter_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-cutoff",
						0
					],
					"destination": [
						"obj-scale-cutoff",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scale-cutoff",
						0
					],
					"destination": [
						"obj-prepend-cutoff",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-cutoff",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-cutoff",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-res",
						0
					],
					"destination": [
						"obj-scale-res",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scale-res",
						0
					],
					"destination": [
						"obj-prepend-res",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-res",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-res",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-comp_on",
						0
					],
					"destination": [
						"obj-prepend-comp_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-comp_on",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-comp_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-comp",
						0
					],
					"destination": [
						"obj-scale-comp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scale-comp",
						0
					],
					"destination": [
						"obj-prepend-comp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-comp",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-comp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-phat",
						0
					],
					"destination": [
						"obj-prepend-phat",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-phat",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-phat",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-master_on",
						0
					],
					"destination": [
						"obj-prepend-master_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-master_on",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-master_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-volume",
						0
					],
					"destination": [
						"obj-scale-volume",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scale-volume",
						0
					],
					"destination": [
						"obj-prepend-volume",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-volume",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-volume",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-ui-drywet",
						0
					],
					"destination": [
						"obj-scale-drywet",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scale-drywet",
						0
					],
					"destination": [
						"obj-prepend-drywet",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-drywet",
						0
					],
					"destination": [
						"obj-gen",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-ui-drywet",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-menu",
						0
					],
					"destination": [
						"obj-preset-sel",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						0
					],
					"destination": [
						"obj-ui-dist_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						1
					],
					"destination": [
						"obj-ui-mech",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						2
					],
					"destination": [
						"obj-ui-tube",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						3
					],
					"destination": [
						"obj-ui-filter_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						4
					],
					"destination": [
						"obj-ui-cutoff",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						5
					],
					"destination": [
						"obj-ui-res",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						6
					],
					"destination": [
						"obj-ui-comp_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						7
					],
					"destination": [
						"obj-ui-comp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						8
					],
					"destination": [
						"obj-ui-phat",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						9
					],
					"destination": [
						"obj-ui-master_on",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						10
					],
					"destination": [
						"obj-ui-volume",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-unpack",
						11
					],
					"destination": [
						"obj-ui-drywet",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						0
					],
					"destination": [
						"obj-preset-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-1",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						1
					],
					"destination": [
						"obj-preset-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-2",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						2
					],
					"destination": [
						"obj-preset-3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-3",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						3
					],
					"destination": [
						"obj-preset-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-4",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						4
					],
					"destination": [
						"obj-preset-5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-5",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						5
					],
					"destination": [
						"obj-preset-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-6",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						6
					],
					"destination": [
						"obj-preset-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-7",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						7
					],
					"destination": [
						"obj-preset-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-8",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						8
					],
					"destination": [
						"obj-preset-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-9",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						9
					],
					"destination": [
						"obj-preset-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-10",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						10
					],
					"destination": [
						"obj-preset-11",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-11",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						11
					],
					"destination": [
						"obj-preset-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-12",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						12
					],
					"destination": [
						"obj-preset-13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-13",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						13
					],
					"destination": [
						"obj-preset-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-14",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						14
					],
					"destination": [
						"obj-preset-15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-15",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						15
					],
					"destination": [
						"obj-preset-16",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-16",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						16
					],
					"destination": [
						"obj-preset-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-17",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						17
					],
					"destination": [
						"obj-preset-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-18",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						18
					],
					"destination": [
						"obj-preset-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-19",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-sel",
						19
					],
					"destination": [
						"obj-preset-20",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-preset-20",
						0
					],
					"destination": [
						"obj-preset-unpack",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random-button",
						0
					],
					"destination": [
						"obj-random-trigger",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random-trigger",
						1
					],
					"destination": [
						"obj-random-menu-reset",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random-menu-reset",
						0
					],
					"destination": [
						"obj-preset-menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random-trigger",
						0
					],
					"destination": [
						"obj-random",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-dist_on",
						0
					],
					"destination": [
						"obj-random",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-filter_on",
						0
					],
					"destination": [
						"obj-random",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-comp_on",
						0
					],
					"destination": [
						"obj-random",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random",
						0
					],
					"destination": [
						"obj-ui-mech",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random",
						1
					],
					"destination": [
						"obj-ui-tube",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random",
						2
					],
					"destination": [
						"obj-ui-cutoff",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random",
						3
					],
					"destination": [
						"obj-ui-res",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random",
						4
					],
					"destination": [
						"obj-ui-comp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-random",
						5
					],
					"destination": [
						"obj-ui-phat",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-dist_on",
						0
					],
					"destination": [
						"obj-display-dist",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-mech",
						0
					],
					"destination": [
						"obj-display-dist",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-tube",
						0
					],
					"destination": [
						"obj-display-dist",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-filter_on",
						0
					],
					"destination": [
						"obj-display-filter",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-cutoff",
						0
					],
					"destination": [
						"obj-display-filter",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-res",
						0
					],
					"destination": [
						"obj-display-filter",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-comp_on",
						0
					],
					"destination": [
						"obj-display-comp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-comp",
						0
					],
					"destination": [
						"obj-display-comp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-loaded",
						0
					],
					"destination": [
						"obj-dspstate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-dspstate",
						1
					],
					"destination": [
						"obj-prepend-sr",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-prepend-sr",
						0
					],
					"destination": [
						"obj-display-filter",
						0
					]
				}
			}
		]
	}
}
