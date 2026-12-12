Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098854;
	b=S0yTNSOlrnb7NBflvvZ5rFLyu22/jzeLXsd43MwvPhTMxHG/JaNe1h7nqK2Q3pbJd2DY
	 MYlNShSaOrXpi6fQtpufKYJqhfdTZG5USDR4811gSbvBGMXEfgfj5thzmdkF6qehv6i+W
	 YPAQAyvg7RqqcAtWMybr5rhXlZZh04YhUHmSk4qw/6mfGVYC6XO4sednrjO01C1vTewua
	 UfE4vbhjH23T36B82GavBAZg7YSCb2bqnrKSSs7Jrx9Tde3vtz/DJSPVBN9vn58cgrYur
	 NL4m87HnovzGErdr9ROGhe2BW6UpSZ3OGExuLWX1ASrhCGlZU1oIO5gX/mK5Y3AiAPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098854;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pDpsfZgbDx+AVvMelLJpPaugiXgTqJP/Dzxt4TKXkuI=;
	b=pHGDt3QiaLh9sCm1vmK/7TSnCva0UkG7CaUkrfhrta8nDXk5DI49T7Cg1c2o4bsfrOnf
	 iNvLOWHqSk2O6IKlTSylJBVSpLSeuKqzLANbaD3gdwJNBas/NkdZUm6F3u3pGw7aEq5yV
	 JSUjFcErv7+ApXfoJPitiv71SQp46E4g3prQ+S4rYpvWBE7Sw6zPSq3uXewwQ9xRBtou/
	 poNEfcS9PWKzjC6+j44lk2Wu/s9rod4k/H/BwzxYEt5U0zCBBxcOe4usb8IDok7h4ebbD
	 Zr+SY4OpjkUkwsZqQ40Phnuexuw8zw2o5+AN2BZEiOuMNnrsa9Rbywn6K822O9u/90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pOqazK5R;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BB5606A31A;
	Sat, 12 Dec 2026 18:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pOqazK5R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=pDpsfZgbDx+AVvMelLJpPaugiXgTqJP/Dzxt4TKXkuI=; b=pOqazK5Rcru9WQfBlVbBESiu6A
	eb7nj4sOfz0PHgQZZ/fvF0FdY5aXmMQB7I/Trjn3zdUQ08YDvnMPjoAbs8GPoA9xSvN1yyOwBLZXz
	8phcgSRbbnRWeD62uMALjxJE/6anV+JH0ikQZYiI+7QqoJ4htb5eAuHSiGGq+l7Opz2TXPYhT89Kg
	c3ezQ0oEt7WLFlJQ6lRunBxcSfRydh+9rN2N1qr00fcgCC5phj3OP/uruZ0VMSCqL8U/4c+xkxImV
	TeIyy0NZ0MGYVE5WdIZSae8/SDJTuBaLkSex6/0pqUbFXzsaup57X/JzXJ0wyXFUjKBlxJlsd37vr
	jpCayjhg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRVG-00000003ODY-3rbx;
	Sat, 12 Dec 2026 18:07:26 +0000
Message-ID: <c7888bdc-5470-4517-9abf-968767d6fd66@infradead.org>
Date: Sat, 12 Dec 2026 10:07:26 -0800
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
From: Randy Dunlap <rdunlap@infradead.org>
Subject: Re: WARNING: modpost: vmlinux: section mismatch in reference: 0x711c
 (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
To: Christoph Hellwig <hch@lst.de>, kernel test robot <lkp@intel.com>
Cc: Scott Mayhew <smayhew@redhat.com>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, Anna Schumaker
 <anna.schumaker@hammerspace.com>, linux-kbuild@vger.kernel.org,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>
References: <20261207171941.O8nx8vgR-lkp@intel.com>
 <20261211161348.GA26527@lst.de>
 <0f2e1843-d0aa-4cb2-b85a-7c5241f0af2a@infradead.org>
Content-Language: en-US
In-Reply-To: <0f2e1843-d0aa-4cb2-b85a-7c5241f0af2a@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 1:30 PM, Randy Dunlap wrote:
> 
> 
> On 12/11/26 8:13 AM, Christoph Hellwig wrote:
>> I have no idea what this even means.  Adding the kbuild list and the
>> xtensa maintainers to see if someone understand the warning.
>>
>> On Mon, Dec 07, 2026 at 05:23:08PM +0100, kernel test robot wrote:
>>> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
>>> head:   292ac9b693fa0ccb541abb54c60a8507507ce364
>>> commit: 65a83a613c4630232fb3e382229719df8558f7ae nfs: split up block layout and SCSI layout support
>>> date:   9 weeks ago
>>> config: xtensa-randconfig-r2302-20261205 (https://download.01.org/0day-ci/archive/20261207/20261207171941.O8nx8vgR-lkp@intel.com/config)
>>> compiler: xtensa-linux-gcc (GCC) 15.3.0
>>> sparse: v0.6.5-rc1-94-g0d159c10
>>> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207171941.O8nx8vgR-lkp@intel.com/reproduce)
>>>
>>> If you fix the issue in a separate patch/commit (i.e. not just a new version of
>>> the same patch/commit), kindly add following tags
>>> | Fixes: 65a83a613c46 ("nfs: split up block layout and SCSI layout support")
>>> | Reported-by: kernel test robot <lkp@intel.com>
>>> | Closes: https://lore.kernel.org/oe-kbuild-all/20261207171941.O8nx8vgR-lkp@intel.com/
>>>
>>> All warnings (new ones prefixed by >>, old ones prefixed by <<):
>>>
>>>>> WARNING: modpost: vmlinux: section mismatch in reference: 0x711c (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)

This issue only happens on ARCH=xtensa and does not happen if the "__ro_after_init"
is removed in kernel/kheaders.c:

static struct bin_attribute kheaders_attr __ro_after_init =
	__BIN_ATTR_SIMPLE_RO(kheaders.tar.xz, 0444);

I *guess* that it has something to do with xtensa's vmlinux.lds.S and how it
dynamically creates one.

It would be helpful if the XTENSA maintainers could jump in here with
some ideas.


>>> WARNING: modpost: vmlinux: section mismatch in reference: trace_define_generic_fields+0xf4 (section: .text.unlikely) -> initcall_level_names (section: .init.data)

At the end of the function trace_define_generic_fields(), objdump lists this:

repo/linux/XTNS/../kernel/trace/trace_events.c:211
}
 188:	0c08                	movi.n	a8, 0
 18a:	0c0a                	movi.n	a10, 0
 18c:	0c0b                	movi.n	a11, 0
 18e:	0c0c                	movi.n	a12, 0
 190:	0c0d                	movi.n	a13, 0
 192:	0c0e                	movi.n	a14, 0
 194:	0c0f                	movi.n	a15, 0
 196:	1df0                	retw.n
 198:	00000000          	
			198: R_XTENSA_32	.init.data

