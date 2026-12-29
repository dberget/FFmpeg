/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x3f800000
.LCPI0_5:
	.long	0x437f0000
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_1:
	.zero	4
	.zero	4
	.long	0
	.long	4
	.zero	4
	.zero	4
	.long	1
	.long	5
.LCPI0_2:
	.long	0
	.long	4
	.zero	4
	.zero	4
	.long	1
	.long	5
	.zero	4
	.zero	4
.LCPI0_3:
	.zero	4
	.zero	4
	.long	2
	.long	6
	.zero	4
	.zero	4
	.long	3
	.long	7
.LCPI0_4:
	.long	2
	.long	6
	.zero	4
	.zero	4
	.long	3
	.long	7
	.zero	4
	.zero	4
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_6:
	.quad	0x406fe00000000000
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
.LCPI0_9:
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
.LCPI0_10:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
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
	.text
	.globl	ouro_lutcube_avx2
	.p2align	4
	.type	ouro_lutcube_avx2,@function
ouro_lutcube_avx2:
	testq	%rsi, %rsi
	je	.LBB0_19
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$88, %rsp
	movq	%rsi, %r9
	movq	192(%rsp), %rbx
	movq	176(%rsp), %r13
	movq	160(%rsp), %r14
	movq	144(%rsp), %rcx
	cmpq	$4, %rsi
	jae	.LBB0_3
	movq	$0, -112(%rsp)
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rax
	movq	%r9, -40(%rsp)
	andq	%r9, %rax
	movq	%rax, -112(%rsp)
	xorl	%eax, %eax
	movq	%r8, -24(%rsp)
	movq	%rdx, -32(%rsp)
	movq	%rdi, -72(%rsp)
	.p2align	4
