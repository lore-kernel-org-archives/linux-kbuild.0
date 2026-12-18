Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616205;
	b=b3NjhIkp40/Rd4pDiwdJtKm4DztD+01ddngUnSZxxvPdQrFoGgZ1LD8cST3VVkY/TjwP
	 z5GcbAqcGDuRXeiqbuAnBJsqws1PjDInPUAkQt7xpqexxVITgG0KLLCnBBkpy1L7HDlrv
	 yLQWTN3AZ9+ohImr7JDTNdmEJfsWLQRJ8UoztJZVn1elkKHlaZAtK5vCghRtQM/Oe9unS
	 1yGK6WtEbP9XIrCRs1BlMrCjS99DCP00hJwR16KXxdvjctsZn0CvVoJ5yg1pdxr5Mb8U2
	 o2umEtmJ/js2+xmEVRtxH4knVxHATOWuSj6oM8fX4g5NhlGQ4bkIX06GceAZ9ybmmTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
	b=w7YvDcUIV2sdVkGOcDM0IYTJBfl3gl7wDM3Ffz8u8knt8NBdRuRqnlKp/6bf9WJrbtjb
	 S/oLhEYDSmlsZvWJX4SRc72G9dEWXmzD2j5qb8t7jdTi5W2ltLOgyQ5grjpEdcxLR4Csq
	 JWT8GSLXm493pzqTfppb19fbUKetT9sOHo5yjOdl+lf/VCUHGZpRJnnyeEvjQ9yc1fz3f
	 y5GLeMxlZW3bxnRjg+VqCUc0TbTYA/XQwJ1pIQY7TTSblJUc6Q0SxacVUEcZSbiFMvSA6
	 VeUyC8c0C68ragFkLzcbp+2JQGj8x19ePw3Mg9DjrAAKTHrb0DxjBgLR2WvatkRtwWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU38GBEf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC45D606A32F
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 17:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC45D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU38GBEf
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so1352078f8f.1
        for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 09:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616202; cv=none;
        d=google.com; s=arc-20260327;
        b=GrYCt7aM9M3dZwhShoGQJZujo8mYk5QI/gvjGYOJm41sxBeXZG9D56zBPjioN/toEc
         pfdkriY0X2TEY2BPAxnEYJd6VVm6IehyXQUjPEtl5HAzO5DCRSzU+Z3J0S83DVbPI2GI
         H7QdrYaG2PPpbOvZFZK0u6affAf5u1X64bbKkwVV97Wx70FFIKrZN7oj85VdJi+6ZhA0
         7i6sadEu0IdgjmiciV3vz+UlQEPmAbvGoczjf4rptffx6UIjRCnBlQGV+edRE79PCF5U
         P+1JbpoYMpVGKEJKnxQYGP+fDtxp7f7eQX5iZw3O7qcIPHf13xIwiUN1AjvZtCHuIzfo
         fSyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
        fh=49IQjCENlD8G0Q4B3eUNeSzY2HAbAzDizDSWJVh6YMk=;
        b=UKVxy9MWjebN1C0P0ScX0tjPUPkyO5+WrEEB4JOttv5qHtWMyn5mxkdnl9nWrJ20Lj
         ahfVbz6//3oVHXhcV/WBzgTaHyxlK0mfhv52P703mvlofF8Itt2T8RIHZHJER1RZtC1+
         ay94Y30t6qrQe1LHN9J0zC+5K7vkGAqngqEVNAyk7wne64HnV6dyBQ178ulJrJdNq3l2
         NDaBajJwd+QjbYs5EQh6BDy3ZLyRG3QMv1NpWdPGdCmlR44zl5mHh/7WMI8RqUTV3B42
         a5yyhbYz6j4NvbOw/B4DrTmWjZjeSSzuj49t28qyTRJBORW7rLPUkbGSuOCrplShnPrM
         O/KQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616202; x=1798221002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
        b=BU38GBEf45lzgxWTKwPEuM3byskDVeM8Ytp1R9qV7feszCiOVYMr9Hrr1WL53LVgXA
         Dj7QeZFFWQo/b7c3CM4TFMHVxyufeZO+C06254S2bd2JQCbjBovuA+nSfJxUYYIGXWkP
         gM7DpRXQEsFvONP2bK2exxN4ANXGkHI2OuQMDXhcRpmQWiK8FEmC4G1C1t9Ggh5T55B/
         BY9XarJp/REq3sytS/MAYDZqPAg1dehXJY9dRkJFexMnuL78N/LRDa4UZciwW2yj/53x
         3LpzIsTsMAFYg+IJRks/Akn+d2ITthz1rw184b5Nx38zlzjkS0heksYslS1oJhe41C2D
         CgNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616202; x=1798221002;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
        b=H6VetOPazlnYMPFAvzcUj98LKbUzbdGcWDLlkxc5Z1aYM6m/ilOkcROBuxPl7k0L4E
         7AUqIHgsGccF2alMybyyrzbbaJvbZYupUGkgxpujokGpuJBdGKX0wne5lXGdcI0jDG8h
         eXvfH53lWTu1N7S63wmsEqAC3RuxuPYkamLwBunw3nFk694/etmsQaCAbRUtw/v0Mi02
         ke9354zf+C9gG5ScCgMo1xN1PzvaGio2aKM5ezSBM6404C2n6bBWSFr69NrmGSoKc249
         OQ0pvkIr0U62p7bZXMYzRW1gz7Yi6wxfElEkJUvhWM8eRjsDHN1DOkSDQT0UCZjuBT8c
         cjow==
