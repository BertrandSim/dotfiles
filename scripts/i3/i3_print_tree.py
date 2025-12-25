from i3ipc import Connection, Event

i3 = Connection()
root = i3.get_tree()

def print_descendants(parent, level=0):
    for child in parent.nodes:
        
        print_level = level+1
        print(" "*print_level + "-" + str(child.name), end=" ")
        
        if child.nodes.__len__() > 0:
            print("("+child.layout+")")
        else:
            print()
        
        print_descendants(child, level=level+1)

print(root.name)
print_descendants(root)

# for d in root.descendants():
#     print(d.name)
# 
# for c in root:
#     print(c.name)

