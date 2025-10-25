


##########################################################################
# Created by: Mihai Lache
#
#
#
# Assignment: Lab 3
#
#
#

# Lache, Mihai
# CruzID 1864582
# 16 may 2022
# Lab 3:
# CMPE 012, Computer Systems and Assembly Language
# UC Santa Cruz, Winter 2019

# Description: This program prints ‘Hello world.’ to the screen.
#
# Notes: This program is intended to be run from the MARS IDE.
##########################################################################



.macro exit #macro to exit program
	li a7, 10
	ecall
	.end_macro	

.macro print_str(%string1) #macro to print any string
	li a7,4 
	la a0, %string1
	ecall
	.end_macro
	
.macro print_int (%x)  #macro to print any integer or register
	li a7, 1
	add a0, zero, %x
	#zero here refers to register #0
	#the zero register always has constant value of 0
	ecall
	.end_macro
	
.macro print_stars(%y)
	li a4,1				#initiallize to 1 
	
	print_str(outputMsg2)   # single dollar sign printed here
	
	loop_body_mac:
		
		
		bge a1,%y,loop_first # this will only print $ for the first line not the rest (((CHANGE)))
		bge a4,%y, loop_exit_mac   #will catch if a4 counter reaches user input
		
		print_str(outputMsg3)#this will output *$
		
		
	loop_update_mac:
		addi a4,a4,1		#adding one to the loop counter
		
		b loop_body_mac		#sends back to the body section
	loop_first:
		
		#print_int(a1)
		
	loop_exit_mac:
		print_int(t6)		#this is where all of the numbers at the end of the symbols get printed out
		addi t6,t6,2			#increasing by 2 each time
			
		print_str(newline)		#new line
		
		
		
		
	
	.end_macro
		
	
	
	
.data 				
#we are now in the data section of memory.

	prompt1: .asciz  "Enter the height of the pattern (must be greater than 0):"
	
	outputMsg: .asciz  "Invalid Entry!"
	outputMsg2: .asciz  "$"
	outputMsg3: .asciz  "*$"
	outputMsg4: .asciz "-- program is finished running (0) --"
	newline: .asciz  "\n"  #this prints a newline
	#In case you might want to print one
	#we dont use it in this program
	
.text 				
#we are now in the section devoted to storing the actual lines of code in our program.


main: # Label to define the main program.

	
li a1, 1 #this is for printing out the 1 for the first line of the triangle
li a5,2 #for comparing to a1 in the loop liner
li a3, 0 #input for the macro line
li t2, 0
li t6,1



loop_body:
	print_str(prompt1)
	
	li a7,5
	ecall
	
	addi t1,a0,0
	addi t0,a0,0
	
	bge t2, t1, loop_exit
	#execute loop body only if t2(0)<t1(user input)
	#else exit loop
	
loop_body2:
	
	bge t2,t1,loop_exit2
	
	addi a3,a3,1
	print_stars(a3)
	
	 #adddededededdeded
	
		
	

loop_update2:

	addi t1,t1,-1



loop_exit2:
	
	
	

	
loop_update:
	
	#i=i+1

	b loop_body2
	
loop_exit:
	#done with loop. Phew!
	print_str(outputMsg)
	print_str(newline)
	b loop_body



print_str(newline)	
exit
#n1*n2 is now in t3 register
