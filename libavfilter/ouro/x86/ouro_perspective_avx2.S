/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
.LCPI0_1:
	.long	256
.LCPI0_4:
	.long	32768
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.short	256
	.short	256
	.short	256
	.short	256
	.short	256
	.short	256
	.short	256
	.short	256
.LCPI0_5:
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
.LCPI0_6:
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
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_3:
	.byte	255
	.byte	0
	.text
	.globl	ouro_perspective_avx2
	.p2align	4
	.type	ouro_perspective_avx2,@function
ouro_perspective_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$56, %rsp
	movl	(%r8), %eax
	movl	4(%r8), %ebp
	xorl	%r9d, %r9d
	testl	%eax, %eax
	cmovlel	%r9d, %eax
	cmpl	$65535, %eax
	movl	$65535, %ecx
	cmovll	%eax, %ecx
	movl	%ecx, (%rsp)
	cmpl	$2, %ebp
	movl	$1, %r12d
	cmovll	%r12d, %ebp
	cmpl	$32767, %ebp
	movl	$32767, %eax
	cmovgel	%eax, %ebp
	movl	8(%r8), %ecx
	cmpl	$2, %ecx
	cmovgel	%ecx, %r12d
	cmpl	$32767, %r12d
	cmovgel	%eax, %r12d
	movl	12(%r8), %ebx
	testl	%ebx, %ebx
	movl	$0, %eax
	cmovgl	%ebx, %eax
	cmpl	$1024, %eax
	movl	$1024, %r11d
	cmovll	%eax, %r11d
	movl	16(%r8), %eax
	testl	%eax, %eax
	movl	$0, %r10d
	cmovgl	%eax, %r10d
	cmpl	$3, %r10d
	movl	$3, %ecx
	cmovgel	%ecx, %r10d
	movl	%r10d, 16(%rsp)
	movl	20(%r8), %r8d
	testl	%r8d, %r8d
	cmovgl	%r8d, %r9d
	movq	%rsi, 32(%rsp)
	cmpl	$3, %r9d
	cmovgel	%ecx, %r9d
	movl	%r9d, 20(%rsp)
	movq	224(%rsp), %r9
	movq	208(%rsp), %r14
	testl	%eax, %eax
	movq	%r11, 24(%rsp)
	jle	.LBB0_9
	testl	%ebx, %ebx
	jle	.LBB0_48
	movl	16(%rsp), %ecx
	cmpl	$8, %ebx
	jae	.LBB0_4
	xorl	%r10d, %r10d
	jmp	.LBB0_7
.LBB0_9:
	testl	%ebx, %ebx
	jle	.LBB0_48
	cmpl	$4, %ebx
	jae	.LBB0_12
	xorl	%ecx, %ecx
	jmp	.LBB0_21
