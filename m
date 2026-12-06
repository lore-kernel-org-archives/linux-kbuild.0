Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582334;
	b=Eg5deZywKAxn9zxkTFCiPANujYUWUsJk1XJpPkm9RlwwML1kR59zyvjEsco+NQ65Lo7T
	 nqd0WcB20FsR60zNuXJYVdINaT/hr6RcsszYw4D2q2ZJ4PBtkbJv3lQpBM0dPKR81ZCb6
	 /7RrVokFgtZfw4wzUIAG2yRc0V4ipytHjR7jjhoBWqkiLltjFKEVzwByYvMVAHNLBR5cf
	 Ge/gXOPZIjpiXOJD1Z5uJ5C7b9HvXu9BR2mHBpqKpAm6iqLILT3YCUuwBFsV5L6YDJRyU
	 FBJbITkH1Md5JmEFGC5IqNbkzm70sNyRtjFpnu7dkY96A2rfJt5Alc2do/JSFLl2icQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582334;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6KCNFEJBYyGdtYFMSzi6d1/me6rrpP+IpBmbbjgz+CU=;
	b=lkfa08NfuH2ILMPcD/pL7rSYKowAUwiBm/W314x+kgkceMbgI7UgIwg8JsYadYHsv90Z
	 mL15VTrgZaF06v2Ho+C72UZfCoU5185kaaG06orjInt5vlCBrnd3u8C9mJcxnRSc55lYq
	 jIsgSIltg45EUTDHjaZDAhk0iEq860ZV9nENYAxGAj3LX6mAOcTsMp/Xfzf9sFUG5a5to
	 cWUL1AOGuf0gMiXgadYwMJp1Eb6JF3BIB+wwE39j+7/OT9F837wf5uww20Ty0RzEiW1iZ
	 jwZiH2GU8JtRdFXEEM/qAf8knKIEO0Nx2Xisb037BuSBJrw43gqszJi3rxfCzJn3blA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=icEa9MVP;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A9E606A321;
	Sun,  6 Dec 2026 18:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A9E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=icEa9MVP
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id E148313801FF;
	Sun,  6 Dec 2026 13:38:51 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 13:38:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796582331; x=
	1796585931; bh=6KCNFEJBYyGdtYFMSzi6d1/me6rrpP+IpBmbbjgz+CU=; b=i
	cEa9MVPJB/VoUqFVMZmP3Qi+6YTwJxj0ka3a7vZyrj0TPNZ4pjAjG9BT9d45S+a1
	M1KTVoJXYzroMDOkp7gQAGgM4V/jIgRKI9eIZPUWCBe3iX6CCk3BpbOxFAxQ0SP4
	D2LgZTLTCLUcdtX/eSacxfTnjaQ4gJettHKWPrO57hy09nFZPKR4NiSoXlWHPFTy
	9PYQxS8cwruuvOAUvuet3C8bwz1vZh/QPPfodWEmbQTRzXHiS19G77AH33Tr2ls/
	DtQpFhLXQN/bR49JPW8caWIuvCVBkZkxcqS4VQd2bA6negC175wicsBYrayoBX3H
	K3JEeCVJt1dptjUB1flHg==
X-ME-Sender: <xms:tqsVaz_k7Pmwz2HQi6zVImuk1GHTJOTaEaS08EVeoPJ94Z5BapVOtQ>
    <xme:tqsVa6ickCYbbGcMIzSDuptLoALbrKBVaPXG8WY_I3WDZcrwSM29_o89UZLT-NpRr
    DiFNDb9ufuqyHgYwIG5qE-Ripgd72xOJQMytwwZdYX-ymB5FXTh1hY>
X-ME-Proxy-Cause: dmFkZTGv6QmNnZXZ3tgwdDRbPg0Xs8iDSSSX071I6yNGBOlkAuTEGJFZnGEE+3qSKpGxuz
    Z0RNLcKcApqdAHMKb0vsDbbUnsN9bkcLidEC9uXTT8qnRSkrZef5064bRYj4od+ESlySwj
    jjBcqp++5JmNxMlnqdUxbBPqt98QYsRm69P8z53Ps+EjskjalgcjZpSHbcW1iZp93xBsm7
    PpRNtg3rYWdGTtSvLKNVSz8PziZU3fk8tXoJRlFWqSUTAjx60HuHcQpHA8jUcK6UDasoqf
    fz3B0C9CJqNHmkK4QG5oE6C27qxRRKgs42TB5q5UcbmeB+/prVCLgfORKrCTXyOSdjvLN9
    p+7RxUg9fDTqiBUBR429nx3pKtTYB1F6P4rhmtzebZd9JytxfRLhF24LrihZ7X/w0Q4Pw3
    28xX+zR/neJT9pMAxu/Vy02MqLdr92Ki/dyJ4KK8QBKA+WWERRS8Q70B4caJjn9kqKL8sL
    qALj6cWkNPkLvu3hT/HCVbqWO7l5MfElZQwc+6rifHQ3d6l+RPpE97CGB5hu4OvXvJS3TM
    65HCQeaFnqM79tgvwAPSATKc+W806VtdvOZj9h4xStUHGUY2D5hKRwTGXEqfCpkk5vV9jW
    nl1OFYrcfkqpbZTr7VTr8R1TndLWR1pVGjfg+QSIHT7jA0LleAK4wYroMzBg
X-ME-Proxy: <xmx:uKsVawsHQ_Y-gOmV-4rSaQ9ZzHVALq4HW1p2tE3lHZvtFw1JTMLUIg>
    <xmx:uKsVawDCtU1NpavvKZm6_R8LVSgk-x0zJKGwDLqP0yXAtCRloBJvpA>
    <xmx:uKsVa_ZuzcG-ArpmhrNU4kRCUSwIIbQP6QBBPfxyRLDjfbmTK9i0Bw>
    <xmx:uKsVazX4fcJh3Xp_0Abj5O0AVVuBS5zO4obsTs7gf9RUbinoZdd3tA>
    <xmx:u6sVa2g8qaPwBjeoDAAFnBhfeej6TmDmYHA96pquHv0Ty65u0uv_zjJR>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 83262F8009C; Sun,  6 Dec 2026 13:38:46 -0500 (EST)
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
X-ThreadId: AUsOvQvKMUM3
Date: Sun, 06 Dec 2026 19:38:26 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Nicolas Schier" <n.schier@fritz.com>
Cc: "Nathan Chancellor" <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 "Greg Ungerer" <gerg@uclinux.org>, "Sam Ravnborg" <sam@ravnborg.org>
Message-Id: <4e1e924c-f81c-44cc-9a2f-fe45ba311c60@app.fastmail.com>
In-Reply-To: 
 <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
References: 
 <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026, at 16:59, Nicolas Schier wrote:
> Use target specific temporary files in possibly concurrently run
> targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
> breakage.
>
> A later beautification may provide a central cmd_strip macro in
> scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
> here.
>
> Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
> Reported-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
> Signed-off-by: Nicolas Schier <n.schier@fritz.com>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5, with the Fixes-tag corrected.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
