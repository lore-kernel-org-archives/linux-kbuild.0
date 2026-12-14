Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259773;
	b=B2omOvBavu88fDOLi6eD8rnyT1u36xtnhvIuZyelfFYfzC/BGuYbqEWC/L2NabAAQSkm
	 7OM4oWN77U0t1Q7pfa40N5qTh7rlHqtQ0oMM+UI8smYcjQSEixiLoHRNlhFWADIgT9jPe
	 6+MgQMcZ4gilCO5uhGgMZO5GubO58e3ay/kmLSIL5sgpKGruqdJW7r0DfnU8dLy/OOQ/m
	 0PzjgkrTBELdBc5Kk9n/m4h11TKKOhtad0GHOfJFuzC0rD1swug2GvNblG1EOiWvYN4dV
	 OM8fj3vv86qyTYsCtai8qn+79OoRoSVY29HTJ+gj/suMo8u+CPybf4Fh/3wu6DedcBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
	b=NJkW/PAG5VCmXFd9plX0aQL3DaNadVINXJI9v5rD5ND2WOV5Gu+PkRf/ICcjnEQNt1oL
	 DSLQ0gftru31ctRJUZUXjugFXK8z9NpslMWIM6Ne1LyXuSm52HXaSwpSSo3qkdsLy0fs2
	 3g+uv+F/cLgG6bmMZSVvzgTq0dVbBSZuORY7+4E3/rZ2iY9huaqhmhLx3zniOP6b8Fr5p
	 kbex1y+8h5+/q5uHUU5vltRaQu3cECDIcmEFu6scRuytn0IpF19PO8P1PXYSo01GfgrIQ
	 22lNyjh5CQlC74H7oxCNodB+zhkc3ygf/sWDWsFALneJW1gyKdZY/spy34655QXffAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrRhqpZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A319660712F7
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 14:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A319660712F7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrRhqpZM
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c50f9f5082so116762e87.0
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 06:49:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259771; cv=none;
        d=google.com; s=arc-20260327;
        b=VAXZGokl+zO7r9YA/3HVZVkTSgXxohNT0GAO2zq665EVEqeTSYTljVekASNBhGLkDk
         FO5DIC3POHKp0MiNmxgkZxeLX/nZvjgJ9bPCrS1NHo5X4d2wqvKP/2d2OTr5im0dMl85
         8dB2RwQMje2D0Gcp8npSAus0vHj8ioo/Tz5ILJPIAHMZdrFiS7IQyV1t0eTBaHWC7VwP
         r5iSbexIz0i5nJ7CE1knZ+rRcxzErkMA78oSmGKf4Z9xxN7BfVNjx+a40NFtiRSyAR+C
         7D+8i5zyvVAoqBIqZLj5cpSA7bbAuUQWsJsxSHcPE5HLM6O2aozXuFrmtaKKrSzQ9MYr
         eLRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
        fh=yJm4x4cuPd7LjIQJfoBnGKAp1wsJebNnD2MZSG8+FRI=;
        b=lMn+fPBEv4j3oPcluTpQEcbdiqC0QqUMB8sPm/wMeD7d0LiUUAn0luUHT8WE7+7TW/
         zy7Iix7vGsZLgCT8YrC3zDm8O8Qt8jNdq4JamdkAIJy289jC4hUUkLaa+tBZHCLFoBjE
         M84xALFRbMVCm+ncDaXhwcYVQxjneuSnKwmUJ30lMsJG3kNz2bEu+6+P/IKua2dZK7Si
         aqUWBflPQkWE0Ui+fmLgjeEvlj3PeYSQ4xa2tyzZd3IjpfA+A/DI2Ryi69d0ovLXVCeI
         WOm4lXeMlsvyIUVyfUvA5tFYQvcRJRJ3h5V/7npyBpOyDykA/mKZz8LTL3WgPOOZBJuK
         xnTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259771; x=1797864571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
        b=qrRhqpZMuYqDxLb07nkatMlUKrBXmBf4YB9MR54CCG+RYdo0JEedg1tVLabYX3/9yO
         wz/rSPolMltqWAdlEx6QSM2iqHwcevMLnuMk5UKgmADUmXfSS4H4JPtwdGHHEJZNN2wv
         ea4Nm71OFxfiFDLO9Y1jGh+Hat4Xu75B51y9NvvQIUorSb8q3hGpH9D52tbhArFxLnar
         6GfDagavo9QiuLIcRVZ0fKwbTEEKQ+IiFMcryNSns5H+1I/A8wbNvWsaQIJXFIiLjfEq
         RtKCttjmVtIcufEnGHWg42qCVTAu1AmkjYxHZVGuQq6XWNvLbBtM+ckF0uMIURnaHh6u
         xhtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259771; x=1797864571;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
        b=dhx5W3OKog5EZOP9z00ZG0kCA82WXTFLUYTSg3+EBiUVJZxM6+CNG2Z+FZDT33NcyL
         UGRfm7t35uOlSYQuIAGNKT2hUHOoqoIBrtEeaVE8pRP/y0VcI69CmhczmaDI6L4Xj2wN
         uqYq+kAsF9uDv1c28fTQqaYGc82UFLmWXMlUp58kVuV9tImjeZ6bMiJvGK+48uDRKDtc
         9cFPaTDoQ5uceigaioQcNSVAlTNQlIAe4yDCOr9UV5cEsZN0d2BenrYvRUU7aBco9SuV
         zBfwSpsZJtemYr0luoFLYzktbdiHS9ci/NLafoqlmOd8EBEqP1CUBrdgjMdlHaVayN3c
         7X1Q==
