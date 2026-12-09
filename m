Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855983;
	b=gK0cJ3nwLAPJBuKuzxp14CRngW4Z8Y9GEGjlubLpaaXC77tPBIpF8oYtRCoKj/ktpYow
	 HrA1G7K4fL01SF8zWASmjFmJ2H2wHI8lQ4cHkyVJVIcyDbziHr42pF3ko0n6AHvNsmQ2P
	 lMdI8+83R7Rx3cqN9ofW5euzXwmxpSnz3fQKzMKgLRXO9qzDIE4VCPSRtUxfRkNwKzsRs
	 DHvRKx+25uQO8kJiATtE/51FdVH0vIxtAmrmfxXp8UPjqDbLIaj1uOSIPZVURRtMjJfsy
	 UR5J+Wl7ypj6LrpBLv9kuCWKgAlBg1RD11pRoK0ZyxIm9BuNW8rBe4UchJWXssyQzhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855983;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=vpqoLAMn1ytpeMwdX0jSlmxX858JlSsV8IZrXz6jte8=;
	b=Zo8sMKAZjF5ua22fb2DgLba8djzNlgNtgbi9AKoxzpTX9HvlNGovUqjmvUfXu+KwryTb
	 PZlcBDRi8cGsTouqkybe+GwROXU1drekk1Kb067jgWHLQDxGARfkQbfS8e4XMZ7busn7H
	 3lusWuKckhpum1VPvnpnbsmLKa6/ZSv5d3eC6GQ2MvN732d2Pajqa9s+00O0CkPBvuNHd
	 4ZlSkTl7cQbT54ZjB8UJgOoJIqWYfAXH/Wht5aFZLy355t0sLF2R5t+My0W7ekzp1aBY0
	 npdrDakO4zP26ElxdZeW8s9ldigHjMDsqZBV1kdTNq7t3FewX6lQknlS60dPincx+nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvtZcStO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A36606A31A
	for <linux-next@vger.kernel.org>; Wed,  9 Dec 2026 22:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvtZcStO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BFD51F0092B;
	Wed,  9 Dec 2026 22:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855983;
	bh=vpqoLAMn1ytpeMwdX0jSlmxX858JlSsV8IZrXz6jte8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mvtZcStOQDdm+EqmOgeLWgK71rgBshyMIvfHfD4elzMxY0ay7tomsKQd5R91NRT5H
	 su/cZ6ZEBXBEvMq1P1e0zO4DQpqW7ViQysJ+oBT44ERsY3rEkWIZ7ofGZw09KDlTjR
	 tgXD0uN70twKrXymMaMRZNsoU1DuyWonQeiGPpRLtw5/XnFuvfqSKJT2FCtwjnH7TO
	 yuKSADT84bYWTX6rWO5Ae+hNIMtNdglk3gF4LPW2MiBGGZ1wkdqkzYUrtV/E1PTYO1
	 Bb8OsFfcgXl0tlvFF0+Z3P9TZDYxrRv54pkMjdZqFaukWLGc8Jwba8Mvx/7IftSv6W
	 gm1cAFpo+pneQ==
Date: Wed, 9 Dec 2026 22:39:36 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	dri-devel@lists.freedesktop.org, linux-next@vger.kernel.org
Subject: Re: linux-next: switch to the unified DRM branch
Message-ID: <2f2a886e-4d28-40ee-aa21-163425a73bb9@sirena.org.uk>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
 <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
 <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="XqSlu/eSdf4RGoik"
Content-Disposition: inline
In-Reply-To: <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
X-Cookie: glibido:


--XqSlu/eSdf4RGoik
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 11:29:14PM +0100, Danilo Krummrich wrote:
> On Wed Dec 9, 2026 at 11:20 PM CET, Mark Brown wrote:

> > I have added the drm-tip tree, but given your comment about acks I've
> > left the drm and drm-rust trees for now (hopefully this doesn't go too
> > badly).  I have listed you, David and drm-devel as contacts for the
> > drm-tip tree.

> For drm-rust/for-linux-next feel free to remove it; for drm I talked to Dave and
> he seemed fine with that too, but I rather have him or Sima reply here.

OK, it's gone.

> Keeping both shouldn't cause any issues, the drm and drm-rust merges should just
> become a no-op.

Yeah, I figured it should be pretty safe given the contents.  drm-tip is
actually just after drm currently but I expect it'll work out until drm
gets dropped.

Thanks for doing this!

--XqSlu/eSdf4RGoik
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZ2KgACgkQJNaLcl1U
h9B7VAf/SjRLPEhM5x7w0Wo2gev4xoZe4NqhxcPq+5gJqxGVEzaEritL/FReg0Bp
3NEiaxFExOxE1PVe/UYEybMisElTSOZzo/xJayIUX1k+sGl/3dx6RxoENDkynsPz
OB5xRVSyNGrbVOlPLvSVkUXWIGGJxcYRc8mLGW0XABPeWxHxAS6XBJEc/rfsftOK
nLjYLG8n/B4dxhLmB/hCWtiUAl7KHg7y7ctJxAhyXW1+fCEWJ73gWJ5zOD0rhUxY
FJBrbCO+FjthOmGhI+jGXjYn7BwVkByIRufWp10oRCygXNiOaOYr6ekvMN59U7qI
ST8sZebFMz6VW8fOy62rCzLZyliGlA==
=eRBP
-----END PGP SIGNATURE-----

--XqSlu/eSdf4RGoik--
