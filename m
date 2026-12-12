Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088910;
	b=TTr/WCpXM6mm+nXZChQKR+ngEqTA/UN/42mVv+pu8wB7+iIVr+CtK4q3NCd7jDXVz6pc
	 vu2ntP58F4v5p/cUHVF1NypR/B3D3jaiCMPs/i0ZBgSMyFoMP5mVad4Mfxj6NCLWEK2Ha
	 x/W00us9erts4a2zxL9znYSWqTXSge1tIUvcqTjinqbX+4BL9gJT/IVuHYF+7Jeh5TV0c
	 lHAR7idMZKcVWEPi7AKQCp3O8DXbtJezX0xa/AtL+o/2XYVmgsfwX4x04x08cLYIMkS+b
	 OehTDfIERWf1ujE3pcRXw6UVBCVsB05B3ZZpbLMV8xoVwvYC5guO9SpvYkH2eD99njQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=04q3MV/yGPcJIWKXj7GmnL6WGBaqfz6UQUtDhzwXe84=;
	b=zv9nAns6iIgKxtRUmuh8H8YPyko7UQmbF3Mfd4lQhK0VBO7aKJdZI7PBOnsk5LK4B+sS
	 wiG3RWywmMZQ1HcGNgfMSlNRvVVlPgCamGrL9ttTOqd94fFn1iPauzn27Oz7Shr4Ut1YS
	 2fPDaP/b7rWc6zBss+1NFbDsU2htLNb9dxZPXz8+PsUqVIUN7oLUcmQU7J0rg8PkQARxR
	 AN6SRLq75gH/iv9uYUmf7cVOzZ94RKMeRQT0Y+7GRu9OXjzYFi9YeB/87neRrHjyCV2MH
	 7prSf6jseViNQdvqMzuoA+Ec+xVdRkYnK/UQNtqKy1jwyyVwfaY4LwhNHuCWj4t6qEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbNiMGjf;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33740606A31A
	for <linux-kbuild@vger.kernel.org>; Sat, 12 Dec 2026 15:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33740606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbNiMGjf
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so659652a12.1
        for <linux-kbuild@vger.kernel.org>; Sat, 12 Dec 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088909; x=1797693709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=04q3MV/yGPcJIWKXj7GmnL6WGBaqfz6UQUtDhzwXe84=;
        b=PbNiMGjfbbINyN6YNPVKdJH4A80jTDoeoi896dqftu3lRWMNHr9Szc0F2NiH0TebMp
         IYMb/U9MS/9GXuxNhq6UX/81hm2iVq3YDziUkwRNyuwJG5m4NL/L3FRh6Hv13o/hCdCH
         TExcbzXvrq4loQZ0yc5qB0calQg7wq69A9hgHtItWlGVv4++tchZNLYaJ8XB6B3aZ2ax
         yjieTSyh5ycijF92DBBX+xx9xI4yGToZxHCPKti0pOY/pb7zcztGZWJLsVI2JPpztZkE
         bXZUbRT4wfqp88ZUjK+LXzcotQ1v4ykLEg01B55bm57XrSNRyIxRpjHztAyjfrcmenSg
         bgYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088909; x=1797693709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04q3MV/yGPcJIWKXj7GmnL6WGBaqfz6UQUtDhzwXe84=;
        b=1B5nzm4XyvGQsVPGkB7F4h7/SxA06FqkKKwKD5/uHDwvuFX/+i1x7VVkyyxGghqfw0
         D7nGhFAtJChAn409LG+Mym7TeMBV1iuJFNe/7FKUECevPagGHeW0LCEsIKcZK5xE9vsQ
         LIVeb35rxgTu1EyHcD90Wf7PmE/O+BAF86X8KLmVmoan82Ilc3UKgo5XAQ7+YC2qzw21
         RYRUfl7pB0M6Jyih5YQOkeBGUty9RoaV1GCNNP1Qhx1JMbiqyrPcP2esXG1agcVaGSHC
         ZoV4HLKOVmtJiQNsPfOyGo9Jj7CjcWMCb1wIwjSCsDgiIRgwwu4D50JR5mHgyFiwA32C
         lE+A==
X-Gm-Message-State: AB4q+uGIVhuSMXrKnH5HfzALTVDHmoHwyWccGvBxGzGz6FRvOAZ9Ntwy
	hOz0DPfJtpZZIqYwnDICXVCAQeSt8d0oPlpENU7wEfN/hcfoo8Z7sWEssC4wrrCz7jTlXg==
