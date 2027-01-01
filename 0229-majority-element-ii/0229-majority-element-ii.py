class Solution:
    def majorityElement(self, nums: list[int]) -> list[int]:
        nums.sort()
        m = len(nums)
        candidates = {nums[m // 3], nums[(2 * m) // 3]}
        return [x for x in candidates if nums.count(x) > m // 3]