It looks to me like having a 0 value after the return is marked as
data and it points to .init.data offset 0 = initcall_level_names.

I don't know what to do about this.
AFAIK this section mismatch only shows up on ARCH=xtensa.

>>> WARNING: modpost: vmlinux: section mismatch in reference: nfs4blocklayout_init+0x3c (section: .init.text) -> pnfs_unregister_blocklayout (section: .exit.text)
> 
> I can reproduce these section mismatch warnings.
> 
> I'm looking into the first (weird) one.
> The second one (concerning trace) has been around for a long time.
> 
> For the third one:
> pnfs_unregister_blocklayout() should not be marked __exit.
> 
> 
> Also, the stubs for
> static int __init pnfs_register_blocklayout(void)
> {
> 	return 0;
> }
> 
> static void pnfs_unregister_blocklayout(void)
> {}
> static int __init pnfs_register_scsilayout(void)
> {
> 	return 0;
> }
> 
> static void __exit pnfs_unregister_scsilayout(void)
> {}
> 
> could be static inline functions... optional.
> 
> 

I see some other section issues on ARCH=xtensa on some builds
(using gcc 16.2.0-nolibc from kernel.org crosstools). E.g.:

`.exit.text' referenced in section `.init.literal' of fs/nfs/blocklayout/blocklayout.o: defined in discarded section `.exit.text' of fs/nfs/blocklayout/blocklayout.o
`.exit.text' referenced in section `.init.text' of fs/nfs/blocklayout/blocklayout.o: defined in discarded section `.exit.text' of fs/nfs/blocklayout/blocklayout.o
`.exit.text' referenced in section `__jump_table' of fs/ceph/super.o: defined in discarded section `.exit.text' of fs/ceph/super.o
`.exit.text' referenced in section `__jump_table' of fs/ceph/super.o: defined in discarded section `.exit.text' of fs/ceph/super.o
`.exit.text' referenced in section `__jump_table' of drivers/target/target_core_configfs.o: defined in discarded section `.exit.text' of drivers/target/target_core_configfs.o
`.exit.text' referenced in section `__jump_table' of drivers/target/target_core_configfs.o: defined in discarded section `.exit.text' of drivers/target/target_core_configfs.o
arch/xtensa/kernel/entry.o: in function `fast_syscall_spill_registers':
/work/lnx/repo/linux-next/XTNS/../arch/xtensa/kernel/entry.S:1436:(.exception.text+0x233): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: make_task_dead
`.exit.text' referenced in section `__jump_table' of drivers/net/can/dummy_can.o: defined in discarded section `.exit.text' of drivers/net/can/dummy_can.o
`.exit.text' referenced in section `__jump_table' of drivers/net/can/dummy_can.o: defined in discarded section `.exit.text' of drivers/net/can/dummy_can.o
`.exit.text' referenced in section `__jump_table' of net/ceph/ceph_common.o: defined in discarded section `.exit.text' of net/ceph/ceph_common.o
`.exit.text' referenced in section `__jump_table' of net/ceph/ceph_common.o: defined in discarded section `.exit.text' of net/ceph/ceph_common.o


-- 
~Randy

