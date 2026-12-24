Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119398;
	b=cStqsMuMVVjw/f4OyIrW4XGiPKSm17FrqipDu8xAOLIYuS7Dfth+GoloRu/bnmdPFqhj
	 qovz3kt8yl6tJ2FmKG2TB2fOEdJ+PMWTMqYrTXKQU3xh8yL+4EiBoo/ANHJO74aGzSr0y
	 nBtXCBMwz1+X0cd/Pu5H67bpTanPgRJ0sosQY+o8HJuHpCyasBBjfDGEzdaVfR+4PFHSc
	 EwuvMNK5PQkguU6pv4tE8pIqARoHcQjiUdxxJGdFhksmo1HCfUNvSRUezc03/p6M89goB
	 vkC3i2MPLypdUUdE50Qrt7UEX61mD5hwy4mj0s4yLhNlgsyHxE2AiwpM6eFWcrYpjfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wDXUmG5oIs53dOXZVPVu3lIr4oFhpCMyGsAodgZhaHE=;
	b=wW9LDdli3T4IyHDwaRXWm5quAKzAuH9ROzkpkkHPB5cCkTPlLPWZmc7rAfp1vxqvKYSD
	 yxPi6vI+CGRwBtoj0kUBkoaIr1l5PZCZbkDS8EyEsnGSHTG/Qlc1Ypp0fLWdt+tR6T7ja
	 9HMKeRt1dd2GXY6M7GVXGSy1v3hAupN5/JYU57MWViwB0btE83+BWa8x59UAkuMhA4HAv
	 7XqxnIQlM01jGNEE/j7R9skiyTAD4qKJdhS5eJxmzIztWQlOoP4N/pEwzkaDtszU5PQLk
	 FvFEezW2lIacVT6WrUJ0xzOFT+qVENBpQJwjuPeI1iB4wq28CtUmZu7RbOQvzSglJ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBME55x6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697EF606A31A
	for <linux-kbuild@vger.kernel.org>; Thu, 24 Dec 2026 13:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBME55x6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DEEA1F000D9;
	Thu, 24 Dec 2026 13:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119398;
	bh=wDXUmG5oIs53dOXZVPVu3lIr4oFhpCMyGsAodgZhaHE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBME55x6eG6kAhmlP6V6KJe0vdeRgPt77kZFa++GN/oCj1/MkT5elqWfWTPF5AvnH
	 O7ZI9YLpoSY/tibgp1GyJiJneyrVHWDsFMPS9+yl5Ukgshj0Pmh+ATPkzMzxmw+dwp
	 zt2s8PUDXyB6KKF+ON0oNCW8NJExOXuI5ObiLAr/erB4hv/pPJIFus/SBIn16e/pBV
	 ipcAJucg3/2HBUxM4zcboSXfCz+ceWlxJP0hOvxLympU2V8+0Rqmg1wKs/oA3jPpod
	 y72+Ts46raxDZrkoJgeYiARC87ppudqjEldKhWV1VwVV0lTdnQSdlXKOqaJLYngV8Q
	 DhO2lYtP7hS7w==
Message-ID: <sashiko-outbox-287379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] check-uapi: compile newly exported UAPI headers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Khaja Hussain Shaik Khaji" <khaja.khaji@oss.qualcomm.com>, nathan@kernel.org, nsc@kernel.org, linux-kbuild@vger.kernel.org
Cc: john@jmoon.dev, arnd@arndb.de, linux@weissschuh.net, corbet@lwn.net, kernel@oss.qualcomm.com
In-Reply-To: <20261223133554.2463276-1-khaja.khaji@oss.qualcomm.com>
References: <20261223133554.2463276-1-khaja.khaji@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 13:36:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scripts: tree_is_dirty() skips untracked and staged new UAPI
  headers
- [Low] docs: outdated check-uapi.sh failure summary at checkuapi.rst
  line 200
--

commit 5458bc41e6d93d0e7c2856af343b18bb200669dc
Author: Khaja Hussain Shaik Khaji <khaja.khaji@oss.qualcomm.com>

check-uapi: compile newly exported UAPI headers

This commit updates scripts/check-uapi.sh to iterate over the union of
headers from both revisions so newly exported UAPI headers are compiled
standalone, and updates the status messages and documentation accordingly.

> diff --git a/Documentation/dev-tools/checkuapi.rst b/Documentation/dev-to=
ols/checkuapi.rst
> index 9072f21b50b0c..d5e65c487b2d2 100644
> --- a/Documentation/dev-tools/checkuapi.rst
> +++ b/Documentation/dev-tools/checkuapi.rst

[ ... ]

> @@ -175,7 +176,7 @@ Now, let's run the script again with no arguments::
>      Installing user-facing UAPI headers from HEAD... OK
>      Installing user-facing UAPI headers from HEAD^1... OK
>      Checking changes to UAPI headers between HEAD^1 and HEAD...
> -    All 912 UAPI headers compatible with x86 appear to be backwards comp=
atible
> +    All 912 UAPI headers passed checks for x86
> =20
>  It doesn't catch any breaking change because, by default, it only
>  compares ``HEAD`` to ``HEAD^1``. The breaking change was committed on

[Severity: Low]
The -p HEAD~2 example immediately below this hunk still shows the old
failure summary string ("error - 1/912 UAPI headers compatible with x86
appear _not_ to be backwards compatible") instead of "error - 1/912 UAPI
headers failed checks for x86".

[ ... ]

> diff --git a/scripts/check-uapi.sh b/scripts/check-uapi.sh
> index 93095a5b81f00..f229b0acbad68 100755
> --- a/scripts/check-uapi.sh
> +++ b/scripts/check-uapi.sh

[ ... ]

> @@ -261,7 +260,7 @@ check_uapi_files() {
> =20
>  		check_individual_file "$base_ref" "$past_ref" "$file" &
>  		threads+=3D("$!")
> -	done < <(get_file_list "$past_ref")
> +	done < <(LC_ALL=3DC sort -u <(get_file_list "$past_ref") <(get_file_lis=
t "$base_ref"))

[Severity: Medium]
Does tree_is_dirty() detect a newly added UAPI header before it is
committed?

scripts/Makefile.headersinst exports any new .h file under include/uapi/*/
without modifying a tracked file.  When a new header is untracked or
staged with git add, tree_is_dirty() only runs "! git diff --quiet", which
reports the tree as clean.

run() then forces base_ref=3DHEAD and checks HEAD^1..HEAD, silently skipping
the dirty working tree and exiting 0 without compiling the new header.
Checking git status --porcelain in tree_is_dirty() would catch untracked
and staged headers as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223133554.2463=
276-1-khaja.khaji@oss.qualcomm.com?part=3D1
