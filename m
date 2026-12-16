Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397224;
	b=gB9jRdZNSOl1mZW3FwFr0o18ksp7HEzEq3Dj0zbkK3V+w62fuCCOdRXRWY2WKvoyzmM+
	 dHvIgNyiM1X6t89i3qce/uE4GNRtjYLV94l95GRx0+StQBJ8nVRROElWqIaBAxaLk/SPE
	 o7ffw6mDObUGI6AXdP9ee4HL8pcamrzLfxvzCfofAFzWnoiP5xvB3IjdSCE26EoeDPStX
	 pDkc5fk4UjxEvCsEuY4fqFwWLgbe8zmFENrdWCeAUt5d6d3OPortedKsdcS+N+FOyNSRS
	 cllMUjOa7GTmHJL2wgsQJI9yLWKOz1tH6lkKwWmqWwRxylEdmRxJUBMtHFTFDvYmJrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
	b=gDYRlDjHkAB+YQE8NbaqmSiXmlehSAANLX5uIqs/zixcPNZy5wYSTI/s+im0B7dm+QgS
	 uu2hO8AbrTTpqipEa244a4atfgHfd+ukyTsVQJlVahQYPvqccaYct6Buf3xR/TJ/y89wT
	 jS2H2Os5mbDxzl11nNk/0Y9ZYEUTyrJ5wlyTGRfCu9uPIhRG7bK5Zz42FXJopBqWTErLA
	 Rz1odRK2bgV/9D/y3Ws9Iqb0/+FjdJX8ZyL7C0MJUKX9k5Gi9XV6LRIPAE3o/LWy4JyU9
	 X8Ge4200W+94MMi2N+lfj2oMmIrmNGWoh9zBaXsJobLvpypA+/BIQrt9aa1K+UfDY2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2DRpuKk;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F73606A31F
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 05:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2DRpuKk
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so568975e0c.3
        for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 21:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397223; x=1798002023; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=P2DRpuKkGiMYP2ZRJRhjut4/S8bnk4xiXLSUPjwkMP/c5fkqIAl+adx98dZO/jK57J
         4iRzS5AD7J+jeMjs2lqGQUFFJ49ebBOK+IcZNWf9NOsC0D48kkUBR50QOfiHBZiotr8F
         hc8scrYyYVNTyuPpjJoMvhvwngs43NC5aELCVdSruIv7kwWRZKIN32hwvhKaTmOD3IIG
         eBMjGArO4CyeY1lh94svLYKhwcD72GFIhEHsPTzPEQ59acbP56CzT/bamzKeY2RBbO9l
         F+yzjseV6oHsA7GrmIqSTR+tN7avpCe2j/hxNFls+X3dM0++KJJvXpmALU/UzImxqWY1
         KFuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397223; x=1798002023;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=N6QqQX/XkLvhNKZvZxlNtyljwDZQozwNSy5JpWIR2XCpbJPdsKkOcsBRThpIRfjhgu
         DPJbqUZ8ZF/pM1uBCXeL2tJrOjE4DbeS2wdr0GNZLbalYRp0k8P2cl8g+8551WYYPkPA
         F+Xm/0BtFxL2jUvaKquftd0kgqJJMQifo7Cu9h25h9XnLVQfDwneH+QDadOWnL4PDzE9
         H8+9dDfS1xBHKxiWDxat47uUbe5ukXLHQpOeiyYJixSBuXRR9eyZL+veEEz1DOVFX+1j
         v8X1+3UnfW0rUGZwWvlqaFrGDd0ifmnh62uAO1aezL+1nfOiUrmB1clk0gABVrqAUSlg
         o54A==
X-Forwarded-Encrypted: i=1; AL+hErFJonQzcOzEW9GT8j7yWOABz0IU4Wg3rg3/zM2ekZeweWmzU+KD8TdW+M+wM5N8yvIJ7Vxa8NRvjo8W6rg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvssvkWuhxdJvSs7GMm3glr0Loc8bPPV16z7rHY5RpD54aJQlz
	o1k6vmS2Y4g7mFXFEx3/k52XR2XFHBMCZfd6Bgu5sLXddSFodaMOuNPB
X-Gm-Gg: AZFdTZchf/xbyR5SxqrRSCWZP3YgpLHya02wsRGoYJxredB+EEpVWRbqyPJhSsPMLSG
	XHEBFBgpYGrq89aOj7bDYBktYjECtCFdpWw9YSuKbTrUQwRhelVDnw7yMyaTl1MtrWdKZ16KSUk
	nT4HGW+PPrJiea83qqkV38eICUqPAv7vcFkuDC/Fdfq0gOnT8B3VNdqAq/RKWbj+gCljgt1tXAS
	dZEuAPjrlyZxs0R7hyb/WCgZvMweKpVx1jIKH+O9uypcP2uvZZdmnbCWFb08sv1fdFoctmfZyKU
	gKAwL0Rh2jIcnkib4uB3u+HCAotjefgavj7vObrnZxCBlzhpt6rmMR/O3EeDg033I+p3WGh8522
	IyG72gESV1v/E8EM7vEaab5tbvbLpcxRAUiB89//LPLJvuvj9Ky1A+yPszmkoysb0V1t0CKrsQR
	DQk1t0P7UisCklI0ejzCP+6ZQU32BuWK55Z5tKhHN7N2opMcXN/Wyo0M0GmUBiA0e5/0rjEbJ0C
	LzNLL3FuSwI/nXUburSJISnxJEIn0tYdXP0w9DH7lhKQ/Fq8+bInfIygzdpTuviwz6x5V9Clc+s
	rgfVFonc7q4c+tVTc4G7Eb3a2UizV+nkjyCwq2fxPeZOWCKcOdmmfEuO/DAa5aFAaG2n4btb3KI
	Ahvi+x8fowBswe3D4f1ZIHA72I6T+i5M8+OHy6ZvTsJnbUsgVgDjO5VLX
X-Received: by 2002:a05:6122:3113:b0:5f0:3ce7:832d with SMTP id 71dfb90a1353d-5f1adcef952mr361969e0c.22.1797397217841;
        Tue, 15 Dec 2026 21:00:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1ab0e5c5dsm519517e0c.6.2026.12.15.21.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:59:15 -0800
Message-Id: <DNLW468JDIFA.1WY25HFR76SKA@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
In-Reply-To: <8733ry3tz5.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com> <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com> <8733ry3tz5.fsf@oracle.com>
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

On Tue, Dec 15, 2026 at 05:16 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> That sounds good to me. To sum up what I'll do for v2:
> - Put globals into main BTF, with a boolean Kconfig default n.
> - Drop DATASEC from the main BTF.

All makes sense to me.
Just double checking that you're not removing
.data..percpu DATASEC.
Only dropping your new DATASEC.

Send it to the list asap. The merge window is days away.
