/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.zero	16,3
.LCPI0_1:
	.zero	16,12
.LCPI0_2:
	.zero	16,16
.LCPI0_3:
	.zero	16,15
.LCPI0_4:
	.zero	16,20
.LCPI0_5:
	.zero	16,1
.LCPI0_6:
	.zero	16,252
.LCPI0_7:
	.zero	16,5
.LCPI0_8:
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_9:
	.byte	12
	.byte	12
	.byte	12
	.byte	12
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_10:
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_11:
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_12:
	.byte	64
	.byte	64
	.byte	64
	.byte	64
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_13:
	.byte	20
	.byte	20
	.byte	20
	.byte	20
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_14:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_15:
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_16:
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	ouro_fmmap_any
	.p2align	4
	.type	ouro_fmmap_any,@function
ouro_fmmap_any:
	testq	%rsi, %rsi
	je	.LBB0_17
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%r8, %r12
	movq	%rdx, %r8
	movq	%rdi, %rdx
	movq	88(%rsp), %r9
	movq	72(%rsp), %rcx
	movq	56(%rsp), %r10
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rbx
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r11d, %r11d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r11
	andq	%rbx, %r11
	xorl	%r14d, %r14d
	movdqa	.LCPI0_0(%rip), %xmm0
	movdqa	.LCPI0_1(%rip), %xmm1
	movdqa	.LCPI0_3(%rip), %xmm3
	pxor	%xmm4, %xmm4
	movdqa	.LCPI0_4(%rip), %xmm5
	movdqa	.LCPI0_5(%rip), %xmm6
	movdqa	.LCPI0_6(%rip), %xmm7
	movdqa	.LCPI0_7(%rip), %xmm8
	pcmpeqd	%xmm9, %xmm9
	.p2align	4
.LBB0_6:
	movdqu	(%rdx,%r14), %xmm10
	movdqu	(%r8,%r14), %xmm13
	movdqu	(%r12,%r14), %xmm12
	movdqa	%xmm13, %xmm15
	movdqu	(%r10,%r14), %xmm2
	por	%xmm12, %xmm2
	pand	%xmm13, %xmm2
	movdqu	(%rcx,%r14), %xmm11
	por	%xmm13, %xmm11
	movdqa	%xmm13, %xmm14
	pand	%xmm0, %xmm14
	movdqa	%xmm10, %xmm13
	pand	%xmm0, %xmm13
	paddb	%xmm14, %xmm13
	movdqa	%xmm12, %xmm14
	pand	%xmm0, %xmm14
	paddb	%xmm14, %xmm13
	pand	%xmm1, %xmm15
	movdqa	%xmm10, %xmm14
	pand	%xmm1, %xmm14
	paddb	%xmm15, %xmm14
	pand	%xmm12, %xmm11
	pand	%xmm1, %xmm12
	paddb	%xmm12, %xmm14
	por	%xmm2, %xmm11
	movdqa	%xmm10, %xmm2
	paddb	%xmm10, %xmm2
	pxor	%xmm12, %xmm12
	pcmpgtb	%xmm2, %xmm12
	movdqa	%xmm14, %xmm2
	pcmpgtb	%xmm3, %xmm2
	pand	%xmm2, %xmm12
	psllw	$2, %xmm10
	pand	%xmm7, %xmm10
	pxor	%xmm2, %xmm2
	pcmpgtb	%xmm10, %xmm2
	pcmpgtb	%xmm6, %xmm13
	pcmpgtb	%xmm5, %xmm14
	pand	%xmm13, %xmm2
	movdqa	%xmm14, %xmm10
	pand	%xmm8, %xmm10
	paddb	%xmm14, %xmm10
	pand	.LCPI0_2(%rip), %xmm11
	pcmpeqb	%xmm4, %xmm11
	psubb	%xmm9, %xmm10
	pand	%xmm11, %xmm10
	pandn	%xmm0, %xmm11
	por	%xmm10, %xmm11
	pand	%xmm12, %xmm11
	paddb	%xmm12, %xmm11
	psubb	%xmm9, %xmm11
	pand	%xmm2, %xmm11
	movdqu	%xmm11, (%r9,%r14)
	addq	$16, %r14
	cmpq	%r14, %r11
	jne	.LBB0_6
	cmpq	%r11, %rsi
	je	.LBB0_16
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r11, %r14
	addq	$12, %rbx
	movq	%rbx, %r11
	andq	%rsi, %r11
	movdqa	.LCPI0_8(%rip), %xmm0
	movdqa	.LCPI0_9(%rip), %xmm1
	movdqa	.LCPI0_10(%rip), %xmm2
	movdqa	.LCPI0_11(%rip), %xmm3
	movdqa	.LCPI0_12(%rip), %xmm4
	pxor	%xmm5, %xmm5
	movdqa	.LCPI0_13(%rip), %xmm6
	movdqa	.LCPI0_14(%rip), %xmm7
	movdqa	.LCPI0_15(%rip), %xmm8
	movdqa	.LCPI0_16(%rip), %xmm9
	.p2align	4
