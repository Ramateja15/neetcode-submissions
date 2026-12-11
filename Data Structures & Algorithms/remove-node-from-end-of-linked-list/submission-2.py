# Definition for singly-linked list.
# class ListNode:
#     def __init__(self, val=0, next=None):
#         self.val = val
#         self.next = next

class Solution:
    def removeNthFromEnd(self, head: Optional[ListNode], n: int) -> Optional[ListNode]:
        l =[]
        while head:
            l.append(head.val)
            head = head.next
        l.pop(-n)
        dummy = ListNode()
        curr = dummy
        for i in l:
            curr.next = ListNode(i)
            curr = curr.next
        return dummy.next

        