.LBB0_4:
	movq	%rbx, 80(%rsp)
	movq	%rax, -120(%rsp)
	movzbl	(%rdi,%rax), %r12d
	movq	%r12, (%rsp)
	movzbl	1(%rdi,%rax), %r11d
	movq	%r11, 16(%rsp)
	movq	-120(%rsp), %rax
	movzbl	(%rdx,%rax), %r9d
	movq	-120(%rsp), %rcx
	movzbl	1(%rdx,%rcx), %eax
	movq	-120(%rsp), %rcx
	movzbl	2(%rdx,%rcx), %edi
	movq	-120(%rsp), %rcx
	movzbl	3(%rdx,%rcx), %esi
	orl	$256, %r9d
	movq	%r9, %r13
	movq	%r9, -8(%rsp)
	orl	$256, %eax
	movq	%rax, %r15
	movq	%rax, 8(%rsp)
	orl	$256, %edi
	movq	%rdi, %r10
	movq	%rdi, 56(%rsp)
	movq	-120(%rsp), %rcx
	movzbl	(%r8,%rcx), %r9d
	movq	-120(%rsp), %rcx
	movzbl	1(%r8,%rcx), %ebx
	orl	$256, %esi
	movq	%rsi, %rax
	movq	%rsi, -96(%rsp)
	movq	-120(%rsp), %rcx
	movzbl	2(%r8,%rcx), %edx
	movq	-120(%rsp), %rcx
	movzbl	3(%r8,%rcx), %ecx
	orl	$512, %r9d
	orl	$512, %ebx
	orl	$512, %edx
	movq	%rdx, 24(%rsp)
	orl	$512, %ecx
	movq	%rcx, -104(%rsp)
	movq	144(%rsp), %rcx
	movq	(%rcx,%r12,8), %rcx
	movq	144(%rsp), %rsi
	movq	(%rsi,%r11,8), %rdi
	movq	(%rsi,%r13,8), %rbp
	movq	(%rsi,%r15,8), %r15
	cmpq	%rbp, %rcx
	movq	%rbp, %rsi
	cmovgq	%rcx, %rsi
	cmovlq	%rcx, %rbp
	cmpq	%r15, %rdi
	movq	%r15, %r13
	cmovgq	%rdi, %r13
	cmovlq	%rdi, %r15
	movq	-72(%rsp), %rcx
	movq	-120(%rsp), %rdi
	movzbl	2(%rcx,%rdi), %edi
	movq	%rdi, 64(%rsp)
	movq	144(%rsp), %rcx
	movq	(%rcx,%rdi,8), %rdi
	movq	(%rcx,%r10,8), %r11
	cmpq	%r11, %rdi
	movq	%r11, %r12
	cmovgq	%rdi, %r12
	cmovlq	%rdi, %r11
	movq	-72(%rsp), %rcx
	movq	-120(%rsp), %rdi
	movzbl	3(%rcx,%rdi), %edi
	movq	%rdi, -64(%rsp)
	movq	144(%rsp), %rcx
	movq	(%rcx,%rdi,8), %r10
	movq	(%rcx,%rax,8), %rdi
	cmpq	%rdi, %r10
	movq	%rdi, %r8
	cmovgq	%r10, %r8
	cmovlq	%r10, %rdi
	movq	(%rcx,%r9,8), %r10
	cmpq	%r10, %rsi
	movq	%r10, %rax
	cmovgq	%rsi, %rax
	movq	%rax, 72(%rsp)
	cmovgeq	%r10, %rsi
	movq	(%rcx,%rbx,8), %r10
	cmpq	%r10, %r13
	movq	%r10, %rax
	cmovgq	%r13, %rax
	movq	%rax, -88(%rsp)
	cmovgeq	%r10, %r13
	movq	(%rcx,%rdx,8), %r10
	cmpq	%r10, %r12
	movq	%r10, %rax
	cmovgq	%r12, %rax
	movq	%rax, -80(%rsp)
	cmovgeq	%r10, %r12
	movq	-104(%rsp), %rax
	movq	(%rcx,%rax,8), %r10
	cmpq	%r10, %r8
	movq	%r10, %rax
	cmovgq	%r8, %rax
	movq	%rax, 48(%rsp)
	cmovgeq	%r10, %r8
	cmpq	%rsi, %rbp
	movq	%rsi, %r10
	cmovgq	%rbp, %r10
	cmovlq	%rbp, %rsi
	movq	%rsi, -16(%rsp)
	cmpq	%r13, %r15
	movq	%r13, %rbp
	cmovgq	%r15, %rbp
	cmovlq	%r15, %r13
	cmpq	%r12, %r11
	movq	%r12, %r15
	cmovgq	%r11, %r15
	cmovlq	%r11, %r12
	cmpq	%r8, %rdi
	movq	%r8, %rax
	cmovgq	%rdi, %rax
	movq	%rax, 40(%rsp)
	cmovlq	%rdi, %r8
	movq	%r8, 32(%rsp)
	movq	(%rsp), %rax
	movl	(%r14,%rax,4), %edi
	movq	-8(%rsp), %rax
	movl	(%r14,%rax,4), %eax
	movq	176(%rsp), %rcx
	leaq	(%rcx,%rax,4), %rax
	leaq	(%rax,%rdi,4), %rax
	movl	(%r14,%r9,4), %edx
	vmovss	(%rax,%rdx,4), %xmm0
	vmovss	4(%rax,%rdx,4), %xmm1
	vmovss	8(%rax,%rdx,4), %xmm7
	vmovss	12(%rax,%rdx,4), %xmm5
	leaq	(%rax,%rdx,4), %rax
	movq	16(%rsp), %rdx
	movl	(%r14,%rdx,4), %edx
	movq	8(%rsp), %rdi
	movl	(%r14,%rdi,4), %edi
	leaq	(%rcx,%rdi,4), %rdi
	leaq	(%rdi,%rdx,4), %rdx
	movl	(%r14,%rbx,4), %edi
	vinsertps	$16, (%rdx,%rdi,4), %xmm0, %xmm6
	vinsertps	$16, 4(%rdx,%rdi,4), %xmm1, %xmm8
	vinsertps	$16, 8(%rdx,%rdi,4), %xmm7, %xmm0
	vinsertps	$16, 12(%rdx,%rdi,4), %xmm5, %xmm1
	leaq	(%rdx,%rdi,4), %rdx
	movq	64(%rsp), %rdi
	movl	(%r14,%rdi,4), %edi
	movq	56(%rsp), %r8
	movl	(%r14,%r8,4), %r8d
	leaq	(%rcx,%r8,4), %r8
	leaq	(%r8,%rdi,4), %rdi
	movq	24(%rsp), %r8
	movl	(%r14,%r8,4), %r8d
	vinsertps	$32, (%rdi,%r8,4), %xmm6, %xmm5
	vinsertps	$32, 4(%rdi,%r8,4), %xmm8, %xmm6
	vinsertps	$32, 8(%rdi,%r8,4), %xmm0, %xmm0
	vinsertps	$32, 12(%rdi,%r8,4), %xmm1, %xmm1
	leaq	(%rdi,%r8,4), %r9
	movq	-64(%rsp), %rdi
	movl	(%r14,%rdi,4), %edi
	movq	-96(%rsp), %r8
	movl	(%r14,%r8,4), %r8d
	leaq	(%rcx,%r8,4), %r8
	leaq	(%r8,%rdi,4), %rdi
	movq	-104(%rsp), %rcx
	movl	(%r14,%rcx,4), %r8d
	vinsertps	$48, (%rdi,%r8,4), %xmm5, %xmm9
	vinsertps	$48, 4(%rdi,%r8,4), %xmm6, %xmm7
	vinsertps	$48, 8(%rdi,%r8,4), %xmm0, %xmm6
	vinsertps	$48, 12(%rdi,%r8,4), %xmm1, %xmm0
	vmovaps	%xmm0, -64(%rsp)
	leaq	(%rdi,%r8,4), %r11
	movq	72(%rsp), %rcx
	vmovq	%rcx, %xmm0
	movl	%ecx, %edi
	vmovss	(%rax,%rdi,4), %xmm1
	vmovss	4(%rax,%rdi,4), %xmm8
	vmovss	8(%rax,%rdi,4), %xmm10
	vmovss	12(%rax,%rdi,4), %xmm11
	leaq	(%rax,%rdi,4), %r14
	movq	-88(%rsp), %rax
	vmovq	%rax, %xmm12
	movl	%eax, %eax
	vinsertps	$16, (%rdx,%rax,4), %xmm1, %xmm1
	vinsertps	$16, 4(%rdx,%rax,4), %xmm8, %xmm8
	vinsertps	$16, 8(%rdx,%rax,4), %xmm10, %xmm10
	vinsertps	$16, 12(%rdx,%rax,4), %xmm11, %xmm11
	leaq	(%rdx,%rax,4), %rdi
	movq	48(%rsp), %rcx
	vmovq	%rcx, %xmm13
	movq	-80(%rsp), %rax
	vmovq	%rax, %xmm14
	vpunpcklqdq	%xmm13, %xmm14, %xmm13
	vpunpcklqdq	%xmm12, %xmm0, %xmm0
	vshufps	$221, %xmm13, %xmm0, %xmm13
	vmovq	%rbp, %xmm0
	vmovq	%r15, %xmm12
	vmovq	%r10, %xmm14
	vpunpcklqdq	%xmm0, %xmm14, %xmm5
	vmovq	%r13, %xmm14
	vmovq	%r12, %xmm15
	movq	-16(%rsp), %rdx
	vmovq	%rdx, %xmm2
	movl	%eax, %eax
	movl	%ecx, %ebx
	vpunpcklqdq	%xmm14, %xmm2, %xmm2
	movl	%r10d, %ecx
	movl	%ebp, %r8d
	movl	%edx, %edx
	movq	%rdx, -80(%rsp)
	movl	%r15d, %edx
	movl	%r13d, %esi
	movq	%rsi, -104(%rsp)
	vinsertps	$32, (%r9,%rax,4), %xmm1, %xmm14
	movq	40(%rsp), %r15
	vmovq	%r15, %xmm1
	movl	%r12d, %esi
	vinsertps	$32, 4(%r9,%rax,4), %xmm8, %xmm3
	movq	32(%rsp), %r12
	vmovq	%r12, %xmm4
	vbroadcastss	.LCPI0_0(%rip), %xmm0
	vsubps	%xmm13, %xmm0, %xmm8
	vinsertps	$32, 8(%r9,%rax,4), %xmm10, %xmm0
	vpunpcklqdq	%xmm1, %xmm12, %xmm10
	vinsertps	$32, 12(%r9,%rax,4), %xmm11, %xmm11
	leaq	(%r9,%rax,4), %r13
	movq	-120(%rsp), %rax
	vpunpcklqdq	%xmm4, %xmm15, %xmm4
	leaq	(%r11,%rbx,4), %r9
	vmovss	(%r14,%rcx,4), %xmm15
	vmovss	4(%r14,%rcx,4), %xmm1
	vshufps	$221, %xmm10, %xmm5, %xmm5
	vmovss	8(%r14,%rcx,4), %xmm12
	vinsertps	$48, (%r11,%rbx,4), %xmm14, %xmm14
	vshufps	$221, %xmm4, %xmm2, %xmm10
	vmovss	12(%r14,%rcx,4), %xmm2
	vinsertps	$48, 4(%r11,%rbx,4), %xmm3, %xmm4
	movl	%r15d, %ebp
	leaq	(%r14,%rcx,4), %rcx
	movq	%rcx, -96(%rsp)
	vinsertps	$48, 8(%r11,%rbx,4), %xmm0, %xmm0
	movl	%r12d, %r10d
	leaq	(%rdi,%r8,4), %r12
	vinsertps	$48, 12(%r11,%rbx,4), %xmm11, %xmm3
	vsubps	%xmm5, %xmm13, %xmm13
	leaq	(%r13,%rdx,4), %r11
	vmulps	%xmm14, %xmm13, %xmm11
	vmulps	%xmm9, %xmm8, %xmm9
	vaddps	%xmm11, %xmm9, %xmm9
	movq	-80(%rsp), %rbx
	vmovss	(%rcx,%rbx,4), %xmm11
	movq	-104(%rsp), %rcx
	vinsertps	$16, (%r12,%rcx,4), %xmm11, %xmm11
	leaq	(%r9,%rbp,4), %r14
	vinsertps	$16, (%rdi,%r8,4), %xmm15, %xmm14
	movq	%rdi, %r15
	movq	%rsi, -88(%rsp)
	vinsertps	$32, (%r11,%rsi,4), %xmm11, %xmm11
	vinsertps	$32, (%r13,%rdx,4), %xmm14, %xmm14
	movq	%rdx, %rdi
	vinsertps	$48, (%r14,%r10,4), %xmm11, %xmm11
	vsubps	%xmm10, %xmm5, %xmm15
	vinsertps	$48, (%r9,%rbp,4), %xmm14, %xmm5
	vmulps	%xmm5, %xmm15, %xmm5
	vaddps	%xmm5, %xmm9, %xmm5
	vmulps	%xmm10, %xmm11, %xmm9
	vaddps	%xmm5, %xmm9, %xmm9
	movq	-96(%rsp), %rdx
	vmovss	4(%rdx,%rbx,4), %xmm5
	vinsertps	$16, 4(%r12,%rcx,4), %xmm5, %xmm5
	vinsertps	$32, 4(%r11,%rsi,4), %xmm5, %xmm5
	vinsertps	$16, 4(%r15,%r8,4), %xmm1, %xmm1
	movq	%r15, %rsi
	movq	%r10, %rcx
	vinsertps	$48, 4(%r14,%r10,4), %xmm5, %xmm5
	vinsertps	$32, 4(%r13,%rdi,4), %xmm1, %xmm1
	vmulps	%xmm7, %xmm8, %xmm7
	vmulps	%xmm4, %xmm13, %xmm4
	vaddps	%xmm4, %xmm7, %xmm4
	vinsertps	$48, 4(%r9,%rbp,4), %xmm1, %xmm1
	vmulps	%xmm1, %xmm15, %xmm1
	vaddps	%xmm4, %xmm1, %xmm1
	vmulps	%xmm5, %xmm10, %xmm4
	vaddps	%xmm1, %xmm4, %xmm1
	vmulps	%xmm0, %xmm13, %xmm0
	vmulps	%xmm6, %xmm8, %xmm4
	vaddps	%xmm0, %xmm4, %xmm0
	vinsertps	$16, 8(%r15,%r8,4), %xmm12, %xmm4
	vinsertps	$32, 8(%r13,%rdi,4), %xmm4, %xmm4
	vinsertps	$48, 8(%r9,%rbp,4), %xmm4, %xmm4
	vmulps	%xmm4, %xmm15, %xmm4
	vaddps	%xmm0, %xmm4, %xmm0
	vmulps	%xmm3, %xmm13, %xmm3
	vmovss	8(%rdx,%rbx,4), %xmm4
	movq	-104(%rsp), %r15
	vinsertps	$16, 8(%r12,%r15,4), %xmm4, %xmm4
	movq	-88(%rsp), %r10
	vinsertps	$32, 8(%r11,%r10,4), %xmm4, %xmm4
	vinsertps	$48, 8(%r14,%rcx,4), %xmm4, %xmm4
	vmulps	%xmm4, %xmm10, %xmm4
	vaddps	%xmm0, %xmm4, %xmm0
	vmulps	-64(%rsp), %xmm8, %xmm4
	vaddps	%xmm3, %xmm4, %xmm3
	vinsertps	$16, 12(%rsi,%r8,4), %xmm2, %xmm2
	vinsertps	$32, 12(%r13,%rdi,4), %xmm2, %xmm2
	vinsertps	$48, 12(%r9,%rbp,4), %xmm2, %xmm2
	vmulps	%xmm2, %xmm15, %xmm2
	vmovss	12(%rdx,%rbx,4), %xmm4
	movq	-72(%rsp), %rdi
	vinsertps	$16, 12(%r12,%r15,4), %xmm4, %xmm4
	movq	-32(%rsp), %rdx
	vinsertps	$32, 12(%r11,%r10,4), %xmm4, %xmm4
	movq	80(%rsp), %rbx
	vinsertps	$48, 12(%r14,%rcx,4), %xmm4, %xmm4
	movq	160(%rsp), %r14
	movq	-24(%rsp), %r8
	vaddps	%xmm3, %xmm2, %xmm2
	vmulps	%xmm4, %xmm10, %xmm3
	vaddps	%xmm2, %xmm3, %xmm2
	vinsertf128	$1, %xmm1, %ymm9, %ymm1
	vinsertf128	$1, %xmm2, %ymm0, %ymm0
	vmovaps	.LCPI0_1(%rip), %ymm2
	vpermps	%ymm0, %ymm2, %ymm2
	vmovaps	.LCPI0_2(%rip), %ymm3
	vpermps	%ymm1, %ymm3, %ymm3
	vblendps	$204, %ymm2, %ymm3, %ymm2
	vmovaps	.LCPI0_3(%rip), %ymm3
	vpermps	%ymm0, %ymm3, %ymm0
	vmovaps	.LCPI0_4(%rip), %ymm3
	vpermps	%ymm1, %ymm3, %ymm1
	vblendps	$204, %ymm0, %ymm1, %ymm0
	vmovups	%ymm0, 32(%rbx)
	vmovups	%ymm2, (%rbx)
	addq	$4, %rax
	addq	$64, %rbx
	cmpq	%rax, -112(%rsp)
	jne	.LBB0_4
	movq	-40(%rsp), %r9
	cmpq	-112(%rsp), %r9
	movq	176(%rsp), %r13
	movq	144(%rsp), %rcx
	je	.LBB0_8
