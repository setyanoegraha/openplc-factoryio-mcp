(* Sorting Station v2: Start/Stop/E-Stop, Vision clear-debounce release, 3-color PivotArmSorter, per-type + total counters *)

PROGRAM main
  VAR_EXTERNAL
    At_Exit : BOOL;
    Start_Btn : BOOL;
    Reset_Btn : BOOL;
    Stop_Btn_NC : BOOL;
    EStop_NC : BOOL;
    Vision_Val : INT;
    Entry_Conveyor : BOOL;
    Stop_Blade : BOOL;
    Exit_Conveyor : BOOL;
    Sorter1_Turn : BOOL;
    Sorter1_Belt : BOOL;
    Sorter2_Turn : BOOL;
    Sorter2_Belt : BOOL;
    Sorter3_Turn : BOOL;
    Sorter3_Belt : BOOL;
    Start_Light : BOOL;
    Reset_Light : BOOL;
    Stop_Light : BOOL;
    Counter_1 : INT;
    Counter_2 : INT;
    Counter_3 : INT;
    Counter_Total : INT;
  END_VAR
  VAR
    System_Run : BOOL;
    Sort_Busy : BOOL;
    V_GE_1 : BOOL;
    V_LE_3 : BOOL;
    V_GE_4 : BOOL;
    V_LE_6 : BOOL;
    V_GE_7 : BOOL;
    V_LE_9 : BOOL;
    Vision_Clear : BOOL;
    Det_Blue : BOOL;
    Det_Green : BOOL;
    Det_Metal : BOOL;
    Release_Pulse : BOOL;
    Lane_1_Active : BOOL;
    Lane_2_Active : BOOL;
    Lane_3_Active : BOOL;
    Tmp_Sum : INT;
    T_Clear_Blade : TON;
    T_Lane1 : TON;
    T_Lane2_On : TON;
    T_Lane2_Off : TON;
    T_Lane3_On : TON;
    T_Lane3_Off : TON;
    CTU_Blue : CTU;
    CTU_Green : CTU;
    CTU_Metal : CTU;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_0_7c8e7bbe",
      "comment": "Start/Stop/Emergency Stop seal-in latch (Stop & E-Stop are NC)",
      "defaultBounds": [
        0,
        20
      ],
      "reactFlowViewport": [
        617,
        202
      ],
      "nodes": [
        {
          "id": "rail_left_0",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1258",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_open_f37ede5e",
          "type": "parallel",
          "position": {
            "x": 83,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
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
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "y": 1
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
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
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 87,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "parallelOutputConnector": {
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "numericId": "1259",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_8cf905a0",
          "type": "contact",
          "position": {
            "x": 133,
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
                  "x": 133,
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
                  "x": 157,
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
                  "x": 133,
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
                  "x": 157,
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
                "x": 133,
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
                "x": 157,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1260",
            "variant": "default",
            "variable": {
              "name": "Start_Btn"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_92143ef5",
          "type": "contact",
          "position": {
            "x": 133,
            "y": 158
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                "x": 133,
                "y": 170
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
                "x": 157,
                "y": 170
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1261",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_close_ff7c2b0d",
          "type": "parallel",
          "position": {
            "x": 267,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 267,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 271,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "parallelOutputConnector": {
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "numericId": "1262",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_9de49938",
          "type": "contact",
          "position": {
            "x": 361,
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
                  "x": 361,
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
                  "x": 385,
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
                  "x": 361,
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
                  "x": 385,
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
                "x": 361,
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
                "x": 385,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1263",
            "variant": "default",
            "variable": {
              "name": "Stop_Btn_NC"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_2c324af0",
          "type": "contact",
          "position": {
            "x": 475,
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
                  "x": 475,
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
                  "x": 499,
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
                  "x": 475,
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
                  "x": 499,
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
                "x": 475,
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
                "x": 499,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1264",
            "variant": "default",
            "variable": {
              "name": "EStop_NC"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_4efa21f3",
          "type": "coil",
          "position": {
            "x": 589,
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
                  "x": 589,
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
                  "x": 617,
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
                  "x": 589,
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
                  "x": 617,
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
                "x": 589,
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
                "x": 617,
                "y": 80
              },
              "relPosition": {
                "x": 28,
                "y": 12
              }
            },
            "numericId": "1265",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_0",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1266",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_0_left-rail_p_open_f37ede5e_input_a09165",
          "source": "rail_left_0",
          "sourceHandle": "left-rail",
          "target": "p_open_f37ede5e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_f37ede5e_output-right_contact_8cf905a0_input_186c1e",
          "source": "p_open_f37ede5e",
          "sourceHandle": "output-right",
          "target": "contact_8cf905a0",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_f37ede5e_output-down_contact_92143ef5_input_a78648",
          "source": "p_open_f37ede5e",
          "sourceHandle": "output-down",
          "target": "contact_92143ef5",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_8cf905a0_output_p_close_ff7c2b0d_input_8ede7c",
          "source": "contact_8cf905a0",
          "sourceHandle": "output",
          "target": "p_close_ff7c2b0d",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_92143ef5_output_p_close_ff7c2b0d_input-down_086100",
          "source": "contact_92143ef5",
          "sourceHandle": "output",
          "target": "p_close_ff7c2b0d",
          "targetHandle": "input-down",
          "type": "smoothstep"
        },
        {
          "id": "e_p_close_ff7c2b0d_output-right_contact_9de49938_input_7f3068",
          "source": "p_close_ff7c2b0d",
          "sourceHandle": "output-right",
          "target": "contact_9de49938",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_9de49938_output_contact_2c324af0_input_311bd8",
          "source": "contact_9de49938",
          "sourceHandle": "output",
          "target": "contact_2c324af0",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_2c324af0_output_coil_4efa21f3_input_5e6d06",
          "source": "contact_2c324af0",
          "sourceHandle": "output",
          "target": "coil_4efa21f3",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_4efa21f3_output_rail_right_0_65bb7e",
          "source": "coil_4efa21f3",
          "sourceHandle": "output",
          "target": "rail_right_0",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_1_62279176",
      "comment": "Panel Start indicator light",
      "defaultBounds": [
        199.2,
        69
      ],
      "reactFlowViewport": [
        199.2,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_1",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1267",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_22e2966b",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1268",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_ea487993",
          "type": "coil",
          "position": {
            "x": 136.6,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 136.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 158.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 136.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 158.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 136.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 158.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1269",
            "variant": "default",
            "variable": {
              "name": "Start_Light"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_1",
          "type": "powerRail",
          "position": {
            "x": 199.2,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 199.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 199.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 199.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1270",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_1_left-rail_contact_22e2966b_input_7c3b43",
          "source": "rail_left_1",
          "sourceHandle": "left-rail",
          "target": "contact_22e2966b",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_22e2966b_output_coil_ea487993_input_b47e7d",
          "source": "contact_22e2966b",
          "sourceHandle": "output",
          "target": "coil_ea487993",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_ea487993_output_rail_right_1_f7454e",
          "source": "coil_ea487993",
          "sourceHandle": "output",
          "target": "rail_right_1",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_2_11eab0aa",
      "comment": "Panel Stop indicator light",
      "defaultBounds": [
        192,
        69
      ],
      "reactFlowViewport": [
        192,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_2",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1271",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_0893b2e5",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1272",
            "variant": "negated",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_702c2f6e",
          "type": "coil",
          "position": {
            "x": 133,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 133,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 155,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 133,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 155,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 133,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 155,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1273",
            "variant": "default",
            "variable": {
              "name": "Stop_Light"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_2",
          "type": "powerRail",
          "position": {
            "x": 192,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 192,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 192,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 192,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1274",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_2_left-rail_contact_0893b2e5_input_d8443a",
          "source": "rail_left_2",
          "sourceHandle": "left-rail",
          "target": "contact_0893b2e5",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_0893b2e5_output_coil_702c2f6e_input_a895cd",
          "source": "contact_0893b2e5",
          "sourceHandle": "output",
          "target": "coil_702c2f6e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_702c2f6e_output_rail_right_2_6e05cb",
          "source": "coil_702c2f6e",
          "sourceHandle": "output",
          "target": "rail_right_2",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_3_e733757c",
      "comment": "Panel Reset indicator light",
      "defaultBounds": [
        192,
        69
      ],
      "reactFlowViewport": [
        192,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_3",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1275",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_f80f6962",
          "type": "contact",
          "position": {
            "x": 33.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 33.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 55.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 33.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 55.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 33.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 55.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1276",
            "variant": "default",
            "variable": {
              "name": "Reset_Btn"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_248db8a3",
          "type": "coil",
          "position": {
            "x": 129.39999999999998,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.39999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.39999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.39999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.39999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.39999999999998,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.39999999999998,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1277",
            "variant": "default",
            "variable": {
              "name": "Reset_Light"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_3",
          "type": "powerRail",
          "position": {
            "x": 192,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 192,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 192,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 192,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1278",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_3_left-rail_contact_f80f6962_input_f699c5",
          "source": "rail_left_3",
          "sourceHandle": "left-rail",
          "target": "contact_f80f6962",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_f80f6962_output_coil_248db8a3_input_beb0b0",
          "source": "contact_f80f6962",
          "sourceHandle": "output",
          "target": "coil_248db8a3",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_248db8a3_output_rail_right_3_f37d03",
          "source": "coil_248db8a3",
          "sourceHandle": "output",
          "target": "rail_right_3",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_4_20d4c3de",
      "comment": "Exit conveyor runs whenever System_Run is active",
      "defaultBounds": [
        213.6,
        69
      ],
      "reactFlowViewport": [
        213.6,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_4",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1279",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_a648f91a",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1280",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_e03739c5",
          "type": "coil",
          "position": {
            "x": 143.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1281",
            "variant": "default",
            "variable": {
              "name": "Exit_Conveyor"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_4",
          "type": "powerRail",
          "position": {
            "x": 213.6,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 213.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 213.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 213.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1282",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_4_left-rail_contact_a648f91a_input_2b1a7e",
          "source": "rail_left_4",
          "sourceHandle": "left-rail",
          "target": "contact_a648f91a",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_a648f91a_output_coil_e03739c5_input_933a12",
          "source": "contact_a648f91a",
          "sourceHandle": "output",
          "target": "coil_e03739c5",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_e03739c5_output_rail_right_4_dcdaff",
          "source": "coil_e03739c5",
          "sourceHandle": "output",
          "target": "rail_right_4",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_5_b303cd59",
      "comment": "Entry conveyor runs when System_Run is active and no item is currently sorting",
      "defaultBounds": [
        309.6,
        69
      ],
      "reactFlowViewport": [
        309.6,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_5",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1283",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_26019056",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1284",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_a160b6c2",
          "type": "contact",
          "position": {
            "x": 129.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1285",
            "variant": "negated",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_fcaaff36",
          "type": "coil",
          "position": {
            "x": 236.20000000000002,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 236.20000000000002,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 258.20000000000005,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 236.20000000000002,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 258.20000000000005,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 236.20000000000002,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 258.20000000000005,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1286",
            "variant": "default",
            "variable": {
              "name": "Entry_Conveyor"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_5",
          "type": "powerRail",
          "position": {
            "x": 309.6,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 309.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 309.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 309.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1287",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_5_left-rail_contact_26019056_input_ddf14c",
          "source": "rail_left_5",
          "sourceHandle": "left-rail",
          "target": "contact_26019056",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_26019056_output_contact_a160b6c2_input_1ceee9",
          "source": "contact_26019056",
          "sourceHandle": "output",
          "target": "contact_a160b6c2",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_a160b6c2_output_coil_fcaaff36_input_3068ee",
          "source": "contact_a160b6c2",
          "sourceHandle": "output",
          "target": "coil_fcaaff36",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_fcaaff36_output_rail_right_5_b1eb43",
          "source": "coil_fcaaff36",
          "sourceHandle": "output",
          "target": "rail_right_5",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_6_5baea79a",
      "comment": "Raise stop blade while sorting an item to queue next item cleanly",
      "defaultBounds": [
        280.8,
        69
      ],
      "reactFlowViewport": [
        280.8,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_6",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1288",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_98f61432",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1289",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_5b243cf0",
          "type": "contact",
          "position": {
            "x": 129.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1290",
            "variant": "default",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_8779f614",
          "type": "coil",
          "position": {
            "x": 221.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 221.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 243.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 221.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 243.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 221.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 243.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1291",
            "variant": "default",
            "variable": {
              "name": "Stop_Blade"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_6",
          "type": "powerRail",
          "position": {
            "x": 280.8,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 280.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 280.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 280.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1292",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_6_left-rail_contact_98f61432_input_8439c9",
          "source": "rail_left_6",
          "sourceHandle": "left-rail",
          "target": "contact_98f61432",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_98f61432_output_contact_5b243cf0_input_1df188",
          "source": "contact_98f61432",
          "sourceHandle": "output",
          "target": "contact_5b243cf0",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_5b243cf0_output_coil_8779f614_input_4bf79b",
          "source": "contact_5b243cf0",
          "sourceHandle": "output",
          "target": "coil_8779f614",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_8779f614_output_rail_right_6_3bfe06",
          "source": "coil_8779f614",
          "sourceHandle": "output",
          "target": "rail_right_6",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_7_d1ae4a1e",
      "comment": "Vision range check for Blue (1..3)",
      "defaultBounds": [
        690.4,
        121
      ],
      "reactFlowViewport": [
        690.4,
        141
      ],
      "nodes": [
        {
          "id": "rail_left_7",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1293",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_3a416045",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1294",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_0e23b517",
          "type": "contact",
          "position": {
            "x": 129.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1295",
            "variant": "negated",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_95394303",
          "type": "block",
          "position": {
            "x": 287.8,
            "y": 19
          },
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              }
            ],
            "outputHandles": [
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 287.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 363.4,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              }
            },
            "numericId": "1296",
            "variant": {
              "name": "GE",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vision_Val"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "1"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "V_GE_1"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_cc12bf2a",
          "type": "variable",
          "position": {
            "x": 198.8,
            "y": 56
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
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
                  "x": 275.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 275.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 275.8,
                "y": 65
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1297",
            "variant": "input",
            "variable": {
              "name": "Vision_Val"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_95394303",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_ac623e81",
          "type": "variable",
          "position": {
            "x": 198.8,
            "y": 87
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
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
                  "x": 275.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 275.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 275.8,
                "y": 96
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1298",
            "variant": "input",
            "variable": {
              "name": "1"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_95394303",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_ee88c73a",
          "type": "variable",
          "position": {
            "x": 375.4,
            "y": 56
          },
          "width": 48.199999999999996,
          "height": 18,
          "measured": {
            "width": 48.199999999999996,
            "height": 18
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 375.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 375.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 375.4,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1299",
            "variant": "output",
            "variable": {
              "name": "V_GE_1"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_95394303",
              "handleId": "OUT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_7804684f",
          "type": "block",
          "position": {
            "x": 540.6,
            "y": 19
          },
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              }
            ],
            "outputHandles": [
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 540.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 616.2,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              }
            },
            "numericId": "1300",
            "variant": {
              "name": "LE",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vision_Val"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "3"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "V_LE_3"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_1de9bf7f",
          "type": "variable",
          "position": {
            "x": 451.6,
            "y": 56
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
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
                  "x": 528.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 528.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 528.6,
                "y": 65
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1301",
            "variant": "input",
            "variable": {
              "name": "Vision_Val"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_7804684f",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_d3a4341b",
          "type": "variable",
          "position": {
            "x": 451.6,
            "y": 87
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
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
                  "x": 528.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 528.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 528.6,
                "y": 96
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1302",
            "variant": "input",
            "variable": {
              "name": "3"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_7804684f",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_e94892bd",
          "type": "variable",
          "position": {
            "x": 628.2,
            "y": 56
          },
          "width": 48.199999999999996,
          "height": 18,
          "measured": {
            "width": 48.199999999999996,
            "height": 18
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 628.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 628.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 628.2,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1303",
            "variant": "output",
            "variable": {
              "name": "V_LE_3"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_7804684f",
              "handleId": "OUT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_7",
          "type": "powerRail",
          "position": {
            "x": 690.4,
            "y": 0
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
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
                  "x": 690.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 690.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 690.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1304",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_7_left-rail_contact_3a416045_input_4b2a45",
          "source": "rail_left_7",
          "sourceHandle": "left-rail",
          "target": "contact_3a416045",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_3a416045_output_contact_0e23b517_input_3b7fd2",
          "source": "contact_3a416045",
          "sourceHandle": "output",
          "target": "contact_0e23b517",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_0e23b517_output_block_95394303_EN_f30b44",
          "source": "contact_0e23b517",
          "sourceHandle": "output",
          "target": "block_95394303",
          "targetHandle": "EN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_cc12bf2a_input_block_95394303_IN1_65da5e",
          "source": "var_cc12bf2a",
          "sourceHandle": "input",
          "target": "block_95394303",
          "targetHandle": "IN1",
          "type": "smoothstep"
        },
        {
          "id": "e_var_ac623e81_input_block_95394303_IN2_86d4a7",
          "source": "var_ac623e81",
          "sourceHandle": "input",
          "target": "block_95394303",
          "targetHandle": "IN2",
          "type": "smoothstep"
        },
        {
          "id": "e_block_95394303_OUT_var_ee88c73a_output_b0e84f",
          "source": "block_95394303",
          "sourceHandle": "OUT",
          "target": "var_ee88c73a",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_95394303_ENO_block_7804684f_EN_5f9680",
          "source": "block_95394303",
          "sourceHandle": "ENO",
          "target": "block_7804684f",
          "targetHandle": "EN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_1de9bf7f_input_block_7804684f_IN1_ea4861",
          "source": "var_1de9bf7f",
          "sourceHandle": "input",
          "target": "block_7804684f",
          "targetHandle": "IN1",
          "type": "smoothstep"
        },
        {
          "id": "e_var_d3a4341b_input_block_7804684f_IN2_f40ac9",
          "source": "var_d3a4341b",
          "sourceHandle": "input",
          "target": "block_7804684f",
          "targetHandle": "IN2",
          "type": "smoothstep"
        },
        {
          "id": "e_block_7804684f_OUT_var_e94892bd_output_f94ec1",
          "source": "block_7804684f",
          "sourceHandle": "OUT",
          "target": "var_e94892bd",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_7804684f_ENO_rail_right_7_ac6f51",
          "source": "block_7804684f",
          "sourceHandle": "ENO",
          "target": "rail_right_7",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_8_1cadea93",
      "comment": "Latch Blue detection (mutually exclusive)",
      "defaultBounds": [
        400.79999999999995,
        69
      ],
      "reactFlowViewport": [
        400.79999999999995,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_8",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1305",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_17838067",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1306",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_8f434223",
          "type": "contact",
          "position": {
            "x": 129.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1307",
            "variant": "negated",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_0fc5e1ce",
          "type": "contact",
          "position": {
            "x": 207.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 207.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 229.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 207.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 229.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 207.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 229.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1308",
            "variant": "default",
            "variable": {
              "name": "V_GE_1"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_0bd9d3d2",
          "type": "contact",
          "position": {
            "x": 274.6,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 274.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 296.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 274.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 296.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 274.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 296.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1309",
            "variant": "default",
            "variable": {
              "name": "V_LE_3"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_5d708fc5",
          "type": "coil",
          "position": {
            "x": 349,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 349,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 371,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 349,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 371,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 349,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 371,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1310",
            "variant": "set",
            "variable": {
              "name": "Det_Blue"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_8",
          "type": "powerRail",
          "position": {
            "x": 400.79999999999995,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 400.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 400.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 400.79999999999995,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1311",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_8_left-rail_contact_17838067_input_c1cc44",
          "source": "rail_left_8",
          "sourceHandle": "left-rail",
          "target": "contact_17838067",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_17838067_output_contact_8f434223_input_71b135",
          "source": "contact_17838067",
          "sourceHandle": "output",
          "target": "contact_8f434223",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_8f434223_output_contact_0fc5e1ce_input_7d6984",
          "source": "contact_8f434223",
          "sourceHandle": "output",
          "target": "contact_0fc5e1ce",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_0fc5e1ce_output_contact_0bd9d3d2_input_baa052",
          "source": "contact_0fc5e1ce",
          "sourceHandle": "output",
          "target": "contact_0bd9d3d2",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_0bd9d3d2_output_coil_5d708fc5_input_ddd0b2",
          "source": "contact_0bd9d3d2",
          "sourceHandle": "output",
          "target": "coil_5d708fc5",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_5d708fc5_output_rail_right_8_ee9653",
          "source": "coil_5d708fc5",
          "sourceHandle": "output",
          "target": "rail_right_8",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_9_c06ab468",
      "comment": "Vision range check for Green (4..6)",
      "defaultBounds": [
        690.4,
        121
      ],
      "reactFlowViewport": [
        690.4,
        141
      ],
      "nodes": [
        {
          "id": "rail_left_9",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1312",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_42fea9be",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1313",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_7afee950",
          "type": "contact",
          "position": {
            "x": 129.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1314",
            "variant": "negated",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_dd4ec777",
          "type": "block",
          "position": {
            "x": 287.8,
            "y": 19
          },
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              }
            ],
            "outputHandles": [
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 287.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 363.4,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              }
            },
            "numericId": "1315",
            "variant": {
              "name": "GE",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vision_Val"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "4"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "V_GE_4"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_5a312716",
          "type": "variable",
          "position": {
            "x": 198.8,
            "y": 56
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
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
                  "x": 275.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 275.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 275.8,
                "y": 65
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1316",
            "variant": "input",
            "variable": {
              "name": "Vision_Val"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_dd4ec777",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_9e07f5e9",
          "type": "variable",
          "position": {
            "x": 198.8,
            "y": 87
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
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
                  "x": 275.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 275.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 275.8,
                "y": 96
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1317",
            "variant": "input",
            "variable": {
              "name": "4"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_dd4ec777",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_5f48e66e",
          "type": "variable",
          "position": {
            "x": 375.4,
            "y": 56
          },
          "width": 48.199999999999996,
          "height": 18,
          "measured": {
            "width": 48.199999999999996,
            "height": 18
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 375.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 375.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 375.4,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1318",
            "variant": "output",
            "variable": {
              "name": "V_GE_4"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_dd4ec777",
              "handleId": "OUT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_99317ddb",
          "type": "block",
          "position": {
            "x": 540.6,
            "y": 19
          },
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              }
            ],
            "outputHandles": [
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 540.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 616.2,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              }
            },
            "numericId": "1319",
            "variant": {
              "name": "LE",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vision_Val"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "6"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "V_LE_6"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_d81a8275",
          "type": "variable",
          "position": {
            "x": 451.6,
            "y": 56
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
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
                  "x": 528.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 528.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 528.6,
                "y": 65
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1320",
            "variant": "input",
            "variable": {
              "name": "Vision_Val"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_99317ddb",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_fbd46752",
          "type": "variable",
          "position": {
            "x": 451.6,
            "y": 87
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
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
                  "x": 528.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 528.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 528.6,
                "y": 96
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1321",
            "variant": "input",
            "variable": {
              "name": "6"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_99317ddb",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_d870b355",
          "type": "variable",
          "position": {
            "x": 628.2,
            "y": 56
          },
          "width": 48.199999999999996,
          "height": 18,
          "measured": {
            "width": 48.199999999999996,
            "height": 18
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 628.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 628.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 628.2,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1322",
            "variant": "output",
            "variable": {
              "name": "V_LE_6"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_99317ddb",
              "handleId": "OUT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_9",
          "type": "powerRail",
          "position": {
            "x": 690.4,
            "y": 0
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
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
                  "x": 690.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 690.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 690.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1323",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_9_left-rail_contact_42fea9be_input_c90232",
          "source": "rail_left_9",
          "sourceHandle": "left-rail",
          "target": "contact_42fea9be",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_42fea9be_output_contact_7afee950_input_6de900",
          "source": "contact_42fea9be",
          "sourceHandle": "output",
          "target": "contact_7afee950",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_7afee950_output_block_dd4ec777_EN_fac4a1",
          "source": "contact_7afee950",
          "sourceHandle": "output",
          "target": "block_dd4ec777",
          "targetHandle": "EN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_5a312716_input_block_dd4ec777_IN1_52591e",
          "source": "var_5a312716",
          "sourceHandle": "input",
          "target": "block_dd4ec777",
          "targetHandle": "IN1",
          "type": "smoothstep"
        },
        {
          "id": "e_var_9e07f5e9_input_block_dd4ec777_IN2_c89939",
          "source": "var_9e07f5e9",
          "sourceHandle": "input",
          "target": "block_dd4ec777",
          "targetHandle": "IN2",
          "type": "smoothstep"
        },
        {
          "id": "e_block_dd4ec777_OUT_var_5f48e66e_output_3969bb",
          "source": "block_dd4ec777",
          "sourceHandle": "OUT",
          "target": "var_5f48e66e",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_dd4ec777_ENO_block_99317ddb_EN_e3b804",
          "source": "block_dd4ec777",
          "sourceHandle": "ENO",
          "target": "block_99317ddb",
          "targetHandle": "EN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_d81a8275_input_block_99317ddb_IN1_6a7c21",
          "source": "var_d81a8275",
          "sourceHandle": "input",
          "target": "block_99317ddb",
          "targetHandle": "IN1",
          "type": "smoothstep"
        },
        {
          "id": "e_var_fbd46752_input_block_99317ddb_IN2_5228b2",
          "source": "var_fbd46752",
          "sourceHandle": "input",
          "target": "block_99317ddb",
          "targetHandle": "IN2",
          "type": "smoothstep"
        },
        {
          "id": "e_block_99317ddb_OUT_var_d870b355_output_719db9",
          "source": "block_99317ddb",
          "sourceHandle": "OUT",
          "target": "var_d870b355",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_99317ddb_ENO_rail_right_9_fde3a5",
          "source": "block_99317ddb",
          "sourceHandle": "ENO",
          "target": "rail_right_9",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_10_96744a74",
      "comment": "Latch Green detection",
      "defaultBounds": [
        408,
        69
      ],
      "reactFlowViewport": [
        408,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_10",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1324",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_feb123a8",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1325",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_926e7fcf",
          "type": "contact",
          "position": {
            "x": 129.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1326",
            "variant": "negated",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_0f1daee5",
          "type": "contact",
          "position": {
            "x": 207.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 207.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 229.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 207.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 229.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 207.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 229.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1327",
            "variant": "default",
            "variable": {
              "name": "V_GE_4"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_c6e5106c",
          "type": "contact",
          "position": {
            "x": 274.6,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 274.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 296.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 274.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 296.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 274.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 296.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1328",
            "variant": "default",
            "variable": {
              "name": "V_LE_6"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_b5f90ca4",
          "type": "coil",
          "position": {
            "x": 352.59999999999997,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 352.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 374.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 352.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 374.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 352.59999999999997,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 374.59999999999997,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1329",
            "variant": "set",
            "variable": {
              "name": "Det_Green"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_10",
          "type": "powerRail",
          "position": {
            "x": 408,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 408,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 408,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 408,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1330",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_10_left-rail_contact_feb123a8_input_b871c6",
          "source": "rail_left_10",
          "sourceHandle": "left-rail",
          "target": "contact_feb123a8",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_feb123a8_output_contact_926e7fcf_input_26abd3",
          "source": "contact_feb123a8",
          "sourceHandle": "output",
          "target": "contact_926e7fcf",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_926e7fcf_output_contact_0f1daee5_input_c35bba",
          "source": "contact_926e7fcf",
          "sourceHandle": "output",
          "target": "contact_0f1daee5",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_0f1daee5_output_contact_c6e5106c_input_a376cd",
          "source": "contact_0f1daee5",
          "sourceHandle": "output",
          "target": "contact_c6e5106c",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_c6e5106c_output_coil_b5f90ca4_input_65a65b",
          "source": "contact_c6e5106c",
          "sourceHandle": "output",
          "target": "coil_b5f90ca4",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_b5f90ca4_output_rail_right_10_d195ae",
          "source": "coil_b5f90ca4",
          "sourceHandle": "output",
          "target": "rail_right_10",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_11_831b9cc0",
      "comment": "Vision range check for Metal (7..9)",
      "defaultBounds": [
        690.4,
        121
      ],
      "reactFlowViewport": [
        690.4,
        141
      ],
      "nodes": [
        {
          "id": "rail_left_11",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1331",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_ae627cd3",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1332",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_4babb24e",
          "type": "contact",
          "position": {
            "x": 129.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1333",
            "variant": "negated",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_00bb1c1f",
          "type": "block",
          "position": {
            "x": 287.8,
            "y": 19
          },
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              }
            ],
            "outputHandles": [
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 363.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 287.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 363.4,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              }
            },
            "numericId": "1334",
            "variant": {
              "name": "GE",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vision_Val"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "7"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "V_GE_7"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_99fea002",
          "type": "variable",
          "position": {
            "x": 198.8,
            "y": 56
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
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
                  "x": 275.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 275.8,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 275.8,
                "y": 65
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1335",
            "variant": "input",
            "variable": {
              "name": "Vision_Val"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_00bb1c1f",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_703aaba8",
          "type": "variable",
          "position": {
            "x": 198.8,
            "y": 87
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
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
                  "x": 275.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 275.8,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 275.8,
                "y": 96
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1336",
            "variant": "input",
            "variable": {
              "name": "7"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_00bb1c1f",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_83eaf93e",
          "type": "variable",
          "position": {
            "x": 375.4,
            "y": 56
          },
          "width": 48.199999999999996,
          "height": 18,
          "measured": {
            "width": 48.199999999999996,
            "height": 18
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 375.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 375.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 375.4,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1337",
            "variant": "output",
            "variable": {
              "name": "V_GE_7"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_00bb1c1f",
              "handleId": "OUT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_f0d7e39a",
          "type": "block",
          "position": {
            "x": 540.6,
            "y": 19
          },
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 540.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              }
            ],
            "outputHandles": [
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 616.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 540.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 616.2,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              }
            },
            "numericId": "1338",
            "variant": {
              "name": "LE",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vision_Val"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "9"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "V_LE_9"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_9952ed47",
          "type": "variable",
          "position": {
            "x": 451.6,
            "y": 56
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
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
                  "x": 528.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 528.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 528.6,
                "y": 65
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1339",
            "variant": "input",
            "variable": {
              "name": "Vision_Val"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_f0d7e39a",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_a24b5a59",
          "type": "variable",
          "position": {
            "x": 451.6,
            "y": 87
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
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
                  "x": 528.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 528.6,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 528.6,
                "y": 96
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1340",
            "variant": "input",
            "variable": {
              "name": "9"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_f0d7e39a",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_5df14331",
          "type": "variable",
          "position": {
            "x": 628.2,
            "y": 56
          },
          "width": 48.199999999999996,
          "height": 18,
          "measured": {
            "width": 48.199999999999996,
            "height": 18
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 628.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 628.2,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 628.2,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1341",
            "variant": "output",
            "variable": {
              "name": "V_LE_9"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_f0d7e39a",
              "handleId": "OUT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_11",
          "type": "powerRail",
          "position": {
            "x": 690.4,
            "y": 0
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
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
                  "x": 690.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 690.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 690.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1342",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_11_left-rail_contact_ae627cd3_input_612c74",
          "source": "rail_left_11",
          "sourceHandle": "left-rail",
          "target": "contact_ae627cd3",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_ae627cd3_output_contact_4babb24e_input_1241ed",
          "source": "contact_ae627cd3",
          "sourceHandle": "output",
          "target": "contact_4babb24e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_4babb24e_output_block_00bb1c1f_EN_c2fc08",
          "source": "contact_4babb24e",
          "sourceHandle": "output",
          "target": "block_00bb1c1f",
          "targetHandle": "EN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_99fea002_input_block_00bb1c1f_IN1_3cc4c8",
          "source": "var_99fea002",
          "sourceHandle": "input",
          "target": "block_00bb1c1f",
          "targetHandle": "IN1",
          "type": "smoothstep"
        },
        {
          "id": "e_var_703aaba8_input_block_00bb1c1f_IN2_35ce34",
          "source": "var_703aaba8",
          "sourceHandle": "input",
          "target": "block_00bb1c1f",
          "targetHandle": "IN2",
          "type": "smoothstep"
        },
        {
          "id": "e_block_00bb1c1f_OUT_var_83eaf93e_output_c47f24",
          "source": "block_00bb1c1f",
          "sourceHandle": "OUT",
          "target": "var_83eaf93e",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_00bb1c1f_ENO_block_f0d7e39a_EN_e8eeab",
          "source": "block_00bb1c1f",
          "sourceHandle": "ENO",
          "target": "block_f0d7e39a",
          "targetHandle": "EN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_9952ed47_input_block_f0d7e39a_IN1_63d633",
          "source": "var_9952ed47",
          "sourceHandle": "input",
          "target": "block_f0d7e39a",
          "targetHandle": "IN1",
          "type": "smoothstep"
        },
        {
          "id": "e_var_a24b5a59_input_block_f0d7e39a_IN2_fa3da0",
          "source": "var_a24b5a59",
          "sourceHandle": "input",
          "target": "block_f0d7e39a",
          "targetHandle": "IN2",
          "type": "smoothstep"
        },
        {
          "id": "e_block_f0d7e39a_OUT_var_5df14331_output_da182b",
          "source": "block_f0d7e39a",
          "sourceHandle": "OUT",
          "target": "var_5df14331",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_f0d7e39a_ENO_rail_right_11_1ce7ea",
          "source": "block_f0d7e39a",
          "sourceHandle": "ENO",
          "target": "rail_right_11",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_12_4140da7a",
      "comment": "Latch Metal detection",
      "defaultBounds": [
        408,
        69
      ],
      "reactFlowViewport": [
        408,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_12",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1343",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_2478009e",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1344",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_f4b72076",
          "type": "contact",
          "position": {
            "x": 129.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1345",
            "variant": "negated",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_0d6ed4f6",
          "type": "contact",
          "position": {
            "x": 207.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 207.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 229.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 207.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 229.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 207.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 229.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1346",
            "variant": "default",
            "variable": {
              "name": "V_GE_7"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_4c2f064c",
          "type": "contact",
          "position": {
            "x": 274.6,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 274.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 296.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 274.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 296.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 274.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 296.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1347",
            "variant": "default",
            "variable": {
              "name": "V_LE_9"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_2029a886",
          "type": "coil",
          "position": {
            "x": 352.59999999999997,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 352.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 374.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 352.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 374.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 352.59999999999997,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 374.59999999999997,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1348",
            "variant": "set",
            "variable": {
              "name": "Det_Metal"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_12",
          "type": "powerRail",
          "position": {
            "x": 408,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 408,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 408,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 408,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1349",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_12_left-rail_contact_2478009e_input_837813",
          "source": "rail_left_12",
          "sourceHandle": "left-rail",
          "target": "contact_2478009e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_2478009e_output_contact_f4b72076_input_93e72b",
          "source": "contact_2478009e",
          "sourceHandle": "output",
          "target": "contact_f4b72076",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_f4b72076_output_contact_0d6ed4f6_input_34ddc5",
          "source": "contact_f4b72076",
          "sourceHandle": "output",
          "target": "contact_0d6ed4f6",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_0d6ed4f6_output_contact_4c2f064c_input_e33dc5",
          "source": "contact_0d6ed4f6",
          "sourceHandle": "output",
          "target": "contact_4c2f064c",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_4c2f064c_output_coil_2029a886_input_2605d2",
          "source": "contact_4c2f064c",
          "sourceHandle": "output",
          "target": "coil_2029a886",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_2029a886_output_rail_right_12_ebd8fa",
          "source": "coil_2029a886",
          "sourceHandle": "output",
          "target": "rail_right_12",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_13_b7115a76",
      "comment": "Check if Vision sensor is clear (Vision_Val == 0)",
      "defaultBounds": [
        392,
        121
      ],
      "reactFlowViewport": [
        392,
        141
      ],
      "nodes": [
        {
          "id": "rail_left_13",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1350",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_9b9e2544",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1351",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_a151df02",
          "type": "block",
          "position": {
            "x": 199,
            "y": 19
          },
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 199,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 199,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 199,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 274.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 274.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 199,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 199,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 199,
                  "y": 96
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              }
            ],
            "outputHandles": [
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 274.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 274.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 199,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 274.6,
                "y": 47
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              }
            },
            "numericId": "1352",
            "variant": {
              "name": "EQ",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Vision_Val"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "0"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "Vision_Clear"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_3df2aa4a",
          "type": "variable",
          "position": {
            "x": 110,
            "y": 56
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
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
                  "x": 187,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 187,
                  "y": 65
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 187,
                "y": 65
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1353",
            "variant": "input",
            "variable": {
              "name": "Vision_Val"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_a151df02",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_7a9863b1",
          "type": "variable",
          "position": {
            "x": 110,
            "y": 87
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
            "height": 18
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
                  "x": 187,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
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
                  "x": 187,
                  "y": 96
                },
                "relPosition": {
                  "x": 77,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 187,
                "y": 96
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "1354",
            "variant": "input",
            "variable": {
              "name": "0"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_a151df02",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_5f064788",
          "type": "variable",
          "position": {
            "x": 286.6,
            "y": 56
          },
          "width": 91.39999999999999,
          "height": 18,
          "measured": {
            "width": 91.39999999999999,
            "height": 18
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 286.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 286.6,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 286.6,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1355",
            "variant": "output",
            "variable": {
              "name": "Vision_Clear"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_a151df02",
              "handleId": "OUT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_13",
          "type": "powerRail",
          "position": {
            "x": 392,
            "y": 0
          },
          "width": 0,
          "height": 121,
          "measured": {
            "width": 0,
            "height": 121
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
                  "x": 392,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 392,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 392,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1356",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_13_left-rail_contact_9b9e2544_input_afdc8c",
          "source": "rail_left_13",
          "sourceHandle": "left-rail",
          "target": "contact_9b9e2544",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_9b9e2544_output_block_a151df02_EN_212977",
          "source": "contact_9b9e2544",
          "sourceHandle": "output",
          "target": "block_a151df02",
          "targetHandle": "EN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_3df2aa4a_input_block_a151df02_IN1_666ba0",
          "source": "var_3df2aa4a",
          "sourceHandle": "input",
          "target": "block_a151df02",
          "targetHandle": "IN1",
          "type": "smoothstep"
        },
        {
          "id": "e_var_7a9863b1_input_block_a151df02_IN2_2efb5d",
          "source": "var_7a9863b1",
          "sourceHandle": "input",
          "target": "block_a151df02",
          "targetHandle": "IN2",
          "type": "smoothstep"
        },
        {
          "id": "e_block_a151df02_OUT_var_5f064788_output_747ea0",
          "source": "block_a151df02",
          "sourceHandle": "OUT",
          "target": "var_5f064788",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_a151df02_ENO_rail_right_13_8bb76c",
          "source": "block_a151df02",
          "sourceHandle": "ENO",
          "target": "rail_right_13",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_14_b51edfe8",
      "comment": "Delay 450ms after item clears Vision sensor so it passes StopBlade before raising blade",
      "defaultBounds": [
        295.2,
        69
      ],
      "reactFlowViewport": [
        1157,
        292
      ],
      "nodes": [
        {
          "id": "rail_left_14",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1357",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_639b8d87",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1358",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_54a73857",
          "type": "contact",
          "position": {
            "x": 129.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 129.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 151.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 129.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 151.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1359",
            "variant": "negated",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_3f0d9174",
          "type": "contact",
          "position": {
            "x": 229,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 229,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 251,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 229,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 251,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 229,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 251,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1360",
            "variant": "default",
            "variable": {
              "name": "Vision_Clear"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_open_124565bb",
          "type": "parallel",
          "position": {
            "x": 425,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 425,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 429,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 427,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 427,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "x": 425,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 427,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 429,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 427,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 425,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 429,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 427,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "parallelOutputConnector": {
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 427,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "numericId": "1361",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_7a695050",
          "type": "contact",
          "position": {
            "x": 475,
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
                  "x": 475,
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
                  "x": 499,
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
                  "x": 475,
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
                  "x": 499,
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
                "x": 475,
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
                "x": 499,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1362",
            "variant": "default",
            "variable": {
              "name": "Det_Blue"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_86837d22",
          "type": "contact",
          "position": {
            "x": 475,
            "y": 158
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
                  "x": 475,
                  "y": 170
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
                  "x": 499,
                  "y": 170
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
                  "x": 475,
                  "y": 170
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
                  "x": 499,
                  "y": 170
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
                "x": 475,
                "y": 170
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
                "x": 499,
                "y": 170
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1363",
            "variant": "default",
            "variable": {
              "name": "Det_Green"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_c9272f61",
          "type": "contact",
          "position": {
            "x": 475,
            "y": 248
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
                  "x": 475,
                  "y": 260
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
                  "x": 499,
                  "y": 260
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
                  "x": 475,
                  "y": 260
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
                  "x": 499,
                  "y": 260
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
                "x": 475,
                "y": 260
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
                "x": 499,
                "y": 260
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1364",
            "variant": "default",
            "variable": {
              "name": "Det_Metal"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_close_ed73efc2",
          "type": "parallel",
          "position": {
            "x": 609,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 609,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 613,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 611,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 611,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "x": 609,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 611,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 613,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 611,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 609,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 613,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 611,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "parallelOutputConnector": {
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 611,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "numericId": "1365",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_b99d5833",
          "type": "block",
          "position": {
            "x": 823,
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
                  "x": 823,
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
                  "x": 823,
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
                  "x": 1039,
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
                  "x": 1039,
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
                  "x": 823,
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
                  "x": 823,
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
                  "x": 1039,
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
                  "x": 1039,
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
                "x": 823,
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
                "x": 1039,
                "y": 80
              },
              "relPosition": {
                "x": 216,
                "y": 36
              }
            },
            "numericId": "1366",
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
              "name": "T_Clear_Blade"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#450ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_bac90131",
          "type": "variable",
          "position": {
            "x": 719,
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
                  "x": 799,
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
                  "x": 799,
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
                "x": 799,
                "y": 120
              },
              "relPosition": {
                "x": 80,
                "y": 16
              }
            },
            "numericId": "1367",
            "variant": "input",
            "variable": {
              "name": "T#450ms"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_b99d5833",
              "handleId": "PT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_88e8d40f",
          "type": "coil",
          "position": {
            "x": 1129,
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
                  "x": 1129,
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
                  "x": 1157,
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
                  "x": 1129,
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
                  "x": 1157,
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
                "x": 1129,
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
                "x": 1157,
                "y": 80
              },
              "relPosition": {
                "x": 28,
                "y": 12
              }
            },
            "numericId": "1368",
            "variant": "default",
            "variable": {
              "name": "Release_Pulse"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_14",
          "type": "powerRail",
          "position": {
            "x": 295.2,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 295.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 295.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 295.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1369",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_14_left-rail_contact_639b8d87_input_89aee5",
          "source": "rail_left_14",
          "sourceHandle": "left-rail",
          "target": "contact_639b8d87",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_639b8d87_output_contact_54a73857_input_2a54ac",
          "source": "contact_639b8d87",
          "sourceHandle": "output",
          "target": "contact_54a73857",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_54a73857_output_contact_3f0d9174_input_7c0824",
          "source": "contact_54a73857",
          "sourceHandle": "output",
          "target": "contact_3f0d9174",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_3f0d9174_output_p_open_124565bb_input_af7881",
          "source": "contact_3f0d9174",
          "sourceHandle": "output",
          "target": "p_open_124565bb",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_124565bb_output-right_contact_7a695050_input_71586b",
          "source": "p_open_124565bb",
          "sourceHandle": "output-right",
          "target": "contact_7a695050",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_124565bb_output-down_contact_86837d22_input_95e88d",
          "source": "p_open_124565bb",
          "sourceHandle": "output-down",
          "target": "contact_86837d22",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_124565bb_output-down_contact_c9272f61_input_d3259b",
          "source": "p_open_124565bb",
          "sourceHandle": "output-down",
          "target": "contact_c9272f61",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_7a695050_output_p_close_ed73efc2_input_019a34",
          "source": "contact_7a695050",
          "sourceHandle": "output",
          "target": "p_close_ed73efc2",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_86837d22_output_p_close_ed73efc2_input-down_bd41d8",
          "source": "contact_86837d22",
          "sourceHandle": "output",
          "target": "p_close_ed73efc2",
          "targetHandle": "input-down",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_c9272f61_output_p_close_ed73efc2_input-down_b641fc",
          "source": "contact_c9272f61",
          "sourceHandle": "output",
          "target": "p_close_ed73efc2",
          "targetHandle": "input-down",
          "type": "smoothstep"
        },
        {
          "id": "e_p_close_ed73efc2_output-right_block_b99d5833_IN_fd4ec1",
          "source": "p_close_ed73efc2",
          "sourceHandle": "output-right",
          "target": "block_b99d5833",
          "targetHandle": "IN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_bac90131_input_block_b99d5833_PT_6a45f4",
          "source": "var_bac90131",
          "sourceHandle": "input",
          "target": "block_b99d5833",
          "targetHandle": "PT",
          "type": "smoothstep"
        },
        {
          "id": "e_block_b99d5833_Q_coil_88e8d40f_input_b51d90",
          "source": "block_b99d5833",
          "sourceHandle": "Q",
          "target": "coil_88e8d40f",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_88e8d40f_output_rail_right_14_0df382",
          "source": "coil_88e8d40f",
          "sourceHandle": "output",
          "target": "rail_right_14",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_15_d5f87997",
      "comment": "Activate Lane 1 (Blue) on item release",
      "defaultBounds": [
        316.79999999999995,
        69
      ],
      "reactFlowViewport": [
        316.79999999999995,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_15",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1370",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_c3858f45",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 47.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 69.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 47.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 69.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 47.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 69.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1371",
            "variant": "default",
            "variable": {
              "name": "Release_Pulse"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_c60b80e1",
          "type": "contact",
          "position": {
            "x": 147.39999999999998,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 147.39999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 169.39999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 147.39999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 169.39999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 147.39999999999998,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 169.39999999999998,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1372",
            "variant": "default",
            "variable": {
              "name": "Det_Blue"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_9298c08c",
          "type": "coil",
          "position": {
            "x": 247,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 247,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 247,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 269,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 247,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1373",
            "variant": "set",
            "variable": {
              "name": "Lane_1_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_15",
          "type": "powerRail",
          "position": {
            "x": 316.79999999999995,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 316.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 316.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 316.79999999999995,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1374",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_15_left-rail_contact_c3858f45_input_ebf782",
          "source": "rail_left_15",
          "sourceHandle": "left-rail",
          "target": "contact_c3858f45",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_c3858f45_output_contact_c60b80e1_input_868529",
          "source": "contact_c3858f45",
          "sourceHandle": "output",
          "target": "contact_c60b80e1",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_c60b80e1_output_coil_9298c08c_input_3ef659",
          "source": "contact_c60b80e1",
          "sourceHandle": "output",
          "target": "coil_9298c08c",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_9298c08c_output_rail_right_15_725379",
          "source": "coil_9298c08c",
          "sourceHandle": "output",
          "target": "rail_right_15",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_16_11802f6d",
      "comment": "Activate Lane 2 (Green) on item release (if not Blue)",
      "defaultBounds": [
        405.6,
        69
      ],
      "reactFlowViewport": [
        405.6,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_16",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1375",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_cdb05784",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 47.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 69.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 47.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 69.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 47.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 69.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1376",
            "variant": "default",
            "variable": {
              "name": "Release_Pulse"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_9635e4c2",
          "type": "contact",
          "position": {
            "x": 151,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 151,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 173,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 151,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 173,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 151,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 173,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1377",
            "variant": "default",
            "variable": {
              "name": "Det_Green"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_d1e30b3e",
          "type": "contact",
          "position": {
            "x": 236.2,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 236.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 258.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 236.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 258.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 236.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 258.2,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1378",
            "variant": "negated",
            "variable": {
              "name": "Det_Blue"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_e2b416a1",
          "type": "coil",
          "position": {
            "x": 335.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 335.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 357.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 335.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 357.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 335.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 357.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1379",
            "variant": "set",
            "variable": {
              "name": "Lane_2_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_16",
          "type": "powerRail",
          "position": {
            "x": 405.6,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 405.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 405.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 405.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1380",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_16_left-rail_contact_cdb05784_input_b4f0b8",
          "source": "rail_left_16",
          "sourceHandle": "left-rail",
          "target": "contact_cdb05784",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_cdb05784_output_contact_9635e4c2_input_c9518f",
          "source": "contact_cdb05784",
          "sourceHandle": "output",
          "target": "contact_9635e4c2",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_9635e4c2_output_contact_d1e30b3e_input_e44c31",
          "source": "contact_9635e4c2",
          "sourceHandle": "output",
          "target": "contact_d1e30b3e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_d1e30b3e_output_coil_e2b416a1_input_d64276",
          "source": "contact_d1e30b3e",
          "sourceHandle": "output",
          "target": "coil_e2b416a1",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_e2b416a1_output_rail_right_16_9d4fb4",
          "source": "coil_e2b416a1",
          "sourceHandle": "output",
          "target": "rail_right_16",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_17_b6fe3b27",
      "comment": "Activate Lane 3 (Metal) on item release (if not Blue/Green)",
      "defaultBounds": [
        494.4,
        69
      ],
      "reactFlowViewport": [
        494.4,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_17",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1381",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_145fd3a2",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 47.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 69.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 47.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 69.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 47.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 69.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1382",
            "variant": "default",
            "variable": {
              "name": "Release_Pulse"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_01fc3643",
          "type": "contact",
          "position": {
            "x": 151,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 151,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 173,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 151,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 173,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 151,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 173,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1383",
            "variant": "default",
            "variable": {
              "name": "Det_Metal"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_d23a27be",
          "type": "contact",
          "position": {
            "x": 236.2,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 236.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 258.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 236.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 258.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 236.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 258.2,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1384",
            "variant": "negated",
            "variable": {
              "name": "Det_Blue"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_f70e8a5c",
          "type": "contact",
          "position": {
            "x": 321.4,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 321.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 343.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 321.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 343.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 321.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 343.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1385",
            "variant": "negated",
            "variable": {
              "name": "Det_Green"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_01f2e533",
          "type": "coil",
          "position": {
            "x": 424.6,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 424.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 446.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 424.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 446.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 424.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 446.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1386",
            "variant": "set",
            "variable": {
              "name": "Lane_3_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_17",
          "type": "powerRail",
          "position": {
            "x": 494.4,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 494.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 494.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 494.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1387",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_17_left-rail_contact_145fd3a2_input_70e45b",
          "source": "rail_left_17",
          "sourceHandle": "left-rail",
          "target": "contact_145fd3a2",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_145fd3a2_output_contact_01fc3643_input_81cd8d",
          "source": "contact_145fd3a2",
          "sourceHandle": "output",
          "target": "contact_01fc3643",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_01fc3643_output_contact_d23a27be_input_b34584",
          "source": "contact_01fc3643",
          "sourceHandle": "output",
          "target": "contact_d23a27be",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_d23a27be_output_contact_f70e8a5c_input_2db7a1",
          "source": "contact_d23a27be",
          "sourceHandle": "output",
          "target": "contact_f70e8a5c",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_f70e8a5c_output_coil_01f2e533_input_f92fde",
          "source": "contact_f70e8a5c",
          "sourceHandle": "output",
          "target": "coil_01f2e533",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_01f2e533_output_rail_right_17_29c0dc",
          "source": "coil_01f2e533",
          "sourceHandle": "output",
          "target": "rail_right_17",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_18_d9aa0f7e",
      "comment": "Sort_Busy is active whenever any sorting lane is active",
      "defaultBounds": [
        0,
        20
      ],
      "reactFlowViewport": [
        389,
        292
      ],
      "nodes": [
        {
          "id": "rail_left_18",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1388",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_open_f3198912",
          "type": "parallel",
          "position": {
            "x": 83,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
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
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "y": 1
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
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
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 87,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "parallelOutputConnector": {
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "numericId": "1389",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_7918b25d",
          "type": "contact",
          "position": {
            "x": 133,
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
                  "x": 133,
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
                  "x": 157,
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
                  "x": 133,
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
                  "x": 157,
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
                "x": 133,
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
                "x": 157,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1390",
            "variant": "default",
            "variable": {
              "name": "Lane_1_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_a2a568ab",
          "type": "contact",
          "position": {
            "x": 133,
            "y": 158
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                "x": 133,
                "y": 170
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
                "x": 157,
                "y": 170
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1391",
            "variant": "default",
            "variable": {
              "name": "Lane_2_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_a4e40890",
          "type": "contact",
          "position": {
            "x": 133,
            "y": 248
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
                  "x": 133,
                  "y": 260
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
                  "x": 157,
                  "y": 260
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
                  "x": 133,
                  "y": 260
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
                  "x": 157,
                  "y": 260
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
                "x": 133,
                "y": 260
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
                "x": 157,
                "y": 260
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1392",
            "variant": "default",
            "variable": {
              "name": "Lane_3_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_close_b0c14033",
          "type": "parallel",
          "position": {
            "x": 267,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 267,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 271,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "parallelOutputConnector": {
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "numericId": "1393",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_e26fd302",
          "type": "coil",
          "position": {
            "x": 361,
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
                  "x": 361,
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
                  "x": 389,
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
                  "x": 361,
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
                  "x": 389,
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
                "x": 361,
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
                "x": 389,
                "y": 80
              },
              "relPosition": {
                "x": 28,
                "y": 12
              }
            },
            "numericId": "1394",
            "variant": "default",
            "variable": {
              "name": "Sort_Busy"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_18",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1395",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_18_left-rail_p_open_f3198912_input_4d0569",
          "source": "rail_left_18",
          "sourceHandle": "left-rail",
          "target": "p_open_f3198912",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_f3198912_output-right_contact_7918b25d_input_5a4431",
          "source": "p_open_f3198912",
          "sourceHandle": "output-right",
          "target": "contact_7918b25d",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_f3198912_output-down_contact_a2a568ab_input_bc1bb6",
          "source": "p_open_f3198912",
          "sourceHandle": "output-down",
          "target": "contact_a2a568ab",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_f3198912_output-down_contact_a4e40890_input_905022",
          "source": "p_open_f3198912",
          "sourceHandle": "output-down",
          "target": "contact_a4e40890",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_7918b25d_output_p_close_b0c14033_input_22823d",
          "source": "contact_7918b25d",
          "sourceHandle": "output",
          "target": "p_close_b0c14033",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_a2a568ab_output_p_close_b0c14033_input-down_39a11c",
          "source": "contact_a2a568ab",
          "sourceHandle": "output",
          "target": "p_close_b0c14033",
          "targetHandle": "input-down",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_a4e40890_output_p_close_b0c14033_input-down_ad922c",
          "source": "contact_a4e40890",
          "sourceHandle": "output",
          "target": "p_close_b0c14033",
          "targetHandle": "input-down",
          "type": "smoothstep"
        },
        {
          "id": "e_p_close_b0c14033_output-right_coil_e26fd302_input_8f09ad",
          "source": "p_close_b0c14033",
          "sourceHandle": "output-right",
          "target": "coil_e26fd302",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_e26fd302_output_rail_right_18_424d1b",
          "source": "coil_e26fd302",
          "sourceHandle": "output",
          "target": "rail_right_18",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_19_739585f1",
      "comment": "Lane 1 diverter arm turn (starts immediately; item is ~0.5s past blade)",
      "defaultBounds": [
        324,
        69
      ],
      "reactFlowViewport": [
        324,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_19",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1396",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_60627f57",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1397",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_a49dad41",
          "type": "contact",
          "position": {
            "x": 143.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1398",
            "variant": "default",
            "variable": {
              "name": "Lane_1_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_5f3a8485",
          "type": "coil",
          "position": {
            "x": 257.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 257.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 279.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 257.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 279.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 257.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 279.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1399",
            "variant": "default",
            "variable": {
              "name": "Sorter1_Turn"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_19",
          "type": "powerRail",
          "position": {
            "x": 324,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 324,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 324,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 324,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1400",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_19_left-rail_contact_60627f57_input_541b25",
          "source": "rail_left_19",
          "sourceHandle": "left-rail",
          "target": "contact_60627f57",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_60627f57_output_contact_a49dad41_input_ecfeb5",
          "source": "contact_60627f57",
          "sourceHandle": "output",
          "target": "contact_a49dad41",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_a49dad41_output_coil_5f3a8485_input_9a3edb",
          "source": "contact_a49dad41",
          "sourceHandle": "output",
          "target": "coil_5f3a8485",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_5f3a8485_output_rail_right_19_753efd",
          "source": "coil_5f3a8485",
          "sourceHandle": "output",
          "target": "rail_right_19",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_20_61fe3a00",
      "comment": "Lane 1 diverter belt",
      "defaultBounds": [
        324,
        69
      ],
      "reactFlowViewport": [
        324,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_20",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1401",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_28f4d910",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1402",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_3a25ccad",
          "type": "contact",
          "position": {
            "x": 143.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1403",
            "variant": "default",
            "variable": {
              "name": "Lane_1_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_12bb0ecc",
          "type": "coil",
          "position": {
            "x": 257.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 257.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 279.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 257.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 279.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 257.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 279.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1404",
            "variant": "default",
            "variable": {
              "name": "Sorter1_Belt"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_20",
          "type": "powerRail",
          "position": {
            "x": 324,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 324,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 324,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 324,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1405",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_20_left-rail_contact_28f4d910_input_5944ec",
          "source": "rail_left_20",
          "sourceHandle": "left-rail",
          "target": "contact_28f4d910",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_28f4d910_output_contact_3a25ccad_input_a81f30",
          "source": "contact_28f4d910",
          "sourceHandle": "output",
          "target": "contact_3a25ccad",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_3a25ccad_output_coil_12bb0ecc_input_16608e",
          "source": "contact_3a25ccad",
          "sourceHandle": "output",
          "target": "coil_12bb0ecc",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_12bb0ecc_output_rail_right_20_5be6b5",
          "source": "coil_12bb0ecc",
          "sourceHandle": "output",
          "target": "rail_right_20",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_21_2697956b",
      "comment": "Lane 1 timer completion",
      "defaultBounds": [
        496.20000000000005,
        95.2
      ],
      "reactFlowViewport": [
        496.20000000000005,
        115.2
      ],
      "nodes": [
        {
          "id": "rail_left_21",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1406",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_28374597",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1407",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_e0c40835",
          "type": "contact",
          "position": {
            "x": 143.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1408",
            "variant": "default",
            "variable": {
              "name": "Lane_1_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_e55188cc",
          "type": "block",
          "position": {
            "x": 302.2,
            "y": 24.200000000000003
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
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
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "IN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 302.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 364.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              }
            },
            "numericId": "1409",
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
              "name": "T_Lane1"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#2200ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_adc21315",
          "type": "variable",
          "position": {
            "x": 227.6,
            "y": 61.2
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
            "height": 18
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 290.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "1410",
            "variant": "input",
            "variable": {
              "name": "T#2200ms"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_e55188cc",
              "handleId": "PT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_ba28343d",
          "type": "coil",
          "position": {
            "x": 426.40000000000003,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 426.40000000000003,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 448.40000000000003,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 426.40000000000003,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 448.40000000000003,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 426.40000000000003,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 448.40000000000003,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1411",
            "variant": "reset",
            "variable": {
              "name": "Lane_1_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_21",
          "type": "powerRail",
          "position": {
            "x": 496.20000000000005,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 496.20000000000005,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 496.20000000000005,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "x": 496.20000000000005,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1412",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_21_left-rail_contact_28374597_input_950400",
          "source": "rail_left_21",
          "sourceHandle": "left-rail",
          "target": "contact_28374597",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_28374597_output_contact_e0c40835_input_c35e54",
          "source": "contact_28374597",
          "sourceHandle": "output",
          "target": "contact_e0c40835",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_e0c40835_output_block_e55188cc_IN_6835c9",
          "source": "contact_e0c40835",
          "sourceHandle": "output",
          "target": "block_e55188cc",
          "targetHandle": "IN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_adc21315_input_block_e55188cc_PT_1f0b82",
          "source": "var_adc21315",
          "sourceHandle": "input",
          "target": "block_e55188cc",
          "targetHandle": "PT",
          "type": "smoothstep"
        },
        {
          "id": "e_block_e55188cc_Q_coil_ba28343d_input_bc3aae",
          "source": "block_e55188cc",
          "sourceHandle": "Q",
          "target": "coil_ba28343d",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_ba28343d_output_rail_right_21_ffaa77",
          "source": "coil_ba28343d",
          "sourceHandle": "output",
          "target": "rail_right_21",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_22_7e4257d3",
      "comment": "Lane 2 diverter arm turn delay",
      "defaultBounds": [
        493.79999999999995,
        95.2
      ],
      "reactFlowViewport": [
        493.79999999999995,
        115.2
      ],
      "nodes": [
        {
          "id": "rail_left_22",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1413",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_2b343250",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1414",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_92d00496",
          "type": "contact",
          "position": {
            "x": 143.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1415",
            "variant": "default",
            "variable": {
              "name": "Lane_2_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_1853d446",
          "type": "block",
          "position": {
            "x": 302.2,
            "y": 24.200000000000003
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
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
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "IN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 302.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 364.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              }
            },
            "numericId": "1416",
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
              "name": "T_Lane2_On"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#1600ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_4a759fef",
          "type": "variable",
          "position": {
            "x": 227.6,
            "y": 61.2
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
            "height": 18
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 290.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "1417",
            "variant": "input",
            "variable": {
              "name": "T#1600ms"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_1853d446",
              "handleId": "PT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_ac10b313",
          "type": "coil",
          "position": {
            "x": 427.59999999999997,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 427.59999999999997,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 449.59999999999997,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 427.59999999999997,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 449.59999999999997,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 427.59999999999997,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 449.59999999999997,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1418",
            "variant": "default",
            "variable": {
              "name": "Sorter2_Turn"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_22",
          "type": "powerRail",
          "position": {
            "x": 493.79999999999995,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 493.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 493.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "x": 493.79999999999995,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1419",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_22_left-rail_contact_2b343250_input_b44712",
          "source": "rail_left_22",
          "sourceHandle": "left-rail",
          "target": "contact_2b343250",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_2b343250_output_contact_92d00496_input_e2cc99",
          "source": "contact_2b343250",
          "sourceHandle": "output",
          "target": "contact_92d00496",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_92d00496_output_block_1853d446_IN_88e118",
          "source": "contact_92d00496",
          "sourceHandle": "output",
          "target": "block_1853d446",
          "targetHandle": "IN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_4a759fef_input_block_1853d446_PT_180655",
          "source": "var_4a759fef",
          "sourceHandle": "input",
          "target": "block_1853d446",
          "targetHandle": "PT",
          "type": "smoothstep"
        },
        {
          "id": "e_block_1853d446_Q_coil_ac10b313_input_04766b",
          "source": "block_1853d446",
          "sourceHandle": "Q",
          "target": "coil_ac10b313",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_ac10b313_output_rail_right_22_7b85ce",
          "source": "coil_ac10b313",
          "sourceHandle": "output",
          "target": "rail_right_22",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_23_c0b35a8c",
      "comment": "Lane 2 diverter belt",
      "defaultBounds": [
        434.4,
        69
      ],
      "reactFlowViewport": [
        434.4,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_23",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1420",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_f04654f8",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1421",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_0f1aefab",
          "type": "contact",
          "position": {
            "x": 143.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1422",
            "variant": "default",
            "variable": {
              "name": "Lane_2_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_27fbc7fb",
          "type": "contact",
          "position": {
            "x": 257.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 257.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 279.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 257.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 279.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 257.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 279.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1423",
            "variant": "default",
            "variable": {
              "name": "Sorter2_Turn"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_d972dd8c",
          "type": "coil",
          "position": {
            "x": 368.2,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 368.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 390.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 368.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 390.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 368.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 390.2,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1424",
            "variant": "default",
            "variable": {
              "name": "Sorter2_Belt"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_23",
          "type": "powerRail",
          "position": {
            "x": 434.4,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 434.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 434.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 434.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1425",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_23_left-rail_contact_f04654f8_input_f4919e",
          "source": "rail_left_23",
          "sourceHandle": "left-rail",
          "target": "contact_f04654f8",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_f04654f8_output_contact_0f1aefab_input_66c181",
          "source": "contact_f04654f8",
          "sourceHandle": "output",
          "target": "contact_0f1aefab",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_0f1aefab_output_contact_27fbc7fb_input_7ae9e7",
          "source": "contact_0f1aefab",
          "sourceHandle": "output",
          "target": "contact_27fbc7fb",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_27fbc7fb_output_coil_d972dd8c_input_e7e931",
          "source": "contact_27fbc7fb",
          "sourceHandle": "output",
          "target": "coil_d972dd8c",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_d972dd8c_output_rail_right_23_82112c",
          "source": "coil_d972dd8c",
          "sourceHandle": "output",
          "target": "rail_right_23",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_24_abaa6496",
      "comment": "Lane 2 timer completion",
      "defaultBounds": [
        504.6,
        95.2
      ],
      "reactFlowViewport": [
        504.6,
        115.2
      ],
      "nodes": [
        {
          "id": "rail_left_24",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1426",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_642e7873",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1427",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_fb2f3c05",
          "type": "contact",
          "position": {
            "x": 143.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1428",
            "variant": "default",
            "variable": {
              "name": "Lane_2_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_6933ec32",
          "type": "block",
          "position": {
            "x": 302.2,
            "y": 24.200000000000003
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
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
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "IN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 302.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 364.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              }
            },
            "numericId": "1429",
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
              "name": "T_Lane2_Off"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#4800ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_e7cabaf7",
          "type": "variable",
          "position": {
            "x": 227.6,
            "y": 61.2
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
            "height": 18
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 290.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "1430",
            "variant": "input",
            "variable": {
              "name": "T#4800ms"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_6933ec32",
              "handleId": "PT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_3eec005a",
          "type": "coil",
          "position": {
            "x": 434.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 434.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 456.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 434.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 456.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 434.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 456.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1431",
            "variant": "reset",
            "variable": {
              "name": "Lane_2_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_24",
          "type": "powerRail",
          "position": {
            "x": 504.6,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 504.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 504.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "x": 504.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1432",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_24_left-rail_contact_642e7873_input_443ae9",
          "source": "rail_left_24",
          "sourceHandle": "left-rail",
          "target": "contact_642e7873",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_642e7873_output_contact_fb2f3c05_input_0a6e7d",
          "source": "contact_642e7873",
          "sourceHandle": "output",
          "target": "contact_fb2f3c05",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_fb2f3c05_output_block_6933ec32_IN_7d8276",
          "source": "contact_fb2f3c05",
          "sourceHandle": "output",
          "target": "block_6933ec32",
          "targetHandle": "IN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_e7cabaf7_input_block_6933ec32_PT_34a895",
          "source": "var_e7cabaf7",
          "sourceHandle": "input",
          "target": "block_6933ec32",
          "targetHandle": "PT",
          "type": "smoothstep"
        },
        {
          "id": "e_block_6933ec32_Q_coil_3eec005a_input_dc1620",
          "source": "block_6933ec32",
          "sourceHandle": "Q",
          "target": "coil_3eec005a",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_3eec005a_output_rail_right_24_609e7f",
          "source": "coil_3eec005a",
          "sourceHandle": "output",
          "target": "rail_right_24",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_25_e23fe678",
      "comment": "Lane 3 diverter arm turn delay",
      "defaultBounds": [
        493.79999999999995,
        95.2
      ],
      "reactFlowViewport": [
        493.79999999999995,
        115.2
      ],
      "nodes": [
        {
          "id": "rail_left_25",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1433",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_8722266b",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1434",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_22795155",
          "type": "contact",
          "position": {
            "x": 143.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1435",
            "variant": "default",
            "variable": {
              "name": "Lane_3_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_c17727f8",
          "type": "block",
          "position": {
            "x": 302.2,
            "y": 24.200000000000003
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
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
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "IN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 302.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 364.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              }
            },
            "numericId": "1436",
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
              "name": "T_Lane3_On"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#3800ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_d4ef5551",
          "type": "variable",
          "position": {
            "x": 227.6,
            "y": 61.2
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
            "height": 18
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 290.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "1437",
            "variant": "input",
            "variable": {
              "name": "T#3800ms"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_c17727f8",
              "handleId": "PT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_4f2be649",
          "type": "coil",
          "position": {
            "x": 427.59999999999997,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 427.59999999999997,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 449.59999999999997,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 427.59999999999997,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 449.59999999999997,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 427.59999999999997,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 449.59999999999997,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1438",
            "variant": "default",
            "variable": {
              "name": "Sorter3_Turn"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_25",
          "type": "powerRail",
          "position": {
            "x": 493.79999999999995,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 493.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 493.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "x": 493.79999999999995,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1439",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_25_left-rail_contact_8722266b_input_c0e4ed",
          "source": "rail_left_25",
          "sourceHandle": "left-rail",
          "target": "contact_8722266b",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_8722266b_output_contact_22795155_input_979129",
          "source": "contact_8722266b",
          "sourceHandle": "output",
          "target": "contact_22795155",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_22795155_output_block_c17727f8_IN_5a0a28",
          "source": "contact_22795155",
          "sourceHandle": "output",
          "target": "block_c17727f8",
          "targetHandle": "IN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_d4ef5551_input_block_c17727f8_PT_770be3",
          "source": "var_d4ef5551",
          "sourceHandle": "input",
          "target": "block_c17727f8",
          "targetHandle": "PT",
          "type": "smoothstep"
        },
        {
          "id": "e_block_c17727f8_Q_coil_4f2be649_input_923b75",
          "source": "block_c17727f8",
          "sourceHandle": "Q",
          "target": "coil_4f2be649",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_4f2be649_output_rail_right_25_6001e7",
          "source": "coil_4f2be649",
          "sourceHandle": "output",
          "target": "rail_right_25",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_26_91834b0a",
      "comment": "Lane 3 diverter belt",
      "defaultBounds": [
        434.4,
        69
      ],
      "reactFlowViewport": [
        434.4,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_26",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1440",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_ceca53e5",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1441",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_53727b7d",
          "type": "contact",
          "position": {
            "x": 143.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1442",
            "variant": "default",
            "variable": {
              "name": "Lane_3_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_53abfbc5",
          "type": "contact",
          "position": {
            "x": 257.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 257.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 279.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 257.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 279.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 257.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 279.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1443",
            "variant": "default",
            "variable": {
              "name": "Sorter3_Turn"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_f5aee296",
          "type": "coil",
          "position": {
            "x": 368.2,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 368.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 390.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 368.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 390.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 368.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 390.2,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1444",
            "variant": "default",
            "variable": {
              "name": "Sorter3_Belt"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_26",
          "type": "powerRail",
          "position": {
            "x": 434.4,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 434.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 434.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 434.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1445",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_26_left-rail_contact_ceca53e5_input_d0ffcd",
          "source": "rail_left_26",
          "sourceHandle": "left-rail",
          "target": "contact_ceca53e5",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_ceca53e5_output_contact_53727b7d_input_d2b3ff",
          "source": "contact_ceca53e5",
          "sourceHandle": "output",
          "target": "contact_53727b7d",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_53727b7d_output_contact_53abfbc5_input_496153",
          "source": "contact_53727b7d",
          "sourceHandle": "output",
          "target": "contact_53abfbc5",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_53abfbc5_output_coil_f5aee296_input_92a9fc",
          "source": "contact_53abfbc5",
          "sourceHandle": "output",
          "target": "coil_f5aee296",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_f5aee296_output_rail_right_26_9db438",
          "source": "coil_f5aee296",
          "sourceHandle": "output",
          "target": "rail_right_26",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_27_14ca1e3c",
      "comment": "Lane 3 timer completion",
      "defaultBounds": [
        504.6,
        95.2
      ],
      "reactFlowViewport": [
        504.6,
        115.2
      ],
      "nodes": [
        {
          "id": "rail_left_27",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1446",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_6cc5b1b2",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1447",
            "variant": "default",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_40d3c475",
          "type": "contact",
          "position": {
            "x": 143.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1448",
            "variant": "default",
            "variable": {
              "name": "Lane_3_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_dd46de89",
          "type": "block",
          "position": {
            "x": 302.2,
            "y": 24.200000000000003
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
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
                  "x": 302.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 302.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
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
                  "x": 364.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "ET",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 364.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "IN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 302.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 364.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              }
            },
            "numericId": "1449",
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
              "name": "T_Lane3_Off"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#7000ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_622aacc3",
          "type": "variable",
          "position": {
            "x": 227.6,
            "y": 61.2
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
            "height": 18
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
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
                  "x": 290.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 290.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "1450",
            "variant": "input",
            "variable": {
              "name": "T#7000ms"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_dd46de89",
              "handleId": "PT",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_af738956",
          "type": "coil",
          "position": {
            "x": 434.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 434.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 456.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 434.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 456.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 434.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 456.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1451",
            "variant": "reset",
            "variable": {
              "name": "Lane_3_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_27",
          "type": "powerRail",
          "position": {
            "x": 504.6,
            "y": 0
          },
          "width": 0,
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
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
                  "x": 504.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 504.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "x": 504.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1452",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_27_left-rail_contact_6cc5b1b2_input_42743f",
          "source": "rail_left_27",
          "sourceHandle": "left-rail",
          "target": "contact_6cc5b1b2",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_6cc5b1b2_output_contact_40d3c475_input_d1b5b5",
          "source": "contact_6cc5b1b2",
          "sourceHandle": "output",
          "target": "contact_40d3c475",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_40d3c475_output_block_dd46de89_IN_91dbee",
          "source": "contact_40d3c475",
          "sourceHandle": "output",
          "target": "block_dd46de89",
          "targetHandle": "IN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_622aacc3_input_block_dd46de89_PT_b51576",
          "source": "var_622aacc3",
          "sourceHandle": "input",
          "target": "block_dd46de89",
          "targetHandle": "PT",
          "type": "smoothstep"
        },
        {
          "id": "e_block_dd46de89_Q_coil_af738956_input_d68e9b",
          "source": "block_dd46de89",
          "sourceHandle": "Q",
          "target": "coil_af738956",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_af738956_output_rail_right_27_8d6fe7",
          "source": "coil_af738956",
          "sourceHandle": "output",
          "target": "rail_right_27",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_28_2e3c6046",
      "comment": "Reset Blue latch on release or stop",
      "defaultBounds": [
        0,
        20
      ],
      "reactFlowViewport": [
        389,
        202
      ],
      "nodes": [
        {
          "id": "rail_left_28",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1453",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_open_d3f5c77f",
          "type": "parallel",
          "position": {
            "x": 83,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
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
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "y": 1
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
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
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 87,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "parallelOutputConnector": {
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "numericId": "1454",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_98678aa9",
          "type": "contact",
          "position": {
            "x": 133,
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
                  "x": 133,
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
                  "x": 157,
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
                  "x": 133,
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
                  "x": 157,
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
                "x": 133,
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
                "x": 157,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1455",
            "variant": "default",
            "variable": {
              "name": "Release_Pulse"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_73e4202d",
          "type": "contact",
          "position": {
            "x": 133,
            "y": 158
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                "x": 133,
                "y": 170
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
                "x": 157,
                "y": 170
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1456",
            "variant": "negated",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_close_5bf907b8",
          "type": "parallel",
          "position": {
            "x": 267,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 267,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 271,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "parallelOutputConnector": {
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "numericId": "1457",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_645c0319",
          "type": "coil",
          "position": {
            "x": 361,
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
                  "x": 361,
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
                  "x": 389,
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
                  "x": 361,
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
                  "x": 389,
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
                "x": 361,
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
                "x": 389,
                "y": 80
              },
              "relPosition": {
                "x": 28,
                "y": 12
              }
            },
            "numericId": "1458",
            "variant": "reset",
            "variable": {
              "name": "Det_Blue"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_28",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1459",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_28_left-rail_p_open_d3f5c77f_input_a56684",
          "source": "rail_left_28",
          "sourceHandle": "left-rail",
          "target": "p_open_d3f5c77f",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_d3f5c77f_output-right_contact_98678aa9_input_41f422",
          "source": "p_open_d3f5c77f",
          "sourceHandle": "output-right",
          "target": "contact_98678aa9",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_d3f5c77f_output-down_contact_73e4202d_input_b8f381",
          "source": "p_open_d3f5c77f",
          "sourceHandle": "output-down",
          "target": "contact_73e4202d",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_98678aa9_output_p_close_5bf907b8_input_04bbb1",
          "source": "contact_98678aa9",
          "sourceHandle": "output",
          "target": "p_close_5bf907b8",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_73e4202d_output_p_close_5bf907b8_input-down_c11253",
          "source": "contact_73e4202d",
          "sourceHandle": "output",
          "target": "p_close_5bf907b8",
          "targetHandle": "input-down",
          "type": "smoothstep"
        },
        {
          "id": "e_p_close_5bf907b8_output-right_coil_645c0319_input_89cf33",
          "source": "p_close_5bf907b8",
          "sourceHandle": "output-right",
          "target": "coil_645c0319",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_645c0319_output_rail_right_28_551c42",
          "source": "coil_645c0319",
          "sourceHandle": "output",
          "target": "rail_right_28",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_29_82dd6cd9",
      "comment": "Reset Green latch on release or stop",
      "defaultBounds": [
        0,
        20
      ],
      "reactFlowViewport": [
        389,
        202
      ],
      "nodes": [
        {
          "id": "rail_left_29",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1460",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_open_9f7fd0ee",
          "type": "parallel",
          "position": {
            "x": 83,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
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
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "y": 1
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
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
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 87,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "parallelOutputConnector": {
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "numericId": "1461",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_28ebeb8e",
          "type": "contact",
          "position": {
            "x": 133,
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
                  "x": 133,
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
                  "x": 157,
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
                  "x": 133,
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
                  "x": 157,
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
                "x": 133,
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
                "x": 157,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1462",
            "variant": "default",
            "variable": {
              "name": "Release_Pulse"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_b8f42076",
          "type": "contact",
          "position": {
            "x": 133,
            "y": 158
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                "x": 133,
                "y": 170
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
                "x": 157,
                "y": 170
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1463",
            "variant": "negated",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_close_71dcc2d9",
          "type": "parallel",
          "position": {
            "x": 267,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 267,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 271,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "parallelOutputConnector": {
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "numericId": "1464",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_c0b4be3e",
          "type": "coil",
          "position": {
            "x": 361,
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
                  "x": 361,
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
                  "x": 389,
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
                  "x": 361,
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
                  "x": 389,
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
                "x": 361,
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
                "x": 389,
                "y": 80
              },
              "relPosition": {
                "x": 28,
                "y": 12
              }
            },
            "numericId": "1465",
            "variant": "reset",
            "variable": {
              "name": "Det_Green"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_29",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1466",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_29_left-rail_p_open_9f7fd0ee_input_3d7bc2",
          "source": "rail_left_29",
          "sourceHandle": "left-rail",
          "target": "p_open_9f7fd0ee",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_9f7fd0ee_output-right_contact_28ebeb8e_input_bfafd6",
          "source": "p_open_9f7fd0ee",
          "sourceHandle": "output-right",
          "target": "contact_28ebeb8e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_9f7fd0ee_output-down_contact_b8f42076_input_fb35a3",
          "source": "p_open_9f7fd0ee",
          "sourceHandle": "output-down",
          "target": "contact_b8f42076",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_28ebeb8e_output_p_close_71dcc2d9_input_858a4e",
          "source": "contact_28ebeb8e",
          "sourceHandle": "output",
          "target": "p_close_71dcc2d9",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_b8f42076_output_p_close_71dcc2d9_input-down_e14277",
          "source": "contact_b8f42076",
          "sourceHandle": "output",
          "target": "p_close_71dcc2d9",
          "targetHandle": "input-down",
          "type": "smoothstep"
        },
        {
          "id": "e_p_close_71dcc2d9_output-right_coil_c0b4be3e_input_643022",
          "source": "p_close_71dcc2d9",
          "sourceHandle": "output-right",
          "target": "coil_c0b4be3e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_c0b4be3e_output_rail_right_29_94eba4",
          "source": "coil_c0b4be3e",
          "sourceHandle": "output",
          "target": "rail_right_29",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_30_58be5e93",
      "comment": "Reset Metal latch on release or stop",
      "defaultBounds": [
        0,
        20
      ],
      "reactFlowViewport": [
        389,
        202
      ],
      "nodes": [
        {
          "id": "rail_left_30",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1467",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_open_9f7b21dc",
          "type": "parallel",
          "position": {
            "x": 83,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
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
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "y": 1
                }
              },
              {
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 87,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 85,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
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
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 87,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "parallelOutputConnector": {
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 85,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "numericId": "1468",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_b83eaeaf",
          "type": "contact",
          "position": {
            "x": 133,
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
                  "x": 133,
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
                  "x": 157,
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
                  "x": 133,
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
                  "x": 157,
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
                "x": 133,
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
                "x": 157,
                "y": 80
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1469",
            "variant": "default",
            "variable": {
              "name": "Release_Pulse"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_145fd601",
          "type": "contact",
          "position": {
            "x": 133,
            "y": 158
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                  "x": 133,
                  "y": 170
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
                  "x": 157,
                  "y": 170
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
                "x": 133,
                "y": 170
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
                "x": 157,
                "y": 170
              },
              "relPosition": {
                "x": 24,
                "y": 12
              }
            },
            "numericId": "1470",
            "variant": "negated",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "p_close_f3da5961",
          "type": "parallel",
          "position": {
            "x": 267,
            "y": 79
          },
          "width": 4,
          "height": 2,
          "measured": {
            "width": 4,
            "height": 2
          },
          "draggable": false,
          "selectable": false,
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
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
                  "x": 267,
                  "y": 80
                },
                "relPosition": {
                  "x": 0,
                  "y": 1
                }
              },
              {
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 81
                },
                "relPosition": {
                  "x": 2,
                  "y": 2
                }
              }
            ],
            "outputHandles": [
              {
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 271,
                  "y": 80
                },
                "relPosition": {
                  "x": 4,
                  "y": 1
                }
              },
              {
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 269,
                  "y": 79
                },
                "relPosition": {
                  "x": 2,
                  "y": 0
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 267,
                "y": 80
              },
              "relPosition": {
                "x": 0,
                "y": 1
              }
            },
            "outputConnector": {
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 271,
                "y": 80
              },
              "relPosition": {
                "x": 4,
                "y": 1
              }
            },
            "parallelInputConnector": {
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 81
              },
              "relPosition": {
                "x": 2,
                "y": 2
              }
            },
            "parallelOutputConnector": {
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 269,
                "y": 79
              },
              "relPosition": {
                "x": 2,
                "y": 0
              }
            },
            "numericId": "1471",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_6ba0dd88",
          "type": "coil",
          "position": {
            "x": 361,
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
                  "x": 361,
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
                  "x": 389,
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
                  "x": 361,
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
                  "x": 389,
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
                "x": 361,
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
                "x": 389,
                "y": 80
              },
              "relPosition": {
                "x": 28,
                "y": 12
              }
            },
            "numericId": "1472",
            "variant": "reset",
            "variable": {
              "name": "Det_Metal"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_30",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 20,
          "measured": {
            "width": 0,
            "height": 20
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                  "x": 0,
                  "y": 8
                },
                "relPosition": {
                  "x": 0,
                  "y": 8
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
                "x": 0,
                "y": 8
              },
              "relPosition": {
                "x": 0,
                "y": 8
              }
            },
            "numericId": "1473",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_30_left-rail_p_open_9f7b21dc_input_7352f2",
          "source": "rail_left_30",
          "sourceHandle": "left-rail",
          "target": "p_open_9f7b21dc",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_9f7b21dc_output-right_contact_b83eaeaf_input_03fd30",
          "source": "p_open_9f7b21dc",
          "sourceHandle": "output-right",
          "target": "contact_b83eaeaf",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_p_open_9f7b21dc_output-down_contact_145fd601_input_73d90c",
          "source": "p_open_9f7b21dc",
          "sourceHandle": "output-down",
          "target": "contact_145fd601",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_b83eaeaf_output_p_close_f3da5961_input_baa649",
          "source": "contact_b83eaeaf",
          "sourceHandle": "output",
          "target": "p_close_f3da5961",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_145fd601_output_p_close_f3da5961_input-down_e26658",
          "source": "contact_145fd601",
          "sourceHandle": "output",
          "target": "p_close_f3da5961",
          "targetHandle": "input-down",
          "type": "smoothstep"
        },
        {
          "id": "e_p_close_f3da5961_output-right_coil_6ba0dd88_input_fdac81",
          "source": "p_close_f3da5961",
          "sourceHandle": "output-right",
          "target": "coil_6ba0dd88",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_6ba0dd88_output_rail_right_30_32f959",
          "source": "coil_6ba0dd88",
          "sourceHandle": "output",
          "target": "rail_right_30",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_31_6239a3a0",
      "comment": "Reset Lane 1 on Stop/Emergency Stop",
      "defaultBounds": [
        213.6,
        69
      ],
      "reactFlowViewport": [
        213.6,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_31",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1474",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_5b7507cf",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1475",
            "variant": "negated",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_af23b42e",
          "type": "coil",
          "position": {
            "x": 143.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1476",
            "variant": "reset",
            "variable": {
              "name": "Lane_1_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_31",
          "type": "powerRail",
          "position": {
            "x": 213.6,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 213.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 213.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 213.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1477",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_31_left-rail_contact_5b7507cf_input_526e46",
          "source": "rail_left_31",
          "sourceHandle": "left-rail",
          "target": "contact_5b7507cf",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_5b7507cf_output_coil_af23b42e_input_096df2",
          "source": "contact_5b7507cf",
          "sourceHandle": "output",
          "target": "coil_af23b42e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_af23b42e_output_rail_right_31_c14009",
          "source": "coil_af23b42e",
          "sourceHandle": "output",
          "target": "rail_right_31",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_32_82bb19c4",
      "comment": "Reset Lane 2 on Stop/Emergency Stop",
      "defaultBounds": [
        213.6,
        69
      ],
      "reactFlowViewport": [
        213.6,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_32",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1478",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_a69120da",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1479",
            "variant": "negated",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_50d65b69",
          "type": "coil",
          "position": {
            "x": 143.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1480",
            "variant": "reset",
            "variable": {
              "name": "Lane_2_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_32",
          "type": "powerRail",
          "position": {
            "x": 213.6,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 213.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 213.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 213.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1481",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_32_left-rail_contact_a69120da_input_8caeb5",
          "source": "rail_left_32",
          "sourceHandle": "left-rail",
          "target": "contact_a69120da",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_a69120da_output_coil_50d65b69_input_2ed2ce",
          "source": "contact_a69120da",
          "sourceHandle": "output",
          "target": "coil_50d65b69",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_50d65b69_output_rail_right_32_fc7f3b",
          "source": "coil_50d65b69",
          "sourceHandle": "output",
          "target": "rail_right_32",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_33_1b9a5448",
      "comment": "Reset Lane 3 on Stop/Emergency Stop",
      "defaultBounds": [
        213.6,
        69
      ],
      "reactFlowViewport": [
        213.6,
        89
      ],
      "nodes": [
        {
          "id": "rail_left_33",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1482",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_5c03a086",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1483",
            "variant": "negated",
            "variable": {
              "name": "System_Run"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "coil_b06f9ffe",
          "type": "coil",
          "position": {
            "x": 143.8,
            "y": 40
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 143.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 165.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 143.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 165.8,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1484",
            "variant": "reset",
            "variable": {
              "name": "Lane_3_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_33",
          "type": "powerRail",
          "position": {
            "x": 213.6,
            "y": 0
          },
          "width": 0,
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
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
                  "x": 213.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 213.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 213.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              }
            },
            "numericId": "1485",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_33_left-rail_contact_5c03a086_input_4e9d35",
          "source": "rail_left_33",
          "sourceHandle": "left-rail",
          "target": "contact_5c03a086",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_5c03a086_output_coil_b06f9ffe_input_c1277d",
          "source": "contact_5c03a086",
          "sourceHandle": "output",
          "target": "coil_b06f9ffe",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_coil_b06f9ffe_output_rail_right_33_a752df",
          "source": "coil_b06f9ffe",
          "sourceHandle": "output",
          "target": "rail_right_33",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_34_298aa98a",
      "comment": "Count Blue items (Lane 1)",
      "defaultBounds": [
        371.6,
        126.2
      ],
      "reactFlowViewport": [
        371.6,
        146.2
      ],
      "nodes": [
        {
          "id": "rail_left_34",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 126.2,
          "measured": {
            "width": 0,
            "height": 126.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1486",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_66215787",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 47.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 69.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 47.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 69.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 47.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 69.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1487",
            "variant": "default",
            "variable": {
              "name": "Lane_1_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_ec2e3cda",
          "type": "block",
          "position": {
            "x": 213.39999999999998,
            "y": 24.200000000000003
          },
          "width": 62.400000000000006,
          "height": 90,
          "measured": {
            "width": 62.400000000000006,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "CU",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "R",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "PV",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 275.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "CV",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 275.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "CU",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "R",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "PV",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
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
                  "x": 275.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "CV",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 275.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "CU",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 213.39999999999998,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 275.79999999999995,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              }
            },
            "numericId": "1488",
            "variant": {
              "name": "CTU",
              "type": "function-block",
              "variables": [
                {
                  "name": "CU",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "R",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PV",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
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
                  "name": "CV",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": "CTU_Blue"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PV",
                "type": "input",
                "variable": {
                  "name": "9999"
                }
              },
              {
                "handleId": "R",
                "type": "input",
                "variable": {
                  "name": "Reset_Btn"
                }
              },
              {
                "handleId": "CV",
                "type": "output",
                "variable": {
                  "name": "Counter_1"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_b9de54d8",
          "type": "variable",
          "position": {
            "x": 131.59999999999997,
            "y": 92.2
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
            "height": 18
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
                  "x": 201.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 201.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 201.39999999999998,
                "y": 101.2
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1489",
            "variant": "input",
            "variable": {
              "name": "9999"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_ec2e3cda",
              "handleId": "PV",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "INT"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_e29102e4",
          "type": "variable",
          "position": {
            "x": 131.59999999999997,
            "y": 61.2
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
            "height": 31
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
                  "x": 201.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 201.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 201.39999999999998,
                "y": 70.2
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1490",
            "variant": "input",
            "variable": {
              "name": "Reset_Btn"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_ec2e3cda",
              "handleId": "R",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_5ef03b7e",
          "type": "variable",
          "position": {
            "x": 287.79999999999995,
            "y": 61.2
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
            "height": 31
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 287.79999999999995,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1491",
            "variant": "output",
            "variable": {
              "name": "Counter_1"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_ec2e3cda",
              "handleId": "CV",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "INT"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_34",
          "type": "powerRail",
          "position": {
            "x": 371.6,
            "y": 0
          },
          "width": 0,
          "height": 126.2,
          "measured": {
            "width": 0,
            "height": 126.2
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
                  "x": 371.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 371.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "x": 371.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1492",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_34_left-rail_contact_66215787_input_30580a",
          "source": "rail_left_34",
          "sourceHandle": "left-rail",
          "target": "contact_66215787",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_66215787_output_block_ec2e3cda_CU_a6a2af",
          "source": "contact_66215787",
          "sourceHandle": "output",
          "target": "block_ec2e3cda",
          "targetHandle": "CU",
          "type": "smoothstep"
        },
        {
          "id": "e_var_b9de54d8_input_block_ec2e3cda_PV_6edc71",
          "source": "var_b9de54d8",
          "sourceHandle": "input",
          "target": "block_ec2e3cda",
          "targetHandle": "PV",
          "type": "smoothstep"
        },
        {
          "id": "e_var_e29102e4_input_block_ec2e3cda_R_e027bc",
          "source": "var_e29102e4",
          "sourceHandle": "input",
          "target": "block_ec2e3cda",
          "targetHandle": "R",
          "type": "smoothstep"
        },
        {
          "id": "e_block_ec2e3cda_CV_var_5ef03b7e_output_b5af49",
          "source": "block_ec2e3cda",
          "sourceHandle": "CV",
          "target": "var_5ef03b7e",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_ec2e3cda_Q_rail_right_34_2f1314",
          "source": "block_ec2e3cda",
          "sourceHandle": "Q",
          "target": "rail_right_34",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_35_9aa6b4c8",
      "comment": "Count Green items (Lane 2)",
      "defaultBounds": [
        371.6,
        126.2
      ],
      "reactFlowViewport": [
        371.6,
        146.2
      ],
      "nodes": [
        {
          "id": "rail_left_35",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 126.2,
          "measured": {
            "width": 0,
            "height": 126.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1493",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_a75c466e",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 47.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 69.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 47.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 69.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 47.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 69.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1494",
            "variant": "default",
            "variable": {
              "name": "Lane_2_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_fe244199",
          "type": "block",
          "position": {
            "x": 213.39999999999998,
            "y": 24.200000000000003
          },
          "width": 62.400000000000006,
          "height": 90,
          "measured": {
            "width": 62.400000000000006,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "CU",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "R",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "PV",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 275.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "CV",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 275.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "CU",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "R",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "PV",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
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
                  "x": 275.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "CV",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 275.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "CU",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 213.39999999999998,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 275.79999999999995,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              }
            },
            "numericId": "1495",
            "variant": {
              "name": "CTU",
              "type": "function-block",
              "variables": [
                {
                  "name": "CU",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "R",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PV",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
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
                  "name": "CV",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": "CTU_Green"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PV",
                "type": "input",
                "variable": {
                  "name": "9999"
                }
              },
              {
                "handleId": "R",
                "type": "input",
                "variable": {
                  "name": "Reset_Btn"
                }
              },
              {
                "handleId": "CV",
                "type": "output",
                "variable": {
                  "name": "Counter_2"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_6d6fab23",
          "type": "variable",
          "position": {
            "x": 131.59999999999997,
            "y": 92.2
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
            "height": 18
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
                  "x": 201.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 201.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 201.39999999999998,
                "y": 101.2
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1496",
            "variant": "input",
            "variable": {
              "name": "9999"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_fe244199",
              "handleId": "PV",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "INT"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_7f5b7dbe",
          "type": "variable",
          "position": {
            "x": 131.59999999999997,
            "y": 61.2
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
            "height": 31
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
                  "x": 201.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 201.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 201.39999999999998,
                "y": 70.2
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1497",
            "variant": "input",
            "variable": {
              "name": "Reset_Btn"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_fe244199",
              "handleId": "R",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_c55c83af",
          "type": "variable",
          "position": {
            "x": 287.79999999999995,
            "y": 61.2
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
            "height": 31
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 287.79999999999995,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1498",
            "variant": "output",
            "variable": {
              "name": "Counter_2"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_fe244199",
              "handleId": "CV",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "INT"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_35",
          "type": "powerRail",
          "position": {
            "x": 371.6,
            "y": 0
          },
          "width": 0,
          "height": 126.2,
          "measured": {
            "width": 0,
            "height": 126.2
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
                  "x": 371.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 371.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "x": 371.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1499",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_35_left-rail_contact_a75c466e_input_599ce7",
          "source": "rail_left_35",
          "sourceHandle": "left-rail",
          "target": "contact_a75c466e",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_a75c466e_output_block_fe244199_CU_cfe70e",
          "source": "contact_a75c466e",
          "sourceHandle": "output",
          "target": "block_fe244199",
          "targetHandle": "CU",
          "type": "smoothstep"
        },
        {
          "id": "e_var_6d6fab23_input_block_fe244199_PV_71d4b2",
          "source": "var_6d6fab23",
          "sourceHandle": "input",
          "target": "block_fe244199",
          "targetHandle": "PV",
          "type": "smoothstep"
        },
        {
          "id": "e_var_7f5b7dbe_input_block_fe244199_R_d0fbb5",
          "source": "var_7f5b7dbe",
          "sourceHandle": "input",
          "target": "block_fe244199",
          "targetHandle": "R",
          "type": "smoothstep"
        },
        {
          "id": "e_block_fe244199_CV_var_c55c83af_output_07a5a4",
          "source": "block_fe244199",
          "sourceHandle": "CV",
          "target": "var_c55c83af",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_fe244199_Q_rail_right_35_732a55",
          "source": "block_fe244199",
          "sourceHandle": "Q",
          "target": "rail_right_35",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_36_f77adca7",
      "comment": "Count Metal items (Lane 3)",
      "defaultBounds": [
        371.6,
        126.2
      ],
      "reactFlowViewport": [
        371.6,
        146.2
      ],
      "nodes": [
        {
          "id": "rail_left_36",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 126.2,
          "measured": {
            "width": 0,
            "height": 126.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1500",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "contact_c9eb6494",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 45.2
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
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
                  "x": 47.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                }
              },
              {
                "id": "output",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 69.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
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
                  "x": 47.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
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
                  "x": 69.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                }
              }
            ],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 47.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              }
            },
            "outputConnector": {
              "id": "output",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 69.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              }
            },
            "numericId": "1501",
            "variant": "default",
            "variable": {
              "name": "Lane_3_Active"
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_2437cfa1",
          "type": "block",
          "position": {
            "x": 213.39999999999998,
            "y": 24.200000000000003
          },
          "width": 62.400000000000006,
          "height": 90,
          "measured": {
            "width": 62.400000000000006,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "CU",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "R",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "PV",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "Q",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 275.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "CV",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 275.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "CU",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "R",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "PV",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 213.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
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
                  "x": 275.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                }
              },
              {
                "id": "CV",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 275.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "CU",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 213.39999999999998,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 275.79999999999995,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              }
            },
            "numericId": "1502",
            "variant": {
              "name": "CTU",
              "type": "function-block",
              "variables": [
                {
                  "name": "CU",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "R",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PV",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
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
                  "name": "CV",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": "CTU_Metal"
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PV",
                "type": "input",
                "variable": {
                  "name": "9999"
                }
              },
              {
                "handleId": "R",
                "type": "input",
                "variable": {
                  "name": "Reset_Btn"
                }
              },
              {
                "handleId": "CV",
                "type": "output",
                "variable": {
                  "name": "Counter_3"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_73b2ab73",
          "type": "variable",
          "position": {
            "x": 131.59999999999997,
            "y": 92.2
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
            "height": 18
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
                  "x": 201.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 201.39999999999998,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 201.39999999999998,
                "y": 101.2
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1503",
            "variant": "input",
            "variable": {
              "name": "9999"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_2437cfa1",
              "handleId": "PV",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "INT"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_d09997ee",
          "type": "variable",
          "position": {
            "x": 131.59999999999997,
            "y": 61.2
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
            "height": 31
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
                  "x": 201.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 201.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 201.39999999999998,
                "y": 70.2
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1504",
            "variant": "input",
            "variable": {
              "name": "Reset_Btn"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_2437cfa1",
              "handleId": "R",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_095e7226",
          "type": "variable",
          "position": {
            "x": 287.79999999999995,
            "y": 61.2
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
            "height": 31
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 287.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 287.79999999999995,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1505",
            "variant": "output",
            "variable": {
              "name": "Counter_3"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_2437cfa1",
              "handleId": "CV",
              "variableType": {
                "type": {
                  "definition": "base-type",
                  "value": "INT"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_36",
          "type": "powerRail",
          "position": {
            "x": 371.6,
            "y": 0
          },
          "width": 0,
          "height": 126.2,
          "measured": {
            "width": 0,
            "height": 126.2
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
                  "x": 371.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 371.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "x": 371.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              }
            },
            "numericId": "1506",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_36_left-rail_contact_c9eb6494_input_dccaa2",
          "source": "rail_left_36",
          "sourceHandle": "left-rail",
          "target": "contact_c9eb6494",
          "targetHandle": "input",
          "type": "smoothstep"
        },
        {
          "id": "e_contact_c9eb6494_output_block_2437cfa1_CU_6f580a",
          "source": "contact_c9eb6494",
          "sourceHandle": "output",
          "target": "block_2437cfa1",
          "targetHandle": "CU",
          "type": "smoothstep"
        },
        {
          "id": "e_var_73b2ab73_input_block_2437cfa1_PV_6f3e99",
          "source": "var_73b2ab73",
          "sourceHandle": "input",
          "target": "block_2437cfa1",
          "targetHandle": "PV",
          "type": "smoothstep"
        },
        {
          "id": "e_var_d09997ee_input_block_2437cfa1_R_b173d4",
          "source": "var_d09997ee",
          "sourceHandle": "input",
          "target": "block_2437cfa1",
          "targetHandle": "R",
          "type": "smoothstep"
        },
        {
          "id": "e_block_2437cfa1_CV_var_095e7226_output_21bf7d",
          "source": "block_2437cfa1",
          "sourceHandle": "CV",
          "target": "var_095e7226",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_2437cfa1_Q_rail_right_36_f0409f",
          "source": "block_2437cfa1",
          "sourceHandle": "Q",
          "target": "rail_right_36",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_37_b1e139ad",
      "comment": "Sum Counter_1 + Counter_2",
      "defaultBounds": [
        252.79999999999998,
        123
      ],
      "reactFlowViewport": [
        252.79999999999998,
        143
      ],
      "nodes": [
        {
          "id": "rail_left_37",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 123,
          "measured": {
            "width": 0,
            "height": 123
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
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              }
            },
            "numericId": "1507",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_1ed60d86",
          "type": "block",
          "position": {
            "x": 95.8,
            "y": 8
          },
          "width": 75.6,
          "height": 103,
          "measured": {
            "width": 75.6,
            "height": 103
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 171.39999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 171.39999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              }
            ],
            "outputHandles": [
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 171.39999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 171.39999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 95.8,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 171.39999999999998,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              }
            },
            "numericId": "1508",
            "variant": {
              "name": "ADD",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Counter_1"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "Counter_2"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "Tmp_Sum"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_5c35fefe",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
            "height": 31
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
                  "x": 83.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 83.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 83.8,
                "y": 54
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1509",
            "variant": "input",
            "variable": {
              "name": "Counter_1"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_1ed60d86",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_f0fd703e",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 76
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
            "height": 31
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
                  "x": 83.8,
                  "y": 85
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 83.8,
                  "y": 85
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 83.8,
                "y": 85
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1510",
            "variant": "input",
            "variable": {
              "name": "Counter_2"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_1ed60d86",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_28a6291f",
          "type": "variable",
          "position": {
            "x": 183.39999999999998,
            "y": 45
          },
          "width": 55.400000000000006,
          "height": 18,
          "measured": {
            "width": 55.400000000000006,
            "height": 18
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 183.39999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 183.39999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 183.39999999999998,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1511",
            "variant": "output",
            "variable": {
              "name": "Tmp_Sum"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_1ed60d86",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_37",
          "type": "powerRail",
          "position": {
            "x": 252.79999999999998,
            "y": 0
          },
          "width": 0,
          "height": 123,
          "measured": {
            "width": 0,
            "height": 123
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
                  "x": 252.79999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                  "x": 252.79999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                "x": 252.79999999999998,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              }
            },
            "numericId": "1512",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_37_left-rail_block_1ed60d86_EN_b2a89a",
          "source": "rail_left_37",
          "sourceHandle": "left-rail",
          "target": "block_1ed60d86",
          "targetHandle": "EN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_5c35fefe_input_block_1ed60d86_IN1_ac3a6e",
          "source": "var_5c35fefe",
          "sourceHandle": "input",
          "target": "block_1ed60d86",
          "targetHandle": "IN1",
          "type": "smoothstep"
        },
        {
          "id": "e_var_f0fd703e_input_block_1ed60d86_IN2_744727",
          "source": "var_f0fd703e",
          "sourceHandle": "input",
          "target": "block_1ed60d86",
          "targetHandle": "IN2",
          "type": "smoothstep"
        },
        {
          "id": "e_block_1ed60d86_OUT_var_28a6291f_output_ce92e3",
          "source": "block_1ed60d86",
          "sourceHandle": "OUT",
          "target": "var_28a6291f",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_1ed60d86_ENO_rail_right_37_551100",
          "source": "block_1ed60d86",
          "sourceHandle": "ENO",
          "target": "rail_right_37",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_38_a8eac699",
      "comment": "Total items = Counter_1 + Counter_2 + Counter_3",
      "defaultBounds": [
        296,
        123
      ],
      "reactFlowViewport": [
        296,
        143
      ],
      "nodes": [
        {
          "id": "rail_left_38",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "width": 0,
          "height": 123,
          "measured": {
            "width": 0,
            "height": 123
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
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                }
              }
            ],
            "outputConnector": {
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              }
            },
            "numericId": "1513",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "block_8b0bc95d",
          "type": "block",
          "position": {
            "x": 95.8,
            "y": 8
          },
          "width": 75.6,
          "height": 103,
          "measured": {
            "width": 75.6,
            "height": 103
          },
          "draggable": true,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              },
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 171.39999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 171.39999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputHandles": [
              {
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                }
              },
              {
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                }
              },
              {
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 95.8,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                }
              }
            ],
            "outputHandles": [
              {
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 171.39999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                }
              },
              {
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "glbPosition": {
                  "x": 171.39999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                }
              }
            ],
            "inputConnector": {
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 95.8,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              }
            },
            "outputConnector": {
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 171.39999999999998,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              }
            },
            "numericId": "1514",
            "variant": {
              "name": "ADD",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "Tmp_Sum"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "Counter_3"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "Counter_Total"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_0d4af768",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
            "height": 18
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
                  "x": 83.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 83.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 83.8,
                "y": 54
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1515",
            "variant": "input",
            "variable": {
              "name": "Tmp_Sum"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_8b0bc95d",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_6d9cc034",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 76
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
            "height": 31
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
                  "x": 83.8,
                  "y": 85
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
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
                  "x": 83.8,
                  "y": 85
                },
                "relPosition": {
                  "x": 69.8,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "input",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "glbPosition": {
                "x": 83.8,
                "y": 85
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "1516",
            "variant": "input",
            "variable": {
              "name": "Counter_3"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_8b0bc95d",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "var_b438b518",
          "type": "variable",
          "position": {
            "x": 183.39999999999998,
            "y": 45
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
            "height": 31
          },
          "draggable": false,
          "selectable": true,
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 183.39999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "output",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "glbPosition": {
                  "x": 183.39999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "output",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "glbPosition": {
                "x": 183.39999999999998,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1517",
            "variant": "output",
            "variable": {
              "name": "Counter_Total"
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": true,
            "deletable": true,
            "block": {
              "id": "block_8b0bc95d",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            }
          },
          "selected": false,
          "dragging": false
        },
        {
          "id": "rail_right_38",
          "type": "powerRail",
          "position": {
            "x": 296,
            "y": 0
          },
          "width": 0,
          "height": 123,
          "measured": {
            "width": 0,
            "height": 123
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
                  "x": 296,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                  "x": 296,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                "x": 296,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              }
            },
            "numericId": "1518",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_rail_left_38_left-rail_block_8b0bc95d_EN_c761c3",
          "source": "rail_left_38",
          "sourceHandle": "left-rail",
          "target": "block_8b0bc95d",
          "targetHandle": "EN",
          "type": "smoothstep"
        },
        {
          "id": "e_var_0d4af768_input_block_8b0bc95d_IN1_99012d",
          "source": "var_0d4af768",
          "sourceHandle": "input",
          "target": "block_8b0bc95d",
          "targetHandle": "IN1",
          "type": "smoothstep"
        },
        {
          "id": "e_var_6d9cc034_input_block_8b0bc95d_IN2_0a7619",
          "source": "var_6d9cc034",
          "sourceHandle": "input",
          "target": "block_8b0bc95d",
          "targetHandle": "IN2",
          "type": "smoothstep"
        },
        {
          "id": "e_block_8b0bc95d_OUT_var_b438b518_output_3d45df",
          "source": "block_8b0bc95d",
          "sourceHandle": "OUT",
          "target": "var_b438b518",
          "targetHandle": "output",
          "type": "smoothstep"
        },
        {
          "id": "e_block_8b0bc95d_ENO_rail_right_38_a03463",
          "source": "block_8b0bc95d",
          "sourceHandle": "ENO",
          "target": "rail_right_38",
          "targetHandle": "right-rail",
          "type": "smoothstep"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    }
  ]
}
END_PROGRAM