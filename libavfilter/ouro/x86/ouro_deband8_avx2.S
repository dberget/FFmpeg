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
.LCPI0_4:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	4294901760
.LCPI0_2:
	.long	65536
.LCPI0_3:
	.long	8
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_5:
	.byte	0
	.byte	2
	.byte	4
	.byte	6
	.byte	8
	.byte	10
	.byte	12
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_7:
	.byte	0
	.byte	2
	.byte	4
	.byte	6
	.byte	8
	.byte	10
	.byte	12
	.byte	14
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
.LCPI0_6:
	.short	255
	.text
	.globl	ouro_deband8_avx2
	.p2align	4
	.type	ouro_deband8_avx2,@function
ouro_deband8_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %rax
	movl	(%rax), %ecx
	xorl	%r9d, %r9d
	testl	%ecx, %ecx
	cmovlel	%r9d, %ecx
	cmpl	$65535, %ecx
	movl	$65535, %esi
	cmovgel	%esi, %ecx
	movl	%ecx, -72(%rsp)
	movl	4(%rax), %r11d
	testl	%r11d, %r11d
	cmovlel	%r9d, %r11d
	cmpl	$32767, %r11d
	movl	$32767, %ecx
	cmovgel	%ecx, %r11d
	movl	8(%rax), %r13d
	testl	%r13d, %r13d
	cmovlel	%r9d, %r13d
	movq	%rdx, -56(%rsp)
	cmpl	$32767, %r13d
	cmovgel	%ecx, %r13d
	movl	12(%rax), %edx
	testl	%edx, %edx
	cmovlel	%r9d, %edx
	cmpl	$32767, %edx
	cmovgel	%ecx, %edx
	movq	%rdx, -48(%rsp)
	movl	16(%rax), %r10d
	testl	%r10d, %r10d
	cmovlel	%r9d, %r10d
	cmpl	$65535, %r10d
	cmovgel	%esi, %r10d
	movl	20(%rax), %esi
	testl	%esi, %esi
	movl	$0, %edx
	cmovgl	%esi, %edx
	cmpl	$1024, %edx
	movl	$1024, %ebp
	cmovll	%edx, %ebp
	movl	24(%rax), %eax
	testl	%eax, %eax
	cmovgl	%eax, %r9d
	cmpl	$32767, %r9d
	cmovgel	%ecx, %r9d
	testl	%esi, %esi
	jle	.LBB0_45
	movl	%r10d, -68(%rsp)
	movq	136(%rsp), %r10
	movq	104(%rsp), %r15
	movq	88(%rsp), %r12
	cmpl	$8, %esi
	movl	%esi, -60(%rsp)
	movl	%r9d, -64(%rsp)
	movq	%r8, -40(%rsp)
	jae	.LBB0_3
	xorl	%ebx, %ebx
	movq	-56(%rsp), %rsi
	jmp	.LBB0_6
.LBB0_3:
	movl	%ebp, %ebx
	andl	$2040, %ebx
	vmovd	%r9d, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	vmovd	%r11d, %xmm1
	vpbroadcastd	%xmm1, %ymm1
	vmovd	-48(%rsp), %xmm2
	vpbroadcastd	%xmm2, %ymm2
	vmovd	%r13d, %xmm3
	vpbroadcastd	%xmm3, %ymm3
	vmovd	-72(%rsp), %xmm4
	vpbroadcastd	%xmm4, %ymm4
	leaq	(,%rbp,4), %rax
	andq	$-32, %rax
	vmovdqa	.LCPI0_0(%rip), %ymm5
	xorl	%ecx, %ecx
	vpxor	%xmm6, %xmm6, %xmm6
	vpbroadcastd	.LCPI0_1(%rip), %ymm7
	vpbroadcastd	.LCPI0_2(%rip), %ymm8
	vpbroadcastd	.LCPI0_3(%rip), %ymm9
	movq	-56(%rsp), %rsi
	movq	120(%rsp), %r9
	.p2align	4
