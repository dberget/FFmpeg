/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
.LCPI0_1:
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
.LCPI0_6:
	.zero	32,129
.LCPI0_7:
	.zero	32,1
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
.LCPI0_3:
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
.LCPI0_4:
	.byte	255
	.byte	255
	.byte	255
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
.LCPI0_5:
	.short	65281
	.short	65281
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_8:
	.zero	16,129
.LCPI0_9:
	.zero	16,1
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_10:
	.byte	129
.LCPI0_11:
	.byte	1
.LCPI0_12:
	.short	65281
.LCPI0_13:
	.short	510
	.text
	.globl	ouro_scscale_avx2
	.p2align	4
	.type	ouro_scscale_avx2,@function
ouro_scscale_avx2:
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	48(%rsp), %rax
	movl	(%rax), %r9d
	cmpq	$4, %r9
	ja	.LBB0_72
	movq	64(%rsp), %rax
	movq	32(%rsp), %rcx
	leaq	.LJTI0_0(%rip), %r10
	movslq	(%r10,%r9,4), %r11
	addq	%r10, %r11
	jmpq	*%r11
.LBB0_2:
	testq	%rsi, %rsi
	je	.LBB0_72
	xorl	%r9d, %r9d
	cmpq	$8, %rsi
	jae	.LBB0_5
	xorl	%r10d, %r10d
	jmp	.LBB0_14
.LBB0_59:
	testq	%rsi, %rsi
	jne	.LBB0_60
	jmp	.LBB0_72
.LBB0_28:
	testq	%rsi, %rsi
	je	.LBB0_72
	xorl	%ecx, %ecx
	cmpq	$16, %rsi
	jae	.LBB0_31
	xorl	%r9d, %r9d
	jmp	.LBB0_40
.LBB0_41:
	testq	%rsi, %rsi
	je	.LBB0_72
	cmpq	$8, %rsi
	jae	.LBB0_44
	xorl	%ecx, %ecx
	jmp	.LBB0_53
.LBB0_15:
	testq	%rsi, %rsi
	je	.LBB0_72
	xorl	%r9d, %r9d
	cmpq	$8, %rsi
	jae	.LBB0_18
	xorl	%r10d, %r10d
	jmp	.LBB0_27
.LBB0_31:
	movabsq	$281474976710648, %r10
	cmpq	$128, %rsi
	jae	.LBB0_33
	xorl	%r9d, %r9d
	jmp	.LBB0_37
.LBB0_44:
	movabsq	$281474976710648, %r10
	cmpq	$32, %rsi
	jae	.LBB0_46
	xorl	%ecx, %ecx
	jmp	.LBB0_50
.LBB0_5:
	movabsq	$281474976710648, %r11
	cmpq	$64, %rsi
	jae	.LBB0_7
	xorl	%r10d, %r10d
	jmp	.LBB0_11
.LBB0_18:
	movabsq	$281474976710648, %r11
	cmpq	$64, %rsi
	jae	.LBB0_20
	xorl	%r10d, %r10d
	jmp	.LBB0_24
.LBB0_33:
	leaq	-120(%r10), %r9
	andq	%rsi, %r9
	xorl	%r11d, %r11d
	vpbroadcastb	.LCPI0_10(%rip), %ymm0
	vpbroadcastb	.LCPI0_11(%rip), %ymm1
	.p2align	4
