Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143611;
	b=ZNrdhYo3c1lpdFZZgQK3h2tWFh60cpzzeMO+bTYNloMKcKicVpTCz1W4+SOdaja1OoZ2
	 XtJ/mSrultvr126UAOjOSK/2/9YP5D4rHrpMAkhLLjjyXZgnqnJk+99cwb2q+Q8iUCEyL
	 A8ZDxrWWZcWPEahayr85gAEF+8Wp5ZlXPX1CTI9JDPBo5N1J5dN1HQyuhgvsDppyzEt+z
	 K5K5n/YgTNYxOY5jbgtR+aHWBfM6NTmmZtpuWZwcn6DomNUMNd3s+geq8hEZoQRQ/CZ3g
	 a+bUfIrBlpj5Jfis2tLLkzWYW5u3vHfOUuTtyLnYYLUc0eG/kSA7Jy/qOwRMQG+gZpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
	b=N2RFd5SpaDzkt2LGL7SlSGSnTp3aW7RMPd0VlJBRf2cBpKdnUcnJZI7DUnnDhXEBguuY
	 QMpPIiJu7NL1Pd4ALoraEBfv036sjABcYkmFdbkv90JJ6DvzfOh6ZYtjG4LVcIZRFv+XV
	 rOyu/byXx2QBQ0SgVMgrCAosAKhpTyUFkIh8MITurtU90V+KAukI9CMVMGtyIkI8vcB7V
	 vQX+h4dMf7HvhaWd6AWycvPacdXIks7u5Lm1YVgq3OLoadnvUBxhqoK4B/PWT6wAMDgLa
	 TobAhiw2S6Vs3dvDUAa/WzaGoO8IaRiQDwT+vHgszgajvWjlqaQgOyxqiJgPOX20ePQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DFG/2SiQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DDA606A320
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 16:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DDA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFG/2SiQ
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so228774e87.0
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 08:46:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143609; cv=none;
        d=google.com; s=arc-20260327;
        b=sSwqwtakzBI7PGDyAkcvyqO2/HpzPgdjoPX9bdp1thBWZCQx5QYa9zi0sR9belw7Ix
         DIsFeEndIhKI3j8J+Wh87LqT5Vn2a9mBzI6EOdcGHZViVXdsAXWjTzDDvBrZHONjjfZi
         YCMmbPAPGJk4WjPrtV25i2aFwyZxMf2D4TR40/TMWSqBLvbEyyYaXfHuJRdGyzMwBi1+
         7rb7z1e5nKUqzLQZNdAUBikw96B3VRdO1rDm/G2md4aKSdNaKeKGIOklI0Hha1Z1l0xM
         468bl2TK9Xrig+pxEl/arurl/rHDu51I9e1zYRmZlXWN8M+LjoP74Vh32FSUgXDJkall
         QouQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        fh=Vxe7T/qTDFzOKzTY2LiMUi6NsGvpqiFSog3WW867NY8=;
        b=MknrWXNhwvtDQ6OjMCy0L/B8VqW6OkL09A1ETw5wpSQTnzu0n0UdBnB0Ge2fPxq7/+
         Iggw1xgI3FUKsXHo439RPocT5akrpc0bM+v67R/z3bvdPhu/wb5PEXbd3dCC8v/BVXpn
         +kAlKJV4ThCyrLQX9dZyZbLm5PYNtXMRqiMV5idQ7bR8DU/ZTyTrbbGyofE1BgXD+SM1
         cnLTwKddqW0echfLN8oA6EK57MYNwuj0sYZO1XKlcr2Spx5LNpUTCkyYBc/ys65iyEIU
         inqxnbEkqXUhqhkkg5Z7sH2oNCY1JtnKweLy6iMkYEAEcYneQ3f45AjdOVxTulqV5ElX
         yyEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143609; x=1796748409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        b=DFG/2SiQ4gxjICqtQHbtt5RgV6XkdX9NdD3s3tvpX88l9GGSxlObgtlwQvQH5APCl0
         Uhfq6MY0aqFrYm5hi616FQcOvstvOJOjRbBHZRVg87EiPXm8U5m5Ko+IDyYcm+YUxIWm
         VgN9jSxZ8R3g86i5jdeUeNjQ6se2/5kIXF8scGQW/dUSJhVPtcm3rJNU1do7aTJ0ieff
         FWfVt37pUW3MmWeKkA6XSlWYPKDaCo3OXx3anFMg3o4J+M+YmKTwMos6IULZpPuoWBEk
         exo6fe0miGNULhqoRiInyaADI2NhUKodIiLEjhoHX2m7MJ15YHuvlfIJFzeOnQHCDaHj
         WeaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143609; x=1796748409;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        b=TGIFCqLLKMo6U2i8LWBEJvww/kMyWbXTFQf0vtO/zz+AXh86NPWLl2yNtJMCPTvLpI
         RK/criBi354QQ+ppOCctPr2ACAbo8iRzX9kgCOoSdyAFBA/OW+Wh3a5HkaAMC/Sq8LJ6
         UZyPpEJ+EzjlYKiqw8YrBgB/sFkmoeDkipREkNmpwEVgYzDqTXzHKtXvlsXpBL8ik92i
         e1sCbLrkfdI3m3PpyobLU9e1gylzUU4oz9AvFgCd/MvpYWNkWGUtM36svGdqsbdN9SbE
         rSmvQRrWb6uuAcS+l5iAG6WXnAEpzJIo9u3qJsOR4YhtOQF7bd1uZTeFoa/0su82Dko4
         IbhA==