.LBB0_4:
	vpaddd	%ymm5, %ymm0, %ymm10
	vpblendw	$170, %ymm6, %ymm10, %ymm10
	vpmaxsd	(%rsi,%rcx), %ymm7, %ymm11
	vpminsd	%ymm8, %ymm11, %ymm11
	vpaddd	%ymm10, %ymm11, %ymm12
	vpmaxsd	%ymm6, %ymm12, %ymm12
	vpminud	%ymm1, %ymm12, %ymm12
	vmovdqu	%ymm12, (%r12,%rcx)
	vpsubd	%ymm11, %ymm10, %ymm10
	vpmaxsd	%ymm6, %ymm10, %ymm10
	vpminud	%ymm1, %ymm10, %ymm10
	vmovdqu	%ymm10, (%r15,%rcx)
	vpmaxsd	(%r8,%rcx), %ymm7, %ymm10
	vpminsd	%ymm8, %ymm10, %ymm10
	vpaddd	%ymm2, %ymm10, %ymm11
	vpmaxsd	%ymm6, %ymm11, %ymm11
	vpminud	%ymm3, %ymm11, %ymm11
	vpmulld	%ymm4, %ymm11, %ymm11
	vmovdqu	%ymm11, (%r9,%rcx)
	vpsubd	%ymm10, %ymm2, %ymm10
	vpmaxsd	%ymm6, %ymm10, %ymm10
	vpminud	%ymm3, %ymm10, %ymm10
	vpmulld	%ymm4, %ymm10, %ymm10
	vmovdqu	%ymm10, (%r10,%rcx)
	vpaddd	%ymm5, %ymm9, %ymm5
	addq	$32, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
	cmpl	%ebp, %ebx
	jne	.LBB0_6
.LBB0_24:
	movq	152(%rsp), %rdx
	cmpl	$8, -60(%rsp)
	jae	.LBB0_26
	xorl	%r8d, %r8d
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	jmp	.LBB0_29
.LBB0_6:
	movq	%rbp, %rax
	subq	%rbx, %rax
	movq	%rax, -56(%rsp)
	leal	(,%rbx,4), %eax
	movq	136(%rsp), %rcx
	addq	%rax, %rcx
	movq	%rcx, -8(%rsp)
	movq	120(%rsp), %rcx
	addq	%rax, %rcx
	movq	%rcx, -16(%rsp)
	addq	%rax, -40(%rsp)
	leaq	(%r15,%rax), %rcx
	movq	%rcx, -24(%rsp)
	leaq	(%r12,%rax), %rcx
	movq	%rcx, -32(%rsp)
	addq	%rax, %rsi
	addl	-64(%rsp), %ebx
	xorl	%ecx, %ecx
	movl	$-65536, %eax
	movl	$65536, %r8d
	movq	-32(%rsp), %r14
	jmp	.LBB0_7
	.p2align	4
.LBB0_23:
	imull	-72(%rsp), %esi
	movq	-8(%rsp), %rdx
	movl	%esi, (%rdx,%rcx,4)
	incq	%rcx
	cmpq	%rcx, -56(%rsp)
	movq	%r10, %rsi
	je	.LBB0_24
.LBB0_7:
	movq	%rbp, %r9
	leal	(%rbx,%rcx), %edx
	movzwl	%dx, %edx
	movq	%rsi, %r10
	movl	(%rsi,%rcx,4), %esi
	cmpl	$-65535, %esi
	cmovll	%eax, %esi
	cmpl	$65536, %esi
	cmovgel	%r8d, %esi
	leal	(%rsi,%rdx), %ebp
	testl	%ebp, %ebp
	jle	.LBB0_8
	cmpl	%r11d, %ebp
	jae	.LBB0_10
.LBB0_11:
	movl	%ebp, (%r14,%rcx,4)
	subl	%esi, %edx
	testl	%edx, %edx
	jle	.LBB0_12
.LBB0_13:
	cmpl	%r11d, %edx
	movq	%r9, %rbp
	jb	.LBB0_15
