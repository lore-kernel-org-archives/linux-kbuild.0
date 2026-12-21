Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797893905;
	b=t8DqkGl7WBHpz1xs/wy6mL/meLJNrfvatQ6u2v5EdUhZODb3Lz69hhWwANaWEX+eJ47j
	 kk5QaNncXjsiX9CFGVarbUrNfk+0W4AZRLCzKP+fVgS0E8nH5dIP9RyxMQWojAotvPLHs
	 x2zX+5l7X/qyxjPZ9B4Fo28Y0zerFcb0bXMrN4ImtbQ0xIf6zOW5jIlVjtzTXJ1YJwmNk
	 p58nX2pTlib3Tc3cU+/8zYPAwpdLtzAwxOLm1CK2z0TK5wfzTXMHXSdsp3SG+xTzJFOug
	 8xGWPtbFxnQ1SFwhmp7zlpdFOxeRaTix2SO3gB5PyEQBdD4zZIEB7IZhpBjMN9v0nMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qfid4enDhIel2gf6kySZoI9KkA19B8fXkOZ0Wvvh0Zc=;
	b=4uIA4i0isOWGCSaLE7PAbUQuyK3D+BlvsXG1HbtuPUX5mTvTSzQoU51KmimBjzYVlTjg
	 ZnxRcoErLsLo3ftV73XD+SiieGmKbpTwnRUxgbAHRlFS4dPENJ+K+RA1x2+RuvA/jEZIw
	 p4/Bh7p+d/qqxFt/bKzzlw4j8x95rYGf80QPB6lpIv8O8cu9YavIZ/5D30lPqFuACU0Y3
	 GKm5nOOzApRjPNe9QT1ecmEnLbaezxe+HOPnbfbJOesqZGYQJNNehzx2Wrgd8UObzDC+U
	 IrkPLXOvCJgLKouwYbRABeqs2n1czrpJvcFBxIi+hBXycTp7oc91rfwLybj9wCOhlvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="E/rkevDx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901F0606A333
	for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 22:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901F0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E/rkevDx
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b961so341011c88.0
        for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 14:58:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797893904; cv=none;
        d=google.com; s=arc-20260327;
        b=efmfdws8iP6dfbw55o/TwsOBBnu+vC+yVE9txmGDZcKLRqjp/PX9inzNeXXKw8pYCT
         YVk1EROJqPNJOTXDB7beLMXHgvifZ0qd2GFBGZpZsrXABID3j6QPQRnFkWZh5VOhMInf
         kLWJCA4kTbBSegXSwepk1Gxkv1TVH+D34mOpMG0URrH8r815ZVIrIdJ1r/caGgS7A8aO
         R4BOe0sjKa2mtgTYfQcwJsNrTf2sv+PZ/kXaogk8bmEdGq4AEA1hKHOQ7YLhTdiXRCMj
         5Nm5R/DQMVat+sEL5t6t+j+mRxzmetRpR0XqIM/fTRNYFYah33rqXYvBl9jS/Rk3tVzg
         ZZtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qfid4enDhIel2gf6kySZoI9KkA19B8fXkOZ0Wvvh0Zc=;
        fh=xJUFWSS5wDiUgZk4PmcqEDwv2SjJIBieiwpNId9txIk=;
        b=SHUIz3Yt0gcNK/2aqBU3Mma9Tq1hnb0uX2kjWfyhw0oJTWArbhGg4WKA6DiILotGy3
         1lRVDenSRM6ExyGI7sCleQomy1km3NrW7E/DNqlB9rL6P+LgRGa4bxPPohBKKxNFZKvg
         0cTyrCye6DdSpkqj4uMKZj7RyMuikHa4d74TANf+FGnBpPgR+YKdk3l60zBK1nrYQyKx
         iV8L3yoqovXvlUn7l5ks7jV4KpVXGqqQ+Oeg19377hmAxTiWBvBnQf3y7nzXYy4PZQWi
         P9+TXht+vSpFcxDoV388p5PCJ58ZMgc8wuYVX16CYGTp/aD33x9C03Hg9rjQnNta+Rrz
         2/YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797893904; x=1798498704; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfid4enDhIel2gf6kySZoI9KkA19B8fXkOZ0Wvvh0Zc=;
        b=E/rkevDxE8MikJMu0Hc3VB76hTQNS7cdUjemHvYw1GurNx7xyzGq0UoG1ZV4W/IF91
         aUr5o+fU1VLoTredGGfaY4mCCK68Hwle3bc9bJjuIvESpl4RONbhEZ1/tzOB1KhG8my/
         22H97aDpWp+y1LfxPKkLgj4cXFajk08lA0ZAOV7GwguBZJrVtuXRWmlo/D6T9yLp0DU9
         RmNs9Tl/rmmDGFHWTVACOB/7zT4WJTQLw1qondzjnsK6iOum6VHXooqiNlOeL+oFC6xP
         gdHLHZsg3DX2AzmrND27qldblLPpmnkshI940VXgZfZbHfmX3Ix36FVF6sqeusnC3YVX
         8JAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893904; x=1798498704;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qfid4enDhIel2gf6kySZoI9KkA19B8fXkOZ0Wvvh0Zc=;
        b=JEsXY1IaVXg2VZQ5ITO+bzb6r6YbmCF2Z0pnpLgldQF+rB1vHHlZkFvqCSseG0bQH4
         PE1a2Y6Y+Lm/9dU3y3jPJPL6uy1gWifJJGpqV/jpaJpkfeSyAGDG7ZBE2rieqvYFyB/V
         61k/nwv2G1b+EsNvHlRO1TUj3VuD/p0DLctSLuHv3rgTVZhUEhUZwnwCEDafUCacGOFQ
         ZUkGeNIw26csyxdPSaqZybQBoKZ4XLryYjDT8eHO7oUzJpYehEXuoJ4PZ22eOk0ud83+
         XdN6PQS0gKf0CnIwkfWpwh6gIAUZq9uwXJ/UsjU61qOAlKVQRScVSfFm17Pj5V9NlzkU
         HZlA==
