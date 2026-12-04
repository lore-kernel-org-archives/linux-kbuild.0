Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393286;
	b=IsyN0K6vBrNQNA3MIFckZvs9puv3Qw5fbz06Im/4HhH9AUNkHzc94/BNsVxSSYZd+AFo
	 UjHahnxltoMQvoTrhb+7lLlh32G66B68+fF/o6Dy8VGx0foxrOWaun5PwivmR/eZ8S3Lf
	 Mv8kvm2netHGr+Jobf2nck2a01FT/6VuOEp3Y56CFrLRc5ITk43mvooSknoYpnyDZ5PbW
	 Q6Bl/XR7Ie5PFlT13geAw9Vh5fpL7JJKFXSVF+JoZnEzctxpil9aGXckLs8aIY5FMVWAH
	 6vnsZaMbVzNy74eOka97hqUNhMlhf0ghwuPzMdjfKb29lDmwfqe2XRw00XR3T+sCwyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type;
	bh=cTVSbuAzwcSBvbq/S9kDVRthvtWSYW/th7oHcslCTPo=;
	b=tXR19mijrPlKUIrDdzyKR0qYYaUWDp+j3qm9P5rl2slqJd8Cdmb4JqsSsxZM4Bhx7QyA
	 tc3yOQW9yo2++mFciaaqcQyCzY5XNFh91ksRdpus9PabgPlsDpKu18Mg6Ts4gVRUtHmhH
	 6rHKCdsfh+/Ass+pbK8129bT1BV2DPci/aNLofNOJ8fpWxom54AtGp9FcjPSwHsURVPae
	 rxqx4Q7A6sbYKRKdEKvPNHG7xBQoE68ntQZHsSSgQx/FoTC9puCulkKuOTLoEI9ecW5II
	 3i/XgWMVDbT2t/ebkKLhxlUfhUvjGQjXTKKbwOXVMSAHewatwmS7b1qEr2xYcU46kXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQkKGSA1;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA99606A322
	for <linux-kbuild@vger.kernel.org>; Fri,  4 Dec 2026 14:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQkKGSA1
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1218269f8f.0
        for <linux-kbuild@vger.kernel.org>; Fri, 04 Dec 2026 06:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393285; x=1796998085; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cTVSbuAzwcSBvbq/S9kDVRthvtWSYW/th7oHcslCTPo=;
        b=bQkKGSA1ZBaAerl9BSw030R5I/cScwf+iOycSTIsgj4t8qDxJP6kUgM4daL8XR04Ep
         zpcx+sUJko7QrAbjTn09D5ANjTd6g9rENA4WMwEl//ihUuc7aj56hkPAmYC6wkFhlTN5
         h2dcgGkMerF7F+Ay7QIPnpm/lfUM7VbVMhlO9OdDCqE5Hc5fI0gD7a2G8y8D/Ws16IdY
         NKt5iBvUmLZxQqRChqZtYQNLz951AupUlkj2649TUR5YTKDEE31pp27MaAQSRvOfcQnP
         G/yDDyBOVmUqOaLH8eSIkgmwJRotmoUHBY3xquhCAjiPyTHxJrnNwXvy80X7byDZopj5
         F9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393285; x=1796998085;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cTVSbuAzwcSBvbq/S9kDVRthvtWSYW/th7oHcslCTPo=;
        b=Cj+NcM/sR+s60hgJs3M+Gd3kJj40eysbKqci1Q+wIuLrl+Je3dN3VZS+4R/z9aKANu
         b8TdhctfRMi6GkBw5YcyFIcgIDp19c3GSSQLrmMiXxKoEeil+8OudDQXTVWRF4rlO90v
         RfqeRMvo5NFwBTqW7CjAOvSDLbYrf58OssbBJLLNBXn007goNv1b7lenxv42PHnwj7E4
         WS63gaGiEmeumUf60hqT/BlWwgZ2KikhBIvzmSqP2j8HrZZMKbaWw9vXxVtH47Eu5oLJ
         3Wi7Hf/FRid6ZxIHCVufjGHA6vHRkdJhOjzO66w1hgkpHuJ3IoMqOhJyjAgGh0vtiB2H
         bl1Q==
X-Gm-Message-State: AB4q+uGv2Ze1+JJx0PZ0mFHMV44Wjjjwkqkfdrsn1knURvrlwJN8RheN
	6pJZVy5p4fmB0PhjTep8SX8KwHqiNirMfMnIfE+6OdmIEaZgWXcBMt2S