.LBB0_14:
	movl	%r11d, %edx
.LBB0_15:
	movq	-24(%rsp), %rsi
	movl	%edx, (%rsi,%rcx,4)
	movq	-40(%rsp), %rdx
	movl	(%rdx,%rcx,4), %edx
	cmpl	$-65535, %edx
	cmovll	%eax, %edx
	cmpl	$65536, %edx
	cmovgel	%r8d, %edx
	movq	-48(%rsp), %rsi
	addl	%edx, %esi
	testl	%esi, %esi
	jg	.LBB0_17
	xorl	%esi, %esi
.LBB0_17:
	cmpl	%r13d, %esi
	jb	.LBB0_19
	movl	%r13d, %esi
.LBB0_19:
	imull	-72(%rsp), %esi
	movq	-16(%rsp), %r9
	movl	%esi, (%r9,%rcx,4)
	movq	-48(%rsp), %rsi
	subl	%edx, %esi
	testl	%esi, %esi
	jg	.LBB0_21
	xorl	%esi, %esi
.LBB0_21:
	cmpl	%r13d, %esi
	jb	.LBB0_23
	movl	%r13d, %esi
	jmp	.LBB0_23
	.p2align	4
.LBB0_8:
	xorl	%ebp, %ebp
	cmpl	%r11d, %ebp
	jb	.LBB0_11
.LBB0_10:
	movl	%r11d, %ebp
	movl	%ebp, (%r14,%rcx,4)
	subl	%esi, %edx
	testl	%edx, %edx
	jg	.LBB0_13
.LBB0_12:
	xorl	%edx, %edx
	cmpl	%r11d, %edx
	movq	%r9, %rbp
	jae	.LBB0_14
	jmp	.LBB0_15
