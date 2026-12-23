Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797988866;
	b=qSFYOUpsFNYP41ufdMzoQ7P6TjtZ6SkDRdCB/1y5EDQx9piLEGu/RKDUakkaYx/gRFAK
	 sdbLwy9h+klVA6jc15ZiZJ44F6Ihull2qgrwkk9xnO6wO5/UtiABTwQgny2432gO44etU
	 6AU1jSIfq8TBA6rV1vGCXIIYDoi6t26EnVIFHMuo624HTBOWOFYVjntC9K9PrhXwDnGqf
	 mHpdDMU+rKvd+RSIwkyxYhLl8cy5Bxov1KFjkT0Fl1YmnBQ2pHfiDncV1DuunQ8j56uKy
	 3W2tyxq5CkJaJg8T28FiQxHDnYEK4gZmG29ke45FIbhycNAuvmJYfRTIHbL6yg20hmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tvgAsMzTI1dsckuRLpC9L8fOHfSOuJ9jIOguiwEZuMs=;
	b=cYuCRJwsivyKgKGLEzrBGxjtlVyQ4gtDu2o37OdTiKzlu7FR2E3C9GdlBx3ob1nO8OYk
	 nuDZUoWU6wlBZ2TqI4Am7SA87WCIfg83frL1tkOOyvgSm8O9ZLtJY2PzQUL+nHdC75m4g
	 SeM7creP29+ZAYH5Zt5nruoAQBb7a4b3fRMpj9DJkJzKVnpZUPwYJHneRX3FNBR9js9ZY
	 o3S3S5768GSrmRfTIhgHLghFsAcqZCNJzzgteQK3TvpJzR2x+l4DXEgiHEId75/EEQrDQ
	 wi5nTTC4/TJ1fsRkVfvcwLhif28wC89/KlbJfAS8zSqugUuUPpsDKvhzjmf9gMHkYbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FETd1Ftn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.66
