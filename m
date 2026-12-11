Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024608;
	b=aVMBwfCjHlNaJjH9Q+Bd6kgDV3QJkBFQ2fCJu3/VmmxSVe/gH8OeWSNR5wqWSOdplsAk
	 BgvT4kBn2Nej0AXvxF0HWOZDotXBf2rK44OwWkb9vy8Kx9VCun1J6ggA1kfWxzPFJ6vsA
	 ukTCC7JlUz98pgZyJWtxtjNGnWnGGG/FTA3FGCnME9VG9hpaj2Qe9vGii3B4gdvUBS031
	 bsdrze4UlUQz3aEJtBGxwPkdWriItSrIunYyDcYdqZ6lW7wOAl8sDU//HmkZdVKJDtD5M
	 CeALi89J5VNI6AW4hft4Fo0IjGhfvraNT5doYvK+3RitX83C/sQJAF2Sbpjs17ZI3Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024608;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=i/GOKNBONiMvceng/Aj/WBLtLSlWMUAFQEtzlfsPp6U=;
	b=vT0V6aGzKtwK54NHFWc/D0ceXMEr8rA+KrB8BIdI4cBSHpWgOv4R9rbBQwqjeCUnqNIS
	 wAsj9moms6TKckQEngBEne0pAPMuVp4sDnIKCy/KJyu8m406GffgCs/aNarzbi6Tf3PgU
	 IQ8OulSAl/g9kjz7cOZdcLcHwDW2pf8v/rrfzAW+0eZBKPNbmjEizGcUPk4neoNGuXXP0
	 aMXGi4r7MJgsdCK/t7rWV+X7Ya102HFDHN7XrCWOtztm5KzowRSzyCwxGLrLTb1QHw6Wd
	 z4+Z9oeGIC6CBoaPNTUCkL58dSaZOBtkHboKfUgpBYUE6X6xEhTrrIihGWZD7Hkse/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l7EYYruL;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ADB606A329;
	Fri, 11 Dec 2026 21:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60ADB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l7EYYruL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=i/GOKNBONiMvceng/Aj/WBLtLSlWMUAFQEtzlfsPp6U=; b=l7EYYruLQZPQWzLDYTIZ3KRYZX
	zA2grBkII2p1PglOKu1ld1KWEI7z07jT/1zuHtp16J1A6hIzyg8edihkUGzDdsy4rlzXqvLDzhXLA
	dti8CeMF/VfEfCIeq1TW5oivopMl764+RiWNv2HZXiylr+uHqw1cnbfyXkPaaOyegD+FpRtt5f+hS
	3kDoug5ZVVTih8VBanq48v9aspp9blLz82aBAX7J1naQtaNWt10Oh0511jLvZ3421BlrXvYyoC/CX
	dAEjRzsOHN1gOFes2QW/3lcEnCQ6R1MhiX2kXpxW6JCDD6IMe93OYAf1SYxUFpiBVHN8GcifCPVH+
	M/nqPVzA==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8Br-000000020g6-08FM;
	Fri, 11 Dec 2026 21:30:07 +0000
Message-ID: <0f2e1843-d0aa-4cb2-b85a-7c5241f0af2a@infradead.org>
Date: Fri, 11 Dec 2026 13:30:06 -0800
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
Subject: Re: WARNING: modpost: vmlinux: section mismatch in reference: 0x711c
 (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
To: Christoph Hellwig <hch@lst.de>, kernel test robot <lkp@intel.com>
Cc: Scott Mayhew <smayhew@redhat.com>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, Anna Schumaker
 <anna.schumaker@hammerspace.com>, linux-kbuild@vger.kernel.org,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>
References: <20261207171941.O8nx8vgR-lkp@intel.com>
 <20261211161348.GA26527@lst.de>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261211161348.GA26527@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:13 AM, Christoph Hellwig wrote:
> I have no idea what this even means.  Adding the kbuild list and the
> xtensa maintainers to see if someone understand the warning.
> 
> On Mon, Dec 07, 2026 at 05:23:08PM +0100, kernel test robot wrote:
>> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
>> head:   292ac9b693fa0ccb541abb54c60a8507507ce364
>> commit: 65a83a613c4630232fb3e382229719df8558f7ae nfs: split up block layout and SCSI layout support
>> date:   9 weeks ago
>> config: xtensa-randconfig-r2302-20261205 (https://download.01.org/0day-ci/archive/20261207/20261207171941.O8nx8vgR-lkp@intel.com/config)
>> compiler: xtensa-linux-gcc (GCC) 15.3.0
>> sparse: v0.6.5-rc1-94-g0d159c10
>> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207171941.O8nx8vgR-lkp@intel.com/reproduce)
>>
>> If you fix the issue in a separate patch/commit (i.e. not just a new version of
>> the same patch/commit), kindly add following tags
>> | Fixes: 65a83a613c46 ("nfs: split up block layout and SCSI layout support")
>> | Reported-by: kernel test robot <lkp@intel.com>
>> | Closes: https://lore.kernel.org/oe-kbuild-all/20261207171941.O8nx8vgR-lkp@intel.com/
>>
>> All warnings (new ones prefixed by >>, old ones prefixed by <<):
>>
>>>> WARNING: modpost: vmlinux: section mismatch in reference: 0x711c (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: trace_define_generic_fields+0xf4 (section: .text.unlikely) -> initcall_level_names (section: .init.data)
>> WARNING: modpost: vmlinux: section mismatch in reference: nfs4blocklayout_init+0x3c (section: .init.text) -> pnfs_unregister_blocklayout (section: .exit.text)

I can reproduce these section mismatch warnings.

I'm looking into the first (weird) one.
The second one (concerning trace) has been around for a long time.

For the third one:
pnfs_unregister_blocklayout() should not be marked __exit.


Also, the stubs for
static int __init pnfs_register_blocklayout(void)
{
	return 0;
}

static void pnfs_unregister_blocklayout(void)
{}
static int __init pnfs_register_scsilayout(void)
{
	return 0;
}

static void __exit pnfs_unregister_scsilayout(void)
{}

could be static inline functions... optional.


-- 
~Randy

