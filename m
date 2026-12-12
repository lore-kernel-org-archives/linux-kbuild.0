Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096681;
	b=jhmSruHHkRkKzuSEfRCNvdEhrIDvn1pu38UdHGKbJ0BPK0o+9wzRFYrdePSczkeL5syL
	 aGKncsOm8e4U2eP6gG9sEmaThCQE8js8o0+73n4qWpvWezee+HW0dVXMypL9HS/EXPFPO
	 tpAWk106jwfbf5lV/xPux5QCypOpsAswEr5JhK4m/hC7bVodEjVl9IxoU8W8hPVT9OZTg
	 i/in+l27fAtmvRpzYPpu/5+yjxbqYfmXQNUdHd/G5FulqWn7Ihl7XEWwVa6FlrQXDIzQX
	 VEq4cU8ktpD6cCbfWrtiH8aGqXmGjoh6+DXb+1MyQPj8vD52Wy8qUu/cno1DsWV1YQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=5t93I2uN3C0PF2zyi4Nb6pF4F+i5c7KvwaEMYVSm6aQ=;
	b=IEupXFwuy8DkYjulOt43Ey6bdImYlpux4eW/6Y7eqSRxavV1N2/4TxxjbWFxC/AqdNng
	 MhWnXL1EVoKrkvWTKyTpcyBSDYARezvuMKOkkT8gY4KNKuVKqAKRTu+VK0uWCeYfoaLVJ
	 yw7QeKPJ3Vkh4GN/zoJ0mlpMVzFu5pkv4SVyN1E0CHZ/glZYiNilFI/f+PhWEyBZ02RRw
	 cZW/AEl6d7NT4MDJLXqBSGMay19Y9ugDVHa6v/QPuhcxuCpY91b1JHptdIqfiEiy80Zra
	 KcUvUjdTNcerQFYVlRP3KzglQv9IdXoXnTHUKhaljfFRMPZvi21Fxt0LzC++rtqdUwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9+XyOOV;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E308606A325
	for <linux-kbuild@vger.kernel.org>; Sat, 12 Dec 2026 17:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E308606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9+XyOOV
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so668186e0c.3
        for <linux-kbuild@vger.kernel.org>; Sat, 12 Dec 2026 09:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797096679; x=1797701479; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5t93I2uN3C0PF2zyi4Nb6pF4F+i5c7KvwaEMYVSm6aQ=;
        b=i9+XyOOVDqg3mnsFCfk91MIRSWk8wIOry8KKkgWNwYq6onmOtv33L+ABN7oydCr0cD
         6tFZEO6jkjwHg4kd/1JeoqnodmLPgfzzQ623gDKoV0qxbIAQyysPZFEncwpI9ykXao6w
         5wDYi9yH8aiWtZV1JAsT/FYRTQuKKKtzJEBsurx4/WNYJY86DB7FmU4dV32rPke8mRJI
         5+vbIRfE30Fd3V6cYXz8CpFq2EXkIc2hhdyi/l7/Sh+O1HSWDRSfPQ2IyJwDO2KW45PH
         bvTsbkQWIgCDQrWnTb0uouiLzoeJDswCpGanIvhq8YM9nm13L8tmO6buPPIoDy7+TRTs
         kljQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096679; x=1797701479;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5t93I2uN3C0PF2zyi4Nb6pF4F+i5c7KvwaEMYVSm6aQ=;
        b=Iw5fghMZdKg5gZUOEPbXVqNBicvod+jWR3Xh++irfGxMBJhfKKZyu4NI4DnsfVKlr/
         XEGbR6u3bLfQCIzzkNSx4vfVKZwEyuGvCsVZQsAsQnG3PW9AQHbAntGOLJizvaUFml3b
         Ck5o85hj6Q8t2r+ps8tgxX/3VrM7a5H7kKStDIDFa4wSKyVB8GAnBO8KeZt5GwLtoCMZ
         6eYczGiFF7+ByjoQDDfRUONxWuXuGWXoGFuqTqeZY+BIIB8FXVBDp8hSzV41MFduesub
         PFWYzc/Gk2gEhojDEczu8qq81ni12UkdO02Tzg1ZxH2y415+foNx0LyVIdeoF2k82A9A
         ohuQ==
X-Forwarded-Encrypted: i=1; AL+hErHgyRwMoit4pKIpD8iG6xWmrxw3P3k9XyHuiUT2wy6wn6LpW+XCkCyMvoxIurvwrnm6bLgmAgeWnHO1L3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHslAsiYvSWUnaPsnuBHPDqkqEyGAafMDcdjsT36a9HuRNWB51C
	1DF2BT9rISqHMCfyA2cyOGjwrMmEVh5JSzOgVNraL9IZ/fAVwhweDAMx
