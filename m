Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014617;
	b=2bpV+AW87wHyqkO+FyT1pbFrbCcvgoVbj9xXhHTG3fAO1Pyl4vI/NxeZqQIi7cwZl3WS
	 kgS1KxYyYoqRCfU2t4AcIxRcmx0Vh1WdH9mUdyjKjB0XyeGTpgsGqAo5ZPfsxMEyDX/q8
	 j7QoA68mRYz8CD3JnNrjo7+FkvF6sVoVYSE+F89+sWRJjoegBhT3kfhU3c8Xqw6u5gmiM
	 aH/NPmxiEc7dn/dheVUC08Jn5qFbA9KonkPM6DVntBliRTOAUlyTlFVeZTGZhhsqnzvWr
	 cPLRvdPBWEL8zmnTwxwFQZDKSgg0kjrWDDARLNnva+lCmf+mupkBBkQEHUiRGlv4XJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
	b=Ea9Sr+KkBNcyTuAWIvvvMhI/VqpfU7cvB0IIXgOPXzPW2sbewXapjU8eOd14oSEkhLdw
	 LniZJES2YVswIfF/03ogUh5IvazHPLAo1BQahvFENmXTBvTfETtqFW/SNZM+QdbK2clr1
	 JCywjBHMVrQ6/ef0vCOzGZdijHOSxChD3oQtOkpsjhwp1x4shzKKLGIWKvo4q4K8EzrlU
	 gC/cQzKfzCWtXU0NYyLeQwEBV9N9UAduSGWNHz+OxmZ4l5kpUsbo5T2QM0gswHFlo5cft
	 7iJfoYyH/4OqXeRgBBr/fhIPZN8SWyL8eLmnAyUuTQ8Jy+/AihfNCevlOJSu4iL5P8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFC5606A686
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 18:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFC5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7db2122e74dso810117137.1
        for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 10:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014616; x=1797619416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=lqPm1e1dWYdAHT93V0CcvZjnTgS6J44qtp7ctZ+ZWGWrV65k3KqKLePiHXRSha/8uw
         UZ6IsBbVeF1eI2Vs3vdchceSvCtwGjpWzgBHFjBIt+MVTF4BKdw7cb2jeRuDpC02/EsM
         CuuROQyvtuZWGntZqyE7xdfhonqhLUegiSZKbtTlczgCBPblEjCbX9Xn3ULxK80mrQW5
         Zmmi0QyFcWmcAezP2QyiT+P4LBRMsebTz3Vqfb1a9kTbNqWCgRW90IcnSQNfbfsYlKRj
         7mszKz//ONBUO1dHHjKANb16v4pzzZfY+zXwGVLK6fRVH8hbDxHdZOhL6dzirCPDM3DD
         In1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014616; x=1797619416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=GQKrsHp7d06g4SbdVnG150ToZI9lN7WWn1G/r1ndVkUnTLOT0/CwXW2sY7n9G7cl7z
         xwNEboEmklMQU3QrVni67yFratuxFVi6eMER8MI02U4Spmt4jbO0VVDcIHbn1/AdLsO3
         R9GWv7hhNtQxA0d1PwcHLMOGUMN9ma7SUSkfrbcZcdFoHzw/FOHBZ+QJCokybEDJwWsA
         EYnvG5CEt0h3hPbgEtlhVXB3YW7oRWCxoAus6T6g50Kt34qgtkBEZoiGYgkHnbvHbVtc
         Tu8cOusdzZRCqJIS+muKoxBJfhPWZn+jhUibxwCfyjgS8zyGhUxCqJaR7HQJH3UjTeRS
         Qkng==
X-Forwarded-Encrypted: i=1; AL+hErF+FYMhdN4Xr48cPmmqS82IZGCak13zs2cqT928nEPHjHX0XW+i74mvOD1PO5wvgc7+XnYjXfFKuB3Oa+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+rcZw9iyY7Q3Z4L7S7sYXz4adFaHKGJyRjkc3UexzfuUA1+iw
	d5VRJwAj0iS1vz50rVCJImAJBaJb+qAMWhfFEktY4jsil++KElKUYpha
X-Gm-Gg: AZFdTZdr26jeLJtFzke/Ht7qugCAyEgVykVF3Mgl6Kw55FMM557AFAAmDdVWKkOSGz2
	duwr20AAPu2HJSE5f5w/tjGbKvPjTpnmFvMNJMAOTqxKOIxtl2t21IEgP5gRSivdrBBLpXIyUAu
	vrFjlgAiau/WFpgljEhzhe7ACN5RUhSgSfAaro1Jic1e2VhRIbQRo7jUackYTIywn6UWQLRB0Xe
	YPgtI1QmD/MjVYIGa9vp8qoppDn/9HfT6LRMeREyqVTR04jkPRt2rN0vDkqIlo40KyKQwMcF3Sl
	cUDWCifkVAJCloXKf0mthi9O338ES55697dQ3Fv/K4l3cc7dtue6QXQIAm/Kcuh1ZP5XTNYWe3R
	u+30adkzAUCqdC+1O64ioawSFpofYCfI0rr6RccNFuLvr6Z+/b4+aBxRn3plV7kgnGQI0epxzEa
	DXQNtj34GsYtLvdexkFVCMwqaFeX9swyjQanFFjRUTiyqZbFPT1041pu4MErT81hxDAWFnsJKMb
	pbKU4ZOZuw2AeziDj2FU0b8z6D+o/ebMprtP33B+5IZhI37HbcWdMAgcQx5jZZe2xM2HTn7/axI
	D8Ztp/e0aNLekXuQ2ooYRhgGWf1/h9A6EJOtsv6tf11aYflcWJO7DiJmVYfdSpPHvqftncdYdvR
	F+T1Y26yCS+zMDbRZrzXWxRf3S0lRaUBMFg==
X-Received: by 2002:a05:6102:4414:b0:7db:276f:bfe1 with SMTP id ada2fe7eead31-7db732960d6mr2983403137.26.1797014615386;
        Fri, 11 Dec 2026 10:43:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d148762sm1314599241.1.2026.12.11.10.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:43:34 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:43:33 -0800
Message-Id: <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 10:23 AM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
> Seems like Omar and Stephen would really benefit from having ability
> to have global variables embedded, while keeping much larger "tracing
> extras" BTF separately, so that's just another vote for a separation.

I see. so the main use case is to keep global vars in vmcore memory.
Fine, but then there is no need for separate .ko, ELF section
and sysfs file.
Just add them to base BTF under bool kconfig?
bpf progs will be able to use them via typed __ksym.
That would be a plus.

If we go with separate ko then it can still be one 12M ko
with global and inlines and kdump service will load it
at boot.
I'd think for drgn run in kdump the inline func info will also
be useful to stack traces at least.

