Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796858081;
	b=JQX2kZ2PTiMDwgABtuMccrPqcps2j3NQVRa9Im9IS+alRhzJ9SnYl5pH/MhoVz5VncZV
	 OGyT2k8iPpdlEhPNbLp/ho3YUqTnx/GIM2qVomZn0MLOvHJ36jCAQG4uxtKZwz52xVi6J
	 lKNAZixA69VviCR2ZEcBy3BqhfmLTMbhufF7R9J27qoqUagCul/stwTkDrVQJA6PaGiZC
	 thWxkc8JAVdE1ppGzwmC2uwyxZm0QrJYrcQ79hgao2HjWIHuAFkx3NnIKA1qO+rZQrro6
	 jthPKPoFsLPsMDPZq2loylhaWCX3meWq+0etqGCT94iSlrfCUiPXUxXx7pWIz3rh+ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
	b=iXVxn+9nTIVEXWELUY728QhZLn+YKYHdo5ZFjcTvk9c0Zxo2bGcoTqRyMf6va8Oarr+u
	 3OmsXv+o9KffyfRKu6opb1THNqoz8j3lxfd4MHeJ6KNqvN04B+wTVaSteY4gNJblCeYJh
	 acWRV7l43If6UI90FbVvpknp7zhvouVoLvQGjn30YGrTxBAzqUmUk5131o5QDMjrFlzzs
	 lgaBBr3olAiJItwo9TE7qiYdZ5jqxtrz5zASqyjVyI1AKNZ2A1u/NaTXqg7MAhTe9Lcve
	 2gbqPFBqyMcwv5rZq0GyUxj56tfeRLdlPcTSsv4l+0UAu97FSAqaKeInI+8D2wGMK6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BB8606A32D
	for <linux-kbuild@vger.kernel.org>; Wed,  9 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so27299f8f.0
        for <linux-kbuild@vger.kernel.org>; Wed, 09 Dec 2026 15:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858079; cv=none;
        d=google.com; s=arc-20260327;
        b=DNgeY56nTJoAlkYDhNMWUg169Y1+Ek9a5D0AhTzDyfWhxD4/Gcd9tVLFkAK6TBNWlm
         YRrxIWQezbrfyKE+dQPZ1fC/OR9wWfpayxSOvft45+DXjpJqPQBAlCawhU7I3/hitwe/
         PfKs0zMa8a+9G6wYZhwbsbHoPrh0jglRod/gNf/c1PMkn5VzRAk2sSBxa7CgMm2NjiSv
         i2eCvg1myVCTZJSw5f7RWuLe9cVCTngMFQrG+rW8oPDQa5+8CnbNR/CoJZ7LcoF1Sg+Q
         faWB7/2exdQ59R/y50b0EnGyj5e6o14z3b6rly48PwTRzItlsBYZ9xtikLBiidTck/96
         686A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        fh=SjPc/NKzjl0ihZD2ouAmMbQ0OwgbiuxhX0L9RJ2ToCk=;
        b=LIZuPstu9k+GFwmC+EamaRi5iQzHnBRo4TUxie7YfVUnOLgNR8BR+1PdaSq0OYvnem
         zt3zc9MESvKdF+pcwf5GjVSAB+j0p9vYKSCjU3Bim9W6kMoVYaPMOqqFO6Lg/etzBCRZ
         t6MxXcbemlCUQL9WAvip+JtwrM/284coY9CoCrK5XK/9WC3vDyGbFB9eq/KV46WaH/AW
         vlzAFs0HyrFJ3M+AVArF2MGCCQMR1mSwcSTK6ZR8kL12JSfveI9sfovrfEFHbsJYR0Cw
         woJ/JRA5qZgsV5UVyWia4nxjFpVhrTgcqegX/WYiTCmVRqEpJOu77W97Z7EO/tTk007f
         benQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858079; x=1797462879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=IsQnFh4fgYmw4GEqzbBlDtgPuDQnP4gSCh/7PUYeLapjTX1XSESN/dBXBD3cqe7KK3
         EHjCw0B94IDr0aOCPc2aesNGouoeTgdt9WIs1e2JeS+BHOqpnWnmoogG6EcW3pr3gDxw
         AO01I2HJ10o2oBTHgbaQNADRUZBehFNuADLYLX8tEkjlPDE2UBx00l65pX4HzWYkIVj+
         49rPmHHWnC+Jg4ookbu4selYOjzgUMcMPuirUaKHLJ/RRaXyyyEIM/303u7rNh8Q9Czz
         jS2NQKkUHobY1kvPe+HF9O4ldRxKkyhJzbfoIiTNfXCpNOwlrJJF9IgsyV+C2CPQiL/l
         tGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858079; x=1797462879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=ZWHuuA6sMuzEZoSWUEyuEUnNTAV8TknRG0o0f/hmW9XturVJQxrOw3C9mr7n+sU0uU
         Q1Sl5U7Klqj1npHfZ5KoNxte6fHpky9tiPZ06tPTpeuQQ6+++9mJkHKTmn15f9KcvHQm
         7Yj/St2GXGqmjEUWJ2jUWLpTEYShkGBENcDK6UrNwF4PwiUxxtYUdDrNgkC2/XI+s1Bf
         uWbAiFnv7aGTGat4bmDAfy9iz/B64jvlnxyqqu9238yWeK/D1LTEZ1140yQs13lmW+FI
         P/T7y63lHS8q/3mR+5dOaF91ICJSA2lZ8jv7N8ZHsM6dA4cNRsf39KFVk1rHIeitRTQd
         6EBw==
