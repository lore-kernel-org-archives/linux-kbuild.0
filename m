Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832708;
	b=x19J4fZrm5v+vgwk5LUSJnuUcZaXFQQTZy1qr99Pm3PNjj708SwfKDJ5+aXBmS2Dcccc
	 LJ6qwUtwohUmx0BSj6gSpFmYLv0qSHjbZe058S8MJVmbNxN6N5NqHwUqtTfqpUdqGOC15
	 7yzZiNEhzr0dv2pozwik/O1Fq7MfKeiuHe9yZyG7d0D9zMb86ECyoAb1+0Vgm5rlM0wEF
	 f5qveSLI2NPpZ++lRZDAlELvLR5N8qf0DqgTrVzUSy7+8nJYwPXi0UYetf8yzTDp4rtv6
	 WK8q+ivZm71kTmiZKkCa5hL053BfaxvyZKCInVVS8PypCKViVrnsKcbTXJ+MnAyIJlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
	b=q+YkWaGUOJA0YKE7mHzyyNsLriAHmeHCCfelOMFYboG8H28DMYhgRAWEaqrPYpRn1bGt
	 2Kano6Y8bS8JzQd14rv5lRuI7r195AF5uPrpPMUkQv+nsUXeKwDXh/N/QQ8vHLH1Q9sFB
	 Q6wkwaoxsn0X6+U3s+PGe3Iwnb9A4lUdxswUIsdDo6q9f1+QYAUDtNtJHJe6qqdGOfxv2
	 KP+saZj6HYVDW6Na/av8bH88oST2KPIzdp66PT4a8shY16f5Vly8VO6HrtoJUbpSaQ/Fl
	 859jOkmaYWM4m1aJoTFoEP8safwICb4qB2A1Wz/7UX3TXRVB/+baXWKxti97rlS8Asw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+IZJSDt;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA16606A693
	for <linux-kbuild@vger.kernel.org>; Fri,  1 Jan 2027 19:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA16606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+IZJSDt
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so10599489a12.2
        for <linux-kbuild@vger.kernel.org>; Fri, 01 Jan 2027 11:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832706; x=1799437506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
        b=H+IZJSDttyKnNrFt0LD6oKvLh9y5c5ItEmhueZS9LQ/hwWrbTuF2xVtd/aGIn2eESp
         FfDvMEaGwB7ihbHt50dua1e9660PpeYv9vxMOc7WKdTtfWxfgRQ9UH7sEGjnhUT66+iD
         gCcsqFNU6hRepde4FOHGz90fbj1xzpKNE801XHvPHRm42ufqdzPbsaInC+KExNjLPYEa
         pk/tCLAhJI+94sMU1YfhpTwtx2Vx0+IWmINk1rEtqiDScLbG4pSXS4ItfdNFKiVhvYmc
         u/4gtaRQS1X+MyTHpvumKiiq8OI88ufCabDk1OOde/wtArLbGompXkAJZZZlu+0Ccobr
         MVhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832706; x=1799437506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
        b=My8gHaFROq1/1p28j0n4enxpj2EnadvVm4YdHdt745bn+H3MpFBSwaRB22RdBBSso3
         Yu5yp+dxAJwMBtvqIfaYnAyMrzNRCAiJlhWiMAJAQ6hqkS/dWXW0ZUPMeN4vrDBEVbP/
         ftZIJaxVhpdY4PksbALYd8yAhCtWfq2aamiZWtasmjbUpxbA9q4SEp6cLKjamZjNyzdf
         EzI2exXCTKVFicRUt71v33yovegal7Zmkfffxupw6uf2aX5yaoPcUHCDr8JCV0Zu5ARB
         /0i+wtNh6G8kPI0H6i9nFY5VX0j/ZoBl0/iT4v2VIm5X9CV54TkA8D/Hn19MDx90WC1d
         FWLw==
X-Gm-Message-State: AB4q+uFWakftHaXVcdq6icFuGSlJVaQZyw4GNZu3566WQpff/NPgu62y
	ucl0OQq2Xot/D6EAe+zhizYNskOp6lE2EAg6vyy6icqtY+oDbX0mcDxQ
X-Gm-Gg: AZFdTZdxr2SofDus0jnIQO7RTWKMQTPqBCheKwp8KJ++B2Uu7gHZLEHyNtm9JpxLylZ
	A0Ffj3CJX9IPhkVzaHwjLUNdjC+PVvNcKvudJ1+S3vNNWCr3HEIN885xZWzZRJuEp2uBJ2yEWp/
	m707fS9VKsrsgVGSKA/g9rBW+XtkvWqc6D2eF8sdd+J38Ctg8n1jjjWetQvUqbFqPz2H3IaS2ml
	N8yZwWZDxVR3F6WLUlmsFKuXuaJBdbrUxDnYAV+j+EaLFxTAQZAK0YVTPgBDw5KkqICKa7TBcOc
	8qtcH3XxldR1Wzfw3EwJlqqYLtEYnxnMrT3jPO/j9rmnLoNIudvwQvIns2yzUsEM0/QICdfs566
	rs3+SUwQphoQ+pJ5lMC3jqaWNFPlBOgM2LVOMdbtbRyPGX3cIptPkF473xtRSJsd7r/dCBY7kxc
	V9+9tLL8DhYbhm8gMppzGCNb7NDVOZHSAhREdETcwpfHZk5+uN6zgvQoLVRZ237/w8OaEqbTepN
	svv6FzZsEDOOY+cce7Sc5XXPp12XoIf02wrwvui6qDXoVaiCw36lM3S1TufUNzHgC6ru9EoW2F4
	oLny5iWFsGljNYtTi0en4sXYT5QfAIhyMF7HoPMYnp3JbR7ZuHxMS1zOZzHlvHj5b+dFtfNogfc
	j90oFxKudO45cUmpw8rEBvlCpeTk=
X-Received: by 2002:a05:6402:2489:b0:6d1:d898:7e15 with SMTP id 4fb4d7f45d1cf-6d300088d47mr16952350a12.40.1798832706384;
        Fri, 01 Jan 2027 11:45:06 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm9883885a12.12.2027.01.01.11.45.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:45:04 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 1/2] kbuild: deb-pkg: allow overriding Homepage and changelog message
Date: Fri,  1 Jan 2027 20:44:28 +0100
Message-ID: <20270101194429.798828-2-luciferalinux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101194429.798828-1-luciferalinux@gmail.com>
References: <20270101194429.798828-1-luciferalinux@gmail.com>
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
