Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289389;
	b=o4x56v6jvrAL+tqOpbzP7+djE6XF3Q2UhHZTvevFegef/9Nv0yGpg+q8SLTb499U5bAU
	 jX555G+8EhTjVYJckh7YCI9w7ecGTZ6DXQ1SfI1wdvkj4Cgg78KTXWiCC/IQ6xao1W02I
	 V0z3vt+/eoUz6CzG3QwBHGl6Hw/eC91yuhELIL42gyEkRj1d4+bQyDi9FRPOFbV/M8kFY
	 fpGtKb/xbx1KHnrZHvFv+bBAPyKYNZir2XRUNhTPOW3lglCmX33WcrdORALmPVwCJTgs7
	 e9ToeTWak+fmNr3+HTei7AmgN8w26God71UPhK4fysYWnsl6dJNMATMv8l+8gm5RJ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289389;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Yw6D6XhGzsA52pIiQZ2hRGxxqczD8LEIReg75dZW8sg=;
	b=zPCbdPhsKnBD3EgxWxSvQ2VeCy2/X86vfM+/53by/dlRL652lGyD7SkVCv7KPtbBBVEf
	 zvmz5593d3t8XlFzQWxs0reLnYi7frTHNuVk3ht8Nj25iLddePUY42XrOInrmlZctv2We
	 X4uwlJui98SmD17BoINWm/xZ89cuiaXO5SImUzDbOqgCwfxJLP+ktg5C/zD6+MjSUMBlo
	 PIqWXgOvi+aT8+TzgyURiZwoKnkwocYH4YxuKrn1vAjhBii2f/UXAR4blJFmN4FGy8GrD
	 4xOfph2FqGpDyANhTjWPHW4hGADdsXNl5iXYeNnjYBwKBz853PkPt6+cN0J7jOROGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jrpOZz92;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78AF606A31D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 23:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jrpOZz92
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=Yw6D6XhGzsA52pIiQZ2hRGxxqczD8LEIReg75dZW8sg=; b=jrpOZz920C1SLc4/TdMOaEuMeS
	+m8k+yhAL3Q8e/e42dCyXCv7l8LoB171DyLS7TXpS1Xt3RELB/EVDD2qRkTRZKM9KsvhVBfAr20Ww
	FsyFugF+E4acNWb/lv6Okm8fD5faI9IFJiB+nOf4CmSHsoK2nYS7kP0oQHmY5NbU30TIsjmRP+Fa+
	JVetrajvFD9Lg6u5WzEaccfRsSeezA2jKrVxWpt41iqe/5cj/0LYArjiPjeLQu+fjy8UHNw8WDzer
	EAGan54mQvkAr7Wdgq30eqsDP1IEM+m2hJz2q0WByKMnlJCcA9JawlT+Nwe6ChJwXjTybvPPRJ9zm
	ntsp2iBA==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF4W-000000096aX-0eoy;
	Mon, 14 Dec 2026 23:03:08 +0000
Message-ID: <9311ab53-6740-4d5a-8d43-84df1a47cda8@infradead.org>
Date: Mon, 14 Dec 2026 15:03:07 -0800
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
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: "linux-kbuild@vger.kernel.org" <linux-kbuild@vger.kernel.org>
References: <c69e2a7b-ad1f-44e2-9b33-cde7e8ea10ed@infradead.org>
 <c1ead498-ea48-4bd5-ae0b-84a3da8333b1@message-id.t-8ch.de>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <c1ead498-ea48-4bd5-ae0b-84a3da8333b1@message-id.t-8ch.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Thomas,

On 12/14/26 11:28 AM, Thomas Weißschuh wrote:
> Hi Randy,
> 
> On 2026-12-14 09:16:05-0800, Randy Dunlap wrote:
>> [This is a message for history, in case it happens to someone else.
>> It's OK if no fixes are made for this until/unless I can describe it better.
>> Also I realize that building tools/ is currently outside the scope of the
>> Kbuild team.]
>>
>>
>> Over the last few days I have been trying to do "make tools/all" as
>> described in tools/Makefile, both without and with Sasha's series to
>> build the tools in tools-build/.
>>
>> Somewhere along the way (sorry I can't be more detailed here) the top-level
>> Makefile was replaced {by the top-level Makefile! around line 694 in the
>> linux-next tree} with:
>>
>>  # Automatically generated by /work/lnx/next/linux-next-20261209/Makefile: don't edit
>>  export KBUILD_OUTPUT = /work/lnx/next/linux-next-20261209
>>  export KBUILD_EXTMOD = /work/lnx/next/linux-next-20261209
>>  export KBUILD_EXTMOD_OUTPUT = /work/lnx/next/linux-next-20261209
>>  include /work/lnx/next/linux-next-20261209/Makefile
> 
> This looks like fallout from commit c9bb03ac2c66 ("kbuild: reduce output
> spam when building out of tree"). It was supposed to be fixed in commit
> e77f165d26f7 ("kbuild: unset sub_make_done before calling kselftest
> build system").
> 
> Maybe you built one of the broken commits in the middle, or some other
> kbuild -> tools/ -> kbuild recursion forgot to 'unset sub_make_done'.

linux-next-20261209 appears to have both of those patches so I guess
it's more likely your last paragraph above.
I'll try to be on the lookout for it happening again.

Thanks.
-- 
~Randy

