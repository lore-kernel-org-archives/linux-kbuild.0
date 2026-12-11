Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032901;
	b=tk4AxotGXxS8Jm0LYCkxesoxmb3WeZZvRpKjjMEnIuMTIhvR8FHKQ75R9dJmF31ICQ6G
	 1EXW5b/qlTSFgITag/exV6ow0RsjGLz1SQ07EUCgvSPd0vgnvjTxiiHUc654Vko2ngsWc
	 jw9AYdyQk8a8XQ44jaLY7aobFWxfPzZ5b5Ps3hnrRAkOF4M/ZTk3uh5N6oKXzJx7hiNwM
	 oAmkl77wSM0ae69TF+ng9Z3pc9hIHUMCVuEknvbVc7P9MzxaAnxZBNI1Nkt8XjYQOIcOU
	 bdEgxnraTzkVEu0DilN1mQzCETzCcA+y2lp4mgOxxe6fz1BklisGLh0bJak0LH4AK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=/SXiID6TVatxMX3c91ysRFrCKtCYSZnMy+o5ReqPngU=;
	b=ejmmCzPHgcxPCeK/INLmSuur4xSEVyqfeqMOkduky+qwYEu847Np9lNgLpEy6twL4XtN
	 /B+lgAC8qRO9xk+xBTKOyEtxhXqh64lqRqAV0YkP2Xe6nnTcMeN65ZDxQI1WK+n2YLGRa
	 XDCrYFET0YNtOGVXE9C6QKTNgEA2ZleVttRRoVVzyviz06JQSNh5eBZSUN2WrTKBQ6cz0
	 eM9e5cvsiYZM35fynAvZDqFBn2OHWSA3pSiHk1ehcmXZ75id3uQ4X//8Ra0Zhs40ECnKs
	 48S+IpDv9f+ug9srX6HSufpR3HnGCpBzW7godA8QuNggwsC5aS0qGarswNrEjyi01Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBq1cEd;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90127606A325
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 23:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90127606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBq1cEd
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2b25786d9so811792137.0
        for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 15:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797032899; x=1797637699; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/SXiID6TVatxMX3c91ysRFrCKtCYSZnMy+o5ReqPngU=;
        b=AeBq1cEd/Xz0bC1f9ZqfLDvcFxLBJZETtExkSyxcCCwRtWdFdr1BjlBf9vzLzS58Cd
         9UJO+gHaNLNrCCAiLJB5NWnfilJdpvMY7IDXD8sYIjCJWBoT7Wq1smr5umbXE6wghk4+
         OltbnUw0/OMfEjLxWKEwWJR1JV5LnoJFNJ3qH7c7M6yeK5W554mZVLQ6tR8ZCdb1ea6l
         IBVAGrf8NSK/t2vvK3U/yX5iUa08k7Sxx4nm+aBuYHyMlL+9HqWz3oIgWwDFCvZId4Sg
         ko+nNZaS3vooW4Ogez06FKUDoTAGcWN3zanYdkmUBAwIobm8U6UOTbuI6hjFlixxfc21
         z/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797032899; x=1797637699;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/SXiID6TVatxMX3c91ysRFrCKtCYSZnMy+o5ReqPngU=;
        b=ohWH+IydRwnRoj47qPbz7kTPImMCFvwpFBFSvt+E5mp4YoyubF83o8VJSTcXDmDCuc
         lOA8BDQpUijdpXEpumAyhU3phEgAqMPlwQ7IJIIin0vK7wM/2UEn41KgAfdThE8gZbXW
         313kaO5YYzuco/kPqNFEmklY9sTcdq/4ckMfH8GZsPgyd6FrnPMmH44Oc1F3XqF1NzVf
         /X3sJ+WMfR8GhU2ECz+9zlOZfiaYOP7gFeHAzkRifz0Yvsg2hsl5ewwPhVkd5a6NA3Hw
         yGw1yfaEa7QU5b7zkzMytG7Th2qaCNj9wb37WGVWQAxz52psS/3MQbGkDwyUZPSgA9u0
         vt8A==
X-Forwarded-Encrypted: i=1; AL+hErFYse9faBKkdbuXlTNXmazP3FujTdC2X+L2NvQoYCeAXHR6yIkai7Ex9x24ntSEw5obmYJPZEb2xe5O7d0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOMLwehbVM0t1tMCCKgGUYcrgI7/rRV95te6fH0D+eKgaR3h9O
	JsFIkeImBRlqMjDL8nBh75Env1F3cbAQSrSlW5djAWbVfFNn4DhMTk4S
