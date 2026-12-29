/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.zero	32,3
.LCPI0_1:
	.zero	32,12
.LCPI0_2:
	.zero	32,16
.LCPI0_3:
	.zero	32,15
.LCPI0_4:
	.zero	32,20
.LCPI0_5:
	.zero	32,1
.LCPI0_6:
	.zero	32,252
.LCPI0_7:
	.zero	32,5
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_8:
	.byte	3
	.byte	3
	.byte	3
	.byte	3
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
.LCPI0_9:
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
.LCPI0_10:
	.byte	16
	.byte	16
	.byte	16
	.byte	16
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
.LCPI0_11:
	.byte	15
	.byte	15
	.byte	15
	.byte	15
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
.LCPI0_12:
	.byte	64
	.byte	64
	.byte	64
	.byte	64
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
.LCPI0_13:
	.byte	20
	.byte	20
	.byte	20
	.byte	20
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
.LCPI0_14:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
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
.LCPI0_15:
	.byte	32
	.byte	32
	.byte	32
	.byte	32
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
.LCPI0_16:
	.byte	5
	.byte	5
	.byte	5
	.byte	5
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
	.section	.rodata,"a",@progbits
.LCPI0_17:
	.byte	3
.LCPI0_18:
	.byte	12
.LCPI0_19:
	.byte	16
.LCPI0_20:
	.byte	15
.LCPI0_21:
	.byte	20
.LCPI0_22:
	.byte	1
.LCPI0_23:
	.byte	252
.LCPI0_24:
	.byte	5
	.text
	.globl	ouro_fmmap_avx2
	.p2align	4
	.type	ouro_fmmap_avx2,@function
ouro_fmmap_avx2:
	testq	%rsi, %rsi
	je	.LBB0_18
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	88(%rsp), %r9
	movq	72(%rsp), %rcx
	movq	56(%rsp), %r10
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %rbx
	cmpq	$32, %rsi
	jae	.LBB0_5
	xorl	%r11d, %r11d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r11
	andq	%rbx, %r11
	xorl	%r14d, %r14d
	vpbroadcastb	.LCPI0_17(%rip), %ymm0
	vpbroadcastb	.LCPI0_18(%rip), %ymm1
	vpbroadcastb	.LCPI0_19(%rip), %ymm2
	vpbroadcastb	.LCPI0_20(%rip), %ymm3
	vpxor	%xmm4, %xmm4, %xmm4
	vpbroadcastb	.LCPI0_21(%rip), %ymm5
	vpbroadcastb	.LCPI0_22(%rip), %ymm6
	vpbroadcastb	.LCPI0_23(%rip), %ymm7
	vpbroadcastb	.LCPI0_24(%rip), %ymm8
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%r14), %ymm9
	vmovdqu	(%rdx,%r14), %ymm10
	vmovdqu	(%r8,%r14), %ymm11
	vpand	%ymm0, %ymm10, %ymm12
	vpand	%ymm0, %ymm11, %ymm13
	vpand	%ymm0, %ymm9, %ymm14
	vpaddb	%ymm14, %ymm12, %ymm12
	vpaddb	%ymm13, %ymm12, %ymm12
	vpand	%ymm1, %ymm10, %ymm13
	vpand	%ymm1, %ymm11, %ymm14
	vpand	%ymm1, %ymm9, %ymm15
	vpaddb	%ymm15, %ymm13, %ymm13
	vpaddb	%ymm14, %ymm13, %ymm13
	vpor	(%r10,%r14), %ymm11, %ymm14
	vpor	(%rcx,%r14), %ymm10, %ymm15
	vpand	%ymm14, %ymm10, %ymm10
	vpand	%ymm15, %ymm11, %ymm11
	vpor	%ymm10, %ymm11, %ymm10
	vpand	%ymm2, %ymm10, %ymm10
	vpcmpgtb	%ymm3, %ymm13, %ymm11
	vpaddb	%ymm9, %ymm9, %ymm14
	vpand	%ymm11, %ymm14, %ymm11
	vpcmpgtb	%ymm5, %ymm13, %ymm13
	vpcmpgtb	%ymm6, %ymm12, %ymm12
	vpsllw	$2, %ymm9, %ymm9
	vpand	%ymm7, %ymm9, %ymm9
	vpcmpgtb	%ymm9, %ymm4, %ymm9
	vpand	%ymm12, %ymm9, %ymm9
	vpblendvb	%ymm13, %ymm8, %ymm6, %ymm12
	vpcmpeqb	%ymm2, %ymm10, %ymm10
	vpblendvb	%ymm10, %ymm0, %ymm12, %ymm10
	vpblendvb	%ymm11, %ymm10, %ymm6, %ymm10
	vpand	%ymm10, %ymm9, %ymm9
	vmovdqu	%ymm9, (%r9,%r14)
	addq	$32, %r14
	cmpq	%r14, %r11
	jne	.LBB0_6
	cmpq	%r11, %rsi
	je	.LBB0_17
	testb	$24, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r11, %r14
	addq	$24, %rbx
	movq	%rbx, %r11
	andq	%rsi, %r11
	vmovdqa	.LCPI0_8(%rip), %xmm0
	vmovdqa	.LCPI0_9(%rip), %xmm1
	vmovdqa	.LCPI0_10(%rip), %xmm2
	vmovdqa	.LCPI0_11(%rip), %xmm3
	vmovdqa	.LCPI0_12(%rip), %xmm4
	vmovdqa	.LCPI0_13(%rip), %xmm5
	vmovdqa	.LCPI0_14(%rip), %xmm6
	vmovdqa	.LCPI0_15(%rip), %xmm7
	vmovdqa	.LCPI0_16(%rip), %xmm8
	.p2align	4
