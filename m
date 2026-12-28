Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498379;
	b=GN++X9hQ6//D4laKuaX/bT5D9bwagZ/1gc81gU5dg4AIF+QLIe0ILrexm1E7PqziEpie
	 rwLxFW4qrWyE9Wtz8RVJVr7sT1kvyQB+TVxa4uD7OSAs1eHHGjzBTviIUr7bttIQMlZ45
	 /pG/Yhbi9GF3/rw1+37IqLPP7JWfOhL5E5nZ7zIjNiHrJo1ZrCtJGVXKe96gBLrla/sxc
	 6U6KFcfJi45IS6+t/csgo40cMkQZkRFquOmTUGV1eKIDeHzTmWP5uDyTn77y+TSmBfMwX
	 +2+fFaFygqtpw3UBYqkuldAFmlr3T7sBqCkep7oGNp1y+VY0YcHvWLv9lPTDcmRkHNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498379;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=jTdgMaj+m72For98Ay1NPxEAnHPBk4qP5vd6Jw0Lzew=;
	b=AoR5sMGc0h04tkfh7ClrqEhQ3eFcU5Tik3bkIFi59c96L7dmgBSbqIKJ8XibUVKS8zjp
	 DgO2VRD6dgym8ztFh3dEa7fW/my6pLNCCUzNA6tYmZQp5YOXHziqdaouhw2Mnob+qJAs9
	 5UMdv42kxOuuymCLqg7SFpN1/1uHIr/+iOg0guGLhp6RiKvHnQaZJjY5qa6reef0Zt9y0
	 0vszchdjLB5ldVvdvyfw6MfpT3wr6djSZ07aOBdBCGxDWuRE5MoqiXWkkq9YFxQKP9/1W
	 unrTLHn/Q90pUI3V4fsRRj3rZTU1aVLt/tnZrsUVQSbEZzhZt9nPqY/3aknEuF/eNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPB4Nbpy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1F6606A31F
	for <linux-next@vger.kernel.org>; Mon, 28 Dec 2026 22:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPB4Nbpy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D35A1F000D9;
	Mon, 28 Dec 2026 22:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498379;
	bh=jTdgMaj+m72For98Ay1NPxEAnHPBk4qP5vd6Jw0Lzew=;
	h=Date:From:To:Cc:Subject;
	b=EPB4Nbpyi/mJcsZoJ15f9FHNQvMGHY95HK4Ixv6oQzYOVzdHRTenS3cqR1NC1BsQi
	 wlR0Gnwq3eu1Wv8LP2X07nmBMdSqb+JyRR63cG2x9eolZmQMWXF6yZMPVvAqwdsp6O
	 2VB9K55QBKavksAUtCv1KkEgSPQVcIARHOGfS+hWjQMvKeYF2qmpjpzr8HkRgM+IzP
	 X7aS/R53lWg+MavlnQ9/MYyMdMRkAzbhRNt+ufo6IS5obyGZZsmWG1xrZf04XhQ8Ma
	 /pMkNpMRo+gEbeiKT59B/uU/w1naWO+7L+XB+zl3xWFKnFlotUZeScR0ZMLHS4Sksq
	 2QvX8DCzmSrnw==
Date: Mon, 28 Dec 2026 23:52:55 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-next <linux-next@vger.kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>
Subject: Update i2c branches
Message-ID: <azLnKQED0Qxwnq13@zenone.zhora.eu>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Mark,

as I'm introducing a new workflow for I2C maintenance, could you
please replace the following branches:

i2c/i2c-fixes
i2c/i2c-next

with a single one:

i2c/i2c-next-2

The new branch will contain both fixes and non-fix patches,
including those intended for future pull requests. These are
identified by the "*-2" suffix.

Thanks,
Andi
