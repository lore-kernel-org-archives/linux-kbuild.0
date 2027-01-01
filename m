Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832293;
	b=Awfwzin0kSP8DFaJQyn7/Bwf54RdDb2kCF/daULr3kTQzJTmt+IAX83VUZuQyxc/8C2a
	 Y/lfyI/yzDRqWGRmyOvJy94I91WAwNVA9nXUpnZ45yrC2e/uze/RcRvs70rKV1RJMmbhb
	 yfeq4UdkCNrdiBnlZ1eC6eGWSevDj3N64yS2NOtx/QX+hvkF5ttfJVO5H6X2HlQhCRiH/
	 q8RPciY0ITBe2hGA/hESUFz2c2p+wAoBbAex947mdcOZM2Z80DNM5HAJ4DN6T8pxFnD8x
	 FwcnQCZzHNCga72ztNr+UkrCDrVXhO0cjcke0ZQr0yxhxdKf4GVxJXKXkWzcWLlz/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
	b=L3DLYuh++4jxrTTALK98KqWgc066Yi5OP/8tVafcn9zle1kmR7Mo+gJiVX8n7OAkrcys
	 dV0sbFRDO/yZRUywOwY9DNcwdmp5syGAz5VxJxgY88KP9yhWBCdk8Ar1IdDL5wdJBFLww
	 jD3tYEvVcIr7q9OwE6Khh3DlVqvwm2aP4NsGamEVhIX8/l2ZgcKxDHvcxdNjXtnAzCf1l
	 wDpvpeassEMw+ZDzXlqlNYRUWHlCmriZzaluqx2uhQ63T8bi3IYg11qvxK8Nyn5y1movS
	 jqfmO1cdNKpqLzQ5RtkBwBKZhz4iNgMuXvjkfrj7dsQQjXKWvTjmxT18TN5oPk+bC8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWG6Y61j;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54551606A690
	for <linux-kbuild@vger.kernel.org>; Fri,  1 Jan 2027 19:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54551606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWG6Y61j
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59f8a10782so1029314166b.2
        for <linux-kbuild@vger.kernel.org>; Fri, 01 Jan 2027 11:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832292; x=1799437092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
        b=XWG6Y61jgA/vmWX3rTf+TN45A+ni77cYm8R2DmADPht3YnWo/ne2RGa50D44G/LxjD
         XmHGzPrB2FhiFeXW5BvCR+murnvrYKRFC3S0nyuxDyn7G8YVNK6HNSmJ+BB8HZEiin0D
         mqEvVcF0m63HeKPioQCtNPvC+73KOkFhZO6evnL+rztgAupVVqxy2cfpJ7MhhJuE/FL3
         d9xlM/E9w8ju3aQMWyGOmyByvIGyPSFIk1N3d6BZi7pK8Xo/2V9+gony+YIaPSy3q80z
         XUAq+ZJ42iskzj68K1qK9MUKIvbL9bqRQY5JkCy4aajL0iKSUIV80O8buj9XRYREErYk
         gxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832292; x=1799437092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
        b=xU+M+KgYaNVcSz3MEcUyBc9hhE/9N+X25e/+t99ZuFvZh2tkByghsLCrnYui2KiPjK
         prQwobBrD9t5nQLEF1gK7x53vpOmcghjoQSBqjdZVuh5vprq96mQV1iJXQKcMp+czYC5
         sj8wrL3veOz5rfvSNsdaFfW+fhEr0ofCYEtSXza0/K63DYr/ItzhzdUNS6p2PX42hL7Y
         32ok75mF2FNVwNir/hHJR6FlTPjfHw0PY4T/DpsURE1wF15LnE0TQL12ZalLXcD2RBgL
         r0eLXORoT40YUnZaCzXJOSVLFug3nrkL+Ejz7EUReyfkpJIp0IdmzwLgGf0HE4FyfPSM
         K4tA==
X-Gm-Message-State: AB4q+uHBCOCIDDWCbxJG7zgEeeHgMDvmY5O3eIj5wAiDMdTv35+nkque
	rs624gaTqSGgGM96L59VUqrD4u2VHE8tvHub/KxMFbL+vW1WIo217SYX