.LBB0_26:
	movl	%ebp, %r8d
	andl	$2040, %r8d
	xorl	%ecx, %ecx
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	.p2align	4
.LBB0_27:
	movslq	(%r12,%rcx,4), %r10
	movslq	4(%r12,%rcx,4), %r9
	movslq	(%r14,%rcx,4), %rsi
	movslq	4(%r14,%rcx,4), %rax
	addq	%rdi, %rsi
	addq	%rdi, %rax
	movzbl	(%r10,%rsi), %r11d
	vmovd	%r11d, %xmm0
	vpinsrb	$2, (%r9,%rax), %xmm0, %xmm0
	movslq	(%rbx,%rcx,4), %r11
	addq	%rdi, %r11
	movzbl	(%r10,%r11), %r10d
	vmovd	%r10d, %xmm1
	movslq	4(%rbx,%rcx,4), %r10
	addq	%rdi, %r10
	vpinsrb	$2, (%r9,%r10), %xmm1, %xmm1
	movslq	(%r15,%rcx,4), %r9
	movzbl	(%r9,%r11), %r11d
	vmovd	%r11d, %xmm2
	movslq	4(%r15,%rcx,4), %r11
	vpinsrb	$2, (%r11,%r10), %xmm2, %xmm2
	movzbl	(%r9,%rsi), %esi
	vmovd	%esi, %xmm3
	movslq	8(%r12,%rcx,4), %rsi
	vpinsrb	$2, (%r11,%rax), %xmm3, %xmm3
	movslq	8(%r14,%rcx,4), %rax
	addq	%rdi, %rax
	vpinsrb	$4, (%rsi,%rax), %xmm0, %xmm0
	movslq	8(%rbx,%rcx,4), %r9
	addq	%rdi, %r9
	vpinsrb	$4, (%rsi,%r9), %xmm1, %xmm1
	movslq	8(%r15,%rcx,4), %rsi
	vpinsrb	$4, (%rsi,%r9), %xmm2, %xmm2
	movslq	12(%r12,%rcx,4), %r9
	vpinsrb	$4, (%rsi,%rax), %xmm3, %xmm3
	movslq	12(%r14,%rcx,4), %rax
	addq	%rdi, %rax
	vpinsrb	$6, (%r9,%rax), %xmm0, %xmm0
	movslq	12(%rbx,%rcx,4), %rsi
	addq	%rdi, %rsi
	vpinsrb	$6, (%r9,%rsi), %xmm1, %xmm1
	movslq	12(%r15,%rcx,4), %r9
	vpinsrb	$6, (%r9,%rsi), %xmm2, %xmm2
	movslq	16(%r12,%rcx,4), %rsi
	vpinsrb	$6, (%r9,%rax), %xmm3, %xmm3
	movslq	16(%r14,%rcx,4), %rax
	addq	%rdi, %rax
	vpinsrb	$8, (%rsi,%rax), %xmm0, %xmm0
	movslq	16(%rbx,%rcx,4), %r9
	addq	%rdi, %r9
	vpinsrb	$8, (%rsi,%r9), %xmm1, %xmm1
	movslq	16(%r15,%rcx,4), %rsi
	vpinsrb	$8, (%rsi,%r9), %xmm2, %xmm2
	movslq	20(%r12,%rcx,4), %r9
	vpinsrb	$8, (%rsi,%rax), %xmm3, %xmm3
	movslq	20(%r14,%rcx,4), %rax
	addq	%rdi, %rax
	vpinsrb	$10, (%r9,%rax), %xmm0, %xmm0
	movslq	20(%rbx,%rcx,4), %rsi
	addq	%rdi, %rsi
	vpinsrb	$10, (%r9,%rsi), %xmm1, %xmm1
	movslq	20(%r15,%rcx,4), %r9
	vpinsrb	$10, (%r9,%rsi), %xmm2, %xmm2
	movslq	24(%r12,%rcx,4), %rsi
	vpinsrb	$10, (%r9,%rax), %xmm3, %xmm3
	movslq	24(%r14,%rcx,4), %rax
	addq	%rdi, %rax
	vpinsrb	$12, (%rsi,%rax), %xmm0, %xmm0
	movslq	24(%rbx,%rcx,4), %r9
	addq	%rdi, %r9
	vpinsrb	$12, (%rsi,%r9), %xmm1, %xmm1
	movslq	24(%r15,%rcx,4), %rsi
	vpinsrb	$12, (%rsi,%r9), %xmm2, %xmm2
	movslq	28(%r12,%rcx,4), %r9
	vpinsrb	$12, (%rsi,%rax), %xmm3, %xmm3
	movslq	28(%r14,%rcx,4), %rax
	addq	%rdi, %rax
	vpinsrb	$14, (%r9,%rax), %xmm0, %xmm0
	movslq	28(%rbx,%rcx,4), %rsi
	addq	%rdi, %rsi
	vpinsrb	$14, (%r9,%rsi), %xmm1, %xmm1
	movslq	28(%r15,%rcx,4), %r9
	vpinsrb	$14, (%r9,%rsi), %xmm2, %xmm2
	vpinsrb	$14, (%r9,%rax), %xmm3, %xmm3
	vpaddw	%xmm0, %xmm1, %xmm0
	vpaddw	%xmm3, %xmm2, %xmm1
	vpaddw	%xmm1, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rdx,%rcx,2)
	addq	$8, %rcx
	cmpq	%rcx, %r8
	jne	.LBB0_27
	cmpl	%ebp, %r8d
	je	.LBB0_30
	.p2align	4
.LBB0_29:
	movslq	(%r12,%r8,4), %rax
	movslq	(%r15,%r8,4), %rcx
	movslq	(%r14,%r8,4), %rsi
	movslq	(%rbx,%r8,4), %r9
	addq	%rdi, %rsi
	movzbl	(%rax,%rsi), %r10d
	addq	%rdi, %r9
	movzbl	(%rax,%r9), %eax
	addl	%r10d, %eax
	movzbl	(%rcx,%r9), %r9d
	movzbl	(%rcx,%rsi), %ecx
	addl	%r9d, %ecx
	addl	%eax, %ecx
	movw	%cx, (%rdx,%r8,2)
	incq	%r8
	cmpq	%r8, %rbp
	jne	.LBB0_29
