Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006872;
	b=YiTvDZmoQ95R4vp1AoUo5CwHw2oa+a1GTx2tKgSrsewZMpW+fIV609YbaoycgAqYfEQW
	 PGPIxrQGNfrF5+UPffIc95FxmBVCqBbK25nzgiGcdD++35fQE3dK/8OEXuOvHWQdOOhxk
	 POPKgK4MJNyn+aI34FJ6VDhGq0PoDJlo/aVXQof4WvzU5N7XkCEQzKjc1zA9ty91K7nR3
	 NRSyZdVjoX9xZG8UeotbzwMay5yLkdVr7GnAfSIiPQpVIr6D6aie3NqvKYk7EbsfTR8qT
	 lUIS1ZkazqfJWVutyv2X52lSvRacYVFbrskvSauVijJHE66IgGfOkFO9aYIED1cLZpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=i3SaUMPeVoVPiXqAsu4C/s6w3Dql1UWfR9qAgJjx09g=;
	b=BwFgpZEtgOm/2SMI3+Sz+MVCOqQBS4x2WQxLk6WWd9+Baq+VlIEyE+hnCF2MQW2OI69H
	 BvYoup9332U7FckawuXJTC+bYNxq8NKAMascsGHEozma9brhmmZ+/cf1kxqkspmgETi9M
	 GYWrliZ+eqv23g7tRFwl7sjS+4Rs2uIuC8uv89ukD+exUCHYxq1qCdEENf6na+mEXfWaV
	 y68i821gh+H3EV3s7jQLQ9C3vPjZSSnsWouze7TrepOep8MIlWWaSwTsw1jzxGljWbTJF
	 D2ELLNR4I0evZrNWxlhUQ7es2jpFQ8ovjiRtKM58QarZmVqLw1tczaKv4lp3AiKPJMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7Gn+Y32;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F23B606A327
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 16:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F23B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7Gn+Y32
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so4086805ad.1
        for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 08:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006872; x=1797611672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3SaUMPeVoVPiXqAsu4C/s6w3Dql1UWfR9qAgJjx09g=;
        b=v7Gn+Y32ns2oNV2vCQYlKeN+zvC67k++lfk34HuL0w6ZPjDx+SUDnF78WpL0G/eOnU
         Bbp12ldJtBamN8U2G4/4bBLWXBJ2l0a9kqPYEp7zO/IWI2xDPjVFWbaZeRwQJGHirTig
         ccrEigHq2NfYb4sMCo7wY7xk1imJHB5oZzuIXBhQ1TKalloLnth0poOaWsEtQoQnIQyx
         3PJlyUZDon3eBUVgiAeOkmKo5CVfJlxqm4BthumHM4hzyINrU46U3xnU8xOCZuXABus0
         xQB0AHtBzwfkLiEhApHoeOMjPGoFIQYOtjRMQ987mnBGrya3oAAy5PBUPD+GvGyvcX5B
         irJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006872; x=1797611672;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3SaUMPeVoVPiXqAsu4C/s6w3Dql1UWfR9qAgJjx09g=;
        b=Dc7NEem2ZGL1Q06EtwN8w+3k8Ml96OHNzEC0XYYM7Bey5j/7oHnjcC/9jE7cMIdLUb
         Sx+Su0rRUfFMv4BapO3bNpX88wS4Jb1D6bS1aDAodp8yQQkEAh4QWQdBuvI0uvlpqAdk
         rELIsRnKehLY0SW0sZeLqwT46FuCW+rAtUnVw3wO3NCgA45/eAmAcBCQQjzGsrdW5Tf+
         BEHeTXQjiLnvBJ5PPQPocF7yPv7jwHU6FqYxPkqgrPzlkwT20xsCN8akydLMM+LxEcKv
         uZzo6iz84IB1KrdqZd9wgnswvRi1tKAzzUH1+9FGK8dU1vhrYwXGwIiyRGxbhWRNUyH6
         NQjg==
X-Gm-Message-State: AB4q+uFaRr9CtCDu0BNJKVGo9pFJbE1fHLpvvwprH6mBi3xz2xIJFXYe
	M1iu9qBGacSlpKlaIBxATV0Vk3tQBAYqkgRnhsqBlesB/zYTBDvixUohZ20KCJGxAeuZNbBp