X-Gm-Gg: AZFdTZcwbRFe966ZWxf2EinGQjYDJxCzLMoG57AWkTWscYE0iWUCMWU73R5SRnZjk9B
	oiK58QAbpLLkT8XZ1J8v1uSU3AyHnVxJDBAL05HFgFKb58M5IM9BNkK2ObOXFbakEM19tpAssfg
	kYNRofo30Wdv8g4I6wP/ElbEYMqxVVJTMakWP1rmilHm0DfR48Aa7gmLtYmRqkHzqz36bhMC37B
	V6zW7uG9jCULLS78bKKSM4PkJQhTjgE4wr/PW9WgjdDiqiUalyuLSBqMSXcacIkG6bbXZBZseMa
	rj7+L++LaYjtDm6JO79hM+Lxxxs1P4rU0I+M2i4zAlKQaV7JDvMSjEY8BtsiYxcgnSyK90eiQFl
	jrZuE3eWE+pkDuyPXcOWMS59j7VNU2JA+NYLi3COFbxsvLwroXuyvYkwyAB2li+OGx8QAViNy7X
	pQ563puF63QwbE1cHECZ6LnqUxOPrPkQGMMofCpxkhPzOQZOmdHU/n9llyzCA2CMgdz9kbYwXth
	qsFjxvQ6ZeYzpOeUsPojmTJ9jDy9HpX0gP6nr18zzkEvVT0qENLrKw/dquSUFCB29b61EP6FY6v
	4ycjnOD6qMXenxhOBj1UdjeX7ot4x6hS2nggpXagzosS2CO7YA+Wu4ddWFZIdAxKpDkmmY5ddA3
	gW6QCeMqSeAd9ihWFJVxyYzJAF0J+w7DdIA==
X-Received: by 2002:a05:6102:2b83:b0:7c3:1395:a090 with SMTP id ada2fe7eead31-7db731716dcmr3377930137.6.1797032899322;
        Fri, 11 Dec 2026 15:48:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d320770sm1436523241.11.2026.12.11.15.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:48:18 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:48:12 -0800
Message-Id: <DNIAZTT95UD4.1J6ULN184XUFE@gmail.com>
Subject: Re: [PATCH] bpf: rename BTF ".inline" to ".extra"
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Alan Maguire"
 <almagui@kernel.org>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Luis Chamberlain"
 <mcgrof@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>, "Omar
 Sandoval" <osandov@osandov.com>, "Petr Pavlu" <petr.pavlu@suse.com>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>
X-Mailer: aerc 0.22.0
References: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
In-Reply-To: <20261211184657.924216-1-stephen.s.brennan@oracle.com>

