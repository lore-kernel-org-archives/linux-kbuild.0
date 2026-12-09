Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810164;
	b=3uBJhhWXZfAgvtY+tdTz4wqBRPYJi8rIIIUnm2AFY0IW27aOJDTzE5vv2lVfYvBeLDJV
	 16SwfENb6HQhD/Jp8kxg3NMItD6QQlre6HnpRBAY63D8rL6Q82VlyVIEdicsxt+7SKq4U
	 f7+EP+df78kfp77LKwdHa2kx9MY8uQvNCHEpmhEN+xt5nGSNtW3ArhPMfrwbGrF2dyfbT
	 bpBekNnQuYom/+IBiw/ntMteDq55r9bHyAGifT66QG6lDTnk9avUSZVpr5bsQG2oHULl8
	 nON4NXMkUjpRVzYrObLZCLVseRa8wT93Q3umeALkzumgVkEwov5QUBepFk7VrF61bAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810164;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=zAi8Pr2Q3Aq6b8EtcwDe+MxiXVS3XPALuMTV9glF0bNAy8EvaNR/sC/p+xx/6CtzSpy/
	 vDPbbuMGk1VoaUgC7guYgawe/E2Ei5auTnXRLnNJP5ihA4I6K+oiAkel7ze6JfIf+ehgl
	 16pHIECGl2OKitcV9PlxMU00jhkLZyPwDco1uNPnvRIqZwQfGzbNEsWf6uzFQrH+9ZeYH
	 d4t8JJYKWXm/KDzjSSf37WFJQK3JUe9yJ4OBnfi4syFJ7pBuhvYzawsfzpdFxlzFWdNnm
	 HXvstVwNYVljYeMZMR3Ox0iZxp/cjy8YgcnDnOO55khgETiDI3XZ/jA8lMBmmcq2LOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rgnfKjQm;
	arc=none smtp.remote-ip=54.240.8.53
Received: from a8-53.smtp-out.amazonses.com (a8-53.smtp-out.amazonses.com [54.240.8.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3BC606A31D
	for <linux-kbuild@vger.kernel.org>; Wed,  9 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rgnfKjQm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810163;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=rgnfKjQmXNSvrrlk/ONU+MhDmzhnwrcpI6TpIFux7KKfXN4y53KQ3RkF+3PO4olP
	zW63ZcA+cCE/RBpxaTsUNgGkYFitxIX1Spwjq+5c6n3+/OOb3oBA9nF8LFDHQontWyd
	WEtSfmimlKNRNjF73YEBqJ+bwSpu7ADC4TvjQVM0=
From: Customer Billing <support@mslogicmx.net>
To: linux-kbuild@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8C?=
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3b4578-66b4a1b0-22ae-48a4-b80e-1a16d3eb00bd-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:56:03 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.53

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8B