X-Forwarded-Encrypted: i=1; AL+hErEcYRqh0IlVILLqWaGwSePaQVeCJKY3GCHbxkxmFRvVJH13MwFJTwkgTaHdtO6C5v4yUP1XhRhrAgtq4rA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFTCldrNA1qD+DF1HAyPzv5/F9a78s6Fp8TjuuB38OMyRpew/m
	87L1eKItMqxSvOx/2u4FrfFRssaYD5z1rmqFhNajsUuPeYoiSbAEbON4dHa4umRpJ9cl5pJsN/c
	isnGrOS+/zZcyTzutD9Qc6UIZTbPR/ow=
X-Gm-Gg: AZFdTZfPMC3TGwqyScpTGC5T8UUQmK3D4t9AECAdmJr6es/98KJbpolODNKC/Aro0Jq
	k/vhsTs6VRy8LZ5kmNvT8oCHaLf388gfuJ6igSErzzGo5cBOMPjK9zwI6Ddp5aG5TG/98pVCuGK
	VZsXRg3BJ2jxWMtavdDDFZ9pJzVggXI+w/v3XR+njNNNl8riEwrgqDXY7ZoZw/nXBWrd3PdSoxL
	l893z+r5OEq7zn4KohmpVS5ZLNb6meQCa0qsUlAhPNkS8qJYgWoRKfxTwgjcYOmXI5G0OqltlQG
	o5nQ3vxOv1VO2e7ssvze2v/VY/eV6f4zu9lioATdx7UhCLNIEqLWX2qUPGjFr5i6w1xFJz9JakH
	hH9xGZNXiQkOyh79J4sDiY4VShsxEDwY67N24ARueD0P1LKeDHt/axhOViouUG8SBSEIc686pNV
	8JBlG8PPbqGaBRsjEqM4/hef7RdPNjZ/YgsnMQOtw=
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id
 ffacd0b85a97d-4e04a82cc13mr6640890f8f.54.1796858078930; Wed, 09 Dec 2026
 15:14:38 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
In-Reply-To: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:14:27 -0800
X-Gm-Features: Aa3M54pYp2FMtLyGNC2mWNdFX6kh5z4cPmZmedsrUlsJKQxy6A8NHh7vt2ds3y8
Message-ID: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracl=
e.com> wrote:
> > Since this extra BTF data is not expected to be frequently used, we nee=
d
> > a way to have it enabled without costing much system memory. We use the
> > same tristate approach as was introduced for BTF inline call site info:
> > a new "vmlinux.global" sysfs file is created. The data itself can be
> > built-in, or built as a module which is loaded on demand.
>
> Let's put the VARs into .BTF.inline instead.

two different data sets for two different use cases, is it really a
good idea to lump them together? I'm trying to understand what's the
really disadvantage to separate vmlinux.global set of BTFs, and I
don't see much. why not?

> vmlinux.inline is loaded on demand already.
> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> The kernel code doesn't change, and the next kind of debug info can go
> there too.
>
> Also drop DATASECs. kallsyms has the addresses.
> Without the offsets there is nothing to dedup, nothing overlaps, and
> kallsyms can stay where it is.
>

for static globals name is not unique, so having offset/address would
allow to disambiguate them, no?

> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> renamed. The diff doesn't do that.
>
> It replaces the whole series:
>

[...]
