Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302242;
	b=ynZUc1T62e+YUH8VjQiR1kS8iOIEC6tXrVX5FZrosfQnIYDKls+B53YYySzX6PXBxcCQ
	 DvRNVdK8Q1lswGXwAJRYlazS5s4AbSn9SqL0J86Sbd2o1CPLAlRFqFBsyStnfOLIPr+DQ
	 UXfVaRJHHbYrs9FZAJWRyMBJCiWCtQWJLoqLP9M/EJ3czjK1K18qd1tnMPkmThgS8SIbK
	 9jVLDbqONpI0iWWKAf19VS2jYcqV/Z3DRAufu1OK/gJL0AAHqcVoIqv0FnV0jkE0EYcUA
	 rXsIfDbsCK4fjT9oMP95Q8eM3XktC8diCVn9glBuPahsa5R0KhBq8GKBeIoqOG6AFzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZeF6Y/3NLIAJmLIryG7QO7wgkeWIExQGvp9r8OTO2AY=;
	b=3lbzzuY1+lbqFs0S1bvgCIZ80lgqRKfg9ebUUtM07fCw7G2KFKd6lVnNWZYFNuGvrlW+
	 R5I8eZmfOeWek4awKO3y20WHZlKAShilHqmve0CItp2aCn+xcug1NA4Ge7CrQdQSV+LWp
	 bu4J0KBDQQ791nTyjYFZV64hFwf01dpWgQ8RQ78APo+UhimwCopTNEDhFrFzRMgdjussg
	 uGFFOw7Z525guMkw1ikXFS1tXdHlMx7yCwN7b+rIowPlPaopQ2ZrdDBsk4kRfHp8Vj1FD
	 w4kv0NYtk4LkV1w08iUPFNpmKaf06sLUIIlz/cdMp7Gt53UuOh0G0/Kd4nIxcIDNz/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkjgeATW;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386EE606A329
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 02:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386EE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkjgeATW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc28257948so2532615e9.3
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 18:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302240; x=1797907040; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZeF6Y/3NLIAJmLIryG7QO7wgkeWIExQGvp9r8OTO2AY=;
        b=FkjgeATWFTPJyYdJcekvKX2kS07ow1/onhdXlY5XGg3yVRz7zf9ZWvcQFABeS6EAyU
         X75/bvFB+FvH8/TrvFqLbn1ch3n5ogEu3m09quXQyR9bk+6Cy4oxu34H2o6nIYrBISW3
         +AAlCTkyou34Lc6DHsDbI7z++rSNauKvTC1ADwBNSyyU9W5hAuD25FdipB2IdszhqQQN
         2dCgkqZeZCwztFBop2oAJ49S+WV85rVDsUlrr1cT4+Rwnq6eU+PqGWvTw629z9ILrTKU
         MNglXrbIeGfd6hBlRVxITA6YXuA1AMYEk47JgRdpkiwpgczRwuB8Rf2+TlZVun8izBQx
         ZxAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302240; x=1797907040;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZeF6Y/3NLIAJmLIryG7QO7wgkeWIExQGvp9r8OTO2AY=;
        b=y0n0CO5hyQ0OUGfe8Rc41CMWrvto3djLvvbJ2Z0gtks9ecHsw/TKPYjrFuugsEiCRU
         MEaDjrfm3Tc5QDwfBmQzTvgoKDmnRw4cf5SxgXD4wJP7RwIXXk9ObqzPQvHgvfKOeW07
         2Iw27xA5Puw216QONExcMNYqG+WAmDhWbIa350XdJnd2xmqphJpgT9d1HKJoGa/1cLdo
         HYGAqsuccGqtu4I+FkFcuU/UieLfMUAAnSy9F6LSPJcyk8ZoLpbSsUo1VppsnGKjVbX3
         KI1s5gSHxrRV3uAadqDRiKvqPTaJIy8DeyB5fV+4DNrf8ifBFbObpQYpbFo7ruwAAAUJ
         PyqA==
X-Forwarded-Encrypted: i=1; AL+hErGF1C+VaMPEYI+hrfIpdIyPeqbGoGZJbNVGJUOXyn61M8Gw8/UKlSiasIpFSiPt3vUdOPy1sFtVkNyLR58=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ydFiKb6zYrFQXk7fIX+Un+ecdeENvWB+YOKk1q5HlZp6etUnS
	gb6M5E0nbReBvGtIE75uWDcWGU7B+cLZlWvcYrWAMp/N8Kpt3fCKevfW
