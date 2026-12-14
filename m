Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797254635;
	b=uM7Na4t3V1Uoa8zUl+2KjZ/UstCzvt+9VbtqVvDWhOcx3dRUKSfPqhy0UHWAKH/jRUab
	 R7BI198ncLNH2Tm9mKsR4A7QuJr9MPJcfsXzFMz9q+KjKT3yqR8lArMPu/xOtQM7HXGNR
	 T5h64pK1rKQXi9f5lZUDQUNfvOHTDGAQS14mKklncQNoJBCr16YXuTGbiCSsOYcx18tHC
	 j5PG3v9Eh6KtjuNE2Z4XPlM5GuIKjLxVjI5llFewqgOSXrVJQPkpq41Mstb+aJNATBzJe
	 VnJmVMRgi3x9aowyWrfTNCU5P+8wmT5bsJNbPrNZ6OFTepXnQYRlFOUupQ8TM9jKboA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
	b=gNGPSp4PR9Yu3lHBrdFkELQXF7V1zlpbZKL6JiUbInCucOq/KyPhAO0d7ozIyyJ9njWS
	 dQPshQ8rXP8Xh1E4FUKE0hLt6Fb7jZCfSdYscdmDaihG8sfq3Vy9H9SzXGcVWhgyFjxSc
	 hC6oMOuYgNo8FxoDaHmFo9Otg2HObn52ehjqU0wFke6D4vxFlVeQyYRZy8ugvKQz+K7WT
	 pxJU83vmZn2gji7/ARnGRo0D/iMSrpU4M86QOUa3YcV9FSd/cpRE7GhmrEr0ufoGymuwL
	 H6qp+TFXsNMIwyy1J8KCKG8Fibt6C6Ot5NRe85pIXjphY//W7Mcf6RAtyFgkdNls7rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/ZWHqrN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A68606A31D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 13:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/ZWHqrN
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be4716d76fso315668e87.2
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 05:23:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797254633; cv=none;
        d=google.com; s=arc-20260327;
        b=BrwiXOiyVI59+fmYxZjxTBqEGFfHeJSwXBQMuz0AONghfpckhqXrqbwr2Jvn7VZHQf
         LiP2f3HVOaSFbXfly8KbZkzOWSZExs8T9+BrdK1s4MwUkiwLDJM+Svc/NEp8fFMm49Vk
         M/H5TUmJFm2xK0ak7WWkt1DLqZL8UEH0Gz65mD74t3cOwHHDv+b2bcnHBlkRi5+oZE/R
         HnTSlYozGVU7OKjpED6PJyIY9WUAVsosA1s8cToB7Zy1aGNQ0PSNNqODMg7WzLdyNtWe
         6amrPSMQ5QnSCVVJEjTEXmI8mNxT/s0BUIbSVxp8gLh4I6p79aYYYDnNziKlub8Svf+A
         vlkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
        fh=sVu8dqB57bd2L0HYGAsOxTpbdmPwSFOC7HWSNtQFbfc=;
        b=SzYc1hrUCI8AIvWpXMD3LBlSU0J5OyxKHe4U6QkoFLuaMViD0b4CyMViCGgR8ancgR
         5pQS2j+Cb7Rl4M8Ort+XsztE6WaScwO8Oo1xOxOnAGhClic48xYcufkHx0ox8xRZkvLp
         0lyuE5l3uzEfWw+bby7CctWwvUgPzWaCPM2fBWlnysrcOkgLIcum2hH0s3vb2Uv0Rkgj
         Y0FFbsZLOuaPfNGlJuO7KzZvWElmZj7uwnTnfrxHHjWy7lhKTWzltLNmgdwJ5BgaD+Be
         4E3oG6Es/U+7uJ8+BR4vzw+yqY4fFVsd1NSYKVKy7V72aYhBNHKaR7J15mCal1lpdiM/
         zTdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254633; x=1797859433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
        b=Y/ZWHqrNCVsf2bsKgvPS2Z8LxrjTRizOJseMYyevG3bPPoX6IkbXjoFLlwsgQ+zZe9
         /uee6n7dtBjiYihnITljgmZAY4i06+Dux1yUyObwZR9iV6TMEC4/udrmjEWSbyEPGwI9
         EQKzue/zem9QTgRSXlN96CAV3+t4qTaroV5lMZt9H3fXo6uvHwBB0d9XJ1dk6Y8ahTZl
         IsuH1+WQQH+4yKYgNeFJ505zca4dYvW/YIbwUYw+mZ9togzD7wcw8gYXi/Ko9BoY2NTM
         7utzPaJ196YNRwrgrUsqHw86auk+6mEN37Nz2DyFCUb1U8nlN1d8/TxgS/cv/st/C3Ui
         vIeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254633; x=1797859433;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
        b=MXDaIaXUYEbFMPL76ia/IJ45yfk3zK4cBs/urmwP/wKN95r93mKFIFI6JWOt/6Usj9
         np6dSfYj1R9Hvg86SwJie+OIrEEtpqzkk6v+XppDxNjv0vShNvW5CA0MsvWhguH12VyY
         P67S/2loxWEIeosxZYIzNRefFYt7fe180imab0s5zapR1SADTLzdBdMVfBxXEqm4f/mz
         LNqpXYyiKIkdjrkySmRAfu4FIiMejTbc++Z3kji6skMJmzMUKOj4iNo2y2IJZQOF3S6A
         Xc0iTbayD3xj7PlL/J02yEtMZl8bAkubFHP1mhTsgI7nY9GN6D6zJ4O1noW0E1FjEIrf
         K49Q==
