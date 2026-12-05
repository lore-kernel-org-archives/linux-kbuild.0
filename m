Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482976;
	b=wA+nvRC5xUV+GbVReT3EHQtek6gZgrbXIRv6LW2TRCSOyTvi0x1VY9pKMVzXq2QChZpT
	 m5qaSykwdjdUvVpjgV3UQfRea7DhCSZu+IOUAkfDDm0EshIv8yoedhDQGWlb7GVAO8Kb7
	 2fRYjNPMMTKFfPxaOpv5YoXuej4GNWXkAtveafyyw77IXOv2rtnBE4usglIwe+Xd57RwP
	 dmZcQ+o2SQEXtt7uPvBVPfLMmd2eTzvHuxhhynSzVrbkQS3wFUOLNpzUYJgXOz0BKM2D3
	 RNeUzf/uHDDbGPzc/LTL4hVSSPg8QhWMei5iuu48BjM8XMOQVh+90fbXshRy7zUDIXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482976;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=lXqktDqzcAxZ7uhblqM5+Xtq4fP1CwEjOwU5fy3iHw8=;
	b=KjKsjlF1qo4R9z74h9F/Zg3bCOmit6HoV0VZABcGS5sX2Pi87PlZ7xqJkDlgZwpnTkM/
	 JOyK5PjmsHZbHfFIl1UKnq/+SiG1mwEr+gYSUuNaslyfmR5LE+DXeZAs/j60VuYDECtFL
	 n2S635vT930yjAa8NhwxJua6+VUHToEL1ekfhRRBfVsgPe6i5P/5S9+bMlFlfCirqI1zP
	 BUm/8ZrJ+7ciaoCW7nnlKACLMScLG1xNpBgtFfGQ4wHJGPjtKVHb4bF3tzPg+Y/7vP1ZI
	 RILMXai/2NlFrETmdM3+C94WtyV3TwXIm79QkXMWum/R9VDccdM4ah361td1WagE7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0Tqa5ru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6230F606A322
	for <linux-kbuild@vger.kernel.org>; Sat,  5 Dec 2026 15:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0Tqa5ru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF181F00936;
	Sat,  5 Dec 2026 15:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796482976;
	bh=lXqktDqzcAxZ7uhblqM5+Xtq4fP1CwEjOwU5fy3iHw8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=h0Tqa5ruMDNkRlyauhFX9K1Whdjs3/+iPQN7vmAqpYe+M9Y3O2VpMOzYq27LiVSJY
	 sf9Ia+ka7uRWDw4dji5AMNqrfBP6ntUyctRUYSaxR5lORz9Tux9U4H+ytpwk/DiilL
	 S5jMtRUdZS2juMwz1PhGMk2heq6x5kEZfYYqKXKXmfvvfKcraVh91QG9NT42U1/Q0b
	 udLvarWf5v4riIANzrqDK0IpgDmqBRcMSr3dVxqvEw1PStIXPUj98+/2e+dnoO7TVE
	 uKQpvuaOrCZ3Nx3iNmdRhKmAtBQjR5KgQfunmL+W8tXQ9uncqrj0xB9xT9s2LaUxOA
	 Gb83bbNOJPdCA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8966E198003A;
	Sat,  5 Dec 2026 10:02:53 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Sat, 05 Dec 2026 10:02:53 -0500
X-ME-Sender: <xms:nCcUa4c5jrESCWTV327xW4r8e4_jwy7ABL_jMm_9Z8vM6G06Qdffkg>
    <xme:nCcUa1CcQFeREk46LXmDRvSNqdz8RgJ02a2RZe_lqFiKf7Xr3O1b6yiDokYIbx1QG
    C9fBNysjFn_-xNu_SRByns5oo6uLvOHaTEeCG9G-IllPY_ESBSCcRU>
