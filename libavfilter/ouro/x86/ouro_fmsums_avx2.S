/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	23
	.short	23
	.short	23
	.short	23
	.short	23
	.short	23
	.short	23
	.short	23
.LCPI0_1:
	.short	42
	.short	42
	.short	42
	.short	42
	.short	42
	.short	42
	.short	42
	.short	42
.LCPI0_2:
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_3:
	.byte	4
	.byte	4
	.byte	4
	.byte	4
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
.LCPI0_4:
	.short	3
	.short	3
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_6:
	.short	23
	.short	42
	.short	42
	.short	23
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_7:
	.short	23
	.short	42
	.short	42
	.short	23
	.short	0
	.short	0
	.short	0
	.short	0
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_5:
	.byte	1
	.byte	2
	.byte	4
	.byte	1
	.text
	.globl	ouro_fmsums_avx2
	.p2align	4
	.type	ouro_fmsums_avx2,@function
ouro_fmsums_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	152(%rsp), %rcx
	xorl	%r11d, %r11d
	movq	%rsi, -24(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_1
	movq	%rdi, %rbp
	movq	136(%rsp), %r13
	movq	120(%rsp), %r10
	movq	104(%rsp), %rbx
	movq	88(%rsp), %r9
	movq	72(%rsp), %rcx
	movq	56(%rsp), %r14
	cmpq	$8, -24(%rsp)
	jae	.LBB0_4
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%r15d, %r15d
	movq	%rbx, %rax
	xorl	%ebx, %ebx
	jmp	.LBB0_7
.LBB0_1:
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%eax, %eax
	jmp	.LBB0_10
.LBB0_4:
	movabsq	$281474976710648, %r15
	andq	-24(%rsp), %r15
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%r12d, %r12d
	vmovdqa	.LCPI0_3(%rip), %xmm8
	vpxor	%xmm1, %xmm1, %xmm1
	vpxor	%xmm2, %xmm2, %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	vpxor	%xmm9, %xmm9, %xmm9
	vpxor	%xmm4, %xmm4, %xmm4
	vmovdqa	.LCPI0_0(%rip), %xmm6
	vmovdqa	.LCPI0_1(%rip), %xmm7
	.p2align	4
.LBB0_5:
	movq	(%r13,%r12), %rax
	orq	(%r10,%r12), %rax
	vmovq	%rax, %xmm10
	vpmovzxbw	(%rdx,%r12), %xmm11
	vpmovzxbw	(%rbp,%r12), %xmm12
	vpsllw	$2, %xmm12, %xmm12
	vpmovzxbw	(%r8,%r12), %xmm13
	vpaddw	%xmm13, %xmm11, %xmm11
	vpmovzxbw	(%r14,%r12), %xmm13
	vpmovzxbw	(%rcx,%r12), %xmm14
	vpaddw	%xmm11, %xmm12, %xmm11
	vpaddw	%xmm13, %xmm14, %xmm12
	vpaddw	%xmm12, %xmm12, %xmm13
	vpaddw	%xmm13, %xmm12, %xmm12
	vpminuw	%xmm11, %xmm12, %xmm13
	vpmaxuw	%xmm11, %xmm12, %xmm12
	vpmovzxbw	(%r9,%r12), %xmm14
	vpsubw	%xmm13, %xmm12, %xmm12
	vpmovzxbw	(%rbx,%r12), %xmm13
	vpaddw	%xmm14, %xmm13, %xmm13
	vpaddw	%xmm13, %xmm13, %xmm14
	vpaddw	%xmm14, %xmm13, %xmm13
	vpminuw	%xmm11, %xmm13, %xmm14
	vpmaxuw	%xmm11, %xmm13, %xmm11
	vpsubw	%xmm14, %xmm11, %xmm11
	vpcmpgtw	%xmm6, %xmm12, %xmm13
	vpmovzxbw	%xmm10, %xmm14
	vpand	%xmm14, %xmm13, %xmm13
	vpmovzxwd	%xmm13, %ymm13
	vpslld	$31, %ymm13, %ymm13
	vpsrad	$31, %ymm13, %ymm13
	vpmovzxwd	%xmm12, %ymm15
	vpand	%ymm15, %ymm13, %ymm13
	vpaddd	%ymm0, %ymm13, %ymm0
	vpcmpgtw	%xmm7, %xmm12, %xmm12
	vmovdqa	.LCPI0_2(%rip), %xmm5
	vpand	%xmm5, %xmm10, %xmm13
	vpcmpeqb	%xmm5, %xmm13, %xmm13
	vpmovsxbw	%xmm13, %xmm13
	vpand	%xmm12, %xmm13, %xmm5
	vpmovsxwd	%xmm5, %ymm5
	vpand	%ymm5, %ymm15, %ymm5
	vpaddd	%ymm1, %ymm5, %ymm1
	vpand	%xmm8, %xmm10, %xmm5
	vpcmpeqb	%xmm5, %xmm8, %xmm5
	vpmovsxbw	%xmm5, %xmm5
	vpand	%xmm5, %xmm12, %xmm10
	vpmovsxwd	%xmm10, %ymm10
	vpand	%ymm15, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm2
	vpcmpgtw	%xmm6, %xmm11, %xmm10
	vpand	%xmm14, %xmm10, %xmm10
	vpmovzxwd	%xmm10, %ymm10
	vpslld	$31, %ymm10, %ymm10
	vpsrad	$31, %ymm10, %ymm10
	vpmovzxwd	%xmm11, %ymm12
	vpand	%ymm12, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpcmpgtw	%xmm7, %xmm11, %xmm10
	vpand	%xmm10, %xmm13, %xmm11
	vpmovsxwd	%xmm11, %ymm11
	vpand	%ymm12, %ymm11, %ymm11
	vpaddd	%ymm4, %ymm11, %ymm4
	vpand	%xmm5, %xmm10, %xmm5
	vpmovsxwd	%xmm5, %ymm5
	vpand	%ymm5, %ymm12, %ymm5
	vpaddd	%ymm5, %ymm9, %ymm9
	addq	$8, %r12
	cmpq	%r12, %r15
	jne	.LBB0_5
	vextracti128	$1, %ymm9, %xmm5
	vpaddd	%xmm5, %xmm9, %xmm5
	vpshufd	$238, %xmm5, %xmm6
	vpaddd	%xmm6, %xmm5, %xmm5
	vpshufd	$85, %xmm5, %xmm6
	vpaddd	%xmm6, %xmm5, %xmm5
	vmovd	%xmm5, %r11d
	vextracti128	$1, %ymm4, %xmm5
	vpaddd	%xmm5, %xmm4, %xmm4
	vpshufd	$238, %xmm4, %xmm5
	vpaddd	%xmm5, %xmm4, %xmm4
	vpshufd	$85, %xmm4, %xmm5
	vpaddd	%xmm5, %xmm4, %xmm4
	movq	%rbx, %rax
	vmovd	%xmm4, %ebx
	vextracti128	$1, %ymm3, %xmm4
	vpaddd	%xmm4, %xmm3, %xmm3
	vpshufd	$238, %xmm3, %xmm4
	vpaddd	%xmm4, %xmm3, %xmm3
	vextracti128	$1, %ymm2, %xmm4
	vpaddd	%xmm4, %xmm2, %xmm2
	vpshufd	$238, %xmm2, %xmm4
	vpaddd	%xmm4, %xmm2, %xmm2
	vpunpckldq	%xmm3, %xmm2, %xmm4
	vextracti128	$1, %ymm1, %xmm5
	vpaddd	%xmm5, %xmm1, %xmm1
	vpshufd	$238, %xmm1, %xmm5
	vpaddd	%xmm5, %xmm1, %xmm1
	vextracti128	$1, %ymm0, %xmm5
	vpaddd	%xmm5, %xmm0, %xmm0
	vpshufd	$238, %xmm0, %xmm5
	vpaddd	%xmm5, %xmm0, %xmm0
	vpshufd	$85, %xmm0, %xmm5
	vpblendd	$2, %xmm1, %xmm5, %xmm5
	vpblendd	$12, %xmm4, %xmm5, %xmm4
	vpunpckldq	%xmm1, %xmm0, %xmm0
	vpbroadcastd	%xmm3, %xmm1
	vpbroadcastd	%xmm2, %xmm2
	vpunpckldq	%xmm1, %xmm2, %xmm1
	vpblendd	$12, %xmm1, %xmm0, %xmm0
	vpaddd	%xmm4, %xmm0, %xmm0
	cmpq	%r15, -24(%rsp)
	je	.LBB0_9
.LBB0_7:
	vmovdqa	.LCPI0_4(%rip), %xmm1
	vpbroadcastd	.LCPI0_5(%rip), %xmm2
	vmovq	.LCPI0_7(%rip), %xmm3
	.p2align	4
.LBB0_8:
	movq	%rax, -16(%rsp)
	movq	%rcx, -8(%rsp)
	movzbl	(%rdx,%r15), %eax
	movl	%ebx, %edi
	movq	%r11, %rbx
	movq	%r10, %r11
	movq	%r13, %r10
	movq	%rbp, %rsi
	movzbl	(%rbp,%r15), %r13d
	leal	(%rax,%r13,4), %eax
	movzbl	(%r14,%r15), %r13d
	movq	-8(%rsp), %rcx
	movzbl	(%rcx,%r15), %ecx
	addl	%r13d, %ecx
	movzbl	(%r9,%r15), %r13d
	movq	%r14, %rbp
	movq	%rsi, %r14
	movq	-16(%rsp), %rsi
	movzbl	(%rsi,%r15), %esi
	addl	%r13d, %esi
	movq	%r10, %r13
	movq	%r11, %r10
	movq	%rbx, %r11
	movl	%edi, %ebx
	vmovd	%ecx, %xmm4
	vpinsrw	$1, %esi, %xmm4, %xmm4
	movzbl	(%r8,%r15), %ecx
	addl	%eax, %ecx
	movzbl	(%r13,%r15), %esi
	orb	(%r10,%r15), %sil
	vpmullw	%xmm1, %xmm4, %xmm4
	vmovd	%ecx, %xmm5
	vpbroadcastw	%xmm5, %xmm5
	vpsubw	%xmm5, %xmm4, %xmm4
	vpabsw	%xmm4, %xmm4
	vpextrw	$1, %xmm4, %eax
	vmovd	%esi, %xmm5
	movq	-24(%rsp), %rdi
	movq	%r14, %rsi
	movq	%rbp, %r14
	vpbroadcastb	%xmm5, %xmm5
	vpand	%xmm2, %xmm5, %xmm5
	vpcmpeqb	%xmm2, %xmm5, %xmm5
	cmpw	$43, %ax
	vpextrb	$1, %xmm5, %ecx
	movl	$0, %ebp
	cmovbl	%ebp, %eax
	testb	$1, %cl
	movl	$0, %ecx
	cmovnel	%eax, %ecx
	addl	%ecx, %ebx
	vpextrb	$2, %xmm5, %ecx
	testb	$1, %cl
	movq	-8(%rsp), %rcx
	cmovel	%ebp, %eax
	addl	%eax, %r11d
	movq	-16(%rsp), %rax
	vpshuflw	$64, %xmm4, %xmm6
	vpmovsxbw	%xmm5, %xmm5
	vpminuw	%xmm3, %xmm6, %xmm7
	vpcmpeqw	%xmm7, %xmm6, %xmm6
	vpandn	%xmm5, %xmm6, %xmm5
	vpmovsxwd	%xmm5, %xmm5
	vpmovzxwd	%xmm4, %xmm4
	vpshufd	$64, %xmm4, %xmm4
	vpand	%xmm4, %xmm5, %xmm4
	vpaddd	%xmm0, %xmm4, %xmm0
	decq	%rdi
	incq	%rax
	incq	%r9
	incq	%rcx
	incq	%r14
	incq	%r8
	incq	%rsi
	movq	%rsi, %rbp
	incq	%rdx
	incq	%r13
	incq	%r10
	movq	%rdi, -24(%rsp)
	cmpq	%rdi, %r15
	jne	.LBB0_8
.LBB0_9:
	vpmovzxdq	%xmm0, %ymm0
	movl	%ebx, %eax
	movl	%r11d, %r11d
	movq	152(%rsp), %rcx
.LBB0_10:
	vpaddq	(%rcx), %ymm0, %ymm0
	vmovdqu	%ymm0, (%rcx)
	addq	%rax, 32(%rcx)
	addq	%r11, 40(%rcx)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_fmsums_avx2, .Lfunc_end0-ouro_fmsums_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
