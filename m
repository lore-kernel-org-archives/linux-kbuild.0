Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427884;
	b=lXjZ0BvPE68DwUgzB8Z3+8PldedEwRQculufoVVbrB2so5VNPe0picxX5B5qU+v/1bIZ
	 WAw8++N3KFQH+ehbv5XBR33x5skcunpHHzJX20rkSA0PP5L8YviInMcZANyYufF8jvU2c
	 8Mu8Fp/145JAAMv3KewYVKQh+PkKIyK0nxFqS9q0GqXIgv+eM+QkMsr4xegIGGj4pjmT1
	 XzbHS8jxv0I/cs8kAqPlXeRuE09Z/17ITbg9LgCuPUUuJzfZOf7uDO7py5mh64Ts1jfMx
	 1+rNVsI3rfdNAV13+eAQouUiDbZrXk1X1tu2v03t1Wip3IjWm0bwipE3A1Ibk9PFbqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427884;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=X9GVI8pjdVhtrp6yPqkFNa/4BRY78XbVzU86vP+EWJA=;
	b=a6RnNjeIzoPAQaHWHqdDdO8k76+oAbXvtLadXIWzc7OCxsN9r22gDSXo5tyBmLAoZ0AP
	 +4Ph+eU6GzBrRvDbVAwYdq0gVhoSSwHsElTyD6BhudHIn1Hch80qicP2wovq7aobKC4Ab
	 skxz6jzj3TQ299B5eaIc3QfK6B48JiEp/LDvACP/3YwCZJaL41yoQeC42pCIrp3QeM4fc
	 GAkIt6XfQ3JxxuIcyUVvqLLUjwtOuVVqfd5+wgHF1yKjL7wySSMincJ/Fzqm+Ccy+9c5j
	 NGqjNapevrToJWo0JLX61lj5TLvfobWubTbWqfIm7Eh+7RmoqPPUNeEfboqc8zUX5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PpV1lI7a;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA70606A33A
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 13:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA70606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PpV1lI7a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797427881;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=X9GVI8pjdVhtrp6yPqkFNa/4BRY78XbVzU86vP+EWJA=;
	b=PpV1lI7aZrShz/oQpmrlAlaFHZP8B9bcaKtrJ66ZSXltxtCOOeYLw9YKI6Wx+73VrOs1Bx
	pePKHpcj1sNlmixzSOI+m/U+Ip5QyeUPwfAiBrN1SaOn2PuA0OuJi48r8tGebu42Hn0e1r
	ZTSVbvGcRpdJj867J/Zv4VZfdmjwld4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-400-zZ0t4AaYOx-HGAqqVhwUZA-1; Wed,
 16 Dec 2026 13:31:16 +0000
X-MC-Unique: zZ0t4AaYOx-HGAqqVhwUZA-1
X-Mimecast-MFC-AGG-ID: zZ0t4AaYOx-HGAqqVhwUZA_1797427875
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 85589195609F;
	Wed, 16 Dec 2026 13:31:15 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9FE081956086;
	Wed, 16 Dec 2026 13:31:13 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: Masahiro Yamada <masahiroy@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Gabriele Monaco <gmonaco@redhat.com>
Subject: [PATCH] kbuild: fix bash-completion for make on newer versions
Date: Wed, 16 Dec 2026 14:30:54 +0100
Message-ID: <20261216133055.294981-1-gmonaco@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Newer versions of bash-completion, like the one shipping on Fedora 45,
moved some core completion scripts, including make's from the completion
to the completion-core folder. As a result, the make completion script
breaks on these systems.

Add the $dir/bash-completion/completions-core to the searched dirs.

Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
---
 scripts/bash-completion/make | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/bash-completion/make b/scripts/bash-completion/make
index 42e8dcead25a..0dcc6991a7ac 100644
--- a/scripts/bash-completion/make
+++ b/scripts/bash-completion/make
@@ -10,6 +10,7 @@ __kbuild_load_default_make_completion()
 
 	for dir in ${XDG_DATA_DIRS:-/usr/local/share:/usr/share}; do
 	        dirs+=("$dir"/bash-completion/completions)
+	        dirs+=("$dir"/bash-completion/completions-core)
 	done
 	IFS=$ifs
 

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.56.1