.LBB0_6:
	movq	-112(%rsp), %rax
	shlq	$4, %rax
	addq	192(%rsp), %rax
	vmovss	.LCPI0_0(%rip), %xmm0
	.p2align	4
.LBB0_7:
	movq	-112(%rsp), %rbp
	movzbl	(%rdi,%rbp), %r14d
	movq	%r13, %rbx
	movzbl	(%rdx,%rbp), %r13d
	orl	$256, %r13d
	movzbl	(%r8,%rbp), %r12d
	orl	$512, %r12d
	movq	(%rcx,%r14,8), %r11
	movq	%r9, %rsi
	movq	(%rcx,%r13,8), %r9
	movq	(%rcx,%r12,8), %r10
	cmpq	%r9, %r11
	movq	%r9, %rcx
	cmovgq	%r11, %rcx
	cmovlq	%r11, %r9
	cmpq	%r10, %rcx
	movq	%r10, %r11
	cmovgq	%rcx, %r11
	cmovgeq	%r10, %rcx
	cmpq	%rcx, %r9
	movq	%rcx, %r10
	cmovgq	%r9, %r10
	cmovlq	%r9, %rcx
	movl	%r11d, %r15d
	shrq	$32, %r11
	vmovd	%r11d, %xmm1
	movl	%r10d, %r9d
	shrq	$32, %r10
	vmovd	%r10d, %xmm2
	movq	160(%rsp), %r10
	movl	(%r10,%r14,4), %r10d
	movq	160(%rsp), %r14
	movl	(%r14,%r13,4), %r11d
	movq	%rbx, %r13
	leaq	(%rbx,%r11,4), %r11
	leaq	(%r11,%r10,4), %r11
	movl	(%r14,%r12,4), %r10d
	vsubss	%xmm1, %xmm0, %xmm3
	vbroadcastss	%xmm3, %xmm3
	vmulps	(%r11,%r10,4), %xmm3, %xmm3
	leaq	(%r11,%r10,4), %r10
	vsubss	%xmm2, %xmm1, %xmm1
	vbroadcastss	%xmm1, %xmm1
	vmulps	(%r10,%r15,4), %xmm1, %xmm1
	leaq	(%r10,%r15,4), %r10
	movl	%ecx, %r11d
	shrq	$32, %rcx
	vmovd	%ecx, %xmm4
	vsubss	%xmm4, %xmm2, %xmm2
	vbroadcastss	%xmm2, %xmm2
	vmulps	(%r10,%r9,4), %xmm2, %xmm2
	leaq	(%r10,%r9,4), %r9
	vmovd	%ecx, %xmm4
	movq	144(%rsp), %rcx
	vpbroadcastd	%xmm4, %xmm4
	vmulps	(%r9,%r11,4), %xmm4, %xmm4
	movq	%rsi, %r9
	vaddps	%xmm1, %xmm3, %xmm1
	vaddps	%xmm1, %xmm2, %xmm1
	vaddps	%xmm1, %xmm4, %xmm1
	vmovups	%xmm1, (%rax)
	incq	%rbp
	addq	$16, %rax
	movq	%rbp, -112(%rsp)
	cmpq	%rbp, %rsi
	jne	.LBB0_7
