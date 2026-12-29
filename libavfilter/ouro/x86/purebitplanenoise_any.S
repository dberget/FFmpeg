/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	1
	.quad	1
	.text
	.globl	purebitplanenoise_any
	.p2align	4
	.type	purebitplanenoise_any,@function
purebitplanenoise_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	88(%rsp), %r12
	testq	%rsi, %rsi
	je	.LBB0_1
	movq	56(%rsp), %rcx
	movq	72(%rsp), %r9
	movzbl	(%r9), %ebp
	cmpq	$4, %rsi
	jae	.LBB0_5
	xorl	%r14d, %r14d
	xorl	%r10d, %r10d
	jmp	.LBB0_4
.LBB0_1:
	xorl	%r14d, %r14d
	jmp	.LBB0_16
.LBB0_5:
	movabsq	$281474976710640, %r9
	movzbl	%bpl, %eax
	cmpq	$16, %rsi
	jae	.LBB0_7
	xorl	%r10d, %r10d
	xorl	%r14d, %r14d
	jmp	.LBB0_12
.LBB0_7:
	movb	%bpl, -5(%rsp)
	movq	%rsi, %r10
	andq	%r9, %r10
	movl	%eax, -4(%rsp)
	movd	%eax, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm5
	pxor	%xmm6, %xmm6
	xorl	%r14d, %r14d
	movdqa	.LCPI0_0(%rip), %xmm7
	pxor	%xmm1, %xmm1
	pxor	%xmm8, %xmm8
	pxor	%xmm2, %xmm2
	pxor	%xmm9, %xmm9
	pxor	%xmm3, %xmm3
	pxor	%xmm10, %xmm10
	pxor	%xmm0, %xmm0
	pxor	%xmm4, %xmm4
	.p2align	4
.LBB0_8:
	movq	(%rdi,%r14), %r15
	movq	8(%rdi,%r14), %r12
	movq	(%rdx,%r14), %r13
	xorq	%r15, %r13
	movq	8(%rdx,%r14), %rbp
	xorq	%r12, %rbp
	movq	(%r8,%r14), %rax
	xorq	%r15, %rax
	movq	8(%r8,%r14), %r11
	xorq	%r12, %r11
	xorq	(%rcx,%r14), %r15
	xorq	8(%rcx,%r14), %r12
	movq	%rax, %rbx
	andq	%r13, %rbx
	movq	%r11, %r9
	andq	%rbp, %r9
	orq	%r13, %rax
	andq	%r15, %rax
	orq	%rbx, %rax
	orq	%rbp, %r11
	andq	%r12, %r11
	orq	%r9, %r11
	movq	%rax, %xmm12
	movq	%r11, %xmm11
	pand	%xmm5, %xmm12
	pand	%xmm5, %xmm11
	pcmpeqb	%xmm6, %xmm12
	punpcklbw	%xmm12, %xmm12
	movdqa	%xmm12, %xmm13
	punpcklwd	%xmm13, %xmm13
	pshufd	$212, %xmm13, %xmm14
	pand	%xmm7, %xmm14
	paddq	%xmm14, %xmm1
	pshufd	$246, %xmm13, %xmm13
	pand	%xmm7, %xmm13
	paddq	%xmm13, %xmm8
	punpckhwd	%xmm12, %xmm12
	pshufd	$212, %xmm12, %xmm13
	pand	%xmm7, %xmm13
	paddq	%xmm13, %xmm2
	pshufd	$246, %xmm12, %xmm12
	pand	%xmm7, %xmm12
	paddq	%xmm12, %xmm9
	pcmpeqb	%xmm6, %xmm11
	punpcklbw	%xmm11, %xmm11
	movdqa	%xmm11, %xmm12
	punpcklwd	%xmm12, %xmm12
	pshufd	$212, %xmm12, %xmm13
	pand	%xmm7, %xmm13
	paddq	%xmm13, %xmm3
	pshufd	$246, %xmm12, %xmm12
	pand	%xmm7, %xmm12
	paddq	%xmm12, %xmm10
	punpckhwd	%xmm11, %xmm11
	pshufd	$212, %xmm11, %xmm12
	pand	%xmm7, %xmm12
	paddq	%xmm12, %xmm0
	pshufd	$246, %xmm11, %xmm11
	pand	%xmm7, %xmm11
	paddq	%xmm11, %xmm4
	addq	$16, %r14
	cmpq	%r14, %r10
	jne	.LBB0_8
	paddq	%xmm8, %xmm10
	paddq	%xmm9, %xmm4
	paddq	%xmm10, %xmm4
	paddq	%xmm1, %xmm3
	paddq	%xmm2, %xmm0
	paddq	%xmm3, %xmm0
	paddq	%xmm4, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddq	%xmm0, %xmm1
	movq	%xmm1, %r14
	cmpq	%r10, %rsi
	jne	.LBB0_11
	movq	88(%rsp), %r12
	jmp	.LBB0_16
.LBB0_11:
	testb	$12, %sil
	movq	88(%rsp), %r12
	movzbl	-5(%rsp), %ebp
	movl	-4(%rsp), %eax
	movabsq	$281474976710640, %r9
	je	.LBB0_4
.LBB0_12:
	movq	%r10, %r15
	addq	$12, %r9
	movq	%r9, %r10
	andq	%rsi, %r10
	movq	%r14, %xmm0
	pxor	%xmm1, %xmm1
	movd	%eax, %xmm2
	punpcklbw	%xmm2, %xmm2
	pshuflw	$0, %xmm2, %xmm2
	movdqa	.LCPI0_0(%rip), %xmm3
	pxor	%xmm4, %xmm4
	.p2align	4
.LBB0_13:
	movl	(%rdi,%r15), %eax
	movl	(%rdx,%r15), %r9d
	xorl	%eax, %r9d
	movl	(%r8,%r15), %r11d
	xorl	%eax, %r11d
	xorl	(%rcx,%r15), %eax
	movl	%r11d, %ebx
	andl	%r9d, %ebx
	orl	%r9d, %r11d
	andl	%eax, %r11d
	orl	%ebx, %r11d
	movd	%r11d, %xmm5
	pand	%xmm2, %xmm5
	pcmpeqb	%xmm1, %xmm5
	punpcklbw	%xmm5, %xmm5
	punpcklwd	%xmm5, %xmm5
	pshufd	$212, %xmm5, %xmm6
	pand	%xmm3, %xmm6
	paddq	%xmm6, %xmm0
	pshufd	$246, %xmm5, %xmm5
	pand	%xmm3, %xmm5
	paddq	%xmm5, %xmm4
	addq	$4, %r15
	cmpq	%r15, %r10
	jne	.LBB0_13
	paddq	%xmm4, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddq	%xmm0, %xmm1
	movq	%xmm1, %r14
	jmp	.LBB0_15
.LBB0_4:
	movzbl	(%rdi,%r10), %eax
	movzbl	(%rdx,%r10), %r9d
	xorb	%al, %r9b
	movzbl	(%r8,%r10), %r11d
	xorb	%al, %r11b
	xorb	(%rcx,%r10), %al
	movl	%r11d, %ebx
	andb	%r9b, %bl
	orb	%r9b, %r11b
	andb	%al, %r11b
	orb	%bl, %r11b
	andb	%bpl, %r11b
	cmpb	$1, %r11b
	adcq	$0, %r14
	incq	%r10
.LBB0_15:
	cmpq	%r10, %rsi
	jne	.LBB0_4
.LBB0_16:
	movq	%r14, (%r12)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	purebitplanenoise_any, .Lfunc_end0-purebitplanenoise_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