.LBB0_30:
	movq	72(%rsp), %r8
	movq	-48(%rsp), %rcx
	imull	-72(%rsp), %ecx
	movl	-64(%rsp), %eax
	addl	%ecx, %eax
	movl	%eax, %r9d
	movl	-60(%rsp), %eax
	cmpl	$8, %eax
	jae	.LBB0_32
	xorl	%ecx, %ecx
	movl	-68(%rsp), %ebx
	jmp	.LBB0_41
.LBB0_32:
	cmpl	$64, %eax
	movl	-68(%rsp), %ebx
	jae	.LBB0_34
	xorl	%ecx, %ecx
	jmp	.LBB0_38
.LBB0_34:
	movl	%ebp, %ecx
	andl	$1984, %ecx
	vmovd	%ebx, %xmm0
	vpbroadcastw	%xmm0, %ymm0
	leaq	(%r9,%rdi), %rax
	addq	$48, %rax
	xorl	%esi, %esi
	vpcmpeqd	%ymm1, %ymm1, %ymm1
	vpbroadcastw	.LCPI0_6(%rip), %ymm2
	.p2align	4
.LBB0_35:
	vmovdqu	-48(%rax,%rsi), %xmm3
	vmovdqu	-32(%rax,%rsi), %xmm4
	vmovdqu	-16(%rax,%rsi), %xmm5
	vmovdqu	(%rax,%rsi), %xmm6
	vmovdqu	(%rdx,%rsi,2), %ymm7
	vmovdqu	32(%rdx,%rsi,2), %ymm8
	vmovdqu	64(%rdx,%rsi,2), %ymm11
	vmovdqu	96(%rdx,%rsi,2), %ymm12
	vpsrlw	$2, %ymm7, %ymm10
	vpsrlw	$2, %ymm8, %ymm9
	vpsrlw	$2, %ymm11, %ymm8
	vpsrlw	$2, %ymm12, %ymm7
	vpmovzxbw	%xmm3, %ymm11
	vpmovzxbw	%xmm4, %ymm12
	vpmovzxbw	%xmm5, %ymm13
	vpmovzxbw	%xmm6, %ymm14
	vpminuw	%ymm10, %ymm11, %ymm15
	vpmaxuw	%ymm10, %ymm11, %ymm11
	vpsubw	%ymm15, %ymm11, %ymm11
	vpminuw	%ymm9, %ymm12, %ymm15
	vpmaxuw	%ymm9, %ymm12, %ymm12
	vpsubw	%ymm15, %ymm12, %ymm12
	vpminuw	%ymm8, %ymm13, %ymm15
	vpmaxuw	%ymm8, %ymm13, %ymm13
	vpsubw	%ymm15, %ymm13, %ymm13
	vpminuw	%ymm7, %ymm14, %ymm15
	vpmaxuw	%ymm7, %ymm14, %ymm14
	vpsubw	%ymm15, %ymm14, %ymm14
	vpmaxuw	%ymm0, %ymm11, %ymm15
	vpcmpeqw	%ymm15, %ymm11, %ymm11
	vpxor	%ymm1, %ymm11, %ymm11
	vextracti128	$1, %ymm11, %xmm15
	vpacksswb	%xmm15, %xmm11, %xmm11
	vpmaxuw	%ymm0, %ymm12, %ymm15
	vpcmpeqw	%ymm15, %ymm12, %ymm12
	vpxor	%ymm1, %ymm12, %ymm12
	vextracti128	$1, %ymm12, %xmm15
	vpacksswb	%xmm15, %xmm12, %xmm12
	vpmaxuw	%ymm0, %ymm13, %ymm15
	vpcmpeqw	%ymm15, %ymm13, %ymm13
	vpxor	%ymm1, %ymm13, %ymm13
	vextracti128	$1, %ymm13, %xmm15
	vpacksswb	%xmm15, %xmm13, %xmm13
	vpmaxuw	%ymm0, %ymm14, %ymm15
	vpcmpeqw	%ymm15, %ymm14, %ymm14
	vpxor	%ymm1, %ymm14, %ymm14
	vextracti128	$1, %ymm14, %xmm15
	vpacksswb	%xmm15, %xmm14, %xmm14
	vpand	%ymm2, %ymm10, %ymm10
	vextracti128	$1, %ymm10, %xmm15
	vpackuswb	%xmm15, %xmm10, %xmm10
	vpand	%ymm2, %ymm9, %ymm9
	vextracti128	$1, %ymm9, %xmm15
	vpackuswb	%xmm15, %xmm9, %xmm9
	vpand	%ymm2, %ymm8, %ymm8
	vextracti128	$1, %ymm8, %xmm15
	vpackuswb	%xmm15, %xmm8, %xmm8
	vpand	%ymm2, %ymm7, %ymm7
	vextracti128	$1, %ymm7, %xmm15
	vpackuswb	%xmm15, %xmm7, %xmm7
	vpblendvb	%xmm11, %xmm10, %xmm3, %xmm3
	vpblendvb	%xmm12, %xmm9, %xmm4, %xmm4
	vpblendvb	%xmm13, %xmm8, %xmm5, %xmm5
	vpblendvb	%xmm14, %xmm7, %xmm6, %xmm6
	vmovdqu	%xmm3, (%r8,%rsi)
	vmovdqu	%xmm4, 16(%r8,%rsi)
	vmovdqu	%xmm5, 32(%r8,%rsi)
	vmovdqu	%xmm6, 48(%r8,%rsi)
	addq	$64, %rsi
	cmpq	%rsi, %rcx
	jne	.LBB0_35
	cmpl	%ebp, %ecx
	je	.LBB0_45
	testb	$56, %bpl
	je	.LBB0_41
