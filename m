Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281865;
	b=dBryUJO4zalrPULehiLDpHBtRNemf0yigoGALZBt1qJJZlIzU6MbPpX/cfkZ8Rp1NEJN
	 xa9r0I/mDRHp7jice1LXMRVlj3mbwVpoPyU6JcXMapxAPHYVdw2NQ4yT2ItdwH71t5Kli
	 wFsjbQDUzYU1PvHpH9ovHgmIJ9q7Ckhxk3q+JCH0PYARm4TZIJoErXo58H9XfSRn+iNz5
	 61QjFmVC2afEMacF7pL4tfVEEyIcZBh3+4QUsFU2BsSoRwLFthAmix1l5iQy6CZxwZn4/
	 BHdJkndsYEZ/65Utf1MKFQDHT+3QoIrAKLZaYxE1SyTAEGk5Gm+iiX8sqpsqj2QRbdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIGcSQCaplkVj7D9pdpjH2bsu3AF60BnnZZEuaCbV3s=;
	b=TJAEYSspkWne7PNIDDSbku3TSEsHctjUodbfzIz+q/GfoMQhiaKxKsIvLVBMv9Vquiq6
	 5spc9nLWr8+l2pkGivKx2MrBskEyCBUmqxmvp+ZbW3oY9lbgRoUMdJBKMURFMmkVZYY9V
	 ppXthkahXP9B4lqFAT9VZ/7F11WMTuU39K4KjC2j4AaUHsvSPULv7zckFtro9A46XtANt
	 Lv24RuARxxT2VHZuDtxZD+ixd/+OzEBHRYjJnsBXDdunIy6DAXlXbbc7+8u93qF+89CBJ
	 c3VTEP3bnb1S058sI7mcNx84RAnrInE+X+rF0hshliSOxTV4WGjdrjcr8Mfl6kWpJww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KE64KL2O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01285606A339
	for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 20:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KE64KL2O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8711F00936;
	Mon, 14 Dec 2026 20:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281864;
	bh=TIGcSQCaplkVj7D9pdpjH2bsu3AF60BnnZZEuaCbV3s=;
	h=From:To:Cc:Subject:Date;
	b=KE64KL2OzJ6rjsy9bQ0vd2TAyYdNDV8ye2x+XnU8uNnnfe48z7ht72NjmnFEhtEM7
	 rmHgcioLmCN6mr/cbA55dEcyIFL7S2xDDKMOY4WKhb7t7KOUYVEX5Mt+TOJnwjZSHM
	 N+VHEyjyGCas/+3HFefmbLmxaGKdNe5h7US9vxk+/UwTdODfKQ/v38HtDKvgsL89F3
	 K8PXPt9Vu/hEX1nqvJXSXMT0PeXlemiDFGEU0wOv+qhhfxvcotNGrm+4q/jSC71tZo
	 GozkbUJrPT52BWT4ZtmSaFdZ4vgKogo5bPlBIGS8aNNyGVfqd9Jp2qu3X+EpMt36tE
	 k4dbkh9dxMEKA==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: broonie@kernel.org
Cc: linux-next@vger.kernel.org,
	Richard Weinberger <richard@nod.at>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH] next-utils: Sync mtd contacts with MAINTAINERS file
Date: Mon, 14 Dec 2026 21:57:02 +0100
Message-ID: <20261214205702.4177138-1-rw@kernel.org>
X-Mailer: git-send-email 2.55.0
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

From: Richard Weinberger <richard@nod.at>

Cc: Pratyush Yadav <pratyush@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Richard Weinberger <richard@nod.at>
---
 control | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/control b/control
index bb28f5a..557881f 100644
--- a/control
+++ b/control
@@ -96,7 +96,7 @@ Alex Williamson <alex@shazbot.org>	git	vfio-fixes	-	for-linus	no
 Shuah Khan <shuah@kernel.org>	git	kselftest-fixes	-	fixes	no
 Vinod Koul <vkoul@kernel.org>	git	dmaengine-fixes	-	fixes	no
 Lee Jones <lee@kernel.org>	git	backlight-fixes	-	for-backlight-fixes	no
-Boris Brezillon <boris.brezillon@collabora.com>	git	mtd-fixes	-	mtd/fixes	no
+Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>	git	mtd-fixes	-	mtd/fixes	no
 Lee Jones <lee@kernel.org>	git	mfd-fixes	-	for-mfd-fixes	no
 Mauro Carvalho Chehab <mchehab@kernel.org>	git	v4l-dvb-fixes	-	fixes	no
 Philipp Zabel <p.zabel@pengutronix.de>	git	reset-fixes	-	reset/fixes	no
@@ -286,9 +286,9 @@ Jeff Johnson <jjohnson@kernel.org>, Ath10k List <ath10k@lists.infradead.org>	git
 Miriam Rachel Korenblit <miriam.rachel.korenblit@intel.com>, Johannes Berg <johannes@sipsolutions.net>	git	iwlwifi-next	-	next	no
 Miquel Raynal <miquel.raynal@bootlin.com>, Alexander Aring <alex.aring@gmail.com>, Stefan Schmidt <stefan@datenfreihafen.org>	git	wpan-next	-	master	no
 Miquel Raynal <miquel.raynal@bootlin.com>, Alexander Aring <alex.aring@gmail.com>, Stefan Schmidt <stefan@datenfreihafen.org>	git	wpan-staging	-	staging	no
-Richard Weinberger <richard.weinberger@gmail.com>	git	mtd	-	mtd/next	no
-Miquel Raynal <miquel.raynal@bootlin.com>, Boris Brezillon <boris.brezillon@collabora.com>	git	nand	-	nand/next	no
-Tudor Ambarus <Tudor.Ambarus@microchip.com>, Vignesh Raghavendra <vigneshr@ti.com>	git	spi-nor	-	spi-nor/next	no
+Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>	git	mtd	-	mtd/next	no
+Miquel Raynal <miquel.raynal@bootlin.com>	git	nand	-	nand/next	no
+Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>	git	spi-nor	-	spi-nor/next	no
 Herbert Xu <herbert@gondor.apana.org.au>, Linux Crypto List <linux-crypto@vger.kernel.org>	git	crypto	-	master	no
 Eric Biggers <ebiggers@kernel.org>, Jason A. Donenfeld <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>, Linux Crypto List <linux-crypto@vger.kernel.org>	git	libcrypto	-	libcrypto-next	no
 Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>	git	drm-tip	-	drm-for-linux-next	no
-- 
2.55.0

