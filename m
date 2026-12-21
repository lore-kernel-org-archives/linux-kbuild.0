Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888968;
	b=P580WhyFAsgGA07f62ZNxt9ASVvyeYZjWe2nuEw8Bv0QM+yZXRCYp4UxWvOpQGF05DG+
	 ZMwO7AZBhS8FCfk3hF4qHyHFGs2kBKPR0RPDsihPPHHvTr+jrfJZp+nVCI0sLu13hlFJk
	 N5VZIl2dsBP84ehg8te9K2GX/EX+lYe0KaJsp6dktnp4NYnZsFfliNHQW3EAmkeEpu3oy
	 82i0woTe13942d8MKMVWXhW9PpKToF1SGQP43i7YQq1uMOaqNg+JIBEmrmM6c4UDt8fKv
	 r67Y5axNDtKZ2rSQdlmsnks9QhihekI/TOHsFrXQEIO/+JzEYaJLTmPUkCKeUGHJ1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X9k4rrGE8czNYKhQvKdOjDv6C+143FLxHzEbUn4Qppw=;
	b=Urj+kYodSdfVVJwr24X2PWCIvQdppHWoiGFEdyunvlCK8GTeLptyfQnLL5G3C02fNxzp
	 EBWImEXg29EKT2B20NAgVWN7IJJPid6Rn8GBj6znzUC59H9IT/KjSDQSUftFFN7aVNKDZ
	 SdUt/UoovfoEU4DI8FsubaB8Ajwgzc9oLXwN4yOOjZ9PGieangdy1411bI0vFh9Y6rAxP
	 u7snYM0vQCCiNIz1uBXNaypFyEahrsSe3hznaEl6iQN0NFov33Xaxign+aW8L/LnfAboD
	 NXsI7fjsev/hkz6Jp9BssvN/N7J5jEQZWvHm3b8nOi/CmRLwKql7T5WJWTRKrQc1v7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqLOSpNh;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D50606A31A
	for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 21:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqLOSpNh
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so39830f8f.2
        for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 13:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797888967; x=1798493767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9k4rrGE8czNYKhQvKdOjDv6C+143FLxHzEbUn4Qppw=;
        b=nqLOSpNhI82gthnXUKWiJ3lLANpwJRvAy/9sXbO4uNYb9nYbVmQwsSucLf2nDFhLak
         ErdWb/rJCqzlsP3Dd998knb9VzVLkBLzdGs26gL1Y/eeL28oNQAc8wm4PDW81FjWrLXw
         KV2CSrXU3VG4Qzgn0rWpp7lsqLwoxuwsOvHAymA3TbMrGl4kzO2G4W7IcCaivNOa+wOC
         RkdRRnmvEWpYNYvkgSqhz/sYYSMXxNdboF+aoUGNarC/1Y5hKn4kSFbej0ZLJY4tm8LR
         u/X/MDUsn6kJ+oB/yUcA1hYn/3J9fBPsbrKZIu3NYCp4owk3CdwWoo4nN8gwvAjHFZ+5
         PDtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888967; x=1798493767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X9k4rrGE8czNYKhQvKdOjDv6C+143FLxHzEbUn4Qppw=;
        b=ZXIPopw2FjrexmjDiggFYztvskXg6XsGxVZnexV6WewGaZKtoBFbAxJE7BOEOl6GpM
         CIL7hjQ5V3KSHD6cImy7keAsRrArG4FJUf4focy57p5vZsfrqp2j70UJrIzCArFSl+84
         JE6RNLao/MYq1o3540Bj4cGbquzRLDff9rQ60yJx55/deiCX+Zj3N06IwXjqZfv/K/66
         idMyOJHhfLRV5mOFI68ZHJcN+gbY9a1q9pSnTvhyiYPpvp19TH6W5HKFKuCOVIZ6ao7Z
         Ihpd6Mc4nurIp4n5kEcMKXDE64YzBbGUcXqv9nTIaUN9TzudAdth37gb5JfBFLgE4tLj
         eMsQ==
X-Gm-Message-State: AB4q+uGlK83Oyi7oTexUsq6s3MnlnXlKyZURltSrYeF4JazcLNrc4wVp
	R8tjaZcapPtOaw9OVUQ6VIccnyevEI8GYJ+zkC/RTZrsedk/rcvZxB05
