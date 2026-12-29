/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	65536
.LCPI0_2:
	.long	8
.LCPI0_4:
	.long	4294934528
.LCPI0_5:
	.long	32767
.LCPI0_6:
	.long	511
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_3:
	.byte	255
	.byte	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_7:
	.byte	0
	.byte	4
	.byte	8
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
.LCPI0_8:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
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
	.text
	.globl	ouro_rotate1_avx2
	.p2align	4
	.type	ouro_rotate1_avx2,@function
ouro_rotate1_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$120, %rsp
	movq	%r8, 72(%rsp)
	movl	(%rdx), %ecx
	cmpl	$-999999999, %ecx
	movl	$-1000000000, %r12d
	cmovll	%r12d, %ecx
	cmpl	$1000000000, %ecx
	movl	$1000000000, %eax
	cmovgel	%eax, %ecx
	movl	4(%rdx), %r8d
	cmpl	$-999999999, %r8d
	cmovgel	%r8d, %r12d
	cmpl	$1000000000, %r12d
	cmovgel	%eax, %r12d
	movl	8(%rdx), %r8d
	cmpl	$-65535, %r8d
	movl	$-65536, %ebp
	cmovll	%ebp, %r8d
	cmpl	$65536, %r8d
	movl	$65536, %eax
	cmovgel	%eax, %r8d
	movl	%r8d, (%rsp)
	movl	12(%rdx), %r9d
	cmpl	$-65535, %r9d
	cmovgel	%r9d, %ebp
	movq	%rsi, 16(%rsp)
	cmpl	$65536, %ebp
	cmovgel	%eax, %ebp
	movl	16(%rdx), %eax
	xorl	%r9d, %r9d
	testl	%eax, %eax
	cmovlel	%r9d, %eax
	cmpl	$65535, %eax
	movl	$65535, %r10d
	cmovll	%eax, %r10d
	movl	20(%rdx), %ebx
	testl	%ebx, %ebx
	movl	$0, %eax
	cmovgl	%ebx, %eax
	cmpl	$1024, %eax
	movl	$1024, %r8d
	cmovll	%eax, %r8d
	movl	24(%rdx), %eax
	cmpl	$2, %eax
	movl	$1, %r11d
	cmovgel	%eax, %r11d
	cmpl	$32767, %r11d
	movl	$32767, %eax
	cmovgel	%eax, %r11d
	movl	28(%rdx), %edx
	testl	%edx, %edx
	cmovgl	%edx, %r9d
	cmpl	$32767, %r9d
	cmovgel	%eax, %r9d
	testl	%ebx, %ebx
	jle	.LBB0_26
	leal	-1(%r11), %edx
	vmovd	%ebp, %xmm2
	vmovd	%r12d, %xmm3
	movl	%ebx, 28(%rsp)
	cmpl	$8, %ebx
	movl	%ebp, 12(%rsp)
	jae	.LBB0_3
	movq	%r8, %r15
	xorl	%r13d, %r13d
	jmp	.LBB0_6
.LBB0_3:
	movl	%r8d, %r13d
	andl	$2040, %r13d
	vmovd	%edx, %xmm0
	vpbroadcastw	%xmm0, %xmm9
	vmovss	(%rsp), %xmm0
	vbroadcastss	%xmm0, %ymm0
	vmovups	%ymm0, 80(%rsp)
	vmovd	%ecx, %xmm1
	vpbroadcastd	%xmm1, %ymm1
	vmovdqa	%xmm2, 48(%rsp)
	vpbroadcastd	%xmm2, %ymm2
	vmovdqa	%xmm3, 32(%rsp)
	vpbroadcastd	%xmm3, %ymm3
	vmovd	%r11d, %xmm4
	vpbroadcastw	%xmm4, %xmm4
	vmovd	%r9d, %xmm5
	vpbroadcastw	%xmm5, %xmm5
	vmovd	%r10d, %xmm6
	vpbroadcastd	%xmm6, %ymm6
	leaq	(,%r8,4), %r15
	andq	$-32, %r15
	vmovdqa	.LCPI0_0(%rip), %ymm7
	xorl	%ebx, %ebx
	vpxor	%xmm8, %xmm8, %xmm8
	vpminuw	%xmm9, %xmm4, %xmm9
	vbroadcastss	.LCPI0_1(%rip), %ymm12
	vpbroadcastd	.LCPI0_2(%rip), %ymm13
	movq	208(%rsp), %rax
	movq	192(%rsp), %r14
	movq	176(%rsp), %rsi
	.p2align	4
