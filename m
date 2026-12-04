Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394597;
	b=PxbvzRas3+7T0J3cTK5ky6cbLndDH3lhTD5HOVKiDg7zrW1S54eJtvHi1RSd3gWyrNVe
	 kmZa/xMkWYlak3F7n4tKx0eF51M654dbRZ1HsmjWLNN7pY+vGR/h2NYh+/UQiF+2+8AH1
	 VVVErw/eyJJ7K42zmpE2okV1JxwjJgQR/vMud84sG7jq+v+c5kZnEwBou0e3iiJdMqBxH
	 OBkV7wZwW8w1TCOkr8nO2+PAwzJv1ZHnwjkv/3ydHEvCL+KS5rhz5Vn/j5VAVo1IIHWyt
	 rLRG1cWXPI+Y2+twYkXt0Hl05x76n2gri4SsPY4hInrJlA+Xjlh2IgWSjczvi8b4pAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type;
	bh=a6uli0YivvWkv4wTj0Z9KYHPTOiaigwYHdxEsATEX9U=;
	b=kPtAr8DoIpFLpM8waXYWJwa8KBnpGVIVOyJ9jj5nfXzAa/lew850Nzr6SCaqa5Y2MM2b
	 QdpFpjF4lN8O43RnWF96PZPLJf1Pmf0SJ+AUgk25h+7hlSG3janqB1tWSgsdbs4rQ1JeA
	 G1FeTQRhCbPnfgoTSy5OVHoIoYh+oILVudc2HMgVPjBik0Y0q9ua4/donm403WRIJEBOS
	 NT91O02CIoEIL0VJFKGQJqINq5NPXNCk6br/+tezxT3z7ydXfXT7V3zZujgXyhTpwgYIi
	 3M5dPUCz66OX5Hlnz1zYDjnVj4VuAlYJM8GsnbAyezi3ccJlvg0NAOq/dGCSqLmnfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l828DDpx;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A83606A32C
	for <linux-kbuild@vger.kernel.org>; Fri,  4 Dec 2026 14:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A83606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l828DDpx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so9728785e9.1
        for <linux-kbuild@vger.kernel.org>; Fri, 04 Dec 2026 06:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394595; x=1796999395; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6uli0YivvWkv4wTj0Z9KYHPTOiaigwYHdxEsATEX9U=;
        b=l828DDpxuSE/AR/Nb5BYO+4d5HRBredJ2we7xaHrA83ev37SgSpQZGaqe1Xc9Oy8th
         LCU2bXo58JdCTwYn/ZFJpkTMHKdlmlnTLqxkHireKm9lqJ4d94OXXhdGPHAQhhP+HTpX
         iCZQg1rGlFBzIL6wObGij/DDf0rR7+KMVVWqQdbFFo423chCHviBJq2uJ9zpTIY72t8M
         I9+aDbIt1meXLbH2doJU4rpQUHXax62SwgNLuw1SaszL6VRZ425806zLetXBWRIQRegz
         egFuuV2DZwG5eH57TwN8xPlWpA/xr+W+FIlP/VfyGqcWuBOj+g8Z1W6uczsnglvPCMI5
         PLew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394595; x=1796999395;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6uli0YivvWkv4wTj0Z9KYHPTOiaigwYHdxEsATEX9U=;
        b=db6UJX19HsFX+XIg3gr01eJdpdW+deXH3LKRcMn+Usb42eBofkQpUshDBJlVYhOhaU
         piv8ZoX8laCDcJA6prjJM4vsNXTGxcFbu+G7nJKILjGJOpH56DoTZpXd9MQdHi0qiOV1
         D9wi9XLE4NrrrQUnnKOwZ/zxnhllei4GB/mUKcqp08On/dfiWwJk8sbiar84FbPKm8mW
         NVkmSX/L5clzbaBJKVKPW7x5tBYlPF+HlR3XoHOumV/GkpzmhIQ7FtbaHlXaruIEqa3I
         l5I8Azm1B2ujspkauW6LIuy+hxjya2979ukoOpBw/qMatn0yheqpgMAPzrlgpomBHW/x
         AOgw==
X-Gm-Message-State: APuU4Z+zFDHvVlFxE49R5S5RIRNXEQybRtCMKxxj7pfbv1G3MIGdXZ2C
	qOBJbleSLp5YUeRff4GJYEW2htVzeq9qIhhlQajBEl1eIs5G7OMgMPv1
