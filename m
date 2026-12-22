Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797960557;
	b=TGijzvyxvoRt07lB0zYRHdz/fSJdSMfmlNEtQWp6ZNVj5/HvZp58pRZjeAjuLetfJ+Pg
	 yOAf2VAdQuQ/OfXM2YqTBw5bfzZmQG75cle/liw90EcZtAoQda2TdJM/Csw0+Q8Qbcin+
	 5OCMd9IHEG+A5bC9noLX8T5bmZRq1K1ZMScQ/ZIJdyklipPPJUUB2GtazFZ8ggsXDFkan
	 DeTbvCnxDqPOZ+gqku5m+uwUHZNLHPK2uv2l1A8C8WrTp5TyqirHeILqSJpHIwbWaR8mb
	 zJUqen0wjeC44jC6n9NmqJKbsmfWTJe7mnFIhMCKdFoHhC9wmok2Z3txYGVmnyFQr0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/nZJr6cHqVNdkXqYWXvRLHbc6F/ABYsNydQrPV72gvE=;
	b=sp8wzyjZwFaW3+yGIbBv64yFlwtlRYzdxQhz/l6kvY9TheyK0erqT08sHMUQjpONr8hD
	 +7kEo3mqBw4KdpY6JT3EqUVkPhF+uGKd8xK9jXbMoLdS98JAOZSrZB3qYXm6/kRQd5FUJ
	 eeVEg1qtsA41JGJNUvjdNbEN/c/1vqk8gNa3RKw8ha/QbKXkHq+39BEYdYEojFjKOVMps
	 sXjp2uWB8YrcH++Ur4yx77jNd6qqbEbK6NtyXBHKc6t71zwxxEDuL4KJF7ZMU6HNLIO5+
	 qCOYgk0ximVn7vsAXEUIZ8V9jwxWsV2PdEMCeoOYm/HmY4Jmq7clNU7oHKn9crggesA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYL36kvK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.68