.LBB0_4:
	vpmulld	80(%rsp), %ymm7, %ymm14
	vpaddd	%ymm1, %ymm14, %ymm14
	vpmulld	%ymm7, %ymm2, %ymm15
	vpsubd	%ymm15, %ymm3, %ymm15
	vpsrld	$16, %ymm14, %ymm10
	vextracti128	$1, %ymm10, %xmm11
	vpackusdw	%xmm11, %xmm10, %xmm10
	vpmaxsw	%xmm8, %xmm10, %xmm11
	vpminuw	%xmm9, %xmm11, %xmm11
	vpsrld	$16, %ymm15, %ymm15
	vextracti128	$1, %ymm15, %xmm0
	vpackusdw	%xmm0, %xmm15, %xmm0
	vpmaxsw	%xmm0, %xmm8, %xmm0
	vpminuw	%xmm5, %xmm0, %xmm0
	vpmovzxwd	%xmm0, %ymm15
	vpmulld	%ymm15, %ymm6, %ymm15
	vpmovzxwd	%xmm11, %ymm11
	vpaddd	%ymm11, %ymm15, %ymm15
	vmovdqu	%ymm15, (%rsi,%rbx)
	vpcmpeqd	%xmm15, %xmm15, %xmm15
	vpsubw	%xmm15, %xmm0, %xmm0
	vpminuw	%xmm5, %xmm0, %xmm0
	vpmovzxwd	%xmm0, %ymm0
	vpmulld	%ymm0, %ymm6, %ymm0
	vpaddd	%ymm0, %ymm11, %ymm0
	vmovdqu	%ymm0, (%r14,%rbx)
	vpcmpgtw	%xmm10, %xmm4, %xmm0
	vpmovsxwd	%xmm0, %ymm0
	vpxor	%xmm10, %xmm10, %xmm10
	vpblendw	$170, %ymm10, %ymm14, %ymm10
	vblendvps	%ymm0, %ymm10, %ymm12, %ymm0
	vmovups	%ymm0, (%rax,%rbx)
	vpaddd	%ymm7, %ymm13, %ymm7
	addq	$32, %rbx
	cmpq	%rbx, %r15
	jne	.LBB0_4
	movq	%r8, %r15
	cmpl	%r8d, %r13d
	vmovdqa	48(%rsp), %xmm2
	vmovdqa	32(%rsp), %xmm3
	jne	.LBB0_6
.LBB0_12:
	movq	240(%rsp), %r8
	movq	224(%rsp), %r13
	xorl	%ebp, %ebp
	movq	16(%rsp), %rbx
	subq	$1, %rbx
	cmovbq	%rbp, %rbx
	movq	%r15, %r14
	movq	192(%rsp), %r15
	movq	176(%rsp), %rcx
	.p2align	4
.LBB0_13:
	movslq	(%rcx,%rbp,4), %rdx
	cmpq	%rdx, %rbx
	jbe	.LBB0_27
	movzwl	(%rdi,%rdx), %eax
	movw	%ax, (%r13,%rbp,2)
	movslq	(%r15,%rbp,4), %rdx
	cmpq	%rdx, %rbx
	jbe	.LBB0_30
.LBB0_29:
	movzwl	(%rdi,%rdx), %eax
.LBB0_31:
	movw	%ax, (%r8,%rbp,2)
	incq	%rbp
	cmpq	%rbp, %r14
	jne	.LBB0_13
	jmp	.LBB0_15
.LBB0_27:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	16(%rsp), %rsi
	vmovdqa	%xmm2, 48(%rsp)
	vmovdqa	%xmm3, 32(%rsp)
	vzeroupper
	callq	ouro.two.i8
	movq	240(%rsp), %r8
	vmovdqa	32(%rsp), %xmm3
	vmovdqa	48(%rsp), %xmm2
	movq	176(%rsp), %rcx
	movq	(%rsp), %rdi
	movw	%ax, (%r13,%rbp,2)
	movslq	(%r15,%rbp,4), %rdx
	cmpq	%rdx, %rbx
	ja	.LBB0_29
.LBB0_30:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	16(%rsp), %rsi
	vmovdqa	%xmm2, 48(%rsp)
	vmovdqa	%xmm3, 32(%rsp)
	vzeroupper
	callq	ouro.two.i8
	movq	240(%rsp), %r8
	vmovdqa	32(%rsp), %xmm3
	vmovdqa	48(%rsp), %xmm2
	movq	176(%rsp), %rcx
	movq	(%rsp), %rdi
	jmp	.LBB0_31
