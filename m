Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888966;
	b=NN0y2+YjCDb9Jo/Rjzczx2z33Lpv/ooAUg3IbT9QuC/N4wLjvkqx7KnUkNy9kdA/z0fZ
	 MmS3sV45Ku9JNrZRvGs5ilMUvzzHQ5XApo/zolVUmtv3eEBQIrpJlHZvlZpy4ubRHdBok
	 Cuc1AlddriWvX4PFhylo4ZtDMbWWQBduigwpRD0cFTTHKd/1F/fk5TTFmpcMx0NTC8frc
	 qQ1xgOtuoRwvf9w1lO85CUzo6g+zS3El5b8D/RJN4/clMnItnMn9/uDHbXvif42Ijj+t7
	 cSYEvGKUMFeoiOJ7IWztd89PJsAgyfdY8zjBPmizP3Oh/oSQs7HDBUkdQSRMHqKu2TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xkBx0wkZcYAmUy45mKKeeAjm4ZxOR/KwLhmYKi0VS9A=;
	b=JhNqXuKDKTZ5mQcIkZcDo7ojH2u+P1iLohrttOwRyx5v94lfIVlm241m8Qo1rMoyE1EZ
	 nIG4cGHejMmJOV5Gtsy+kjje+rsDzrRmq1OoWEIInE3NFHDTwSHLTpayZy00qxPAtqKMZ
	 nIqQrzWEAeqC4rQBByd7oadlZ3qx29b1gYo7nwnuj3Pr2XHYapOVuKovCYN1mgdNUz+pD
	 7EeKDmOntoGCb69UMy5GjJpbn38L9mK8Thv0i2j6VxXUJ8Dj6IgkkSgg9OxgAl7/iiSeA
	 STYE66DwblGKcC+xjkibD1y4RJ6baVX2PMYU9EajpiK8l5+xU0xLb4s0BFXVk2TkdVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfQyyP1n;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A22606A339
	for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 21:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A22606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfQyyP1n
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd81927addso1191515e9.2
        for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 13:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797888964; x=1798493764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkBx0wkZcYAmUy45mKKeeAjm4ZxOR/KwLhmYKi0VS9A=;
        b=AfQyyP1nMvzwczTIfC23Bg1T/x646SO328RRI1Y2b1FDMXhjYkh6VEZf9ctw8YXOp/
         /tYpb7eMbD5k/MXp+qeHk9Hu3EmnuOlc3AbVNdxQ4dDuCJ4tAnvO9DHH9ZIlFnXDhtcF
         jzc8OZ9T4sVS4fnXjlc8gw4qzMLaVrCDAHMOspzXoZ94Om+oNDDg5XqU1Frl57vuEgZ9
         Cju6+2gsYu0fHCNQ26myKae0krRSg8j3X0rbNUznxow2LjSm95ODAGuD94CYEx6RuZ7l
         R206CxUl7WxXYuIBnPTquggodewFc3nUc9BqJ0fLRDSsgFHpelaJybPDOPJBHBjPrBcP
         7q9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888964; x=1798493764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xkBx0wkZcYAmUy45mKKeeAjm4ZxOR/KwLhmYKi0VS9A=;
        b=gwR+muVm7vFln+/uBlBH8WIFUHOWzNfSklYUqEfbU9ILmdyRMGPZ2bPdB+RAd/xgrU
         04sSLyjHNjMIBtmo2URL2OFbqSQaPzpLYJVPjr84WicqC/2na0csioi7tBBa6KtGx1Yt
         j2SCaNBShC6zpUywva7rbNUqMR3wcpnUXFhV17b76tSX4itKzS4BArh/zShdU3fgJlQc
         AuCXkuVPXHhTAnrvvejU4mRCrDFwPcLAKyHf3cDBRIhbluRxGUZ/SHk/lrKtslhORsRL
         f6kcl6kqtKio10SywsBHyo5p6sC/hhfro7UvKMTl6Q/CYJ5tIhe+Ju1547FgNOCpUy2E
         K++g==
X-Gm-Message-State: AB4q+uHRKKncMvY3IvcW5vlEF9TJzjb9rmavGo9IGGdLXhQ30SbwZ2Q1
	FxA6NfxFsM+sYl5fpwwaJAsiF3xouxWON4dA7GP8Osz48UYQK0gKr6U9z/vSKiiPSMCEsg==
