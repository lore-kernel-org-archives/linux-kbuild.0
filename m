Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406949;
	b=wCY5lO12lu0Cx2AKe77R3zcXw3GOw3hOgx9tnOZn0Xsd1x4za5PCQNHirC4sTd5Jgk+u
	 M1UGZeOg/HtNf/G4iYs8Kh5JezyJrmXWxNInA1Fm4zNuCoTUZUE/UXgSuXd47+Aucwb+O
	 8XnLV6PlDtejf4em8P1vj7279n7PjPM5csX9sHqdHYkJvwNK1wPx5djkuS4RWSEFw1EZL
	 eLRuXZ0feCmcJNETuR0CdZi+4P/bkWIwEH5iDfEdIawiDXcjOgDRkhgXhM/0ljVmAt7aX
	 hXrxaZuET4ViDdKFST/Ryea3/YkQBW0w7OmwalULjNSPRpLYu5++iJ/aaASLmowj/Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8f06wSK3nkEaKBwAV7es5NfFXIHcBKzUkQCZ3eqcGaw=;
	b=WlxzvpIUXju5crQ6o4VskflpHvOjx8MUOmRcH8J2FkSmV00uPSzKKqMuimLnEP4Pfx2q
	 qMML+TuRj0gA6QWaRmOXsPIH0YowzdRzLQUmJJWDw6ycffyslkFiY5L/aECrq7Sfo/q7W
	 AGBmQbqZl/GcW3c2n40W3OeMmvZ1V7+NePCgjTv0AoJx0+lBbElTV4M2j2A93JNNmkN1j
	 D/pZ96CWEqCVOh+RkGzXOqsmhTl0UmceXG14g6CM0k71etw8TFa+Rs3SvQo7zFgxC1+8g
	 5BU8selE4+c2CmuoODRrBr9onT0JlAoc03z+5c7+ApY7+EQJE30XM8hKxNFfdGNHuKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+j5Hhcq;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3234606A31F
	for <linux-kbuild@vger.kernel.org>; Sun, 27 Dec 2026 21:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3234606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+j5Hhcq
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2677857f8f.0
        for <linux-kbuild@vger.kernel.org>; Sun, 27 Dec 2026 13:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798406947; x=1799011747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8f06wSK3nkEaKBwAV7es5NfFXIHcBKzUkQCZ3eqcGaw=;
        b=u+j5HhcqknlhL1NThfTxz2Gpy2sBaKyCkrUFIy7Pb5chDwdWW+oSJFy5FX1SzQJG15
         9BedRkZvm84USIvN9ynUvLc1WBensrcCAcIq8F2pA1aUeePEZx6mOMLlUnhLz4g22ch8
         KSsICtMFDyANzIfFpjPhGlhXA87noWNtZap9gm2GKsfS6KWEpxKmDejSs0vWA3fZ9Gt5
         wSokczP3QEXPkyg3Um5YyeKtXUliTAghnEmIGVf48raabhSVtVDiRPqjUTKXYjmwiqKt
         mY1huQ5Z993yQGcJRhfzmRmMsxwc8foNib4LNy3n/sDWus0D2w0vrB/MflRjl4KAa309
         CWdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798406947; x=1799011747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8f06wSK3nkEaKBwAV7es5NfFXIHcBKzUkQCZ3eqcGaw=;
        b=knGgNZSytz+e4Ugdxdw34qJhbQIO8VvnO/WgRNG8YghbSqA5D/uH9AihGQ5vkT7Um0
         wJn0OppIWgiRzNKUR/stQqcATtvhGrsf7wvzyYR/Ph41nbNC+GHU+O7M0unwVwKjAq61
         eajMmex0826A4ZLx0dtlohZNaRv6WLBEtm/ZRVI8XBSR5RFeuq7b4Qwew5GvHN4xpfbv
         drXdoAx9VLGYKxQsWsL/galrb5B/NMULGp9cY9Xb3/75kHz6oR9BvIh8oVyZ96zyvzoE
         8l5IzQ9AqhaRwrFyCydNamwSfJP/pe+DS7C1qCFUk6ye9p1OMHpCZcXUUPrwymgxXr64
         jp4w==
