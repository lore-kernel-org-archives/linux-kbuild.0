Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204045;
	b=Ew0t3a9WJcODcErHIqcCkG/aEjNAIMQyhrkFeLNeQSvg5kb4De8lRJbk3HDCANJLXUuW
	 F5M/tHxdlX/7fYyZyO/WpmLVp21wvBG/F/3Atl6LbA5eyY7WfxqXWs8XKOMfbEh6yRnEd
	 NW9wMZkQSXj2+Wa3gd+Gy4gfu+hzzSUhQdyjKBPeTthhlY9uBi2wLgdFUulsBAYXexWHS
	 AJkx6WjLJC8pZWtvnJ6U4xqLjZDIshPr2bzLN3ENOy8i+jZmJWcbyzgpu47W5enftDHmq
	 hThWeSrILAPpry5xx3i2HNlS657r2tWBZ4GBeV+BLMnV122lCCgD47UjYH+YQotlfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MeATGJLdm1RQTKc4tHSg9YckSZ098apy0uvWJJrVMZQ=;
	b=n43xGBwQ7UWeHQprZZz2Qw4ANuPRhWrv9C3A0iUa1DS98+17dLe1L5mgVexWW1bfawji
	 MphNcy4oec/5+n5lR0/1dNDM0FP6u/fBWzWbDg7PrAkDPAPRR3vWQBO4exJIqZAZKX4j8
	 3Q3TtV8WS+1ys/uCNtkz71K3zTI0tTIBrlgZ8MMNUtNbme8g9Gp92SYdw5Hl3idDeymkP
	 CgRgIgSkIAm4C03FhzvcUd/baZdTw1fpOX1SrkiKuB0UxCFutBqIc41Yj794smA+S5/pa
	 5MVX0+f+FMktzps4k3+NXe9CxVJeB9cpl2IkHDv66QKv7hQvcIErJ/PzKPbRhH9RJJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PH2KRc0U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C27B606A31D
	for <linux-kbuild@vger.kernel.org>; Sun, 13 Dec 2026 23:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PH2KRc0U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B301F00936;
	Sun, 13 Dec 2026 23:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204045;
	bh=MeATGJLdm1RQTKc4tHSg9YckSZ098apy0uvWJJrVMZQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PH2KRc0UT+TPnLyMZX9CsLuqx2kHRT4fCbQemXHVpl3qzuDVMJsU5Gi+sUzHGrIFw
	 oMXKvtex4ZBFZrl5Mq790zF7rBXcD5bCj/93DSyxjUzpAz8+x3SoVeStjrF76n/3Z7
	 55kdnPf0tIYWLtYdqn8b4OFcjOftsfsLmAwxqqzXjkqAnS6CxMpl0wuzV9YcYe3lYa
	 pPtH3RTm1bIS6Jg29lk7l1tthoQ6KLQOb7cdcnYBL9ElZ8I/URjalsJAyPDmJpUcRQ
	 9CdIYwDYJQPtiaq1PyCgGCb1GenKeWf7xO2uiSPaV88amwuLLhypeXF+PDaXczfzfY
	 kDm/lLBG6FGcA==
Message-ID: <sashiko-outbox-267434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kbuild: install-extmod-build: Package Rust artifacts
 for external modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Cotos" <Antoniocfa@icloud.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, linux-kbuild@vger.kernel.org, "Antonio
 Cotos" <acf981@protonmail.com>
In-Reply-To: <20261212231949.2158807-1-Antoniocfa@icloud.com>
References: <20261212231949.2158807-1-Antoniocfa@icloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:20:43 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kbuild: rpm-pkg find-debuginfo strips .rustc from packaged
  rust/*.so
- [Low] kbuild: install-extmod-build omits .rustfmt.toml needed by %.rsi
  target
- [Low] kbuild: cross_compiling check mishandles same-family cross and
  ARCH=3Dum
--

commit 84ff4778dfe4983cf5ac590d26d909e040c7305e
Author: Antonio Cotos <acf981@protonmail.com>

kbuild: install-extmod-build: Package Rust artifacts for external modules

This commit updates scripts/package/install-extmod-build to copy Rust
crate metadata, proc-macro libraries, generated assembly files, and
inline helper bitcode into the external module build directory when
CONFIG_RUST is enabled and not cross compiling.

> diff --git a/scripts/package/install-extmod-build b/scripts/package/insta=
ll-extmod-build
> index f12e1ffe409eb..e634355b52ca9 100755
> --- a/scripts/package/install-extmod-build
> +++ b/scripts/package/install-extmod-build
> @@ -46,6 +46,17 @@ mkdir -p "${destdir}"
>  	if is_enabled CONFIG_GCC_PLUGINS; then
>  		find scripts/gcc-plugins -name '*.so'
>  	fi
> +
> +	# Rust proc macros are binaries for the build host, so skip Rust when c=
ross compiling.
> +	if is_enabled CONFIG_RUST && [ -z "${cross_compiling:-}" ]; then

[Severity: Low]
Does checking cross_compiling reliably detect whether the build-host
proc-macro binaries match the target?

Makefile sets cross_compiling only when SRCARCH differs from SUBARCH,
and scripts/subarch.include maps 32/64-bit and endianness variants to
the same family (for example, ppc and ppc64le both map to powerpc).

Cross-compiling PPC32 on a ppc64le host therefore leaves cross_compiling
empty and packages wrong-architecture rust/*.so binaries, even though
builddeb sets CROSS_COMPILE and overrides CC so hostprogs are rebuilt
later in this script.

Conversely, native ARCH=3Dum builds on x86_64 have SRCARCH=3Dum !=3D
SUBARCH=3Dx86, so cross_compiling is set and rpm-pkg and pacman-pkg omit
Rust artifacts even though host and target match.

> +		find rust -maxdepth 1 \( -name '*.rmeta' -o -name '*.so' \)

[Severity: Medium]
Will rpm-pkg and binrpm-pkg strip the .rustc metadata section from the
packaged rust/*.so proc-macro libraries?

When with_debuginfo_rpm is active (the default for native builds with
CONFIG_DEBUG_INFO=3Dy when module compression, split debuginfo, and module
signing are disabled), kernel.spec runs find-debuginfo and eu-strip over
%{buildroot}.

In scripts/package/kernel.spec, _find_debuginfo_opts only preserves
.BTF, .BTF.base, and .BTF.inline via --keep-section, so eu-strip removes
the non-allocated .rustc section from rust/*.so and leaves the
proc-macro libraries unusable by rustc for external modules.

Adding --keep-section .rustc to _find_debuginfo_opts in
scripts/package/kernel.spec would prevent stripping it.

> +		if [ -d rust/kernel ]; then
> +			find rust/kernel -maxdepth 1 -name 'generated_arch_*_asm.rs'
> +		fi
> +		if is_enabled CONFIG_RUST_INLINE_HELPERS; then
> +			echo rust/helpers/helpers_module.bc
> +		fi
> +	fi

[Severity: Low]
Should install-extmod-build also copy .rustfmt.toml from srctree when
CONFIG_RUST is enabled?

Makefile registers %.rsi in single-targets, and cmd_rustc_rsi_rs in
scripts/Makefile.build runs $(RUSTFMT) --config-path
$(srctree)/.rustfmt.toml $@ when rustfmt is in PATH.  Without that file
in the installed headers tree, building a %.rsi target fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212231949.2158=
807-1-Antoniocfa@icloud.com?part=3D1