.LBB0_15:
	xorl	%eax, %eax
	cmpl	$8, 28(%rsp)
	jae	.LBB0_17
	xorl	%ecx, %ecx
	movl	12(%rsp), %r10d
	movq	208(%rsp), %r11
	jmp	.LBB0_20
.LBB0_6:
	movl	%ebp, %eax
	imull	%r13d, %eax
	movl	%r12d, %r14d
	subl	%eax, %r14d
	movl	(%rsp), %eax
	imull	%r13d, %eax
	addl	%eax, %ecx
	jmp	.LBB0_7
	.p2align	4
.LBB0_11:
	movzwl	%bp, %esi
	imull	%r10d, %esi
	addl	%ebx, %esi
	movq	192(%rsp), %rbx
	movl	%esi, (%rbx,%r13,4)
	cmpw	%r11w, %ax
	movzwl	%cx, %eax
	movl	$65536, %esi
	cmovgel	%esi, %eax
	movq	208(%rsp), %rsi
	movl	%eax, (%rsi,%r13,4)
	incq	%r13
	subl	12(%rsp), %r14d
	addl	(%rsp), %ecx
	cmpq	%r13, %r15
	je	.LBB0_12
.LBB0_7:
	movl	%ecx, %eax
	shrl	$16, %eax
	testw	%ax, %ax
	movl	%eax, %ebx
	movl	$0, %esi
	cmovlel	%esi, %ebx
	cmpw	%r11w, %bx
	cmovael	%r11d, %ebx
	movl	%r14d, %ebp
	shrl	$16, %ebp
	testw	%bp, %bp
	cmovlel	%esi, %ebp
	cmpw	%r9w, %bp
	cmovael	%r9d, %ebp
	cmpw	%dx, %bx
	jb	.LBB0_9
	movl	%edx, %ebx
.LBB0_9:
	movzwl	%bp, %esi
	imull	%r10d, %esi
	movzwl	%bx, %ebx
	addl	%ebx, %esi
	movq	176(%rsp), %r8
	movl	%esi, (%r8,%r13,4)
	incl	%ebp
	cmpw	%r9w, %bp
	jb	.LBB0_11
	movl	%r9d, %ebp
	jmp	.LBB0_11
.LBB0_17:
	movl	%r14d, %ecx
	andl	$2040, %ecx
	vpbroadcastd	%xmm2, %ymm0
	vpbroadcastd	%xmm3, %ymm1
	vmovdqa	.LCPI0_0(%rip), %ymm2
	xorl	%edx, %edx
	vpbroadcastd	.LCPI0_1(%rip), %ymm3
	vpbroadcastw	.LCPI0_3(%rip), %xmm4
	vpbroadcastd	.LCPI0_4(%rip), %ymm5
	vpbroadcastd	.LCPI0_5(%rip), %ymm6
	vpbroadcastd	.LCPI0_6(%rip), %ymm7
	vpxor	%xmm8, %xmm8, %xmm8
	vmovd	.LCPI0_8(%rip), %xmm9
	vpbroadcastd	.LCPI0_2(%rip), %ymm10
	movl	12(%rsp), %r10d
	movq	208(%rsp), %r11
	movq	72(%rsp), %rsi
	.p2align	4
