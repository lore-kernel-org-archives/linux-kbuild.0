Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993430;
	b=kbDTjjWAGHzSQCB0r8KB+vUYxVVX1UHPbSLN2KqauVAc8FQ/Wu+dtpRAgucm+J4+IXix
	 +QxRPMs2C8Pf81KM1Ap3byjE8su7Lo792zIXK0MVBnzDFsGINLX97lGkPvxpsMeQI7SkX
	 BQ+sHJ8PYO65Aoa23Ni/iw3HZMue671OZSSCNoahnnofthrZ2lh+UyuQduFa4K8QOD3cQ
	 2bt7sUax4ZcuEiuk5qkybT6KqX+d5sXs9C46Txcodt2to6/3x4IJXFvW8wRnL74F5+68w
	 6SVg1/azB3zdy7uaFN+3ZbDmcXI4fhN8i/L5fO8+MNiImTeIuhlfoR+T3I2BRIZu1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7q7hgxmD9jGdsCTP35DYCAJqquuB2zx3f4b5Ab8+Wxg=;
	b=xI587u/uj+iUeXskWWPwkf+bX7Z8fBAaLxRvoBwJObYdWN3D/l9LXjOgxbRddBKkJJiq
	 GAurMux3yKacEPKKTwOvILlFKCCB/HMXbnpPU82W+MF/NifnXSyUDvXxUAs96ILnXV71j
	 QZ73C7ZZWzjDb06P3zmTJSrGVmnDWuceXJgNoQTf9eI/RsNhx2QlI5q/MXchxMtbndBeJ
	 nihMVP39oD0GdVx4KNnXpXptVjaZnZ9c6IJITRDENJep94ZaIfoH2bPG2FkSL8lqgWL1f
	 1I2Yux/Ho3QFrfVJIszqREAYq70JRPrBphQQm+2QM76koIs5haK8+GnBtrMUrIP2qhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AVWh0mqd;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F999606A31A
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 12:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F999606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AVWh0mqd
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e37b35f721so477160f8f.3
        for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 04:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796993427; x=1797598227; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7q7hgxmD9jGdsCTP35DYCAJqquuB2zx3f4b5Ab8+Wxg=;
        b=AVWh0mqdrwsBw9usr2q5B8bJh18XeZkQo/XTAcCb4Axa2iFGRrI06afXG6VRl4nlra
         IxDDcvQv9tiUBHDwzFzJKULCtXyAQWb0Ol8tMWcCdH2YNdoRXzwueY1GY70O2DJkmoM0
         1+bwP5dlRdv4KrX/yehEh+8XQiHK2QaAef7HwaKUOKnJbxn4CxvJnZuSXm4Pe6JKvscw
         /uFz9cU8eZCtCPhvTz1HG+N+8cM+gnt49Sj1CeIQldnC3KTrDtwyPYTOKOQNA6JtVaHD
         3hVigbVwfEmYHws0XZUtn0ZjFKXZQaFrmBQiR/xvWPCL2UHXK5yKbBqoZmH1C14m4B3C
         Vs3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993427; x=1797598227;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7q7hgxmD9jGdsCTP35DYCAJqquuB2zx3f4b5Ab8+Wxg=;
        b=mtIFEm81RQ8itxnMnWI3ZTk0gHnczmdfoiUB4qeN9ckOgoxi8ZoB6/y/iSg9qS8JqQ
         LMDkGG6FGdN5C2vGcFmKZzS6nbjXcYcXra5pfqf2Sa9MWQdFbcTZZUtHpG3WjnNAUhA4
         ngyNogM2bXFQEhuIvh2LC4ER+w/i/vcxvyX7EyxKx1xyjI0dwQ7kO73rLrUjnY9fWBq4
         6b6LGcetFY94Z8mCcoJQOVqQ4L/Q69msTS2+ZdMWyS/eqoECWxCcdJaVmB7Zxq1hYPwX
         Kn96Q/gxUEVerGtNyLZAHW9UuvTAr5Q4fu4Fl10prmAuq+ngYbrrygS4QeTqBcNuEPa0
         xz2A==
X-Forwarded-Encrypted: i=1; AL+hErHEWtOaA5tr0AE/r9R01OTZjxeo8YKe5ejAiuk/cL8fWi6w9RPTKsTIU8IXnLGlPcdYeAQR/nARUkDIgzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGJzSYz/Bbk4RcafZngr9paBXhqvXMPu54HnAMEjBPLVACcGlw
	ilKMs43fi+xtoJNnpXVZRFXPr3rabsQpgoVcG1s5YUJf4nPe+T3G9RGWzeO3gRYmbSj85FDSA7c
	bGdbvrRD8su+6KoO4vg==
X-Received: from wrbdn1.prod.google.com ([2002:a05:6000:c01:b0:4e4:46f8:6b70])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e012:0:20b0:4cb:c4a9:d4ba with SMTP id ffacd0b85a97d-4e339d664damr3248513f8f.2.1796993427433;
 Fri, 11 Dec 2026 04:50:27 -0800 (PST)
Date: Fri, 11 Dec 2026 12:50:26 +0000
In-Reply-To: <20261211120006.199386-1-tomo@flapping.org>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211120006.199386-1-tomo@flapping.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211125026.517049-1-aliceryhl@google.com>
Subject: Re: [PATCH v2] rust: core_builtins: Implement __aeabi_uldivmod() for arm
From: Alice Ryhl <aliceryhl@google.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: Alice Ryhl <aliceryhl@google.com>, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, ardb@kernel.org, arnd@arndb.de, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chrisi.schrefl@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, guptarud@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux@armlinux.org.uk, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, nathan@kernel.org, nsc@kernel.org, 
	julianbraha@gmail.com, linux-kbuild@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 09:00:06PM +0900, FUJITA Tomonori wrote:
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
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Looks good to me! I checked the AAPCS register/stack handling, unwind
tables (.ARM.exidx), Thumb-2 interworking, and kCFI/mitigation
considerations (this is only called directly, so no kCFI preamble is
needed even if Rust+CFI is enabled on ARM32 in the future).

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