.LBB0_8:
	movq	208(%rsp), %rax
	leaq	(,%r9,4), %rcx
	cmpq	$4, %r9
	jae	.LBB0_12
	xorl	%edx, %edx
	movq	192(%rsp), %r8
	jmp	.LBB0_10
.LBB0_12:
	movabsq	$1125899906842608, %rdx
	andq	%rcx, %rdx
	xorl	%edi, %edi
	vbroadcastsd	.LCPI0_6(%rip), %ymm0
	vbroadcastss	.LCPI0_5(%rip), %xmm1
	vxorps	%xmm2, %xmm2, %xmm2
	vmovd	.LCPI0_9(%rip), %xmm3
	vmovq	.LCPI0_10(%rip), %xmm4
	movq	192(%rsp), %r8
	.p2align	4
.LBB0_13:
	vmulps	(%r8,%rdi,4), %xmm1, %xmm5
	vmulps	16(%r8,%rdi,4), %xmm1, %xmm6
	vmulps	32(%r8,%rdi,4), %xmm1, %xmm7
	vmulps	48(%r8,%rdi,4), %xmm1, %xmm8
	vcvtps2pd	%xmm5, %ymm5
	vcvtps2pd	%xmm6, %ymm6
	vcvtps2pd	%xmm7, %ymm7
	vcvtps2pd	%xmm8, %ymm8
	vminpd	%ymm0, %ymm5, %ymm5
	vminpd	%ymm0, %ymm6, %ymm6
	vminpd	%ymm0, %ymm7, %ymm7
	vminpd	%ymm0, %ymm8, %ymm8
	vmaxpd	%ymm2, %ymm5, %ymm5
	vmaxpd	%ymm2, %ymm6, %ymm6
	vmaxpd	%ymm2, %ymm7, %ymm7
	vmaxpd	%ymm2, %ymm8, %ymm8
	vroundpd	$9, %ymm5, %ymm5
	vroundpd	$9, %ymm6, %ymm6
	vroundpd	$9, %ymm7, %ymm7
	vroundpd	$9, %ymm8, %ymm8
	vcvttpd2dq	%ymm5, %xmm5
	vcvttpd2dq	%ymm6, %xmm6
	vcvttpd2dq	%ymm7, %xmm7
	vcvttpd2dq	%ymm8, %xmm8
	vpshufb	%xmm3, %xmm5, %xmm5
	vpshufb	%xmm3, %xmm6, %xmm6
	vpunpckldq	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm4, %xmm8, %xmm6
	vpshufb	%xmm4, %xmm7, %xmm7
	vpunpckldq	%xmm6, %xmm7, %xmm6
	vpblendd	$12, %xmm6, %xmm5, %xmm5
	vmovdqu	%xmm5, (%rax,%rdi)
	addq	$16, %rdi
	cmpq	%rdi, %rdx
	jne	.LBB0_13
	cmpq	%rdx, %rcx
	je	.LBB0_18
	testb	$3, %r9b
	je	.LBB0_16