X-Forwarded-Encrypted: i=1; AL+hErFUczw4GgoQP2rx/myueU93e1YL4S66RV4xDzNAG7Iu0W5+JbJDCUtMSTuZefwFEAr7CMJy6FLk5VYK/2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzIKf1tV1dr7lvfwYVYwM+sITFANQF8J+oi66vrNpAreADzCms
	qmcjUfW1awLQD30+z7J4a/9SElXz+Id/Yk0iJmgQhW9qs82zJ811jEcNhRYdYHuCf7t7RWArICR
	8DZtbY6JoSu7CDhe7PCgPwqrLIngodi58dYMOZ+Rv4E77pJAYpuu8sDyyXPA=
X-Gm-Gg: AZFdTZdacomA4wxZpZXX7uoFHiIVjZNXryXPVhtnVjMYa4VeJJwEG4+lBHPNkBUOqM1
	ieoirBswLcn0OnScZTPATQ0umkYpDdsLbSTDdNCwwtCg6T07mifaicV/UG7K8U+6rjxAt2+KZUl
	5BIpRD04DGDOMs1MmsmfDbNuVcRLH5qfQ0nwHCZDmbh1aPECdf340m4CyFrz1gejmQRavtv/ALL
	aZMsEWXLh3Z90fDsKaPnAheDShQ/XUFj/PqAq4ERTiIN3IZrCPA2N2TtoLEa7uvtriQR6ddwet6
	usGiy2HMsRYjoMgrHYfjb7rjjt2BP8Mrm7McwrV+aV56IsLvlxu9ak/5zoixod0AlmKAfGGfiTN
	xEoDwrpXOZjuaeUfIllcSeLndwYKgeCdVzdsII8UBlKX1KwvnNXuPOO9pd7XsG4CknBtJsfVH+G
	PHuKYuLZNy4ez58N+O4p8oDeFn1nkPqr9zoU+bmxubbI4oR6IexM2HmYNQIpyq2PF7JbG+XLfVH
	7i+gkcplW1SNPCNHjo7x+TCe94HE4nRg26qErM++rC+lhpdFf/+saVadEY=
X-Received: by 2002:a05:6000:40ce:b0:4ec:d2a5:a3dd with SMTP id
 ffacd0b85a97d-4ecd2a5a4dbmr8362814f8f.39.1797616201471; Fri, 18 Dec 2026
 09:50:01 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