X-Gm-Message-State: AB4q+uEFWVETxyJbFHeUNbFWBpC5cGmp37BIzcOjTOjGqiPyT4lSviFt
	0MQgSsEq0XErvIXzBMeiY7NH7MF1zQUIyN9b4UznE1UdD+2t44IKFiAj0jFG2XqaK48nVQ==
X-Gm-Gg: AZFdTZeoMP3scoGdzFwwvvQ54Jj8HLYpv6MADDCeUZLqkGc4T72UX93Px9FiE4B/7X3
	cbXoKMRsh3tCyUACt3qmzlZkySily5YEJT0ps4PRk+Z2fOpnNTu705Js/z7GOHcU+7XaBaFg+Uv
	WHUMnvAihEEhcvVl1U9sSmijwQ1CoaGqiG326C3ceKwurFZgTEeBGFLTJfyo/YFPt132SxgGbJa
	dJO2LqrvFLRhHgA5iNePMB84KKUCwCF1S2CN6MDdR+s8NdZkyZow470HGeI6VhMjNAph+zaOLZm
	IYQbEr4tcjVLD5GxlO/ZpB3N71rd8mpJ/55r27t8WEZC03oMEpxoBMolz3dylNPyqUEfUWH2wUn
	pg3P4QueqBKf3VNSBBwGkjRkTe7iZAbq8WxWiBFb8koSLYb22gCFG/RSGEsCwFeJyOArZ+9PTDc
	8Ea2uT9gcYkj1UcayYRMrN03BkxcQs/plXztlhMBm9FlSADaYpfhWOXOnvPRumskqNSrMI8mkP3
	mLNpl+hCW69pkg6i0ITk40dqCe1imr2Ez2990k44otCANq7s9VtfA4FugciDZWkS+06BNJai3gC
	HAXrma9slrdLU8Lyc/7Te+MES58jx2VUM+FoB1zEEo7fJLWOARtYOJqSRWzrbw==
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr290685855e9.22.1798406946986;
        Sun, 27 Dec 2026 13:29:06 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:98b5:bca1:765b:36e2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm551779845e9.12.2026.12.27.13.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:29:06 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: linux-kbuild@vger.kernel.org
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Nicolas Schier <n.schier@fritz.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH v2] kbuild: honor DEPMOD=true before checking System.map
Date: Sun, 27 Dec 2026 22:27:29 +0100
Message-ID: <20261227212729.837038-1-ooonea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CACmoRBa4ZR_nuHPEiRNhfziAY1dVx7kmP7rQBkjV54N4pz+Enw@mail.gmail.com>
References: <CACmoRBa4ZR_nuHPEiRNhfziAY1dVx7kmP7rQBkjV54N4pz+Enw@mail.gmail.com>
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

The RPM packaging uses DEPMOD=true to skip module indexing. When the
build tree has no System.map, the wrapper warns about the missing file
before it reaches that no-op.

Return early for the explicit no-op, after checking the argument count.
Leave the missing-map warning and the regular depmod invocation intact.

OpenAI Codex (GPT-6) assisted with the original change, regeneration of
the diff and validation against the current tree.

Reviewed-by: Nicolas Schier <n.schier@fritz.com>
Signed-off-by: Giuseppe Piscitelli <ooonea@gmail.com>
---
 scripts/depmod.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/scripts/depmod.sh b/scripts/depmod.sh
index 3c34fecac..755011762 100755
--- a/scripts/depmod.sh
+++ b/scripts/depmod.sh
@@ -12,6 +12,10 @@ KERNELRELEASE=$1
 
 : ${DEPMOD:=depmod}
 
+if test "$DEPMOD" = true; then
+	exit 0
+fi
+
 if ! test -r "${objtree}/System.map" ; then
 	echo "Warning: modules_install: missing 'System.map' file. Skipping depmod." >&2
 	exit 0
-- 
2.53.0

