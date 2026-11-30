Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025183;
	b=UrVL/X+YVjJc6CG2ug7FHrAQoDsKZaKAKTQGpvWJj06cCao4gmJlgtjSy9uK7BKJIuLv
	 b1m7kufYeRNlTTnnpG3/VsJYZpuHpNKk4v98xCWbpkZl8CMWri4rIOn6r2uoRrR5YyVUs
	 JxWkUlmleC0hfyFHzI8rP9W/A5GTjzEADpAuB/l4xrKOXjLzgoHiB5MRrx1R04RAF7qgi
	 0CQL3U9MB6QkrkWn5GlrOjZy8uKCLpLbdLEkaCVTVxf540I+IVebJEI4Tkgcydw+Tycy8
	 5VjYng1171TQu+ryPCrwfzSB5QL0VC0VYC5yo6SMpgWWJnTMZe8dJ1hRI+L3dL/qdrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U8Edki60+vr4ET6VnuNAgyU6MyCj6x+OdvbVrLuLYz4=;
	b=dhPMCOrE8KyWkZIBUEEyHmL2SRpEePubD+iDSvnsg6E7+dkt2smPQjEUFSR1L2QSBmPS
	 13GYap3xuN9f5JpYcu44NDxg1zrpxbMNJKEA3sVZnuDHOJcM9PtufCYvwLiYUICGcKBg6
	 CA/nQlaZup3kcWp5SeppqNsFa0S9Qz+w4TDqyqbq70fA6V65dwV7KYWzHBo9jp03U6NWh
	 EWcK74vzSOepNseDO/I4ye+7Mst4AL8GnhbK24zLSZusJoAX++cxZoPoTRy6wXnpj2ohq
	 tIzfyCrE4oNSxKIkhgLbK1qFC+RG05LbL3iC9GDVBYQToQr8y3Hi69H0jKYekh8k3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2KEEcx;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F1B606A32E
	for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 07:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F1B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2KEEcx
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3ae6b4c669fso8446650a91.0
        for <linux-kbuild@vger.kernel.org>; Sun, 29 Nov 2026 23:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025183; x=1796629983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8Edki60+vr4ET6VnuNAgyU6MyCj6x+OdvbVrLuLYz4=;
        b=jF2KEEcxSKFtIU72V7UCshjuMW9chE3Xwebmk/FrKDcvZ4JWrsnvrHCHkbLtey0YxU
         70bFVuG2lnftS9v05/ouX7X6memhXL8PsNuhKnfNGPUd3XS7PG/VfuZpeDxnO5pBF9WS
         zFWDldeLhV/kfOPUoUphm3+me6nK3Ob+W4JKiDbZqLLrBsmqwGll7TUFMf3SpiarhTFr
         B5ChMvjafaAeJuyV5GjwxM4Mxypxc8NuLvnakl1STPsxALrsSsLY05mRCCKyNR0ynCJD
         BVU/ThvSL9PUahJAY9AvpYK02pQoxUsDY9D+Bc+I8Drv/6S32U4lZI8z7c5bH1SzqiGu
         Ti4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025183; x=1796629983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8Edki60+vr4ET6VnuNAgyU6MyCj6x+OdvbVrLuLYz4=;
        b=AFZIvxstQSoEZURBKZ9Cew0NVz06S1Kq2fSSP+xcXsrKEh25Om26Zr0/JxStBiq7WA
         tKr69PUTtaiTKPnC+nGr/2fA++WhdGPcuJ6uInJuPTUZOYxQ16JIP4aGLdAhylN2K5iJ
         LZWB6SAx/p8NQIaXpC9dKE9JDVo3IkomorW3ZKtmHVZemmjvd7x33lkOmuh0KuuJsDyS
         QKKJmNLCBfkWJnllYF7vzpK34yWR4MT2KU2dfzFCHuGJAWc4ziVLOFEp9Zr0+NBCMLz4
         C+CRGtxFIYgQyL6TLtL97AfUuR19BW9YWiismC1D3oIzqUFEjjq+KGyVL7PBSmdTUe43
         lz8w==
X-Gm-Message-State: APuU4Z/L5tm0rLKvT45CQm08HLJ4AiNsydzjNdgBuYGt8qGWnSk8muMA
	KARquy6PpjH0emFh57Xvfgfx/n9jUts19g4fnvgpufpuzeQqt2Mraxw+OFzejQ==