X-Gm-Gg: AZFdTZcJwseDLVbRP2bVMQWtjhnQJR9INPJUK67jAZBgf9X/QqiFrH64k8pjJZAVzTZ
	pTEKaH880akASNR45QCDGMymhzhtLOs6/+AyS7tFrqNivE+XA9I1KMI+CMyhd9vzwpZXocEt7V2
	ORdmYXIXa2+cBudGpDassqCA5LdzP447qHcWWJ3ApFFvvswFke8cQjcxfrzlmON0j1en5Am07pk
	MYagDp/J7jIjQiptvZDOriib+VWNYGtTVj0eeDvIWyxQEFsyT1oBb4Ob2XjjSQagc09hn9KXt97
	bsU+CNkRj/zqM4rSdTo0wo6ay87+4lexdXpShfIYvP6Pp3uK4Awi2legJWJCOaNGbD+ZQH0nyZl
	x14zYurr9sRJEOVKdmY+b08n/GxD7YjAlUMRWzKnUO/CnH4QuMx4qS89hiDvyEq9djoDtZvgFJN
	BwYWSqAGO1dN5ACRfKXIwG7CCXqxVZtyzuQhHW808hELR4ue8ZeNyIE6SCFfJPxssJ4peZ/A0Cb
	fFKI4zI3d99Y9CONxxNds5REjoOVGnrtWkRrH395qw5nsawBav9aY9ppj6Z9cvHf5uP8iHilvcW
	QPGUYNpOh7maOHUy1F7n49jrK8ZW0uYB70wquA==
X-Received: by 2002:a05:6a00:330f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e97e7926admr1542275b3a.0.1797088909451;
        Sat, 12 Dec 2026 07:21:49 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451737e0sm368323b3a.33.2026.12.12.07.21.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 07:21:48 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kallsyms: sort only symbols that share an address
Date: Sat, 12 Dec 2026 23:21:36 +0800
Message-ID: <20261212152136.75961-1-enjoyyourlife615@gmail.com>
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

sysmap_read() already sorts ELF symbols by address and name.
Collecting symbols and pruning the table preserve that order, so
sorting the entire table again repeats the address comparisons.

Sort each group of symbols with the same address instead. Keep the
existing weak symbol, linker-provided symbol, leading underscore and
input order tie breakers within each group.

On an arm64 vmlinux in an Alpine Linux container, qsort comparator
calls fell from 32,361 to 299. Across 40 paired runs, the median CPU
time of the second sort, including the scan for equal addresses, fell
from 234 us to 36 us (368 us to 71 us with --all-symbols). The 60-pair
measurements of the whole kallsyms invocation showed no clear change
in wall time.

An arm64 Image build and relink produced byte-identical System.map,
vmlinux and Image. The host tool also produced identical output on
the same vmlinux, an ELF with symbol aliases, and an empty input,
including map-only, binary output and combined output modes.

Codex assisted in identifying the redundant sort, producing the
change, and writing and running the comparison tests.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 scripts/kallsyms.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/scripts/kallsyms.c b/scripts/kallsyms.c
index ecb444078..bcb97c09a 100644
--- a/scripts/kallsyms.c
+++ b/scripts/kallsyms.c
@@ -789,12 +789,6 @@ static int compare_symbols(const void *a, const void *b)
 	const struct sym_entry *sb = *(const struct sym_entry **)b;
 	int wa, wb;
 
-	/* sort by address first */
-	if (sa->addr > sb->addr)
-		return 1;
-	if (sa->addr < sb->addr)
-		return -1;
-
 	/* sort by "weakness" type */
 	wa = (sa->sym[0] == 'w') || (sa->sym[0] == 'W');
 	wb = (sb->sym[0] == 'w') || (sb->sym[0] == 'W');
@@ -819,7 +813,18 @@ static int compare_symbols(const void *a, const void *b)
 
 static void sort_symbols(void)
 {
-	qsort(table, table_cnt, sizeof(table[0]), compare_symbols);
+	unsigned int start, end;
+
+	/* sysmap_read() supplies symbols in address order. Sort aliases. */
+	for (start = 0; start < table_cnt; start = end) {
+		end = start + 1;
+		while (end < table_cnt && table[end]->addr == table[start]->addr)
+			end++;
+
+		if (end - start > 1)
+			qsort(table + start, end - start, sizeof(table[0]),
+			      compare_symbols);
+	}
 }
 
 int main(int argc, char **argv)

base-commit: 1fe824029e30e5192eeeee71c4259ad2d8d64b00
-- 
2.50.1 (Apple Git-155)

