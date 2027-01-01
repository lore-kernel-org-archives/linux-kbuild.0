Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.238
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798798814;
	b=jZnsuRMTFtCZ0ypjxoXSb0yqcjtJwdFAg8Hms44V2rA92+/WzsPkrHWc+x2vHiwoMzYY
	 jCvd8Zf+fYUroCVl6Zv7d3jhf5Ai/rg4Z8Xm3IigH0bg5qI1zbdHPH48wORWNzW0RhAG8
	 HZMWwDk4kK9yjYICkvQM8Oyh5pOzTgiYLe4ZlpvqUyUQ1d57NdeY6OJRjDznKnxfyTzWF
	 h/tXbX7WXpvzmk4BdVqqOtSxwhK6+KlEz6OFV6U1MMSa1eNRNSW5a/ek8+ii4fWkORIVz
	 n0Y79vDU9nXlwlDHJG3HdTAc17Jejsj/e7+JV271akZHm9ynzaeg+iQECaCia4jWDAw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798814;
	h=DMARC-Filter:DKIM-Signature:CBR:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
	b=5cKaZkjWKpLy/cqnwq+pp5pJwlfY9BXBKE9gxlf0YLG3wKX3Dki+3RhgW9iAOM5nyEUl
	 ogx1f+MYeh307zQoQhtUir1UfBU63xpezSnup6QsCaBI8LK1fNnH3B2ViouseUOy3/LHc
	 qPoDPS+Jr85a/noO8XEHkD0LD9btRgFwzyapo1vkD+l5CYhTqompc+P5mnDSj5wrVMDDQ
	 CqU3XCoxVkPyxRv4w/7Etz46yzIND8/ix03fAHpvRy6h0UJxBtp21PBiCgjinSX0LXvu4
	 Cnysw9aRzr+mlTAGAl4Fu5vBXUZPVe1UCGKV3O4x2dvPGDnoRHRpIrpTa/77zwV0m9Q==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shibaura-it.ac.jp;
	spf=pass smtp.mailfrom=shibaura-it.ac.jp;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=VQIPI0wl;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=P2Hb4EsW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.238