Received: from mail-lr2-f2.google.com (mail-lr2-f2.google.com [74.125.230.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BF1606A333
	for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 01:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BF1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FETd1Ftn
Received: by mail-lr2-f2.google.com with SMTP id 38308e7fff4ca-3c2e044de34so4576871fa.0
        for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 17:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797988864; cv=none;
        d=google.com; s=arc-20260327;
        b=cZE0gGefv2EbTXFq/lkYKsXPz/ILJg5s9UU+T4ffnfi/iyJ4SlKEGB66mSSNOSOG8H
         DHXhBEkHg2eiCIxeOoXNOl+07QAzgd5Jqlv/p0VztnSzqA9of0I7NusJfixnk8+OxHlO
         iHreaTflUveSjyX7oyh/5L5hB/z8HNDxU9F3FvoJcEmpKypL5I1tpteEAI94n/W61oHZ
         IpAE+rEO5XBKcGDTcTD/GyvkF5VVPpdVsqdm+YFB2PoYlEF1Rgmdc5jDhMspCrPkKNUM
         h+bhs+/GQN7uGu206gJiifKpd9u8Coydguf9oiyscuZ8F9l0P+vWXMzL/g0Xhv6G+vyK
         GsTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tvgAsMzTI1dsckuRLpC9L8fOHfSOuJ9jIOguiwEZuMs=;
        fh=8l+9yaBf/7ZgrsBoBN2v/OL3YGeBgLKao81aWQK3dO0=;
        b=jtBCrGFTbJssz7FhkEtxp+kSs/utdUAK+cJFSPfgzRj2TbVDRvMEfu2avGxZUx5ED5
         mddvGd5BT9NZZauM7hFJZBZhEv0u9J/THmasOTdWxEJLpAtOFA9Dd51hNaxOBWFF3+HR
         5y3FDQYI8WjEYj+9ubE6nZK1MhFjRT/3ve60k9vUgwvqzg7JNiZ/R/0FIRm6C4E4X0pX
         Dez6G1GP4rXJNcIUUsvljJaDWZb7Et7ruLXtgeSytHpVuAzBSzETmA2aBbzdBSauvNPa
         rxZxx8BFwttPKcUJH/kHe8esVh+t0au8Bi52shmO3VC8mCau8B5WKfRFotrstgsbRJYE
         47HQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797988864; x=1798593664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvgAsMzTI1dsckuRLpC9L8fOHfSOuJ9jIOguiwEZuMs=;
        b=FETd1Ftnx1RakTg0Ke6yZAQDOvSMVebhJtpKBIKX//V6JnXZ3JK51S8ObpcebHkpwR
         MPWYeMuuMlZT7HlyflINr4BEbJTQOniPXvujRvwgbZ2Q0iwvs3pACl5kTWXFrvtStbqn
         TT4/PJgNmwjamU27r2iGWDdF/Fxua4EJFnpON9FGi4TBfEjz/LX81op+4Gd4dbFx8P3q
         96q2Aez9XLGUqIiC2HFFpf7Wv54bUF3yUwRNHr7dvt6b5qaOr8Nxp1fgIThPlwtg340z
         h7lSLv38Canedr/GucaFxfp6t/TOonYGurGbK7JeJDZha9HXOjHAyQU2HTifM+8lYpd4
         5uzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797988864; x=1798593664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tvgAsMzTI1dsckuRLpC9L8fOHfSOuJ9jIOguiwEZuMs=;
        b=n+tr9BWegC6IxZj2kSOH2UC7MfcYEmm3z1QeYoqx7agF7Hb7odeokWrgqWC/YsCdK0
         HAH3szoyM4/6EXN91n9SE9dBJ1V1lZ7gIE2rY5fWF1Bg/YOMXm7UMJQOkQ1nJXFGaokt
         1SWv2q9kbNB3csOc+rra++N4VCzW5wPcYS0eB7ZLF59McibRuXILUXWOiHbaJqYIbDiw
         +Gw6E9zQyuJ47+Zom/ObOm0cRHc993DNimbcO7snA+aqm3jEOASSkXg0lXnfrnbJMQ4G
         /+RsPsnfgxFL80bnjrmDeOGFbdRnq3jsHBNs/ihjPcPfWW5knq7PRl00fbeZfOJ9dX3w
         l8zw==
X-Forwarded-Encrypted: i=1; AL+hErG8TRfZeEERc3dRQ+pZqsm0x7BsU+L5u4g5aVRS5I7j5fIxmcJW0qNxsUsY739HjYd2WgxN5/+pXDEuVfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwL9AhTO7Gbrx9SIH1jSf50VtWTmKVMZDyj38cduMbqgOAeY96
	Dc5CpFcrHF39MkV+Hld2O4YCBJyA1GqzRjCSImrEg3Mg5Zr4AWWKXx3r6sAdYG6xtsfMPTr40zX
	vxqFle9Nj1YBQO8C3wcX5+yviq5TcLdY=
X-Gm-Gg: AZFdTZcGuqxAIR0w2eoxdrTUcuqXSorBRD3a8z3mH2G4ANHkPX6HFtx/AStO9M5JSoz
	FUY92G5c64Drg1hq0UMqaPiptuXki1K8ye/SAC/TF7pz83mI70C+sb5lr+rYkOb1huUM5WVSC+Y
	eEYWHXuooSvKnfV3xCka22TkfbukAeGY5ZNzn41uRET2/qMoBv5Lu5UJdvjErhQPH0ZUvC3/kRM
	Y7HJALWUwI4QyFg9zXLbo6d6C2rQJCZ8HoYhld7AUKxHoVT4gmwyTK1prQtJ68/BjdupGtMHiPY
	WS93X4Xb7M93G0qipNpG10CypYs0TXsQ9ph36VNX+ZXoryBmwm5kqyjexWz2S9Lr6xi/FEQY+Lq
	e1qahVYMyPUmLPu9qGczAHwt4zoNnyAj5hCYYaJjbzm8wPR23Hs2yH9kzZq8uVF10GAh/L2mCm5
	/67FJc9uu8497FMPRKG8N5J69eEfqKn0ibL+P3+p4SJurS
X-Received: by 2002:a05:6512:1307:b0:5c5:c3be:5d8a with SMTP id
 2adb3069b0e04-5c5c3be60e0mr173034e87.67.1797988863446; Tue, 22 Dec 2026
 17:21:03 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222023407.41401-1-langerseth15@gmail.com>
 <20261222170241.GA3243299@ax162> <CAAY2dPnmPEUNg1kh5b=jDiDe+hEhwC-kraNekMLwTK+B18Dyyw@mail.gmail.com>
 <20261222224612.GA210245@ax162>
In-Reply-To: <20261222224612.GA210245@ax162>
From: Seth <langerseth15@gmail.com>
Date: Tue, 22 Dec 2026 19:20:45 -0600
X-Gm-Features: Aa3M54rsIpV5nfnS6-IW1jSs_V2TKkYxGZJ3hzh06hwbaYz45IUDNahD0mkRetI
Message-ID: <CAAY2dP=6ZvmvgjdXrzbvQGMDbNuCwv3Pqt0nr8GE8v-WLOKY-A@mail.gmail.com>
Subject: Re: [PATCH] kbuild: quote variable expansions in scripts/build-version
To: Nathan Chancellor <nathan@kernel.org>
Cc: nsc@kernel.org, masahiroy@kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Otherwise we would have found these issues already,
> most of these scripts are quite old.

Thank you for the explanation. It's helpful to understand
that addressing a static checker warning can itself be a
valid justification for a patch. I also appreciate the
explanation of why the unexpected input scenario would
not occur in practice.

I'm a high school student who wants to contribute however
I can, and small changes like this are within my abilities
as a hobby scripter. I'm grateful that you picked up my
first patch and that it made it into 7.4.

If you're still interested in the change, I'd be happy to
submit a v2 with the revised justification. I will apply
your feedback in the future.

Thank you,
Seth
