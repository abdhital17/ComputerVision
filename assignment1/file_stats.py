
"""
Created on Wed Jan 27 23:58:04 2021

@author: Abhishek Dhital
ID: 1001548204
"""


import numpy as np

     
#opening the given file and creating an array of data in the file
def file_stats(pathname):
    file=open(pathname)
    data=np.genfromtxt(file)
    array=np.array(data)

    return [np.average(array), np.std(array)]


result = file_stats("numbers1.txt")
print("Standard Deviation : %f"%result[1])
print("Average            : %f" %result[0])