.LBB0_38:
	movq	%rcx, %rax
	movl	%ebp, %ecx
	andl	$2040, %ecx
	vmovd	%ebx, %xmm0
	vpbroadcastw	%xmm0, %xmm0
	leaq	(%rdi,%r9), %rsi
	vmovq	.LCPI0_7(%rip), %xmm1
	.p2align	4
.LBB0_39:
	vmovq	(%rsi,%rax), %xmm2
	vmovdqu	(%rdx,%rax,2), %xmm3
	vpsrlw	$2, %xmm3, %xmm3
	vpmovzxbw	%xmm2, %xmm4
	vpminuw	%xmm3, %xmm4, %xmm5
	vpmaxuw	%xmm3, %xmm4, %xmm4
	vpsubw	%xmm5, %xmm4, %xmm4
	vpmaxuw	%xmm0, %xmm4, %xmm5
	vpcmpeqw	%xmm5, %xmm4, %xmm4
	vpacksswb	%xmm4, %xmm4, %xmm4
	vpshufb	%xmm1, %xmm3, %xmm3
	vpblendvb	%xmm4, %xmm2, %xmm3, %xmm2
	vmovq	%xmm2, (%r8,%rax)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_39
	cmpl	%ebp, %ecx
	jne	.LBB0_41
.LBB0_45:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.LBB0_41:
	addq	%r9, %rdi
	jmp	.LBB0_42
	.p2align	4
.LBB0_44:
	movb	%al, (%r8,%rcx)
	incq	%rcx
	cmpq	%rcx, %rbp
	je	.LBB0_45
.LBB0_42:
	movzbl	(%rdi,%rcx), %esi
	movzwl	(%rdx,%rcx,2), %eax
	shrl	$2, %eax
	movzwl	%si, %r9d
	movl	%r9d, %r10d
	subl	%eax, %r10d
	movl	%eax, %r11d
	subl	%r9d, %r11d
	cmovbl	%r10d, %r11d
	cmpw	%bx, %r11w
	jb	.LBB0_44
	movl	%esi, %eax
	jmp	.LBB0_44
.Lfunc_end0:
	.size	ouro_deband8_avx2, .Lfunc_end0-ouro_deband8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
