include irvine32.inc

.data 
	stringy BYTE "*", 0
	spacy BYTE " ", 0
	county DWORD ?
	valy DWORD 9
	maxy = 4
	spacy_c DWORD 0


.code 
main PROC
	mov ecx, 5



loopy1:
		mov county, ecx
		
		mov ecx, spacy_c
		cmp ecx, 0
		je skipy

	loopy3:
		mov edx, OFFSET spacy
		call WriteString 
		loop loopy3

	skipy:
		

	  mov ecx, valy 
		 
		
		loopy2:

			mov edx, OFFSET stringy
			call WriteString
			loop loopy2

		call Crlf

	     sub valy, 2
		inc spacy_c
		mov ecx, county

		loop loopy1
		
exit 
main ENDP
END main