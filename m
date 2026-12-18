Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591457;
	b=qabShP1WCl7mhyXVr/WTAteQDMC5RXb7qI5nYLXnUsnE9kckGQH1a3Qq+2qpTlJMx3AZ
	 OuMT+4dJFLZPIxgE43Gg2jw8UoxwZrBVTCrEjKvJrkV6D9woWMgljPqsHnTdkctdiUNQc
	 xupOkeEaDorGZdynIjQzcv7okPLcsxVYVqPalNg44p6tmfRexpFErtvJhrJNfmOyv43Vf
	 XtL0jtHxWadkOprQU/xuNy1a3LoQ0O5vKa69a9vRW5oNS9pjJm3ob+rPrTIBFPaOEdzXJ
	 J5SNFr2Vz0gPuNDVguoQ/63oqFkE6YgpOqzAVj/NlCSCQQu8bRQqy+MukqNbw9bdXIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xQSQ8k1wsEVmG90njfxAiZdaNdWi5zoo5VyUUeTMYYA=;
	b=QL8Lxl4KRk/ngYN49thqO4XO4EwEljspTEadMu5ZD2G52XZhO6eFP9e2oKhd6EHeuY5c
	 lRUCq6nYkBQDCfLQaWUmVVvPti6C1+aFR/oUH0hxe0bP5X/eggTq9cK9EBU5AA5w9YI++
	 sjLLaW+XOpeKu5COYuj62zalzj5xvPIJNsvTXsZI91zEGY5iivGgBmW7cPo/aeisBQ0Qu
	 SFSOmt63MEOkWb/fKzCHeCCh1XbYDa95b3mg9XkIyYMsDONg9w3NvsGI2xEV7l62fT4WR
	 cBF0Qh0m/QYPccz9w2vcOjxIfiTfAnMiqSYt0cvdo8PmS6w6v84ReOd4BTCxoYqMS4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRbrjEuA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8304D606A32D
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 10:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRbrjEuA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5231F000D9;
	Fri, 18 Dec 2026 10:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591457;
	bh=xQSQ8k1wsEVmG90njfxAiZdaNdWi5zoo5VyUUeTMYYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jRbrjEuAbdNF5EdzXD1f9G3ckXkYYf91fFC4+IduQ2LrueGvLYwFkNWJUHddr63/O
	 v0Owaixew9U1bGISxpZJde72vfS2BcBkdNAm/w2x9WSKg8usOeNpGmy2+Wk7IlBo7N
	 dgk0z7YsWj98+zxvUe0AmUmQsxhke0Bx0xVtff4CNsPko2hWb+hJgFO6SV+eixqM6Y
	 50iq91A9Tpjjjcv+QRbusJqJ0YP/DgRxQeLuVqGMWcp7JoiBq4ma+VitHeUMgNg0Ns
	 5S6IBHDCwAgVMU02LCacGQ2C/y6WZy2/pjz0u1US4zpiiu/NGa5L/6L8TIoUyvd3V2
	 cP6A7FtnxU5xw==
Message-ID: <sashiko-outbox-277382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kbuild: inhibit all Python bytecode writing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <linux@weissschuh.net>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Manuel Ebner" <manuelebnerli@mailbox.org>, "Sami
 Tolvanen" <samitolvanen@google.com>
Cc: linux-kbuild@vger.kernel.org, "Aditya Merchant" <adityamerchant08@gmail.com>, "Miguel
 Ojeda" <ojeda@kernel.org>
In-Reply-To: <20261217-kbuild-python-bytecode-v1-1-0649c7388288@weissschuh.net>
References: <20261217-kbuild-python-bytecode-v1-1-0649c7388288@weissschuh.net>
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
Date: Fri, 18 Dec 2026 10:57:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] kbuild: Fixes tag a8cccdd95473 misattributes jobserver-exec
  bytecode writing
- [Low] kbuild: global PYTHONDONTWRITEBYTECODE disables docs and perf
  pycache
--

commit 1af7e3a1912bf584c0860282c9e11eed76d8b383
Author: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

> kbuild: inhibit all Python bytecode writing
>
> By default Python will write bytecode of imported modules next to its
> source file. This is undesirable in kbuild in general and specifically
> it modifies the source directory in out of tree builds.
>
> Currently the problem is solved on an ad-hoc bases by prefixing a few
> commands with PYTHONDONTWRITEBYTECODE=3D1. This is a lot of work, ugly
> to look at and still many places are missed.
>
> Solve the problem by exporting the environment variable globally.
>
> Fixes: 48ebe1cbbeb5 ("kbuild: compress the kernel with pigz if available")
> Fixes: a8cccdd95473 ("init: lto: ensure initcall ordering")
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

[Severity: Low]
Does a8cccdd95473 ("init: lto: ensure initcall ordering") actually
introduce in-tree .pyc writes?

At that commit, scripts/jobserver-exec only imported Python standard
library modules, so it did not write bytecode into the source tree.  The
in-tree module import in scripts/jobserver-exec was added later by
fce6df7e7384 ("scripts/jobserver-exec: move its class to the lib
directory").  Citing a8cccdd95473 may trigger unnecessary backports to
older stable trees, so this trailer should probably be:

  Fixes: fce6df7e7384 ("scripts/jobserver-exec: move its class to the lib d=
irectory")

> diff --git a/Makefile b/Makefile
> index f60562fdd64b3..d6ff57f20189e 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -650,6 +650,9 @@ export RUSTC_BOOTSTRAP :=3D 1
>  # Allows finding `.clippy.toml` in out-of-srctree builds.
>  export CLIPPY_CONF_DIR :=3D $(srctree)
> =20
> +# Don't leave .pyc files in the source tree.
> +export PYTHONDONTWRITEBYTECODE :=3D 1
> +
>  export ARCH SRCARCH CONFIG_SHELL BASH HOSTCC KBUILD_HOSTCFLAGS CROSS_COM=
PILE LD CC HOSTPKG_CONFIG
>  export RUSTC RUSTDOC RUSTFMT RUSTC_OR_CLIPPY_QUIET RUSTC_OR_CLIPPY BINDG=
EN LLVM_LINK
>  export HOSTRUSTC KBUILD_HOSTRUSTFLAGS

[Severity: Low]
As reported by Jonathan Corbet on v1 [1], does exporting
PYTHONDONTWRITEBYTECODE=3D1 globally disable bytecode caching for
documentation and perf builds?

In CPython, PYTHONDONTWRITEBYTECODE takes precedence over
PYTHONPYCACHEPREFIX.  Documentation/Makefile and tools/perf/Makefile.perf
deliberately set PYTHONPYCACHEPREFIX to cache bytecode in the build output
directory without touching the source tree (commits 6c2f0b28d76e ("docs:
Makefile: store __pycache__ at the output directory") and 5479e1a13b75
("perf tools: Put Python bytecode in output directory")).

Inheriting PYTHONDONTWRITEBYTECODE=3D1 silently defeats those settings,
forcing repeated recompilation of imported modules during repeated docs
builds and across every PMU metric script invocation in make tools/perf
(while make -C tools/perf keeps caching).  Unexporting or clearing
PYTHONDONTWRITEBYTECODE where PYTHONPYCACHEPREFIX is set, or using
PYTHONPYCACHEPREFIX instead, would preserve out-of-tree bytecode caching.

[1] https://lore.kernel.org/r/8733rxtheu.fsf@trenco.lwn.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-kbuild-pyt=
hon-bytecode-v1-1-0649c7388288@weissschuh.net?part=3D1