X-Forwarded-Encrypted: i=1; AL+hErGwpX97pf9POFZplb90vcYnn4GrPkXuFZWu146CiYI3BPVLJI0JNXUBWLL2xj7BhwWJCC9S/M+8dLOb5Mo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3Put5aet+gK2Nahtvjij7L6xtmf33QIYza+FX2IMppMWXNnZ+
	rzoM98PBMAOw/zzcJR9x5df0KP2SZ/zv1qPN5qRMycz0XCHnsdYtLBmHf6N1SlDU/pQgWe0yHeH
	2i5NlQJO02oVpodjpDI7yk4M/GhklSDUapMTyZAwJ
X-Gm-Gg: AZFdTZevHAvkE68pjm9Nr2a3dWyy1StvtoHk4tvrPpNEekfm1L7H+c+2k8zX9YJZo/C
	AaAJjc0nF6tYIBz2S0YJEoRnzFC5ViTnip6wGYlpd4CHsu8I2bI+X4ASG0p/3NY+lUM0/x+A2dH
	/BzOqAyxJAJMRr+uTt/2gL0ex/wM3c68YAeKcAVuzSIW/ZZrzeARt0r1FBxcUmfqFzrTljkIxYq
	DL5JA3RZwGa4+pi0S9tWAreOLtweFRyf5yXjF91jNIhnlWAokfFR7VYWdqFw2ZSniwVV2dOMtx8
	UhxfcY7n8Le/toJ4GkZzVmbCQv2onLVikrqgMrhf25DdMkoQ6DvEJTJKDlwkX3K3bVBsdwAEOSK
	UXK3ZU+mAUxOEG7UWyG08kntoUfRnYXYbvDfEX5THLKcfarImCgAWgEkA2LV6z665rHTx1HKZ1U
	2qGu5knN0frlOk
