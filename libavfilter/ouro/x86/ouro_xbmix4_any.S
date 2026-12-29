/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
.LCPI0_1:
	.zero	16,7
.LCPI0_2:
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_3:
	.byte	7
	.byte	7
	.byte	7
	.byte	7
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
.LCPI0_4:
	.quad	2
	.quad	3
.LCPI0_5:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	1
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_6:
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_7:
	.long	8355711
	.long	8355711
	.long	8355711
	.long	8355711
.LCPI0_8:
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
.LCPI0_9:
	.long	8947776
	.long	8947776
	.long	8947776
	.long	8947776
.LCPI0_10:
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
.LCPI0_11:
	.byte	12
	.byte	12
	.byte	12
	.byte	12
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
.LCPI0_12:
	.zero	16,8
.LCPI0_13:
	.zero	16,4
.LCPI0_14:
	.long	8815616
	.long	8815616
	.long	8815616
	.long	8815616
.LCPI0_15:
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_16:
	.long	14
	.long	14
	.long	14
	.long	14
.LCPI0_17:
	.long	8938496
	.long	8938496
	.long	8938496
	.long	8938496
.LCPI0_18:
	.byte	14
	.byte	14
	.byte	14
	.byte	14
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
.LCPI0_19:
	.byte	8
	.byte	8
	.byte	8
	.byte	8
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
.LCPI0_20:
	.byte	4
	.byte	4
	.byte	4
	.byte	4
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
.LCPI0_21:
	.long	6316032
	.long	6316032
	.long	6316032
	.long	6316032
.LCPI0_22:
	.long	6
	.long	6
	.long	6
	.long	6
.LCPI0_23:
	.long	2105344
	.long	2105344
	.long	2105344
	.long	2105344
.LCPI0_24:
	.long	139264
	.long	139264
	.long	139264
	.long	139264
.LCPI0_25:
	.long	393216
	.long	393216
	.long	393216
	.long	393216
.LCPI0_26:
	.zero	16,16
.LCPI0_27:
	.zero	16,20
.LCPI0_28:
	.quad	4
	.quad	4
	.text
	.globl	ouro_xbmix4_any
	.p2align	4
	.type	ouro_xbmix4_any,@function
ouro_xbmix4_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$216, %rsp
	movq	%rsi, -96(%rsp)
	cmpq	$32, %rsi
	jae	.LBB0_1
.LBB0_6:
	addq	$216, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_1:
	movq	%r8, %rbp
	movq	384(%rsp), %r15
	movq	368(%rsp), %r9
	movq	352(%rsp), %rax
	shrq	$5, -96(%rsp)
	xorl	%r13d, %r13d
	movd	.LCPI0_6(%rip), %xmm4
	movdqa	.LCPI0_9(%rip), %xmm5
	jmp	.LBB0_2
	.p2align	4
.LBB0_5:
	movq	-88(%rsp), %r13
	incq	%r13
	cmpq	-96(%rsp), %r13
	je	.LBB0_6
.LBB0_2:
	movq	%r13, -88(%rsp)
	shlq	$6, %r13
	movdqu	(%rax,%r13), %xmm0
	movdqu	16(%rax,%r13), %xmm2
	movdqu	32(%rax,%r13), %xmm1
	movdqa	.LCPI0_0(%rip), %xmm3
	pand	%xmm3, %xmm2
	pand	%xmm3, %xmm0
	packuswb	%xmm2, %xmm0
	pand	.LCPI0_1(%rip), %xmm0
	pand	%xmm3, %xmm1
	packuswb	%xmm1, %xmm1
	pand	.LCPI0_2(%rip), %xmm1
	movq	48(%rax,%r13), %xmm2
	pand	%xmm3, %xmm2
	packuswb	%xmm2, %xmm2
	pand	.LCPI0_3(%rip), %xmm2
	movzbl	56(%rax,%r13), %r10d
	andb	$7, %r10b
	movzbl	58(%rax,%r13), %r11d
	andb	$7, %r11b
	movzbl	60(%rax,%r13), %esi
	andb	$7, %sil
	addb	%r11b, %sil
	addb	%r10b, %sil
	paddb	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm3
	movsd	%xmm1, %xmm0
	paddb	%xmm2, %xmm1
	movss	%xmm1, %xmm0
	paddb	%xmm3, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddb	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	paddb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	paddb	%xmm0, %xmm1
	movd	%xmm1, %r10d
	addb	%sil, %r10b
	movzbl	62(%rax,%r13), %esi
	andb	$7, %sil
	orb	%r10b, %sil
	je	.LBB0_5
	movq	-88(%rsp), %rsi
	shlq	$5, %rsi
	movq	%rsi, %xmm0
	pshufd	$68, %xmm0, %xmm0
	movdqa	%xmm0, 112(%rsp)
	movl	$32, %ecx
	movaps	.LCPI0_5(%rip), %xmm1
	movaps	.LCPI0_4(%rip), %xmm0
	.p2align	4
