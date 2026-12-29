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
	.globl	ouro_xbrule3_avx2
	.p2align	4
	.type	ouro_xbrule3_avx2,@function
ouro_xbrule3_avx2:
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
	movq	296(%rsp), %rbx
	movq	216(%rsp), %rax
	movq	%rax, -24(%rsp)
	movq	200(%rsp), %rax
	movq	%rax, -32(%rsp)
	movq	184(%rsp), %rax
	movq	%rax, -40(%rsp)
	movq	168(%rsp), %rax
	movq	%rax, -48(%rsp)
	movq	152(%rsp), %rbp
	movq	136(%rsp), %rcx
	shrq	$5, -72(%rsp)
	vpbroadcastw	.LCPI0_6(%rip), %ymm0
	vpbroadcastw	.LCPI0_7(%rip), %ymm1
	vmovdqa	.LCPI0_2(%rip), %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	vxorps	%xmm4, %xmm4, %xmm4
	vpbroadcastw	.LCPI0_8(%rip), %ymm5
	vpbroadcastw	.LCPI0_9(%rip), %ymm6
	vpbroadcastw	.LCPI0_10(%rip), %ymm7
	xorl	%r10d, %r10d
	movq	-64(%rsp), %rdx
	movq	-56(%rsp), %r8
	movq	%rdi, %r13
	movq	%rdi, -16(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_10:
	movq	296(%rsp), %rax
	vmovups	%ymm4, 32(%rax,%rsi)
	vmovups	%ymm4, (%rax,%rsi)
.LBB0_8:
	movq	-8(%rsp), %r10
	incq	%r10
	addq	$64, %rbx
	addq	$64, %r13
	addq	$64, %r8
	addq	$64, %rdx
	addq	$64, -40(%rsp)
	addq	$64, %rbp
	addq	$64, -48(%rsp)
	addq	$64, %rcx
	addq	$64, -32(%rsp)
	addq	$64, -24(%rsp)
	cmpq	-72(%rsp), %r10
	movq	-16(%rsp), %rdi
	je	.LBB0_9
.LBB0_2:
	movq	%r10, %rsi
	shlq	$6, %rsi
	movq	-64(%rsp), %r9
	vmovdqu	32(%r9,%rsi), %ymm8
	movq	-56(%rsp), %rax
	vpminuw	32(%rax,%rsi), %ymm8, %ymm8
	vpmaxuw	%ymm0, %ymm8, %ymm9
	vpcmpeqw	%ymm9, %ymm8, %ymm8
	vpcmpgtw	32(%rdi,%rsi), %ymm1, %ymm9
	vmovdqu	(%r9,%rsi), %ymm10
	vpand	%ymm9, %ymm8, %ymm8
	vextracti128	$1, %ymm8, %xmm9
	vpacksswb	%xmm9, %xmm8, %xmm8
	vpand	%xmm2, %xmm8, %xmm8
	vpminuw	(%rax,%rsi), %ymm10, %ymm9
	vpmaxuw	%ymm0, %ymm9, %ymm10
	vpcmpeqw	%ymm10, %ymm9, %ymm9
	vpcmpgtw	(%rdi,%rsi), %ymm1, %ymm10
	vpand	%ymm10, %ymm9, %ymm9
	vextracti128	$1, %ymm9, %xmm10
	vpacksswb	%xmm10, %xmm9, %xmm9
	vpsubb	%xmm9, %xmm8, %xmm8
	vpshufd	$238, %xmm8, %xmm9
	vpaddb	%xmm9, %xmm8, %xmm8
	vpsadbw	%xmm3, %xmm8, %xmm8
	vmovd	%xmm8, %eax
	testb	%al, %al
	movq	%r10, -8(%rsp)
	je	.LBB0_10
	movq	%r10, %rsi
	shlq	$5, %rsi
	movq	56(%rsp), %r14
	vpand	(%r14,%rsi,2), %ymm5, %ymm8
	movq	232(%rsp), %r10
	vpand	(%r10,%rsi,2), %ymm5, %ymm9
	vpminuw	%ymm9, %ymm8, %ymm8
	movq	72(%rsp), %r11
	vpand	(%r11,%rsi,2), %ymm5, %ymm9
	movq	248(%rsp), %r9
	vpand	(%r9,%rsi,2), %ymm5, %ymm10
	vpminuw	%ymm10, %ymm9, %ymm9
	vpmaxsw	%ymm9, %ymm8, %ymm8
	vpcmpgtw	%ymm6, %ymm8, %ymm9
	vpsrlw	$15, %ymm9, %ymm8
	vpand	32(%r14,%rsi,2), %ymm5, %ymm10
	movq	312(%rsp), %rax
	vmovdqu	%ymm8, (%rax)
	vpand	32(%r10,%rsi,2), %ymm5, %ymm8
	vpminuw	%ymm8, %ymm10, %ymm8
	vpand	32(%r11,%rsi,2), %ymm5, %ymm10
	vpand	32(%r9,%rsi,2), %ymm5, %ymm11
	vpminuw	%ymm11, %ymm10, %ymm10
	vpmaxsw	%ymm10, %ymm8, %ymm8
	vpcmpgtw	%ymm6, %ymm8, %ymm8
	vpsrlw	$15, %ymm8, %ymm10
	movq	264(%rsp), %r10
	vpand	(%r10,%rsi,2), %ymm5, %ymm11
	movq	104(%rsp), %r12
	vpand	(%r12,%rsi,2), %ymm5, %ymm12
	vmovdqu	%ymm10, 32(%rax)
	vpminuw	%ymm12, %ymm11, %ymm10
	movq	280(%rsp), %r9
	vpand	(%r9,%rsi,2), %ymm5, %ymm11
	movq	120(%rsp), %r15
	vpand	(%r15,%rsi,2), %ymm5, %ymm12
	vpminuw	%ymm12, %ymm11, %ymm11
	vpmaxsw	%ymm11, %ymm10, %ymm10
	vpcmpgtw	%ymm6, %ymm10, %ymm10
	vmovdqu	(%rdi,%rsi,2), %ymm11
	movq	88(%rsp), %r11
	vpand	(%r11,%rsi,2), %ymm5, %ymm12
	vpcmpgtw	%ymm12, %ymm7, %ymm12
	vpand	%ymm12, %ymm10, %ymm10
	movq	136(%rsp), %r14
	vpand	(%r14,%rsi,2), %ymm5, %ymm12
	vpsrlw	$15, %ymm11, %ymm11
	vpcmpgtw	%ymm12, %ymm7, %ymm12
	vpor	%ymm12, %ymm9, %ymm9
	vpor	%ymm10, %ymm9, %ymm9
	movq	152(%rsp), %r11
	vpand	(%r11,%rsi,2), %ymm5, %ymm10
	vpcmpgtw	%ymm10, %ymm7, %ymm10
	vpor	%ymm10, %ymm9, %ymm9
	vpand	%ymm11, %ymm9, %ymm9
	vmovdqu	%ymm9, (%rax)
	vpand	32(%r10,%rsi,2), %ymm5, %ymm9
	vpand	32(%r12,%rsi,2), %ymm5, %ymm10
	vpand	32(%r9,%rsi,2), %ymm5, %ymm11
	vpminuw	%ymm10, %ymm9, %ymm9
	vpand	32(%r15,%rsi,2), %ymm5, %ymm10
	vpminuw	%ymm10, %ymm11, %ymm10
	vpmaxsw	%ymm10, %ymm9, %ymm9
	vpcmpgtw	%ymm6, %ymm9, %ymm9
	vmovdqu	32(%rdi,%rsi,2), %ymm10
	movq	%rax, %rdi
	vpsrlw	$15, %ymm10, %ymm10
	movq	88(%rsp), %rax
	vpand	32(%rax,%rsi,2), %ymm5, %ymm11
	vpcmpgtw	%ymm11, %ymm7, %ymm11
	vpand	%ymm11, %ymm9, %ymm9
	vpand	32(%r14,%rsi,2), %ymm5, %ymm11
	vpcmpgtw	%ymm11, %ymm7, %ymm11
	vpor	%ymm11, %ymm8, %ymm8
	vpor	%ymm9, %ymm8, %ymm8
	vpand	32(%r11,%rsi,2), %ymm5, %ymm9
	vpcmpgtw	%ymm9, %ymm7, %ymm9
	vpor	%ymm9, %ymm8, %ymm8
	vpand	%ymm10, %ymm8, %ymm8
	vmovdqu	%ymm8, 32(%rdi)
	xorl	%r9d, %r9d
	jmp	.LBB0_4
	.p2align	4
.LBB0_6:
	movq	-40(%rsp), %rax
	cmpw	$1024, (%rax,%r9)
	setae	%al
	movq	-32(%rsp), %r10
	movzwl	(%r10,%r9), %r10d
	andl	$1023, %r10d
	movq	-24(%rsp), %r14
	movzwl	(%r14,%r9), %r15d
	andl	$1023, %r15d
	movl	%r15d, %r14d
	addl	%r15d, %r14d
	cmpw	%r14w, %r10w
	setae	%r14b
	cmpw	$1024, (%rbp,%r9)
	setae	%r12b
	andb	%al, %r12b
	andb	%r14b, %r12b
	movq	-48(%rsp), %rax
	cmpw	$1024, (%rax,%r9)
	setae	%al
	addl	%r10d, %r10d
	cmpw	%r15w, %r10w
	setbe	%r10b
	cmpw	$1024, (%rcx,%r9)
	setae	%r14b
	andb	%al, %r14b
	andb	%r10b, %r14b
	cmpw	$0, (%rdi,%r9)
	movzbl	%r14b, %eax
	movzbl	%r12b, %r10d
	leal	2(%rax,%r10,2), %eax
	movl	$1, %r10d
	cmovel	%r10d, %eax
.LBB0_7:
	andl	$1023, %esi
	andl	$1023, %r11d
	xorl	%r10d, %r10d
	cmpw	%r11w, %si
	setbe	%r10b
	movzwl	%ax, %eax
	leal	(%rax,%r10,8), %eax
	movw	%ax, (%rbx,%r9)
	addq	$2, %r9
	cmpq	$64, %r9
	je	.LBB0_8
.LBB0_4:
	movzwl	(%rdx,%r9), %esi
	cmpl	$1024, %esi
	setb	%al
	movzwl	(%r8,%r9), %r11d
	cmpl	$1024, %r11d
	setb	%r10b
	orb	%al, %r10b
	cmpw	$0, (%r13,%r9)
	setg	%al
	orb	%r10b, %al
	je	.LBB0_6
	xorl	%eax, %eax
	jmp	.LBB0_7
.Lfunc_end0:
	.size	ouro_xbrule3_avx2, .Lfunc_end0-ouro_xbrule3_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
