Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703958;
	b=RmXtF+KW/5P7wZfXBl4TVQo9f/j5UKLsPXz+OZewmmm8W92AZlkBX7tPXVLZ1jJ+SsVr
	 QM2nwNsQyISaE9xVKorMULaOYfQys/BMlLmMqJd5Xpz+/KQ4MjJEPFOPR53JxOpAOPK7f
	 j9LBovtaQ3nZpSw+mtrW2GRJuMiQvHoPuAL/2aLx+L8hcVvpXTeaZYdtoDsoyf0vFQGrp
	 tX3o5UdP2S9O55/jsF2zX4HjK/dsy/wBRGzl+dSEMmNnjrgIjXBX03YeMqhE1odNUf1uk
	 JME16i50//NNN7v5ZkrsiggU1SJlSJeomPGt5ylMPhT3wetZHjrRXk9fgAHmWngIJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
	b=SyyJMF/sCET8SmHKI6SGmka9Kjb5h5jTl8RKyxPk34Llbp/WAL6YhL+Qjp0Mx6vJNS4t
	 SFtybfCiDnUuMRoNhhKCLVQB/7Gtr94VV5sR5f/HD77Ggur5zs4l2n7RBEbHnSJUCgvZN
	 V/6PDrU1KXEn7tvSusW8IDjxNAXkR5Qs0C6AaQzo/3Z5cQXHdqiVR1PGONhOUEO/ktQmK
	 WwK88dAMkOxhbJfLDM8QT52yV1iYyVSy8QfQ/uIGhd6WXQBZ652EWgnqbzH66UVz2IHYw
	 s+hkIi71lBOD6T0UcNOQ9R8bnfJjf1FI4VFYM9eO0Vbod1/16n3JfTpWNXxM75YK0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LROaseUx;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DF4606A32D
	for <linux-kbuild@vger.kernel.org>; Tue,  8 Dec 2026 04:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23DF4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LROaseUx
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f11330e550so2809555ad.0
        for <linux-kbuild@vger.kernel.org>; Mon, 07 Dec 2026 20:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703957; x=1797308757; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=LROaseUxfQu9TUCYVg1d6rVRpSqHSRNlU/M3eEAH6tORsm9ie+CW1i29uUM9VwDgkx
         MH31oFGWlShfVTEsPCrYmP0Jv4mGkttd39JSnR3XPv7eBqZlTTHZUq60KEjwTlVoWwxr
         qj6rXy14GyeCVEXMCoCvFKQXOXo3sHLmnj+2qZChojsWMK1a+dbLACdyS5133GUNw46R
         ENhR1TDMH/yK6PTo4HWAAHwTFqTtYS8E7S+3eF5YDYid6qOw0sPto4vIHLuWLRHuZ56W
         cFl0CJuHOSVKO2h24fbdsYzhDxSsAGezKoWJPp9f1FwJde3RBdr689yBy7kTf+J6ndjk
         92pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703957; x=1797308757;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=F40Ny7JQxkIlQ1HqPi3HvgLGAFos4ISqjVVHpirN4jawzc8f+b2GS1IZIg89meY+Ai
         nEY/3H7YGKQmZ06V+DR42wmIkr5dIOVQD7WwvWV2xLWL/Nlt6xCy85GInSZVlJ1N/F4B
         8+rn6icEcg95o6CqlubkcBTYcIK7Rg/jVtlJcY0jJDk3Kdn69Zm0ELWAtEBxbJjV0Rp/
         RbqLSMeee9cXKBxhuA0D4Z45bCgCTlhikPDS4OHiFp+6YPXNcEwksZh05mpkufhObg0/
         MveADcBuqEAHoHXC6LXGSRmzWDaD/7/kx9X/RLyanH1wjdIsQYrR18sby0M8M26Yzx0R
         WSCg==
X-Forwarded-Encrypted: i=1; AL+hErHE9YyoYmCPa6s6EmXT7zzVVOvTAz13jcMEfERAH0Voc/cC8Mw5xpLlvOmq9lZcb9+GL/kAUFdI6/aT+jE=@vger.kernel.org
X-Gm-Message-State: AB4q+uExIvtLlq2E2uZpRMXax2eamKLNjGg8c7G5mbUBHwrkl9RwooLA
	nfMH14CvkxkxmZC7HLgGx4fGbexyuED7gkwZxxxBSq7D7vKoAnU8e9Md
X-Gm-Gg: AZFdTZdQwdF0EnR4YDG7HqRNy5LaB2hQHs8nnD1ZFF8WBwL0wM0RH3piHnaxVDZIRqf
	oc5OSsEEJFxEpt5l0SqYtDFAo5qh1FCQT9HOByoAEhWch7IlcIC1XCQrJCH/S7iRxdOC01tT+2P
	rZQc2o17bIfnQyk0HI8Q0sckac5i59cz9rQXNC+gWeKlt4EVkBOpHSDgP3h9eOkkh22qM9TfQCx
	W8jCoQ6srmsK/sjt6LjQj3Zt/TDNfTyHHCbDEMwZFdLVi45ui6t7KYFPw+HAXfti6NIYaUOjNTP
	s6OhWMItNNMTYJ/GGcpeh3URYj4NUxdFnlYZ2tEXiMLybEgvFQiONzrvWC+4oS7ZKlpemdg+sTt
	3f2QCrlC1FmSVjKKg0YVn0p4hO6m6c+TI9641AvffxtrX3ixSBHaaJoUB0VEI6QfybrhbrBp1ai
	YwkCjKoGiK85E8+kmoXnUGnOPY2gtuQD4SqAZBjQz+fM5BIvFkSqpFWVYBMFBrqB78InG0qRKuz
	9ZlEvC2esgqxhTQZycy6c6Dr6HJwoHFpEcqD1xV3etKErUwSUMG6znxhBHBds8pPZvxhPl3EoeT
	YBz4DCm8DpRN67f5OyJ9TuVruU3tvhzmpw2sI/DEBOZ9xEc6yGx8CFBhGGPAJ2g8GSabzoBZJbk
	wRb0TRGOnJuOOSNZSkvCQgigCTevCksqoZA==
X-Received: by 2002:a17:90b:548c:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b5e06baec8mr11189215a91.37.1796703957495;
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd044bbsm2095174a91.1.2026.12.07.20.25.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:25:56 +0000
Message-Id: <DNF2EAZH47YZ.COJV5I8150K5@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <linux-mm@kvack.org>, <akpm@linux-foundation.org>, <chris@chrisdown.name>,
 <acme@kernel.org>, <yonghong.song@linux.dev>, <eddyz87@gmail.com>,
 <martin.lau@linux.dev>, <nathan@kernel.org>, <nsc@kernel.org>,
 <linux-kbuild@vger.kernel.org>, <ndesaulniers@google.com>,
 <morbo@google.com>, <justinstitt@google.com>, <llvm@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <ast@kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>

On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
>
>  include/linux/compiler_types.h | 8 ++++++++
>  include/linux/percpu-defs.h    | 2 +-
>  2 files changed, 9 insertions(+), 1 deletion(-)

Nathan,

this is a prep for GCC build, so kinda in your domain.
pls ack so we can take it via bpf-next.
