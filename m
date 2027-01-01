Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832296;
	b=vi5y2QArZF1WHy5Pc1XeJOa4bjNGur3JDMAweK8MQUWTF6+5aJ53NBAr6FWW+iodBtbE
	 iqR3KcSiBiDdwoil6Ag5PjuzUz9B8WpVsx9fIBoFD9q5TIz5v0y2cgfnWORp6ge6sEqJm
	 wJSTE/L8eFRhQe+JyK244GNS+J3ifQCprutkTM8ZzQnS43g5WWjBioeQWWYu2LGq6UoDJ
	 YdNGzEtnyVeRjZUQ0Z8ef1likpmOf4TeCoPHGh06ClA5Q1vLa+byn8xzWPv+rGcuZAvqh
	 qT+tLbn4AN+qn27mNxk1ITx+n5CKNvxLIKXUm22A7AVcjgaNZ6lp0yfin8pKF+3dQ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
	b=L+VgCswQIpQ4OsmV70SeqTwxspHgc5Uaf+pUrAQgYqpHnMm+tvvgSYkh1s0DXpm/ShFV
	 Is5xCNsYTm3WX8Z3JK1taYqj1B8pzFbPkJiwffq8Lv1hB3AKbVVa/jhVD4IaI8c6uXytt
	 zByDNE8VJqlMYqlPQRiQuaIsizTbhaznv4nfvkXbfXByzh7wlnEYr+wH2F9tX+UDBgN+q
	 yHvHPJLeKCUsT6PuR0i9M8QDDd839eHZgRpXVVsuqeGBM0D72Pns44woC4COtQ9XpzdY1
	 8F/4aH7aZdlKUopk3dY6RXoYHnQkQ4hZXyVt8NFp86KUvm01Rpljw9BROWqLrG4dMtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0P5QM9t;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6CE606A68C
	for <linux-kbuild@vger.kernel.org>; Fri,  1 Jan 2027 19:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E6CE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0P5QM9t
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1095664366b.0
        for <linux-kbuild@vger.kernel.org>; Fri, 01 Jan 2027 11:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832294; x=1799437094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
        b=c0P5QM9tHD9rRIsJbZeXHTdzDx6eDXMrQRT0h+E7e7n5yv5hEaXZOu66x9TW1nv0en
         uFcwtYQ7263ukIEHJSg1ai2IEwvzHf3qrZp4qGh1NUrMOsJPphXqD1LZzEqJ8AegDgt0
         U+Iudmx69iLpSDTl+WAhPC8Lk2cL2SyWLF26w0u2USfA4EkUbtgcDlgqtZ7mRvG2g8FR
         xTz20R6uJAGHgNbdQQmUEu2LLObHgw8D0ynvn3XuVwqs98AW2p4lsrDXHcxpJLm0UFU+
         Ceb1vbWfMJ5C9dynUAztcxiFUojSQcpdZVD7+b1iAglzk5loL9uLLcen5Y+pOYXC3PTo
         vX4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832294; x=1799437094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
        b=qcVK+ubuQJnSqR0TK3Rm+W5dWWpxyw7nMh/an1hayLnAaueJiHv42SKWCx5OK32HBs
         Ww0ukuXv2qabRvMMLdUpsAbmjUJW63ybLhFSmXHe/LdLlGtALXHzMaRyHl/kUSTE16V8
         Q8D92s1vTypi91O86c1RP9+ZZ8A7Cytr8DbzvRjKpIui0sugcpEfo4HFiqCO84uMuMFQ
         Z5BeTyUgvm4ZgOZSn0aC6Y6nk1lDYQGkaRQ1KAH0AygI8TqA0Sz1lhlJs7HmuON2WX6s
         zjwTAIxiYFnyiugGlizYdYztreAEgOR+VRp66ICN8efryqzW7aHSjvOlyr5gCPlLJTsm
         cS2g==
X-Gm-Message-State: AB4q+uG03lvHKb2hnNhyQo17pJ47rfh2hH0v1U3rX8vcyI5UqWjAYoob
	BJ/H1OjtT0RIrj8S2K6A2cqWodLtMdk3dhNL8to8mgEbfAOdazFJdMuO
