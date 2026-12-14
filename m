Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214187;
	b=Aw5Bi720h2TYH+BaK8nfyG3NcP8NGYumK6jHdRyBsx9KDvE/Gd+2l+pj2nliy0//exrS
	 dYA8d+AWfQD5F0EDepIjLtSsa4McDp1xs3xldwy8KX1JLf9Xfc88M2Gmnn/6uOztopE5D
	 WtQ4uBmdPm21JGEjab0Vfev+lQfVekA2hIQdlUjAm39ap6l5fYdaCWnQr4qalBnIvCWMC
	 ecfBJhZUGShp/xnYhI/oejbYfYcVA7WJg2XkN4PLQdTJueGr4javmCZerPi7EbWxWQpoQ
	 f/f5xcByZxsmH31FTHtF37MXQOGEXmhlnc9CRzYJHdvyZKUBxiZLCD8IJEqjjupEc0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E48wlmMKW3H2fQhPKuGLply6L7B98tD33HOuTygc8zY=;
	b=LF6YV9xUFe8mC4cOP0kqOEmKcTDKPIzELOXmmVcnFpxY29R8WI5JrOYPYKBS3kB0Q0QP
	 5oAn4dz3+Cn4Cb4Ydvd9qWKU/Jpq4WzzmYtpu42wbFQP4dBm2OqDm6+QlgBgBNMcs760A
	 4kyifB1J/H2ioN6LuXTnB8paTifmezaGCII8IhRvlcntpq8AUbzP/xiM+aB+t59f3hXHZ
	 tB2ejIYuuUI7+bbcswBxv98vcYQPKujOJ1Uudn+L5qy2jb+EdhbB91n7Ts+mdqrRfVK3k
	 DjHVLkPgoAG2OOZt/88/IyAoV6xu0xC9Ie5MMUy5Ct3FwnWuzYJsguurYCaGxpczwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ba+a1owb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F266606A327
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 02:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ba+a1owb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3B51F01563;
	Mon, 14 Dec 2026 02:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214186;
	bh=E48wlmMKW3H2fQhPKuGLply6L7B98tD33HOuTygc8zY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ba+a1owbxJNbH/4lFh6PJOh754xADMUYjPet7Yjh5SZcCpUvbtLJd4Bt3PB9u7qEk
	 dYLdeXbVmcaC55GekEAvAWCVBzLRpcv4Z+CSevED/XI5rcTR2/r5o0s+PYu2gCsV9u
	 fu9wZ55n47WVbVuXKvZRWZp9/6QyBiEdjlzqTeotVJHz+qvqdd+AKxqVmMvdyI1tyt
	 JNWlWW2fR5CZAhPGgyaS1qn8Tgmc4O/4uV+tv3K8Ap/B5BcJqW/9BHG3PjvnHMRuUl
	 MAfmET8IlxUqEXRZenJKzickVr0ZPeBV3g1ekvS64X10P/JhMX9JjuiQ6giVNyyhbP
	 g4L692n0h45vg==
Message-ID: <sashiko-outbox-267621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
Reply-To: sashiko-reviews@lists.linux.dev
To: "FUJITA Tomonori" <tomo@flapping.org>, ojeda@kernel.org
Cc: a.hindborg@kernel.org, acourbot@nvidia.com, aliceryhl@google.com, ardb@kernel.org, arnd@arndb.de, bjorn3_gh@protonmail.com, boqun@kernel.org, chrisi.schrefl@gmail.com, dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, guptarud@gmail.com, linux@armlinux.org.uk, lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, nathan@kernel.org, nsc@kernel.org, julianbraha@gmail.com, linux-kbuild@vger.kernel.org, "FUJITA
 Tomonori" <fujita.tomonori@gmail.com>
In-Reply-To: <20261213020849.311013-1-tomo@flapping.org>
References: <20261213020849.311013-1-tomo@flapping.org>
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
Date: Mon, 14 Dec 2026 02:09:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: generate_crates() omits generated_cfg for core_builtins
  crate
--

commit d6e1826af6a4a878ee22ededf990b2de25ec0a8c
Author: FUJITA Tomonori <fujita.tomonori@gmail.com>

rust: core_builtins: Implement __aeabi_uldivmod() for arm

This commit implements __rust__aeabi_uldivmod() for 32-bit ARM in
rust/core_builtins.rs as a naked assembly function calling div64_u64_rem(),
adds CONFIG_RUSTC_HAS_UNSAFE_NAKED to select between #[naked] and
#[unsafe(naked)], and adds ARM KUnit tests.

> diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
> index 5eaabff876015..2867228e64360 100644
> --- a/rust/core_builtins.rs
> +++ b/rust/core_builtins.rs

[ ... ]

> @@ -88,10 +95,61 @@ extern "C" fn $ident() {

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
Does generate_crates() in scripts/generate_rust_analyzer.py need to pass
cfg=3Dgenerated_cfg for core_builtins now that it uses
CONFIG_RUSTC_HAS_UNSAFE_NAKED?

Previously core_builtins only used built-in target_arch cfgs, so
append_crate() registers it with an empty cfg list in rust-project.json.
With an ARM config on Rust 1.88+, rust-analyzer will see
CONFIG_RUSTC_HAS_UNSAFE_NAKED as unset and select the obsolete naked
attribute instead of unsafe(naked).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213020849.3110=
13-1-tomo@flapping.org?part=3D1
