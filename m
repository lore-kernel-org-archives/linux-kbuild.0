Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893241;
	b=rkzm5/tWz5nfEqPvNjyxd38ODQNj42lS2n0DBhfAgER90bEuS4vjJC9LryGT4y1Odqne
	 kdS+koOi7U5qp8mdbHCTyZnOk3kxROMhlH+VmBfYEmDqI2/ItlDyPke47ocrHaxIAJYva
	 /NAY81Z3mx9jbdgb1ICN2sncXzk1VZan7vkOMGF9vWLhimMlTW8cU0ktuczdAt9/L244w
	 REUwmMo/92HzURUIR8hvBuvjXqR1MQ7g8RyvkdqX7wFE+K7GXT+j7ljNHHLKnVLYw7a7M
	 rEyLGFH+qmK9E/6lWuxbr8WEPJ1GzLGDdVO8gRl4GhgGd+iTSPzH8VlqRN5Q1VuKDEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893241;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=QXIZWtZFea6/BrDVdinSxlkFilGIOF+YiBO/IlVoZcXND4mr2jB0xk6URCgub/SGPnKQ
	 BYoAP038H4X8K+tkUpW+ttk0HyCKTMbM8I49y2Q9nR0tYSk6ksYCb9V6iPT2Xxj8+BEAK
	 W4N3wEWFWv4ac2W7giuFCp2FTU3tEsjeOJSTS4CHLWjuddvUvcj8Dx4s4dlqgM/wQ0Ofa
	 yskReBn9e31dhr8H9igtFOgYpb/2N6T6oIfi6p0+uJg1GOmLy0sFa3GVqceTp78BWi0o9
	 RGyBY+P7w/dGIoT2GGFR9fqAEG2TsOH6+wEqbk7OI9VQhRnGnqzt/pyUXtScMWKq8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=0IHKpMsi;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=ScdZcrI7;
	arc=none smtp.remote-ip=23.251.234.2
Received: from e234-2.smtp-out.ap-northeast-1.amazonses.com (e234-2.smtp-out.ap-northeast-1.amazonses.com [23.251.234.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B88B606A32D
	for <linux-kbuild@vger.kernel.org>; Thu, 10 Dec 2026 09:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B88B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=0IHKpMsi;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=ScdZcrI7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893239;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=0IHKpMsicTiqV5b3Od15WDBoSfh60m3/riHmCMaWzfIPeNDbRztHwDwRouAdyhqq
	aRpdCc+DEKVoJNXjjQupRcb0Bdw/U6mh6r2UE+LYz2cy4WOXhBQOuxQO58fETDLF21T
	roJyp29yqmUeujAX70J/KKlHeCCikejCr6DdUE0AXqmYEn3ZaRlBMQeLqAlyNseYKKh
	NT/XSBMkSEc4/r9IdWsIswu8dw0uXrWxtpfxb6KkuYXSYNWl4y3n3NSrdteJEFsdOeR
	jqEAG6QcZ7cUxwgfAf4gCeBcjlJQwVNV6QzmDFOTTtdwk/Gj/l+b5tEfEPwiSgR0T0Q
	JIsO9yFV1A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893239;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=ScdZcrI7qQiVrgEs8RI0QZeACIUvClhAFd2GIn0Kg8fQxb8bVtSTQGqbnadnYm9t
	pizkgC3ZE+9F4nP4XLIb2ojimic63LSxW1Zifd9GnsyB4LofTy9Qbd+Yrs4yii+//2c
	0+WTVhglV4tJC+SphEfRtHais6UfemOwK8Ptw2+g=
From: Customer Care <care@chinamailservice.com>
To: linux-kbuild@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8D?=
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
Message-ID: <010601a25f2ee85d-7618c9bc-40d2-48f6-9c16-a83927453495-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:00:39 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.2

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8C
