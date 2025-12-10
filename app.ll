	.file	"app.c"
	.text
	.globl	initSnow
	.type	initSnow, @function
initSnow:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movl	$0, %ebx
	leaq	X(%rip), %r13
	leaq	Y(%rip), %r12
	leaq	Speed(%rip), %rbp
.L2:
	movl	$0, %eax
	call	simRand@PLT
	movslq	%eax, %rdx
	imulq	$1374389535, %rdx, %rdx
	sarq	$40, %rdx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	imull	$800, %edx, %edx
	subl	%edx, %eax
	movl	%eax, 0(%r13,%rbx)
	movl	$0, %eax
	call	simRand@PLT
	movslq	%eax, %rdx
	imulq	$458129845, %rdx, %rdx
	sarq	$38, %rdx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	imull	$600, %edx, %edx
	subl	%edx, %eax
	movl	%eax, (%r12,%rbx)
	movl	$0, %eax
	call	simRand@PLT
	movslq	%eax, %rdx
	imulq	$1431655766, %rdx, %rdx
	shrq	$32, %rdx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	leal	(%rdx,%rdx,2), %edx
	subl	%edx, %eax
	addl	$1, %eax
	movl	%eax, 0(%rbp,%rbx)
	addq	$4, %rbx
	cmpq	$1200, %rbx
	jne	.L2
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE0:
	.size	initSnow, .-initSnow
	.globl	updateSnow
	.type	updateSnow, @function
updateSnow:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movl	$0, %ebp
.L6:
	movl	$0, %ebx
.L7:
	movl	$-16777216, %edx
	movl	%ebp, %esi
	movl	%ebx, %edi
	call	simPutPixel@PLT
	addl	$1, %ebx
	cmpl	$800, %ebx
	jne	.L7
	addl	$1, %ebp
	cmpl	$600, %ebp
	jne	.L6
	leaq	Y(%rip), %rbx
	leaq	Speed(%rip), %r12
	leaq	X(%rip), %rbp
	leaq	pile(%rip), %r15
	jmp	.L14
.L12:
	movl	$0, %eax
	call	simRand@PLT
	movslq	%eax, %rdx
	imulq	$1374389535, %rdx, %rdx
	sarq	$40, %rdx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	imull	$800, %edx, %edx
	subl	%edx, %eax
	movl	%eax, (%r14)
	movl	$0, 0(%r13)
	movl	$0, %eax
	call	simRand@PLT
	movslq	%eax, %rdx
	imulq	$1431655766, %rdx, %rdx
	shrq	$32, %rdx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	leal	(%rdx,%rdx,2), %edx
	subl	%edx, %eax
	addl	$1, %eax
	movq	8(%rsp), %rcx
	movl	%eax, (%rcx)
.L13:
	addq	$4, %rbx
	addq	$4, %r12
	addq	$4, %rbp
	leaq	1200+Y(%rip), %rax
	cmpq	%rax, %rbx
	je	.L26
.L14:
	movq	%rbx, %r13
	movq	%r12, 8(%rsp)
	movl	(%r12), %eax
	addl	%eax, (%rbx)
	movl	$0, %eax
	call	simRand@PLT
	movq	%rbp, %r14
	movslq	%eax, %rdx
	imulq	$1431655766, %rdx, %rdx
	shrq	$32, %rdx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	leal	(%rdx,%rdx,2), %edx
	subl	%edx, %eax
	movl	0(%rbp), %edx
	leal	-1(%rax,%rdx), %eax
	movl	%eax, 0(%rbp)
	movl	$0, %edi
	testl	%eax, %eax
	js	.L9
	movl	%eax, %edi
.L9:
	movl	$799, %eax
	cmpl	%eax, %edi
	cmovg	%eax, %edi
	movl	%edi, (%r14)
	movl	0(%r13), %esi
	movslq	%edi, %rax
	movl	(%r15,%rax,4), %edx
	movl	$600, %eax
	subl	%edx, %eax
	cmpl	%esi, %eax
	jg	.L11
	cmpl	$9, %edx
	jg	.L12
	movslq	%edi, %rcx
	addl	$1, %edx
	movl	%edx, (%r15,%rcx,4)
	jmp	.L12
.L11:
	movl	$-1, %edx
	call	simPutPixel@PLT
	jmp	.L13
.L26:
	leaq	pile(%rip), %r14
	movl	$0, %ebp
	movl	$599, %r13d
	jmp	.L15
.L16:
	movl	%r13d, %esi
	subl	%ebx, %esi
	movl	$-5592321, %edx
	movl	%ebp, %edi
	call	simPutPixel@PLT
	addl	$1, %ebx
	cmpl	%ebx, (%r12)
	jg	.L16
.L18:
	addl	$1, %ebp
	addq	$4, %r14
	cmpl	$800, %ebp
	je	.L17
.L15:
	movq	%r14, %r12
	movl	$0, %ebx
	cmpl	$0, (%r14)
	jg	.L16
	jmp	.L18
.L17:
	movl	$0, %eax
	call	simFlush@PLT
	addq	$24, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE1:
	.size	updateSnow, .-updateSnow
	.globl	app
	.type	app, @function
app:
.LFB2:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$0, %eax
	call	initSnow
	jmp	.L28
.L29:
	movl	$0, %eax
	call	updateSnow
	movl	$0, %eax
	call	simFlush@PLT
	movl	$50, %edi
	call	simDelay@PLT
.L28:
	movl	$0, %eax
	call	hasQuitSignal@PLT
	testl	%eax, %eax
	je	.L29
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.size	app, .-app
	.globl	IsRunning
	.data
	.align 4
	.type	IsRunning, @object
	.size	IsRunning, 4
IsRunning:
	.long	1
	.globl	pile
	.bss
	.align 32
	.type	pile, @object
	.size	pile, 3200
pile:
	.zero	3200
	.globl	Speed
	.align 32
	.type	Speed, @object
	.size	Speed, 1200
Speed:
	.zero	1200
	.globl	Y
	.align 32
	.type	Y, @object
	.size	Y, 1200
Y:
	.zero	1200
	.globl	X
	.align 32
	.type	X, @object
	.size	X, 1200
X:
	.zero	1200
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