X-ME-Proxy-Cause: dmFkZTEP3rkHT8lvoH8FswM7am6Jjqm+ieIPU64jZLg/RystwFc+7dAWVDQRsaOQAqhzYG
    BjUK8cM8GcsbOnotRTcOcPMHQVFieHUmWQwMb3BSV03v1u0M7EoUvnhAD70wIlSAJEtSyB
    GwEennm1lTojf300L434wV3DfFtENNW8CHEcwBs1Bbwrrg1HZma05I87QfjZ+ambwh7IYj
    uB8hjd6qaCV9PqB7nL42X0ll6WNwGpqUZI2RaVnRvRgeMHG9bMVy0zKhW6yjO1dWRODmC4
    QnBxfnVLG7bv8GWm/FABQylWnxueBAvU2eQl0oDXuKUTYiffCRtUuh33ueCnZu0SHqxomi
    OICOqYoznAi0FJZ9WoV1zTqsd1XPh/+o1aJqk+2hP3hdDm0pECU8cg3nTtYPdJ83mGdkop
    06OFeqv7P14y8pA5TsFbvJvdSZEFQaCsK0sOnbgWcw0DllOhirVMmrWPLc2k2BTMnkc3JX
    PKneOKOFOML3v46IuB210+pOiGMZQnpxDia82vZP/sJp41qWyi9j8cJBNSvpfFQL8of/sJ
    Vh9nVZNIjvC5+CoIMfpqPI8ozbF8HRnDSzjFietDnYqaahX7DXKevJ57Q/H13QWScqu6T0
    QMT5VL8CAmhElxt4QmWuxetyY/zV2Z738zcxvbln5+oQvr3Zu58y8Pd0f3Jw
X-ME-Proxy: <xmx:nScUa1Oj4q5eHEFo1zT-nnxrUMg7Rc-2fZi8eoPGLwNhIAGprCFTDQ>
    <xmx:nScUa6j8c9JFJZEl92yhkiy5rgSH25GMsR6EmVd0-GTIZJxCoU7yyQ>
    <xmx:nScUa35YX_LypQkBoDcFNOqFb7RfBPoj2IRQKnlWluwFvXiw9byAhA>
    <xmx:nScUax2XzsGjBnS_G3ZzNvMJg5mSpcG1PaMfd6z76lyVwXWStY5Zsg>
    <xmx:nScUayuV9hYrxUtWDz5jNZkk6roqFuejLvV1gzycW40kxX7TzPlSWUjx>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EE95B2F8005B; Sat,  5 Dec 2026 10:02:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AYQu_surH_ew
Date: Sat, 05 Dec 2026 16:02:22 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Nicolas Schier" <n.schier@fritz.com>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, "Kees Cook" <kees@kernel.org>,
 linux-kbuild@vger.kernel.org
Message-Id: <ffd9e688-58c7-4bc4-ae5e-002252b512a9@app.fastmail.com>
In-Reply-To: <axQUYnYcyxOQHSrt@alpha.franken.de>
References: <20261130151047.14743-1-kaloz@kernel.org>
 <axQUYnYcyxOQHSrt@alpha.franken.de>
Subject: Re: [PATCH] MIPS: vmlinux.lds.S: Keep .sbss in every vmlinux link
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Thomas,

On Sat, Dec 5, 2026, at 14:40, Thomas Bogendoerfer wrote:
> On Mon, Nov 30, 2026 at 04:10:45PM +0100, Imre Kaloz wrote:
>> Since commit 8050568e0a46 ("kbuild: only emit vmlinux relocations when
>> required"), MIPS CONFIG_RELOCATABLE builds with zero-sized local
>> objects, such as a lock_class_key without LOCKDEP, fail with
>> "Inconsistent kallsyms data".
>> 
>> gas puts a local common in .sbss when its size is at most -G, so with
>> -G 0 every zero-sized one lands there. ld drops an empty .sbss and its
>> symbols, except in the final link that emits relocations.
>> 
>> Keep .sbss in every link with ". = .", which means open-coding
>> BSS_SECTION(). A non-relocatable vmlinux gains an empty .sbss.
>
>> Fixes: 8050568e0a46 ("kbuild: only emit vmlinux relocations when required")
>
> is this a problem in MIPS gas or with the commit ?

A bit of both. The commit relies on the trial links and the final
link producing the same symbols, with --emit-relocs only on the final
one. On MIPS that flag decides whether an empty .sbss survives.

gas puts a local common in .sbss whenever its size is at most -G
(bss_alloc() in gas/read.c), and gcc emits a zero-sized static as a
plain .local/.comm pair, so even at -G 0 it lands in .sbss. When .sbss
holds nothing else, ld drops the empty output section together with
those symbols, unless --emit-relocs is given. Before 8050568e0a46
every link of a relocatable vmlinux had --emit-relocs, so it never
showed.

gas could keep zero-sized commons out of .sbss, but that would only
help with a new binutils, and the same test is in 2.30, the kernel's
minimum. Keeping .sbss in the linker script needs no assembler change
and leaves the final link output unchanged.


Thanks,
Imre
