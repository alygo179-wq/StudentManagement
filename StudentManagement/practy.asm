include irvine32.inc

.data
	menu BYTE "----Class Records----", 0dh, 0ah, 0
	opt1 BYTE "1. Add new student", 0dh, 0ah, 0
	opt2	BYTE "2. Display records", 0dh, 0ah, 0
	opt3	BYTE "3. Calculate class average", 0dh, 0ah, 0
	opt4 BYTE "4. Exit", 0dh, 0ah, 0
	prompt BYTE "Options (1-4):", 0



	;File Manage
	file_n BYTE "class_record.dat",0
	fileHandle DWORD ?
	save_M BYTE "Data saved in records", 0dh, 0ah, 0
	load_M BYTE "Previous data load,", 0dh, 0ah, 0
	err_M BYTE "No saved data(start again)", 0dh, 0ah, 0
		
		
		;I/O
		ID BYTE "Enter Student ID: ",0
		Grade BYTE "Enter Grade(0-100): ", 0
		msgAdd BYTE "Record Added Successfully.", 0dh, 0ah, 0
		msgFul BYTE "Error: Database is full (max = 50)", 0dh, 0ah, 0
		msgEmp BYTE "Empty.", 0dh, 0ah, 0
		MsgAvg BYTE "Class avg is: ", 0
		headstr BYTE "Student ID", 09h, "Grade", 0dh, 0ah, 0

		

		;storage 
		max_size = 50
		studentIDs DWORD max_size DUP(0)
		grades DWORD max_size DUP(0)
		student_count DWORD 0


	.code 
	main PROC
		call LoadData
		call WaitMsg
		
		mov eax, black + (white * 16)
		call SetTextColor 
		
			loopy:
				call Clrscr
				mov edx, OFFSET menu
				call WriteString 
				mov edx, OFFSET opt1
				call WriteString 
				mov edx, OFFSET opt2
				call WriteString
				mov edx, OFFSET opt3
				call WriteString
				mov edx, OFFSET opt4
				call WriteString

				call Crlf


					;get selection
					mov edx, OFFSET prompt
					call WriteString
					call ReadInt		;saves val in eax

					cmp eax, 1
					je Addy
					cmp eax, 2
					je Displaay
					cmp eax, 3
					je Avgy
					cmp eax, 4
					je exity


					jmp loopy



			Addy:
				call AddStu
				call WaitMsg		;built-in  (press any key)
				jmp loopy
			Displaay:
				call Displayy
				call WaitMsg
				jmp loopy

			Avgy:
				call CalAvg
				call WaitMsg
				jmp loopy



			exity:
				call SaveDat
				call WaitMsg
				exit
		main ENDP



	;adding student
	AddStu PROC
	mov eax, student_count
	cmp eax, max_size
	jae showFullError

	mov esi, student_count
	shl esi, 2


	mov edx, OFFSET ID
	call WriteString
	call ReadInt

	mov studentIDs[esi], eax

	;grade
	mov edx, OFFSET Grade
	call WriteString
	call ReadInt

	mov grades[esi], eax

	;counter

	inc student_count

	call Crlf
	mov edx, OFFSET msgAdd
	call WriteString
	ret



		showFullError:
			mov edx, OFFSET msgFul
			call WriteString
			ret
	AddStu ENDP



	Displayy PROC
	cmp student_count, 0
	je ShowEmpt

	call Crlf
	mov edx, OFFSET headstr
	call WriteString
	
	mov ecx, student_count
	mov esi, 0
	;loop for display
	dloopy:
		mov eax, studentIDs[esi]
		call WriteDec

		mov al, 9		;tab
		call WriteChar
		call WriteChar

		mov eax, grades[esi]
		call WriteDec
		call Crlf

		add esi, 4
		loop dloopy

		call Crlf
		ret

	showEmpt:
		mov edx, OFFSET msgEmp
		call WriteString
		call Crlf
		ret
	Displayy ENDP

	CalAvg PROC

	cmp student_count, 0
	je showEmptAvg

	mov ecx, student_count
	mov esi, 0
	mov eax, 0

	sloopy:
		add eax, grades[esi]
		add esi, 4
		loop sloopy

		mov ebx, student_count
		mov edx, 0
		div ebx

		call Crlf
		mov edx, OFFSET msgAvg
		call WriteString
		call WriteDec
		call Crlf
		ret

		showEmptAvg:
			mov edx, OFFSET msgEmp
			call WriteString
			ret
	CalAvg ENDP


	SaveDat PROC
		mov edx, OFFSET file_n
		call CreateOutputFile
		cmp eax, INVALID_HANDLE_VALUE
		je SaveError
		mov fileHandle, eax

		mov eax, fileHandle
		mov edx, OFFSET student_count
		mov ecx, TYPE student_count
		call WriteToFile 


		mov eax, student_count 
		mov ebx, TYPE DWORD 
		mul ebx
		mov ecx, eax

		mov eax, fileHandle
		mov edx, OFFSET studentIDs
		call WriteToFile

		mov eax, student_count 
		mov ebx,  TYPE DWORD 
		mul ebx
		mov ecx, eax

		mov eax, fileHandle
	     mov edx, OFFSET grades 
		call WriteToFile


		
		mov eax, fileHandle
		call CloseFile

		mov edx, OFFSET save_M
		call WriteString 
		ret

	SaveError:
		ret
	SaveDat ENDP


  LoadData PROC
	mov edx, OFFSET file_n
	call OpenInputFile 
	cmp eax, INVALID_HANDLE_VALUE
	je LOADErr
	mov fileHandle, eax

	mov eax, fileHandle 
	mov edx, OFFSET student_count 
	mov ecx, TYPE student_count 
	call ReadFromFile

	mov eax, student_count
	mov ebx, 4
	mul ebx
	mov ecx, eax

	mov eax, fileHandle
	mov edx, OFFSET studentIDs
	call ReadFromFile

	mov eax, student_count
	mov ebx, 4
	mul ebx
	mov ecx, eax

	mov eax, fileHandle
	mov edx, OFFSET grades 
	call ReadFromFile
	
	mov eax, fileHandle
	call CloseFile

	mov edx, OFFSET load_M
	call WriteString 
	ret 

LOADErr:
	mov edx, OFFSET err_M
	call WriteString 
	ret 
LoadData ENDP




END main