X-Gm-Gg: AZFdTZdSSNapo4F+Jb4lA2IqQN3nuvE9P3H7q6uT0L1HfKnqL3u9fM3MMpjBn0x4xSu
	wby6WU+2qtLOxaRr/AYewazd4iJiXtgh8bapIRL1pGqOFHGNqIA+fmfrmnnjP0mvKQWETbbkrt6
	XSAbQ4utRA6S7pLEh9pqcI4mwcHrNfdl0ZNLs+qWC3gjDK6aRWCwyW9OVr2L8SnG0sUhnVYswQx
	VDH3hBdL9h4/HsvC+xplwjgrVEZNqhIu0d2O8X6WgzLqVYSj5Xsakr5W+PcbNY+52VmobZR8n+U
	nF+iEoalVtOoI3tIPU2Lq7Z+sZZO1sKAYjxr51EBW85lsPNzM95FtnsQQABmgqK8UHKiNvv3xuU
	0qZBEm5o6griqH8IyiPUrbXdZAxcJF5DOAAGNHQlUONN5Je2aJtG6geH1bcn4+1Txs0K3yGCTOz
	sZ8bJuUUK3jPCf8TYkswGtxV3HWKczp6CHy0Er3TZeBRvTZB2O7JgMTiadcelI8jXJVvb0bqC6M
	644Q6JfS6EZIB9KPvEW9llz4r8QPg6rJGxbYKqTI/try5Eu4FlLL4k1G2vibLIrWpp7vOT0Zn7L
	7PCQSCqgLCb3XuTfBrv8XCq4cS3UZcn9KdG7XfVFbvl3vVILgSxtyq4tG6DmXYGO7UU6YIDjRtL
	1SDhFgIUJSfQgEtaiPSRFc5OP68Y=
X-Received: by 2002:a17:907:940f:b0:c58:f229:4522 with SMTP id a640c23a62f3a-c59ea81d0e7mr1996545966b.35.1798832294440;
        Fri, 01 Jan 2027 11:38:14 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm1179481266b.47.2027.01.01.11.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:38:13 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 2/2] kbuild: deb-pkg: install modules under /usr/lib/modules for usrmerge
Date: Fri,  1 Jan 2027 20:37:29 +0100
Message-ID: <20270101193729.798622-3-luciferalinux@gmail.com>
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

Modern Debian releases (Debian 13 Trixie and later, DEP17) enforce a
usrmerged filesystem layout where official linux-image and linux-headers
packages install kernel modules and build symlinks under /usr/lib/modules/
rather than the aliased /lib/modules/ path.

Update scripts/package/builddeb to install non-UML kernel modules and the
headers build symlink under /usr/lib/modules/${KERNELRELEASE}/.

Signed-off-by: Koenraad Koster <luciferalinux@gmail.com>
---
diff --git a/scripts/package/builddeb b/scripts/package/builddeb
index 5fdc9ea0d..b407da2f3 100755
--- a/scripts/package/builddeb
+++ b/scripts/package/builddeb
@@ -35,11 +35,10 @@ install_linux_image () {
 		${MAKE} -f ${srctree}/Makefile INSTALL_DTBS_PATH="${pdir}/usr/lib/linux-image-${KERNELRELEASE}" dtbs_install
 	fi
 
-	${MAKE} -f ${srctree}/Makefile INSTALL_MOD_PATH="${pdir}" INSTALL_MOD_STRIP=1 modules_install
-	rm -f "${pdir}/lib/modules/${KERNELRELEASE}/build"
-
-	# Install the kernel
+	# Install the kernel and modules (Debian 13 / Lucifera usrmerge /usr/lib/modules layout)
 	if [ "${ARCH}" = um ] ; then
+		${MAKE} -f ${srctree}/Makefile INSTALL_MOD_PATH="${pdir}" INSTALL_MOD_STRIP=1 modules_install
+		rm -f "${pdir}/lib/modules/${KERNELRELEASE}/build"
 		mkdir -p "${pdir}/usr/lib/uml/modules"
 		mv "${pdir}/lib/modules/${KERNELRELEASE}" "${pdir}/usr/lib/uml/modules/${KERNELRELEASE}"
 		mkdir -p "${pdir}/usr/bin" "${pdir}/usr/share/doc/${pname}"
@@ -47,6 +46,8 @@ install_linux_image () {
 		cp ${KCONFIG_CONFIG} "${pdir}/usr/share/doc/${pname}/config"
 		gzip "${pdir}/usr/share/doc/${pname}/config"
 	else
+		${MAKE} -f ${srctree}/Makefile INSTALL_MOD_PATH="${pdir}/usr" INSTALL_MOD_STRIP=1 modules_install
+		rm -f "${pdir}/usr/lib/modules/${KERNELRELEASE}/build"
 		mkdir -p "${pdir}/boot"
 		cp System.map "${pdir}/boot/System.map-${KERNELRELEASE}"
 		cp ${KCONFIG_CONFIG} "${pdir}/boot/config-${KERNELRELEASE}"
@@ -147,8 +148,8 @@ install_kernel_headers () {
 		"${srctree}/scripts/package/install-extmod-build" "${pdir}/usr/src/linux-headers-${version}"
 	fi
 
-	mkdir -p $pdir/lib/modules/${KERNELRELEASE}/
-	ln -s /usr/src/linux-headers-$version $pdir/lib/modules/${KERNELRELEASE}/build
+	mkdir -p $pdir/usr/lib/modules/${KERNELRELEASE}/
+	ln -s /usr/src/linux-headers-$version $pdir/usr/lib/modules/${KERNELRELEASE}/build
 }
 
 install_libc_headers () {
