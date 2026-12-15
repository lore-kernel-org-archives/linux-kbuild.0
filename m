Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305508;
	b=U2WT1b28FdkGfm+3f3iGhGo7+JwJ8rnl003KeHNiP5FKsyahxRFegyGJv3tjI60S574u
	 wXXbbuunONcYmx8neSYVdYBbWXWtTHEjU8LPNTIhnH3ehnHY0F7YYoR3X4nmK0az+jIYW
	 lY/3AUOzbvAJVka+sviGFjRi0ik1P1rmukeQSWo+/+FrXFOM4JtyA9gZEvhlNoBCGs6nc
	 RzU0Fb5q7IOqwa0AxH/0mCxE6bnbnpPZ9GX9VFM+f0kubbMx2Nk+xNj1gVLSYKhA79zxv
	 1UMOh5WJnUYuldvRm5C8mQLZ4vIdDRwEHMH/jt82TqTBJvsgR31Q81lMJ+80NZXRG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305508;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bkzCf9fIj99aSUehpilAWncqq7Q49er24t2U54wR0FU=;
	b=sZuSH1K26ruWz3Ghts2bxXrTGP87eWsvav1HhBU2iflfMHXfoCeDOIAF1tTuT10rZrgq
	 p4x9UEZyf/p6C5SDzOfMZWI2ceGsWhRmUREdHndZWgylQfg2+JqKC9bIG1uMIMATL8Nvb
	 vhrr2HXzgwBwdYEHW9AjwO/EJzLOrSX0UPv+BzYD503cYL1MCspoMr8/085pzixgUSyFP
	 m1Zzz6zLSxnTsmP/YHgbiqzbLTwGDpuvEjqHzjLh/ASk50eV0RCbZGZmoFvYUWwJvdfe8
	 milPzlmkIUZJiva2gZsd0VrPyl3dkH1onqH+9dDsXxEYlRAQMePYWs5vGp7e1i4jNaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Anv3e5Eo;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C603E606A31D
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 03:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C603E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Anv3e5Eo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=bkzCf9fIj99aSUehpilAWncqq7Q49er24t2U54wR0FU=; b=Anv3e5EovTrwozHRSVinMFFF8D
	Pi3c7VrSm5CrmdAT7uVSm9LSPNsEBGObFI3itV7d9AwOWA7egq//NpIOtW2icLhz24vitIhz4N7W9
	uZ9CWVLkuImq0Ejt9cHkwvt48PWIk5JgfmEg3pyfDJMLO10Hv/lRlK0SMEmoMBcBzKpw5RVkBB/Qh
	eB2CBpqN9S+/A5Ytq6wzYivqwYxhVseaGzcfyQC0IU7I/PncCxj+xSXXP5Nye1ylS68hYPNoHd6ZC
	DLBlX9Aj6UULwweR1fw1+IZ4qLj7/7LunfAPxHF2oc6T3I58GhSPjYcBkPGbpSOIGRizgOGCbBTZX
	kenOWisg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJGU-00000009XW4-3oR9;
	Tue, 15 Dec 2026 03:31:46 +0000
Message-ID: <cacf5cdb-7044-426b-833c-0cd804f5c344@infradead.org>
Date: Mon, 14 Dec 2026 19:31:46 -0800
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
Subject: Re: weird generated Makefile
From: Randy Dunlap <rdunlap@infradead.org>
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: "linux-kbuild@vger.kernel.org" <linux-kbuild@vger.kernel.org>
References: <c69e2a7b-ad1f-44e2-9b33-cde7e8ea10ed@infradead.org>
 <c1ead498-ea48-4bd5-ae0b-84a3da8333b1@message-id.t-8ch.de>
 <9311ab53-6740-4d5a-8d43-84df1a47cda8@infradead.org>
Content-Language: en-US
In-Reply-To: <9311ab53-6740-4d5a-8d43-84df1a47cda8@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/14/26 3:03 PM, Randy Dunlap wrote:
> Hi Thomas,
> 
> On 12/14/26 11:28 AM, Thomas Weißschuh wrote:
>> Hi Randy,
>>
>> On 2026-12-14 09:16:05-0800, Randy Dunlap wrote:
>>> [This is a message for history, in case it happens to someone else.
>>> It's OK if no fixes are made for this until/unless I can describe it better.
>>> Also I realize that building tools/ is currently outside the scope of the
>>> Kbuild team.]
>>>
>>>
>>> Over the last few days I have been trying to do "make tools/all" as
>>> described in tools/Makefile, both without and with Sasha's series to
>>> build the tools in tools-build/.
>>>
>>> Somewhere along the way (sorry I can't be more detailed here) the top-level
>>> Makefile was replaced {by the top-level Makefile! around line 694 in the
>>> linux-next tree} with:
>>>
>>>  # Automatically generated by /work/lnx/next/linux-next-20261209/Makefile: don't edit
>>>  export KBUILD_OUTPUT = /work/lnx/next/linux-next-20261209
>>>  export KBUILD_EXTMOD = /work/lnx/next/linux-next-20261209
>>>  export KBUILD_EXTMOD_OUTPUT = /work/lnx/next/linux-next-20261209
>>>  include /work/lnx/next/linux-next-20261209/Makefile
>>
>> This looks like fallout from commit c9bb03ac2c66 ("kbuild: reduce output
>> spam when building out of tree"). It was supposed to be fixed in commit
>> e77f165d26f7 ("kbuild: unset sub_make_done before calling kselftest
>> build system").
>>
>> Maybe you built one of the broken commits in the middle, or some other
>> kbuild -> tools/ -> kbuild recursion forgot to 'unset sub_make_done'.
> 
> linux-next-20261209 appears to have both of those patches so I guess
> it's more likely your last paragraph above.
> I'll try to be on the lookout for it happening again.
I prefer to find (or trap) this automatically instead of by hand.
Will something like this work or is this bad Makefile syntax?

--- linux-next-20261214.orig/Makefile
+++ linux-next-20261214/Makefile
@@ -709,6 +709,10 @@ filechk_makefile = { \
 
 PHONY += $(CURDIR)/Makefile
 $(CURDIR)/Makefile: FORCE
+	@if [ $(abs_srctree) = $(CURDIR) ]; then \
+		echo >&2 "*** Makefile being overwritten ***"; \
+		false; \
+	fi
 	$(call filechk,makefile)
 
 outputmakefile: $(CURDIR)/Makefile


Thanks.
-- 
~Randy

