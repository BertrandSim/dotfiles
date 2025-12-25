#!/bin/python3
from i3ipc import Connection, Event

""" removes one layer of containers, eg., from

container A
├──container B (to be removed)
│  ├──window 1
│  └──window 2 
└──window 3

to

container A
├──window 1
├──window 2
└──window 3
"""

i3 = Connection()
focused = i3.get_tree().find_focused()
parent = focused.parent

# print(str(focused.name))
# print(str(parent.name))
# print(str(parent.layout))
# print(str(parent.id))

# parent.command_children("move container to con_id " + str(parent.parent.id))  

parent.parent.command("mark _grandparent")
parent.command_children("move container to mark _grandparent")
parent.parent.command("unmark _grandparent")