Received: from mail-lr2-f4.google.com (mail-lr2-f4.google.com [74.125.230.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA61606A333
	for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 17:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA61606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYL36kvK
Received: by mail-lr2-f4.google.com with SMTP id 38308e7fff4ca-3c2789ca991so4003581fa.0
        for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 09:29:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797960555; cv=none;
        d=google.com; s=arc-20260327;
        b=Lj3ijCQsdxOzkh+EQmnySXMbaszrr1ySKSQShpbmHWGzdIKGL5ulsDWC4+cI8Tt4N6
         X0WmaD8y5HZFKlSo264FwuRm4L8lLSlchxhYlAjl18ioLUapm7MFmY302A8NrwuwcmRT
         1JY3JoT3Mj4I7IZJ8DdH/4MbTMKduP1fbPaoOJcR/DEMGU0vUmm1ntuwPHgKa6U22osy
         4YzVnMpMy3C8vhirzzzDFSlypRYJZ+ozCt1tU+FH6kx1RkIvJfot/3B9fdkRFyCJHWuG
         WbqmGJENZrftNgyitrHUaxDipwlDzdkb0dhXSXQvClYEOaM9zCG5EKFM9m6jXi4wKVLu
         DoWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/nZJr6cHqVNdkXqYWXvRLHbc6F/ABYsNydQrPV72gvE=;
        fh=qFXeO0h6y/iYSWlKSSGdUSzZzzDV+2lF7aoFDxTh/PM=;
        b=YmpOrgOeGAvJaTOXGm9EtnCaGXvoKPwbU0CTj0DTIxTHSFG1Qpgl2GyQop6IxCRLjD
         MsQQV8LH5BtPdgmKgSh2R5HhxUkBQgSGHrv6rG4eEi6zJN9NK3/EGtyfnu5X1v4BbfI7
         0okCGB/jH36JkMVxYvjyeZ3Ay2V9cfffvc945mh46nqN91LsAljahP7fp8oO+QoB3mNl
         P/ptK0s2ZnBAxE1UaTRxzozfKOqLYljJgOxWckROH3kNAP8YW+sant70cLEI1w2XHOT2
         IKefx+EMeoEEMOlFEDHDGxgo3wbLP+2efPDM4DCsbIj9btdt5v8GM8LVbWKJq6e+qp4p
         TH4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960555; x=1798565355; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/nZJr6cHqVNdkXqYWXvRLHbc6F/ABYsNydQrPV72gvE=;
        b=uYL36kvKhwNsgKPTXHzp8Wx6YYWqduCxHNXaa6UnUWRXObXtgMFMzknN06OEQi4BT0
         XOKVs/FId5sUYqxln2pDIAY/xukqA9kh4+e31WfqpVAKPr74w4SOI3SnWQjgiFda6zCM
         nNbysXTFowDU9Db4QCkNZ7hc/uDVtaQUoFCLKY/bhqxIfqjxvSijEG39nO78Lgg1EgkC
         40GCef1yyHTgFHduNEBHMnbIHaL5/VoUC3aywmyOzKIWgaQHxtqSoUl5Js+mYlfJvNuA
         19Ga6EFKtWxxMyOgRxebB2pZyQCld87wv4c1gKnlmk4scU4fH1Qge2Eg4WieLTKgRKGi
         WBoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960555; x=1798565355;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/nZJr6cHqVNdkXqYWXvRLHbc6F/ABYsNydQrPV72gvE=;
        b=ODYCZT0DaO//7XImCVbNfHonj0y3iy2zr3dV5jbxem/ZgFtY741MHM0ZeCDHFuyFA9
         r6DCHt3jTRXpDKxegVEKwN9vNF8BkRXNF/im2bynyu7zN1Q6rJoLa2w6CqZOW1AQPVj1
         sfvT1GB9d+ZB530hM2pqcS7wbv7Bot9UuDwESoN2UC3/8PA2a5EE4hRGDap6J7C0yoc+
         UOoM5Rz9d5sdd9/g4MdwHi5lm5wXeQo2YYNh9QmjjmDuV4oIy/hiAaIJ5nA1oN3gwsD3
         2cTuhDig9a1dqfPt0zFtdkw/JYeu3e+jnCXLsCbqoIEGjE+OElx395ES/gNEMiHzgdwM
         DD4g==
X-Forwarded-Encrypted: i=1; AL+hErE6egTFom37B0COtRZ20EHtoxQD48dhaeyfLdM7UHaYSXG5ddHIh+d2yaKJyNSuI0ULWQ3iEdYH0MJG6AA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK86fO02xBf0e/JS+n4HeTuVmObYHL+Aw3DSrwxtfi4p9LCUI7
	33Vv+lZea5O4uNEBr/uoK82HbzvwDY4Y9da2h3vA8G8yRL/gpVLziATFovfMxKc/Qvle4aodix5
	hJIS8dq9hDSMYH2tfW0qTN5JO3RkWbqk=
X-Gm-Gg: AZFdTZelYQ04l54NiRDbZYsyJ/q7B6tvpN7TXJ43VTAZL8CkViBhfNvDCchfTK3n/e5
	sesU4LeDYyewIb2wNL6e4/nu3YakJFTL+VjQI2lC/8kP7z02CsKFN5zUwmobXiIBkrMhkLjDbJK
	l1wOo8A+xSScdR05pd3ZrLZVmdQmV/dGStLmsnov9jAQt24B1K5hr+vg/FCCgEcGHJwV9js/DOC
	q5ZIPZ4B2cvk8B0voREAkBk0LTIffV6VlyT5Tgf5bZr8q9lynyhDe5ZSmfrzubyvgugI5rD0RlN
	f+7kMPg0hKsJw9iadnpQq33FmDxVP0pbXoT7PvtRubnP+YqRsG+A2VskaT3plUTeS5vvHxO9g9o
	JYaFeV+GQjvFRWXmbuB6dHKog/eRn2JcIK27+0Q87JbEER4bpG2xKiBjVxkkY1Cnkb0Y77RWD8I
	Hw+G4+RF7P26xDO8Ri51XUcqBRE+ML0zgy5vP1aM/lfI//
X-Received: by 2002:ac2:4bca:0:b0:5c5:3c5b:2a67 with SMTP id
 2adb3069b0e04-5c5a3d32400mr676022e87.52.1797960554928; Tue, 22 Dec 2026
 09:29:14 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222023407.41401-1-langerseth15@gmail.com> <20261222170241.GA3243299@ax162>
In-Reply-To: <20261222170241.GA3243299@ax162>
From: Seth <langerseth15@gmail.com>
Date: Tue, 22 Dec 2026 11:28:57 -0600
X-Gm-Features: Aa3M54r36ZXvtE9Mfu9HA9S9EXah2om-nEpvOVonfzIA2KPyE5S5FbT6MIdVsj0
Message-ID: <CAAY2dPnmPEUNg1kh5b=jDiDe+hEhwC-kraNekMLwTK+B18Dyyw@mail.gmail.com>
Subject: Re: [PATCH] kbuild: quote variable expansions in scripts/build-version
To: Nathan Chancellor <nathan@kernel.org>
Cc: nsc@kernel.org, masahiroy@kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Nathan,

> .version is fully controlled by this script, which
> ensures .version is always just a number.

That's a fair point. I viewed this patch as serving two
purposes: handling unexpected input and defensively quoting
the variable expansions. Together I thought they provided
enough value to justify the change.

Given that .version is controlled by the script, I understand
why this may not be worth changing in practice. I'll defer
to your judgement on that.

I'd be happy to look into documenting KBUILD_BUILD_VERSION
to help clarify the intended behavior.

Much appreciated,
Seth