X-Gm-Gg: AZFdTZdj22K4Disuq3/zSErNVscemyJ0mpDgTdcF5b7UXyv2DYeh9EjYc4Xy5mQHmBk
	HeU8MZ7zXCS78ZW8qMoseZG5a+aicWqHJHDMUCk2T0c/WwDW7K64GrvzCEHYnpSqbzviZU77R+E
	bPy1YSRYcsi9pw8K4il3TUcbD2Xlx8jzV0GD4Pbce1+46Zh44k3ZyLGUf8QEly/a2NjKJ4dhp4o
	bkrhz5wJ7mOH8LxHgnJIfSmIgeUwo/LMzHoC90FedPJC33r+/FUdyeV/ggWivn885SwJzUuUveL
	oBPVnBRg4Gh0Mc/CnmV7AdfbeCykEJurPfAwuoYGkMqb1kNPW6L6oYChbmnDAVkHUWDmwBLLA9E
	SCwVz6HKxc0bMBFGE1o3pXnUGWBVFFhmwhNrpL2FC+XZ1kI8thZMgDovBUOq+4pGkSe1rEwvDww
	P2Vx6rg+XvsPv/Fvs5PuME36ZBYLaivtTGo7z2gpKG0OjvzMaxzgqqmXEptiS4QqYMwo8iOzLvk
	P8jX1eVN1ufeb3lp7VEAvna6v2xrFWJgDj/4v9FWQt8mVNkeMERPsDhD26v8e4iBnNSTPSNXWtv
	HKxxLykmjgVSzLNzyO4S2/rb12QdsQ9yym/vd4/nDTXHIMdM6a8KPq+l7XHuoeRm12HVPN13nMf
	fJNUP7fNpojhB0IhcJD1g2FZJMeIDoVEE3soycQ==
X-Received: by 2002:a05:600d:11:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bd8c2f12f0mr6977655e9.19.1797302240578;
        Mon, 14 Dec 2026 18:37:20 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:20 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Date: Tue, 15 Dec 2026 02:37:14 +0000
Subject: [PATCH v2 3/3] kconfig: replace XOR with addition for
 expr_lookup() key generation
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-hashtable-fix-v2-3-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
In-Reply-To: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1562; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=/0iBYYRKWdAW/C0TFWkmbmLtNvx41qUSdUD3+CT69l0=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy+/cUfWRfmTo/uP7/4hC+0tV94I3eqfIXlLk9PT96
 1F5KSO1o5SFQYyLQVZMkeXXKsvU3689xAVrfJ1h5rAygQxh4OIUgImoRDD8Mwp1Ll9ib7+PU3i6
 aNn3FYnrS/7rLWfe1bBnbhHvJWnRTwz/Q07qNf3es4UzW3u/zrHfytOX2WhfSLcyCLD7rp6m5m7
 OAgA=
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

As Linus noted when reporting the 'make oldconfig' performance issue [1],
XOR of the hash_ptr() values will clear the shared bits, increasing hash
table collisions when l == r. In Kconfig, this happens when two sides of
an expression are equal, for example 'range 1 1' in fs/erofs/Kconfig.

Replace the XOR usage with addition, as Linus suggested.

With this change, the longest bucket chain is shortened from an average of
35 entries to 24.
The number of occupied buckets has a negligible change: from an average of
16,381.87 to 16,382.31, which may just be noise.
Benchmarks used across 100 runs of 'make oldconfig' on x86-64.

Link: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/ [1]
Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/kconfig/expr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
index 26b0a64b5cb5..91b4046caa76 100644
--- a/scripts/kconfig/expr.c
+++ b/scripts/kconfig/expr.c
@@ -35,7 +35,7 @@ static struct expr *expr_lookup(enum expr_type type, void *l, void *r)
 	struct expr *e;
 	int hash;
 
-	hash = hash_32((unsigned int)type ^ hash_ptr(l) ^ hash_ptr(r));
+	hash = hash_32((unsigned int)type + hash_ptr(l) + hash_ptr(r));
 
 	hash_for_each_possible(expr_hashtable, e, node, hash) {
 		if (e->type == type && e->left._initdata == l &&

-- 
2.56.1