Received: from maildeliv2c.shibaura-it.ac.jp (maildeliv2c.shibaura-it.ac.jp [202.18.120.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A913E606A683
	for <linux-kbuild@vger.kernel.org>; Fri,  1 Jan 2027 10:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A913E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=VQIPI0wl;
	dkim=pass (1024-bit key, unprotected) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=P2Hb4EsW
Authentication-Results: maildeliv2a.shibaura-it.ac.jp; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.71
ARC-Seal: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp; a=rsa-sha256;
	cv=pass; t=1798798812;
	b=iHuIGUmeJmvBhVSJQVBg9uGbTD7E68z9Di3hxht2xfS5RO8dzw9lDigCAJzz76i/LVgo
	 fx8gJ9SiD/yvEe5HpKzHM7q2WXw7vXPZ9utzTL4SH2dMxHeC94CRWclTrh51egK5wAe9e
	 F8LyRsE9zHOunAWMn3ZIdTqUZWkTzZ61Dg=
ARC-Message-Signature: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798812;
	h=DKIM-Signature:DKIM-Signature:MIME-Version:From:Date:Message-ID:
	 Subject:To;
	bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
	b=hgSYsYaTSSMzA6CbIp5mJ0K6WC+HdItIfucP1ekNNTjNyEJbuL97ceRTHs+93DKMt35b
	 CxZ3k4tzeSYrxl+CTpW6UoHyW1vLgC77WfQuXiCKlZUeu4ywzBnk6ZF1S6FIJ+3ck/2BS
	 06EmQSooBgSWUi2Xs6lcMzbLFZJGkwbXf0=
ARC-Authentication-Results: i=2; maildeliv2a.shibaura-it.ac.jp; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.71
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=shibaura-it.ac.jp;
	s=shibaura-it.ac.jp; t=1798798812;
	bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
	h=From:Date:Subject:To:Cc:From;
	b=VQIPI0wlM/bnBmfcB+8sTZRM+KavAGyi3k0qzJhKg8wFFcnwU2xywiKGWr0ikuHOq
	 WKnPPo1/Ij5W51RoqAf5v/6so8VfFX8XUGhrzCt9ENajvyhxk3C7D4x6mWMPr6JIJY
	 Oy8SNjSpEwr8carxbMwyV5PKHZpQqJ/TTfTQ55H0=
CBR: GWALL_O365
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by maildeliv2c.shibaura-it.ac.jp (Postfix) with ESMTP id 385665A03D3
	for <linux-kbuild@vger.kernel.org>; Fri,  1 Jan 2027 19:20:12 +0900 (JST)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-47cfa971c9eso6802062fac.0
        for <linux-kbuild@vger.kernel.org>; Fri, 01 Jan 2027 02:20:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798798811; cv=none;
        d=google.com; s=arc-20260327;
        b=VGJOwScGJ4JVNLko2gWVsIEaHhDO45/EJWeZW8s/HvhF2FA1wE3Y04QHfHD92Qj078
         suhV/E8HwbS9OqtGJzdGhhr/awl8AzWo1Zh96IH3DKKYzJHUJe8TuDCbBcw2jcScKCoW
         QwmtfyN0ldMYu0MqGiyKe0Eo3l7H1uNVpBaF0UUYa+Cv3/G1RjzpTdcnY08iYLcdvKxk
         +VwbE6yoehJ3E+tdbEwJJIFHcqi+pMnCZXkJ1dYUYsrdC2HI36hBGxvvL77mU2hn+tIX
         K+ef6ywGOxvMEZxQw0lcSkkv3Vl3NVuAvPMM21iKFebcKVuWtRAJSnJXE3rl+U1KANyP
         vIMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
        fh=80Ob5TYh9dnv/V9hQNjlKON8hpV4xhsYqlY2l81mFeA=;
        b=KFFoYEoH0VqATuFubs5JBSFnzEHHpDLI7c7EowXd6K/z1SONnCM4nvFtyYjAFPXg+C
         8m0Eg0AvslS5faOWDR/UYLpRGEZTtHZ/uM5qYQl8fVF5/cKMvxuqVYoczYwYCDVgLUbd
         0o0/olhVITO3j0AiAEv1iRW9jeWcv6FFoDschuQqEqgEbcIRqzAxkCDBkOJ1y4hh/PrI
         BEK0Pcf9c53KGpO094O3ICUTMyu1D/gqGzSSMpnF7IC8/qrsCja1B3Pqm67DzApVYIT4
         7F/nOILWypD2X/wwNSN456D0xtkn8nydE9rs8fzh7pDkYEFAFYnmahxXSnXuWb5F5E6P
         VUSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=shibaura-it.ac.jp; s=google; t=1798798811; x=1799403611; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
        b=P2Hb4EsWadUv1W2RbNB94UosQ0pftkk+BCaXoErUSEv6V/CDSHyJ6h2o7/536Lt6h6
         CeGsJZdrrNVYdvpc45x0U8bTiJJdh/aXrFcdxNPXnUqljpnh5LzHjko4oUQyqLUvmlNt
         odXgwBd0U/Qkd/UJOuTdGGWlQBqZC27tIt6Zk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798811; x=1799403611;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
        b=pBwQGhlqfmy7sg4sjvE1Ea/PYI+NlJeyihKzysmEROKMhIrXLLt3YkRbL9Nlws2Hfe
         DG6kN7EuKAFP2dfsfqh9CbD4gP38IcdJyVAEvOPvjWpkdcqkX85sHzZET2B/5EUToLSW
         JIU14ITKqGerDwXOZCCq/qZi6jiRjJ0gKmRytbbwtb+yxHRkyUECeFfQI7mZVYO1dksP
         eS5jOP2JhEmt/i1XQA8UCXgaAxsX9sUqP3FoXOtgPIE8sqyflFTcZgLX3MdSkcSjJI01
         ErperFJDTRenlfhvhib7LOOfp+xtKe60FWMdyoHhKiB1emhAgLzLxwnutWxj9oldrpa1
         rftg==
X-Gm-Message-State: AB4q+uHCaFIAY9qtq6q88OrnnQLQvrEImb5vI66mLaVAdgfpUxy5TARY
	Lw8GN02LTTLcISG6D/V5ypE55DrWcv6J+71nq9M7yhoHsOcyY2DgnOwJKKk5BAnmTWHRRP3ksYX
	yDvH6pfdfLvc5Qrf2nwz1W/h702lhS1GvmAV5ZFxYyyCzSENdQ7jyMyoOruqrUd14Hi/Jey9IZt
	VtnOdBbDHa/a7K14e9n4cprjVBI1yzyHxJNNp9iNJlX5D8yNX8yAzTao09N3n2ELw=
X-Gm-Gg: AZFdTZdfSpoOA51qNqAMGOZCpBkJjcyy5BwpYkdOWEvH1zNJ3IQsL9LXszvluTwjYhm
	rj/JnB5yI2h1RRfeUJANTt/tVz3yiY9pzAnF0v6YPj/E6GcYUyCQ8SJWzPmvHoRtVHCF9Zd5Jyc
	r3Zzru3EkIRuxlkP+Q5xCdJMhMRRZMjUXj9nqH5EnXwwAeYCk/LFX9ygbPQbCAc5kFlTpsyMOH4
	D8ILQKaCh+DQRz2xIVdef4BRrs=
X-Received: by 2002:a05:6808:6616:b0:521:561a:8e90 with SMTP id 5614622812f47-58929937682mr23292466b6e.3.1798798811271;
        Fri, 01 Jan 2027 02:20:11 -0800 (PST)
X-Received: by 2002:a05:6808:6616:b0:521:561a:8e90 with SMTP id
 5614622812f47-58929937682mr23292458b6e.3.1798798810842; Fri, 01 Jan 2027
 02:20:10 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Tasuku, ARAI" <mf20005@shibaura-it.ac.jp>
Date: Fri, 1 Jan 2027 19:20:00 +0900
X-Gm-Features: Aa3M54o4vRWs6HVQi0-uA0v7hIa5nCgZH7YvTnNTb628dDbCvGB5w8_VpV29teg
Message-ID: <CAO+_YLVa4CEa28ZYPji0Y+BY39Gt_uSM+kh-duZCnKrZf9dUHQ@mail.gmail.com>
Subject: [PATCH] gen_compile_commands: Drop *.o from the help text
To: Nathan Chancellor <nathan@kernel.org>, nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit 321648455061 ("kbuild: use obj-y instead extra-y for objects
placed at the head") removed support for passing individual object
files, but the help text still lists *.o. Such paths are rejected
with "unknown file type".

Update the help text to match the accepted inputs without changing
input processing or compilation database generation.

ChatGPT assisted with the source and history review, reproduction
tests, and preparation of this change. Claude assisted in reviewing
the proposed fix.

Fixes: 321648455061 ("kbuild: use obj-y instead extra-y for objects
placed at the head")
Reported-by: Omer Zalman <omerzalman42@gmail.com>
Closes: https://lore.kernel.org/all/CAGLNFZfd65P3C7wd=ShsG3BwVqx56-3FTXRARvFXVoXEJmj6Lg@mail.gmail.com/
Signed-off-by: Tasuku Arai mf20005@shibaura-it.ac.jp
---
Omer proposed restoring *.o support in the original report. This
patch instead corrects the help text, since support was removed
intentionally in the 2022 change.
