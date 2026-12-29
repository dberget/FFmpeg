/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
.LCPI0_1:
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
.LCPI0_3:
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
.LCPI0_4:
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
.LCPI0_5:
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.zero	16,1
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_6:
	.short	1024
.LCPI0_7:
	.short	1
.LCPI0_8:
	.short	1023
.LCPI0_9:
	.short	154
.LCPI0_10:
	.short	155
	.text
	.globl	ouro_xbrule_avx2
	.p2align	4
	.type	ouro_xbrule_avx2,@function
ouro_xbrule_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%r8, -56(%rsp)
	movq	%rdx, -64(%rsp)
	movq	%rsi, -72(%rsp)
	cmpq	$32, %rsi
	jae	.LBB0_1
.LBB0_9:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.LBB0_1:
	movq	232(%rsp), %r12
	movq	216(%rsp), %rax
	movq	%rax, -24(%rsp)
	movq	200(%rsp), %rax
	movq	%rax, -32(%rsp)
	movq	184(%rsp), %rax
	movq	%rax, -40(%rsp)
	movq	168(%rsp), %rax
	movq	%rax, -48(%rsp)
	movq	152(%rsp), %r14
	movq	136(%rsp), %r15
	shrq	$5, -72(%rsp)
	xorl	%r9d, %r9d
	vpbroadcastw	.LCPI0_6(%rip), %ymm0
	vpbroadcastw	.LCPI0_7(%rip), %ymm1
	vmovdqa	.LCPI0_2(%rip), %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	vxorps	%xmm4, %xmm4, %xmm4
	vpbroadcastw	.LCPI0_8(%rip), %ymm5
	vpbroadcastw	.LCPI0_9(%rip), %ymm6
	vpbroadcastw	.LCPI0_10(%rip), %ymm7
	movq	-64(%rsp), %rdx
	movq	-56(%rsp), %r8
	movq	%rdi, %rbx
	movq	%rdi, -16(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_10:
	movq	232(%rsp), %rax
	vmovups	%ymm4, 32(%rax,%rcx)
	vmovups	%ymm4, (%rax,%rcx)
.LBB0_8:
	movq	-8(%rsp), %r9
	incq	%r9
	addq	$64, %r12
	addq	$64, %rbx
	addq	$64, %r8
	addq	$64, %rdx
	addq	$64, -40(%rsp)
	addq	$64, %r14
	addq	$64, -48(%rsp)
	addq	$64, %r15
	addq	$64, -32(%rsp)
	addq	$64, -24(%rsp)
	cmpq	-72(%rsp), %r9
	movq	-16(%rsp), %rdi
	je	.LBB0_9
.LBB0_2:
	movq	%r9, %rcx
	shlq	$6, %rcx
	movq	-64(%rsp), %rsi
	vmovdqu	32(%rsi,%rcx), %ymm8
	movq	-56(%rsp), %rax
	vpminuw	32(%rax,%rcx), %ymm8, %ymm8
	vpmaxuw	%ymm0, %ymm8, %ymm9
	vpcmpeqw	%ymm9, %ymm8, %ymm8
	vpcmpgtw	32(%rdi,%rcx), %ymm1, %ymm9
	vmovdqu	(%rsi,%rcx), %ymm10
	vpand	%ymm9, %ymm8, %ymm8
	vextracti128	$1, %ymm8, %xmm9
	vpacksswb	%xmm9, %xmm8, %xmm8
	vpand	%xmm2, %xmm8, %xmm8
	vpminuw	(%rax,%rcx), %ymm10, %ymm9
	vpmaxuw	%ymm0, %ymm9, %ymm10
	vpcmpeqw	%ymm10, %ymm9, %ymm9
	vpcmpgtw	(%rdi,%rcx), %ymm1, %ymm10
	vpand	%ymm10, %ymm9, %ymm9
	vextracti128	$1, %ymm9, %xmm10
	vpacksswb	%xmm10, %xmm9, %xmm9
	vpsubb	%xmm9, %xmm8, %xmm8
	vpshufd	$238, %xmm8, %xmm9
	vpaddb	%xmm9, %xmm8, %xmm8
	vpsadbw	%xmm3, %xmm8, %xmm8
	vmovd	%xmm8, %eax
	testb	%al, %al
	movq	%r9, -8(%rsp)
	je	.LBB0_10
	movq	%r9, %rcx
	shlq	$5, %rcx
	movq	56(%rsp), %rax
	vpand	(%rax,%rcx,2), %ymm5, %ymm8
	movq	72(%rsp), %rbp
	vpand	(%rbp,%rcx,2), %ymm5, %ymm9
	vpminuw	%ymm9, %ymm8, %ymm8
	movq	88(%rsp), %r13
	vpand	(%r13,%rcx,2), %ymm5, %ymm9
	vpcmpgtw	%ymm6, %ymm8, %ymm8
	vpcmpgtw	%ymm9, %ymm7, %ymm9
	movq	104(%rsp), %r11
	vpand	(%r11,%rcx,2), %ymm5, %ymm10
	movq	120(%rsp), %r10
	vpand	(%r10,%rcx,2), %ymm5, %ymm11
	vpminuw	%ymm11, %ymm10, %ymm10
	vpcmpgtw	%ymm6, %ymm10, %ymm10
	vpand	%ymm9, %ymm10, %ymm9
	vmovdqu	(%rdi,%rcx,2), %ymm10
	movq	136(%rsp), %rax
	vpand	(%rax,%rcx,2), %ymm5, %ymm11
	vpsrlw	$15, %ymm10, %ymm10
	vpcmpgtw	%ymm11, %ymm7, %ymm11
	vpor	%ymm11, %ymm8, %ymm8
	vpor	%ymm9, %ymm8, %ymm8
	movq	152(%rsp), %rsi
	vpand	(%rsi,%rcx,2), %ymm5, %ymm9
	vpcmpgtw	%ymm9, %ymm7, %ymm9
	vpor	%ymm9, %ymm8, %ymm8
	vpand	%ymm10, %ymm8, %ymm8
	movq	248(%rsp), %rax
	vmovdqu	%ymm8, (%rax)
	movq	56(%rsp), %r9
	vpand	32(%r9,%rcx,2), %ymm5, %ymm8
	vpand	32(%rbp,%rcx,2), %ymm5, %ymm9
	vpminuw	%ymm9, %ymm8, %ymm8
	vpcmpgtw	%ymm6, %ymm8, %ymm8
	vpand	32(%r13,%rcx,2), %ymm5, %ymm9
	vpand	32(%r11,%rcx,2), %ymm5, %ymm10
	vpcmpgtw	%ymm9, %ymm7, %ymm9
	vpand	32(%r10,%rcx,2), %ymm5, %ymm11
	vpminuw	%ymm11, %ymm10, %ymm10
	vpcmpgtw	%ymm6, %ymm10, %ymm10
	vpand	%ymm9, %ymm10, %ymm9
	vmovdqu	32(%rdi,%rcx,2), %ymm10
	movq	%rax, %rdi
	vpsrlw	$15, %ymm10, %ymm10
	movq	136(%rsp), %rax
	vpand	32(%rax,%rcx,2), %ymm5, %ymm11
	vpcmpgtw	%ymm11, %ymm7, %ymm11
	vpor	%ymm11, %ymm8, %ymm8
	vpor	%ymm9, %ymm8, %ymm8
	vpand	32(%rsi,%rcx,2), %ymm5, %ymm9
	vpcmpgtw	%ymm9, %ymm7, %ymm9
	vpor	%ymm9, %ymm8, %ymm8
	vpand	%ymm10, %ymm8, %ymm8
	vmovdqu	%ymm8, 32(%rdi)
	xorl	%ecx, %ecx
	jmp	.LBB0_4
	.p2align	4
.LBB0_6:
	movq	-40(%rsp), %rax
	cmpw	$1024, (%rax,%rcx)
	setae	%al
	movq	-32(%rsp), %r9
	movzwl	(%r9,%rcx), %r13d
	andl	$1023, %r13d
	movq	-24(%rsp), %r9
	movzwl	(%r9,%rcx), %r10d
	andl	$1023, %r10d
	movl	%r10d, %r9d
	addl	%r10d, %r9d
	cmpw	%r9w, %r13w
	setae	%r9b
	cmpw	$1024, (%r14,%rcx)
	setae	%r11b
	andb	%al, %r11b
	andb	%r9b, %r11b
	movq	-48(%rsp), %rax
	cmpw	$1024, (%rax,%rcx)
	setae	%al
	addl	%r13d, %r13d
	cmpw	%r10w, %r13w
	setbe	%r9b
	cmpw	$1024, (%r15,%rcx)
	setae	%r10b
	andb	%al, %r10b
	andb	%r9b, %r10b
	cmpw	$0, (%rdi,%rcx)
	movzbl	%r10b, %eax
	movzbl	%r11b, %r9d
	leal	2(%rax,%r9,2), %eax
	movl	$1, %r9d
	cmovel	%r9d, %eax
.LBB0_7:
	andl	$1023, %esi
	andl	$1023, %ebp
	xorl	%r9d, %r9d
	cmpw	%bp, %si
	setbe	%r9b
	movzwl	%ax, %eax
	leal	(%rax,%r9,8), %eax
	movw	%ax, (%r12,%rcx)
	addq	$2, %rcx
	cmpq	$64, %rcx
	je	.LBB0_8
.LBB0_4:
	movzwl	(%rdx,%rcx), %esi
	cmpl	$1024, %esi
	setb	%al
	movzwl	(%r8,%rcx), %ebp
	cmpl	$1024, %ebp
	setb	%r13b
	orb	%al, %r13b
	cmpw	$0, (%rbx,%rcx)
	setg	%al
	orb	%r13b, %al
	je	.LBB0_6
	xorl	%eax, %eax
	jmp	.LBB0_7
.Lfunc_end0:
	.size	ouro_xbrule_avx2, .Lfunc_end0-ouro_xbrule_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