.LBB0_4:
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movq	%rcx, 24(%rsp)
	movdqa	80(%rsp), %xmm0
	movdqa	112(%rsp), %xmm2
	paddq	%xmm2, %xmm0
	movdqa	96(%rsp), %xmm1
	paddq	%xmm2, %xmm1
	movq	%xmm1, %rcx
	movq	%rcx, 16(%rsp)
	pshufd	$238, %xmm1, %xmm1
	movq	%xmm0, %rsi
	movq	%xmm1, %r10
	pshufd	$238, %xmm0, %xmm0
	movq	%xmm0, %r12
	movq	%r9, %r13
	movq	%r15, %r9
	movzwl	(%rax,%rcx,2), %r15d
	movzwl	(%rax,%r10,2), %r14d
	movzwl	(%rax,%rsi,2), %ebx
	movzwl	(%rax,%r12,2), %r11d
	movzbl	%r15b, %ecx
	movq	%rdx, %r8
	movq	%rax, %rdx
	movzbl	%r14b, %eax
	shll	$8, %eax
	orl	%ecx, %eax
	movzbl	%bl, %ecx
	shll	$16, %ecx
	orl	%eax, %ecx
	movl	%r11d, %eax
	shll	$24, %eax
	orl	%ecx, %eax
	cmpw	$8, %r15w
	movq	%r9, %r15
	movq	%r13, %r9
	movq	%r15, %rcx
	cmovaeq	%r13, %rcx
	cmpw	$8, %r14w
	movq	%r15, %r14
	cmovaeq	%r13, %r14
	cmpw	$8, %bx
	movq	%r15, %rbx
	cmovaeq	%r13, %rbx
	movd	(%r14,%r10,4), %xmm2
	movq	288(%rsp), %r14
	movd	(%rbx,%rsi,4), %xmm0
	movq	304(%rsp), %rbx
	movq	320(%rsp), %r10
	cmpw	$8, %r11w
	movq	%r15, %rsi
	cmovaeq	%r13, %rsi
	movd	(%rsi,%r12,4), %xmm1
	movq	272(%rsp), %rsi
	movd	%eax, %xmm3
	movq	%rdx, %rax
	movq	%r8, %rdx
	movq	16(%rsp), %r11
	movd	(%rcx,%r11,4), %xmm6
	movq	336(%rsp), %rcx
	psllw	$2, %xmm3
	pand	%xmm4, %xmm3
	movdqa	%xmm3, 192(%rsp)
	pxor	%xmm4, %xmm4
	punpcklbw	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	pshuflw	$254, %xmm3, %xmm8
	psrld	%xmm8, %xmm4
	movdqa	%xmm8, -80(%rsp)
	pshuflw	$84, %xmm3, %xmm9
	punpckldq	%xmm2, %xmm6
	movdqa	%xmm5, %xmm2
	psrld	%xmm9, %xmm2
	punpcklqdq	%xmm4, %xmm2
	pshufd	$238, %xmm3, %xmm3
	pshuflw	$254, %xmm3, %xmm13
	movdqa	%xmm5, %xmm4
	punpckldq	%xmm1, %xmm0
	psrld	%xmm13, %xmm4
	pshuflw	$84, %xmm3, %xmm14
	movdqa	%xmm6, %xmm3
	punpcklqdq	%xmm0, %xmm3
	movdqa	%xmm5, %xmm0
	psrld	%xmm14, %xmm0
	movdqa	%xmm3, %xmm6
	movdqa	%xmm3, -112(%rsp)
	punpckhqdq	%xmm4, %xmm0
	shufps	$204, %xmm0, %xmm2
	movaps	.LCPI0_10(%rip), %xmm12
	andps	%xmm12, %xmm2
	psrld	$1, %xmm6
	packuswb	%xmm2, %xmm2
	packuswb	%xmm2, %xmm2
	movdqu	(%rdi,%r11,4), %xmm5
	movdqa	.LCPI0_7(%rip), %xmm12
	pand	%xmm12, %xmm6
	movdqa	%xmm5, %xmm4
	psrld	$1, %xmm4
	pand	%xmm12, %xmm4
	punpcklbw	%xmm2, %xmm2
	movdqu	(%r8,%r11,4), %xmm1
	movdqa	%xmm1, 64(%rsp)
	movdqa	.LCPI0_14(%rip), %xmm7
	pand	.LCPI0_11(%rip), %xmm2
	psrld	%xmm8, %xmm7
	movdqa	.LCPI0_14(%rip), %xmm15
	paddd	%xmm6, %xmm4
	psrld	%xmm9, %xmm15
	movdqa	%xmm9, -48(%rsp)
	punpcklqdq	%xmm7, %xmm15
	punpcklwd	%xmm2, %xmm2
	movdqa	.LCPI0_14(%rip), %xmm7
	psrld	%xmm13, %xmm7
	movdqa	%xmm13, %xmm10
	movdqa	%xmm13, 32(%rsp)
	movdqa	%xmm2, %xmm11
	movdqa	.LCPI0_14(%rip), %xmm8
	movdqa	%xmm14, -16(%rsp)
	psrld	%xmm14, %xmm8
	movdqa	.LCPI0_13(%rip), %xmm0
	pcmpeqb	%xmm0, %xmm2
	punpckhqdq	%xmm7, %xmm8
	shufps	$204, %xmm8, %xmm15
	movaps	%xmm15, %xmm0
	movdqa	.LCPI0_12(%rip), %xmm13
	pcmpeqb	%xmm13, %xmm11
	andps	.LCPI0_10(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	pand	%xmm2, %xmm4
	punpcklbw	%xmm0, %xmm0
	pand	.LCPI0_15(%rip), %xmm0
	movdqa	%xmm1, %xmm7
	pandn	%xmm5, %xmm2
	psrld	$1, %xmm7
	pand	%xmm12, %xmm7
	paddd	%xmm6, %xmm7
	por	%xmm4, %xmm2
	movdqa	.LCPI0_17(%rip), %xmm5
	movdqa	%xmm5, %xmm4
	psrld	-80(%rsp), %xmm4
	movdqa	%xmm11, %xmm8
	pand	%xmm11, %xmm3
	movdqa	%xmm5, %xmm11
	psrld	%xmm9, %xmm11
	pandn	%xmm2, %xmm8
	movdqu	(%rbp,%r11,4), %xmm1
	movdqa	%xmm1, 48(%rsp)
	punpcklqdq	%xmm4, %xmm11
	movdqa	%xmm5, %xmm2
	por	%xmm3, %xmm8
	movdqa	%xmm8, 176(%rsp)
	psrld	%xmm10, %xmm2
	movdqa	%xmm5, %xmm3
	punpcklwd	%xmm0, %xmm0
	psrld	%xmm14, %xmm3
	punpckhqdq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm4
	shufps	$204, %xmm3, %xmm11
	movdqa	%xmm1, %xmm5
	psrld	$1, %xmm5
	pcmpeqb	%xmm13, %xmm4
	pand	%xmm12, %xmm5
	paddd	%xmm6, %xmm5
	movdqa	%xmm0, %xmm1
	movdqa	%xmm0, %xmm2
	pcmpeqb	.LCPI0_13(%rip), %xmm2
	pxor	%xmm0, %xmm0
	pcmpeqb	%xmm0, %xmm1
	movdqa	%xmm1, 160(%rsp)
	por	%xmm2, %xmm4
	pand	%xmm2, %xmm7
	movaps	%xmm11, %xmm14
	andps	.LCPI0_10(%rip), %xmm14
	packuswb	%xmm14, %xmm14
	packuswb	%xmm14, %xmm14
	movdqa	-112(%rsp), %xmm3
	pandn	%xmm3, %xmm2
	movdqa	%xmm2, -128(%rsp)
	pand	.LCPI0_18(%rip), %xmm14
	movdqa	%xmm14, %xmm2
	pcmpeqb	.LCPI0_19(%rip), %xmm2
	por	%xmm1, %xmm4
	movdqa	%xmm4, -32(%rsp)
	movdqa	%xmm14, %xmm12
	pcmpeqb	.LCPI0_20(%rip), %xmm12
	movdqa	%xmm4, %xmm1
	pcmpeqd	%xmm0, %xmm0
	pxor	%xmm0, %xmm1
	por	%xmm12, %xmm2
	movdqa	%xmm2, (%rsp)
	punpcklbw	%xmm12, %xmm12
	punpcklwd	%xmm12, %xmm12
	por	%xmm4, %xmm1
	movdqa	%xmm1, 144(%rsp)
	pand	%xmm1, %xmm12
	pslld	$31, %xmm12
	psrad	$31, %xmm12
	pand	%xmm12, %xmm5
	movdqa	%xmm3, %xmm2
	pandn	%xmm3, %xmm12
	movdqa	%xmm3, %xmm9
	movdqa	.LCPI0_0(%rip), %xmm1
	pand	%xmm1, %xmm2
	movdqa	.LCPI0_8(%rip), %xmm13
	pand	%xmm13, %xmm9
	movdqa	64(%rsp), %xmm6
	movdqa	%xmm6, %xmm8
	pand	%xmm13, %xmm8
	pand	%xmm1, %xmm6
	movaps	.LCPI0_16(%rip), %xmm4
	andps	%xmm4, %xmm15
	movdqa	%xmm2, %xmm1
	movdqa	%xmm2, -112(%rsp)
	psubd	%xmm6, %xmm1
	movdqa	%xmm9, %xmm3
	movdqa	%xmm9, %xmm10
	movdqa	%xmm9, -64(%rsp)
	psubd	%xmm8, %xmm3
	pshufd	$245, %xmm1, %xmm9
	pmuludq	%xmm15, %xmm1
	pshufd	$245, %xmm15, %xmm0
	pmuludq	%xmm3, %xmm15
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm0, %xmm9
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm1, %xmm1
	pshufd	$232, %xmm9, %xmm0
	punpckldq	%xmm0, %xmm1
	pshufd	$232, %xmm15, %xmm15
	pshufd	$232, %xmm3, %xmm0
	punpckldq	%xmm0, %xmm15
	psrld	$3, %xmm15
	paddd	%xmm8, %xmm15
	movdqa	-128(%rsp), %xmm0
	por	%xmm7, %xmm0
	movdqa	%xmm0, -128(%rsp)
	movdqa	48(%rsp), %xmm9
	movdqa	%xmm9, %xmm3
	pand	.LCPI0_0(%rip), %xmm3
	psubd	%xmm3, %xmm2
	andps	%xmm4, %xmm11
	pshufd	$245, %xmm2, %xmm7
	pmuludq	%xmm11, %xmm2
	pshufd	$245, %xmm11, %xmm8
	pmuludq	%xmm8, %xmm7
	pshufd	$232, %xmm2, %xmm0
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm0
	psrld	$3, %xmm1
	paddd	%xmm6, %xmm1
	movdqa	%xmm9, %xmm6
	pand	%xmm13, %xmm6
	movdqa	%xmm10, %xmm7
	psubd	%xmm6, %xmm7
	pmuludq	%xmm7, %xmm11
	pshufd	$245, %xmm7, %xmm7
	pmuludq	%xmm8, %xmm7
	pshufd	$232, %xmm11, %xmm8
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm8
	psrld	$3, %xmm0
	paddd	%xmm3, %xmm0
	movdqa	.LCPI0_21(%rip), %xmm4
	movdqa	%xmm4, %xmm3
	movdqa	-80(%rsp), %xmm11
	psrld	%xmm11, %xmm3
	psrld	$3, %xmm8
	paddd	%xmm6, %xmm8
	movdqa	%xmm4, %xmm6
	psrld	-48(%rsp), %xmm6
	por	%xmm5, %xmm12
	movdqa	%xmm4, %xmm2
	movdqa	32(%rsp), %xmm10
	psrld	%xmm10, %xmm2
	punpcklqdq	%xmm3, %xmm6
	movdqa	%xmm4, %xmm3
	psrld	-16(%rsp), %xmm3
	punpckhqdq	%xmm2, %xmm3
	shufps	$204, %xmm3, %xmm6
	andps	.LCPI0_22(%rip), %xmm6
	movdqu	(%rsi,%r11,4), %xmm2
	movdqa	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	movdqa	%xmm2, 128(%rsp)
	pand	.LCPI0_0(%rip), %xmm3
	movdqa	-112(%rsp), %xmm2
	psubd	%xmm3, %xmm2
	pshufd	$245, %xmm2, %xmm7
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm6, %xmm9
	pmuludq	%xmm9, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm2
	psrld	$3, %xmm2
	paddd	%xmm3, %xmm2
	movdqa	%xmm4, %xmm3
	pand	%xmm13, %xmm3
	movdqa	%xmm13, %xmm4
	movdqa	-64(%rsp), %xmm5
	movdqa	%xmm5, %xmm13
	psubd	%xmm3, %xmm13
	movdqa	%xmm6, %xmm7
	pmuludq	%xmm13, %xmm6
	pshufd	$245, %xmm13, %xmm13
	pmuludq	%xmm9, %xmm13
	pand	.LCPI0_0(%rip), %xmm1
	pand	%xmm4, %xmm15
	por	%xmm1, %xmm15
	pshufd	$232, %xmm6, %xmm6
	pshufd	$232, %xmm13, %xmm1
	punpckldq	%xmm1, %xmm6
	psrld	$3, %xmm6
	paddd	%xmm3, %xmm6
	pand	.LCPI0_0(%rip), %xmm0
	pand	%xmm4, %xmm8
	por	%xmm0, %xmm8
	movdqa	.LCPI0_23(%rip), %xmm3
	movdqa	%xmm3, %xmm0
	psrld	%xmm11, %xmm0
	pand	%xmm4, %xmm6
	movdqa	%xmm3, %xmm1
	movdqa	-48(%rsp), %xmm11
	psrld	%xmm11, %xmm1
	pand	.LCPI0_0(%rip), %xmm2
	por	%xmm2, %xmm6
	movdqa	%xmm3, %xmm2
	psrld	%xmm10, %xmm2
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm3, %xmm0
	movdqa	-16(%rsp), %xmm10
	psrld	%xmm10, %xmm0
	punpckhqdq	%xmm2, %xmm0
	shufps	$204, %xmm0, %xmm1
	movdqu	(%r14,%r11,4), %xmm2
	movdqa	%xmm2, %xmm0
	pand	.LCPI0_0(%rip), %xmm0
	movdqa	-112(%rsp), %xmm3
	psubd	%xmm0, %xmm3
	psrld	$2, %xmm3
	paddd	%xmm0, %xmm3
	movdqa	%xmm2, %xmm0
	pand	%xmm4, %xmm0
	psubd	%xmm0, %xmm5
	psrld	$2, %xmm5
	paddd	%xmm0, %xmm5
	pand	.LCPI0_0(%rip), %xmm3
	pand	%xmm4, %xmm5
	por	%xmm3, %xmm5
	movdqa	-32(%rsp), %xmm0
	movdqa	-128(%rsp), %xmm3
	pand	%xmm0, %xmm3
	movdqa	%xmm3, -128(%rsp)
	pandn	%xmm15, %xmm0
	movdqa	%xmm0, -32(%rsp)
	pslld	$30, %xmm1
	psrld	$31, %xmm1
	movdqa	144(%rsp), %xmm13
	pand	%xmm13, %xmm1
	pslld	$31, %xmm1
	movdqa	.LCPI0_24(%rip), %xmm4
	movdqa	%xmm4, %xmm3
	psrld	-80(%rsp), %xmm3
	psrad	$31, %xmm1
	movdqa	%xmm4, %xmm0
	psrld	%xmm11, %xmm0
	pand	%xmm1, %xmm5
	pandn	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movdqa	32(%rsp), %xmm15
	psrld	%xmm15, %xmm2
	por	%xmm5, %xmm1
	movdqa	%xmm4, %xmm9
	psrld	%xmm10, %xmm9
	punpcklqdq	%xmm3, %xmm0
	punpckhqdq	%xmm2, %xmm9
	shufps	$204, %xmm9, %xmm0
	movdqu	(%rbx,%r11,4), %xmm3
	movdqa	%xmm3, %xmm9
	pand	.LCPI0_0(%rip), %xmm9
	movdqa	-112(%rsp), %xmm11
	movdqa	%xmm11, %xmm2
	psubd	%xmm9, %xmm2
	psrld	$2, %xmm2
	paddd	%xmm9, %xmm2
	pxor	%xmm4, %xmm4
	pcmpeqb	%xmm4, %xmm14
	movdqa	(%rsp), %xmm5
	por	%xmm14, %xmm5
	punpcklbw	%xmm5, %xmm5
	punpcklwd	%xmm5, %xmm5
	pand	%xmm13, %xmm5
	pandn	%xmm13, %xmm5
	movdqa	%xmm13, %xmm10
	pslld	$31, %xmm5
	psrad	$31, %xmm5
	pand	%xmm5, %xmm8
	pandn	%xmm12, %xmm5
	movdqa	%xmm3, %xmm9
	movdqa	.LCPI0_8(%rip), %xmm13
	pand	%xmm13, %xmm9
	movdqa	-64(%rsp), %xmm12
	psubd	%xmm9, %xmm12
	psrld	$2, %xmm12
	paddd	%xmm9, %xmm12
	pcmpgtd	%xmm4, %xmm7
	pand	%xmm10, %xmm7
	pslld	$31, %xmm7
	psrad	$31, %xmm7
	pand	%xmm7, %xmm6
	pandn	128(%rsp), %xmm7
	movdqa	%xmm7, %xmm4
	pand	.LCPI0_0(%rip), %xmm2
	pand	%xmm13, %xmm12
	por	%xmm2, %xmm12
	pslld	$30, %xmm0
	psrld	$31, %xmm0
	pand	%xmm10, %xmm0
	movdqa	%xmm10, %xmm13
	pslld	$31, %xmm0
	psrad	$31, %xmm0
	pand	%xmm0, %xmm12
	pandn	%xmm3, %xmm0
	por	%xmm12, %xmm0
	movaps	-32(%rsp), %xmm7
	orps	-128(%rsp), %xmm7
	movdqa	.LCPI0_25(%rip), %xmm3
	movdqa	%xmm3, %xmm2
	psrld	-80(%rsp), %xmm2
	movdqa	%xmm3, %xmm10
	psrld	-48(%rsp), %xmm10
	punpcklqdq	%xmm2, %xmm10
	por	%xmm8, %xmm5
	movdqa	%xmm5, (%rsp)
	movdqa	%xmm3, %xmm2
	psrld	%xmm15, %xmm2
	psrld	-16(%rsp), %xmm3
	punpckhqdq	%xmm2, %xmm3
	por	%xmm6, %xmm4
	movdqa	%xmm4, -128(%rsp)
	shufps	$204, %xmm3, %xmm10
	movdqu	(%r10,%r11,4), %xmm3
	andps	.LCPI0_22(%rip), %xmm10
	movdqa	%xmm3, %xmm2
	pand	.LCPI0_0(%rip), %xmm2
	psubd	%xmm2, %xmm11
	pshufd	$245, %xmm11, %xmm8
	pmuludq	%xmm10, %xmm11
	pshufd	$245, %xmm10, %xmm9
	pmuludq	%xmm9, %xmm8
	pshufd	$232, %xmm11, %xmm6
	pshufd	$232, %xmm8, %xmm8
	punpckldq	%xmm8, %xmm6
	movaps	160(%rsp), %xmm12
	movaps	64(%rsp), %xmm15
	andps	%xmm12, %xmm15
	andnps	%xmm7, %xmm12
	psrld	$3, %xmm6
	paddd	%xmm2, %xmm6
	movdqa	%xmm3, %xmm8
	movdqa	.LCPI0_8(%rip), %xmm5
	pand	%xmm5, %xmm8
	movdqa	-64(%rsp), %xmm2
	movdqa	%xmm2, %xmm11
	movdqa	%xmm2, %xmm7
	psubd	%xmm8, %xmm11
	movdqa	%xmm10, %xmm2
	pmuludq	%xmm11, %xmm10
	pshufd	$245, %xmm11, %xmm11
	pmuludq	%xmm9, %xmm11
	pshufd	$232, %xmm11, %xmm9
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm9, %xmm10
	movdqa	.LCPI0_0(%rip), %xmm9
	punpcklbw	%xmm14, %xmm14
	punpcklwd	%xmm14, %xmm14
	pand	%xmm13, %xmm14
	pslld	$31, %xmm14
	psrad	$31, %xmm14
	movdqa	48(%rsp), %xmm11
	pand	%xmm14, %xmm11
	pandn	(%rsp), %xmm14
	psrld	$3, %xmm10
	paddd	%xmm8, %xmm10
	pxor	%xmm4, %xmm4
	pand	%xmm5, %xmm10
	movdqa	%xmm5, %xmm8
	pand	%xmm9, %xmm6
	por	%xmm6, %xmm10
	pcmpgtd	%xmm4, %xmm2
	pand	%xmm13, %xmm2
	pslld	$31, %xmm2
	psrad	$31, %xmm2
	pand	%xmm2, %xmm10
	pandn	%xmm3, %xmm2
	orps	%xmm15, %xmm12
	por	%xmm10, %xmm2
	movdqa	192(%rsp), %xmm15
	punpcklbw	%xmm15, %xmm15
	punpcklwd	%xmm15, %xmm15
	movdqa	%xmm15, %xmm3
	pcmpeqb	.LCPI0_26(%rip), %xmm3
	pand	%xmm13, %xmm3
	movdqu	(%rcx,%r11,4), %xmm5
	por	%xmm11, %xmm14
	movdqa	%xmm5, %xmm6
	pand	%xmm9, %xmm6
	movdqa	-112(%rsp), %xmm10
	psubd	%xmm6, %xmm10
	psrld	$2, %xmm10
	paddd	%xmm6, %xmm10
	movdqa	%xmm5, %xmm6
	pand	%xmm8, %xmm6
	movdqa	%xmm7, %xmm11
	psubd	%xmm6, %xmm11
	psrld	$2, %xmm11
	paddd	%xmm6, %xmm11
	movdqa	.LCPI0_28(%rip), %xmm6
	movdqa	.LCPI0_27(%rip), %xmm4
	pand	%xmm8, %xmm11
	pand	%xmm9, %xmm10
	por	%xmm10, %xmm11
	pslld	$31, %xmm3
	psrad	$31, %xmm3
	pand	%xmm3, %xmm11
	pandn	%xmm5, %xmm3
	por	%xmm11, %xmm3
	movaps	176(%rsp), %xmm5
	movups	%xmm5, (%rdi,%r11,4)
	movups	%xmm12, (%r8,%r11,4)
	pcmpeqb	%xmm4, %xmm15
	movdqa	%xmm15, %xmm5
	pandn	%xmm0, %xmm5
	movdqu	%xmm1, (%r14,%r11,4)
	pand	%xmm15, %xmm1
	por	%xmm1, %xmm5
	movdqu	%xmm5, (%rbx,%r11,4)
	movdqa	.LCPI0_9(%rip), %xmm5
	movdqu	%xmm14, (%rbp,%r11,4)
	movd	.LCPI0_6(%rip), %xmm4
	movdqa	%xmm15, %xmm0
	pandn	%xmm2, %xmm0
	movdqa	-128(%rsp), %xmm2
	movdqu	%xmm2, (%rsi,%r11,4)
	pand	%xmm15, %xmm2
	por	%xmm0, %xmm2
	movdqa	80(%rsp), %xmm0
	pandn	%xmm3, %xmm15
	por	%xmm1, %xmm15
	movdqa	96(%rsp), %xmm1
	movdqu	%xmm2, (%r10,%r11,4)
	movdqu	%xmm15, (%rcx,%r11,4)
	movq	24(%rsp), %rcx
	paddq	%xmm6, %xmm1
	paddq	%xmm6, %xmm0
	addq	$-4, %rcx
	jne	.LBB0_4
	jmp	.LBB0_5
.Lfunc_end0:
	.size	ouro_xbmix4_any, .Lfunc_end0-ouro_xbmix4_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