On Fri Dec 11, 2026 at 10:46 AM PST, Stephen Brennan wrote:
> The ".inline" BTF may soon contain more data than just inline function
> call sites. To reflect this, adjust the component naming to use "extra"
> rather than "inline". This means:
>
>  * The ELF section becomes .BTF.extra
>  * The kernel module name becomes btf_vmlinux_extra
>  * The sysfs file suffix becomes .extra
>  * The Kconfig becomes CONFIG_DEBUG_INFO_BTF_EXTRA
>
> In addition to these global renames, adjust local variable names and
> comments to refer to "extra" BTF rather than "inline" where appropriate.
> There are no intended changes to the BTF itself. This is just a rename.
>
> Note that the config name is changed without a transitional step to
> migrate old configurations. Users who built a config on the old
> BTF_INLINE name will need to update it.
>
> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
> ---
>
> Hi Alexei, Andri, Alan,
>
> Although the discussion on the BTF global variable approach [1] is
> ongoing, it seems like there is concensus that .BTF.inline should have a
> more broad name like ".BTF.extras", and that this should happen soon --
> before tools begin consuming it. This patch does that rename.
>
> It is based on Linus's master (applies on bpf tree master as well), as
> my understanding is that we'd want the rename to occur before v7.4 is
> released. It does unfortunately conflict with commit 6a82d647cfdd9
> ("resolve_btfids: Exclude the code of kernel/bpf and of the JIT")
> currently in bpf-next. Thankfully the conflict is minor, just context
> lines changing.
>
> I've compile tested y/m/n on Fedora-based configs, booted all of them,
> and am working on running BPF selftests now.
>
> [1]: https://lore.kernel.org/bpf/20261208010400.2462647-1-stephen.s.brenn=
an@oracle.com/
>
> Stephen
>
>  .gitignore                                    |   2 +-
>  Makefile                                      |   2 +-
>  include/asm-generic/vmlinux.lds.h             |  26 +--
>  include/linux/btf.h                           |   2 +-
>  include/linux/module.h                        |   6 +-
>  kernel/bpf/Makefile                           |   2 +-
>  kernel/bpf/btf.c                              | 174 +++++++++---------
>  kernel/bpf/btf_vmlinux_extra.c                |  29 +++
>  kernel/bpf/btf_vmlinux_inline.c               |  29 ---
>  kernel/module/main.c                          |  10 +-
>  lib/Kconfig.debug                             |  14 +-
>  scripts/Makefile.btf                          |  10 +-
>  scripts/gen-btf.sh                            |  36 ++--
>  scripts/link-vmlinux.sh                       |   4 +-
>  scripts/package/kernel.spec                   |   4 +-
>  tools/bpf/resolve_btfids/btf_colors.c         |  22 +--
>  tools/bpf/resolve_btfids/btf_colors.h         |   2 +-
>  tools/bpf/resolve_btfids/main.c               |  38 ++--
>  tools/testing/selftests/bpf/config            |   2 +-
>  .../selftests/bpf/prog_tests/btf_inline.c     |   2 +-
>  .../selftests/bpf/prog_tests/btf_sysfs.c      |   2 +-
>  21 files changed, 209 insertions(+), 209 deletions(-)

This is huge. All that is not necessary to do in bpf tree.

> diff --git a/.gitignore b/.gitignore
> index f3efefe2db77a..0f76aae80596e 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -73,7 +73,7 @@ modules.order
>  /vmlinux.symvers
>  /vmlinux.thinlto-index
>  /vmlinux.unstripped
> -/vmlinux.BTF.inline
> +/vmlinux.BTF.extra
>  /vmlinux-gdb.py
>  /vmlinuz
>  /System.map
> diff --git a/Makefile b/Makefile
> index f60562fdd64b3..50653a3655bd9 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1781,7 +1781,7 @@ endif # CONFIG_MODULES
>  CLEAN_FILES +=3D vmlinux.symvers modules-only.symvers \
>  	       modules.builtin modules.builtin.modinfo modules.nsdeps \
>  	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
> -	       vmlinux.BTF.inline \
> +	       vmlinux.BTF.extra \

this can stay.

> -#ifdef CONFIG_DEBUG_INFO_BTF_INLINE
> -#define BTF_INLINE							\
> +#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA

rename can be done in bpf-next.

> -	vmlinux_inline_attr =3D sysfs_btf_add("vmlinux.inline", NULL,
> -					    vmlinux_inline_link->btf_size, true,
> -					    vmlinux_inline_link->module_name);
> -	if (IS_ERR(vmlinux_inline_attr)) {
> -		pr_warn("failed to register vmlinux inline BTF in sysfs: %ld\n",
> -			PTR_ERR(vmlinux_inline_attr));
> -		vmlinux_inline_attr =3D NULL;
> +	vmlinux_extra_attr =3D sysfs_btf_add("vmlinux.extra", NULL,

only this one is needed.

> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_inline.c b/tools/=
testing/selftests/bpf/prog_tests/btf_inline.c
> index e630e5f0f5fa5..aa274fe3a7dcb 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_inline.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
> @@ -6,7 +6,7 @@
>  #include <bpf/libbpf.h>
> =20
>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
> -#define BTF_INLINE_SUFFIX	".inline"
> +#define BTF_INLINE_SUFFIX	".extra"
> =20
>  /*
>   * For a specific inline site, verify we have the right function,
> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools/t=
esting/selftests/bpf/prog_tests/btf_sysfs.c
> index 3fde8598189f4..76834fa31e188 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> @@ -11,7 +11,7 @@
>  #include <unistd.h>
> =20
>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
> -#define BTF_INLINE_SUFFIX	".inline"
> +#define BTF_INLINE_SUFFIX	".extra"

and selftest changes.

pw-bot: cr