.LBB0_10:
	vbroadcastss	.LCPI0_5(%rip), %xmm0
	vbroadcastsd	.LCPI0_6(%rip), %ymm1
	vxorps	%xmm2, %xmm2, %xmm2
	vmovd	.LCPI0_9(%rip), %xmm3
	.p2align	4
.LBB0_11:
	vmulps	(%r8,%rdx,4), %xmm0, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vminpd	%ymm1, %ymm4, %ymm4
	vmaxpd	%ymm2, %ymm4, %ymm4
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vpshufb	%xmm3, %xmm4, %xmm4
	vmovd	%xmm4, (%rax,%rdx)
	addq	$4, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_11
.LBB0_18:
	addq	$88, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_19:
	vzeroupper
	retq
.LBB0_16:
	vmovss	.LCPI0_5(%rip), %xmm0
	vmovsd	.LCPI0_6(%rip), %xmm1
	vxorpd	%xmm2, %xmm2, %xmm2
	.p2align	4
.LBB0_17:
	vmulss	(%r8,%rdx,4), %xmm0, %xmm3
	vcvtss2sd	%xmm3, %xmm3, %xmm3
	vminsd	%xmm1, %xmm3, %xmm3
	vmaxsd	%xmm2, %xmm3, %xmm3
	vroundsd	$9, %xmm3, %xmm3, %xmm3
	vcvttsd2si	%xmm3, %esi
	movb	%sil, (%rax,%rdx)
	incq	%rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_17
	jmp	.LBB0_18
.Lfunc_end0:
	.size	ouro_lutcube_avx2, .Lfunc_end0-ouro_lutcube_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
