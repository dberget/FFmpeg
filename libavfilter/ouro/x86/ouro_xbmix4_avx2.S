/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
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
.LCPI0_6:
	.quad	4
	.quad	5
	.quad	6
	.quad	7
.LCPI0_7:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.zero	16,7
.LCPI0_2:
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
.LCPI0_3:
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_4:
	.byte	0
	.byte	2
	.byte	4
	.byte	6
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
.LCPI0_5:
	.byte	7
	.byte	7
	.byte	7
	.byte	7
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
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_13:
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
.LCPI0_14:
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
.LCPI0_15:
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_16:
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
.LCPI0_18:
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_26:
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
.LCPI0_27:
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
.LCPI0_29:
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
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_9:
	.long	8355711
.LCPI0_11:
	.byte	0
	.byte	255
	.byte	0
	.byte	0
.LCPI0_12:
	.long	8947776
.LCPI0_17:
	.long	8815616
.LCPI0_19:
	.long	14
.LCPI0_20:
	.long	8938496
.LCPI0_21:
	.long	6316032
.LCPI0_22:
	.long	6
.LCPI0_23:
	.long	2105344
.LCPI0_24:
	.long	139264
.LCPI0_25:
	.long	393216
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_10:
	.byte	255
	.byte	0
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_28:
	.quad	8
	.text
	.globl	ouro_xbmix4_avx2
	.p2align	4
	.type	ouro_xbmix4_avx2,@function
ouro_xbmix4_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$392, %rsp
	movq	%rsi, -96(%rsp)
	cmpq	$32, %rsi
	jae	.LBB0_1