X-Forwarded-Encrypted: i=1; AL+hErEVP0UN6clF4aUaMmsMzc6JV5EDYBugJYo0JHxa9ZZVwqI7RdQVm4yxCdxr+IkKQEhBalVV/bXpm0FlJu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE65x18Kcp3WnYroDfrK54SbHyvtbgCKzBJQS3DJLQpTBSo0RqI
	4b6NFXmoELbW+tiX3M+XGd5bUGol/THJswYquKldZIpFPSJgu8ASkxbCBAyyJjziDMoLYTQXTBm
	RSOpwj7Eq5rs9Qk5HFp+laS+ViqqVWJQ=
X-Gm-Gg: AZFdTZdTBzPB7EYSVm2OuNNKK2M1j5EyGtJBsfCCj+g4G9kYlVXI4i88Fi3miRddBJB
	7hv3Au3gSkgo1hjjEObUDBxLJppO+B5AZF0c2RJYizomo7W88/Xsr29a8q0ABFUTSWzz68Ty714
	jDgvFShXtBxdOCW+v+y19vUl7Mr76xIIgjdnouOoSd3LizdT+nr0ld6NqPHMNlsUA6DpyhJvhQJ
	Y06mxUSjerTv4CERFIYU2QX0JDOVkWkE2HyGkdvnhhljxeYF2h0krBKVMNABD4X9ja5FXCZ4Stf
	Ijo8mrlEa63cYSv+cTtCipbdqUuKd5AZ6tIA73BMpaJdk/bPPCaFTJT3rVoAeHVziP0C813WayW
	cLS+6JlhDldVYsy5dLDt5m3IRt8nRJz/zf8xvogf9NotJXsSxa6HYVoy6sMJJpRMwSZFvMZ3+TB
	WeQYaJ64DNowS4EEMCS6vxWf8kk4Dm32iOQ/W3SnI4gX4E/ZP6UaJKvxazg/+dyJ1Cs8sd/Y0px
	gq1MaM4/VljXLGJ32SOKq0sbeOJMHwa/0SFWe/4oBVQE8P8zdGbjZjJq8Jko0rZkc/AenU=
X-Received: by 2002:a05:6512:224d:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c5122fabdamr2147539e87.1.1797259770450; Mon, 14 Dec 2026
 06:49:30 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112121512.1670347-1-gprocida@google.com> <20261112121512.1670347-2-gprocida@google.com>
In-Reply-To: <20261112121512.1670347-2-gprocida@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 15:49:17 +0100
X-Gm-Features: Aa3M54pCJXF8EB1Sd5QgxQKNHA4CD891AKAvT8EHHo0wysS6KGQ3gN140oOSlMk
Message-ID: <CANiq72n7=R6Lto5v7beUr5Np+qOpW1jajebRSKHCrRhyDvPfZA@mail.gmail.com>
Subject: Re: [PATCH v5 1/4] kbuild: respect skip_gendwarfksyms in cmd_gensymtypes_S
To: Giuliano Procida <gprocida@google.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	Alice Ryhl <aliceryhl@google.com>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-modules@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Linux Kbuild mailing list <linux-kbuild@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 1:15=E2=80=AFPM Giuliano Procida <gprocida@google.c=
om> wrote:
>
> Commit 9c3681f9b9fd ("kbuild: Add gendwarfksyms as an alternative to
> genksyms") added `skip_gendwarfksyms` handling to `cmd_gensymtypes_c` so
> that `rust/exports.o` could skip symbol version generation, as CRCs are
> computed directly from the defining Rust and helper object files.
>
> `cmd_gensymtypes_S` is meant to mirror `cmd_gensymtypes_c`, as noted in
> the comments above both definitions, but omitted the
> `skip_gendwarfksyms` check. Respect `skip_gendwarfksyms` in
> `cmd_gensymtypes_S` as well so that `rust/exports.c` can be converted to
> assembly without `getasmexports` attempting to compile undeclared Rust
> and helper symbols against `<asm/asm-prototypes.h>` when
> `CONFIG_MODVERSIONS` is enabled.
>
> Signed-off-by: Giuliano Procida <gprocida@google.com>

Cc'ing the Kbuild folks, since this one touches `scripts/Makefile.build`.

The series, which is also interesting, is at:

  https://lore.kernel.org/all/20261112121512.1670347-1-gprocida@google.com/

Cheers,
Miguel
