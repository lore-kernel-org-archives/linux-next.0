Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855358;
	b=gFRA0KJohEU5ruPMVJYOySruCabpxkZ0EkJ6k7zk/yTzVTwty+RNUEFqdusxL5OU10dM
	 elHN5RifXpoAPTXsVUYALlXjLB+cR40I3HnIknf5EbNsSfMGQe4XBb3thyjfWSuZM0xEx
	 Dl9HbI88TwKOyEDORbUTBmvosHoLs61aYWtQ0k2N7aNBAL251X2PKa+GbjjH+NnufGOFP
	 YcL6i7cjV+mFaY8quesYg+tL0FHb7NWiCe673YVXogHkZ2nrV3me3x84oWMEqlup9dL6j
	 Nzyyc3fMWbYc7BIA5lPJpKGcWpyiQCtx+ObKuw09fu8hz581Up4UKv6qO7rou14LDpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855358;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=//84olOTE4Ay8tNfTFMfdpsMZ3toh+GXiR2MPz0ofUc=;
	b=4tTJxAGjHR00mi/kP5dSMG89B6W0VRsNJLi06JmLcEV0qHlcjXFyoyaE1mRXZiOq8p6A
	 BVqAgCa37uBz9b6jY2355SbRTT9xJNcVoLDaRIHEYk3ZDBrh9tQwdHe8CiP17BJ90eAZS
	 1nHoYzEoY11bIshj4PvZPzOelAaBlGChRRX6NfVNZ3o0JHKf2ACI6AbIeGbwD4euoKsGt
	 jEx0LjLZSHHWY+uF7vt77MobHzvoSxRyAUsCYIDhMGglxmI23m/u2NfOIDMFNy7ajr3QB
	 qn4/w1w1g8Pc2Vfp/yqqSW2r9EtV0nB34a7eCTQzFO5RSn5YFJUDcOUzQ1EGpjEKNDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nyyln+wp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC979606A31D
	for <linux-next@vger.kernel.org>; Wed,  9 Dec 2026 22:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nyyln+wp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA151F00A04;
	Wed,  9 Dec 2026 22:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855358;
	bh=//84olOTE4Ay8tNfTFMfdpsMZ3toh+GXiR2MPz0ofUc=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=Nyyln+wpfH9Q3SPQHK8O4lZmgG/WJQK3r1vCBia2Qg937M+E+ffAOI1+9VFi2L7Ay
	 pxMNBe+rKHwuXqUody1H6YuSmCwUxIom28WdeHUQr0HSHYO5kTcMgdBR4BkMW2d9Vz
	 adO3FpXDVoHMbCcGquslqXBcnC26GCPsmR/HGyGbBZhrGS/3iykkB4jGQU8KFEFMMe
	 bFHShbYPJjNydPHmzIdNJull+VAo/iWpEevpKaKRBGVwOIunSkhQJJ+8ur2iheedAN
	 iPOGClyC16w5JXq2rhbEvOWrdA5ODUKZNbvNDuPHalr4QtDMWcx3A6H2DtjcAbXKpg
	 /RpJ/27gOPYhw==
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
Date: Wed, 09 Dec 2026 23:29:14 +0100
Message-Id: <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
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
In-Reply-To: <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>

On Wed Dec 9, 2026 at 11:20 PM CET, Mark Brown wrote:
> On Wed, Dec 09, 2026 at 03:38:06PM +0100, Danilo Krummrich wrote:
>
>> The unified DRM branch discussed in [1] is now in place, with drm-rust a=
s the
>> first tree fully covered by it.
>
> For want of a name I have followed the name of the git repo and called
> this drm-tip.
>
>> Could you please remove drm-rust/for-linux-next and drm/drm-next from li=
nux-next
>> and add drm-for-linux-next from the drm-tip repository [2] instead?
>
>> Please wait for an ACK from the corresponding DRM maintainers.
>
> I have added the drm-tip tree, but given your comment about acks I've
> left the drm and drm-rust trees for now (hopefully this doesn't go too
> badly).  I have listed you, David and drm-devel as contacts for the
> drm-tip tree.

For drm-rust/for-linux-next feel free to remove it; for drm I talked to Dav=
e and
he seemed fine with that too, but I rather have him or Sima reply here.

Keeping both shouldn't cause any issues, the drm and drm-rust merges should=
 just
become a no-op.

>> Please keep drm/drm-fixes and drm-rust/for-linux-next-fixes for pending-=
fixes.
>> If you prefer, we can also provide a drm-tip/drm-for-linux-next-fixes br=
anch
>> analogous to drm-tip/drm-for-linux-next, but containing only fixes for t=
he
>> current release.
>
> While it doesn't typically generate problems with conflicts it seems as
> well to have your fixes branch if you're building one anyway, we should
> definitely keep the fixes expose to pending-fixes as Thorsten mentioned.

Ok, I will add drm-tip/drm-for-linux-next-fixes and let you know once it is
ready.

Thanks,
Danilo