.LBB0_34:
	vmovdqu	(%rdi,%r11), %ymm2
	vmovdqu	32(%rdi,%r11), %ymm3
	vmovdqu	64(%rdi,%r11), %ymm4
	vmovdqu	96(%rdi,%r11), %ymm5
	vpminub	(%rdx,%r11), %ymm2, %ymm2
	vpminub	32(%rdx,%r11), %ymm3, %ymm3
	vpminub	64(%rdx,%r11), %ymm4, %ymm4
	vpminub	96(%rdx,%r11), %ymm5, %ymm5
	vpminub	(%r8,%r11), %ymm2, %ymm2
	vpminub	32(%r8,%r11), %ymm3, %ymm3
	vpminub	64(%r8,%r11), %ymm4, %ymm4
	vpminub	96(%r8,%r11), %ymm5, %ymm5
	vpmaxub	%ymm0, %ymm2, %ymm6
	vpcmpeqb	%ymm6, %ymm2, %ymm6
	vpmaxub	%ymm0, %ymm3, %ymm7
	vpcmpeqb	%ymm7, %ymm3, %ymm7
	vpmaxub	%ymm0, %ymm4, %ymm8
	vpcmpeqb	%ymm4, %ymm8, %ymm8
	vpmaxub	%ymm0, %ymm5, %ymm9
	vpcmpeqb	%ymm5, %ymm9, %ymm9
	vpaddb	%ymm2, %ymm2, %ymm2
	vpaddb	%ymm3, %ymm3, %ymm3
	vpaddb	%ymm4, %ymm4, %ymm4
	vpaddb	%ymm5, %ymm5, %ymm5
	vpor	%ymm1, %ymm2, %ymm2
	vpand	%ymm2, %ymm6, %ymm2
	vpor	%ymm1, %ymm3, %ymm3
	vpand	%ymm3, %ymm7, %ymm3
	vpor	%ymm1, %ymm4, %ymm4
	vpand	%ymm4, %ymm8, %ymm4
	vpor	%ymm1, %ymm5, %ymm5
	vpand	%ymm5, %ymm9, %ymm5
	vmovdqu	%ymm2, (%rax,%r11)
	vmovdqu	%ymm3, 32(%rax,%r11)
	vmovdqu	%ymm4, 64(%rax,%r11)
	vmovdqu	%ymm5, 96(%rax,%r11)
	subq	$-128, %r11
	cmpq	%r11, %r9
	jne	.LBB0_34
	cmpq	%r9, %rsi
	je	.LBB0_72
	testb	$112, %sil
	je	.LBB0_40
.LBB0_37:
	movq	%r9, %r11
	addq	$-8, %r10
	movq	%r10, %r9
	andq	%rsi, %r9
	vmovdqa	.LCPI0_8(%rip), %xmm0
	vmovdqa	.LCPI0_9(%rip), %xmm1
	.p2align	4
.LBB0_38:
	vmovdqu	(%rdi,%r11), %xmm2
	vpminub	(%rdx,%r11), %xmm2, %xmm2
	vpminub	(%r8,%r11), %xmm2, %xmm2
	vpmaxub	%xmm0, %xmm2, %xmm3
	vpcmpeqb	%xmm3, %xmm2, %xmm3
	vpaddb	%xmm2, %xmm2, %xmm2
	vpor	%xmm1, %xmm2, %xmm2
	vpand	%xmm2, %xmm3, %xmm2
	vmovdqu	%xmm2, (%rax,%r11)
	addq	$16, %r11
	cmpq	%r11, %r9
	jne	.LBB0_38
	jmp	.LBB0_39
.LBB0_46:
	leaq	-24(%r10), %rcx
	andq	%rsi, %rcx
	xorl	%r11d, %r11d
	vpxor	%xmm0, %xmm0, %xmm0
	vpcmpeqd	%ymm1, %ymm1, %ymm1
	vpbroadcastw	.LCPI0_12(%rip), %ymm2
	vpbroadcastw	.LCPI0_13(%rip), %ymm3
	.p2align	4
.LBB0_47:
	vmovdqu	(%rdi,%r11), %ymm4
	vmovdqu	(%rdx,%r11), %ymm5
	vmovdqu	(%r8,%r11), %ymm6
	vpminub	%ymm5, %ymm4, %ymm7
	vpminub	%ymm6, %ymm7, %ymm7
	vpmaxub	%ymm5, %ymm4, %ymm4
	vpmaxub	%ymm6, %ymm4, %ymm4
	vpcmpeqb	%ymm0, %ymm4, %ymm5
	vpcmpeqb	%ymm1, %ymm7, %ymm6
	vpor	%ymm6, %ymm5, %ymm5
	vextracti128	$1, %ymm4, %xmm6
	vpmovzxbw	%xmm6, %ymm6
	vpmovzxbw	%xmm4, %ymm4
	vpaddw	%ymm4, %ymm4, %ymm4
	vpaddw	%ymm6, %ymm6, %ymm6
	vpaddw	%ymm2, %ymm6, %ymm6
	vpaddw	%ymm2, %ymm4, %ymm4
	vpabsw	%ymm4, %ymm4
	vpabsw	%ymm6, %ymm6
	vextracti128	$1, %ymm7, %xmm8
	vpmovzxbw	%xmm8, %ymm8
	vpmovzxbw	%xmm7, %ymm7
	vpaddw	%ymm7, %ymm7, %ymm7
	vpaddw	%ymm8, %ymm8, %ymm8
	vpaddw	%ymm2, %ymm8, %ymm8
	vpaddw	%ymm2, %ymm7, %ymm7
	vpabsw	%ymm7, %ymm7
	vpaddw	%ymm4, %ymm7, %ymm4
	vpabsw	%ymm8, %ymm7
	vpaddw	%ymm6, %ymm7, %ymm6
	vpsubw	%ymm4, %ymm3, %ymm4
	vpsubw	%ymm6, %ymm3, %ymm6
	vpsrlw	$1, %ymm6, %ymm6
	vpsrlw	$1, %ymm4, %ymm4
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpandn	%ymm4, %ymm5, %ymm4
	vmovdqu	%ymm4, (%rax,%r11)
	addq	$32, %r11
	cmpq	%r11, %rcx
	jne	.LBB0_47
	cmpq	%rcx, %rsi
	je	.LBB0_58
	testb	$24, %sil
	je	.LBB0_53