.LBB0_4:
	movq	%r12, 40(%rsp)
	movq	%rbp, 48(%rsp)
	movl	%ebx, 12(%rsp)
	movl	%r11d, %r10d
	andl	$2040, %r10d
	leaq	(%r11,%r11), %rax
	andq	$-16, %rax
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_5:
	leaq	2(%r12), %rbx
	leaq	4(%r12), %r9
	leaq	6(%r12), %r8
	leaq	8(%r12), %r15
	leaq	10(%r12), %r13
	leaq	12(%r12), %rbp
	leaq	14(%r12), %r11
	movq	%r12, %rsi
	shlq	%cl, %rsi
	shlq	%cl, %rbx
	shlq	%cl, %r9
	shlq	%cl, %r8
	shlq	%cl, %r15
	shlq	%cl, %r13
	shlq	%cl, %rbp
	shlq	%cl, %r11
	vmovd	(%rdx,%rsi,4), %xmm0
	vpinsrd	$1, (%rdx,%rbx,4), %xmm0, %xmm0
	vpinsrd	$2, (%rdx,%r9,4), %xmm0, %xmm0
	vpinsrd	$3, (%rdx,%r8,4), %xmm0, %xmm0
	vmovd	(%rdx,%r15,4), %xmm1
	vpinsrd	$1, (%rdx,%r13,4), %xmm1, %xmm1
	vpinsrd	$2, (%rdx,%rbp,4), %xmm1, %xmm1
	vpinsrd	$3, (%rdx,%r11,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 16(%r14,%r12,2)
	vmovd	4(%rdx,%rsi,4), %xmm1
	vpinsrd	$1, 4(%rdx,%rbx,4), %xmm1, %xmm1
	vpinsrd	$2, 4(%rdx,%r9,4), %xmm1, %xmm1
	movq	224(%rsp), %r9
	vpinsrd	$3, 4(%rdx,%r8,4), %xmm1, %xmm1
	vmovdqu	%xmm0, (%r14,%r12,2)
	vmovd	4(%rdx,%r15,4), %xmm0
	vpinsrd	$1, 4(%rdx,%r13,4), %xmm0, %xmm0
	vpinsrd	$2, 4(%rdx,%rbp,4), %xmm0, %xmm0
	vpinsrd	$3, 4(%rdx,%r11,4), %xmm0, %xmm0
	vmovdqu	%xmm0, 16(%r9,%r12,2)
	vmovdqu	%xmm1, (%r9,%r12,2)
	addq	$16, %r12
	cmpq	%r12, %rax
	jne	.LBB0_5
	movq	24(%rsp), %r11
	cmpl	%r11d, %r10d
	movl	12(%rsp), %ebx
	movq	48(%rsp), %rbp
	movq	40(%rsp), %r12
	je	.LBB0_22
.LBB0_7:
	movq	%r11, %rax
	subq	%r10, %rax
	addl	%r10d, %r10d
	.p2align	4
.LBB0_8:
	movq	%r10, %rsi
	shlq	%cl, %rsi
	movl	(%rdx,%rsi,4), %r8d
	movl	%r8d, (%r14,%r10,2)
	movl	4(%rdx,%rsi,4), %esi
	movl	%esi, (%r9,%r10,2)
	addq	$2, %r10
	decq	%rax
	jne	.LBB0_8
	jmp	.LBB0_22
.LBB0_12:
	cmpl	$16, %ebx
	jae	.LBB0_14
	xorl	%ecx, %ecx
	jmp	.LBB0_18
.LBB0_14:
	movl	%r11d, %ecx
	andl	$2032, %ecx
	leaq	(%r11,%r11), %rax
	andq	$-32, %rax
	xorl	%esi, %esi
	.p2align	4
.LBB0_15:
	vmovups	(%rdx,%rsi,4), %ymm0
	vmovups	32(%rdx,%rsi,4), %ymm1
	vmovups	64(%rdx,%rsi,4), %ymm2
	vmovups	96(%rdx,%rsi,4), %ymm3
	vshufps	$136, %ymm1, %ymm0, %ymm4
	vpermpd	$216, %ymm4, %ymm4
	vshufps	$221, %ymm1, %ymm0, %ymm0
	vpermpd	$216, %ymm0, %ymm0
	vshufps	$136, %ymm3, %ymm2, %ymm1
	vpermpd	$216, %ymm1, %ymm1
	vshufps	$221, %ymm3, %ymm2, %ymm2
	vpermpd	$216, %ymm2, %ymm2
	vmovups	%ymm4, (%r14,%rsi,2)
	vmovups	%ymm1, 32(%r14,%rsi,2)
	vmovups	%ymm0, (%r9,%rsi,2)
	vmovups	%ymm2, 32(%r9,%rsi,2)
	addq	$32, %rsi
	cmpq	%rsi, %rax
	jne	.LBB0_15
	cmpl	%r11d, %ecx
	je	.LBB0_22
	testb	$12, %r11b
	je	.LBB0_21
.LBB0_18:
	movq	%rcx, %rax
	movl	%r11d, %ecx
	andl	$2044, %ecx
	.p2align	4
.LBB0_19:
	vmovups	(%rdx,%rax,8), %xmm0
	vmovups	16(%rdx,%rax,8), %xmm1
	vshufps	$136, %xmm1, %xmm0, %xmm2
	vshufps	$221, %xmm1, %xmm0, %xmm0
	vmovups	%xmm2, (%r14,%rax,4)
	vmovups	%xmm0, (%r9,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_19
	cmpl	%r11d, %ecx
	je	.LBB0_22
	.p2align	4
.LBB0_21:
	movl	(%rdx,%rcx,8), %eax
	movl	%eax, (%r14,%rcx,4)
	movl	4(%rdx,%rcx,8), %eax
	movl	%eax, (%r9,%rcx,4)
	incq	%rcx
	cmpq	%rcx, %r11
	jne	.LBB0_21
.LBB0_22:
	movq	128(%rsp), %r8
	leal	-1(%rbp), %eax
	movzwl	%ax, %edx
	leal	-1(%r12), %eax
	movzwl	%ax, %r13d
	xorl	%r10d, %r10d
	movl	%ebx, 12(%rsp)
	cmpl	$8, %ebx
	movq	%r12, %rax
	jae	.LBB0_24
	movq	%rax, %rbx
	xorl	%r12d, %r12d
	jmp	.LBB0_27
.LBB0_24:
	movl	%r11d, %r12d
	andl	$2040, %r12d
	vmovd	%edx, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	vmovd	%r13d, %xmm1
	vpbroadcastd	%xmm1, %ymm1
	vmovd	16(%rsp), %xmm2
	vpbroadcastd	%xmm2, %ymm2
	vmovd	20(%rsp), %xmm3
	vpbroadcastd	%xmm3, %ymm3
	vmovd	(%rsp), %xmm4
	vpbroadcastd	%xmm4, %ymm4
	vmovd	%ebp, %xmm5
	vpbroadcastd	%xmm5, %ymm5
	movq	%rax, %rbx
	vmovd	%eax, %xmm6
	vpbroadcastd	%xmm6, %ymm6
	xorl	%eax, %eax
	vpxor	%xmm7, %xmm7, %xmm7
	vpbroadcastd	.LCPI0_0(%rip), %ymm8
	vbroadcastss	.LCPI0_1(%rip), %ymm9
	movq	160(%rsp), %rcx
	movq	144(%rsp), %rsi
	.p2align	4
.LBB0_25:
	vmovdqu	(%r14,%rax,4), %ymm10
	vpsravd	%ymm2, %ymm10, %ymm10
	vmovdqu	(%r9,%rax,4), %ymm11
	vpsravd	%ymm3, %ymm11, %ymm11
	vpsrad	$8, %ymm10, %ymm12
	vpsrad	$8, %ymm11, %ymm13
	vpmaxsd	%ymm7, %ymm12, %ymm14
	vpminsd	%ymm0, %ymm14, %ymm14
	vpmaxsd	%ymm7, %ymm13, %ymm15
	vpminsd	%ymm1, %ymm15, %ymm15
	vpmulld	%ymm4, %ymm15, %ymm15
	vpaddd	%ymm14, %ymm15, %ymm14
	vmovdqu	%ymm14, (%r8,%rax,4)
	vpmaxud	%ymm5, %ymm12, %ymm14
	vpcmpeqd	%ymm14, %ymm12, %ymm12
	vpand	%ymm8, %ymm10, %ymm14
	vblendvps	%ymm12, %ymm9, %ymm14, %ymm12
	vpsrad	$31, %ymm10, %ymm10
	vpandn	%ymm12, %ymm10, %ymm10
	vmovdqu	%ymm10, (%rsi,%rax,4)
	vpmaxud	%ymm6, %ymm13, %ymm10
	vpcmpeqd	%ymm10, %ymm13, %ymm10
	vpand	%ymm8, %ymm11, %ymm12
	vblendvps	%ymm10, %ymm9, %ymm12, %ymm10
	vpsrad	$31, %ymm11, %ymm11
	vpandn	%ymm10, %ymm11, %ymm10
	vmovdqu	%ymm10, (%rcx,%rax,4)
	addq	$8, %rax
	cmpq	%rax, %r12
	jne	.LBB0_25
	cmpl	%r11d, %r12d
	jne	.LBB0_27
.LBB0_33:
	movq	192(%rsp), %r14
	movq	176(%rsp), %r13
	xorl	%r12d, %r12d
	movq	32(%rsp), %rbp
	subq	$1, %rbp
	cmovbq	%r12, %rbp
	movl	(%rsp), %r15d
	.p2align	4
.LBB0_34:
	movslq	(%r8,%r12,4), %rbx
	cmpq	%rbx, %rbp
	jbe	.LBB0_36
	movzwl	(%rdi,%rbx), %eax
	movw	%ax, (%r13,%r12,2)
	addq	%r15, %rbx
	cmpq	%rbp, %rbx
	jae	.LBB0_39
.LBB0_38:
	movzwl	(%rdi,%rbx), %eax
	movw	%ax, (%r14,%r12,2)
	incq	%r12
	cmpq	%r12, %r11
	jne	.LBB0_34
	jmp	.LBB0_41
.LBB0_36:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	%rbx, %rdx
	vzeroupper
	callq	ouro.two.i8
	movq	128(%rsp), %r8
	movq	24(%rsp), %r11
	movq	(%rsp), %rdi
	movw	%ax, (%r13,%r12,2)
	addq	%r15, %rbx
	cmpq	%rbp, %rbx
	jb	.LBB0_38
.LBB0_39:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	%rbx, %rdx
	movq	%r8, %rbx
	vzeroupper
	callq	ouro.two.i8
	movq	%rbx, %r8
	movq	24(%rsp), %r11
	movq	(%rsp), %rdi
	movw	%ax, (%r14,%r12,2)
	incq	%r12
	cmpq	%r12, %r11
	jne	.LBB0_34
.LBB0_41:
	xorl	%eax, %eax
	cmpl	$8, 12(%rsp)
	movq	160(%rsp), %rbx
	jae	.LBB0_43
	xorl	%ecx, %ecx
	movq	144(%rsp), %r15
	movq	112(%rsp), %r12
	jmp	.LBB0_46
.LBB0_27:
	movl	$256, %eax
	jmp	.LBB0_28
	.p2align	4
.LBB0_32:
	imull	(%rsp), %esi
	addl	%r8d, %esi
	movq	%r15, %r8
	movl	%esi, (%r15,%r12,4)
	movq	144(%rsp), %rsi
	movl	%ecx, (%rsi,%r12,4)
	movq	160(%rsp), %rcx
	movl	%r9d, (%rcx,%r12,4)
	incq	%r12
	cmpq	%r12, %r11
	movq	224(%rsp), %r9
	je	.LBB0_33
.LBB0_28:
	movq	%r8, %r15
	movl	(%r14,%r12,4), %r8d
	movl	16(%rsp), %ecx
	sarl	%cl, %r8d
	movl	(%r9,%r12,4), %esi
	movl	20(%rsp), %ecx
	sarl	%cl, %esi
	movzbl	%r8b, %ecx
	sarl	$8, %r8d
	movzbl	%sil, %r9d
	sarl	$8, %esi
	cmpl	%ebp, %r8d
	cmovael	%eax, %ecx
	cmpl	%ebx, %esi
	cmovael	%eax, %r9d
	testl	%esi, %esi
	cmovlel	%r10d, %esi
	cmovsl	%r10d, %r9d
	testl	%r8d, %r8d
	cmovlel	%r10d, %r8d
	cmovsl	%r10d, %ecx
	cmpl	%edx, %r8d
	jl	.LBB0_30
	movl	%edx, %r8d
.LBB0_30:
	cmpl	%r13d, %esi
	jl	.LBB0_32
	movl	%r13d, %esi
	jmp	.LBB0_32
.LBB0_43:
	movl	%r11d, %ecx
	andl	$2040, %ecx
	xorl	%edx, %edx
	vpxor	%xmm0, %xmm0, %xmm0
	vpbroadcastd	.LCPI0_1(%rip), %ymm1
	vpbroadcastw	.LCPI0_3(%rip), %xmm2
	vmovdqa	.LCPI0_2(%rip), %xmm3
	vpbroadcastd	.LCPI0_4(%rip), %ymm4
	vmovd	.LCPI0_6(%rip), %xmm5
	movq	144(%rsp), %r15
	movq	112(%rsp), %r12
	.p2align	4
.LBB0_44:
	vpmaxsd	(%r15,%rdx,4), %ymm0, %ymm6
	vpminsd	%ymm1, %ymm6, %ymm6
	vextracti128	$1, %ymm6, %xmm7
	vpmaxsd	(%rbx,%rdx,4), %ymm0, %ymm8
	vpackusdw	%xmm7, %xmm6, %xmm6
	vpminsd	%ymm1, %ymm8, %ymm7
	vmovdqu	(%r13,%rdx,2), %xmm8
	vmovdqu	(%r14,%rdx,2), %xmm9
	vpsubw	%xmm6, %xmm3, %xmm10
	vpand	%xmm2, %xmm8, %xmm11
	vpmullw	%xmm11, %xmm10, %xmm11
	vpmovzxwd	%xmm11, %ymm11
	vpsrlw	$8, %xmm8, %xmm8
	vpmullw	%xmm6, %xmm8, %xmm8
	vpmovzxwd	%xmm8, %ymm8
	vpaddd	%ymm8, %ymm11, %ymm8
	vpand	%xmm2, %xmm9, %xmm11
	vpmullw	%xmm11, %xmm10, %xmm10
	vpmovzxwd	%xmm10, %ymm10
	vpsrlw	$8, %xmm9, %xmm9
	vpmullw	%xmm6, %xmm9, %xmm6
	vpmovzxwd	%xmm6, %ymm6
	vpaddd	%ymm6, %ymm10, %ymm6
	vpsubd	%ymm7, %ymm1, %ymm9
	vpmulld	%ymm9, %ymm8, %ymm8
	vpmulld	%ymm7, %ymm6, %ymm6
	vpaddd	%ymm6, %ymm8, %ymm6
	vpaddd	%ymm4, %ymm6, %ymm6
	vpsrld	$16, %ymm6, %ymm6
	vextracti128	$1, %ymm6, %xmm7
	vpshufb	%xmm5, %xmm7, %xmm7
	vpshufb	%xmm5, %xmm6, %xmm6
	vpunpckldq	%xmm7, %xmm6, %xmm6
	vmovq	%xmm6, (%r12,%rdx)
	addq	$8, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_44
	cmpl	%r11d, %ecx
	je	.LBB0_48
.LBB0_46:
	movl	$256, %edx
	.p2align	4
.LBB0_47:
	movl	(%r15,%rcx,4), %edi
	testl	%edi, %edi
	cmovlel	%eax, %edi
	cmpl	$256, %edi
	cmovgel	%edx, %edi
	movl	(%rbx,%rcx,4), %esi
	testl	%esi, %esi
	cmovlel	%eax, %esi
	cmpl	$256, %esi
	cmovgel	%edx, %esi
	movzwl	(%r13,%rcx,2), %r8d
	movzwl	(%r14,%rcx,2), %r9d
	movl	$256, %r10d
	subl	%edi, %r10d
	movzbl	%r8b, %r11d
	imull	%r10d, %r11d
	movzwl	%r11w, %r11d
	shrl	$8, %r8d
	imull	%edi, %r8d
	movzwl	%r8w, %r8d
	addl	%r11d, %r8d
	movzbl	%r9b, %r11d
	imull	%r10d, %r11d
	movzwl	%r11w, %r10d
	shrl	$8, %r9d
	imull	%edi, %r9d
	movzwl	%r9w, %edi
	addl	%r10d, %edi
	movl	$256, %r9d
	subl	%esi, %r9d
	imull	%r8d, %r9d
	imull	%esi, %edi
	leal	(%rdi,%r9), %esi
	addl	$32768, %esi
	shrl	$16, %esi
	movb	%sil, (%r12,%rcx)
	incq	%rcx
	cmpq	%rcx, 24(%rsp)
	jne	.LBB0_47
.LBB0_48:
	addq	$56, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_perspective_avx2, .Lfunc_end0-ouro_perspective_avx2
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
