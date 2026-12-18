Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596170;
	b=44SprOy0fdhma5p9gbVQowF5cA4fsqlrZMcB6+VS+ZMucGC/RYBu3SFiatgRVnmjunUO
	 hx8t3rxLt6ds7/F78UPzLh1PuOd/Kq7cGT65QeUuPRTZ0nAQEuSlKUNeH8Bt5goDy5Vh9
	 9WEN19/dbwle/c38EdZ1ibNUY1aAsrqfFTYRaWxvyVIu2XRK/3m/VBH+A5rDbUIx5WlXA
	 IzVPGDLFV0H+XA4v9VfIp7fAOAMPmw4tFfZU4UkNL8YfPxtXtindNo0nZvG67TDIBTWyq
	 g8CQVcwSa/Vo0sHVxGCxYqFRmxHlyB9IKYR99tS/Kjafavt8dzfembf0XHkN669lRRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hiBJJGgZvScVXB+jAoct+Y4dLJgNoPCQ+wOhRhqwS9M=;
	b=wrFE7FBFgmYsNOjneXV2yP0PodKfOS+z/q012hO1DzpAIct6UD0geaYA+yjlCTD2FFGV
	 qKhIC3wdBm+mYVKTVXWyytC5MwuEgiuE3vFZii+iAgYnVr4ymZMv1enrLDZnALlhj2cN5
	 XHpbZDQo6auYlYTkgV/u4qxtq/EObGDscZSBetc6W7T9TH/jLtyHAVXDgh7uf+omMnbTl
	 4QjNTJ7clV5yCBZbv3suLD3eBQL5OUDhWOr5JX+ZoiR0agYnqeVIuHcakjtVYeXmDGmE6
	 LQttMejR9alvU7qCWNeCaee4n6jc1hVegp2f+BN2BB5we+mwxOUvbqk1nLOK5gfnuIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/ijsGBR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212F0606A32D
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 12:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/ijsGBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF981F000D9;
	Fri, 18 Dec 2026 12:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596169;
	bh=hiBJJGgZvScVXB+jAoct+Y4dLJgNoPCQ+wOhRhqwS9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g/ijsGBRoL6bwvoQ6uf1IJNXNRXZH3jpKd5ZbkUDF6K9L/fVYJIAOE3bKyTR+tZvl
	 PWB2Eo6rO+B1ARGlOw0opprggC35DiPJOcQ5Z16H7BR6riGVPlUUx8OZmG8QktuQgt
	 X9cjRcNyDWZOpd2F9N6syWRbQwVN0Ogse9o+SWhpemL/eKZTPoIx0IHbOyN3wrv4Ux
	 4nicrKIfr9c46hpjyZ/1qgcgGdjZShpjgQlEGsj6pWJj0QVdrPfmOVoSVg1v3u7RrS
	 N3ww9yNsIcWSuOzM6LgyRlsDHHHsDiOudtpplfn6UEpicEjPKp6Y/+cALElcS0QhoM
	 2ps8s1ulkib4g==
Message-ID: <sashiko-outbox-277570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] kconfig: menuconfig: add search history
Reply-To: sashiko-reviews@lists.linux.dev
To: "Talel Zighni" <talelzigni24@gmail.com>, nathan@kernel.org, nsc@kernel.org
Cc: julianbraha@gmail.com, linux-kbuild@vger.kernel.org
In-Reply-To: <20261217121527.17096-1-talelzigni24@gmail.com>
References: <20261217121527.17096-1-talelzigni24@gmail.com>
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
Date: Fri, 18 Dec 2026 12:16:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kconfig: search_history_add() allows non-consecutive duplicate
  entries
--

commit e3f756f4c9499f1ff49d9bb2d7add5836982acd1
Author: Talel Zighni <talelzigni24@gmail.com>

kconfig: menuconfig: add search history

This commit adds a 32-entry search history to menuconfig so users can
cycle through previous search queries with the Up and Down arrow keys.

> diff --git a/scripts/kconfig/mconf.c b/scripts/kconfig/mconf.c
> index ebfc5bd09c1c2..a33d30d95bc93 100644
> --- a/scripts/kconfig/mconf.c
> +++ b/scripts/kconfig/mconf.c

[ ... ]

> @@ -381,6 +382,23 @@ static void show_help(struct menu *menu)
>  	str_free(&help);
>  }
> =20
> +static void search_history_add(struct input_history *h, const char *str)
> +{
> +	if (!str || !*str)
> +		return;
> +	if (h->len > 0 && strcmp(str, h->entries[(h->len)-1]) =3D=3D 0)
> +		return;

[Severity: Low]
Should search_history_add() also check earlier entries in h->entries[]
for duplicates, or should the commit message state that only consecutive
duplicates are skipped?

The commit message says "Empty and duplicate searched are not added",
but this check only compares str against the most recent entry.
Searching for foo, then bar, then foo again still appends a second copy
of foo to the 32-entry history buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217121527.1709=
6-1-talelzigni24@gmail.com?part=3D1
