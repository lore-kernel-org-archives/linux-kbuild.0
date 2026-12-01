Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148431;
	b=eYj3fuuEfyS56Q0vJuFdCE3ekIMJPpoV7HAUTOJBTUqV8Qx5R4fFDw0W0AOO9ZVQgmUc
	 z8mpVG6T+aqT9zfVSL5wFF+6jbSN8dgsIW5wUJ3czVJZDX83PWZ7wp30NF5+MicVVxBuC
	 MbJWangL5gMWS1HZnUNbNigcmcrw3Lei60lzDnEv0JddSRNSuYE+lkgfYwmCS888feZC1
	 YgOZuevMJ6lrS2HfhKvUnLO2e7TpvdexPmmAhPx4uL0SxZfy4HW0LZjWlZO/Dj+AtfEQo
	 Lr5NooPo/LUtu0aZNcFmR+5ii007cB+JO30IaZWQKOdoxiHMsoorMlvmiJQxuZDb43w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type;
	bh=QShVZZVSk+stnTtFHF0zVd2pps7dae+SuOd8nQnGFV8=;
	b=rF20iG1xLZfu/KXyrMerXtBW1ncCj4Sj0eTo0yjhL9RjmPrwclGRjgem73JJTsVC0iUt
	 qn7GImYRkBttJtZ3Z8T74bon9o2V188CvIj2mrzYgINjPDAI2tf0ntG9cpJeoqLy/qNLE
	 UafSEptHu9AmNduXxhAaPPAIyYOSFj1Il4NPTnWd+CBNaxEhpZDWkNVhdMDp56nLoBZDE
	 9LhXiPpWEcHw0su2MiqzB2cXE63mHbkr8Gixlsg4bTbniMGzAoHZpxbfC9t8J4dfU9pjv
	 /AhzPLnqRqhwL5fKmDZzoLCPD2pcML0nJ225CoBfIw4IDSqNqZVAM0B+fTLJ/5vQjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikRuho4z;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9399A606A320
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 18:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9399A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikRuho4z
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so61634045e9.3
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 10:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796148429; x=1796753229; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QShVZZVSk+stnTtFHF0zVd2pps7dae+SuOd8nQnGFV8=;
        b=ikRuho4ztiZEcdvRshGVTvlsVy0EDhr6FiruVAZDPgGs86wGfRTYOZJaQgMZ/3BOer
         oTThMUKdsHcbbooFNw4lx25uQE+AgEeN+fYtWrJmLAE2pT51+PMBva/Jvv05H77hESGR
         rrpQ6/oAUGcZOIqlPReSXjr2T1DdpPNlMRB6PZlN9a1xSpp3O7T+dIdOEThnLMmszbbK
         BdOYG7K8AWrCViClqO8dfUvmtN1OKyfsyLbVnnDLBhFZw4uM+u8goPxPob7CR8HxEUXB
         1GUpdiVEjw4X26whrEaCHk9LxTEX4S1w2eBsWVmvwdYNe2SNs90g6DYsfkbDURtFwPgb
         7dog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148429; x=1796753229;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QShVZZVSk+stnTtFHF0zVd2pps7dae+SuOd8nQnGFV8=;
        b=nJLMT6VaumihJyYVvsLE1gV3RyiJogsPRWUUYoK+ppM+YXVaIcQB4D7FYCJ5IWfz2y
         JbNSrF8cNkTh//Ke0yqGTU5WBo8iSOHeY5w3u+FKuJvwP1N7OsM5j/ShmxbjEV2eZsje
         kw4NPoksL8NzcnBgfxhxTsPVOTwaFwu6Cm6HXahGHGo7g7XqDf3EeG4LBX0x43eP13xw
         xCNEpWE3Zx8leoGC9q+4mlZNMayhCpJP6XKwqSz2hQ4BxnexO/yFx9DFahx6M4s2YOVc
         mFSAMRz5gBbxoAyGl7e6aQy6/J5o5nOV23aXgB2dnA8mrne9bcSithY7xPyg8ovgwo5N
         78eA==
X-Gm-Message-State: APuU4Z84PhrCMMl6530Cf3Xdk1uDkebV5aPAcc5MTBANCan2Oe8EqfVm
	0NTa0SSoZqNY/i6gUpvn4oSxEQhys/KWEjkQrlxtZ0C9DqBvFKAaX1LK