X-Gm-Gg: AZFdTZckEVrm4NbON2l66K6xnWg9qeda44yU558pTQbAiLKlkBr8tQ3Jd8aeMmdnbRK
	bnqX9bdwFZjBRnFqqVEgj7SzasDaEuSqPEXlSX8F6nCYx/AEsOXSlLP17jELJtmJyXtONaZdgVJ
	gDKD6WB+V0ntqBPGsZ7LW++mu1XcJOzgvbP5Xe7xySITIzQ3mAq2OtIzNucrgufWRF+Qi2zITCt
	pYTbInM3/QclfKVuY8EYIac8dDY1a8YAL85m2DZxac5YMMRnh2O4Cy1XRko5yuWuugN2lYschqs
	OgTc2VnnS/yA6y+yWcHDkK7op6R2Zd6YnC/Ub7ja7WsMs3Xa9f/WKrETrcFt0neO6TSY+BJTwJ2
	RwC1/omSUdOIu6ugUgsOJZQnkeo/GpplWEFSbMkXDQOG6Vyb3iATUN8U1P0caFKl4dS0G4OpEpl
	cRGmQNI/nDdzdCKy7LrUMXUyDiBeHmVqsI0CEyisCnDcdJHRBWTHttGKYKBIdbvHJTPAlTKt8o2
	YtYrkIkkzwP3I5cXGJYLN59UWOwCEC5SNAw6833YNxdTfw0ZZPoUbgXIGzWHcHUO8TR7ea6q55V
	KGzZgdHcBzcYhSLUQnC8CvVUw0x0ndl+atkoGQ==
X-Received: by 2002:a17:902:c944:b0:2f0:429a:e3a8 with SMTP id d9443c01a7336-2f47bc65c22mr33030255ad.47.1797006871694;
        Fri, 11 Dec 2026 08:34:31 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a9524sm21613205ad.56.2026.12.11.08.34.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:34:31 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ljs@kernel.org
Subject: [PATCH] kallsyms: skip collecting symbols for standalone System.map
Date: Sat, 12 Dec 2026 00:34:14 +0800
Message-ID: <20261211163414.54241-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The final vmlinux link invokes kallsyms with --sysmap and no binary
output. After writing System.map, read_elf() still collects symbols
for compression even though the command then exits.

Collect symbols for compression only when binary output is requested.

An arm64 build and relink on kbuild-for-next produced byte-identical
System.map, vmlinux and Image files. Across 30 alternating pairs using
the same arm64 vmlinux, standalone System.map generation went from a
median of 11.14 ms to 9.58 ms, a paired median reduction of 13.5%.

Codex helped identify the redundant work, implement the change and
verify the outputs.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 scripts/kallsyms.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/scripts/kallsyms.c b/scripts/kallsyms.c
index ecb444078..4ddab9ae3 100644
--- a/scripts/kallsyms.c
+++ b/scripts/kallsyms.c
@@ -287,10 +287,11 @@ static bool file_is_empty(const char *path)
 }
 
 /*
- * Read the symbols from vmlinux, writing System.map if asked to. The first
- * link has no symbols yet: an empty file gives an empty table.
+ * Read the symbols from vmlinux, writing System.map if asked to. Build the
+ * kallsyms input table only when needed. The first link has no symbols yet:
+ * an empty file gives an empty table.
  */
-static void read_elf(const char *path, FILE *sysmap_out)
+static void read_elf(const char *path, FILE *sysmap_out, bool collect_symbols)
 {
 	struct sysmap *map;
 	size_t i;
@@ -301,6 +302,8 @@ static void read_elf(const char *path, FILE *sysmap_out)
 	map = sysmap_read(path);
 	if (sysmap_out)
 		sysmap_write(map, sysmap_out);
+	if (!collect_symbols)
+		goto out_free;
 
 	for (i = 0; i < map->nr_syms; i++) {
 		const struct sysmap_symbol *s = &map->syms[i];
@@ -310,6 +313,7 @@ static void read_elf(const char *path, FILE *sysmap_out)
 			add_table_entry(sym);
 	}
 
+out_free:
 	sysmap_free(map);
 }
 
@@ -858,7 +862,7 @@ int main(int argc, char **argv)
 	}
 
 	if (optind + 1 == argc) {
-		read_elf(in, sysmap_out);
+		read_elf(in, sysmap_out, false);
 		if (ferror(sysmap_out) || fclose(sysmap_out)) {
 			perror(sysmap);
 			exit(EXIT_FAILURE);
@@ -873,7 +877,7 @@ int main(int argc, char **argv)
 		exit(EXIT_FAILURE);
 	}
 
-	read_elf(in, sysmap_out);
+	read_elf(in, sysmap_out, true);
 	if (sysmap_out && (ferror(sysmap_out) || fclose(sysmap_out))) {
 		perror(sysmap);
 		exit(EXIT_FAILURE);

base-commit: 1fe824029e30e5192eeeee71c4259ad2d8d64b00
-- 
2.50.1 (Apple Git-155)