.LBB0_18:
	vpmaxsd	(%r11,%rdx,4), %ymm8, %ymm11
	vpminsd	%ymm3, %ymm11, %ymm11
	vmovdqu	(%r13,%rdx,2), %xmm12
	vmovdqu	(%r8,%rdx,2), %xmm13
	vpand	%xmm4, %xmm12, %xmm14
	vpsrlw	$8, %xmm12, %xmm12
	vpsubw	%xmm14, %xmm12, %xmm12
	vpmovzxwd	%xmm14, %ymm14
	vpslld	$16, %ymm14, %ymm14
	vpmovsxwd	%xmm12, %ymm12
	vpmulld	%ymm12, %ymm11, %ymm12
	vpaddd	%ymm14, %ymm12, %ymm12
	vpand	%xmm4, %xmm13, %xmm14
	vpsrlw	$8, %xmm13, %xmm13
	vpsubw	%xmm14, %xmm13, %xmm13
	vpmovsxwd	%xmm13, %ymm13
	vpmulld	%ymm13, %ymm11, %ymm11
	vpmulld	%ymm2, %ymm0, %ymm13
	vpsubd	%ymm13, %ymm1, %ymm13
	vpmovzxwd	%xmm14, %ymm14
	vpslld	$16, %ymm14, %ymm14
	vpaddd	%ymm14, %ymm11, %ymm11
	vpsubd	%ymm12, %ymm11, %ymm11
	vpsrad	$9, %ymm11, %ymm14
	vpmaxsd	%ymm5, %ymm14, %ymm14
	vpminsd	%ymm6, %ymm14, %ymm14
	vpblendw	$170, %ymm8, %ymm13, %ymm13
	vpmulld	%ymm13, %ymm14, %ymm14
	vpand	%ymm7, %ymm11, %ymm11
	vpmulld	%ymm13, %ymm11, %ymm11
	vpslld	$7, %ymm12, %ymm12
	vpsrld	$9, %ymm11, %ymm11
	vpaddd	%ymm12, %ymm11, %ymm11
	vpaddd	%ymm14, %ymm11, %ymm11
	vpsrld	$23, %ymm11, %ymm11
	vextracti128	$1, %ymm11, %xmm12
	vpshufb	%xmm9, %xmm12, %xmm12
	vpshufb	%xmm9, %xmm11, %xmm11
	vpunpckldq	%xmm12, %xmm11, %xmm11
	vmovq	%xmm11, (%rsi,%rdx)
	addq	$8, %rdx
	vpaddd	%ymm2, %ymm10, %ymm2
	cmpq	%rdx, %rcx
	jne	.LBB0_18
	cmpl	%r14d, %ecx
	jne	.LBB0_20
.LBB0_26:
	addq	$120, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.LBB0_20:
	movl	%r10d, %edx
	imull	%ecx, %edx
	subl	%edx, %r12d
	movl	$65536, %edx
	jmp	.LBB0_21
	.p2align	4
.LBB0_25:
	shll	$7, %esi
	movzwl	%r12w, %r8d
	imull	%r8d, %r9d
	andl	$511, %edi
	imull	%r8d, %edi
	shrl	$9, %edi
	addl	%esi, %edi
	addl	%r9d, %edi
	shrl	$23, %edi
	movq	72(%rsp), %rsi
	movb	%dil, (%rsi,%rcx)
	incq	%rcx
	subl	%r10d, %r12d
	cmpq	%rcx, %r14
	movq	%rbx, %r8
	je	.LBB0_26
.LBB0_21:
	movl	(%r11,%rcx,4), %r9d
	testl	%r9d, %r9d
	cmovlel	%eax, %r9d
	cmpl	$65536, %r9d
	cmovgel	%edx, %r9d
	movzwl	(%r13,%rcx,2), %esi
	movq	%r8, %rbx
	movzwl	(%r8,%rcx,2), %edi
	movzbl	%sil, %r8d
	shrl	$8, %esi
	subl	%r8d, %esi
	shll	$16, %r8d
	movswl	%si, %esi
	imull	%r9d, %esi
	addl	%r8d, %esi
	movzbl	%dil, %r8d
	shrl	$8, %edi
	subl	%r8d, %edi
	shll	$16, %r8d
	movswl	%di, %edi
	imull	%r9d, %edi
	addl	%r8d, %edi
	subl	%esi, %edi
	movl	%edi, %r9d
	sarl	$9, %r9d
	cmpl	$-32767, %r9d
	jge	.LBB0_23
	movl	$-32768, %r9d
.LBB0_23:
	cmpl	$32767, %r9d
	jl	.LBB0_25
	movl	$32767, %r9d
	jmp	.LBB0_25
.Lfunc_end0:
	.size	ouro_rotate1_avx2, .Lfunc_end0-ouro_rotate1_avx2
	.section	.text.unlikely.,"ax",@progbits
	.p2align	4
	.type	ouro.two.i8,@function
ouro.two.i8:
	cmpq	%rsi, %rdx
	jae	.LBB1_1
	movzbl	(%rdi,%rdx), %eax
	jmp	.LBB1_3
.LBB1_1:
	xorl	%eax, %eax
.LBB1_3:
	incq	%rdx
	cmpq	%rsi, %rdx
	jae	.LBB1_4
	movzbl	(%rdi,%rdx), %ecx
	shll	$8, %ecx
	jmp	.LBB1_6
.LBB1_4:
	xorl	%ecx, %ecx
.LBB1_6:
	movzwl	%ax, %eax
	orl	%ecx, %eax
	retq
.Lfunc_end1:
	.size	ouro.two.i8, .Lfunc_end1-ouro.two.i8
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
