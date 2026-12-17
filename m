Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509076;
	b=AORkBZYQDkx2s2flKweGkuzJcvD7Y0xH90Nw9yfONn+niQRmD29IVgSkiokTVB0WWcgz
	 CtdSn715+Kkeq79cgRiSK56o0wMXhcvKS9PwI66rsKmrFCi0smbvW7EjvWNRIbN+UuPrV
	 fz+DSTt6vhiB6HG1+DbS0kdRy7xxmR/uYVfM1/HKF7DgpcP710cglaDOJQRgFsJ9PX44p
	 ujPG8Lh4U1GYfJiuCy431sih0ERkIYjKKavp2ssUK5BjbrzIJ6EIoK3TBR9CXI8n3Wk8N
	 TqTXZtO4Z2i80GmYHlukkoLOoZRXtU4u6M85JIQ7xeBeMUhfgmE76KRFRZTlJeel+NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2s/OwWhmKr8LZ0/OGgG/9oy3KImZDA9rwpIct9R2lyE=;
	b=QvdelX80rvIvhtS8g5mZH20MejQTq/rJLCgG2i9uQ5RSqBPvxOE3y4Kms5UYqboy5lIP
	 F4cWYPzjklLHkkIY7Jtvkt5TcZU3YmOExoJ6j5lAnYTY2vUijcBT+Kgc/lYBkFtZCSQIZ
	 QaGMOOHTw7orrYHq/GyFFdT40tmWu1OzpNIlJF8zngYs0GNCI4aeiJUyq9XLoL0qybIjk
	 MnzuVFfblXuilaE6jjgH9GZDz/tqmoceO4N0ciL0Fh8eJWBPCoyvgB6Uj7LuX0PQEp1dC
	 rSszpoZZQcDmPlsUH4grfoT/FOgWxPVPJ1VzODHJhkrX4HzsteLleUeTXAk9Dyodm8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqKDgCqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55261606A32C
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 12:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqKDgCqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990BF1F01564;
	Thu, 17 Dec 2026 12:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509075;
	bh=2s/OwWhmKr8LZ0/OGgG/9oy3KImZDA9rwpIct9R2lyE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cqKDgCqz6OTIcZKQ6wFPI1g6g3hCwOQcJw2pNq0hOY9vrJEQWmxKSHSE3/GWLfuoR
	 g2w1suzWEeHnUhzI9IM5V+Kg7icMzYBZpZOwvX3/BmPu51iMMwSY4vLcyABmwLwucD
	 Zjwkk6W9fgaNm9CVJV3T8bKkdVGe/RtMOSBd5UpvwL8RqyLP3G1hMTAwDjH0jfgvSU
	 JmHSAjE0P7ZDTFkaAS0LCMcFZkEs/sXz9Lb8quaaeYYiCnE9IWLphgXcY92ReN0Yaw
	 O6sqbez9q1vuVYK+mBXs3XcymiQupvMePoa/9zcg30t1/NQgIY1k9IrO51WKP2o/S/
	 6qEOs3dHHgs0A==
Message-ID: <sashiko-outbox-275186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kbuild: inhibit all Python bytecode writing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <linux@weissschuh.net>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Manuel Ebner" <manuelebnerli@mailbox.org>, "Sami
 Tolvanen" <samitolvanen@google.com>
Cc: linux-kbuild@vger.kernel.org, "Aditya Merchant" <adityamerchant08@gmail.com>
In-Reply-To: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
References: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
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
Date: Thu, 17 Dec 2026 12:04:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kbuild: adding -B to PYTHON3 breaks Sphinx doc builds in
  sphinx-build-wrapper
- [Low] kbuild: PYTHON3 -B leaves shebang scripts, children, and
  overrides uncovered
- [Low] kbuild: Fixes tag a8cccdd95473 misattributes jobserver-exec
  bytecode writing
--

commit f9fb6a4aa26ff83c36178679d524e445c9b2f4e0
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
> Solve the problem by passing '-B' to the Python interpreter centrally.
>
> Use '-B' instead of exporting PYTHONDONTWRITEBYTECODE=3D1 from Makefile
> as it is shorter and also obvious where to place the change in Makefile.
>
> Fixes: 48ebe1cbbeb5 ("kbuild: compress the kernel with pigz if available")
> Fixes: a8cccdd95473 ("init: lto: ensure initcall ordering")
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

[Severity: Low]
Should the second Fixes: tag point to fce6df7e7384 ("scripts/jobserver-exec:
move its class to the lib directory") instead of a8cccdd95473 ("init: lto:
ensure initcall ordering")?

At that earlier commit, scripts/jobserver-exec only imported standard libra=
ry
modules and wrote no bytecode into the source tree.  In-tree bytecode writi=
ng
from scripts/jobserver-exec began when JobserverExec was moved into a local
library module.

> diff --git a/Makefile b/Makefile
> index f60562fdd64b3..d53b2565d46b6 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -561,7 +561,7 @@ YACC		=3D bison
>  AWK		=3D awk
>  INSTALLKERNEL  :=3D installkernel
>  PERL		=3D perl
> -PYTHON3		=3D python3
> +PYTHON3		=3D python3 -B
>  CHECK		=3D sparse
>  BASH		=3D bash
>  KGZIP		=3D gzip

[Severity: Medium]
Does embedding -B in PYTHON3 break Sphinx documentation builds in
tools/docs/sphinx-build-wrapper?

Makefile exports PYTHON3, and SphinxBuilder.__init__() only treats PYTHON3 =
as
the default when it equals "python3".  With PYTHON3 set to "python3 -B",
SphinxBuilder.run_sphinx() passes ["python3 -B", sphinx_build, ...] to
subprocess.call() without shell word-splitting, causing every Sphinx doc
target to fail with FileNotFoundError.

Even if sphinx-build-wrapper split the value, prepending python3 to
sphinx-build would break distributions where sphinx-build is a binary wrapp=
er
such as /usr/bin/alts.  Exporting PYTHONDONTWRITEBYTECODE=3D1 in Makefile
instead would avoid this.

[Severity: Low]
Does passing -B via PYTHON3 still leave bytecode written into the source tr=
ee
in several kbuild paths?

Direct shebang invocations bypass $(PYTHON3) altogether; for example,
Documentation/Makefile invokes $(srctree)/tools/docs/get_abi.py directly wh=
en
CONFIG_WARN_ABI_ERRORS is enabled, which imports local modules from
tools/lib/python/abi.

Python's -B flag is also not inherited by child Python processes spawned via
subprocess, and a command-line override such as make PYTHON3=3Dpython3.12 d=
rops
the flag.  Exporting PYTHONDONTWRITEBYTECODE=3D1 from the top-level Makefile
would cover all three.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-kbuild-pyt=
hon-bytecode-v1-1-60130d696e6b@weissschuh.net?part=3D1