X-Forwarded-Encrypted: i=1; AL+hErGqhOCht3UJINEHMBZPFtNPP8wW8AmRvvgnxTiPJdpkXTlqby2/MiwEJRi55zAwb/2sc/tnuvrEXLKNfsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB+AFYt/42OqAHXH06XDTERzbBpirZxIE/WFa6+KdOZkmDjSgN
	4BQsLwuWPNmclTyetoSAbbNOK7ISeGuiyc0oIubEs8UpMJvWwaAfaUdFBorXV0z40COxgb6HLqf
	6JFf2ZHj2TiwWRX803XYuy2Bctqbq7XA=
X-Gm-Gg: AZFdTZcxuFkyil/OqLklNxx6QNRf3cq5ZTRUKCTo9R+t/kcPPaV9bSgdukeGHSDOkUq
	oXtjXihJSiD49cxoGih5EHxcMoocRL4uVBxD3Jcr4nFwN9Grn/pnctpc0VwH4CZS4+DpUJFfYu4
	APM0NZbP9dyVYgb9BfKmxBKMOagxmk+f+UaQ8D0LBv9q9plaTvYjikHWtYd6h9ysr0aNzjHAztE
	uQKJ5H6WFZyv9yF6xJJj5ZvmePpmqmWEtXSDfMk4TDZTnriFw3wB5vGdJpmkm0rg2NDh/xAarNK
	RKzND8O8j3NhVLLY74yHABFCIN2n+ZvrjD0q306Zrn/DjimbhliH9jb1GhJq3rSH4W7UzO3wGBA
	TmXWSuL+Nl5dm/coiABni9QBumPBGa+eWJijj6YGXiT+JA4Waap9/WmKGslbHl2T1ykZdi0Oe44
	tYhNGgigJoBXbmWAidrJw8/nIKtaS2zqTi5y9kV4xSoe5hQ4MU4sQm0VKNHn20Prcx0BrOuEc/m
	9W5FNL6K5kQOrLEg9rUTC9PzzDn+DfqtyEiSNtVm1D/kLzFH8saSJtt0iHv7j1EDbB3/0ybzqDg
	yt+ucm+OAio2nw6X
X-Received: by 2002:a05:6512:2528:b0:5c3:a201:eff4 with SMTP id
 2adb3069b0e04-5c50df0e8cbmr2430922e87.6.1797254633100; Mon, 14 Dec 2026
 05:23:53 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214021223.716905-1-tomo@flapping.org>
In-Reply-To: <20261214021223.716905-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:23:41 +0100
X-Gm-Features: Aa3M54ro1Oz1FxQBmShOCcuOf7BRyj2Q1Ricnys_TmO4jJWtn0GP9dJl3Xt4MDM
Message-ID: <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
Subject: Re: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>, Russell King <linux@armlinux.org.uk>, 
	Ard Biesheuvel <ardb@kernel.org>, Christian Schrefl <chrisi.schrefl@gmail.com>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, arnd@arndb.de, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, guptarud@gmail.com, julianbraha@gmail.com, 
	lossin@kernel.org, nathan@kernel.org, nsc@kernel.org, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, linux-kbuild@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	Linux ARM <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:12=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
> example to format integers. The kernel does not provide it, so the
> calls from core are redirected to __rust__aeabi_uldivmod(), a stub
> that panics. As a result, printing a u64 value of 1000 or more, such
> as pr_info!("{}", 1000u64), crashes the kernel:
>
>   rust_kernel: panicked at rust/core_builtins.rs:92:1:
>   __aeabi_uldivmod called: `u64` division/modulo should not be used
>   ------------[ cut here ]------------
>   kernel BUG at rust/helpers/bug.c:7!
>   Internal error: Oops - BUG: 0 [#1] SMP ARM
>
> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
> from core are redirected, so u64 division in kernel code still fails
> to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
> and the remainder in {r2, r3}. A normal Rust function cannot return
> values this way, so the function is a naked function written in
> assembly.
>
> Naked functions were stabilized in Rust 1.88, and the attribute changed
> from #[naked] to #[unsafe(naked)] at that time. The minimum Rust
> version is 1.85, so add CONFIG_RUSTC_HAS_UNSAFE_NAKED to select the
> attribute.
>
> Add two KUnit tests on ARM. One formats a u64 value. The other calls
> __rust__aeabi_uldivmod() directly and checks the quotient, the
> remainder and that r4 is restored. The assembly has no branches, so two
> cases are enough. In the two cases, the high and the low halves of each
> register pair are all non-zero at least once.
>
> Any 32-bit architecture has the same problem. Besides ARM, the only
> 32-bit architecture that supports Rust is PPC32, where core calls
> __udivdi3(). It is not fixed here.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Applied to `rust-next` -- thanks everyone!

I have added Cc: stable since we would normally backport a thing like
this, but it doesn't apply cleanly of course, and I am not sure how
many "real users" we have for arm32 in LTS -- up to the arch
maintainers and interested parties (Russell, Ard, Christian...)
whether they would want such a backport.

By the way, with recent Rust versions (e.g. 1.100.1),
`test_u64_formatting` passes even with the old panicking way. `{:.3e}`
seems to work.

Cheers,
Miguel