.LBB0_50:
	andq	%rsi, %r10
	vpxor	%xmm0, %xmm0, %xmm0
	vpcmpeqd	%xmm1, %xmm1, %xmm1
	vmovdqa	.LCPI0_2(%rip), %xmm2
	vmovdqa	.LCPI0_3(%rip), %xmm3
	.p2align	4
.LBB0_51:
	vmovq	(%rdi,%rcx), %xmm4
	vmovq	(%rdx,%rcx), %xmm5
	vmovq	(%r8,%rcx), %xmm6
	vpminub	%xmm5, %xmm4, %xmm7
	vpminub	%xmm6, %xmm7, %xmm7
	vpmaxub	%xmm5, %xmm4, %xmm4
	vpmaxub	%xmm6, %xmm4, %xmm4
	vpcmpeqb	%xmm0, %xmm4, %xmm5
	vpcmpeqb	%xmm1, %xmm7, %xmm6
	vpor	%xmm6, %xmm5, %xmm5
	vpmovzxbw	%xmm4, %xmm4
	vpaddw	%xmm4, %xmm4, %xmm4
	vpaddw	%xmm2, %xmm4, %xmm4
	vpabsw	%xmm4, %xmm4
	vpmovzxbw	%xmm7, %xmm6
	vpaddw	%xmm6, %xmm6, %xmm6
	vpaddw	%xmm2, %xmm6, %xmm6
	vpabsw	%xmm6, %xmm6
	vpaddw	%xmm4, %xmm6, %xmm4
	vpsubw	%xmm4, %xmm3, %xmm4
	vpsrlw	$1, %xmm4, %xmm4
	vpackuswb	%xmm4, %xmm4, %xmm4
	vpandn	%xmm4, %xmm5, %xmm4
	vmovq	%xmm4, (%rax,%rcx)
	addq	$8, %rcx
	cmpq	%rcx, %r10
	jne	.LBB0_51
	movq	%r10, %rcx
	cmpq	%r10, %rsi
	je	.LBB0_58
.LBB0_53:
	vmovdqa	.LCPI0_4(%rip), %xmm0
	vmovdqa	.LCPI0_5(%rip), %xmm1
	jmp	.LBB0_54
	.p2align	4
.LBB0_56:
	movzbl	%r11b, %r11d
	vmovd	%r11d, %xmm2
	vpinsrb	$2, %r10d, %xmm2, %xmm2
	vpand	%xmm0, %xmm2, %xmm2
	vpaddw	%xmm2, %xmm2, %xmm2
	vpaddw	%xmm1, %xmm2, %xmm2
	vpabsw	%xmm2, %xmm2
	vpsrld	$16, %xmm2, %xmm3
	vpaddw	%xmm3, %xmm2, %xmm2
	vmovd	%xmm2, %r11d
	movl	$510, %r10d
	subl	%r11d, %r10d
	shrl	%r10d
	movb	%r10b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	je	.LBB0_58
.LBB0_54:
	movzbl	(%rdi,%rcx), %ebx
	movzbl	(%rdx,%rcx), %r10d
	cmpb	%r10b, %bl
	movl	%r10d, %r11d
	cmovbl	%ebx, %r11d
	movzbl	(%r8,%rcx), %ebp
	cmoval	%ebx, %r10d
	cmpb	%bpl, %r11b
	cmovael	%ebp, %r11d
	cmpb	%bpl, %r10b
	cmovbel	%ebp, %r10d
	testb	%r10b, %r10b
	sete	%bl
	cmpb	$-1, %r11b
	sete	%bpl
	orb	%bl, %bpl
	je	.LBB0_56
	xorl	%r10d, %r10d
	movb	%r10b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_54