In-Reply-To: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Fri, 18 Dec 2026 09:49:50 -0800
X-Gm-Features: Aa3M54oJD9_G_dRZ0nfJGhuYN84XWsaz47bs30LLddWCRo245rdApnxedKQrCLc
Message-ID: <CAKwvOd=gTMhwtkRB-adDSKCBq5Uzg5n+MHeeE7Jyo1dymZSSSA@mail.gmail.com>
Subject: Re: [PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-kbuild@vger.kernel.org, llvm@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:36=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> Clang recently added -Wunsequenced-volatile [1][2], a sub-warning of
> -Wunsequenced, to warn when accessing a volatile object multiple times
> unsequenced, which is undefined behavior per C11 5.1.2.3.p2 and 6.5.p2.
>
> The side effects in an initializer list are indeterminately sequenced
> relative to each other (C11 6.7.9p23), not unsequenced, resulting in a
> bogus warning in kernel/sched/topology.c.
>
>   In file included from kernel/sched/build_utility.c:86:
>   kernel/sched/topology.c:2008:29: error: unsequenced accesses to volatil=
e qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
>    1998 |                 .last_balance           =3D jiffies,
>         |                                           ~~~~~~~
>    1999 |                 .balance_interval       =3D sd_weight,
>    2000 |
>    2001 |                 /* 50% success rate */
>    2002 |                 .newidle_call           =3D 512,
>    2003 |                 .newidle_success        =3D 256,
>    2004 |                 .newidle_ratio          =3D 512,
>    2005 |                 .newidle_stamp          =3D now,
>    2006 |
>    2007 |                 .max_newidle_lb_cost    =3D 0,
>    2008 |                 .last_decay_max_lb_cost =3D jiffies,
>         |                                           ^
>
> There is a proposed fix on the LLVM side [3] but there is no guarantee

Ah, good to know! Subscribed. The distinction between "indeterminately
sequenced" vs "unsequenced" is something perhaps super nuanced I
haven't yet groked. In plain English those are synonyms in my book.
I'll let the WG14 folks clarify.

> it is accepted or applied in a timely manner. This warning appears in
> every clang build because build_utility.c always includes topology.c and
> is built unconditionally, breaking the build with CONFIG_WERROR=3Dy / W=
=3De
> (such as with x86_64_defconfig).
>
> Most of the other instances of -Wunsequenced-volatile found in tree
> involve jiffies, which is marked volatile merely to avoid coalescing
> loads, not because it has other side effects. Those instances were
> generally in old code, so while they may be pointing out undefined
> behavior on paper, they do not appear to be problems in practice.

Yeah, kernel seems to violate it's own rules around the usage of
volatile, but the development model makes tree wide changes difficult,
so nothing ever gets cleaned up properly. (Maybe I'm wrong about the
"ever" part...)

>
> Move -Wunsequenced-volatile to W=3D2. While it does not happen all that
> often, many developers and maintainers uses W=3D1, so they'd continue to
> see this bogus warning. If this warning is fixed not to warn like above,
> this could be re-enabled to see how frequently these warnings happen in
> new development.
>
> Cc: stable@vger.kernel.org
> Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74=
750637fc82dfcc423 [1]
> Link: https://github.com/llvm/llvm-project/commit/46512279b688d3db7fbda7e=
97420b9a398d1333 [2]
> Link: https://github.com/llvm/llvm-project/pull/248346 [3]
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>

Acked-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
> I plan to pick this up via kbuild-fixes.
> ---
>  scripts/Kconfig.toolchain | 3 +++
>  scripts/Makefile.warn     | 1 +
>  2 files changed, 4 insertions(+)
>
> diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
> index 1d68075f0469..dfd76b05b6bb 100644
> --- a/scripts/Kconfig.toolchain
> +++ b/scripts/Kconfig.toolchain
> @@ -236,6 +236,9 @@ config CC_OPT_WNO_STRINGOP_TRUNCATION
>  config CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND
>         def_string "$(cc-option-str,-Wno-constant-logical-operand)"
>
> +config CC_OPT_WNO_UNSEQUENCED_VOLATILE
> +       def_string "$(cc-option-str,-Wno-unsequenced-volatile)"
> +
>  config CC_HAS_COUNTED_BY
>         bool
>         # clang needs to be at least 20.1.0 to avoid potential crashes
> diff --git a/scripts/Makefile.warn b/scripts/Makefile.warn
> index 03b677bdbb0a..9eb18983c7fb 100644
> --- a/scripts/Makefile.warn
> +++ b/scripts/Makefile.warn
> @@ -163,6 +163,7 @@ KBUILD_CFLAGS +=3D -Wno-shift-negative-value
>
>  ifdef CONFIG_CC_IS_CLANG
>  KBUILD_CFLAGS +=3D -Wno-enum-enum-conversion
> +KBUILD_CFLAGS +=3D $(CONFIG_CC_OPT_WNO_UNSEQUENCED_VOLATILE)
>  endif
>
>  ifdef CONFIG_CC_IS_GCC
>
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.=
git master
> change-id: 20261217-kbuild-unsequenced-volatile-bee8c5fa82bf
>
> Best regards,
> --
> Cheers,
> Nathan
>


--=20
Thanks,
~Nick Desaulniers