X-Gm-Gg: AZFdTZfwAGvC1XWbaSMuQYkNWOGfpcn9wSIx87GXGKcNHh9GySPXqRuJ9X4Pt1A8AiX
	VNeWRKljY1Z49WTOdj3Q/+XvecWjRaGeaclJlXJHGKOefw5dE08Hdo13TPP36VhMY7Wc6KXWWbj
	sVVefYVX0X4kf4uO4lHqfsiAfGQ/w312j0gewcSdKhNPE3VScadx2uRFDiFZ9a5tBAsQuW5pXlU
	nuzl1onPx76SIrlmvZKJKbWn2Ud9bGuJgleIaL8WGWGjVD+tZD3qb5Rx7rg9izJ8zrsEM8NQ2JB
	W9EUti9fPwAsyxdr3ZZ9wRIz1GI4oc9U9R4WLn3EpCEIuo9NtX11aiF59nUK2ALb2ePqwRia6k2
	LewWGNJxB/gs0D8z7VK5RGlJSlVdH6xzoyidBayNBDcwxmAaT3n3ayNxZl4i9xltxf2msDjnPux
	KOFuz/fYDiEE37koI6Z9y0pcp6aPR4zTMG2BbmSB1zCT5+8vL204Tj7Ow9Xb0g3RECN+6v8sd+q
	bHGOcErUW6YfVobBz4J1j07VQ4iYEmpm1Qt5IEBBGEjzIHHWCWFBUH3ePg6cKHhkhEtQnEDTU4o
	gUOuyg7I0PTaZvO1gsuDA5TVWuyCVDHLZnWQ0SCpr09YakIvRpllqFTx2aS+QrT3pwQkprsZ4gy
	25CN+PN6gb5LU854oXVbRNWon3mE=
X-Received: by 2002:a17:907:2d2a:b0:c52:1f8f:33c6 with SMTP id a640c23a62f3a-c59ea7f8d18mr2014623166b.23.1798832291543;
        Fri, 01 Jan 2027 11:38:11 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm1179481266b.47.2027.01.01.11.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:38:10 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 1/2] kbuild: deb-pkg: allow overriding Homepage and changelog message
Date: Fri,  1 Jan 2027 20:37:28 +0100
Message-ID: <20270101193729.798622-2-luciferalinux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101193729.798622-1-luciferalinux@gmail.com>
References: <20270101193729.798622-1-luciferalinux@gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Allow downstream distributions and custom kernel builders to customize the
Debian package Homepage field and initial changelog entry via the optional
KDEB_HOMEPAGE and KDEB_CHANGELOG_MSG environment variables.

When unset, both variables fall back to the existing defaults
("https://www.kernel.org/" and "Custom built Linux kernel."), preserving
full backwards compatibility.

Signed-off-by: Koenraad Koster <luciferalinux@gmail.com>
---
diff --git a/scripts/package/mkdebian b/scripts/package/mkdebian
index 44ca9991f..d35071daa 100755
--- a/scripts/package/mkdebian
+++ b/scripts/package/mkdebian
@@ -197,11 +197,14 @@ echo $debarch > debian/arch
 
 host_gnu=$(dpkg-architecture -a "${debarch}" -q DEB_HOST_GNU_TYPE | sed 's/_/-/g')
 
+changelog_msg=${KDEB_CHANGELOG_MSG:-Custom built Linux kernel.}
+homepage=${KDEB_HOMEPAGE:-https://www.kernel.org/}
+
 # Generate a simple changelog template
 cat <<EOF > debian/changelog
 $sourcename ($packageversion) $distribution; urgency=low
 
-  * Custom built Linux kernel.
+  * $changelog_msg
 
  -- $maintainer  $(date -R)
 EOF
@@ -219,7 +222,7 @@ Build-Depends-Arch: bc, bison, flex,
  kmod, libdw-dev:native, libelf-dev:native,
  libssl-dev:native, libssl-dev <!pkg.${sourcename}.nokernelheaders>,
  python3:native, rsync
-Homepage: https://www.kernel.org/
+Homepage: $homepage
 
 Package: $packagename-${packagenameversion}
 Architecture: $debarch