.LBB0_58:
	cmpl	$4, %r9d
	jne	.LBB0_72
.LBB0_60:
	xorl	%ecx, %ecx
	cmpq	$16, %rsi
	jae	.LBB0_63
	xorl	%r9d, %r9d
	jmp	.LBB0_62
.LBB0_63:
	movabsq	$281474976710648, %r10
	cmpq	$128, %rsi
	jae	.LBB0_65
	xorl	%r9d, %r9d
	jmp	.LBB0_69
.LBB0_65:
	leaq	-120(%r10), %r9
	andq	%rsi, %r9
	xorl	%r11d, %r11d
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	.p2align	4
.LBB0_66:
	vmovdqu	(%rdi,%r11), %ymm1
	vmovdqu	32(%rdi,%r11), %ymm2
	vmovdqu	64(%rdi,%r11), %ymm3
	vmovdqu	96(%rdi,%r11), %ymm4
	vpmaxub	(%rdx,%r11), %ymm1, %ymm1
	vpmaxub	32(%rdx,%r11), %ymm2, %ymm2
	vpmaxub	64(%rdx,%r11), %ymm3, %ymm3
	vpmaxub	96(%rdx,%r11), %ymm4, %ymm4
	vpmaxub	(%r8,%r11), %ymm1, %ymm1
	vpmaxub	32(%r8,%r11), %ymm2, %ymm2
	vpmaxub	64(%r8,%r11), %ymm3, %ymm3
	vpmaxub	96(%r8,%r11), %ymm4, %ymm4
	vpaddb	%ymm1, %ymm1, %ymm5
	vpaddb	%ymm2, %ymm2, %ymm6
	vpaddb	%ymm3, %ymm3, %ymm7
	vpaddb	%ymm4, %ymm4, %ymm8
	vpcmpgtb	%ymm0, %ymm1, %ymm1
	vpandn	%ymm1, %ymm5, %ymm1
	vpcmpgtb	%ymm0, %ymm2, %ymm2
	vpandn	%ymm2, %ymm6, %ymm2
	vpcmpgtb	%ymm0, %ymm3, %ymm3
	vpandn	%ymm3, %ymm7, %ymm3
	vpcmpgtb	%ymm0, %ymm4, %ymm4
	vpandn	%ymm4, %ymm8, %ymm4
	vmovdqu	%ymm1, (%rax,%r11)
	vmovdqu	%ymm2, 32(%rax,%r11)
	vmovdqu	%ymm3, 64(%rax,%r11)
	vmovdqu	%ymm4, 96(%rax,%r11)
	subq	$-128, %r11
	cmpq	%r11, %r9
	jne	.LBB0_66
	cmpq	%r9, %rsi
	je	.LBB0_72
	testb	$112, %sil
	je	.LBB0_62
.LBB0_69:
	movq	%r9, %r11
	addq	$-8, %r10
	movq	%r10, %r9
	andq	%rsi, %r9
	vpcmpeqd	%xmm0, %xmm0, %xmm0
	.p2align	4
.LBB0_70:
	vmovdqu	(%rdi,%r11), %xmm1
	vpmaxub	(%rdx,%r11), %xmm1, %xmm1
	vpmaxub	(%r8,%r11), %xmm1, %xmm1
	vpaddb	%xmm1, %xmm1, %xmm2
	vpcmpgtb	%xmm0, %xmm1, %xmm1
	vpandn	%xmm1, %xmm2, %xmm1
	vmovdqu	%xmm1, (%rax,%r11)
	addq	$16, %r11
	cmpq	%r11, %r9
	jne	.LBB0_70
	jmp	.LBB0_71
