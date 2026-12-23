Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023031;
	b=mVSP7pCO7E5H/ojxZqNRN5EsC2xLhooyMotofYETzJY4gQEZIommP35bHanVyCzuphmS
	 yj/fHu8IGKam6srxU2AKBp/WGmnZdKun2OcU+FYzKoy8ay6SqNR72HYRt2xgDHD5BoNJd
	 E+C3SCno4+qZjVBLrejFNyh38EPHn4mKNr5KSwHSdXNfAucqiX5VOa98aoo7kZJU1kZxa
	 iMTBMRthydTwkyrGd7/knNo8bczdEINUZksSwogZvroYoDDvOreCxmbJ5Buh6EGN0JTqh
	 FURRngK8fhRYngFG1vcmrfAU5hOBsRinyb+z6C91aakCw23Vmf+ElAy/LFirfLgq8lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dcx9XzmlAFW2uUZDg4zW9SlIS5ROK2j+SzPJpyhHdM0=;
	b=hgH/fTrkuvfYr8J8qDH4Dw98hHOR7m3CK/3U5a+qx7FXh03e2Nd3ceOEQNnQAMYVUEU9
	 046jfJ9kG1lpcW7ft/brwaNwy/uih/PSV3OOpdypSEBa7U5FjKuo36vqJlkI2jz9JyJxi
	 h6DgrikDtpBmuqI1NTlUFj76HYew+BnFlHyjVzTJai3h6wwWlPBhsuiXMgJb0cf7hnOpI
	 yH6Ln2m32jCA6x9pNwlCsrZW4Xzg7sSVZH3G33so7LLP513gCWxIqHn1lLPD0b/9hBuaG
	 r/GBaPuM899EuW+F99CCpy7gvtMEayLtuEZZml/HSszDwFYRoZQobtk/rnxwA4TmQuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKgKXGCD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB39606A31A
	for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 10:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKgKXGCD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1732A1F000D9;
	Wed, 23 Dec 2026 10:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023030;
	bh=dcx9XzmlAFW2uUZDg4zW9SlIS5ROK2j+SzPJpyhHdM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IKgKXGCDg53HgWIFUyrpBPyj9iWexpQlk21RY3XmWkUKs7C8KAGfHBTmULPnc7cVR
	 0+AUqWnr+TlitG5K+eR31CR/r4U7LXGevCwWr9e3i3hZNeg2jcq9b7dGozGCfQwj77
	 0UT+zxXjubryeJjCHU07EGy431Iw1/ECSMeFfaK3YOqtYtAqhkMq8YGdKwkgKuHZ7w
	 0/dzS1CqEivf34GlisX0HjWvjouhkk8xUW7bSt0VLU8ZPJY35YT7Te255/c3YpKMo1
	 zIaC6oF6BRBinccYXIxyMcfwxB4DSe//jRYmRc78m3lFkRngLbRNYr5s3NIf2nR9Hn
	 1ca1mFCFW31yQ==
Message-ID: <sashiko-outbox-285934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/3] kconfig: share assignment parsing between
 configuration readers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aliaksandr Samatyia" <grubian2@gmail.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Julian Braha" <julianbraha@gmail.com>, linux-kbuild@vger.kernel.org
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-1-80e5089793c3@gmail.com>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
 <20261222-kconfig-fragments-rfc-v5-v1-1-80e5089793c3@gmail.com>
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
Date: Wed, 23 Dec 2026 10:50:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kconfig: conf_parse_line() returns -1 for # CONFIG_ comments
--

commit 7d2e7d46c5d9af72c92c7db853a9799ea2610108
Author: Aliaksandr Samatyia <grubian2@gmail.com>

kconfig: share assignment parsing between configuration readers

This commit extracts line splitting from conf_read_simple() into a shared
conf_parse_line() helper and rewrites quoted string unescaping in
conf_set_sym_val() to use separate read and write pointers.

> diff --git a/scripts/kconfig/confdata.c b/scripts/kconfig/confdata.c
> index 2227d89d6328f..b4a339080c161 100644
> --- a/scripts/kconfig/confdata.c
> +++ b/scripts/kconfig/confdata.c
> @@ -306,9 +306,34 @@ static const char *conf_get_rustccfg_name(void)
>  	return name ? name : "include/generated/rustc_cfg";
>  }
> =20
> -static int conf_set_sym_val(struct symbol *sym, int def, int def_flags, =
char *p)
> +/* Return 1 for an assignment, 0 for a comment or blank line, -1 for mal=
formed input. */
> +static int conf_parse_line(char *line, char **name, char **value)
>  {
> -	char *p2;
> +	const char *prefix =3D CONFIG_;
> +	size_t len =3D strlen(prefix);
> +	bool unset =3D !strncmp(line, "# ", 2);
> +	char *p =3D unset ? line + 2 : line;
> +	char *end;
> +
> +	if (!*line || (*line =3D=3D '#' && !unset))
> +		return 0;
> +	if (strncmp(p, prefix, len))
> +		return unset ? 0 : -1;
> +	p +=3D len;
> +	end =3D strchr(p, unset ? ' ' : '=3D');
> +	if (!end || (unset && strcmp(end, " is not set")))
> +		return -1;

[Severity: Medium]
Should this return unset ? 0 : -1 instead of -1?

When a comment starts with "# CONFIG_" without ending in " is not set"
(such as "# CONFIG_FOO=3Dy"), conf_parse_line() returns -1 instead of 0.
When CONFIG_=3D"" is set in the environment, CONFIG_prefix() is empty and
every "# " comment returns -1.

conf_read_simple() masks this with its "*line !=3D '#'" check, but
conf_read_fragment() in commit "kconfig: check fragment requests against
the resolved configuration" treats any negative return as an error and
rejects valid comments.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-kconfig-fr=
agments-rfc-v5-v1-0-80e5089793c3@gmail.com?part=3D1