X-Gm-Gg: AZFdTZe7OkzUUz7P5R37nhl1ulh+6PXntkhJHwJrzlHnmltKUZJZzeyF5YZ5rwwX+4t
	uHtyQE8HqUlIgTJbWNpmBzGXK2zGV97YpKxo8GXkeh/92pAldZL537109+eNGP7k10oheU+eMLn
	0T51ETDGOz9OuMrWEBY+q/agxmqQadqeJKUtdZHF2g965+sJynvzjNJnqQGtU+FL63r3tfVezrc
	bkNzXFHNkNEAjhlEng3BzKwu2u1/3U7j/NzoGi0Q9pUuQXzo/mknwEwj11a7w1QRLKWjGqEux1K
	0Oz1Ie27tML06yBlAMuHFpsvz/O/9bK5E5mwFaLk/qXYn8+IMfEJbuD2sehkzfY7GtxD4VcKKsU
	WO7Rf2KzoRfoXs3feabSzXz9QFNUZAT4i//1sbSngb3YtZbqiorYv+m0Rc3zE73SVIqd6ynubOr
	gK/Iz2PvY4f98riiMw2tay5Fm/AC/rCuGZSXVGQPr0M7mdyzTR7x0e6j1w/MtpUZFAP+x+eX012
	C6lK7nY1lMW4l9qZq75QZiXaNqAZJvAM0NAka4eRnEqNV2vBIQMlQUAuY3+pzmPwGe7x0NbxrU6
	zFEzNFsu6Q7gL7z1G4+kueKELdcodo5ZfQJ4lWIUvinVSjHJIumb6KzrOt9uyDFY0YJrZon9Yxm
	mIoG0zWKLcF9Z+iPZsEHn
X-Received: by 2002:a05:6000:290a:b0:48a:f4d4:e1f3 with SMTP id ffacd0b85a97d-4d1ea1d5cafmr5362830f8f.13.1796393284450;
        Fri, 04 Dec 2026 06:08:04 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d87sm5333007f8f.40.2026.12.04.06.08.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:08:03 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <e9e50640-7067-46e1-87ce-3bd14357fdb7@gmail.com>
Date: Fri, 4 Dec 2026 14:08:02 +0000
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
Subject: Re: [PATCH v2] scripts: checkkconfigsymbols: detect references in
 visible if statements
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 ue081723@gmail.com, valentinrothberg@gmail.com, stefan.hengelein@fau.de
References: <20261202131558.6820-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261202131558.6820-1-info@daylightlinux.ch>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ipTy1kQyhoIziUcomWyofEIO"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ipTy1kQyhoIziUcomWyofEIO
Content-Type: multipart/mixed; boundary="------------HWl3MKb3T06it9c6llhGBh1n";
 protected-headers="v1"; hp="clear"
Message-ID: <e9e50640-7067-46e1-87ce-3bd14357fdb7@gmail.com>
Date: Fri, 4 Dec 2026 14:08:02 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] scripts: checkkconfigsymbols: detect references in
 visible if statements
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 ue081723@gmail.com, valentinrothberg@gmail.com, stefan.hengelein@fau.de
References: <20261202131558.6820-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261202131558.6820-1-info@daylightlinux.ch>

--------------HWl3MKb3T06it9c6llhGBh1n
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/2/26 13:15, Hamdy Abou El Anein wrote:
> checkkconfigsymbols.py does not recognize menu visibility conditions,
> so undefined Kconfig symbols referenced only in a "visible if"
> statement are silently missed.
>=20
> The syntax is documented in the Kconfig language reference and used
> in the i915, I2C and media Kconfig files, among others.
>=20
> Include visible if in the statement matcher so its condition is
> processed by the existing symbol extraction code.
>=20
> Tested with single and compound conditions, whitespace variations,
> ordinary depends on and select statements, and comments. Running the
> script on a temporary Git repository also confirmed that an undefined
> visibility symbol is reported while a defined symbol is not. Checked
> actual visibility expressions from i915, I2C and media Kconfig files.
>=20
> AI assistance: ChatGPT identified the issue, prepared the fix and
> commit message, and ran local regression tests.
>=20
> Signed-off-by: Hamdy Abou El Anein <info@daylightlinux.ch>
Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>

--------------HWl3MKb3T06it9c6llhGBh1n--

--------------ipTy1kQyhoIziUcomWyofEIO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxLJQgUDAAAAAAAKCRDElYPCBXNxIMSe
AQDLIBc5JsraZ0AjuGzgyKwmFvuo1I99wAwz3mZuDSyH6wD/Wv9sXl+pa23YmPdqgDn1oXFLJke8
8PqKiRo2JCc+WwA=
=Pkft
-----END PGP SIGNATURE-----

--------------ipTy1kQyhoIziUcomWyofEIO--
