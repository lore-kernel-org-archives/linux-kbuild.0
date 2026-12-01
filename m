Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143764;
	b=BZTByiWBOja77IyEUMduhqN4AilArpImq7B2VxWPOzv4wE9yJtCHk2SbQalZOxkIAQwx
	 mpGWoM1eYDjPw3Q5umlZbN5aRT5t2z4rz4Rpc5m4lSfIkL+wf6f+OxDzwznygmiplf3/J
	 /jWzwytX9l8crpE3Dt5CQHgJJsnNg9ii7QDeFGyPW/QZZPkBTdVZxUoqeI74L2S3veg/g
	 HtMQ1vr0J+yTq1Qa7vpwl7Db7fiQJddzovxEWGYHWcjkfXWBtL7SSG/G4GrSKM8cCg86u
	 P2zKYqi3JcE05+1ETcX5+aDrXZOb0k450sSUxlJilfqnLU3UjTwzhIYNAHUWEys25Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=uq10L6J63EL02RHJ2AkOrICI37GVOTZ/UwFt+kEhMp0=;
	b=t7Bzx94yjZBMCGWxq1cISbc5dmGnzwKVWLp3HW5nKPnP4+fHHfIeC9xSOXU61r31dPUu
	 poH7drWwkgoLEFF+OPuM81xZSj89gQ+jsD+3O2ZUaLwreyKWBiCAvloSYT1uUQOzbHObt
	 XO+y6t2fk+TuUZdhSXw87PoHnDqDzxbfC2YA2lzIV5EhrKFPbHRgeMeJuo9ECUjwY3ldJ
	 J9owqeK/SvoCJd6YMiVThg5fUF2PdcDhnn/17RX6xH8+tZMu7nSENVRP/ZYSgKGZcP9U7
	 koYTEgSho5uIoPQQ7BoHjZRXEldQ0LZcB/rBcrUHRJVclkaEiuGKcmF5a/yy8ZTtU6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Av5lD934;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE05606A320
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 16:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE05606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Av5lD934
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so242690e87.3
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 08:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143762; cv=none;
        d=google.com; s=arc-20260327;
        b=tC8Iiqx0dqLlOu4MsbniqTRshwZ70fFl0KHOKTfvktBFBMaem84gb3Cp/liK1fiMIR
         Oi5hPA4fkL1mBJsuGzLv1tHOyy6P1W7Hu+ffaMqJ1usxAZ4KQIJbuxPkNlCa/ELzS0ZY
         AuxFsRs97wjv8NLXllP0wl+aT3GauFEuW6ZuDhT1O0WnqG956sQJNs7UHF8/k0X/wqdk
         VDHZFQ2H5MVC0Hu8I0kALd8GuwbAxsH9ZFE9LGGmcHZFfcNreAASEYbbpZCHp2ZAc4W3
         SVP43noSkT9LE6REiBpQ9Sn6kNGyVRrIdGk5sMVUHAMKU1J9YhAbQEJKehZzczwlFv/L
         J9Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uq10L6J63EL02RHJ2AkOrICI37GVOTZ/UwFt+kEhMp0=;
        fh=mRivK31O2v3ZA+zB3IePOdmhNOWvJl+31gfQRZpCUcg=;
        b=MPkYSa8poOJDVhHMfZ1Qx+zQhbsIwIa/ubakuyxZ3gFY3UEgluoFT4EZY8J67Gpxph
         tTAR4F60Z0Sz31/CHaqRQUoUYNS1j72ghT5UZA5NIb5B0VQHRRJgdLlM7AvOxfNgPUIb
         z7+aE1bxREctoJ/8JRHa0JyJFJwlYu4lm7ovVJckMcRLCjpSpbQ3VmEFo11gSQ7v28HX
         2h2YIoWKMsRNQAe4lvBHjHfFIHqPvzbIJV8EGOXzpxkBaVVw25npC944Hb86pJff8Ytl
         aYompXm0E6T0naTEp1eXkVIP5UjHI22svYqaTqGJuOWHmQNLwwVx+vok/Q1/qo4tdgt1
         tm7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143762; x=1796748562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uq10L6J63EL02RHJ2AkOrICI37GVOTZ/UwFt+kEhMp0=;
        b=Av5lD934Mx9aacvhXh6jy73A6N6WZdU1ZdgU8/2OCZLUeqzzttEVgUVLb7dpO1kY04
         KI4T8KWdOYOXrjNeyDKteXMghnmFct2b3lLhFxYO+AfuW1Q0DNbiRWDsHrVx//hqM+jc
         UuFwcRLg+wWhAZuicFDLIWyxmBMLWfO3yNfmWuUr2c+d0kaUIq8WlZxeQHILEBUArPGz
         VT9Gly8l0Poc49cvUt6+XAl6pugAtaEPTrhfaQww+rq/1yrvpwaiHOfR70FanjfkTkOL
         XHqX/FY29XkJ2y/4vAmdN6z/DEc0Px3npChr3G4vBoBNgRC1z/0R9xPx9tGNeJ6A2+Xs
         fY1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143762; x=1796748562;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uq10L6J63EL02RHJ2AkOrICI37GVOTZ/UwFt+kEhMp0=;
        b=Mo9kCRSRdx6tiThuBXV3gJiIScXYfWX1QuXhG6pN8qJMAQJRDugntV70IrKi6lgj7j
         ky6uRtYYjxWsMh5H4REPP0GJeStMZ5xWD7vZZ1C1DIWAnRdmxTwKdSAcDXnrILOVeDIg
         kvvsW0dXom7x9bDN56O4slmsvS7VWttxHKlFyf6qLQUq7Rb6z+vSAhWDf5rH93v+WRLz
         W6JETsaIFV5Xd+WX1tNZ8xYBVTjEU5s8U6UHZKGMqbKhbZMD4KxKPy+3rT2CxbvIRec7
         YWEWJOXqruvzy1r8yXhd/7V7UBwyoxYFJlSxaI0s2OXpTl2IvKdVnuFU1NgoUoUocVkB
         xZ3g==