X-Received: by 2002:a05:701a:8147:20b0:1b5:a9e0:7f with SMTP id
 a92af1059eb24-1c9b741404amr74694c88.6.1797893902756; Mon, 21 Dec 2026
 14:58:22 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219013417.3965790-1-kees@kernel.org>
In-Reply-To: <20261219013417.3965790-1-kees@kernel.org>
From: Marco Elver <elver@google.com>
Date: Mon, 21 Dec 2026 23:57:43 +0100
X-Gm-Features: Aa3M54q-IuphTQfJbnkMqhu8UH0ik8ueq7FXpPGvxoMowp8-WY6J9SWNnvvqeGQ
Message-ID: <CANpmjNOcS=omd6WqhFJBMyWQ9qLP-EEGY5NogQmPwFw9RgVoaw@mail.gmail.com>
Subject: Re: [PATCH v2] ubsan: Allow individual sanitizers to trap
To: Kees Cook <kees@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nicolas Schier <nsc@kernel.org>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, 
	linux-hardening@vger.kernel.org, Mark Rutland <mark.rutland@arm.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, 
	linux-kbuild@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 19 Dec 2026 at 05:56, Kees Cook <kees@kernel.org> wrote:
>
> Enabling sanitizers for a given workload tends to be a progressive
> effort across each kind of misbehavior, and have different coverage
> properties. In particular, I'd like to have bounds checks trap without
> losing the warnings about shifts, but the only choices are to trap on
> shifts too, or not to enforce neither.
>
> Add UBSAN_BOUNDS_TRAP, UBSAN_SHIFT_TRAP, UBSAN_DIV_ZERO_TRAP,
> UBSAN_BOOL_TRAP, and UBSAN_ENUM_TRAP, which each make one sanitizer trap
> while the others keep warning:
>
>         # CONFIG_UBSAN_TRAP is not set
>         CONFIG_UBSAN_BOUNDS=y
>         CONFIG_UBSAN_BOUNDS_TRAP=y
>         CONFIG_UBSAN_SHIFT=y
>
> UBSAN_TRAP=y still means that everything traps, and hides the new
> options, as WERROR hides DRM_WERROR. Like UBSAN_TRAP, they are
> unavailable with COMPILE_TEST, so allmodconfig is built as before. They
> need -fsanitize-trap=, which means Clang, or GCC 13 or later.
>
> The other sanitizers get no such option: UBSAN_UNREACHABLE already
> panics, UBSAN_ALIGNMENT is deliberately kept from trapping, and
> UBSAN_INTEGER_WRAP is still marked BROKEN.
>
> Have the new options and UBSAN_TRAP select a hidden UBSAN_ANY_TRAP,
> which enables the decoding of Clang's traps on x86 and arm64. Enable the
> trap-only UBSAN_LOCAL_BOUNDS with UBSAN_BOUNDS_TRAP too, teach LKDTM
> about that option, and keep debug.config from trapping.
>
> Tested in QEMU on x86_64 and arm64, with Clang 23 and GCC 16, using
> lib/test_ubsan.c, LKDTM's ARRAY_BOUNDS, FAM_BOUNDS, and PTR_BOUNDS, and
> a module that trips one sanitizer at a time. Each option makes only its
> own sanitizer trap. (Only Clang emitted an enum check, and
> UBSAN_DIV_ZERO needs GCC.) With UBSAN_TRAP=y, vmlinux is unchanged apart
> from LKDTM.
>
> Written with an LLM's help.
>
> Suggested-by: Nathan Chancellor <nathan@kernel.org>
> Link: https://lore.kernel.org/all/20261219000602.GB1622007@ax162/
> Signed-off-by: Kees Cook <kees@kernel.org>
> ---
> v2:
> - Give each sanitizer an option to trap, instead of one to warn despite
>   UBSAN_TRAP (Nathan Chancellor)
> - Say who wants this (me), and why :)
> v1: https://lore.kernel.org/all/20261217110524.2799846-1-kees@kernel.org/
>
>  arch/arm64/kernel/debug-monitors.c |  2 +-
>  arch/arm64/kernel/traps.c          |  2 +-
>  arch/x86/kernel/traps.c            |  2 +-
>  drivers/misc/lkdtm/bugs.c          | 24 ++++++-----
>  include/linux/ubsan.h              |  2 +-
>  kernel/configs/debug.config        |  4 ++
>  lib/Kconfig.ubsan                  | 67 +++++++++++++++++++++++++++++-
>  lib/ubsan.c                        |  2 +-
>  scripts/Makefile.ubsan             |  7 ++++
>  9 files changed, 95 insertions(+), 17 deletions(-)
>
> diff --git a/arch/arm64/kernel/debug-monitors.c b/arch/arm64/kernel/debug-monitors.c
> index e271fbac5f827..e6fe7ee6645ed 100644
> --- a/arch/arm64/kernel/debug-monitors.c
> +++ b/arch/arm64/kernel/debug-monitors.c
> @@ -219,7 +219,7 @@ static int call_el1_break_hook(struct pt_regs *regs, unsigned long esr)
>                 (esr_brk_comment(esr) & ~KASAN_BRK_MASK) == KASAN_BRK_IMM)
>                 return kasan_brk_handler(regs, esr);
>
> -       if (IS_ENABLED(CONFIG_UBSAN_TRAP) && esr_is_ubsan_brk(esr))
> +       if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP) && esr_is_ubsan_brk(esr))
>                 return ubsan_brk_handler(regs, esr);
>
>         if (IS_ENABLED(CONFIG_KGDB)) {
> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> index d6391ab20db38..05519f75606ee 100644
> --- a/arch/arm64/kernel/traps.c
> +++ b/arch/arm64/kernel/traps.c
> @@ -1096,7 +1096,7 @@ int kasan_brk_handler(struct pt_regs *regs, unsigned long esr)
>  }
>  #endif
>
> -#ifdef CONFIG_UBSAN_TRAP
> +#ifdef CONFIG_UBSAN_ANY_TRAP
>  int ubsan_brk_handler(struct pt_regs *regs, unsigned long esr)
>  {
>         die(report_ubsan_failure(esr & UBSAN_BRK_MASK), regs, esr);
> diff --git a/arch/x86/kernel/traps.c b/arch/x86/kernel/traps.c
> index 30aa8369957e9..c25e04b71bcba 100644
> --- a/arch/x86/kernel/traps.c
> +++ b/arch/x86/kernel/traps.c
> @@ -448,7 +448,7 @@ noinstr bool handle_bug(struct pt_regs *regs)
>                 break;
>
>         case BUG_UD1_UBSAN:
> -               if (IS_ENABLED(CONFIG_UBSAN_TRAP)) {
> +               if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP)) {
>                         pr_crit("%s at %pS\n",
>                                 report_ubsan_failure(ud_imm),
>                                 (void *)regs->ip);
> diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
> index 7c799fef89a89..fc0d162dda1f8 100644
> --- a/drivers/misc/lkdtm/bugs.c
> +++ b/drivers/misc/lkdtm/bugs.c
> @@ -414,6 +414,17 @@ static void lkdtm_OVERFLOW_UNSIGNED(void)
>         ignored = value;
>  }
>
> +static void pr_expected_bounds_config(void)
> +{
> +       if (!IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> +               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +       else if (IS_ENABLED(CONFIG_UBSAN_TRAP) ||
> +                !IS_ENABLED(CONFIG_CC_HAS_SANITIZE_TRAP))
> +               pr_expected_config(CONFIG_UBSAN_TRAP);
> +       else
> +               pr_expected_config(CONFIG_UBSAN_BOUNDS_TRAP);
> +}
> +
>  /* Intentionally using unannotated flex array definition. */
>  struct array_bounds_flex_array {
>         int one;
> @@ -460,10 +471,7 @@ static void lkdtm_ARRAY_BOUNDS(void)
>         kfree(not_checked);
>         kfree(checked);
>         pr_err("FAIL: survived array bounds overflow!\n");
> -       if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
> -       else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +       pr_expected_bounds_config();
>  }
>
>  struct lkdtm_cb_fam {
> @@ -502,10 +510,8 @@ static void lkdtm_FAM_BOUNDS(void)
>         if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY))
>                 pr_warn("This is expected since this %s was built with a compiler that does not support __counted_by\n",
>                         lkdtm_kernel_info);
> -       else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
>         else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +               pr_expected_bounds_config();
>  }
>
>  struct lkdtm_extra {
> @@ -577,10 +583,8 @@ static void lkdtm_PTR_BOUNDS(void)
>         if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY_PTR))
>                 pr_warn("This is expected since this %s was built with a compiler that does not support __counted_by_ptr\n",
>                         lkdtm_kernel_info);
> -       else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
>         else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +               pr_expected_bounds_config();
>  }
>
>  static void lkdtm_CORRUPT_LIST_ADD(void)
> diff --git a/include/linux/ubsan.h b/include/linux/ubsan.h
> index 3ab8d38aedb8d..e0c787b226930 100644
> --- a/include/linux/ubsan.h
> +++ b/include/linux/ubsan.h
> @@ -2,7 +2,7 @@
>  #ifndef _LINUX_UBSAN_H
>  #define _LINUX_UBSAN_H
>
> -#if defined(CONFIG_UBSAN_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
> +#if defined(CONFIG_UBSAN_ANY_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
>  const char *report_ubsan_failure(u32 check_type);
>  #else
>  static inline const char *report_ubsan_failure(u32 check_type)
> diff --git a/kernel/configs/debug.config b/kernel/configs/debug.config
> index ac878669c1936..7ec68d2cfefed 100644
> --- a/kernel/configs/debug.config
> +++ b/kernel/configs/debug.config
> @@ -27,7 +27,11 @@ CONFIG_SECTION_MISMATCH_WARN_ONLY=y
>  # Generic Kernel Debugging Instruments
>  #
>  # CONFIG_UBSAN_ALIGNMENT is not set
> +# CONFIG_UBSAN_BOOL_TRAP is not set
> +# CONFIG_UBSAN_BOUNDS_TRAP is not set
>  # CONFIG_UBSAN_DIV_ZERO is not set
> +# CONFIG_UBSAN_ENUM_TRAP is not set
> +# CONFIG_UBSAN_SHIFT_TRAP is not set
>  # CONFIG_UBSAN_TRAP is not set
>  CONFIG_DEBUG_FS=y
>  CONFIG_DEBUG_FS_ALLOW_ALL=y
> diff --git a/lib/Kconfig.ubsan b/lib/Kconfig.ubsan
> index 1ecaae7064d2a..d20084927943e 100644
> --- a/lib/Kconfig.ubsan
> +++ b/lib/Kconfig.ubsan
> @@ -13,9 +13,16 @@ menuconfig UBSAN
>
>  if UBSAN
>
> +config UBSAN_ANY_TRAP
> +       bool
> +       help
> +         Selected by UBSAN_TRAP and by the options that make a single
> +         Sanitizer trap, to build the code that reports which one failed.
> +
>  config UBSAN_TRAP
>         bool "Abort on Sanitizer warnings (smaller kernel but less verbose)"
>         depends on !COMPILE_TEST
> +       select UBSAN_ANY_TRAP
>         help
>           Building kernels with Sanitizer features enabled tends to grow
>           the kernel size by around 5%, due to adding all the debugging
> @@ -35,6 +42,16 @@ config UBSAN_TRAP
>           out the details of a UBSAN violation. It makes the kernel log
>           output less useful for bug reports.
>
> +         This option makes every enabled Sanitizer trap. To have only some
> +         of them trap, say N here and enable their own options, such as
> +         UBSAN_BOUNDS_TRAP. Those need Clang, or GCC 13 or later.
> +
> +config CC_HAS_SANITIZE_TRAP
> +       def_bool $(cc-option,-fsanitize-trap=undefined)
> +       help
> +         The -fsanitize-trap= option chooses which Sanitizers trap. GCC
> +         before version 13 can only make all of them trap, or none.
> +
>  config CC_HAS_UBSAN_BOUNDS_STRICT
>         def_bool $(cc-option,-fsanitize=bounds-strict)
>         help
> @@ -78,13 +95,14 @@ config UBSAN_ARRAY_BOUNDS
>           the correct options in Makefile.ubsan.
>
>  config UBSAN_LOCAL_BOUNDS
> -       def_bool UBSAN_ARRAY_BOUNDS && UBSAN_TRAP
> +       def_bool UBSAN_ARRAY_BOUNDS && (UBSAN_TRAP || UBSAN_BOUNDS_TRAP)
>         help
>           This option enables Clang's -fsanitize=local-bounds which traps
>           when an access through a pointer that is derived from an object
>           of a statically-known size, where an added offset (which may not
>           be known statically) is out-of-bounds. Since this option is
> -         trap-only, it depends on CONFIG_UBSAN_TRAP.
> +         trap-only, it depends on CONFIG_UBSAN_TRAP or
> +         CONFIG_UBSAN_BOUNDS_TRAP.
>
>  config UBSAN_SHIFT
>         bool "Perform checking for bit-shift overflows"
> @@ -160,6 +178,51 @@ config UBSAN_ALIGNMENT
>           Enabling this option on architectures that support unaligned
>           accesses may produce a lot of false positives.
>
> +if CC_HAS_SANITIZE_TRAP && !UBSAN_TRAP && !COMPILE_TEST
> +
> +config UBSAN_BOUNDS_TRAP
> +       bool "Abort on out of bounds array indexes"
> +       depends on UBSAN_BOUNDS
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on an out of bounds array index, instead of warning and then
> +         performing the access. With Clang, this also enables
> +         UBSAN_LOCAL_BOUNDS. See UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_SHIFT_TRAP
> +       bool "Abort on bit-shift overflows"
> +       depends on UBSAN_SHIFT
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on a bit-shift overflow, instead of warning. See UBSAN_TRAP
> +         for the trade-offs.
> +
> +config UBSAN_DIV_ZERO_TRAP
> +       bool "Abort on integer divide-by-zero"
> +       depends on UBSAN_DIV_ZERO
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on an integer division by zero, instead of warning. See
> +         UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_BOOL_TRAP
> +       bool "Abort on non-boolean values used as boolean"
> +       depends on UBSAN_BOOL
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on loading a boolean that is neither 0 nor 1, instead of
> +         warning. See UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_ENUM_TRAP
> +       bool "Abort on out of bounds enum values"
> +       depends on UBSAN_ENUM
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on loading a value outside the range of its enum, instead of
> +         warning. See UBSAN_TRAP for the trade-offs.

Is selecting all of these equivalent to UBSAN_TRAP? It should be.

But now that means we have 2 ways of getting there: selecting all
these options, or selecting UBSAN_TRAP. If it wasn't for
CC_HAS_SANITIZE_TRAP, a more natural way would have been to make
UBSAN_TRAP select UBSAN_*_TRAP. But on the other hand having the
single compiler option is better if just UBSAN_TRAP is selected,
rather than several of them.

The current approach is reasonable if we can live with the above
redundancy for users:

Reviewed-by: Marco Elver <elver@google.com>
