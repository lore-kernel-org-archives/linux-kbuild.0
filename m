Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148734;
	b=VSg8YVFyDUpnEUFaCpv1id6Keb0DdSlc6PEe1rqmNMRgrS/NcytOoATGASwdaHC/saoX
	 F9/gtPuwoBgYEI+HYOIvo/uzCV8GuraL9s8AaZ1c3dhEu5dqca37G1DkscSb2vPstCw6p
	 X1DieEIaSwwhuByfS3XdxyCPDf1adKOrtoJIlADcvmnVAGekqpi4GZ0ATsWi9UCC7Sfg0
	 zOo16AVnrhOthlh0lgjiv8QGIO8EUkIf+gCTEx7Ml5LtPTLcIVy+S5UNt3wwSCVUDuyAs
	 Xyq2yC3v8JR2IUYmQzqs7lLkcuuTP3oEiLis0CENyH8lgYE63fud6pH7gevotJqt/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148734;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=D6e5Ps/f0+oSK8F4hGzBRKORI13m3ZbXpBIwhimn6ms=;
	b=oYRRh0DozDbAEcI7sHdcFpyOYqAAp/Y5p7PEN1mOKbpHgEJF2DCEuUwxMrFD73qzi9Ms
	 bM1NYeZ4w0z8gAXrgePs5itdpnOuF4y4RJSv2hksrjelOwUriqTKeNUTAkombEHuwkwQj
	 VXekMp6ZXLjPZSHB4DvE/gLW72O2IX+z/zk9DPTZ/NXHZHRzF0V5Hp8iq35L5y8URZvLI
	 ByVOlBGRRh4usb7GaKDrqhfU9ujV24DekX9Z3uDsvgd6Asjfw6LBJ2sww3Yh8hVV4rWGL
	 dTYwmgASo0Emx3NUDsD+dwJpRhnl9YXSC88A7D6JsdWeSwlpWflUJCC/0Y654AA51JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ErbvtNGJ;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7363606A31A;
	Tue,  1 Dec 2026 18:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7363606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ErbvtNGJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=D6e5Ps/f0+oSK8F4hGzBRKORI13m3ZbXpBIwhimn6ms=; b=ErbvtNGJPmi+Px5YoNs1jG9AV/
	zYOqAgkg8FVeEDmIxbRubeGEGDgJZ+H9+2PeZU7eU6kGz/lTSbqnOq7QeWQUr1FrvIkf1KQal1jmC
	kkUJa3B0FbSfhqswgajt1ONB7C/tnJW/A/ohxJ4cGgoQd1Fem57W3QN/2IVL3kLoNSf/VT0hIM7n8
	2ZfeBms/Y3H++dqczWMsVmY6VydFVdqBUnzR6fO59gB9q/z5lsycFQCUB6DZ6pv7+sWXquwuxhNE3
	rDHayn3dZyG3Ay6SBxq7x4qvEivhvtzKoYqDJj819LI0JjUu1W6FWtBEKy5YrafFDgIJV68BrQ62l
	EP3HFLBg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSKq-000000092eR-0dfP;
	Tue, 01 Dec 2026 18:12:13 +0000
Message-ID: <56ae8fbd-b233-4ce4-a5b5-3fa553f8a8bd@infradead.org>
Date: Tue, 1 Dec 2026 10:12:11 -0800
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
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with
 --state
To: Julian Braha <julianbraha@gmail.com>, Daniel Syauqi
 <syauqicode@gmail.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796024119.git.syauqicode@gmail.com>
 <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
 <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/1/26 10:06 AM, Julian Braha wrote:
> On 11/30/26 07:52, Daniel Syauqi wrote:
>> With CONFIG_LOCALVERSION="-n", querying --state LOCALVERSION exits
> 
> Again, this example is quite contrived.

Only because "-n" is short. :)
More realistic would be:
  -next-20261201


>> successfully without printing any bytes. Bash's echo interprets the
>> decoded string as an option. Values such as "-e" yield only a newline.


-- 
~Randy