X-Gm-Message-State: APuU4Z/6jo/2R4cY7SmExVS1flwUN5/DZv9UUe/yxWvGBmesWwDnq4Sa
	ZDktczasvUuWL+AfrgUGbCo4kfHTIhYsVWhlAUSDy494TcXLSDvRBp79UnFyJRgyTExzIsd5Mtl
	0Muz6EmNhdRel0SrPrxZAM0BbBNDHfB8=
X-Gm-Gg: AZFdTZd7dAri3NOf2+GbXM1KoKmlA3NXSsyHfRfPjeIpefhOOhQZzeiNqNZz7zgjXP0
	7Fjz6yFqfoPn2aQwOlyxwUW7cYVNiQQ86fTdOUdFV1Md4KFh5PDKojRHrhdDC1h0/CCP1rjlkeS
	a6+ynTmV3MJBf+oSCtCbOqXjj+NDtWAArhC3qVtCkK0xDWVdjYMOWD7Z2vozu9FBYZO4llzwa2h
	TBr6VejiVMvN7wJSAit/kpAYSVSQ1pH8AjkJh/du+5zBpRq+ivywyoR0hjqJw3bjgr9VzHHdwnx
	fIGUeqMXUiZALTzNBftifnNODf/KoYP4XIjLch+b5U0emByTStl0HxXSlfMxWO548TvKLE63T1/
	vXCFkoC3vl3KAH8AXCNxiXBfGPII2zIpSK+LKUR/25e2fXy3mW0oCX/OKcVutUvLAHFiM2qDLJX
	/s4BiL1sumVGQm1dk8gm9DzCkiecIa+vJ6lWzX422Q6snLGSY/77Ltok6hjzV+RkoAug7v9f2GQ
	2FUss5vnsVzYAiwLa0Jyxp5pdO/NnjWTY04PcULr9wLAbVkEysdHyBIPzshuSelXoacBtTB
X-Received: by 2002:a05:6512:6c3:b0:5c1:4a47:b86b with SMTP id
 2adb3069b0e04-5c1bc785b7amr13260940e87.3.1796143761805; Tue, 01 Dec 2026
 08:49:21 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124074138.450793-2-ardb+git@google.com>
In-Reply-To: <20261124074138.450793-2-ardb+git@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:49:10 +0100
X-Gm-Features: Aa3M54rzTIl-Cn_loklDg-wF3WhVp8biWN9FK5aLE1q7ab_F2Dgy16tTdlqSzHs
Message-ID: <CANiq72=q4FPpc8bu7961-m_3mSj6VEh2OHhw7Fgx2rNidsg0Gw@mail.gmail.com>
Subject: Re: [PATCH] kbuild: rust: Pass $(modkern_cflags) when compiling
 inline-helper bitcode
To: Ard Biesheuvel <ardb+git@google.com>
Cc: linux-kbuild@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Gary Guo <gary@garyguo.net>, Boqun Feng <boqun.feng@gmail.com>, 
	Matthew Maurer <mmaurer@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Nathan Chancellor <nathan@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 8:41=E2=80=AFAM Ard Biesheuvel <ardb+git@google.com=
> wrote:
>
> From: Ard Biesheuvel <ardb@kernel.org>
>
> When CONFIG_RUST_INLINE_HELPERS=3Dy, rustc emits LLVM bitcode instead of
> an object file, llvm-link merges the C helpers bitcode, and Clang
> compiles the combined bitcode into the final object file.
>
> While rustc receives $(modkern_rustflags) via $(rust_flags) and the
> helper bitcode files are compiled with $(modkern_cflags) via $(c_flags),
> the Clang invocation that performs final code generation in both
> cmd_rustc_library and cmd_rustc_o_rs only passes $(KBUILD_CFLAGS) and
> omits $(modkern_cflags).
>
> As a result, target-specific built-in and module codegen flags in
> KBUILD_CFLAGS_KERNEL / CFLAGS_KERNEL and KBUILD_CFLAGS_MODULE /
> CFLAGS_MODULE (such as -ffunction-sections and -fdata-sections under
> CONFIG_LD_DEAD_CODE_DATA_ELIMINATION, or architecture-specific code
> model and relocation flags that override defaults in KBUILD_CFLAGS) are
> lost during final code generation.
>
> Pass $(modkern_cflags) alongside $(KBUILD_CFLAGS) when compiling the
> merged bitcode in both cmd_rustc_library and cmd_rustc_o_rs.
>
> Fixes: 3a2486cc1da5 ("kbuild: rust: provide an option to inline C helpers=
 into Rust")
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