X-Gm-Gg: AZFdTZei6uesW71t4zhwaIN1kCXHJW1SlDtmKPaCytaELxvsEl8x6L+RXXzshpvl0dr
	FVWLiWdDWWWewzAMsSl9UGcXU+RZvZrAus7C1NEwkAagQh/j2N1vaRa1ISxmg7JJ1NktWiZaAud
	iLIgMz3muhGvhsDVs/ZT+5mOr+jt16yyJDQNh3v7oXmIlPXwQBNEg5D6DZ7h0wKn8tmktwa+Aer
	fSM6WYiRTMGkD92BEresTkysoq29xfBSTGnfMWhbf2WcpouWw8Hl+1rB39fPTrqBkja8aw7//PF
	h3mZU38JC6Ey4NcwyZCPnzkpYyKCED5Y/WV6df64h/78EcrbSCawY1mnFf9kkNZu6vNMSCRQJ8w
	RT8wSftO9Js1727au5A31aWDZFlk8Lt4lVopIC6R2X/g5Y4o96g70+5RNAggNTKGqnpx6k66OkP
	ABwp3udtRX+iSpr2Htr08R5K9qFzQwzEsFdFhB4FVW5snLFyY1q2ppuConNNBPhb33ws9jLWBNy
	PF7l/t3UKFO5z8EWg56nc4jZopYeEGqKLkN8zZjZivmSxXtMn43lb304U3sC/eNwo0ErbqS989L
	ZHbT2dZPAEdG4XIWK8G4dOXOAqwx8cctmcSxkyCHjyiwrUk4tviPGOuJvIb7yc6IppvIIeosAuy
	B0cG9luxW4F374PwxSCLM
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bbeb8b07ddmr39516755e9.18.1796394595258;
        Fri, 04 Dec 2026 06:29:55 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm159475325e9.5.2026.12.04.06.29.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:29:54 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <22852354-3a65-427a-a438-477a1b34d217@gmail.com>
Date: Fri, 4 Dec 2026 14:16:46 +0000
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
Subject: Re: [PATCH v2] kconfig: tests: avoid mutating extra_env dicts in Conf
To: pavee.zheng@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------Ua3ZWw13JMmcXFf2PPVuDoNz"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------Ua3ZWw13JMmcXFf2PPVuDoNz
Content-Type: multipart/mixed; boundary="------------vO7wU61wZV54Pvx1zKo5B09v";
 protected-headers="v1"; hp="clear"
Message-ID: <22852354-3a65-427a-a438-477a1b34d217@gmail.com>
Date: Fri, 4 Dec 2026 14:16:46 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] kconfig: tests: avoid mutating extra_env dicts in Conf
To: pavee.zheng@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
X-Mozilla-Draft-Info: internal/draft; vcard=0; receipt=0; DSN=0; uuencode=0;
 attachmentreminder=0; deliveryformat=0
X-Identity-Key: id1
Fcc: imap://julianbraha%40gmail.com@imap.gmail.com/INBOX
In-Reply-To: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>

--------------vO7wU61wZV54Pvx1zKo5B09v
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/4/26 10:26, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
>=20
> Ruff's B006 (mutable-argument-default) lint flags using mutable data
> structures such as {} as default argument values because Python
> evaluates default arguments once at function definition time and shares=

> the same object across all calls, so in-place mutations persist across
> subsequent calls.
>=20
> Conf._run_conf() and Conf._allconfig() both declare extra_env=3D{} and
> mutate extra_env in place:
>=20
> - Conf._allconfig() assigns extra_env['KCONFIG_ALLCONFIG'] when
>   all_config is set. No existing test currently passes a non-None
>   all_config to allyesconfig(), allmodconfig(), allnoconfig(), or
>   alldefconfig(), so this does not trigger a failure today, but a
>   future caller doing so would leave a stale KCONFIG_ALLCONFIG entry
>   in the shared default dictionary for subsequent calls in the same
>   pytest session.
> - Conf._run_conf() assigns extra_env['srctree'], mutating both its
>   default dictionary and caller-owned dictionaries passed via
>   extra_env (such as warn_changed_input in
>   scripts/kconfig/tests/warn_changed_input/__init__.py).
>=20
> As a defensive cleanup and readability improvement, default extra_env
> to None in both methods. In _run_conf(), merge extra_env into the local=

> env dictionary and set env['srctree'] there instead of mutating
> extra_env. In _allconfig(), build a fresh local dictionary copy before
> inserting KCONFIG_ALLCONFIG.
>=20
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>

--------------vO7wU61wZV54Pvx1zKo5B09v--

--------------Ua3ZWw13JMmcXFf2PPVuDoNz
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxLLTgUDAAAAAAAKCRDElYPCBXNxIFK+
AP43PrkspYnG2aweoDrJsCpLzVd1J0KgvIXnYUBIjkvssgD/f3Q359GweFYZvzuulSRkLQozS2li
/+kp3qS4Rc1xCAk=
=yfiW
-----END PGP SIGNATURE-----

--------------Ua3ZWw13JMmcXFf2PPVuDoNz--
