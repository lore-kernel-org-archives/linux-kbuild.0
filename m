Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797273851;
	b=EzTUhTHRJJeew9b90Z5k4h5aL2ENry4CUjPxTMqtBiGqd7mChVb/jY+b84RR5cScBhJL
	 +zrhO1eHw71GD+j3k/CsFbZ6ATi3MALhCkGr+6ZpKdLDK6Qu2J4F0+8KQKPAUbFllKWBz
	 +SO1nnXmSWwI9Qfb2FlSl+WyDTIf4XZTLX+ialTKTUsdR0Jh3dr4adeTIOuTC2891nO0u
	 2MDyhQ9ssGuGqhmApJBBABqYH/h0wJD8BcceKkayeh73RiGA3OE7BPSLVin22bR+At/3A
	 4qwthp5FhWLbZfMfZqno/R3vXTuyBJEKycZvOwe0JmpSed6ORBD7Z8kjaZaDY6KI7uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
	b=G5vdplhuSC1Fk2GMSNsLjdyDFALN+Y+wKvflNSJjQY8VMNc4NEpYl/3n06vhDM654YGt
	 IQxl8gQNFuG9nF4o8vIVX61VQr/MXQq2eMwKe3q+2WD70uL1+yQoKUhuNhd7KvcJedm1y
	 J3784ZeUDhaTpCq4u3XIjmApB8hqyC5E91dbKMTdaBRMFlfJBAW1pVael+el/+DvW2p1P
	 M8TiVnYLsDbURFVVN1U6RnHylcSk0DsyCP7wKzEX+QDwqgTqvQFHfd1CrX7MwulJQOFjs
	 1yc5buFFc3LcwUgJV210PvvFtynuxeGksc6eRRzt05dxa0/ehJa+1eg6NCgK896Xx2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl9Z+qET;
	arc=fail smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3A7606A32E
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 18:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3A7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl9Z+qET
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f20b304c0so325021185a.3
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 10:44:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273850; cv=none;
        d=google.com; s=arc-20260327;
        b=FUCrLlq3rv5eH2HRS2BsHZIzSk8VgukNEcF7EWs3aTbhsyLH+pQaqMEUEXg/6+MI8t
         yGpfXZWhPtyedKzEfAflSmTZE0ZF6jyK6Gq59BPlCIz5K13Q8wWDzsMloDbCEfmaS1ML
         Yfsz6g6vDw3G2y/alvhS3R5Xny32zSUQv81+FGvHwEm7QaNV2QbPtYVM9QZmdGXuBce3
         l0YZOxGmn6rW0UeoqJ+Xj/86+AslgXD+w+3pnbRGlPAEW4mRj9YOnoiLwUt/NmW+02VT
         6hznKGd9lorp4Df25OsQJXzC93jqCmuAB47pOx7sTdwT4JI1oHpgMuT9WFsCcQJFoc/e
         CTpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
        fh=tnG0QUoRZqyD7XtCVMVR/WtcdUEY4q2OxDTlpjc4WkM=;
        b=ANFLFvfKeJG9oO6had/N9Yp+Va9NQ6zFKWltO/TJIjsgmbvY/hFklj+NsEtVVnrz5L
         WDaMk+eeerS/GiBcxOniT5XkW5PFg+Vfa6A8gzBy5FhufyquVhS/57GAYkjQIrwmTtKS
         MQGZ9xoUT1Z1nrlRZIkiZzLqZb6bOw61U4xVWT5AQmpjio6WhCA0fgYS8QvGU4XU2h/w
         sVXoPBICHW/nCDLMVNntivnDRAnFSP5QnwmYQIdcjR/KePWmQrhZRno34ccx98qKTDm3
         su0BK8ct0Vl7qkPBmS7CTXctCguHq/F0pq9nquqLFNlS6mVZJ3+kddt0Qfortm3agpqq
         pq0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273850; x=1797878650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
        b=nl9Z+qETYBWoU5XagXoF0PeqTWLDm9dw05LbUHtG28owgICt0caJD6esYo+z2O7woy
         pdqQvq/tZQWqoUwAD0DMv0tU9Ak0zKhJJPSHhBPdY5j+4Pilqmi9gipu7xpuBzpnFgDa
         tOEfeXyTv/pO/4pS9fxwtSQEkRcmsXfThrYQ35ysZxXgzuqFQ9OneyyYYSsoAgbtOfn3
         hcqNlUDvA8M35KobPuk4YpVBE0MPlz+zQ3oMeMYHio8amGWcG8NoPJnXl+oQ36zu1QUR
         SPIDVhbEylogAuxbM2VtcJ0j5ABdirzA82qZvRJ1Lu5L+GIy6F85kx9Y6Mw/jMdSkH5L
         7INw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273850; x=1797878650;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
        b=uxdl9tSKbjoGvNj4ai6Bf/mLcohS8EGwsGDYpgtXSOfmjV2475sdWhtOJK4l8z+U+w
         biZHW7KyP10BpIyDRsojyAAJNbKkrocjxCA6xVruXo+208oKBlBfy3734nDdTfF4Tu9V
         eszCFLltulYSG2nzqUpQj9RJm0swXyh8LOMFS8qC1r8QXmUSecr0cOapd7y43XCcVjMt
         RHgvTtOLSDDFYJ3ZsremNpHZ8BCfiEHWQL8xjt5xdQ8IiNtpZ+uHKIT21RUu7cxMAFcE
         pYQnHTBIVaQCbaIkMDBt5CNI8yIkeyPr+bZKYg1lA8S9DYk7XoqC11/TZoMstN0cFVDA
         qcaw==