X-Gm-Gg: AZFdTZcJ9NkIWrZCwTK92K+RZpzabtkIIcSeyipBT9ioKCRr1Zi1uFdGOEWktKTEPZ2
	gowBwFKKuiWtmccQ53By345sa8tjtrL777xGvoptpgem1l2yuQawOgruCo1WRQjicRrfmjwClpH
	u22Su82ruV73fSJo/9kzBA95HKHjflzb9+IIMtKWiAcSTFOf92bY4LBnVI1hd8sowG0/++a/pan
	jTj41YpCw60MRgx2KYw6xAotjX1gUDN27ECbQmeJAEduROstaEOCwJVyfjavOgCM3mgc5L3wzpI
	yREg/UaOVYRRc5yIDhkyDVj2jU1T7S0Cxrs5wRUNoiWVBuiK/xs/vrj4h8BImmAHvDqo0P3Q44R
	QyBtvl/6H1RGG7fIJ26LNj7QtPvO8PnGIII5q8+dc05Vtkc/jStPznj8XRP5tz9DkyAzpj/AVL7
	RtW4mT5fEzEL5bY4m0xv2tK1y26ccZDU3HX7kwba1ITrWMOHWwb7E/XLEqZEnXu/9JHDHmpvHAL
	cV3FsWX0r28TmTtBvwzLue0UI1s7YbQQWD693ZYbtmsRGi3BCYTndK+nJARPC66FcrpS1zWiS+g
	Ccrqt0ZLx7lAERBVKAgXO0K9788rxNHouh2Q1Z7Qfpg2oa3jOwHFzT9QsuaVhuajDvRBgFNgDE5
	OL9J0nK8J1A9e
X-Received: by 2002:a17:90b:3d4d:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b41c9082famr22162213a91.16.1796025182769;
        Sun, 29 Nov 2026 23:53:02 -0800 (PST)
Received: from localhost.localdomain ([2001:d08:2217:b3e3:b06a:f264:36d2:5fea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm54153698a91.11.2026.11.29.23.53.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:53:02 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] scripts/config: preserve ampersands in string values
Date: Mon, 30 Nov 2026 15:52:48 +0800
Message-ID: <a8f4130ea986dcd8e627962632e83e20032e50d8.1796024119.git.syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796024119.git.syauqicode@gmail.com>
References: <cover.1796024119.git.syauqicode@gmail.com>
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

Setting CMDLINE to 'a=1&b=2' with --set-str works when the symbol is
absent. When replacing an existing assignment, sed expands the
ampersand to the entire matched line. The command succeeds but writes
a different kernel command line. Embedded quotes from the old value
can also truncate the string on the next olddefconfig.

Escape backslashes and quotes when forming the Kconfig string and
escape backslashes and ampersands when forming the sed replacement.
This lets insertion and replacement write the same value, including
when a backslash precedes an ampersand. Decode the escaped backslashes
when reading the value back with --state.

Fixes: 1f990cf94559 ("kbuild: add generic --set-str option to scripts/config")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 scripts/config | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/scripts/config b/scripts/config
index 32428ea90..ba66b681d 100755
--- a/scripts/config
+++ b/scripts/config
@@ -86,9 +86,10 @@ txt_append() {
 
 txt_subst() {
 	local before="$1"
-	local after="$2"
+	local after="${2//\\/\\\\}"
 	local infile="$3"
 
+	after="${after//&/\\&}"
 	sed -E -i.swp -e "s$SED_DELIM$before$SED_DELIM$after$SED_DELIM" "$infile"
 	SED_EDITED=1
 }
@@ -186,8 +187,9 @@ while [ "$1" != "" ] ; do
 		;;
 
 	--set-str)
-		# sed swallows one level of escaping, so we need double-escaping
-		set_var "${CONFIG_}$ARG" "${CONFIG_}$ARG=\"${1//\"/\\\\\"}\""
+		# Escape backslashes and double quotes in the Kconfig string.
+		value="${1//\\/\\\\}"
+		set_var "${CONFIG_}$ARG" "${CONFIG_}$ARG=\"${value//\"/\\\"}\""
 		shift
 		;;
 
@@ -211,6 +213,7 @@ while [ "$1" != "" ] ; do
 				V="${V/#\"/}"
 				V="${V/%\"/}"
 				V="${V//\\\"/\"}"
+				V="${V//\\\\/\\}"
 				echo "${V}"
 			fi
 		fi