.LBB0_7:
	leaq	-56(%r11), %r10
	andq	%rsi, %r10
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_8:
	vmovdqu	(%rdi,%rbx), %ymm0
	vmovdqu	32(%rdi,%rbx), %ymm1
	vmovdqu	(%rdx,%rbx), %ymm2
	vmovdqu	32(%rdx,%rbx), %ymm3
	vmovdqu	(%r8,%rbx), %ymm4
	vmovdqu	32(%r8,%rbx), %ymm5
	vpmaxub	%ymm2, %ymm0, %ymm6
	vpmaxub	%ymm3, %ymm1, %ymm7
	vpmaxub	%ymm4, %ymm6, %ymm8
	vpmaxub	%ymm5, %ymm7, %ymm9
	vpminub	%ymm2, %ymm0, %ymm0
	vpminub	%ymm3, %ymm1, %ymm1
	vpminub	%ymm4, %ymm6, %ymm2
	vpmaxub	%ymm2, %ymm0, %ymm0
	vpminub	%ymm5, %ymm7, %ymm2
	vpmaxub	%ymm2, %ymm1, %ymm1
	vpcmpeqb	(%rcx,%rbx), %ymm8, %ymm2
	vpcmpeqb	32(%rcx,%rbx), %ymm9, %ymm3
	vpsubb	%ymm0, %ymm8, %ymm0
	vpand	%ymm0, %ymm2, %ymm0
	vpsubb	%ymm1, %ymm9, %ymm1
	vpand	%ymm1, %ymm3, %ymm1
	vmovdqu	%ymm0, (%rax,%rbx)
	vmovdqu	%ymm1, 32(%rax,%rbx)
	addq	$64, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_8
	cmpq	%r10, %rsi
	je	.LBB0_72
	testb	$56, %sil
	je	.LBB0_14
.LBB0_11:
	andq	%rsi, %r11
	.p2align	4
.LBB0_12:
	vmovq	(%rdi,%r10), %xmm0
	vmovq	(%rdx,%r10), %xmm1
	vmovq	(%r8,%r10), %xmm2
	vpmaxub	%xmm1, %xmm0, %xmm3
	vpmaxub	%xmm2, %xmm3, %xmm4
	vpminub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm2, %xmm3, %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovq	(%rcx,%r10), %xmm1
	vpcmpeqb	%xmm4, %xmm1, %xmm1
	vpsubb	%xmm0, %xmm4, %xmm0
	vpand	%xmm0, %xmm1, %xmm0
	vmovq	%xmm0, (%rax,%r10)
	addq	$8, %r10
	cmpq	%r10, %r11
	jne	.LBB0_12
	movq	%r11, %r10
	cmpq	%r11, %rsi
	je	.LBB0_72
	.p2align	4
.LBB0_14:
	movzbl	(%rdi,%r10), %r11d
	movzbl	(%rdx,%r10), %ebx
	cmpb	%bl, %r11b
	movl	%ebx, %ebp
	cmoval	%r11d, %ebp
	movzbl	(%r8,%r10), %r14d
	cmovbl	%r11d, %ebx
	cmpb	%r14b, %bpl
	movl	%r14d, %r11d
	cmoval	%ebp, %r11d
	cmovael	%r14d, %ebp
	cmpb	%bpl, %bl
	cmoval	%ebx, %ebp
	movl	%r11d, %ebx
	subb	%bpl, %bl
	cmpb	%r11b, (%rcx,%r10)
	movzbl	%bl, %r11d
	cmovnel	%r9d, %r11d
	movb	%r11b, (%rax,%r10)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_14
	jmp	.LBB0_72
.LBB0_20:
	leaq	-56(%r11), %r10
	andq	%rsi, %r10
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_21:
	vmovdqu	(%rdi,%rbx), %ymm0
	vmovdqu	32(%rdi,%rbx), %ymm1
	vmovdqu	(%rdx,%rbx), %ymm2
	vmovdqu	32(%rdx,%rbx), %ymm3
	vmovdqu	(%r8,%rbx), %ymm4
	vmovdqu	32(%r8,%rbx), %ymm5
	vpminub	%ymm2, %ymm0, %ymm6
	vpminub	%ymm3, %ymm1, %ymm7
	vpminub	%ymm4, %ymm6, %ymm8
	vpminub	%ymm5, %ymm7, %ymm9
	vpmaxub	%ymm2, %ymm0, %ymm0
	vpmaxub	%ymm3, %ymm1, %ymm1
	vpminub	%ymm4, %ymm0, %ymm0
	vpminub	%ymm5, %ymm1, %ymm1
	vpmaxub	%ymm0, %ymm6, %ymm0
	vpmaxub	%ymm1, %ymm7, %ymm1
	vpcmpeqb	(%rcx,%rbx), %ymm8, %ymm2
	vpcmpeqb	32(%rcx,%rbx), %ymm9, %ymm3
	vpsubb	%ymm8, %ymm0, %ymm0
	vpand	%ymm0, %ymm2, %ymm0
	vpsubb	%ymm9, %ymm1, %ymm1
	vpand	%ymm1, %ymm3, %ymm1
	vmovdqu	%ymm0, (%rax,%rbx)
	vmovdqu	%ymm1, 32(%rax,%rbx)
	addq	$64, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_21
	cmpq	%r10, %rsi
	je	.LBB0_72
	testb	$56, %sil
	je	.LBB0_27
