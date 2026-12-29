/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	131071
	.text
	.globl	ouro_pgcut_avx2
	.p2align	4
	.type	ouro_pgcut_avx2,@function
ouro_pgcut_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$216, %rsp
	movq	%rdx, %r11
	movq	%rsi, %rcx
	movq	%rdi, %r15
	testq	%rsi, %rsi
	movq	%rdi, 24(%rsp)
	movq	%r8, 16(%rsp)
	je	.LBB0_3
	cmpq	$4, %rcx
	jae	.LBB0_4
	movq	$0, 48(%rsp)
	xorl	%edx, %edx
	xorl	%edi, %edi
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
	movq	%r11, %rsi
	xorl	%r11d, %r11d
	xorl	%ebx, %ebx
	xorl	%eax, %eax
	jmp	.LBB0_7
.LBB0_3:
	xorl	%ebx, %ebx
	movq	%r11, %rsi
	xorl	%r11d, %r11d
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	xorl	%edi, %edi
	xorl	%edx, %edx
	movq	$0, 48(%rsp)
	jmp	.LBB0_9
.LBB0_4:
	movabsq	$281474976710652, %rax
	andq	%rcx, %rax
	movq	%rcx, %r8
	leaq	(,%rcx,8), %rsi
	movabsq	$2251799813685216, %rcx
	andq	%rsi, %rcx
	vpxor	%xmm5, %xmm5, %xmm5
	xorl	%esi, %esi
	vpbroadcastq	.LCPI0_0(%rip), %ymm0
	vmovdqu	%ymm0, 48(%rsp)
	vpxor	%xmm6, %xmm6, %xmm6
	vpxor	%xmm4, %xmm4, %xmm4
	vpxor	%xmm3, %xmm3, %xmm3
	vpxor	%xmm2, %xmm2, %xmm2
	vpxor	%xmm1, %xmm1, %xmm1
	vpxor	%xmm0, %xmm0, %xmm0
	.p2align	4
.LBB0_5:
	vmovdqu	(%r15,%rsi), %ymm8
	vmovdqu	(%r11,%rsi), %ymm10
	vpshufd	$245, %ymm8, %ymm9
	vpsrad	$2, %ymm9, %ymm11
	vpsrad	$31, %ymm8, %ymm12
	vpsrlq	$17, %ymm8, %ymm9
	vmovdqu	48(%rsp), %ymm7
	vpand	%ymm7, %ymm9, %ymm9
	vpand	%ymm7, %ymm8, %ymm8
	vpsrlq	$32, %ymm12, %ymm12
	vpmuludq	%ymm10, %ymm12, %ymm13
	vpsrlq	$32, %ymm10, %ymm14
	vpmuludq	%ymm14, %ymm11, %ymm15
	vpaddq	%ymm13, %ymm15, %ymm13
	vpsllq	$32, %ymm13, %ymm13
	vpmuludq	%ymm10, %ymm11, %ymm15
	vpaddq	%ymm13, %ymm15, %ymm13
	vpmuludq	%ymm10, %ymm9, %ymm15
	vpmuludq	%ymm14, %ymm9, %ymm7
	vpsllq	$32, %ymm7, %ymm7
	vpaddq	%ymm7, %ymm15, %ymm7
	vpmuludq	%ymm10, %ymm8, %ymm15
	vpmuludq	%ymm14, %ymm8, %ymm14
	vpsllq	$32, %ymm14, %ymm14
	vpaddq	%ymm14, %ymm15, %ymm14
	vpaddq	%ymm5, %ymm10, %ymm5
	vpmuludq	%ymm12, %ymm13, %ymm10
	vpsrlq	$32, %ymm13, %ymm12
	vpmuludq	%ymm11, %ymm12, %ymm12
	vpaddq	%ymm12, %ymm10, %ymm10
	vpaddq	%ymm6, %ymm13, %ymm6
	vpmuludq	%ymm11, %ymm13, %ymm11
	vpaddq	%ymm2, %ymm11, %ymm2
	vpsllq	$32, %ymm10, %ymm10
	vpaddq	%ymm2, %ymm10, %ymm2
	vpmuludq	%ymm7, %ymm9, %ymm10
	vpaddq	%ymm1, %ymm10, %ymm1
	vpaddq	%ymm4, %ymm7, %ymm4
	vpsrlq	$32, %ymm7, %ymm7
	vpmuludq	%ymm7, %ymm9, %ymm7
	vpsllq	$32, %ymm7, %ymm7
	vpaddq	%ymm7, %ymm1, %ymm1
	vpmuludq	%ymm8, %ymm14, %ymm7
	vpaddq	%ymm0, %ymm7, %ymm0
	vpaddq	%ymm3, %ymm14, %ymm3
	vpsrlq	$32, %ymm14, %ymm7
	vpmuludq	%ymm7, %ymm8, %ymm7
	vpsllq	$32, %ymm7, %ymm7
	vpaddq	%ymm7, %ymm0, %ymm0
	addq	$32, %rsi
	cmpq	%rsi, %rcx
	jne	.LBB0_5
	vextracti128	$1, %ymm5, %xmm7
	vpaddq	%xmm7, %xmm5, %xmm5
	vpshufd	$238, %xmm5, %xmm7
	vpaddq	%xmm7, %xmm5, %xmm5
	vmovq	%xmm5, 48(%rsp)
	vextracti128	$1, %ymm6, %xmm5
	vpaddq	%xmm5, %xmm6, %xmm5
	vpshufd	$238, %xmm5, %xmm6
	vpaddq	%xmm6, %xmm5, %xmm5
	vmovq	%xmm5, %rdx
	vextracti128	$1, %ymm4, %xmm5
	vpaddq	%xmm5, %xmm4, %xmm4
	vpshufd	$238, %xmm4, %xmm5
	vpaddq	%xmm5, %xmm4, %xmm4
	vmovq	%xmm4, %rdi
	vextracti128	$1, %ymm3, %xmm4
	vpaddq	%xmm4, %xmm3, %xmm3
	vpshufd	$238, %xmm3, %xmm4
	vpaddq	%xmm4, %xmm3, %xmm3
	vmovq	%xmm3, %r9
	vextracti128	$1, %ymm2, %xmm3
	vpaddq	%xmm3, %xmm2, %xmm2
	vpshufd	$238, %xmm2, %xmm3
	vpaddq	%xmm3, %xmm2, %xmm2
	vmovq	%xmm2, %r10
	vextracti128	$1, %ymm1, %xmm2
	vpaddq	%xmm2, %xmm1, %xmm1
	vpshufd	$238, %xmm1, %xmm2
	vpaddq	%xmm2, %xmm1, %xmm1
	movq	%r11, %rsi
	vmovq	%xmm1, %r11
	vextracti128	$1, %ymm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vpshufd	$238, %xmm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovq	%xmm0, %rbx
	movq	%r8, %rcx
	cmpq	%rax, %r8
	je	.LBB0_9