X-Gm-Gg: AZFdTZfhtAy/AH0fJv11YioW8x2KbZuTa+mSWAHgPYfbX/DE1dlUdT1pe/W/8Or8Y+D
	cwHF3GDNsvb3ADEGNplsMQUwqOnp9V0/3na/J3IMUDgKysFLiEQixf55m6ZbDgrRAbJEnAOERWV
	5gkm+70A5sB+kpwkdZ/dsOwpzFpgsGEMvwnxB3xU/EozN1anINB1eBMxTN3hxgvmlaGO6RqWbOr
	rVffY5AtYu31a9H6uU6Annxc59bfY9cQP1G6LclMO765rJSpmhozchRuCxcJ1cJltUxr8jUaga6
	c3drn23WhwzBqrrCUASdh4BTTmtZQZBYdSMCGSKx0XkGnhSUEcfFFXj9GNa31AnFSFCbMhbHclW
	lMzLX583Q5Gi/9Nb1xeW5h9xT0Cy2FNeANaMsZQUHTT72lQ5E7CuPHrPo8TmBf66xgAPiXorS8P
	cYH2rIhAoObtcaMjhyT1lM6NH7FnRYpvY90DLBSE9p72G46EXZGV49AyrRU+NENvIsIBmGP416A
	wCds0DZUZrremJqqqKKLuLFyhMY5G9rsYw9kiD/ybNuvaj+oGhpkfusxmh9hgbgybssq3xd5paF
	JVhB5p0Xu/Yir5B9N/wMnpO8UOk4trWIyiU/L4iEtHVRZhTGu+5ppqa9E5Lp8YS3OCl/+HkFmCO
	ud/Kpq7slM1kBW2xN
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bdcf8e56famr1661475e9.34.1797888964270;
        Mon, 21 Dec 2026 13:36:04 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm28228565e9.0.2026.12.21.13.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:36:03 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org
Subject: [PATCH 1/2] kbuild: Avoid most per-entry sed calls in gen_initramfs.sh
Date: Mon, 21 Dec 2026 22:35:43 +0100
Message-ID: <20261221213544.783842-2-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221213544.783842-1-nenkov2004@gmail.com>
References: <20261221213544.783842-1-nenkov2004@gmail.com>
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

With -l, processing a directory of 32 regular files starts sed 67
times. There is one call for the input directory path, then two
calls for each of the 33 entries returned by find.

dir_filelist() already normalizes the path passed to find. Stripping
the source prefix can leave a leading slash, depending on whether
the prefix ends in one. Remove that optional slash in the shell
before prepending the slash required for the archive name. Keep
the original pipeline for repeated slashes or backslashes.

Use printf to append ordinary dependency lines. Keep the pipeline
for colons that need escaping and for backslashes, which echo may
interpret. Use the same redirection as the dependency header so
that bash writes the header and the entries to the same file.

This leaves one sed call in the 32-file example.

For 1000 regular files of 1 KiB each, the median time to generate
the archive and dependencies fell from 4181.067 to 519.327 ms
over six runs on x86-64 Linux under WSL2.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
 scripts/gen_initramfs.sh | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/scripts/gen_initramfs.sh b/scripts/gen_initramfs.sh
index 9c6168a9338d44ac16ed9c920f8bfa3536f60d64..4009f6b5be9d5f02a69cba167ecb369ecfae37d5 100755
--- a/scripts/gen_initramfs.sh
+++ b/scripts/gen_initramfs.sh
@@ -78,7 +78,15 @@ list_parse() {
 	if [ -z "$dep_list" -o -L "$1" ]; then
 		return
 	fi
-	echo "$1" | sed 's/:/\\:/g; s/$/ \\/' >> $dep_list
+	# Keep echo's escape handling for paths containing backslashes.
+	case "$1" in
+	*:*|*\\*)
+		echo "$1" | sed 's/:/\\:/g; s/$/ \\/' >> $dep_list
+		;;
+	*)
+		printf '%s \\\n' "$1" >> $dep_list
+		;;
+	esac
 }
 
 # for each file print a line in following format
@@ -86,9 +94,14 @@ list_parse() {
 # for links, devices etc the format differs. See gen_init_cpio for details
 parse() {
 	local location="$1"
-	local name="/${location#${srcdir}}"
-	# change '//' into '/'
-	name=$(echo "$name" | sed -e 's://*:/:g')
+	local name="${location#${srcdir}}"
+
+	# find may leave a leading slash after the normalized prefix.
+	case "$name" in
+	*\\*|*//*) name=$(echo "/$name" | sed -e 's://*:/:g') ;;
+	*) name="/${name#/}" ;;
+	esac
+
 	local mode="$2"
 	local uid="$3"
 	local gid="$4"
