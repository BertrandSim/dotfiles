#!/bin/python3
import i3ipc 
import sys

""" 
Provides the names of the first or last workspaces on the current output

to facilitate the commands
  workspace {first_on_output} 
  workspace {last_on_output} 

to be used in a similar fashion to the i3 commands
  workspace prev_on_output
  workspace next_on_output

Usage:
  workspace_edge_on_output('first')
  workspace_edge_on_output('last')
"""

def workspace_edge_on_output(target_edge):
    i3 = i3ipc.Connection()

    current_output = next((o for o in i3.get_outputs() if o.active), None)
    if not current_output:
        return

    output_workspaces = [w for w in i3.get_workspaces() if w.output == current_output.name]
    if not output_workspaces:
        return
 
    if target_edge == 'first':
        target_ws = output_workspaces[0]
    elif target_edge == 'last':
        target_ws = output_workspaces[-1]
    else:
        print("Invalid argument. Use 'first' or 'last'.")
        return

    # 'return' the workspace name by printing it
    print(target_ws.name)

if __name__ == '__main__':
    edge = sys.argv[1] if len(sys.argv) > 1 else 'first'
    workspace_edge_on_output(edge)
