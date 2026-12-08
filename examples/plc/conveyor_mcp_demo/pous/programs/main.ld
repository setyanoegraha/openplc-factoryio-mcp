(* 2-conveyor transport with Sensor A trigger, TON timer, and Sensor B stop *)
PROGRAM main
  VAR_EXTERNAL
    Sensor_A : BOOL;
    Sensor_B : BOOL;
    Entry_Conveyor : BOOL;
    Main_Conveyor : BOOL;
  END_VAR
  VAR
    Stop_Delay : TON;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_0_fe6fbea2",
      "comment": "Run entry conveyor while Sensor B is clear",
      "defaultBounds": [
        1200,
        240
      ],
      "reactFlowViewport": [
        1200,
        240
      ],
      "nodes": [
        {
          "id": "rail_left_0",
          "type": "powerRail",
          "position": {
            "x": 20,
            "y": 60
          },
          "width": 3,
          "height": 40,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 23,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 23,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 23,
                "y": 80
              },
              "relPosition": {
                "x": 3,
                "y": 20
              }
            },
            "numericId": "1000",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          }
        },
        {
          "id": "contact_7c88a2f2",
          "type": "contact",
          "position": {
            "x": 83,
            "y": 68
          },
          "width": 24,
          "height": 24,
          "measured": {
            "width": 24,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 83,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 107,
                  "y": 80
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 83,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 107,
                  "y": 80
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 83,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 12
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 107,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1001",
            "variant": "default",
            "variable": {
              "name": "Sensor_B"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "coil_9f27a162",
          "type": "coil",
          "position": {
            "x": 197,
            "y": 68
          },
          "width": 28,
          "height": 24,
          "measured": {
            "width": 28,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 197,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 225,
                  "y": 80
                },
                "relPosition": {
                  "x": 28,
                  "y": 12
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 197,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 225,
                  "y": 80
                },
                "relPosition": {
                  "x": 28,
                  "y": 12
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 197,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 12
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 225,
                "y": 80
              },
              "relPosition": {
                "x": 28,
                "y": 12
              }
            },
            "numericId": "1002",
            "variant": "default",
            "variable": {
              "name": "Entry_Conveyor"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "rail_right_0",
          "type": "powerRail",
          "position": {
            "x": 800,
            "y": 60
          },
          "width": 3,
          "height": 40,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 803,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "inputHandles": [
              {
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 803,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 803,
                "y": 80
              },
              "relPosition": {
                "x": 3,
                "y": 20
              }
            },
            "numericId": "1003",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          }
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_0_left-rail_contact_7c88a2f2_input_804b3c",
          "source": "rail_left_0",
          "sourceHandle": "left-rail",
          "target": "contact_7c88a2f2",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_7c88a2f2_output_coil_9f27a162_input_1c123c",
          "source": "contact_7c88a2f2",
          "sourceHandle": "output",
          "target": "coil_9f27a162",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_9f27a162_output_rail_right_0_de2840",
          "source": "coil_9f27a162",
          "sourceHandle": "output",
          "target": "rail_right_0",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ]
    },
    {
      "id": "rung_1_70834199",
      "comment": "Latch main conveyor when box triggers Sensor A",
      "defaultBounds": [
        1200,
        240
      ],
      "reactFlowViewport": [
        1200,
        240
      ],
      "nodes": [
        {
          "id": "rail_left_1",
          "type": "powerRail",
          "position": {
            "x": 20,
            "y": 60
          },
          "width": 3,
          "height": 40,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 23,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 23,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 23,
                "y": 80
              },
              "relPosition": {
                "x": 3,
                "y": 20
              }
            },
            "numericId": "1004",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          }
        },
        {
          "id": "contact_74613f8c",
          "type": "contact",
          "position": {
            "x": 83,
            "y": 68
          },
          "width": 24,
          "height": 24,
          "measured": {
            "width": 24,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 83,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 107,
                  "y": 80
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 83,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 107,
                  "y": 80
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 83,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 12
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 107,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1005",
            "variant": "negated",
            "variable": {
              "name": "Sensor_A"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "coil_c70eaa79",
          "type": "coil",
          "position": {
            "x": 197,
            "y": 68
          },
          "width": 28,
          "height": 24,
          "measured": {
            "width": 28,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 197,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 225,
                  "y": 80
                },
                "relPosition": {
                  "x": 28,
                  "y": 12
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 197,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 225,
                  "y": 80
                },
                "relPosition": {
                  "x": 28,
                  "y": 12
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 197,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 12
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 225,
                "y": 80
              },
              "relPosition": {
                "x": 28,
                "y": 12
              }
            },
            "numericId": "1006",
            "variant": "set",
            "variable": {
              "name": "Main_Conveyor"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "rail_right_1",
          "type": "powerRail",
          "position": {
            "x": 800,
            "y": 60
          },
          "width": 3,
          "height": 40,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 803,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "inputHandles": [
              {
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 803,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 803,
                "y": 80
              },
              "relPosition": {
                "x": 3,
                "y": 20
              }
            },
            "numericId": "1007",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          }
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_1_left-rail_contact_74613f8c_input_3f7548",
          "source": "rail_left_1",
          "sourceHandle": "left-rail",
          "target": "contact_74613f8c",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_74613f8c_output_coil_c70eaa79_input_a72701",
          "source": "contact_74613f8c",
          "sourceHandle": "output",
          "target": "coil_c70eaa79",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_c70eaa79_output_rail_right_1_1e9e2a",
          "source": "coil_c70eaa79",
          "sourceHandle": "output",
          "target": "rail_right_1",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ]
    },
    {
      "id": "rung_2_d3dcb4da",
      "comment": "Delay 500ms at Sensor B then reset main conveyor",
      "defaultBounds": [
        1200,
        252
      ],
      "reactFlowViewport": [
        1200,
        252
      ],
      "nodes": [
        {
          "id": "rail_left_2",
          "type": "powerRail",
          "position": {
            "x": 20,
            "y": 60
          },
          "width": 3,
          "height": 40,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 23,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 23,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 23,
                "y": 80
              },
              "relPosition": {
                "x": 3,
                "y": 20
              }
            },
            "numericId": "1008",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          }
        },
        {
          "id": "contact_5f3a918e",
          "type": "contact",
          "position": {
            "x": 83,
            "y": 68
          },
          "width": 24,
          "height": 24,
          "measured": {
            "width": 24,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 83,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 107,
                  "y": 80
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 83,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 107,
                  "y": 80
                },
                "relPosition": {
                  "x": 24,
                  "y": 12
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 83,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 12
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 107,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1009",
            "variant": "negated",
            "variable": {
              "name": "Sensor_B"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "block_3432e887",
          "type": "block",
          "position": {
            "x": 317,
            "y": 44
          },
          "width": 216,
          "height": 128,
          "measured": {
            "width": 216,
            "height": 128
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 317,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 317,
                  "y": 120
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                }
              },
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 533,
                  "y": 80
                },
                "relPosition": {
                  "x": 216,
                  "y": 36
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 533,
                  "y": 120
                },
                "relPosition": {
                  "x": 216,
                  "y": 76
                }
              }
            ],
            "inputHandles": [
              {
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 317,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 317,
                  "y": 120
                },
                "relPosition": {
                  "x": 0,
                  "y": 76
                }
              }
            ],
            "outputHandles": [
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 533,
                  "y": 80
                },
                "relPosition": {
                  "x": 216,
                  "y": 36
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 533,
                  "y": 120
                },
                "relPosition": {
                  "x": 216,
                  "y": 76
                }
              }
            ],
            "inputConnector": {
              "id": "IN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 317,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 36
              }
            },
            "outputConnector": {
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 533,
                "y": 80
              },
              "relPosition": {
                "x": 216,
                "y": 36
              }
            },
            "numericId": "1010",
            "variant": {
              "name": "TON",
              "type": "function-block",
              "variables": [
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PT",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                },
                {
                  "name": "Q",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ET",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": "Stop_Delay"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#500ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "var_3f5a539c",
          "type": "variable",
          "position": {
            "x": 213,
            "y": 104
          },
          "width": 80,
          "height": 32,
          "measured": {
            "width": 80,
            "height": 32
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 293,
                  "y": 120
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "input",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 293,
                  "y": 120
                },
                "relPosition": {
                  "x": 80,
                  "y": 16
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 293,
                "y": 120
              },
              "relPosition": {
                "x": 80,
                "y": 16
              }
            },
            "numericId": "1011",
            "variant": "input",
            "variable": {
              "name": "T#500ms"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_3432e887",
              "handleId": "PT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            }
          }
        },
        {
          "id": "coil_20d97b3c",
          "type": "coil",
          "position": {
            "x": 623,
            "y": 68
          },
          "width": 28,
          "height": 24,
          "measured": {
            "width": 28,
            "height": 24
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 623,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 651,
                  "y": 80
                },
                "relPosition": {
                  "x": 28,
                  "y": 12
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 623,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 12
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 651,
                  "y": 80
                },
                "relPosition": {
                  "x": 28,
                  "y": 12
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 623,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 12
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 651,
                "y": 80
              },
              "relPosition": {
                "x": 28,
                "y": 12
              }
            },
            "numericId": "1012",
            "variant": "reset",
            "variable": {
              "name": "Main_Conveyor"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          }
        },
        {
          "id": "rail_right_2",
          "type": "powerRail",
          "position": {
            "x": 800,
            "y": 60
          },
          "width": 3,
          "height": 40,
          "measured": {
            "width": 3,
            "height": 40
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 803,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "inputHandles": [
              {
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 803,
                  "y": 80
                },
                "relPosition": {
                  "x": 3,
                  "y": 20
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 803,
                "y": 80
              },
              "relPosition": {
                "x": 3,
                "y": 20
              }
            },
            "numericId": "1013",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          }
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_2_left-rail_contact_5f3a918e_input_0d1ea1",
          "source": "rail_left_2",
          "sourceHandle": "left-rail",
          "target": "contact_5f3a918e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_5f3a918e_output_block_3432e887_IN_7ba45b",
          "source": "contact_5f3a918e",
          "sourceHandle": "output",
          "target": "block_3432e887",
          "targetHandle": "IN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_3f5a539c_input_block_3432e887_PT_44c515",
          "source": "var_3f5a539c",
          "sourceHandle": "input",
          "target": "block_3432e887",
          "targetHandle": "PT",
          "type": "smoothstep"
        },
        {
          "id": "e_block_3432e887_Q_coil_20d97b3c_input_8ade92",
          "source": "block_3432e887",
          "sourceHandle": "Q",
          "target": "coil_20d97b3c",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_20d97b3c_output_rail_right_2_2d257a",
          "source": "coil_20d97b3c",
          "sourceHandle": "output",
          "target": "rail_right_2",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ]
    }
  ]
}
END_PROGRAM
