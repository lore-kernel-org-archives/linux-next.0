Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016158;
	b=l8cMc2kb9r7mVR3CMVKCA4m5reCDM/Ii4z7b+QZ4UGroSVm0YBgDR8DxcfMyiSgt4z0l
	 H9XmDspkgUhWrSdo2fgSAszKKi46CzuDZ0ekJQQLUOfGYmX8xOMcNi9l0aq7zB+wfdz+8
	 8teKpl8g9zsOeRvmF0TbIOuctopjB4uL5rsmA+C/UQAK3k/g38B0G6GsDGVahxC5ojvZ+
	 OZt5MG+YzJ1L+zfHU6YanltJcaQenW6geruL+Hdj8mDpLun4zAmpoThiDtvw0kd5Juld8
	 ZSh8Z9dAwBRR4RdCgDZK0WoohkD6TQ1qK1m7TaId4QmXZ77XVrOQbJI5E5z9awqX17w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016158;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=73rsFeEvRi3jIKdTqt0ysRRb7LJ4bCvBhuy7BPu5K6M=;
	b=fw6ExeCTb1GIfxQNQt6RqbUvoiMtYrn9KmDHSyjWSP/EL7XqHaqxBjTNtd0sPT/rnz7P
	 BbnZVN80C62++M4HBxLGYOtlv1NNOlt885cDEcYtvhA00FeP3wrovswSH8zRnRWMHukcg
	 MaR6pN0LrYCIJP3XAH1z8nSN+78zH2+GDsezmO4TC5R6snxI9G3dOmho+W8gQH5OzbvZI
	 0Rl2d8HagNykBwXnCvEIh2ECEfCFQSp1CNcINmWGtRGSPz9zjd/ZfSLooKYcbAuDvWfKC
	 pEA3KONpjwE9Ym3XDvC6l2qzOzkUh5qPIKFVEbuKRqImM7uvE6647YSKSc32ficZ/iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlrW1NaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85340606A31D
	for <linux-next@vger.kernel.org>; Fri, 11 Dec 2026 19:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlrW1NaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060431F01562;
	Fri, 11 Dec 2026 19:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016158;
	bh=73rsFeEvRi3jIKdTqt0ysRRb7LJ4bCvBhuy7BPu5K6M=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=RlrW1NaKxCnSNdPEdo8sN96584CaIXUmJw9tCyhHu1OJ5PUBI7NnT1XCFTXMHGMbD
	 aEimS7AefUGw44OffveyMhHchSYEg4rT7h0GFPHDWKGIfRVqPrE0mmYneH3ja5VNsM
	 fVknWGQDgl+V0bj9BXgrrGSPr07aEkcjmImiig2F8ibqVsxgdTl1o0StzcNMwRYtD5
	 bqlfaZ+fLmW1PtAvEB3Kti73fOsiXT1+w4dy8AFNCcJzXotPzptPuBuPno6tn4Drnb
	 IU7j1bYB3DAx0Rpzgv8OoDt8QBMAYq2aSoQro+X3NT3777E1wZHyI+auT5em3BGZIl
	 I6DUeoFTTLa4Q==
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 20:09:13 +0100
Message-Id: <DNI5287FQ23Q.QF99GAFBHUAH@kernel.org>
Subject: Re: linux-next: switch to the unified DRM branch
Cc: "Dave Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Rodrigo Vivi" <rodrigo.vivi@intel.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Jani Nikula"
 <jani.nikula@linux.intel.com>, "Joonas Lahtinen"
 <joonas.lahtinen@linux.intel.com>, "Tvrtko Ursulin" <tursulin@ursulin.net>,
 "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 "Alice Ryhl" <aliceryhl@google.com>, "Alex Deucher"
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, <dri-devel@lists.freedesktop.org>,
 <linux-next@vger.kernel.org>
To: "Mark Brown" <broonie@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
 <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
 <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
In-Reply-To: <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>

On Wed Dec 9, 2026 at 11:29 PM CET, Danilo Krummrich wrote:
>> While it doesn't typically generate problems with conflicts it seems as
>> well to have your fixes branch if you're building one anyway, we should
>> definitely keep the fixes expose to pending-fixes as Thorsten mentioned.
>
> Ok, I will add drm-tip/drm-for-linux-next-fixes and let you know once it =
is
> ready.

drm-tip/drm-for-linux-next-fixes [1] is now available, it combines the foll=
owing
trees:

  * drm/drm-fixes
  * drm-misc/drm-misc-fixes
  * drm-rust/drm-rust-fixes
  * drm-intel/drm-intel-fixes
  * drm-xe/drm-xe-fixes
  * drm-amdgpu/drm-amdgpu-fixes

In contrast to drm-tip/drm-for-linux-next there is no per-tree enablement n=
eeded
and drm-tip/drm-for-linux-next-fixes can replace those trees right away.

Currently, from the targets listed above,

  * drm-xe/drm-xe-fixes
  * drm-amdgpu/drm-amdgpu-fixes

don't feed into linux-next directly, but only appear once they are pulled i=
nto
drm-fixes, so it would be good to close this gap.

Well, actually with drm-tip/drm-for-linux-next they have a direct feed into
linux-next since two days, but pending-fixes lacks them.

Thanks,
Danilo

[1] https://gitlab.freedesktop.org/drm/tip/-/tree/drm-for-linux-next-fixes