.LBB0_10:
	movd	(%rdx,%r14), %xmm10
	movl	(%r8,%r14), %ebx
	movd	%ebx, %xmm13
	movl	(%r12,%r14), %ebp
	movd	%ebp, %xmm14
	movdqa	%xmm13, %xmm11
	pand	%xmm0, %xmm11
	movdqa	%xmm14, %xmm15
	pand	%xmm0, %xmm15
	movdqa	%xmm10, %xmm12
	pand	%xmm0, %xmm12
	paddb	%xmm11, %xmm12
	paddb	%xmm15, %xmm12
	pand	%xmm1, %xmm13
	pand	%xmm1, %xmm14
	movdqa	%xmm10, %xmm11
	pand	%xmm1, %xmm11
	paddb	%xmm13, %xmm11
	paddb	%xmm14, %xmm11
	movl	(%r10,%r14), %r15d
	orl	%ebp, %r15d
	andl	%ebx, %r15d
	orl	(%rcx,%r14), %ebx
	andl	%ebp, %ebx
	orl	%r15d, %ebx
	movd	%ebx, %xmm13
	pand	%xmm2, %xmm13
	pcmpeqb	%xmm5, %xmm13
	movdqa	%xmm11, %xmm15
	pcmpgtb	%xmm3, %xmm15
	movdqa	%xmm10, %xmm14
	pand	%xmm4, %xmm14
	pcmpeqb	%xmm4, %xmm14
	pand	%xmm15, %xmm14
	pcmpgtb	%xmm6, %xmm11
	pcmpgtb	%xmm7, %xmm12
	pand	%xmm8, %xmm10
	pcmpeqb	%xmm8, %xmm10
	pand	%xmm12, %xmm10
	movdqa	%xmm11, %xmm12
	pandn	%xmm7, %xmm12
	pand	%xmm9, %xmm11
	por	%xmm12, %xmm11
	pand	%xmm13, %xmm11
	pandn	%xmm0, %xmm13
	por	%xmm11, %xmm13
	pand	%xmm14, %xmm13
	pandn	%xmm7, %xmm14
	por	%xmm13, %xmm14
	pand	%xmm10, %xmm14
	movd	%xmm14, (%r9,%r14)
	addq	$4, %r14
	cmpq	%r14, %r11
	jne	.LBB0_10
	cmpq	%r11, %rsi
	jne	.LBB0_12
.LBB0_16:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_17:
	retq
	.p2align	4
.LBB0_14:
	movl	$3, %r13d
.LBB0_15:
	andb	$3, %r15b
	andb	$3, %al
	movl	%ebp, %ecx
	andb	$3, %cl
	addb	%r15b, %cl
	addb	%al, %cl
	cmpb	$16, %r12b
	movl	$1, %eax
	cmovbl	%eax, %r13d
	testb	$64, %bpl
	cmovel	%eax, %r13d
	cmpb	$2, %cl
	movl	$0, %eax
	cmovbl	%eax, %r13d
	testb	$32, %bpl
	cmovel	%eax, %r13d
	movb	%r13b, (%r9,%r11)
	incq	%r11
	cmpq	%r11, %rsi
	movq	%r10, %rcx
	movq	%rbx, %r10
	movq	%r8, %r12
	movq	%rdx, %r8
	movq	%rdi, %rdx
	je	.LBB0_16
.LBB0_12:
	movq	%rdx, %rdi
	movzbl	(%rdx,%r11), %ebp
	movq	%r8, %rdx
	movzbl	(%r8,%r11), %r15d
	movq	%r12, %r8
	movzbl	(%r12,%r11), %eax
	movl	%r15d, %r13d
	andb	$12, %r13b
	movl	%eax, %r14d
	andb	$12, %r14b
	movl	%ebp, %r12d
	andb	$12, %r12b
	addb	%r13b, %r12b
	addb	%r14b, %r12b
	movq	%r10, %rbx
	movzbl	(%r10,%r11), %r14d
	orb	%al, %r14b
	andb	%r15b, %r14b
	movq	%rcx, %r10
	movzbl	(%rcx,%r11), %ecx
	orb	%r15b, %cl
	andb	%al, %cl
	orb	%r14b, %cl
	cmpb	$21, %r12b
	setae	%r13b
	testb	$16, %cl
	jne	.LBB0_14
	shlb	$2, %r13b
	incb	%r13b
	movzbl	%r13b, %r13d
	jmp	.LBB0_15
.Lfunc_end0:
	.size	ouro_fmmap_any, .Lfunc_end0-ouro_fmmap_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
