Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136413;
	b=yAcqr7lSV86vuihTjtdQte7jB+SQRdEeWmEfQynuFArxYHJkkUsZBSjjbJbeXuKyM0LQ
	 flsu0YuHkO1mF8ZcA5ozoxOuF8ib34LCTTqXKJHCvGgXlmPrWvlcdlk0oXrLLe2shlFiO
	 9a7IGxHM4BMdsnjzqbR3QykFQcWHvqd72avL415/bCgRfplxQDe/rMBugAIe79cfaO9lp
	 1o3RZ2UIeEMHAlAXS4Y12+EcPl7GyVrmZ/Wh26cOTQyq7r+l8XJGV65RGp8/FqKUPs0Lq
	 Pc213RU5bm9oj2rh7ZgVy2D/C7YqHz6Frn6nmCFqOcL0UrYOYBbVxfB7OCZY09iQCsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YpUuWGZTJQTDoaudzwiN0X7LUJ5ofDudbQ3opk1V8Rc=;
	b=4yg4g3MmG/skK7PltJIuJrOk8ZqnGs9/+0DydvYbMvN2rwND3K35Qxuk/lRuctwIUUsA
	 oKTTCCjYlNCrfWO8ZdcH4g/t1hYni60oHM+9ef6LE8eq2G5ZglbIR9MHX99ozRNb75kTi
	 PMmOWXyoCVmB/0MBS/YmZUwn6O47n43I98R7Nlo3JoKvRffmGSc0iKZeqtN4XRlFF7KVQ
	 7Q8VdvecLKezRIipFT6pt7cxDfvMmKotyU9GCysMBuMWBMS93q3MKGpuXcvf2nAigHanv
	 TBPL1zNcif97uscx/ufT9yQqAhrKHMTNXVSoHq0GATMpxgUDnCfLSnCksghskA0z6YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFm9pChR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55666606A31A
	for <linux-next@vger.kernel.org>; Tue,  1 Dec 2026 14:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFm9pChR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D0F1F00897;
	Tue,  1 Dec 2026 14:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136412;
	bh=YpUuWGZTJQTDoaudzwiN0X7LUJ5ofDudbQ3opk1V8Rc=;
	h=From:To:Cc:Subject:Date;
	b=nFm9pChRBIRUzTxbbNyOAoZY3yGrrdOIW8/CC4ZFcLC7Xn2m0IalKAKyw6AkPyXak
	 jsTaonZ8VshOykh3pevqZZVauVnv9tjZ5rqWgJPDhg6SG9KJiedTPxH2QiMB9/WNT4
	 P43PgE5DIKSCYs1Xdt/50GZYKFVj4JJZm3P13KcgiBgKTCVi3xdoWIT0R2qWgsw4QV
	 +Vb2yfZqNgKOIIqSAXNvWBchVA1osH55tjf1zMzLujegeT7qRCLebje3MtCcICMNC1
	 bN3bAMJVFm1ECnQGE+jfPndsy35mn651r27OgoUM6vizdM2TT647vfdfsYaBW4Ozrt
	 1omUgbyBmmW/g==
From: Mark Brown <broonie@kernel.org>
To: Breno Leitao <leitao@debian.org>,
	Thierry Reding <thierry.reding@gmail.com>
Cc: linux-next@vger.kernel.org,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH] do_merge: Make the build fixed update consistent with merge conflicts
Date: Tue,  1 Dec 2026 14:46:46 +0000
Message-ID: <20261201144647.994582-1-broonie@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When reporting that a build was fixed we put a blank like after the message
but when reporting a merge conflict we put a blank line before instead. Do
the latter for build fixes too so we don't need to manually fix up.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 do_merge | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/do_merge b/do_merge
index f49474a..b28af45 100755
--- a/do_merge
+++ b/do_merge
@@ -246,8 +246,8 @@ for h in $heads; do
 	fi
 
 	if [ -f "$top_dir/old-versions/$tree" ]; then
-		echo The ${tree} tree lost it\'s build failure. >> ../updates
 		echo >> ../updates
+		echo The ${tree} tree lost it\'s build failure. >> ../updates
 		rm -f "$top_dir/old-versions/$tree"
 	fi
 
-- 
2.47.3