X-Gm-Gg: AZFdTZfKH9oVKXsnWpAPmDv+t6fIpOYpKA9B7wro10X4H3RHLqfReUoW84rWyUmtPPn
	O1S59JUYpa4SwLLE7Vq+C0FJkAkRfqKuYGvykc/01A0HEbFrkKyePQigtS8Wdd8qhUromojcB53
	hvuvri9tQjwNIoe/dRajrYi1usqEeDOCY6BSJQMF+fR7BmSacdPeAITbiqPMuZVQzoefgJr12JD
	oOysFPCNBT0pPUZr2qT2hKDEkSlYLjhFQDRAvxSLTK8yxHxg43IouWi6ZfLmBvgIfVl5Bl1z3f+
	pToykmMxzwT3bCL8m8nGnoLhZFObkVv5lf7zEY7K32k77KqEX0l59Esg+r5bKlEYFo6KNbHOicF
	9FnULQerfGvIQ9VP03JfeI74fF5QTaUYjiEzLNTJzuQCOGlqwabulq5MReStj32y1Ri4t2QFDsM
	h5vo+Y422BE/TRoBZofjVwCE2kPUcffxARyV+NeHngFOGL5bg37nkowdTKEooIZRJ5oE+SafMY1
	ZBu7k+vG9Qy3Jj/eZtZrNs9dE5d/tYl8SQw/y5ybU0x7J6rgNOu9Bdi99aKzO1L3iGjrPOKked0
	ig1vdXz61cukFG+n87TgAUbt/KDYOQUS2fw5iS3edIo4lfIqrqYR7h8MvJh9U2oC88nvktvTDq/
	IXpqioDzZvCAtC7Cv0BPVVI/HmdcoW5RkEXLDq8C8NQhM3mhqZvtoBCE=
X-Received: by 2002:a05:6122:4b1a:b0:5f0:5058:ec76 with SMTP id 71dfb90a1353d-5f17ea9c7ccmr1723625e0c.13.1797096679239;
        Sat, 12 Dec 2026 09:31:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479b3f25sm409435241.6.2026.12.12.09.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:31:18 -0800 (PST)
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
Date: Sat, 12 Dec 2026 09:31:08 -0800
Message-Id: <DNIXLO8CIVT4.L5B850PGN8PR@gmail.com>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Omar Sandoval" <osandov@osandov.com>, "Petr
 Pavlu" <petr.pavlu@suse.com>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>
Subject: Re: [PATCH] bpf: rename BTF ".inline" to ".extra"
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Alan Maguire" <almagui@kernel.org>, "Stephen Brennan"
 <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
 <DNIAZTT95UD4.1J6ULN184XUFE@gmail.com>
 <982a1666-e295-44a0-8bf2-8ba1528e10d5@kernel.org>
In-Reply-To: <982a1666-e295-44a0-8bf2-8ba1528e10d5@kernel.org>

