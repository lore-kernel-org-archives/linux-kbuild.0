Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053264;
	b=tNa0Vd9eXmkE43JF3PpMJPQq7hteJMduuyDm02PB2cfTjOli0HKrvnbgAS3L9of5H8sb
	 CYGmaE4KoIUfYCzOuYtIQ/jvwJ9qeAA5JZM+Gv4MVOQFXVJebFwwGSDq4lLiS12PwCrQL
	 H+qM+XH2LskPrHDVXgCGjPvsvizBsDBGRNR7luR0KGzJb6JVGdfwgpuXO7kSygzPRcbkQ
	 5mRkyiJkK4+3tumYXYrPjzS8L0Rdc9im69bg7y3+W4Fl7YlAaABR+Zz9eIntFMuwoBdsb
	 uS4neDGqGBmgnleV4hsGc1lrshZ8bj9cOGdC7geqf9d/OBULUEMlS29bjrhje+0hbiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
	b=JrhSC10Z6U5YSOe0YNgsE6GNBTr/RKY0HOOsoDXuqIUeXXAONLtVf/5T+bcjRO0MB5qz
	 wp3ZXL9PmjvKxtm9e8YvFXYzJR1l782UbUas0FRYtxj3eRtRokkfwNAUrsrm+eDDPGB0F
	 8OPuyHXvhf+W3ne4c+nRs/Xz14NeNF6/E7bZkSnmilNbZIQbHmJF9RTfZnQdAHPb975Gj
	 v4fNRLyNqTO6McdnS62hx3OYCP6NNa/R9oiSaBlca6+eVCR0LKpmgErrtTBUjz/Xw26Vx
	 OwGM0mpoIlwjQvc/AOsCkc1hnSMVV9w7uI0q1R6aU0CXpVyTd89eNi/GBBpFbH4xLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D49606A32C
	for <linux-kbuild@vger.kernel.org>; Sat, 12 Dec 2026 05:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D49606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso1073849241.3
        for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 21:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053263; x=1797658063; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Bb9oEZCzCeeGW4clIevc/mUBb+0HgnQDzj9t3EwtLqM73vpohP2LJcetCp91n+1BXi
         7hMhXzCy4TKmhW38YzIHGUMmfXRO70HBbe/clHA8Dt7bKD3upay9oNO9NVvJbA2ikwX6
         OLv1N3inJS8bE02c1GUihBfJhjnEuaNuJXR8nrZ2KPzRIbK/kUuEhpqxA+mOZNZrTYpJ
         Kei2V0hGq5rujpsdSZOj82JrpBtOAfofy5zmFXLoVPTEpykDGCxUKjc1xmyBB8mmuPX/
         UcfhG2mZZQcssiKCg0pW1foV9RkKxCsuhMcw0XoeFfLiMze1javIsl0pXI4ThLUlEnIc
         w1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053263; x=1797658063;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Oh68/PhwbVu3aRJOdsu6VSdeoSORkpmNJlddxZAj5lJwcIM7iEGJhkocelug+bxVjR
         omf8AnBT/jrDnacsgfnk711xH/7DpJQhdf9WCXo4SEwOihr0AhZe//SCarsMrVS5R4VN
         q7Mz52i1LGiJAF3H4t+yp9GH8V8Zqn+3tOA4CQ2Mg9MNnQjJNZ4T+Xa+LHO3toYfoLhE
         eXK5ugYn3gNazkipQfjeIHANj6LtcZ7HBrxw5nQtmjyv7hrQM2HBa6ETCLPVZtRiKgLM
         L8lK4dNsgNQg90sKfV7TvaRe/59PcZqKpGyyiSCcBFfXTqsLK+DV0thX/v62rGnrJSD0
         cB6g==
X-Forwarded-Encrypted: i=1; AL+hErFMQeA/T2JcDYrFKM0BJ7xIywVuqQDMNNwwZyfhaiyMuPyV5UgX3w02WV4tBam8KskXv6KK5uh/TvH56BA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtgUdT9fe+N/NttXTJHM1tPVtMXivs1vcxhjR+2lfCll1OkHij
	3F/nN8hwbh+qNmdHm0EtkGPMV9ZWFhe+inhsJA/KDQH6KislpYtUPx49
X-Gm-Gg: AZFdTZdwkxBfFehsF99LgdKjo9a1/A65UxzeKPVmDuPlsuuqrrvCBKKOXrau5/tdJj6
	xWgMQS9RCho+B++nlkS8uZusDws0IQGZosZukbrH2niW+IwQKPEREPmAhCXsZCjrN4NzoD1AhV2
	0Zep/AdJXFObpYjQjF4H21G2/TCO8/CEGkVYUCHFDBqmLyY4KjuXl3qXDAJK1QmHSQVtJlwR077
	FsPHk4RHFXLKw23/ex3zKvIeBrtL9OCu0VNqIYgYQzVklQAQc8sljG6ZsHt1WsC2hKwyfWGmuyQ
	2g6guuQ7JjE7ZGxRkYKSGxbJZ9yE/q6o/HOX4/pcEzjnzMDuISjG5DkkPvdc5HDQLqvQ6+YAm/+
	hW3hirMpvYHyfV/1d9ikP/1XhCRJ2v7sysjNLocZKut+L2/FV/PVY46HQjNKr6XQi5cUWLAnI6S
	v+oE9Zp5LLpEGTkp8FbQ4YgOQ5K5WMf/Nxnsl6tVQ+loBgiCtrtnYB6r/H6ws67382+UfgCIAJU
	8ACDTh4fKcywdMXz5TEbUwgqfnGR8iN7/CE3sLMdIZYYxbeuOx2gRUxeP6Dezc4vNj6rwiO+F9E
	EtdalBiiv5ELA8SoAvYw0HgGUN8HE+Hp1PphSLiCIMm32BxO1IT9wq3pR9sGWvvmSnRDL5Ij9d6
	6rINYLQ+JEMEiRU8dLxYsQc2wdjpFUOpY2w==
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr88975137.23.1797053262967;
        Fri, 11 Dec 2026 21:27:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b1adsm1837449137.4.2026.12.11.21.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:27:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 21:27:39 -0800
Message-Id: <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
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
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
In-Reply-To: <875wwz4oxu.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com>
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

On Fri, Dec 11, 2026 at 11:06 AM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> This was my approach last year. At the time, the concensus[1]
> seemed to be that adding global variables to the core BTF would
> be too large for some consumers, and the extra ".ko" approach was
> brought up to solve that.

> If the concensus has shifted, and we think it belongs in core (with the
> option for embedded use cases, e.g. Openwrt, to disable), then I'm even
> happier with that. (Ccing Tony from that discussion since he had chimed
> in regarding Openwrt).

I'd go with base btf.
keep the kconfig default n. Then nothing changes for Openwrt.