X-Forwarded-Encrypted: i=1; AL+hErHJnBgdK1hBRq0Ne+f6DHDdwy2Od/mYUSHsV5ed+GQfxFNu6laXqgP3vLQmhWpswqoOEbJ6+xCRO/wWjf8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hSnZg3eqEoL5zYEaPCaiUBNEfVQ5QBsrQ6t1Oo32fZ0rvxWQl
	LN6F3RWdihHNcDJqnCrYcu9MjE82TjJvE/JoPgbUEhKwTi7/dveCRyRiAYJpu71Mtxt7Ce69vqc
	yg8zaHc5trxhDzlWuGk2s5kUPylvYPMU=
X-Gm-Gg: AZFdTZdZREYRdd2cybHz541OwiagVwpJjwRigwT4AK8KoABwMSyxeJQtIkCyLE39vEd
	d5U1dYE3Ny7lvZaw67A+vlpyleGrK6aq+k/3cCTU/cUrXPmvYDW9GUqOb8YqXeZq8f6ZkrymJAh
	DmkRqbi2Mq/gsaaOVfe9xbugM6PtJ4jNMlxSPWLlq9YmAW52Ah/vnC3P8mvdPXUi14RaucZ4AEo
	kL1M02a4U5wUnsa7pSpOxpm3Uj/bdPw/ys4ny/M3eeQA7CaTYb1IydViRNShcNO0ZNA++eDdg6C
	PgLSZWMF8KyffKObn3EgllwxS6r86q9XjbYFzaXpUmMrn63Wh7cg6a+PCUiCbj5JFE6Twry3f4k
	/4FHVxv1tblUT4tzyviTQfJYQZeH6P1qp211Tl88brUotpcBWwCNYAruvJvbeL4sPh/RobIP10y
	ZNAAmrTaWBfRynYQ8nFu1i/fO+zWiQU/gkbe0PfeGAvvBVTZkHOmrhEkQ=
X-Received: by 2002:a05:620a:410d:b0:94a:8bf:19af with SMTP id
 af79cd13be357-94afde89ab7mr1388550685a.30.1797273850367; Mon, 14 Dec 2026
 10:44:10 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207171941.O8nx8vgR-lkp@intel.com> <20261211161348.GA26527@lst.de>
In-Reply-To: <20261211161348.GA26527@lst.de>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Mon, 14 Dec 2026 10:43:59 -0800
X-Gm-Features: Aa3M54orAVExA-PWEC0HkrR9o_6JpMucdqNatwHHI4344pOAnIwke4S7WrPiRnQ
Message-ID: <CAMo8BfJTWqbF3+xe=+38A4HQF2fHo-BP977vUWsMo02F4wqGHw@mail.gmail.com>
Subject: Re: WARNING: modpost: vmlinux: section mismatch in reference: 0x711c
 (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
To: Christoph Hellwig <hch@lst.de>
Cc: kernel test robot <lkp@intel.com>, Scott Mayhew <smayhew@redhat.com>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Anna Schumaker <anna.schumaker@hammerspace.com>, 
	linux-kbuild@vger.kernel.org, Chris Zankel <chris@zankel.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:13=E2=80=AFAM Christoph Hellwig <hch@lst.de> wrot=
e:
> I have no idea what this even means.  Adding the kbuild list and the
> xtensa maintainers to see if someone understand the warning.

I'm looking at it.

--=20
Thanks.
-- Max
