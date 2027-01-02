Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851233;
	b=dCQ1uge2jjDS0TtANxyeHs/bNwhKxNozKnZC4Rgm/HEK6eIp14f0wtu736rAJ6fGBIVr
	 Mt3xIcID3k4ZnkXWdGUPQx/OU5O+LaiaeMS3Fi6JWwpML33cumd4YzNgu+PTzwTdgvXrw
	 JJmXqaqSyfIVBE11bvhg7XFe8OiOXceMCOmIKSb1pkRj15Dy9Tve1LPLCMXH9SRc5RftC
	 PL4WOyvjQl9fZ4kmyHgk7XQQslVDmwgULCSpZ1MvdBP/fnvWEzMYwmX+ku6yYx/R3dSzR
	 aFA6hUPRo6LDNh0cLvJtLeGCIqSdiRxxpefxQCgFSOZKJQHT2XpOgk1QPzaHtuncX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851233;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=utPogxq8vJe1RYM1Oibm9l5PSFcCSE3eFcs0SygMdpU=;
	b=Q2HPEDDdQKXdjkXmueX51826ZXMoe2l6DzuCrKZXNOZOUY68awStyAhptctiSm/jMtrU
	 3SpmF/FGHQXu5gAscd2pppi8SFh4qZTd7og7fOQlU0vgaiW3ZGvO/CwrgiKIkQbJM5fz5
	 CyybzmNZ+uoYr4daA/Axfu9I+MvTrxMvIFBgKqCmuAM8UTT4wmxtyVOTm9CkheT3MM2WT
	 o+FiZS+pqjo9UEITr5Jp7UcRHhnH7+qzqa1fuEjS23Pc5l+bAAwKAOK1MQqoHBDWPe1od
	 7jqAVFuvUIB2IATGLGJ/XVrWI1bNT1CV0NKUvPT+e/3THdMx9kfac1z+DETYgDP84Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=TBiAezGW;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99044606A31F;
	Sat,  2 Jan 2027 00:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99044606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=TBiAezGW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798851228; x=1799110428;
	bh=utPogxq8vJe1RYM1Oibm9l5PSFcCSE3eFcs0SygMdpU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=TBiAezGWVWvY4/G/Wq6ThSRhgRTbypdTtGSgrnPKvGrV6g7ixoyR7WlPJ6PcpyRt0
	 VGn7p81zQt2O+DtWG31yQVXiHhfgRsJgBEmCDQVjiw6jvrDwnum1a7IgaG9QD2XtqZ
	 vbetgRU01ivxm11w+Df5mtMWrJI6W/0aAKyaXUzA7/CMvFSvwD7jda9fU7ArOGBBng
	 vrdCe/uA2Lmv9yvCD4A/7bD0VpZYIoAdJ3qxHTRByG2DAXRtbacCQn9v48FhAZKeei
	 9XV2xK0HFLQ00q8BqKRSjee7DECT6R3h7is9L+UfbA61hvmWQ/oRuHQUlDN18/BIZh
	 sfwwHJDJj2ZRg==
Date: Sat, 02 Jan 2027 00:53:45 +0000
To: "nathan@kernel.org" <nathan@kernel.org>, "nsc@kernel.org" <nsc@kernel.org>
From: Severin Ludwig <severinludwig@proton.me>
Cc: "rdunlap@infradead.org" <rdunlap@infradead.org>, "masahiroy@kernel.org" <masahiroy@kernel.org>, "julianbraha@gmail.com" <julianbraha@gmail.com>, "linux-kbuild@vger.kernel.org" <linux-kbuild@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] kconfig: qconf: fix duplicate submenu entries in split view
Message-ID: <HNWmiDvGeRYoBC77JieQp-8pg3EHTFGbe7YhpgL4Y3aObs-1KCCh7NBEZHYcJdP-UN9j0f_dxRxvwQY99cIjta35yIzswLvsdoPZskofGy0=@proton.me>
Feedback-ID: 237399685:user:proton
X-Pm-Message-ID: 732af47bd2985313dfcfaffbdbe876b5ef4950ac
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

In split view, each change to a joystick setting adds another copy
of the submenu to the right pane. The older copies still show the
previous values.

To reproduce this, open Joysticks/Gamepads and change Classic PC
analog joysticks and gamepads.

ConfigList::updateList() looks for the submenu root immediately
after the goParent item. Since split view no longer has a goParent
item, last is null and the lookup always returns nullptr. This
causes qconf to create a new root on every refresh.

When there is no goParent item, look for the root at the start of
the list so that subsequent updates reuse it.

Fixes: 76567f93b345 ("kconfig: qconf: do not show goParent button in split =
view")
Reported-by: Randy Dunlap <rdunlap@infradead.org>
Closes: https://lore.kernel.org/r/fabfda76-612f-4572-8871-931619a56ea1@infr=
adead.org
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Severin Ludwig <severinludwig@proton.me>
---
I reproduced this with Qt 6.12.1 using the offscreen platform.
After four changes, the right pane showed five copies of the
submenu before the fix and one afterwards. Single and full view
showed one copy throughout the same test.

diff --git a/scripts/kconfig/qconf.cc b/scripts/kconfig/qconf.cc
index 8f51dc55226d..2fa5e86f85c0 100644
--- a/scripts/kconfig/qconf.cc
+++ b/scripts/kconfig/qconf.cc
@@ -455,7 +455,7 @@ void ConfigList::updateList()
 =09}
 =09if ((mode =3D=3D singleMode || (mode =3D=3D symbolMode && !(rootEntry->=
flags & MENU_ROOT))) &&
 =09    rootEntry->sym && rootEntry->prompt) {
-=09=09item =3D last ? last->nextSibling() : nullptr;
+=09=09item =3D last ? last->nextSibling() : (ConfigItem *)topLevelItem(0);
 =09=09if (!item)
 =09=09=09item =3D new ConfigItem(this, last, rootEntry);
 =09=09else