.LBB0_6:
	addq	$392, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.LBB0_1:
	movq	528(%rsp), %r10
	shrq	$5, -96(%rsp)
	xorl	%ecx, %ecx
	vmovq	.LCPI0_8(%rip), %xmm3
	vpbroadcastd	.LCPI0_9(%rip), %ymm7
	vpbroadcastw	.LCPI0_10(%rip), %ymm9
	vpbroadcastd	.LCPI0_11(%rip), %ymm10
	vpbroadcastd	.LCPI0_12(%rip), %ymm6
	vmovd	.LCPI0_29(%rip), %xmm8
	vmovdqa	.LCPI0_15(%rip), %xmm14
	vmovdqa	.LCPI0_16(%rip), %xmm13
	movq	%r8, -48(%rsp)
	vmovdqu	%ymm7, -32(%rsp)
	vmovdqu	%ymm9, -128(%rsp)
	vmovdqu	%ymm6, 96(%rsp)
	movq	%rdx, -56(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_5:
	movq	-88(%rsp), %rcx
	incq	%rcx
	cmpq	-96(%rsp), %rcx
	je	.LBB0_6
.LBB0_2:
	movq	%rcx, -88(%rsp)
	shlq	$6, %rcx
	vpbroadcastw	.LCPI0_10(%rip), %ymm0
	vpand	(%r10,%rcx), %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpand	.LCPI0_1(%rip), %xmm0, %xmm0
	vmovdqu	32(%r10,%rcx), %xmm1
	vpshufb	.LCPI0_2(%rip), %xmm1, %xmm1
	vpand	.LCPI0_3(%rip), %xmm1, %xmm1
	vmovq	48(%r10,%rcx), %xmm2
	vpshufb	.LCPI0_4(%rip), %xmm2, %xmm2
	vpand	.LCPI0_5(%rip), %xmm2, %xmm2
	movzbl	56(%r10,%rcx), %r9d
	andb	$7, %r9b
	movzbl	58(%r10,%rcx), %esi
	andb	$7, %sil
	movzbl	60(%r10,%rcx), %eax
	andb	$7, %al
	addb	%sil, %al
	addb	%r9b, %al
	vpaddb	%xmm1, %xmm0, %xmm1
	vpblendd	$12, %xmm0, %xmm1, %xmm4
	vpaddb	%xmm2, %xmm1, %xmm1
	vpblendd	$1, %xmm1, %xmm4, %xmm1
	vpshufd	$238, %xmm0, %xmm0
	vpaddb	%xmm0, %xmm1, %xmm0
	vpshufd	$85, %xmm0, %xmm1
	vpaddb	%xmm1, %xmm0, %xmm0
	vpsrld	$16, %xmm0, %xmm1
	vpaddb	%xmm1, %xmm0, %xmm0
	vpsrlw	$8, %xmm0, %xmm1
	vpaddb	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %esi
	addb	%al, %sil
	movzbl	62(%r10,%rcx), %ecx
	andb	$7, %cl
	orb	%sil, %cl
	movq	560(%rsp), %r8
	movq	544(%rsp), %rsi
	je	.LBB0_5
	movq	-88(%rsp), %rcx
	shlq	$5, %rcx
	vmovq	%rcx, %xmm0
	vpbroadcastq	%xmm0, %ymm0
	vmovdqu	%ymm0, 128(%rsp)
	movl	$32, %eax
	vmovdqa	.LCPI0_7(%rip), %ymm2
	vmovaps	.LCPI0_6(%rip), %ymm0
	.p2align	4
.LBB0_4:
	vmovups	%ymm0, (%rsp)
	vmovdqu	%ymm2, 352(%rsp)
	movq	%rax, -40(%rsp)
	vmovdqu	128(%rsp), %ymm1
	vpaddq	(%rsp), %ymm1, %ymm0
	vpaddq	%ymm1, %ymm2, %ymm1
	vmovq	%xmm1, %rbp
	vpextrq	$1, %xmm1, %rcx
	vextracti128	$1, %ymm1, %xmm1
	vpextrq	$1, %xmm0, %r10
	vmovq	%xmm1, %r15
	movq	%rdi, %rdx
	vmovq	%xmm0, %r9
	vextracti128	$1, %ymm0, %xmm0
	vpextrq	$1, %xmm1, %rdi
	movq	%rdi, -80(%rsp)
	movq	528(%rsp), %rax
	movzwl	(%rax,%rbp,2), %r12d
	movl	%r12d, 64(%rsp)
	movzwl	(%rax,%rcx,2), %r14d
	movl	%r14d, 32(%rsp)
	movzwl	(%rax,%r15,2), %r11d
	movzwl	(%rax,%rdi,2), %ebx
	cmpw	$8, %r12w
	movq	%r8, %rax
	cmovaeq	%rsi, %rax
	cmpw	$8, %r14w
	movq	%r8, %rdi
	cmovaeq	%rsi, %rdi
	movq	%rsi, %r14
	movq	528(%rsp), %rsi
	movzwl	(%rsi,%r9,2), %r13d
	vmovd	(%rax,%rbp,4), %xmm1
	movq	%r8, %rax
	cmpw	$8, %r11w
	cmovaeq	%r14, %rax
	vpinsrd	$1, (%rdi,%rcx,4), %xmm1, %xmm1
	cmpw	$8, %bx
	movq	%r8, %rcx
	cmovaeq	%r14, %rcx
	cmpw	$8, %r13w
	movq	%r8, %rdi
	cmovaeq	%r14, %rdi
	vmovd	(%rdi,%r9,4), %xmm2
	movq	%rdx, %rdi
	movq	-56(%rsp), %r12
	vpextrq	$1, %xmm0, %r9
	movq	528(%rsp), %rdx
	movzwl	(%rdx,%r10,2), %esi
	vpinsrd	$2, (%rax,%r15,4), %xmm1, %xmm1
	movq	%r8, %rax
	cmpw	$8, %si
	cmovaeq	%r14, %rax
	vpinsrd	$1, (%rax,%r10,4), %xmm2, %xmm2
	vmovq	%xmm0, %rax
	movzwl	(%rdx,%rax,2), %edx
	movq	%r8, %r15
	cmpw	$8, %dx
	cmovaeq	%r14, %r15
	vpinsrd	$2, (%r15,%rax,4), %xmm2, %xmm0
	movq	528(%rsp), %rax
	movzwl	(%rax,%r9,2), %eax
	movq	%r8, %r15
	cmpw	$8, %ax
	cmovaeq	%r14, %r15
	vpinsrd	$3, (%r15,%r9,4), %xmm0, %xmm0
	movq	-80(%rsp), %r9
	vpinsrd	$3, (%rcx,%r9,4), %xmm1, %xmm1
	vmovd	64(%rsp), %xmm2
	vpinsrb	$1, 32(%rsp), %xmm2, %xmm2
	vpinsrb	$2, %r11d, %xmm2, %xmm2
	movq	464(%rsp), %r11
	movq	480(%rsp), %r10
	movq	496(%rsp), %r9
	movq	512(%rsp), %rcx
	vpinsrb	$3, %ebx, %xmm2, %xmm2
	movq	448(%rsp), %rbx
	vpinsrb	$4, %r13d, %xmm2, %xmm2
	vpinsrb	$5, %esi, %xmm2, %xmm2
	movq	%r14, %rsi
	vpinsrb	$6, %edx, %xmm2, %xmm2
	vpinsrb	$7, %eax, %xmm2, %xmm2
	movq	-40(%rsp), %rax
	movq	-48(%rsp), %r14
	vpsllw	$2, %xmm2, %xmm2
	vpand	%xmm3, %xmm2, %xmm2
	vmovdqa	%xmm2, -80(%rsp)
	vinserti128	$1, %xmm0, %ymm1, %ymm5
	vpsrld	$1, %ymm5, %ymm0
	vpmovzxbd	%xmm2, %ymm3
	vpand	%ymm5, %ymm9, %ymm4
	vmovdqu	%ymm4, 192(%rsp)
	vpsrlvd	%ymm3, %ymm6, %ymm2
	vmovdqu	%ymm3, 160(%rsp)
	vextracti128	$1, %ymm2, %xmm1
	vpshufb	%xmm8, %xmm1, %xmm6
	vpand	%ymm7, %ymm0, %ymm1
	vpshufb	%xmm8, %xmm2, %xmm0
	vpunpckldq	%xmm6, %xmm0, %xmm0
	vmovdqu	(%rdi,%rbp,4), %ymm2
	vpand	.LCPI0_14(%rip), %xmm0, %xmm0
	vpsrld	$1, %ymm2, %ymm6
	vpand	-32(%rsp), %ymm6, %ymm7
	vmovdqu	(%r12,%rbp,4), %ymm6
	vpaddd	%ymm1, %ymm7, %ymm7
	vpbroadcastd	.LCPI0_17(%rip), %ymm8
	vpsrlvd	%ymm3, %ymm8, %ymm12
	vpcmpeqb	%xmm0, %xmm13, %xmm8
	vextracti128	$1, %ymm12, %xmm9
	vpshufb	.LCPI0_13(%rip), %xmm9, %xmm9
	vpshufb	.LCPI0_13(%rip), %xmm12, %xmm13
	vpmovsxbd	%xmm8, %ymm8
	vpunpckldq	%xmm9, %xmm13, %xmm9
	vpand	.LCPI0_18(%rip), %xmm9, %xmm13
	vpcmpeqb	%xmm14, %xmm13, %xmm9
	vpmovsxbw	%xmm9, %xmm14
	vpcmpeqb	.LCPI0_16(%rip), %xmm13, %xmm9
	vpmovsxbw	%xmm9, %xmm15
	vblendvps	%ymm8, %ymm7, %ymm2, %ymm7
	vpxor	%xmm2, %xmm2, %xmm2
	vpcmpeqb	%xmm2, %xmm13, %xmm8
	vpmovsxbw	%xmm8, %xmm2
	vpand	%ymm6, %ymm10, %ymm13
	vpor	%xmm15, %xmm14, %xmm14
	vmovdqa	%ymm10, %ymm11
	vpand	-128(%rsp), %ymm6, %ymm10
	vpbroadcastd	.LCPI0_19(%rip), %ymm3
	vmovdqu	%ymm3, 32(%rsp)
	vpor	%xmm2, %xmm14, %xmm2
	vpsubd	%ymm10, %ymm4, %ymm14
	vpand	%ymm3, %ymm12, %ymm3
	vpmulld	%ymm3, %ymm14, %ymm14
	vpand	%ymm5, %ymm11, %ymm12
	vpsubd	%ymm13, %ymm12, %ymm15
	vpmulld	%ymm3, %ymm15, %ymm3
	vpsrld	$3, %ymm14, %ymm14
	vpaddd	%ymm10, %ymm14, %ymm10
	vpsrld	$1, %ymm6, %ymm14
	vpand	-32(%rsp), %ymm14, %ymm14
	vpaddd	%ymm1, %ymm14, %ymm14
	vpmovsxbd	%xmm9, %ymm9
	vblendvps	%ymm9, %ymm14, %ymm5, %ymm9
	vpcmpeqb	.LCPI0_15(%rip), %xmm0, %xmm15
	vpsrld	$3, %ymm3, %ymm0
	vpaddd	%ymm0, %ymm13, %ymm0
	vpmovsxwd	%xmm2, %ymm3
	vpand	-128(%rsp), %ymm10, %ymm10
	vpand	%ymm0, %ymm11, %ymm0
	vpor	%ymm0, %ymm10, %ymm10
	vmovdqu	(%r14,%rbp,4), %ymm14
	vmovdqu	%ymm14, 256(%rsp)
	vblendvps	%ymm3, %ymm9, %ymm10, %ymm10
	vpbroadcastd	.LCPI0_20(%rip), %ymm3
	vmovdqu	160(%rsp), %ymm4
	vpsrlvd	%ymm4, %ymm3, %ymm13
	vpmovsxbd	%xmm15, %ymm3
	vextracti128	$1, %ymm13, %xmm9
	vpshufb	.LCPI0_13(%rip), %xmm9, %xmm9
	vblendvps	%ymm3, %ymm5, %ymm7, %ymm0
	vmovups	%ymm0, 64(%rsp)
	vpshufb	.LCPI0_13(%rip), %xmm13, %xmm3
	vpunpckldq	%xmm9, %xmm3, %xmm3
	vpsrld	$1, %ymm14, %ymm7
	vpand	-32(%rsp), %ymm7, %ymm7
	vpaddd	%ymm1, %ymm7, %ymm1
	vpcmpeqd	%xmm7, %xmm7, %xmm7
	vpxor	%xmm7, %xmm2, %xmm7
	vpand	.LCPI0_18(%rip), %xmm3, %xmm9
	vpor	%xmm7, %xmm2, %xmm2
	vpcmpeqb	.LCPI0_16(%rip), %xmm9, %xmm7
	vpmovzxbw	%xmm7, %xmm3
	vpand	%xmm3, %xmm2, %xmm3
	vpmovzxwd	%xmm3, %ymm3
	vpslld	$31, %ymm3, %ymm3
	vblendvps	%ymm3, %ymm1, %ymm5, %ymm0
	vmovups	%ymm0, 224(%rsp)
	vpmovsxbd	%xmm8, %ymm1
	vpbroadcastd	.LCPI0_21(%rip), %ymm3
	vblendvps	%ymm1, %ymm6, %ymm10, %ymm0
	vmovups	%ymm0, 320(%rsp)
	vpsrlvd	%ymm4, %ymm3, %ymm3
	vpbroadcastd	.LCPI0_22(%rip), %ymm1
	vpand	%ymm1, %ymm3, %ymm3
	vxorps	%xmm0, %xmm0, %xmm0
	vpcmpgtd	%ymm0, %ymm3, %ymm5
	vextracti128	$1, %ymm5, %xmm6
	vpackssdw	%xmm6, %xmm5, %xmm5
	vmovdqu	(%rbx,%rbp,4), %ymm6
	vpand	-128(%rsp), %ymm6, %ymm8
	vmovdqu	192(%rsp), %ymm0
	vpsubd	%ymm8, %ymm0, %ymm10
	vpmulld	%ymm3, %ymm10, %ymm10
	vpand	%ymm6, %ymm11, %ymm14
	vpsubd	%ymm14, %ymm12, %ymm15
	vpmulld	%ymm3, %ymm15, %ymm3
	vpsrld	$3, %ymm10, %ymm10
	vpaddd	%ymm8, %ymm10, %ymm8
	vpsrld	$3, %ymm3, %ymm3
	vpaddd	%ymm3, %ymm14, %ymm3
	vpand	-128(%rsp), %ymm8, %ymm8
	vpand	%ymm3, %ymm11, %ymm3
	vpor	%ymm3, %ymm8, %ymm3
	vpand	%xmm5, %xmm2, %xmm5
	vpmovzxwd	%xmm5, %ymm5
	vpslld	$31, %ymm5, %ymm5
	vblendvps	%ymm5, %ymm3, %ymm6, %ymm3
	vmovups	%ymm3, 288(%rsp)
	vpbroadcastd	.LCPI0_23(%rip), %ymm3
	vpsrlvd	%ymm4, %ymm3, %ymm3
	vpslld	$30, %ymm3, %ymm3
	vpsrad	$31, %ymm3, %ymm3
	vextracti128	$1, %ymm3, %xmm6
	vpackssdw	%xmm6, %xmm3, %xmm3
	vmovdqu	(%r11,%rbp,4), %ymm6
	vpand	-128(%rsp), %ymm6, %ymm8
	vpsubd	%ymm8, %ymm0, %ymm10
	vpsrld	$2, %ymm10, %ymm10
	vpaddd	%ymm8, %ymm10, %ymm8
	vpand	%ymm6, %ymm11, %ymm10
	vpsubd	%ymm10, %ymm12, %ymm14
	vpsrld	$2, %ymm14, %ymm14
	vpaddd	%ymm10, %ymm14, %ymm10
	vpand	-128(%rsp), %ymm8, %ymm8
	vpand	%ymm11, %ymm10, %ymm10
	vpor	%ymm10, %ymm8, %ymm8
	vpand	%xmm3, %xmm2, %xmm3
	vpmovzxwd	%xmm3, %ymm3
	vpslld	$31, %ymm3, %ymm3
	vblendvps	%ymm3, %ymm8, %ymm6, %ymm8
	vpbroadcastd	.LCPI0_24(%rip), %ymm3
	vpsrlvd	%ymm4, %ymm3, %ymm3
	vpslld	$30, %ymm3, %ymm3
	vpsrad	$31, %ymm3, %ymm3
	vextracti128	$1, %ymm3, %xmm6
	vpackssdw	%xmm6, %xmm3, %xmm3
	vmovdqu	(%r10,%rbp,4), %ymm6
	vpand	-128(%rsp), %ymm6, %ymm10
	vpsubd	%ymm10, %ymm0, %ymm14
	vpsrld	$2, %ymm14, %ymm14
	vpaddd	%ymm10, %ymm14, %ymm10
	vpand	%ymm6, %ymm11, %ymm14
	vpsubd	%ymm14, %ymm12, %ymm15
	vpsrld	$2, %ymm15, %ymm15
	vpaddd	%ymm14, %ymm15, %ymm14
	vpand	-128(%rsp), %ymm10, %ymm10
	vpand	%ymm11, %ymm14, %ymm14
	vpor	%ymm14, %ymm10, %ymm10
	vpand	%xmm3, %xmm2, %xmm3
	vpmovzxwd	%xmm3, %ymm3
	vpslld	$31, %ymm3, %ymm3
	vblendvps	%ymm3, %ymm10, %ymm6, %ymm6
	vpcmpeqb	.LCPI0_15(%rip), %xmm9, %xmm3
	vpor	%xmm7, %xmm3, %xmm3
	vpand	32(%rsp), %ymm13, %ymm7
	vmovdqu	256(%rsp), %ymm5
	vpand	-128(%rsp), %ymm5, %ymm10
	vpsubd	%ymm10, %ymm0, %ymm13
	vpmulld	%ymm7, %ymm13, %ymm13
	vpsrld	$3, %ymm13, %ymm13
	vpaddd	%ymm10, %ymm13, %ymm10
	vpand	%ymm5, %ymm11, %ymm13
	vpsubd	%ymm13, %ymm12, %ymm14
	vpmulld	%ymm7, %ymm14, %ymm7
	vpsrld	$3, %ymm7, %ymm7
	vpaddd	%ymm7, %ymm13, %ymm7
	vpand	-128(%rsp), %ymm10, %ymm10
	vpand	%ymm7, %ymm11, %ymm7
	vpor	%ymm7, %ymm10, %ymm10
	vpxor	%xmm7, %xmm7, %xmm7
	vpcmpeqb	%xmm7, %xmm9, %xmm7
	vpor	%xmm7, %xmm3, %xmm3
	vpmovzxbw	%xmm3, %xmm3
	vpand	%xmm3, %xmm2, %xmm3
	vpandn	%xmm2, %xmm3, %xmm3
	vpmovzxwd	%xmm3, %ymm3
	vpslld	$31, %ymm3, %ymm3
	vmovups	224(%rsp), %ymm9
	vblendvps	%ymm3, %ymm10, %ymm9, %ymm9
	vmovdqu	(%r9,%rbp,4), %ymm3
	vpbroadcastd	.LCPI0_25(%rip), %ymm10
	vpsrlvd	%ymm4, %ymm10, %ymm4
	vpand	%ymm1, %ymm4, %ymm1
	vpxor	%xmm4, %xmm4, %xmm4
	vpcmpgtd	%ymm4, %ymm1, %ymm4
	vextracti128	$1, %ymm4, %xmm10
	vpackssdw	%xmm10, %xmm4, %xmm4
	vpand	-128(%rsp), %ymm3, %ymm10
	vpsubd	%ymm10, %ymm0, %ymm13
	vpmulld	%ymm1, %ymm13, %ymm13
	vpand	%ymm3, %ymm11, %ymm14
	vpsubd	%ymm14, %ymm12, %ymm15
	vpmulld	%ymm1, %ymm15, %ymm1
	vpsrld	$3, %ymm13, %ymm13
	vpaddd	%ymm10, %ymm13, %ymm10
	vmovdqa	.LCPI0_16(%rip), %xmm13
	vpsrld	$3, %ymm1, %ymm1
	vpaddd	%ymm1, %ymm14, %ymm1
	vmovdqa	.LCPI0_15(%rip), %xmm14
	vpand	-128(%rsp), %ymm10, %ymm10
	vpand	%ymm1, %ymm11, %ymm1
	vpor	%ymm1, %ymm10, %ymm1
	vmovdqa	%ymm11, %ymm10
	vpand	%xmm4, %xmm2, %xmm4
	vpmovzxwd	%xmm4, %ymm4
	vpslld	$31, %ymm4, %ymm4
	vblendvps	%ymm4, %ymm1, %ymm3, %ymm1
	vpmovsxbw	%xmm7, %xmm3
	vpand	%xmm3, %xmm2, %xmm3
	vpmovzxwd	%xmm3, %ymm3
	vpslld	$31, %ymm3, %ymm3
	vblendvps	%ymm3, %ymm5, %ymm9, %ymm15
	vmovdqu	(%rcx,%rbp,4), %ymm3
	vpand	-128(%rsp), %ymm3, %ymm4
	vpsubd	%ymm4, %ymm0, %ymm7
	vpsrld	$2, %ymm7, %ymm7
	vpaddd	%ymm4, %ymm7, %ymm4
	vpand	%ymm3, %ymm11, %ymm7
	vpsubd	%ymm7, %ymm12, %ymm9
	vmovdqa	.LCPI0_26(%rip), %xmm12
	vpsrld	$2, %ymm9, %ymm9
	vpaddd	%ymm7, %ymm9, %ymm7
	vmovdqa	-80(%rsp), %xmm11
	vpcmpeqb	%xmm12, %xmm11, %xmm9
	vmovdqa	.LCPI0_27(%rip), %xmm12
	vpmovzxbw	%xmm9, %xmm9
	vpand	%xmm2, %xmm9, %xmm2
	vmovdqu	-128(%rsp), %ymm9
	vpand	%ymm4, %ymm9, %ymm4
	vpand	%ymm7, %ymm10, %ymm7
	vpor	%ymm7, %ymm4, %ymm4
	vmovdqu	-32(%rsp), %ymm7
	vpmovzxwd	%xmm2, %ymm2
	vpslld	$31, %ymm2, %ymm2
	vblendvps	%ymm2, %ymm4, %ymm3, %ymm2
	vmovups	64(%rsp), %ymm0
	vmovups	%ymm0, (%rdi,%rbp,4)
	vmovups	320(%rsp), %ymm0
	vmovups	%ymm0, (%r12,%rbp,4)
	vpcmpeqb	%xmm12, %xmm11, %xmm3
	vpmovsxbd	%xmm3, %ymm3
	vmovups	288(%rsp), %ymm0
	vmovups	%ymm0, (%rbx,%rbp,4)
	vblendvps	%ymm3, %ymm0, %ymm1, %ymm1
	vblendvps	%ymm3, %ymm8, %ymm6, %ymm4
	vmovdqu	96(%rsp), %ymm6
	vblendvps	%ymm3, %ymm8, %ymm2, %ymm2
	vmovq	.LCPI0_8(%rip), %xmm3
	vmovups	%ymm8, (%r11,%rbp,4)
	vmovd	.LCPI0_29(%rip), %xmm8
	vmovups	%ymm15, (%r14,%rbp,4)
	vmovups	%ymm4, (%r10,%rbp,4)
	movq	528(%rsp), %r10
	vmovups	%ymm1, (%r9,%rbp,4)
	vpbroadcastq	.LCPI0_28(%rip), %ymm0
	vmovups	%ymm2, (%rcx,%rbp,4)
	vmovdqu	352(%rsp), %ymm2
	vpaddq	%ymm0, %ymm2, %ymm2
	vmovdqu	(%rsp), %ymm1
	vpaddq	%ymm0, %ymm1, %ymm1
	vmovdqu	%ymm1, (%rsp)
	vmovdqu	(%rsp), %ymm0
	addq	$-8, %rax
	jne	.LBB0_4
	jmp	.LBB0_5
.Lfunc_end0:
	.size	ouro_xbmix4_avx2, .Lfunc_end0-ouro_xbmix4_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
