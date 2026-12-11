Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013451;
	b=KYLWPFCq3eMS9WeHublw4tArg3GhM0aHmUSRJJCvOJpxvftTs50/jK+o4otPwpdTywT9
	 QidxU5Oy6WIkrNiLWa+NhwRtR2GCOwBdaJobAv8MfeQcSgZbGcvt5y5Fq9IWuF7u8uVk0
	 gptRJacWYEP2FC7w1nzsDmVp9MtWRtVFI3yKJ8uNXDsShdSME52mGS4uuzDOst5a+nSEG
	 +382Ab+hsMmNAHN031VumufG4FqTkerx+3fvgieXfQl7Od7Rj8DcI6m9IYuAsN43mYVL0
	 lkLXZTwGAmfQLgAfUdGGX73qvv5V9jqsqC94t9vLT+5SS53jS4qoYlAhiPwfo+vNqDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
	b=CNxi7lp6SwAjmcJQkxvPZ0NcQ6w1OlAsuQPT5oqMDpuMbRDfu0dwK0IgZ0pHftSfPUXG
	 qkqSQZQ+P2DSprs9Wtjmw16Khn25z4h0lohFiWZH3r97pKTrjWcZXbkrETbLEBPqlzOHj
	 pNLCQ0qGBrYhYge/TRBmfDW9vJ7XV4ZGtN9I4BvmmwG/At/rwdjxZKcqbTsK25jN+J5ee
	 GBR+HGlMoW5nIxqe15IzAm8YUTZnPS11c0XL2gUu9A0zQVPFlpExCAsuEoAk0q75bSO3r
	 2m4tjVDr6E+ihIuq0AC3keJuZxnDsGURrbX71EViVSqSY3Cd97iD6MHG3+f8u0GejXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52821606A336
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 18:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52821606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so7496315e9.3
        for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 10:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013450; cv=none;
        d=google.com; s=arc-20260327;
        b=kz1vkriMVhmx8mpsWXexbqzDeWJkc7Zr9FOx0O1PkmLCXyKMgoYMOp5ggkvNLFcUzA
         gK5yn0wszx4DFuFABzfYgxWMRn9FRCY/ArBeVWJVGTKohdU70DpbwECvML4chRBnDAPh
         /XWFEuo+7m/H+N5BunCnMbvVSpn9GvLKJf4XCE30fecNCWe11PEJFsolLfr1S/Phdg7u
         hSXuHMWho0ohWOr7JHmqn+FR3sEHsLZHWCEvUEN/oDx6AyrT3FlM78PT3MmSv+P4J1S1
         RZuS/BugpaHHd74Gs7crRscXVS4lQ0gREYhUWYsGRs9/bGePh2kwHMDMG1FymMluy3lS
         +1Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        fh=Kz7Fr16eXwIRpw9KgHyjBjvGKPs6THB4oroO9eig0Ls=;
        b=QjMAA8Z6+IaefHEdo6SkGCpcB+DWB//sLZJ2MJvnRAmpIu7ZawJLB7AHfJu943Rlhf
         N1F+mA15q1nGcX3ZlE72ZmgyTS2bMxHQyXF/Z3NaS25Y4J73GMZeMuklPq7ha7G01m0b
         TOhp2GI+6mA+hyxL+goE+vuHq9zvJRLzwEa+3CYT1d61sUCxmfljFIOPVIlYsFEsBMEW
         nMGf2Y1E1ndRJNPIrZw5GgD5E1cR2lGvnOYuPdrDp87ZyPDTGXx6dYXmzrGtiR5kvk6t
         N3yO/4VQP4kEKZkUp2sA+lNpouBuiaLhKsjKBecM2+hsWvQE2Na6EZCzLBQUKrRZP4WR
         TYww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013450; x=1797618250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=UEjFI4dOmpxc0wkKH4aiIC98WN4PjVCBbkMf8zjTlxAX7wIQnaIuUgFjGz97FygRp/
         f5m3NONbezlWXRcUfFt5ZrPkrNEmCf++9epZRJ+2wRVXlIrre9NEFhOGTWXe5URi4+er
         n3+Q7ujcZw/9cVANPITqlzNeiwauWIHGXm2LK/7XTYm9c4j9i1rcUKP3Bics5KrGZI4q
         6xKaXtUkbet40wU+yyoT0/vGeFQXLq3+OLeR2VAovaUX07N1yR8W4JmbidwUidUNOkzQ
         el+lb9CVl8h/wSN3GyQ2bDJzV3b3mY+COkWVj/B5UMB5Dm38fuDym6a6sfBjdojqQc6M
         jXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013450; x=1797618250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=pLDa2wGrTJroSopA1HY/qy6i5GR+3bPxkScuKMfGIGSedvhwwZTuunPTue1Fflbfmc
         wffMEd8qnwOO0vPi/picH7zQW/nnr0P3L4DXgL+wKCRmw6YzbvIlRtHYh8AeS7+lKV5b
         XalOQcViTLSwP72Iyh8PmkgrTLw4fGK51dAKJcAjkuK4scoT7GwymA2VB19cnJ2t2B+V
         xvoHst+CW2ZL6xWq0ttBLFZYfMNCJyFxoJSxh6YBQEysop+ZsTM9E8ADM+D0TEvm280u
         Q8vdTL/4DX4jiCSX0s8v2pHruIHKofWK0xxZUHwaxeaYjISFHmsusYXOVms0eWq83T3d
         DKyg==
