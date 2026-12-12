Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076888;
	b=G9EepdXCb68mEfKFyH//xm7MmOzZxla4O3lLbBs/O7mBGKqK2VXFqDaHojVi7C74vQTK
	 3m9wwiF5/RaI5pm/7EKN9+pQJyUfVqOaj9t6wN0N5iHUY/1dBfDsx6K9Atx1tXNnJDcv0
	 ItUQquSBtUC7KDuUT8Rgq314Z9tjgSSOpJszV6rhxJznrrP5KHa7gqOJIygKzHaHEGt+0
	 0cTivdYoH06ql7p3Jv8vLE+ahvQfTF9nARQVkz2JkHgD9XCeHJS0X1LYZbHRNzBKtUrxG
	 x4CbPCY30ExYJ+afYbFAAtz3zi+DC/qd4W6oXa1JYWkF7bQsooek6ZiC1RW0n48728w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fff02wgllodSaHl2+jA19mP4Q3cc2w+apRNBUjqBd6Q=;
	b=OpD7CZdtSrpOj6T1J7FPdKx/8UR4GGmIN5xG159UtXju8c8neuTl87n2jrtuWEVVez5A
	 u0aho0i5NvIl23RoGNbm/dznWkODiONK1gLGX8DLrF3qh2PhixLD913eYa4DvzOcYf+TC
	 lipcJf9kgDxfLFCc+uQBgAEdxlUhFwNA97NmQCBG35++7N3Klqnv9Tnt0ZoRFGgHZIns+
	 Vm2bYOF68ju8EKtCT8ult3A3yPkLZpXxm/QYCJ+rfEAp5W3H25qDM8NtS570AJA67s2TP
	 QGaXxNXheEmYH5tKgMvfEyRVuDMkzGbJoTS5trVp3J/1NmnVB9LbwMWhx2rYVXimWYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aybrTQ7n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63799606A31A
	for <linux-kbuild@vger.kernel.org>; Sat, 12 Dec 2026 12:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aybrTQ7n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4001F01562;
	Sat, 12 Dec 2026 12:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797076887;
	bh=Fff02wgllodSaHl2+jA19mP4Q3cc2w+apRNBUjqBd6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aybrTQ7nZeUvVH8DcOXXWTkzIm711ZM8sGDL20j9FnAH/+WOC2ubq+XzpTMhKaWYs
	 qCAd2r6FQAp1R6M/cooQ89t7vpnTf5Y0ityJZKniCfw0mOcch0OqhLlakWA2wEiMb5
	 fW4VH7O/TVX+dvT9s5Rr2gwOVupg9NjGVhRAfevRuZu3pZIhdsj8xlL/UrQEYj547A
	 xNXaJymREC8KgbyVBJe6S9kFDxxuehiXGwrr4o2weqtlZXys1yXG2XAJ382QJl8yUJ
	 pMoIqBawff1avPUHyLAJ89pyqt7mz5HJOxGRqX+v+7f4ei3P6IHQVIsaFRxi7tVb4u
	 tTEzdjtYKNSIQ==
Message-ID: <sashiko-outbox-265503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
Reply-To: sashiko-reviews@lists.linux.dev
To: "FUJITA Tomonori" <tomo@flapping.org>, ojeda@kernel.org
Cc: a.hindborg@kernel.org, acourbot@nvidia.com, aliceryhl@google.com, ardb@kernel.org, arnd@arndb.de, bjorn3_gh@protonmail.com, boqun@kernel.org, chrisi.schrefl@gmail.com, dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, guptarud@gmail.com, linux@armlinux.org.uk, lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, nathan@kernel.org, nsc@kernel.org, julianbraha@gmail.com, linux-kbuild@vger.kernel.org, "FUJITA
 Tomonori" <fujita.tomonori@gmail.com>
