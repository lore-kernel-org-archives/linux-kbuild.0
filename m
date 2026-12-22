Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966741;
	b=eY2/nAQqaEBq7MQqfcwCD9W9A4M+9fS6N7EJsNPuOpClwe4Lbk6lNIOEbT6H9B39KJqo
	 LvpEPOpYMnxbpwBlJP8bqYTulBQ3zBjimLE9u08uN1K8zKcl1kZT2mXJ25Sug6WXE8dd0
	 JPbwNzi89PJ7WkdhaHmtQ2ryvoTDGFQvjRL6u2vVzPShddmHw3WvWnVCXIdZSOR5QBFkp
	 O64wUOKgakdpbbH1JXU+9tkwOXMaO6SOEx6DUyioYzZ3R6ZsH1GLFAJc/gOJnrb7xAX2V
	 IdeWDib+xe5OkNrnWyN/gLdGYquXW0SCQygUJcEXIPcJcbnV+wcGybHDYcrrXHfFCCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type;
	bh=mjF/mId2INKlxbM2EGK7KF1QxUFoe7DX76JN+ZAKgYU=;
	b=Fm+aVfYabUZl0f68PnfsDP0nH9rEvBFgSBUpD2XXAlIFTf1BgZQ2xPHnI9HVv0BQVZ+8
	 Qgcj18mV9H7ZqV8wWFUQsfaGmKOS66GpAwllUBVfPJtdj0kKg42+cWX8x+P0V7HSeeewU
	 PolkuJ0nlcXY7Kpz521HJeR5hKkfOC4cvKfQvGZN4QNdxznOcP2JzbZBxBbyK184RIsBs
	 YT8ol2+dWwJWb8MbWtc6Dp/SQPD+3ABzmMbZSVim/A81vWJKB4W5eUzHDZcBo6H8GWwYQ
	 qtGTh44tikjOuI2YpBakBV9+D8kzXGs6eNK6iAjHT12GkizVJP+ID2eBMqiHq2BDaXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMJkovLP;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F7B606A698
	for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 19:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F7B606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMJkovLP
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-980c4258105so498086241.2
        for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 11:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966740; x=1798571540; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mjF/mId2INKlxbM2EGK7KF1QxUFoe7DX76JN+ZAKgYU=;
        b=WMJkovLPFQEmLCD9ypUnHWDemijgUnw30MeQrgw6HcY8MyWWB3rPvEB8bkYcWFgh1W
         yPKieCuCBQ6TGOyWRfcfZZrJXcNGfY/2NCmjqxU1z0fVOZksKqp3PD6m3PyoSJ7LRZbZ
         QZ7SeJUNVmLqE1aqe9knbK24A1nNaWQB4bwI9sv3K8b1rTKmU8ymFTJcnKIa0UmMNVyF
         D3djEYPNGNW8KQ7/euJ1K1sqqwv7Qh0GoocSN/rCTcM4wb2IqtZEU9Itsc/wEc6NxFAW
         GV3EL7iNTunpTF7T2qH8sl5u8z37lXzJCj0t3P+IHB+tlOtl16kLCrkYUFQo2tMisTxr
         ViEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966740; x=1798571540;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjF/mId2INKlxbM2EGK7KF1QxUFoe7DX76JN+ZAKgYU=;
        b=bPIzei6o52hQLX09ejef9+B7zqb/F091v0LY3opsqiyyB2mwZgxr2jnQ2/BWUNjqCS
         fANnk1oKDG5HbFL0CMIuEMP3wRK7aN044yWJtAVM0C09M5vJ1n1568yPZQbH9PlTE0Nk
         R6SdnwikqCKvKR1O2k9enMJXo1qlfiRmcHR3rcxnBbWyHBpONd0kDjAidCdDEDtfqNSv
         XPzekwbApVQajMN7CUr1y6Dz3PvqPRgukiQ4ErauX1bHQwHzNESEsA2hjbZjTx5wZkOc
         PSCZYWOkiy3/0VFovU2msH4tlWYHGBnJR4/rYbVvFRIFF29bw3Xaqkz7mPUytXunAIDU
         PxEw==
X-Gm-Message-State: AB4q+uHvjRMQGuktcNhqjmy9C6S1eICIRFurez5cNnZh06T01n/jzzJB
	sHbpoRHR9DOrJVETt7Srr5dVEvMIiNFn0qk1e7UQjyAKXyqRqHs40Gvy