.LBB0_10:
	vmovq	(%rdi,%r14), %xmm9
	movq	(%rdx,%r14), %rbx
	vmovq	%rbx, %xmm10
	movq	(%r8,%r14), %r15
	vmovq	%r15, %xmm11
	vpand	%xmm0, %xmm10, %xmm12
	vpand	%xmm0, %xmm11, %xmm13
	vpand	%xmm0, %xmm9, %xmm14
	vpaddb	%xmm14, %xmm12, %xmm12
	vpaddb	%xmm13, %xmm12, %xmm12
	vpand	%xmm1, %xmm10, %xmm10
	vpand	%xmm1, %xmm11, %xmm11
	vpand	%xmm1, %xmm9, %xmm13
	vpaddb	%xmm13, %xmm10, %xmm10
	vpaddb	%xmm11, %xmm10, %xmm10
	movq	(%r10,%r14), %r12
	orq	%r15, %r12
	andq	%rbx, %r12
	orq	(%rcx,%r14), %rbx
	andq	%r15, %rbx
	orq	%r12, %rbx
	vmovq	%rbx, %xmm11
	vpand	%xmm2, %xmm11, %xmm11
	vpcmpgtb	%xmm3, %xmm10, %xmm13
	vpand	%xmm4, %xmm9, %xmm14
	vpcmpeqb	%xmm4, %xmm14, %xmm14
	vpand	%xmm13, %xmm14, %xmm13
	vpcmpgtb	%xmm5, %xmm10, %xmm10
	vpcmpgtb	%xmm6, %xmm12, %xmm12
	vpand	%xmm7, %xmm9, %xmm9
	vpcmpeqb	%xmm7, %xmm9, %xmm9
	vpand	%xmm12, %xmm9, %xmm9
	vpblendvb	%xmm10, %xmm8, %xmm6, %xmm10
	vpcmpeqb	%xmm2, %xmm11, %xmm11
	vpblendvb	%xmm11, %xmm0, %xmm10, %xmm10
	vpblendvb	%xmm13, %xmm10, %xmm6, %xmm10
	vpand	%xmm10, %xmm9, %xmm9
	vmovq	%xmm9, (%r9,%r14)
	addq	$8, %r14
	cmpq	%r14, %r11
	jne	.LBB0_10
	cmpq	%r11, %rsi
	jne	.LBB0_12
.LBB0_17:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_18:
	vzeroupper
	retq
.LBB0_12:
	movq	%rdi, -8(%rsp)
	jmp	.LBB0_13
	.p2align	4
.LBB0_15:
	movl	$3, %r13d
.LBB0_16:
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
	movq	%rdx, %r8
	movq	%rdi, %rdx
	movq	-8(%rsp), %rdi
	je	.LBB0_17
.LBB0_13:
	movzbl	(%rdi,%r11), %ebp
	movq	%rdx, %rdi
	movzbl	(%rdx,%r11), %r15d
	movq	%r8, %rdx
	movzbl	(%r8,%r11), %eax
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
	jne	.LBB0_15
	shlb	$2, %r13b
	incb	%r13b
	movzbl	%r13b, %r13d
	jmp	.LBB0_16
.Lfunc_end0:
	.size	ouro_fmmap_avx2, .Lfunc_end0-ouro_fmmap_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