.LBB0_7:
	movq	%rcx, (%rsp)
	.p2align	4
.LBB0_8:
	movq	(%r15,%rax,8), %rcx
	movq	(%rsi,%rax,8), %r15
	movq	%rcx, %r8
	sarq	$34, %r8
	movq	%rcx, %r14
	shrq	$17, %r14
	andl	$131071, %r14d
	andl	$131071, %ecx
	movq	%r8, %rbp
	imulq	%r15, %rbp
	movq	%r14, %r13
	imulq	%r15, %r13
	movq	%rcx, %r12
	imulq	%r15, %r12
	addq	%r15, 48(%rsp)
	movq	24(%rsp), %r15
	addq	%rbp, %rdx
	imulq	%r8, %rbp
	addq	%rbp, %r10
	addq	%r13, %rdi
	imulq	%r14, %r13
	addq	%r13, %r11
	addq	%r12, %r9
	imulq	%rcx, %r12
	movq	(%rsp), %rcx
	addq	%r12, %rbx
	incq	%rax
	cmpq	%rax, %rcx
	jne	.LBB0_8
.LBB0_9:
	movq	384(%rsp), %r13
	movq	400(%rsp), %r14
	movq	48(%rsp), %rax
	movq	%rax, (%r14)
	movq	%rdx, 8(%r14)
	movq	%rdi, 16(%r14)
	movq	%r9, 24(%r14)
	movq	%r10, 32(%r14)
	movq	%r11, 40(%r14)
	movq	%rbx, 48(%r14)
	movq	336(%rsp), %rax
	movq	$0, (%rax)
	movq	352(%rsp), %r12
	movq	%rcx, (%r12)
	movq	16(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 152(%rsp)
	leaq	8(%rsi), %rax
	movq	%rax, 144(%rsp)
	leaq	8(%r15), %rax
	movq	%rax, 136(%rsp)
	movl	$1, %eax
	movq	%rax, 80(%rsp)
	vpbroadcastq	.LCPI0_0(%rip), %ymm12
	xorl	%r15d, %r15d
	xorl	%r11d, %r11d
	movq	%rsi, 32(%rsp)
	vmovdqu	%ymm12, 176(%rsp)
	jmp	.LBB0_11
	.p2align	4
.LBB0_10:
	movq	%rcx, 16(%rsp)
	movq	48(%rsp), %rcx
	addq	%r12, %rcx
	movq	88(%rsp), %rax
	cmpq	(%rsp), %rax
	movq	80(%rsp), %rdx
	leaq	1(%rdx), %rax
	movq	%rax, 48(%rsp)
	movq	336(%rsp), %rax
	movq	%rcx, (%rax,%rdx,8)
	movq	352(%rsp), %rcx
	movq	96(%rsp), %rax
	movq	%rax, (%rcx,%rdx,8)
	movq	112(%rsp), %rax
	movq	%rax, %rsi
	cmovgq	%rdx, %rsi
	cmovgq	%rax, %rdx
	movq	400(%rsp), %rcx
	movq	168(%rsp), %rax
	movq	8(%rcx,%rax), %rdi
	movq	16(%rcx,%rax), %r11
	movq	24(%rcx,%rax), %r13
	movq	32(%rcx,%rax), %rbp
	movq	40(%rcx,%rax), %r10
	movq	%r10, 40(%rsp)
	movq	48(%rcx,%rax), %rax
	movq	%rax, (%rsp)
	movq	160(%rsp), %rax
	movq	8(%rsp), %r10
	subq	%r10, %rax
	shlq	$6, %rdx
	movq	%rax, (%rcx,%rdx)
	subq	%r15, %rdi
	movq	%rdi, 8(%rcx,%rdx)
	subq	%r14, %r11
	movq	%r11, 16(%rcx,%rdx)
	subq	%rbx, %r13
	movq	%r13, 24(%rcx,%rdx)
	movq	16(%rsp), %rdi
	subq	%rdi, %rbp
	movq	%rbp, 32(%rcx,%rdx)
	movq	40(%rsp), %rax
	subq	%r9, %rax
	movq	%rax, 40(%rcx,%rdx)
	movq	(%rsp), %rax
	subq	%r8, %rax
	movq	%rax, 48(%rcx,%rdx)
	shlq	$6, %rsi
	movq	%r10, (%rcx,%rsi)
	movq	%r15, 8(%rcx,%rsi)
	movq	%r14, %rax
	movq	%rcx, %r14
	movq	%rax, 16(%rcx,%rsi)
	movq	%rbx, 24(%rcx,%rsi)
	movq	112(%rsp), %r11
	movq	%rdi, 32(%rcx,%rsi)
	movq	%r9, 40(%rcx,%rsi)
	movq	%r8, 48(%rcx,%rsi)
	movq	352(%rsp), %rax
	movq	%r12, (%rax,%r11,8)
	movq	%rax, %r12
	movq	120(%rsp), %r15
	incq	%r15
	movq	48(%rsp), %rax
	movq	%rax, 80(%rsp)
	movq	384(%rsp), %r13
.LBB0_11:
	movq	%r11, %r9
	shlq	$6, %r9
	movq	(%r14,%r9), %r8
	movq	8(%r14,%r9), %rcx
	movq	%r8, %rsi
	testq	%r8, %r8
	je	.LBB0_18
	cmpq	$-1, %r8
	jne	.LBB0_14
	movq	%rcx, %rsi
	negq	%rsi
	jmp	.LBB0_18
	.p2align	4
.LBB0_14:
	movq	%rcx, %rax
	orq	%r8, %rax
	shrq	$32, %rax
	je	.LBB0_16
	movq	%rcx, %rax
	cqto
	idivq	%r8
	movq	%rdx, %rsi
	jmp	.LBB0_17
.LBB0_16:
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	%r8d
	movl	%edx, %esi
.LBB0_17:
	xorl	%edx, %edx
	testq	%r8, %r8
	setle	%dl
	leaq	-1(,%rdx,2), %rdx
	sarq	$63, %rsi
	andq	%rdx, %rsi
	addq	%rax, %rsi
.LBB0_18:
	movq	%r11, %rbp
	movq	16(%r14,%r9), %r11
	movq	24(%r14,%r9), %r10
	movq	%r8, %rbx
	shlq	$15, %rbx
	movq	%r11, %rax
	movq	%r8, %rdi
	subq	%rbx, %rax
	js	.LBB0_22
	testq	%r8, %r8
	je	.LBB0_34
	cmpq	$-1, %r8
	jne	.LBB0_25
	negq	%rax
	jmp	.LBB0_27
	.p2align	4
.LBB0_22:
	testq	%r8, %r8
	je	.LBB0_33
	cmpq	$-1, %r8
	jne	.LBB0_28
	movq	%rax, %rdi
	jmp	.LBB0_33
	.p2align	4
.LBB0_25:
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_30
	cqto
	idivq	%r8
.LBB0_27:
	movq	%rax, %rdi
	jmp	.LBB0_34
.LBB0_28:
	negq	%rax
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_31
	cqto
	idivq	%r8
	movq	%rdx, %rdi
	jmp	.LBB0_32
.LBB0_30:
	xorl	%edx, %edx
	divl	%r8d
	movl	%eax, %edi
	jmp	.LBB0_34
.LBB0_31:
	xorl	%edx, %edx
	divl	%r8d
	movl	%edx, %edi
.LBB0_32:
	xorl	%edx, %edx
	testq	%r8, %r8
	setle	%dl
	leaq	-1(,%rdx,2), %rdx
	sarq	$63, %rdi
	andq	%rdx, %rdi
	addq	%rax, %rdi
.LBB0_33:
	negq	%rdi
.LBB0_34:
	movq	%r10, %rax
	subq	%rbx, %rax
	leaq	32768(%rdi), %rbx
	testq	%rax, %rax
	movq	%r15, 120(%rsp)
	js	.LBB0_38
	movq	%r13, %r15
	movq	%r8, %rdx
	testq	%r8, %r8
	je	.LBB0_50
	cmpq	$-1, %r8
	jne	.LBB0_41
	negq	%rax
	jmp	.LBB0_43
	.p2align	4
.LBB0_38:
	movq	%r8, %rdx
	testq	%r8, %r8
	je	.LBB0_49
	cmpq	$-1, %r8
	jne	.LBB0_44
	movq	%rax, %rdx
	jmp	.LBB0_49
	.p2align	4
.LBB0_41:
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_46
	cqto
	idivq	%r8
.LBB0_43:
	movq	%rax, %rdx
	jmp	.LBB0_50
.LBB0_44:
	negq	%rax
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_47
	cqto
	idivq	%r8
	jmp	.LBB0_48
.LBB0_46:
	xorl	%edx, %edx
	divl	%r8d
	movl	%eax, %edx
	jmp	.LBB0_50
.LBB0_47:
	xorl	%edx, %edx
	divl	%r8d
.LBB0_48:
	xorl	%r14d, %r14d
	testq	%r8, %r8
	setle	%r14b
	leaq	-1(,%r14,2), %r14
	sarq	$63, %rdx
	andq	%r14, %rdx
	addq	%rax, %rdx
	movq	400(%rsp), %r14
.LBB0_49:
	movq	%r13, %r15
	negq	%rdx
.LBB0_50:
	movq	%rbp, %r13
	leaq	(,%rbp,2), %rax
	addq	%rbp, %rax
	movq	304(%rsp), %rbp
	movq	%rsi, (%rbp,%rax,8)
	movq	%rdi, 8(%rbp,%rax,8)
	movq	%rdx, 16(%rbp,%rax,8)
	imulq	%rsi, %rcx
	addq	%rcx, %rcx
	movq	32(%r14,%r9), %rdi
	subq	%rcx, %rdi
	movq	%rsi, %rax
	imulq	%r8, %rax
	imulq	%rsi, %rax
	addq	%rdi, %rax
	movq	40(%r14,%r9), %rsi
	imulq	%rbx, %r11
	addq	%r11, %r11
	subq	%r11, %rsi
	movq	%rbx, %rcx
	imulq	%r8, %rcx
	imulq	%rbx, %rcx
	addq	%rsi, %rcx
	addq	$32768, %rdx
	movq	48(%r14,%r9), %rsi
	imulq	%rdx, %r10
	addq	%r10, %r10
	subq	%r10, %rsi
	imulq	%rdx, %r8
	imulq	%rdx, %r8
	addq	%rsi, %r8
	xorl	%edx, %edx
	cmpq	%r8, %rax
	setl	%dl
	incq	%rdx
	xorl	%esi, %esi
	cmpq	%r8, %rcx
	movq	%r8, %rdi
	cmovgq	%rcx, %rdi
	setl	%sil
	movl	$0, %r9d
	cmovgeq	%r9, %rdx
	xorq	$5, %rsi
	cmpq	%r8, %rax
	movl	$3, %r8d
	cmovgeq	%r8, %rsi
	cmpq	%rdi, %rax
	cmovgq	%rax, %rdi
	cmpq	%rcx, %rax
	cmovgeq	%rdx, %rsi
	movq	368(%rsp), %rax
	movq	%rdi, (%rax,%r13,8)
	movq	%rsi, (%r15,%r13,8)
	movq	%r15, %r13
	movq	120(%rsp), %r15
	movq	%r15, %r9
	shlq	$6, %r9
	movq	(%r14,%r9), %r8
	movq	8(%r14,%r9), %rcx
	movq	%r8, %rsi
	testq	%r8, %r8
	je	.LBB0_57
	cmpq	$-1, %r8
	jne	.LBB0_53
	movq	%rcx, %rsi
	negq	%rsi
	jmp	.LBB0_57
	.p2align	4
.LBB0_53:
	movq	%rcx, %rax
	orq	%r8, %rax
	shrq	$32, %rax
	je	.LBB0_55
	movq	%rcx, %rax
	cqto
	idivq	%r8
	movq	%rdx, %rsi
	jmp	.LBB0_56
.LBB0_55:
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	%r8d
	movl	%edx, %esi
.LBB0_56:
	xorl	%edx, %edx
	testq	%r8, %r8
	setle	%dl
	leaq	-1(,%rdx,2), %rdx
	sarq	$63, %rsi
	andq	%rdx, %rsi
	addq	%rax, %rsi
.LBB0_57:
	movq	16(%r14,%r9), %r11
	movq	24(%r14,%r9), %r10
	movq	%r8, %rbx
	shlq	$15, %rbx
	movq	%r11, %rax
	movq	%r8, %rdi
	subq	%rbx, %rax
	js	.LBB0_61
	testq	%r8, %r8
	je	.LBB0_72
	cmpq	$-1, %r8
	jne	.LBB0_64
	negq	%rax
	movq	%rax, %rdi
	jmp	.LBB0_72
	.p2align	4
.LBB0_61:
	testq	%r8, %r8
	je	.LBB0_71
	cmpq	$-1, %r8
	jne	.LBB0_66
	movq	%rax, %rdi
	jmp	.LBB0_71
	.p2align	4
.LBB0_64:
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_68
	cqto
	idivq	%r8
	movq	%rax, %rdi
	jmp	.LBB0_72
.LBB0_66:
	negq	%rax
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_69
	cqto
	idivq	%r8
	movq	%rdx, %rdi
	jmp	.LBB0_70
.LBB0_68:
	xorl	%edx, %edx
	divl	%r8d
	movl	%eax, %edi
	jmp	.LBB0_72
.LBB0_69:
	xorl	%edx, %edx
	divl	%r8d
	movl	%edx, %edi
.LBB0_70:
	xorl	%edx, %edx
	testq	%r8, %r8
	setle	%dl
	leaq	-1(,%rdx,2), %rdx
	sarq	$63, %rdi
	andq	%rdx, %rdi
	addq	%rax, %rdi
.LBB0_71:
	negq	%rdi
.LBB0_72:
	movq	%r10, %rax
	subq	%rbx, %rax
	leaq	32768(%rdi), %rbx
	movq	%r8, %rdx
	testq	%rax, %rax
	js	.LBB0_76
	testq	%r8, %r8
	je	.LBB0_87
	cmpq	$-1, %r8
	jne	.LBB0_79
	negq	%rax
	movq	%rax, %rdx
	jmp	.LBB0_87
	.p2align	4
.LBB0_76:
	testq	%r8, %r8
	je	.LBB0_86
	cmpq	$-1, %r8
	jne	.LBB0_81
	movq	%rax, %rdx
	jmp	.LBB0_86
	.p2align	4
.LBB0_79:
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_83
	cqto
	idivq	%r8
	movq	%rax, %rdx
	jmp	.LBB0_87
.LBB0_81:
	negq	%rax
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_84
	cqto
	idivq	%r8
	jmp	.LBB0_85
.LBB0_83:
	xorl	%edx, %edx
	divl	%r8d
	movl	%eax, %edx
	jmp	.LBB0_87
.LBB0_84:
	xorl	%edx, %edx
	divl	%r8d
.LBB0_85:
	xorl	%r14d, %r14d
	testq	%r8, %r8
	setle	%r14b
	leaq	-1(,%r14,2), %r14
	sarq	$63, %rdx
	andq	%r14, %rdx
	addq	%rax, %rdx
	movq	400(%rsp), %r14
.LBB0_86:
	negq	%rdx
.LBB0_87:
	leaq	(%r15,%r15,2), %rax
	movq	%rsi, (%rbp,%rax,8)
	movq	%rdi, 8(%rbp,%rax,8)
	movq	%rdx, 16(%rbp,%rax,8)
	imulq	%rsi, %rcx
	addq	%rcx, %rcx
	movq	32(%r14,%r9), %rdi
	subq	%rcx, %rdi
	movq	%rsi, %rax
	imulq	%r8, %rax
	imulq	%rsi, %rax
	addq	%rdi, %rax
	movq	40(%r14,%r9), %rsi
	imulq	%rbx, %r11
	addq	%r11, %r11
	subq	%r11, %rsi
	movq	%rbx, %rcx
	imulq	%r8, %rcx
	imulq	%rbx, %rcx
	addq	%rsi, %rcx
	addq	$32768, %rdx
	movq	48(%r14,%r9), %rsi
	imulq	%rdx, %r10
	addq	%r10, %r10
	subq	%r10, %rsi
	imulq	%rdx, %r8
	imulq	%rdx, %r8
	addq	%rsi, %r8
	xorl	%edx, %edx
	cmpq	%r8, %rax
	setl	%dl
	incq	%rdx
	xorl	%esi, %esi
	cmpq	%r8, %rcx
	movq	%r8, %rdi
	cmovgq	%rcx, %rdi
	setl	%sil
	movl	$0, %r9d
	cmovgeq	%r9, %rdx
	xorq	$5, %rsi
	cmpq	%r8, %rax
	movl	$3, %r8d
	cmovgeq	%r8, %rsi
	cmpq	%rdi, %rax
	cmovgq	%rax, %rdi
	cmpq	%rcx, %rax
	movq	368(%rsp), %r8
	movq	%rdi, (%r8,%r15,8)
	cmovgeq	%rdx, %rsi
	movq	%rsi, (%r13,%r15,8)
	movq	80(%rsp), %r9
	cmpq	152(%rsp), %r9
	setge	%al
	testq	%r9, %r9
	setle	%cl
	orb	%al, %cl
	jne	.LBB0_147
	testq	%r15, %r15
	je	.LBB0_95
	movq	%r9, %rdx
	andq	$-2, %rdx
	movq	$-1, %r10
	movq	$-1, %rax
	xorl	%ecx, %ecx
	jmp	.LBB0_91
	.p2align	4
.LBB0_90:
	addq	$2, %rcx
	cmpq	%rcx, %rdx
	je	.LBB0_96
.LBB0_91:
	cmpq	$2, (%r12,%rcx,8)
	jl	.LBB0_92
	movq	(%r8,%rcx,8), %rsi
	cmpq	%rax, %rsi
	cmovgq	%rsi, %rax
	cmovgq	%rcx, %r10
	cmpq	$2, 8(%r12,%rcx,8)
	jl	.LBB0_90
	jmp	.LBB0_94
	.p2align	4
.LBB0_92:
	cmpq	$2, 8(%r12,%rcx,8)
	jl	.LBB0_90
.LBB0_94:
	leaq	1(%rcx), %rsi
	movq	8(%r8,%rcx,8), %rdi
	cmpq	%rax, %rdi
	cmovgq	%rdi, %rax
	cmovgq	%rsi, %r10
	jmp	.LBB0_90
	.p2align	4
.LBB0_95:
	movq	$-1, %r10
	movq	$-1, %rax
	xorl	%ecx, %ecx
.LBB0_96:
	testb	$1, %r9b
	je	.LBB0_99
	cmpq	$2, (%r12,%rcx,8)
	jl	.LBB0_99
	cmpq	%rax, (%r8,%rcx,8)
	cmovgq	%rcx, %r10
.LBB0_99:
	testq	%r10, %r10
	js	.LBB0_147
	movq	(%r13,%r10,8), %rax
	movq	%r10, %rsi
	shlq	$6, %rsi
	cmpq	$4, %rax
	movl	$17, %ebp
	movl	$0, %edi
	cmovel	%edi, %ebp
	movl	$0, %ebx
	movl	$17, %edx
	cmovel	%edx, %ebx
	movq	336(%rsp), %rcx
	movq	(%rcx,%r10,8), %rcx
	movq	%rcx, 48(%rsp)
	movl	$34, %ecx
	cmovll	%ecx, %ebx
	cmpq	$2, %rax
	cmovel	%edi, %ebp
	cmovll	%ecx, %ebp
	movq	%r10, 112(%rsp)
	movq	(%r12,%r10,8), %r15
	cmpq	$1, %rax
	cmovel	%edi, %ebx
	movq	%rsi, 168(%rsp)
	movq	(%r14,%rsi), %r14
	testq	%rax, %rax
	cmovel	%edx, %ebx
	movl	$8192, %edx
	movq	320(%rsp), %r13
	movq	%r13, %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	vmovdqu	176(%rsp), %ymm12
	movl	%ebp, %r9d
	testq	%r15, %r15
	movq	32(%rsp), %r10
	jle	.LBB0_107
	cmpq	$1, %r15
	jne	.LBB0_103
	xorl	%eax, %eax
	jmp	.LBB0_105
	.p2align	4
.LBB0_103:
	movq	%r15, %rdx
	movabsq	$9223372036854775806, %rax
	andq	%rax, %rdx
	movq	144(%rsp), %rax
	movq	48(%rsp), %rcx
	leaq	(%rax,%rcx,8), %rsi
	movq	136(%rsp), %rax
	leaq	(%rax,%rcx,8), %rdi
	xorl	%eax, %eax
	.p2align	4
.LBB0_104:
	movq	-8(%rdi,%rax,8), %r8
	movl	%r9d, %ecx
	sarq	%cl, %r8
	shrl	$4, %r8d
	andl	$8184, %r8d
	movq	-8(%rsi,%rax,8), %rcx
	addq	%rcx, (%r13,%r8)
	movq	(%rdi,%rax,8), %r8
	movl	%r9d, %ecx
	sarq	%cl, %r8
	shrl	$4, %r8d
	andl	$8184, %r8d
	movq	(%rsi,%rax,8), %rcx
	addq	%rcx, (%r13,%r8)
	addq	$2, %rax
	cmpq	%rax, %rdx
	jne	.LBB0_104
.LBB0_105:
	testb	$1, %r15b
	je	.LBB0_107
	addq	48(%rsp), %rax
	movq	24(%rsp), %rcx
	movq	(%rcx,%rax,8), %rdx
	movl	%r9d, %ecx
	sarq	%cl, %rdx
	shrl	$4, %edx
	andl	$8184, %edx
	movq	(%r10,%rax,8), %rax
	addq	%rax, (%r13,%rdx)
.LBB0_107:
	movq	%r9, 16(%rsp)
	movq	%r15, (%rsp)
	movq	%r14, 160(%rsp)
	leaq	1(%r14), %rcx
	sarq	%rcx
	addl	%ebx, %ebp
	movl	$51, %eax
	subl	%ebp, %eax
	movq	%rax, 8(%rsp)
	movq	$-1, %rdx
	xorl	%eax, %eax
	.p2align	4
.LBB0_108:
	movq	%rax, %r12
	movq	8(%r13,%rdx,8), %rax
	addq	%r12, %rax
	incq	%rdx
	cmpq	%rcx, %rax
	jle	.LBB0_108
	movq	%rcx, 128(%rsp)
	movl	%ebx, %r15d
	cmpq	$0, (%rsp)
	movq	288(%rsp), %rbx
	movq	272(%rsp), %rbp
	movq	%r15, 40(%rsp)
	jle	.LBB0_129
	movq	8(%rsp), %rax
	andl	$63, %eax
	movq	%rax, 104(%rsp)
	movq	48(%rsp), %rsi
	leaq	(%r10,%rsi,8), %rax
	movq	%rax, 96(%rsp)
	movq	24(%rsp), %rcx
	leaq	(%rcx,%rsi,8), %rax
	movq	%rax, 88(%rsp)
	xorl	%r14d, %r14d
	xorl	%r8d, %r8d
	movabsq	$17179738112, %rsi
	movq	(%rsp), %rdi
	movq	16(%rsp), %rax
	.p2align	4
.LBB0_111:
	movq	88(%rsp), %rcx
	movq	(%rcx,%r8,8), %r10
	movq	%r10, %r9
	movl	%eax, %ecx
	sarq	%cl, %r9
	movq	%r10, %r11
	movl	%r15d, %ecx
	sarq	%cl, %r11
	shlq	$17, %r11
	andq	%rsi, %r11
	movq	104(%rsp), %rcx
	sarq	%cl, %r10
	andl	$131071, %r10d
	orq	%r11, %r10
	movq	%r14, %rcx
	shlq	$34, %r9
	movabsq	$2251782633816064, %r11
	andq	%r11, %r9
	orq	%r9, %r10
	movq	%r10, (%rbp,%r14,8)
	movq	96(%rsp), %r10
	movq	(%r10,%r8,8), %r10
	movq	%r10, (%rbx,%r14,8)
	shrq	$41, %r9
	xorl	%r14d, %r14d
	cmpq	%rdx, %r9
	sete	%r14b
	addq	%rcx, %r14
	incq	%r8
	cmpq	%r8, %rdi
	jne	.LBB0_111
	cmpq	$2, %r14
	movq	32(%rsp), %r10
	jl	.LBB0_129
	movb	$41, %r15b
	jmp	.LBB0_115
	.p2align	4
.LBB0_114:
	movq	%rdx, %r14
	cmpq	$2, %rdx
	jl	.LBB0_129
.LBB0_115:
	movl	$8192, %edx
	movq	%r13, %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	movzbl	%r15b, %r15d
	cmpb	$11, %r15b
	movl	$10, %eax
	cmovll	%eax, %r15d
	addb	$-10, %r15b
	movzbl	%r15b, %ecx
	movq	%r14, %rdx
	decq	%rdx
	je	.LBB0_126
	movq	%r14, %rsi
	movabsq	$9223372036854775806, %rax
	andq	%rax, %rsi
	xorl	%eax, %eax
	movq	128(%rsp), %r9
	.p2align	4
.LBB0_117:
	movq	(%rbp,%rax,8), %rdi
	sarq	%cl, %rdi
	andl	$1023, %edi
	movq	(%rbx,%rax,8), %r8
	addq	%r8, (%r13,%rdi,8)
	movq	8(%rbp,%rax,8), %rdi
	sarq	%cl, %rdi
	andl	$1023, %edi
	movq	8(%rbx,%rax,8), %r8
	addq	%r8, (%r13,%rdi,8)
	addq	$2, %rax
	cmpq	%rax, %rsi
	jne	.LBB0_117
	testb	$1, %r14b
	movq	32(%rsp), %r10
	vmovdqu	176(%rsp), %ymm12
	je	.LBB0_120
.LBB0_119:
	movq	(%rbp,%rax,8), %rsi
	sarq	%cl, %rsi
	andl	$1023, %esi
	movq	(%rbx,%rax,8), %rax
	addq	%rax, (%r13,%rsi,8)
.LBB0_120:
	movq	$-1, %rax
	movq	%r12, %rsi
	.p2align	4
.LBB0_121:
	movq	%rsi, %r12
	movq	8(%r13,%rax,8), %rsi
	addq	%r12, %rsi
	incq	%rax
	cmpq	%r9, %rsi
	jle	.LBB0_121
	testq	%rdx, %rdx
	je	.LBB0_127
	movq	%r14, %rdi
	movabsq	$9223372036854775806, %rdx
	andq	%rdx, %rdi
	xorl	%esi, %esi
	xorl	%edx, %edx
	.p2align	4
.LBB0_124:
	movq	(%rbp,%rsi,8), %r8
	movq	(%rbx,%rsi,8), %r9
	movq	%r8, (%rbp,%rdx,8)
	movq	%r9, (%rbx,%rdx,8)
	sarq	%cl, %r8
	andl	$1023, %r8d
	xorl	%r9d, %r9d
	cmpq	%rax, %r8
	sete	%r9b
	addq	%rdx, %r9
	movq	8(%rbp,%rsi,8), %r8
	movq	8(%rbx,%rsi,8), %rdx
	movq	%r8, (%rbp,%r9,8)
	sarq	%cl, %r8
	movq	%rdx, (%rbx,%r9,8)
	andl	$1023, %r8d
	xorl	%edx, %edx
	cmpq	%rax, %r8
	sete	%dl
	addq	%r9, %rdx
	addq	$2, %rsi
	cmpq	%rsi, %rdi
	jne	.LBB0_124
	testb	$1, %r14b
	je	.LBB0_114
	jmp	.LBB0_128
	.p2align	4
.LBB0_126:
	xorl	%eax, %eax
	movq	128(%rsp), %r9
	testb	$1, %r14b
	movq	32(%rsp), %r10
	vmovdqu	176(%rsp), %ymm12
	jne	.LBB0_119
	jmp	.LBB0_120
	.p2align	4
.LBB0_127:
	xorl	%esi, %esi
	xorl	%edx, %edx
	testb	$1, %r14b
	je	.LBB0_114
.LBB0_128:
	movq	(%rbp,%rsi,8), %rdi
	movq	(%rbx,%rsi,8), %rsi
	movq	%rdi, (%rbp,%rdx,8)
	movq	%rsi, (%rbx,%rdx,8)
	sarq	%cl, %rdi
	andl	$1023, %edi
	xorl	%ecx, %ecx
	cmpq	%rax, %rdi
	sete	%cl
	addq	%rcx, %rdx
	jmp	.LBB0_114
	.p2align	4
.LBB0_129:
	cmpq	$0, (%rsp)
	movq	8(%rsp), %rax
	jle	.LBB0_146
	andl	$63, %eax
	movq	%rax, 8(%rsp)
	movq	(%rbp), %r8
	movq	48(%rsp), %rcx
	leaq	(%r10,%rcx,8), %rbx
	movq	24(%rsp), %rax
	leaq	(%rax,%rcx,8), %rcx
	jmp	.LBB0_133
	.p2align	4
.LBB0_131:
	decq	%r8
	xorl	%r12d, %r12d
.LBB0_132:
	testq	%r12, %r12
	jne	.LBB0_138
.LBB0_133:
	xorl	%r12d, %r12d
	xorl	%r14d, %r14d
	xorl	%eax, %eax
	movq	8(%rsp), %r11
	movq	40(%rsp), %r15
	.p2align	4
.LBB0_134:
	movq	%r14, %rdx
	movq	%r12, %rsi
	movq	(%rcx,%rax,8), %rdi
	movq	%r8, %r13
	movq	%rdi, %r8
	movq	%rcx, %rbp
	movq	48(%rsp), %rcx
	leaq	(%r12,%rcx), %r9
	movq	24(%rsp), %rcx
	movq	%rdi, (%rcx,%r9,8)
	movq	272(%rsp), %rcx
	movq	%rdi, (%rcx,%r14,8)
	movq	%r10, %r14
	movq	%rdi, %r10
	movq	16(%rsp), %rcx
	sarq	%cl, %r10
	shlq	$34, %r10
	movabsq	$2251782633816064, %rcx
	andq	%rcx, %r10
	movl	%r15d, %ecx
	sarq	%cl, %r8
	shlq	$17, %r8
	movl	%r11d, %ecx
	sarq	%cl, %rdi
	movabsq	$17179738112, %rcx
	andq	%rcx, %r8
	andl	$131071, %edi
	orq	%r8, %rdi
	movq	%r13, %r8
	orq	%r10, %rdi
	movq	%r14, %r10
	xorl	%r14d, %r14d
	xorl	%r12d, %r12d
	cmpq	%r13, %rdi
	movq	(%rbx,%rax,8), %rcx
	movq	%rcx, (%r10,%r9,8)
	movq	48(%rsp), %rdi
	movq	288(%rsp), %r9
	movq	%rcx, (%r9,%rdx,8)
	movq	%rbp, %rcx
	setg	%r14b
	setle	%r12b
	addq	%rsi, %r12
	addq	%rdx, %r14
	incq	%rax
	cmpq	%rax, (%rsp)
	jne	.LBB0_134
	testq	%r14, %r14
	je	.LBB0_131
	jle	.LBB0_132
	leaq	(%rdi,%r12), %r15
	movq	24(%rsp), %rax
	leaq	(%rax,%r15,8), %rdi
	shlq	$3, %r14
	movq	272(%rsp), %rsi
	movq	%r14, %rdx
	vzeroupper
	callq	memcpy@PLT
	movq	32(%rsp), %rax
	leaq	(%rax,%r15,8), %rdi
	movq	288(%rsp), %rsi
	movq	%r14, %rdx
	callq	memcpy@PLT
	movq	%rbp, %rcx
	movq	%r13, %r8
	vmovdqu	176(%rsp), %ymm12
	movq	32(%rsp), %r10
	jmp	.LBB0_132
	.p2align	4
.LBB0_138:
	leaq	(%r12,%r12), %rdx
	movq	(%rsp), %rax
	movq	%rax, %rcx
	subq	%r12, %rcx
	movq	%rdx, 88(%rsp)
	cmpq	%rax, %rdx
	movl	$0, %r11d
	cmovgq	%r12, %r11
	movq	%r12, %rdx
	movq	%rcx, 96(%rsp)
	cmovgq	%rcx, %rdx
	movl	$0, %eax
	movq	%rax, 8(%rsp)
	movl	$0, %r15d
	movl	$0, %r14d
	movl	$0, %ebx
	movl	$0, %ecx
	movl	$0, %r9d
	movl	$0, %r8d
	testq	%rdx, %rdx
	jle	.LBB0_10
	cmpq	$4, %rdx
	jae	.LBB0_141
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	xorl	%ebx, %ebx
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
	xorl	%esi, %esi
	movq	$0, 8(%rsp)
	jmp	.LBB0_144
	.p2align	4
.LBB0_141:
	movq	48(%rsp), %rax
	leaq	(%r11,%rax), %r8
	movabsq	$9223372036854775806, %rax
	leaq	-2(%rax), %rsi
	andq	%rdx, %rsi
	movq	32(%rsp), %rax
	leaq	(%rax,%r8,8), %rdi
	movq	24(%rsp), %rax
	leaq	(%rax,%r8,8), %r8
	vpxor	%xmm6, %xmm6, %xmm6
	xorl	%r9d, %r9d
	vpxor	%xmm5, %xmm5, %xmm5
	vpxor	%xmm4, %xmm4, %xmm4
	vpxor	%xmm3, %xmm3, %xmm3
	vpxor	%xmm2, %xmm2, %xmm2
	vpxor	%xmm1, %xmm1, %xmm1
	vpxor	%xmm0, %xmm0, %xmm0
	.p2align	4
.LBB0_142:
	vmovdqu	(%r8,%r9,8), %ymm7
	vmovdqu	(%rdi,%r9,8), %ymm9
	vpshufd	$245, %ymm7, %ymm8
	vpsrad	$2, %ymm8, %ymm10
	vpsrad	$31, %ymm7, %ymm11
	vpsrlq	$17, %ymm7, %ymm8
	vpand	%ymm12, %ymm8, %ymm8
	vpand	%ymm7, %ymm12, %ymm7
	vpsrlq	$32, %ymm11, %ymm11
	vpmuludq	%ymm9, %ymm11, %ymm12
	vpsrlq	$32, %ymm9, %ymm13
	vpmuludq	%ymm13, %ymm10, %ymm14
	vpaddq	%ymm12, %ymm14, %ymm12
	vpsllq	$32, %ymm12, %ymm12
	vpmuludq	%ymm9, %ymm10, %ymm14
	vpaddq	%ymm12, %ymm14, %ymm12
	vpmuludq	%ymm9, %ymm8, %ymm14
	vpmuludq	%ymm13, %ymm8, %ymm15
	vpsllq	$32, %ymm15, %ymm15
	vpaddq	%ymm15, %ymm14, %ymm14
	vpmuludq	%ymm7, %ymm9, %ymm15
	vpmuludq	%ymm7, %ymm13, %ymm13
	vpsllq	$32, %ymm13, %ymm13
	vpaddq	%ymm13, %ymm15, %ymm13
	vpaddq	%ymm0, %ymm9, %ymm0
	vpmuludq	%ymm11, %ymm12, %ymm9
	vpsrlq	$32, %ymm12, %ymm11
	vpmuludq	%ymm10, %ymm11, %ymm11
	vpaddq	%ymm11, %ymm9, %ymm9
	vpaddq	%ymm1, %ymm12, %ymm1
	vpmuludq	%ymm10, %ymm12, %ymm10
	vmovdqu	176(%rsp), %ymm12
	vpaddq	%ymm4, %ymm10, %ymm4
	vpsllq	$32, %ymm9, %ymm9
	vpaddq	%ymm4, %ymm9, %ymm4
	vpmuludq	%ymm8, %ymm14, %ymm9
	vpaddq	%ymm5, %ymm9, %ymm5
	vpaddq	%ymm2, %ymm14, %ymm2
	vpsrlq	$32, %ymm14, %ymm9
	vpmuludq	%ymm8, %ymm9, %ymm8
	vpsllq	$32, %ymm8, %ymm8
	vpaddq	%ymm5, %ymm8, %ymm5
	vpmuludq	%ymm7, %ymm13, %ymm8
	vpaddq	%ymm6, %ymm8, %ymm6
	vpaddq	%ymm3, %ymm13, %ymm3
	vpsrlq	$32, %ymm13, %ymm8
	vpmuludq	%ymm7, %ymm8, %ymm7
	vpsllq	$32, %ymm7, %ymm7
	vpaddq	%ymm7, %ymm6, %ymm6
	addq	$4, %r9
	cmpq	%r9, %rsi
	jne	.LBB0_142
	vextracti128	$1, %ymm6, %xmm7
	vpaddq	%xmm7, %xmm6, %xmm6
	vpshufd	$238, %xmm6, %xmm7
	vpaddq	%xmm7, %xmm6, %xmm6
	vmovq	%xmm6, %r8
	vextracti128	$1, %ymm5, %xmm6
	vpaddq	%xmm6, %xmm5, %xmm5
	vpshufd	$238, %xmm5, %xmm6
	vpaddq	%xmm6, %xmm5, %xmm5
	vmovq	%xmm5, %r9
	vextracti128	$1, %ymm4, %xmm5
	vpaddq	%xmm5, %xmm4, %xmm4
	vpshufd	$238, %xmm4, %xmm5
	vpaddq	%xmm5, %xmm4, %xmm4
	vmovq	%xmm4, %rcx
	vextracti128	$1, %ymm3, %xmm4
	vpaddq	%xmm4, %xmm3, %xmm3
	vpshufd	$238, %xmm3, %xmm4
	vpaddq	%xmm4, %xmm3, %xmm3
	vmovq	%xmm3, %rbx
	vextracti128	$1, %ymm2, %xmm3
	vpaddq	%xmm3, %xmm2, %xmm2
	vpshufd	$238, %xmm2, %xmm3
	vpaddq	%xmm3, %xmm2, %xmm2
	vmovq	%xmm2, %r14
	vextracti128	$1, %ymm1, %xmm2
	vpaddq	%xmm2, %xmm1, %xmm1
	vpshufd	$238, %xmm1, %xmm2
	vpaddq	%xmm2, %xmm1, %xmm1
	vmovq	%xmm1, %r15
	vextracti128	$1, %ymm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vpshufd	$238, %xmm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovq	%xmm0, 8(%rsp)
	cmpq	%rsi, %rdx
	je	.LBB0_10
.LBB0_144:
	movq	48(%rsp), %rax
	leaq	(,%rax,8), %r13
	leaq	(,%r11,8), %rdi
	addq	%r13, %rdi
	movq	32(%rsp), %rax
	addq	%rdi, %rax
	movq	%rax, 104(%rsp)
	addq	24(%rsp), %rdi
	movq	%rdi, 40(%rsp)
	.p2align	4
.LBB0_145:
	movq	%r15, 16(%rsp)
	movq	40(%rsp), %rax
	movq	(%rax,%rsi,8), %r11
	movq	%r14, %r15
	movq	%rbx, %r14
	movq	%rcx, %rbx
	movq	104(%rsp), %rax
	movq	(%rax,%rsi,8), %rcx
	movq	%r11, %rdi
	sarq	$34, %rdi
	movq	%r11, %rax
	shrq	$17, %rax
	andl	$131071, %eax
	andl	$131071, %r11d
	movq	%r9, %r10
	movq	%r8, %r9
	movq	%rdx, %r8
	movq	%rdi, %rdx
	imulq	%rcx, %rdx
	movq	%rax, %rbp
	imulq	%rcx, %rbp
	movq	%r11, %r13
	imulq	%rcx, %r13
	addq	%rcx, 8(%rsp)
	movq	%rbx, %rcx
	movq	%r14, %rbx
	movq	%r15, %r14
	movq	16(%rsp), %r15
	addq	%rdx, %r15
	imulq	%rdi, %rdx
	addq	%rdx, %rcx
	movq	%r8, %rdx
	movq	%r9, %r8
	movq	%r10, %r9
	addq	%rbp, %r14
	imulq	%rax, %rbp
	addq	%rbp, %r9
	addq	%r13, %rbx
	imulq	%r11, %r13
	addq	%r13, %r8
	incq	%rsi
	cmpq	%rdx, %rsi
	jl	.LBB0_145
	jmp	.LBB0_10
	.p2align	4
.LBB0_146:
	jmp	.LBB0_146
.LBB0_147:
	movq	304(%rsp), %rax
	movq	%r9, 6144(%rax)
	addq	$216, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_pgcut_avx2, .Lfunc_end0-ouro_pgcut_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