X-Forwarded-Encrypted: i=1; AL+hErFwnqBcGH3iw7DIp1DaLQJLsf4dc/qVuUL3cHKjLfjpbmu7FDThJywFFCmg5Eh+wKv4IKxufh41mP6CLuc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d5FPy4qKv7CpfQJHAW6ssTktTz75fVm/3bVBERwqmoUcJGwdE
	l0mtYumS8Kif3YYlfvBq2rnjJc9KMMSiec9iJf9Iu5l3mSQw4j9vMM8QAhsBqJjKXiqk7k6fEAq
	Vr5EqoNlCz6E7jrtWtdzPsIABN/ZZHD4=
X-Gm-Gg: AZFdTZcUzhp/Z/fSg1Ske3EwegpGN2/IlQPXVee4SRWCcSwpodmTJkfNRAU9HaZMf3o
	bA4Y3zzzWv2iUupOfMqxARISbQEeowv9wM4M6as7J4uiB7yOTNPKZ1ke9YDfse3TjS0CNut9Z//
	K4VaiIVCjX7mpBVHK/NRVJVjCjSF8cUpQe0NtaWamtw38hvwMLazMDBB7shXocBibTlrHCW/aXE
	sMeG/rmsi1igt1ABQlni4bl5OTrAB9HWk+Qs2NvjD4ssHXPmPlOwUjwwpxX36Gwd7bCd4htDznh
	Zc+eiQ+bNYhCizMYlTd3/q+aceGAA6zk4qdKSycgdfc5iNk8/Pf8Y8YEKBz6OyBiA8UpvXssRJ5
	Q0LZc2uQABxkQIQj4qucTnLyFlnFUJOAMjJhAzVq9PbS31GNaNe2BZtw7/PYg6OuiKRDx7QlbJr
	NhtDly+GwiPDMHzneeLRWDOK7LijpGc4tKy1Oc578=
X-Received: by 2002:a05:600c:e548:10b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc279c5d34mr49221935e9.1.1797013449296; Fri, 11 Dec 2026
 10:24:09 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:23:58 -0800
X-Gm-Features: Aa3M54pWX4OkEKbadh8JtyyLOCxabT0tB4F0K5q5Bm9PmU0ByLwffAl9_VPXOCA
Message-ID: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:23=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
>
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.

I agree about kernel doesn't use it, but I think it's two different
use cases. Inlines (and any extras we'll include later on), is mostly
for tracers/profilers. Global variables might be useful, but certainly
isn't something that is assumed to be understood by tracers today, it
seems.

Seems like Omar and Stephen would really benefit from having ability
to have global variables embedded, while keeping much larger "tracing
extras" BTF separately, so that's just another vote for a separation.

But I do agree that maybe we should generalize vmlinux.inlines into
vmlinux.extras or something, so the naming makes more sense.

>
> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
>

+1 on rename and keeping proliferation of vmlinux.X to a minimum, but
some unbundling might be necessary and ok, perhaps?..

>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> idead of encoding file/CU in BTF makes sense to me.
>
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.

tbh, I haven't looked at the code and what extra complexity was added,
but I think we should start with what representation makes the most
sense, and then deal with implementation complexities. so let's settle
the former, and then we'll deal with the latter

>
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.
>
