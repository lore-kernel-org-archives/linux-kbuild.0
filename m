Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265928;
	b=gsA1a6pNY/JIgQNabaI8SdVw8QmKrP5AvV2TpMrVn014omRb8jIvK+gO561sAcdl50n9
	 +a+vQS3pORX/5sTcX6//RMzFbOCq3U+u9Wui3h801aXBlPnTaqq4iam2+hKcSn263xWK6
	 qJ48f2IWVsqkQMiTg6xxmk3lgnC5mZXati+zsFsbf4UvBsSJcbqDXRvqhbWlXDUoDZF0u
	 F/OKesPNv1Y9IK9JxL4KC2O5njfVvtBKr+L3MmtJkoRKpkzxWMrmW6JXUDV0YU5U81biZ
	 6nvWivGfjDnn/MahHHevBLh189+ky5FJX/qWz2Yf0SeKkVez6MQ9C0iffW13qnmwUKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XhES40iWj06tCm+1xAHpWHQcFGZV/9gN14xfnkcCZD8=;
	b=sflMzM/GChczem4hTk2HfhKZAhFn20aKeXdQ/eRtjZpmS512eq10GARMP2D7vZoLs1EI
	 fWCGByUtxR6GLN9jnGfwznJLPEvw6w3czJ3/vLCYnpIdC3KAlJq55t5xMHygM/l27O8IT
	 QVUqf/Q0PLznixHImaWvmXLzI54q2pAAn/GeQMZfU6XUYYfF+DxSh6rZd+7tpQdJF95AO
	 KO/eZC+rZB/qE1TBc9yd7C6XYXMPZ6RUvcOIXI6ei6NlMj1xA+5XjeMBg0uZ2Uww5f1zr
	 cF9OJeGDBps/Pv3tpD4RJwA0bXMKM2Pt2sh9ME24KIb2rtsO58cyKiwNmGr89PHICdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy1E6t8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AAD606A334
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 16:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy1E6t8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B9C1F01567;
	Mon, 14 Dec 2026 16:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265928;
	bh=XhES40iWj06tCm+1xAHpWHQcFGZV/9gN14xfnkcCZD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iy1E6t8Af7ynFEwevTEANc0Eh1+Oc8asyYCmGzZmgzwxGDsoNOgf2qksRpOZLQ/uq
	 vvufnqOLubjdpHspack/kIeAVja4t4LacBm3m/YrYqctBnnLxWxm8KXXI3ktl+b+NC
	 henHYAGogb6E1DVIq+GXtkbpt8ZSz0zSE1JtsBI9GCN+8L1tTPeuHbogMJY4Hn/Kiu
	 nIjAk8VC6K0PB9p/An34VYpURp+1dbICTRLYk2EWgLMJaj7+866q1v5ou0nXJP7QCe
	 G4RCckx0HUsAXMoeMLF60nkeVgGJsa9jTycNHCVo8h6ScqxFdiMzFzhf7Iw99Yx7tY
	 lIugVLcmPSsLA==
Message-ID: <sashiko-outbox-269007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scripts: checkkconfigsymbols: scan def_bool and
 def_tristate
Reply-To: sashiko-reviews@lists.linux.dev
To: mahuixin <enjoyyourlife615@gmail.com>, nathan@kernel.org, nsc@kernel.org
Cc: julianbraha@gmail.com, linux-kbuild@vger.kernel.org
In-Reply-To: <20261213163151.62802-1-enjoyyourlife615@gmail.com>
References: <20261213163151.62802-1-enjoyyourlife615@gmail.com>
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
Date: Mon, 14 Dec 2026 16:32:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scripts: checkkconfigsymbols omits def_string, def_int, and
  def_hex
--

commit 26353859b971481ba689263efc52ffc0075db25d
Author: mahuixin <enjoyyourlife615@gmail.com>

scripts: checkkconfigsymbols: scan def_bool and def_tristate

This commit extends scripts/checkkconfigsymbols.py to scan def_bool and
def_tristate statements for Kconfig symbol references while skipping
comments, quoted strings, macro expansions, and help text.

> diff --git a/scripts/checkkconfigsymbols.py b/scripts/checkkconfigsymbols=
.py
> index 183c4f835bd98..a7db27e74ab3a 100755
> --- a/scripts/checkkconfigsymbols.py
> +++ b/scripts/checkkconfigsymbols.py

[ ... ]

> @@ -35,6 +37,11 @@ REGEX_SOURCE_SYMBOL =3D re.compile(SOURCE_SYMBOL)
>  REGEX_KCONFIG_DEF =3D re.compile(DEF)
>  REGEX_KCONFIG_EXPR =3D re.compile(EXPR)
>  REGEX_KCONFIG_STMT =3D re.compile(STMT)
> +REGEX_KCONFIG_TYPE_DEFAULT =3D re.compile(r"^\s*def_(?:bool|tristate)(?!=
[\w$-])")

[Severity: Low]
Should REGEX_KCONFIG_TYPE_DEFAULT also match def_string, def_int, and
def_hex?

Kconfig parses all five def_<type> forms with the same grammar rule in
scripts/kconfig/parser.y, and scripts/Kconfig.toolchain already uses
def_string with symbol references (for example, def_string "-fno-addrsig"
if CC_IS_CLANG).

Since get_type_default_symbols() already skips quoted strings, macros,
comments, and decimal or hex literals, omitting those three keywords
leaves any undefined symbol references in them unscanned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213163151.6280=
2-1-enjoyyourlife615@gmail.com?part=3D1