X-Gm-Gg: AZFdTZenOFOfykPj0ucDK04nEYZnLwPhWYlz3nr06Pi9L5kWVaKli+9GP//Xhne2odx
	+ps2UBfNK0mPcY/ZKm4sZ+mR2kiwtbn7X2IzibXllBpHfMFBC6e3uaG/JFUneGbV8yxg/Y1qkqg
	AiSuVK1tA8rTbgF20uajnjNENXIT66JzJ0td6zzbl+llKzSvtwI7b5wizoqz3gc5PkYpop2wp55
	P4K+VSj30Qw8PqTyL0Eh3fmgrg3183IiXCCUdCCLG1v2MYwH4Uor+EnxgDCuL07yn+CjWVnRt5U
	6YjxcuYcHtt06MU1LOoMyrjD6B2JK/YrHgFgBPICrydLpep39qBXdZKt24M7G0HSZUBDX8/EXMu
	kgQ58Oeug7rwL3lb2b4ei+PvXZS4bdgqLl9ICWklmK9NCeRMBVejt5WaTVWnIymADYl6nsTrQb7
	fX6UcMTOR/pBf0CVEH3KuyCxtutC6kGJbSUPdoAQwDJRBP1wYSlDa9TpEWcM21XtinWEiGPr4Qq
	GzR1m/uCosDdYx/Qx7ryJkpK7QpQMg/7yoJaHSz7yzQSXCZ3O/2M9CuNyh099vpHbReStssLORx
	WF2TmcMHg1m9FvBkuX0Y27lN4MMxU2F0quYQIlswsODIO/vYoQ==
X-Received: by 2002:a05:600c:1d0a:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bb8880ef6amr804452285e9.14.1796148428898;
        Tue, 01 Dec 2026 10:07:08 -0800 (PST)
Received: from [172.15.174.73] ([62.28.7.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm628354325e9.3.2026.12.01.10.07.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:07:08 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
Date: Tue, 1 Dec 2026 18:06:52 +0000
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with
 --state
To: Daniel Syauqi <syauqicode@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796024119.git.syauqicode@gmail.com>
 <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------sgGeH2IKu3Q0RUSih6xMb4tO"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------sgGeH2IKu3Q0RUSih6xMb4tO
Content-Type: multipart/mixed; boundary="------------K6pesRgXSGDCyAqKtZDR8ypl";
 protected-headers="v1"; hp="clear"
Message-ID: <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
Date: Tue, 1 Dec 2026 18:06:52 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with
 --state
To: Daniel Syauqi <syauqicode@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796024119.git.syauqicode@gmail.com>
 <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>

--------------K6pesRgXSGDCyAqKtZDR8ypl
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11/30/26 07:52, Daniel Syauqi wrote:
> With CONFIG_LOCALVERSION=3D"-n", querying --state LOCALVERSION exits

Again, this example is quite contrived.

> successfully without printing any bytes. Bash's echo interprets the
> decoded string as an option. Values such as "-e" yield only a newline.
>=20
> Use printf with a fixed format so that each query produces the value
> followed by a newline, including when multiple queries are chained.
>=20
> Fixes: d6686da814c8 ("scripts/config: properly report and set string op=
tions")

I don't think improvements in input validation warrants a Fixes tag.

> Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
> ---
>  scripts/config | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/scripts/config b/scripts/config
> index ba66b681d..143dae061 100755
> --- a/scripts/config
> +++ b/scripts/config
> @@ -214,7 +214,7 @@ while [ "$1" !=3D "" ] ; do
>  				V=3D"${V/%\"/}"
>  				V=3D"${V//\\\"/\"}"
>  				V=3D"${V//\\\\/\\}"
> -				echo "${V}"
> +				printf '%s\n' "$V"
>  			fi
>  		fi
>  		;;
>=20

Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>

--------------K6pesRgXSGDCyAqKtZDR8ypl--

--------------sgGeH2IKu3Q0RUSih6xMb4tO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw8MvAUDAAAAAAAKCRDElYPCBXNxIAU8
AQCRfVk9jnv5izGyji32qVsF4XFWzM/oIFkjIV0c7/nZTQEAyh5DWpP51lNxbwNfefjrAHJDlri1
WnmmQBxUziXbYQ8=
=1+Y6
-----END PGP SIGNATURE-----

--------------sgGeH2IKu3Q0RUSih6xMb4tO--