On Sat Dec 12, 2026 at 3:32 AM PST, Alan Maguire wrote:
> On 12/11/26 11:48 PM, Alexei Starovoitov wrote:
>> On Fri Dec 11, 2026 at 10:46 AM PST, Stephen Brennan wrote:
>>> The ".inline" BTF may soon contain more data than just inline function
>>> call sites. To reflect this, adjust the component naming to use "extra"
>>> rather than "inline". This means:
>>>
>>>  * The ELF section becomes .BTF.extra
>>>  * The kernel module name becomes btf_vmlinux_extra
>>>  * The sysfs file suffix becomes .extra
>>>  * The Kconfig becomes CONFIG_DEBUG_INFO_BTF_EXTRA
>>>
>
> Thanks for doing this Stephen!
>
>>> In addition to these global renames, adjust local variable names and
>>> comments to refer to "extra" BTF rather than "inline" where appropriate=
.
>>> There are no intended changes to the BTF itself. This is just a rename.
>>>
>>> Note that the config name is changed without a transitional step to
>>> migrate old configurations. Users who built a config on the old
>>> BTF_INLINE name will need to update it.
>>>
>>> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
>>> ---
>>>
>>> Hi Alexei, Andri, Alan,
>>>
>>> Although the discussion on the BTF global variable approach [1] is
>>> ongoing, it seems like there is concensus that .BTF.inline should have =
a
>>> more broad name like ".BTF.extras", and that this should happen soon --
>>> before tools begin consuming it. This patch does that rename.
>>>
>>> It is based on Linus's master (applies on bpf tree master as well), as
>>> my understanding is that we'd want the rename to occur before v7.4 is
>>> released. It does unfortunately conflict with commit 6a82d647cfdd9
>>> ("resolve_btfids: Exclude the code of kernel/bpf and of the JIT")
>>> currently in bpf-next. Thankfully the conflict is minor, just context
>>> lines changing.
>>>
>>> I've compile tested y/m/n on Fedora-based configs, booted all of them,
>>> and am working on running BPF selftests now.
>>>
>>> [1]: https://lore.kernel.org/bpf/20261208010400.2462647-1-stephen.s.bre=
nnan@oracle.com/
>>>
>>> Stephen
>>>
>>>  .gitignore                                    |   2 +-
>>>  Makefile                                      |   2 +-
>>>  include/asm-generic/vmlinux.lds.h             |  26 +--
>>>  include/linux/btf.h                           |   2 +-
>>>  include/linux/module.h                        |   6 +-
>>>  kernel/bpf/Makefile                           |   2 +-
>>>  kernel/bpf/btf.c                              | 174 +++++++++---------
>>>  kernel/bpf/btf_vmlinux_extra.c                |  29 +++
>>>  kernel/bpf/btf_vmlinux_inline.c               |  29 ---
>>>  kernel/module/main.c                          |  10 +-
>>>  lib/Kconfig.debug                             |  14 +-
>>>  scripts/Makefile.btf                          |  10 +-
>>>  scripts/gen-btf.sh                            |  36 ++--
>>>  scripts/link-vmlinux.sh                       |   4 +-
>>>  scripts/package/kernel.spec                   |   4 +-
>>>  tools/bpf/resolve_btfids/btf_colors.c         |  22 +--
>>>  tools/bpf/resolve_btfids/btf_colors.h         |   2 +-
>>>  tools/bpf/resolve_btfids/main.c               |  38 ++--
>>>  tools/testing/selftests/bpf/config            |   2 +-
>>>  .../selftests/bpf/prog_tests/btf_inline.c     |   2 +-
>>>  .../selftests/bpf/prog_tests/btf_sysfs.c      |   2 +-
>>>  21 files changed, 209 insertions(+), 209 deletions(-)
>>=20
>> This is huge. All that is not necessary to do in bpf tree.
>>=20
>>> diff --git a/.gitignore b/.gitignore
>>> index f3efefe2db77a..0f76aae80596e 100644
>>> --- a/.gitignore
>>> +++ b/.gitignore
>>> @@ -73,7 +73,7 @@ modules.order
>>>  /vmlinux.symvers
>>>  /vmlinux.thinlto-index
>>>  /vmlinux.unstripped
>>> -/vmlinux.BTF.inline
>>> +/vmlinux.BTF.extra
>>>  /vmlinux-gdb.py
>>>  /vmlinuz
>>>  /System.map
>>> diff --git a/Makefile b/Makefile
>>> index f60562fdd64b3..50653a3655bd9 100644
>>> --- a/Makefile
>>> +++ b/Makefile
>>> @@ -1781,7 +1781,7 @@ endif # CONFIG_MODULES
>>>  CLEAN_FILES +=3D vmlinux.symvers modules-only.symvers \
>>>  	       modules.builtin modules.builtin.modinfo modules.nsdeps \
>>>  	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
>>> -	       vmlinux.BTF.inline \
>>> +	       vmlinux.BTF.extra \
>>=20
>> this can stay.
>>=20
>>> -#ifdef CONFIG_DEBUG_INFO_BTF_INLINE
>>> -#define BTF_INLINE							\
>>> +#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA
>>=20
>> rename can be done in bpf-next.
>>=20
>>> -	vmlinux_inline_attr =3D sysfs_btf_add("vmlinux.inline", NULL,
>>> -					    vmlinux_inline_link->btf_size, true,
>>> -					    vmlinux_inline_link->module_name);
>>> -	if (IS_ERR(vmlinux_inline_attr)) {
>>> -		pr_warn("failed to register vmlinux inline BTF in sysfs: %ld\n",
>>> -			PTR_ERR(vmlinux_inline_attr));
>>> -		vmlinux_inline_attr =3D NULL;
>>> +	vmlinux_extra_attr =3D sysfs_btf_add("vmlinux.extra", NULL,
>>=20
>> only this one is needed.
>>=20
>>> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_inline.c b/tool=
s/testing/selftests/bpf/prog_tests/btf_inline.c
>>> index e630e5f0f5fa5..aa274fe3a7dcb 100644
>>> --- a/tools/testing/selftests/bpf/prog_tests/btf_inline.c
>>> +++ b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
>>> @@ -6,7 +6,7 @@
>>>  #include <bpf/libbpf.h>
>>> =20
>>>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
>>> -#define BTF_INLINE_SUFFIX	".inline"
>>> +#define BTF_INLINE_SUFFIX	".extra"
>>> =20
>>>  /*
>>>   * For a specific inline site, verify we have the right function,
>>> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools=
/testing/selftests/bpf/prog_tests/btf_sysfs.c
>>> index 3fde8598189f4..76834fa31e188 100644
>>> --- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
>>> +++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
>>> @@ -11,7 +11,7 @@
>>>  #include <unistd.h>
>>> =20
>>>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
>>> -#define BTF_INLINE_SUFFIX	".inline"
>>> +#define BTF_INLINE_SUFFIX	".extra"
>>=20
>> and selftest changes.
>>=20
>> pw-bot: cr
>
> I think we should rename the ELF sections to .BTF.extra too as in Stephen=
's
> patch; it is likely tools will want to read a .BTF.extra section in modul=
es/vmlinux
> files at some point so keeping name consistent there too has value IMO. S=
o concretely
> that would require the vmlinux.lds.h change, the kernel/module/main.c cha=
nge, the
> kernel.spec change preserving the section and the few related changes in =
gen-btf.sh.

rc7 is tomorrow. 200 line diff is not something I can PR at this point.

user space would have to deal with it then.