X-Gm-Gg: AZFdTZelnVIezuCXqhvcXrW+3T5N/thVACa+waL8zYjkhCyAtUXtQ1pksKKsllVDTSW
	wIaaTPLT22JxXDuQgDJWWGG/5Ins7idALj8PNIoC2nVm/hvFje5mWZWkUUVoDRzyPU/zR8Dot2i
	e86penRnDUpu49MvZ+HIWBuFNedk8DSJki7ZAcv/ZRPx8uYAou/te9IMPGLeyTY61BCM55PdR0H
	a+2jICdcxBIrkBiU6RZgn9wq0vk9CaaLeH9aVL0ISFkPSmVY7EJaR1DtkqBCVtHMcknuMPOQyun
	0ZgnkvKq0yHbKAI/Abnp5rKTIDOFGAS/AJ3ia1WXnT/Rv6M0fAb4gJYf0WPux4jVR4fQsbjmil2
	mpQ2rFcctgrEYC/YWStalpjefcuNJnd5vs2F12RUn9dXm7XfcVa6nyqo8m7tsVEBIwRWSYjIlD3
	9NPdEIVsfvu3KU1TenDYM5uWoSfgwICBPkrsJ9BolPHBPJFYQscwKUx3MnICbfwP5TkG8Cn19ej
	KrVqog+LbWnZ+8voku5I4rVvz1hrg2pv7ERQIT6uCE7KiUm35cpOptQNdgQzp1nZaikq5Eoq3A+
	KoB5XB7QhU33CXkRloX5OFEmJZtuiyVyQnh02AniYnYDq/NtlMrocgIJJug3djzpBgPVivI6x2S
	5mypbFwYOAB+kvA==
X-Received: by 2002:a05:6102:8501:20b0:7dd:9943:5974 with SMTP id ada2fe7eead31-7ddc0010fb8mr1031554137.18.1797966740167;
        Tue, 22 Dec 2026 11:12:20 -0800 (PST)
Received: from [192.168.1.181] ([170.205.167.19])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm3866071137.1.2026.12.22.11.12.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:12:19 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <e06ba784-0987-4f62-aa53-76fb0368ae96@gmail.com>
Date: Tue, 22 Dec 2026 19:12:17 +0000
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
Subject: Re: [PATCH RFC 0/3] kconfig: check fragments before expanding
 defaults
To: grubian2@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org,
 "Ahmed S. Darwish" <darwi@linutronix.de>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------3aXkNW8CVUpi379TrarF4hbG"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------3aXkNW8CVUpi379TrarF4hbG
Content-Type: multipart/mixed; boundary="------------ZkyaUQuRpa0ggg5VYUMh90E6";
 protected-headers="v1"; hp="clear"
Message-ID: <e06ba784-0987-4f62-aa53-76fb0368ae96@gmail.com>
Date: Tue, 22 Dec 2026 19:12:17 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/3] kconfig: check fragments before expanding
 defaults
To: grubian2@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org,
 "Ahmed S. Darwish" <darwi@linutronix.de>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>

--------------ZkyaUQuRpa0ggg5VYUMh90E6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Aliaksandr,

Thanks for reporting this!

On 12/22/26 10:50, Aliaksandr Samatyia via B4 Relay wrote:
> Hi,
>=20
> Nixpkgs builds kernels from an architecture defconfig and a shared set
> of distribution settings. Expanding the defconfig before applying those=

> settings can freeze a default. For example, if B defaults to A and both=

> are off in the expanded .config, enabling A later leaves B explicitly
> disabled. A fragment applied to the original seed lets B follow A.

Just noting that there's a caveat: B needs to be visible in the frontend
(have an active prompt).

Anyway, I've looked into how nix builds kernels, and in my opinion, the
fix belongs in the nixpkg:

Instead of converting the shared settings from nix format into a custom
format for the perl script to use, convert them into another defconfig
fragment, as the architecture settings already are. Then they can be
merged. (This is closer to what other distros do, like Debian [1])

So as an example, take these shared settings from common-config.nix:

    {
      NLS =3D yes;
      NLS_DEFAULT =3D freeform "utf8";
      NLS_UTF8 =3D module;
    }

and turn it into a Kconfig defconfig fragment (probably script this):

    CONFIG_NLS=3Dy
    CONFIG_NLS_DEFAULT=3D"utf8"
    CONFIG_NLS_UTF8=3Dm

Then, in the nixpkg, use '-m' with scripts/kconfig/merge_config.sh to
merge the architecture defconfig with these shared distribution settings
without evaluating defaults. *Then* you can use that perl script to
answer the prompts.

[1]
https://salsa.debian.org/kernel-team/linux/-/blob/debian/latest/debian/bi=
n/kconfig.py

- Julian Braha

--------------ZkyaUQuRpa0ggg5VYUMh90E6--

--------------3aXkNW8CVUpi379TrarF4hbG
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCayrLkgUDAAAAAAAKCRDElYPCBXNxIIqY
AQCYSmgxe/JtYNqDw9bJWgtqrV7FR3ZHuxbFBDoLUQmbsAD/ab40+Wbt1XW+sUR9+glKvB4PE/MO
0kY+xJTpIbth/gU=
=xyBx
-----END PGP SIGNATURE-----

--------------3aXkNW8CVUpi379TrarF4hbG--