X-Gm-Gg: AZFdTZdDWa6jjcGHsTyMMoMXUeZapdQmEQVlzO9ErVTf0bXkuNclidTLq7scyrMnD5J
	7Iw+a9E+RVStxk8tk2erREgRpZDKAzdZROq3zdwEKqXcBWLKk9r9raIDe0rl1T02UatSuBWQq5x
	1H+3leoGqHYICzl+e73X7x1urSBVpsG5M3Cceog+RUl8bRV5E5FDfjRgNvNDTrI+A4Nl0Icfogb
	kpEdO3FPRexMEyh4g+nLF2dIqPnuoqoCEDHo/GEPT+X5dDu3vqR+lMrwMC4alaAw4hYoljV2K6Q
	+R9REv9DCUQkTZ5b+uJ/vWzqYWA81tUQACO0cZGsBMWoth8vHcTtsqwbIY//tuOFyY4uJBrWzr8
	FHkN0GDAL/2p3Yjtd/uMgM6q0VkwGh3P/zZAZh5qYG1bmVTLSJ0DwAtxpMDVqL+Fvb9LDHeFsUf
	r26e9np+gfDZNj8P9MEMYWmiXTEjg4jgYogiAyMf+Vq7x+hdRaRGxRqHGN78/WX3UqNrvPrlXvo
	1uVMTnqUDB9MZwflZI6+TZeomI5oex2ITENGfIcX+P3Pg5oOtrpeEgZJu3CtU+ni4LUksyJHQWx
	SLr3gTxLVtK3Fgmh+fBYrxKP/V68UyZ9ZoaLzLWar/k6+GCTZpG44xfVQ0ObMkLrJWza1sdb
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr1586415e9.26.1797888966647;
        Mon, 21 Dec 2026 13:36:06 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm28228565e9.0.2026.12.21.13.36.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:36:06 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org
Subject: [PATCH 2/2] kbuild: Classify initramfs entries without a subshell
Date: Mon, 21 Dec 2026 22:35:44 +0100
Message-ID: <20261221213544.783842-3-nenkov2004@gmail.com>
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

parse() uses a command substitution to get the result of filetype()
for each directory entry. Although the function only uses shell
builtins, dash starts a subshell each time.

Move the tests into parse() and assign the type directly. Continue
to check for symbolic links first and skip unknown types.

Keep the checks at the point of use. Taking the type from find
would use stale information if an entry disappeared or was replaced
with a symlink between enumeration and parsing.

With the preceding change applied, the median time to generate
the archive and dependencies for 1000 regular files of 1 KiB each
fell from 519.327 to 84.607 ms over six runs on x86-64
Linux under WSL2.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
 scripts/gen_initramfs.sh | 43 ++++++++++++++++++----------------------
 1 file changed, 19 insertions(+), 24 deletions(-)

diff --git a/scripts/gen_initramfs.sh b/scripts/gen_initramfs.sh
index 4009f6b5be9d5f02a69cba167ecb369ecfae37d5..3b69b2240bf15944dd214365da820aba33200420 100755
--- a/scripts/gen_initramfs.sh
+++ b/scripts/gen_initramfs.sh
@@ -41,28 +41,6 @@ field() {
 	shift $1 ; echo $1
 }
 
-filetype() {
-	local argv1="$1"
-
-	# symlink test must come before file test
-	if [ -L "${argv1}" ]; then
-		echo "slink"
-	elif [ -f "${argv1}" ]; then
-		echo "file"
-	elif [ -d "${argv1}" ]; then
-		echo "dir"
-	elif [ -b "${argv1}" -o -c "${argv1}" ]; then
-		echo "nod"
-	elif [ -p "${argv1}" ]; then
-		echo "pipe"
-	elif [ -S "${argv1}" ]; then
-		echo "sock"
-	else
-		echo "invalid"
-	fi
-	return 0
-}
-
 print_mtime() {
 	local my_mtime="0"
 
@@ -105,13 +83,30 @@ parse() {
 	local mode="$2"
 	local uid="$3"
 	local gid="$4"
-	local ftype=$(filetype "${location}")
+	local ftype
+
+	# symlink test must come before file test
+	if [ -L "${location}" ]; then
+		ftype=slink
+	elif [ -f "${location}" ]; then
+		ftype=file
+	elif [ -d "${location}" ]; then
+		ftype=dir
+	elif [ -b "${location}" -o -c "${location}" ]; then
+		ftype=nod
+	elif [ -p "${location}" ]; then
+		ftype=pipe
+	elif [ -S "${location}" ]; then
+		ftype=sock
+	else
+		return 0
+	fi
+
 	# remap uid/gid to 0 if necessary
 	[ "$root_uid" = "squash" ] && uid=0 || [ "$uid" -eq "$root_uid" ] && uid=0
 	[ "$root_gid" = "squash" ] && gid=0 || [ "$gid" -eq "$root_gid" ] && gid=0
 	local str="${mode} ${uid} ${gid}"
 
-	[ "${ftype}" = "invalid" ] && return 0
 	[ "${location}" = "${srcdir}" ] && return 0
 
 	case "${ftype}" in