X-Forwarded-Encrypted: i=1; AL+hErGXWEFpVpvszfAvRk29T+Zv7WfYpqglKBrEuatLnWbZRct39CqjrXg8J7uPGfi6y9fq7b2SkuVbONpVTTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9NnZ86QVFLI2LDREdAOmZ1m/V/H5fKII/JR0b37li+U++pkG9
	0awuTvNLqEv+5snSN3zbpbYhpNT0enseJXelDzVvgzrUWVP8qo+EvoSp0EwdVc+7i4RKxSe1SYY
	2hIP0Ii9irqkUOvU1EfimxD2P0TLWKco=
X-Gm-Gg: AZFdTZcItwEf3o8+v+eWpGSJUwwHhQWv1xjOK+saOR8D9cIz2eHspQs0IeLmw370Nfq
	VUWMVEEr8NZGoo0MLMokzv99bMkWBS/t5rVhJqY7SUplR0QJpGIiUG92OpvqNS/GzM63PejH2XV
	bM9ggdA97mGqdjPz+k1tsUCvxwPf4fB3eA6qVUiSRJ+aWNMCWVjx+I1Q1Y27wzTEVgzKRIB/zAB
	/40c6x125NR6da3lgZqlqTyqb1IfQaSXGEq5TxrejizHApERrq0/YbrNn2rE5jDx5/byoJJ6oNC
	3IBfL6tZdZ56Jt5kJ/tyXIBVsjzG8QKIBHO2mySTqvd36MjNSTMk5WXf/NDrEJpnBmUWdKV6217
	Zv/zrEYITRvJsH91c2h2XQTFe7UCaS8MQbYzxVP5W9xiLiiz8gRwBZhi3HrPsDJ68xflCCSNF3A
	55+qNHP8TD+0oykErs6f2dN/4vGc2BtyVNOjww00gpaUtN6jr/8AvPm3oyKidbIcZckcuTPgvvo
	BrmQ0WLYuHqhwDnqc+vJlbTE0ikLx/xetcb8+C6dkvhWZjZ/QhIt8qMBAZfG8DDoPzeAvjx
X-Received: by 2002:a05:6512:2381:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c1bc69bf21mr13477490e87.1.1796143609151; Tue, 01 Dec 2026
 08:46:49 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-fix-rust-build-error-modversions-v2-1-1c2271cbcab5@gmail.com>
In-Reply-To: <20261119-fix-rust-build-error-modversions-v2-1-1c2271cbcab5@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:46:37 +0100
X-Gm-Features: Aa3M54pcNWRbmz8FBiULx-gALZ8K5fLNt-1awAB3CpY2xrjGjYuUcNOOX-wLKEk
Message-ID: <CANiq72n8uwO5ST7Rw3ihFnpw5F5-=D_Akm=YERQHbmw2A1syJQ@mail.gmail.com>
Subject: Re: [PATCH v2] rust: kbuild: generate a symbol version for rust_build_error
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Matthew Maurer <mmaurer@google.com>, 
	Masahiro Yamada <masahiroy@kernel.org>, Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 11:19=E2=80=AFAM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> CONFIG_RUST_BUILD_ASSERT_ALLOW exports rust_build_error to modules.
> When CONFIG_MODVERSIONS is also enabled, modpost warns that the export
> has no symbol version and records a zero CRC because the build_error.o
> rule skips gendwarfksyms.
>
> Let the existing Rust library rule run gendwarfksyms for build_error.o
> so modpost gets a version calculated from the Rust definition.
>
> Fixes: ac61506bf2d1 ("rust: Use gendwarfksyms + extended modversions for =
CONFIG_MODVERSIONS")
> Reported-by: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1201
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied to `rust-next` -- thanks everyone!

    [ For reference, the warning looks like:

        WARNING: modpost: vmlinux: EXPORT symbol 'rust_build_error'
version generation failed, symbol will not be versioned.
        Is 'rust_build_error' prototyped in <asm/asm-prototypes.h>?

          - Miguel ]

Cheers,
Miguel