.LBB0_24:
	andq	%rsi, %r11
	.p2align	4
.LBB0_25:
	vmovq	(%rdi,%r10), %xmm0
	vmovq	(%rdx,%r10), %xmm1
	vmovq	(%r8,%r10), %xmm2
	vpminub	%xmm1, %xmm0, %xmm3
	vpminub	%xmm2, %xmm3, %xmm4
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm2, %xmm0, %xmm0
	vpmaxub	%xmm0, %xmm3, %xmm0
	vmovq	(%rcx,%r10), %xmm1
	vpcmpeqb	%xmm4, %xmm1, %xmm1
	vpsubb	%xmm4, %xmm0, %xmm0
	vpand	%xmm0, %xmm1, %xmm0
	vmovq	%xmm0, (%rax,%r10)
	addq	$8, %r10
	cmpq	%r10, %r11
	jne	.LBB0_25
	movq	%r11, %r10
	cmpq	%r11, %rsi
	je	.LBB0_72
	.p2align	4
.LBB0_27:
	movzbl	(%rdi,%r10), %r11d
	movzbl	(%rdx,%r10), %ebx
	cmpb	%bl, %r11b
	movl	%ebx, %ebp
	cmovbl	%r11d, %ebp
	movzbl	(%r8,%r10), %r14d
	cmoval	%r11d, %ebx
	cmpb	%r14b, %bpl
	movl	%r14d, %r11d
	cmovbl	%ebp, %r11d
	cmpb	%r14b, %bl
	cmovael	%r14d, %ebx
	cmpb	%bl, %bpl
	cmoval	%ebp, %ebx
	subb	%r11b, %bl
	cmpb	%r11b, (%rcx,%r10)
	movzbl	%bl, %r11d
	cmovnel	%r9d, %r11d
	movb	%r11b, (%rax,%r10)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_27
	jmp	.LBB0_72
.LBB0_39:
	cmpq	%r9, %rsi
	je	.LBB0_72
.LBB0_40:
	movzbl	(%rdi,%r9), %r10d
	movzbl	(%rdx,%r9), %r11d
	cmpb	%r11b, %r10b
	cmovbl	%r10d, %r11d
	movzbl	(%r8,%r9), %r10d
	cmpb	%r10b, %r11b
	cmovael	%r10d, %r11d
	leal	(%r11,%r11), %r10d
	incb	%r10b
	cmpb	$-127, %r11b
	movzbl	%r10b, %r10d
	cmovbl	%ecx, %r10d
	movb	%r10b, (%rax,%r9)
	incq	%r9
	jmp	.LBB0_39
.LBB0_62:
	movzbl	(%rdi,%r9), %r10d
	movzbl	(%rdx,%r9), %r11d
	cmpb	%r11b, %r10b
	cmoval	%r10d, %r11d
	movzbl	(%r8,%r9), %r10d
	cmpb	%r10b, %r11b
	cmovbel	%r10d, %r11d
	leal	(%r11,%r11), %r10d
	notb	%r10b
	testb	%r11b, %r11b
	movzbl	%r10b, %r10d
	cmovsl	%ecx, %r10d
	movb	%r10b, (%rax,%r9)
	incq	%r9
.LBB0_71:
	cmpq	%r9, %rsi
	jne	.LBB0_62
.LBB0_72:
	popq	%rbx
	popq	%r14
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_scscale_avx2, .Lfunc_end0-ouro_scscale_avx2
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_2-.LJTI0_0
	.long	.LBB0_15-.LJTI0_0
	.long	.LBB0_28-.LJTI0_0
	.long	.LBB0_41-.LJTI0_0
	.long	.LBB0_59-.LJTI0_0
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
