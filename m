Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822629;
	b=O6g4miDWNPnZyZIMsbetNV3TFxvtbNvRDqK1LquHhn3zzffW8+6wSQUDWtkiPb2FlGQf
	 jvRlT0uY/RBf51setG3JqgN9LC85K3vsOuDEBZBavN803q+RqMbZAFjq39hV7qSLkNLXp
	 njMKF+VcOTLOLiIl043SgtVgegWseHlsPmSt799a4AumShlhOOWFQYkJ8C/ciJC9LCfq5
	 Y0kfeykthK5FL9hgYNChdlCxKO3paNSA+NZMJ/GMcm1Xv3n32Ai5t5p+R9dXUnq0hEse6
	 mYS+H1sLwNbSehRGhOrtMaUkVkNYiRfMAA5UZ1He/ofy94SPhuBIYxzaN6uXjEVbqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822629;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=d4OZHAi6hTsHhx6oskzLic9ai9Lc7xzEUVRzbmH4yJU=;
	b=wOOgZ+Gxod/JY0yEGuoo6CLRNtDwxgiGWdS1TLKOOkLNXgN6QQOcPGFyL5vVl1vXYKWb
	 In0T0SEoCRecNOi6aOipxdn5DiwYsnnQh/+4psdSK2eXp4iXr82WJILAl9rPRscpWCiBJ
	 PL9eHRhhHVbbLBDbQOhaG5GBKmmpXg91+tHia2t2DyMgyIecbCkC//dIMfgNzyOMbmNiU
	 7O7+/65XAiwUQe9hqIUsWe4lO9fObORHxx/odMyBa42Xf/FLMKdGvVoAIJSTpiNF28AaW
	 nV7NR4F3ncQb71mk+n+EdlxADVy8/SIxZI8y+kYcXSXdCk1XlitQgc67DPYbildmFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U1IpAc2t;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3047606A31F;
	Fri,  1 Jan 2027 16:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3047606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U1IpAc2t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=d4OZHAi6hTsHhx6oskzLic9ai9Lc7xzEUVRzbmH4yJU=; b=U1IpAc2t3ijKfltl0b0bAZ+5r8
	gL168tuw0n9i8oRwVFWbjW87kdG7O0Dfo8t22Ah0w0mhB0UWhArrj/Fjjw2qjv/Udo9EAXooXFTR6
	JQiydyt4+x+nPEdk8RpatPyPuqhyfwWi6RocXgXCpLvrMGCeZbu91RqZiInkiojEqej01XpT6YBX0
	8sQoCAvCXMofZ8revNFKjOrK+bkPsgwt0qsz39bHEdfeCL2pHRcuPI9AWyKGSghkhG99otKaxTdnf
	K0UnfmyzHRaaalQ86+LWkhlxU9nEGSEwBlXH435Juzdo5jrRWUhORVjFCkX0POcrKllSku3+7A/cC
	Q3a6sznw==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjfw3-00000001hK3-44KV;
	Fri, 01 Jan 2027 16:57:00 +0000
Message-ID: <4f0dc891-3826-4b92-a58f-eaa3962d7f8c@infradead.org>
Date: Fri, 1 Jan 2027 08:56:59 -0800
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
Subject: Re: [PATCH] gen_compile_commands: Drop *.o from the help text
To: "Tasuku, ARAI" <mf20005@shibaura-it.ac.jp>,
 Nathan Chancellor <nathan@kernel.org>, nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <CAO+_YLVa4CEa28ZYPji0Y+BY39Gt_uSM+kh-duZCnKrZf9dUHQ@mail.gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <CAO+_YLVa4CEa28ZYPji0Y+BY39Gt_uSM+kh-duZCnKrZf9dUHQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 1/1/27 2:20 AM, Tasuku, ARAI wrote:
> Commit 321648455061 ("kbuild: use obj-y instead extra-y for objects
> placed at the head") removed support for passing individual object
> files, but the help text still lists *.o. Such paths are rejected
> with "unknown file type".
> 
> Update the help text to match the accepted inputs without changing
> input processing or compilation database generation.
> 
> ChatGPT assisted with the source and history review, reproduction
> tests, and preparation of this change. Claude assisted in reviewing
> the proposed fix.
> 
> Fixes: 321648455061 ("kbuild: use obj-y instead extra-y for objects
> placed at the head")
> Reported-by: Omer Zalman <omerzalman42@gmail.com>
> Closes: https://lore.kernel.org/all/CAGLNFZfd65P3C7wd=ShsG3BwVqx56-3FTXRARvFXVoXEJmj6Lg@mail.gmail.com/
> Signed-off-by: Tasuku Arai mf20005@shibaura-it.ac.jp
> ---
> Omer proposed restoring *.o support in the original report. This
> patch instead corrects the help text, since support was removed
> intentionally in the 2022 change.
> 

Where is the patch? I dont' see it...

-- 
~Randy