In-Reply-To: <20261211120006.199386-1-tomo@flapping.org>
References: <20261211120006.199386-1-tomo@flapping.org>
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
Date: Sat, 12 Dec 2026 12:01:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rust: test_aeabi_uldivmod() breaks host rusttest builds
  without not(testlib)
- [Low] rust: generate_crates() omits generated_cfg for core_builtins
  crate
--

commit 7ba5d906106bbc52236dcb561af1a8c3ab5cdc41
Author: FUJITA Tomonori <fujita.tomonori@gmail.com>

rust: core_builtins: Implement __aeabi_uldivmod() for arm

This commit replaces the panicking __aeabi_uldivmod() stub on 32-bit ARM
with a naked assembly implementation that calls div64_u64_rem(), and adds
KUnit tests for u64 formatting and __rust__aeabi_uldivmod().

> diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
> index 5eaabff876015..2867228e64360 100644
> --- a/rust/core_builtins.rs
> +++ b/rust/core_builtins.rs

[ ... ]

>  #[cfg(target_arch =3D "arm")]
> -define_panicking_intrinsics!("`u64` division/modulo should not be used",=
 {
> -    __aeabi_uldivmod,
> -});
> +#[cfg_attr(CONFIG_RUSTC_HAS_UNSAFE_NAKED, unsafe(naked))]
> +#[cfg_attr(not(CONFIG_RUSTC_HAS_UNSAFE_NAKED), naked)]
> +#[export_name =3D "__rust__aeabi_uldivmod"]

[Severity: Low]
Should scripts/generate_rust_analyzer.py also pass cfg=3Dgenerated_cfg when
registering core_builtins in generate_crates()?

This is the first CONFIG_* cfg used in rust/core_builtins.rs.  Without
generated_cfg in rust-project.json, rust-analyzer on Rust 1.88+ with an
ARM config evaluates not(CONFIG_RUSTC_HAS_UNSAFE_NAKED) as true and
selects the legacy #[naked] attribute instead of #[unsafe(naked)].

[ ... ]

> diff --git a/rust/kernel/fmt.rs b/rust/kernel/fmt.rs
> index 29582b053ab1f..abbbc74d729df 100644
> --- a/rust/kernel/fmt.rs
> +++ b/rust/kernel/fmt.rs

[ ... ]

> +    #[cfg(CONFIG_ARM)]
> +    #[test]
> +    fn test_aeabi_uldivmod() {
> +        extern "C" {
> +            // Not the real signature. It is only called from the assemb=
ly
> +            // below.
> +            fn __rust__aeabi_uldivmod();
> +        }

[ ... ]

> +            unsafe {
> +                core::arch::asm!(
> +                    "bl {f}",
> +                    f =3D sym __rust__aeabi_uldivmod,
> +                    inout("r0") dividend as u32 =3D> q_lo,
> +                    inout("r1") (dividend >> 32) as u32 =3D> q_hi,
> +                    inout("r2") divisor as u32 =3D> r_lo,
> +                    inout("r3") (divisor >> 32) as u32 =3D> r_hi,
> +                    inout("r4") R4 =3D> r4,
> +                    clobber_abi("C"),
> +                );
> +            }

[Severity: Medium]
Does test_aeabi_uldivmod() break host rusttest builds when CONFIG_ARM and
CONFIG_KUNIT are enabled?

cmd_rustc_test_library in rust/Makefile builds rusttestlib-kernel for the
host target with include/generated/rustc_cfg and --cfg testlib.  Because
kunit_tests only gates mod tests on CONFIG_KUNIT=3D"y", host rustc compiles
this function and fails on the ARM assembly on non-ARM hosts.

Even on a native 32-bit ARM host, core_builtins.o is not linked into host
rusttest targets, leaving __rust__aeabi_uldivmod undefined.

Gating test_aeabi_uldivmod() on #[cfg(all(CONFIG_ARM, not(testlib)))]
avoids breaking rusttest.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211120006.1993=
86-1-tomo@flapping.org?part=3D1
