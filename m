Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273603;
	b=Cc8wcVufHMpm9MHo4B8wFqrbIKPM8NJuVRJglVKC9XfeYuSEkR8oEt8lvZ6aNOTGiJL+
	 Vi8S4CS+8ioJthKHyomw09h2MqAeFVUsngt8UlG4ex6Nv16WOmNtIi3oG3kbJAkNB2e4z
	 XjP+ns88R29r4FHapgjbTQmQLJA0m0wEUGtvB3lmMC6ER2ezEJ3PFb/D8hoiAFKzIzFRW
	 HQEB48nQqbicMTbR9pdVE/lwNc8lj96Sd2JrQQsZo/Zoh8a1rb4154KAW8D+kKyThSLlU
	 NmKp79dHAr7MZlMOHgPbvVcPP7Qy/V4jxKXNIt/4u69jI5yIC63FguAczPNT1UkQgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273603;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=A9Z322VKrYOIOovxG4LH74lbavlHLJwGRn6XLObLZEo=;
	b=dEwb63UHeHa4VCLrIgShlEuB35kGLxY92XcaXtQnelm6WdRM5hOMD9mAMCCjlvPffH+H
	 MSlNf+/4e8oJWRFUZ19j/CL77ukF4c2UDzVf5CTJvaKoD4PLNRysYYynQUGgc0QKjE7Ad
	 0y4xaVCDTTq+xzHEnBnQFVHw6sl6CsicA7AKD2mHWGiua+h2ZkQL07W+U7rlKjLhBnRYT
	 px/PR+fdi5WTWD9rG21gKv1f75beEHbwds2F8Tjx4gSdgjHSylpIzgxmPNEJ4eWfQiTiB
	 zwbyoUO3gs5X13559rY4oAY2nnApcRS2IaTdT5+Vcp6k/hIxH/6v6Azn4n1PYm1eMDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GboFs7Rp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DB8606A31F
	for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 18:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GboFs7Rp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B223A1F00936;
	Mon, 14 Dec 2026 18:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273602;
	bh=A9Z322VKrYOIOovxG4LH74lbavlHLJwGRn6XLObLZEo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GboFs7RpYxTBpwxCE/18HbwaN6wT1ep/mgYgc9Pvszq2URY5QN9N5rAizCGRxvHR3
	 ES78PiOISmjGWD12LYnSMu6DMpVSrX3Sc7ka1No+OkXEWwr4+CZl0BNvvoEl261jMf
	 ENaBg+JQcKXd9RDoaOceTHHwnoGDNRcBtFteNCPESkrXJrKGca0yRt4x19dL46cpa1
	 H/DW3684hOS55iMO3GSGhW5UDuoKv3/rZJ+3Ut6QUbl3ikBDoQ1y09E//rlieSiz6J
	 85PUjtsDxyWLa+hxqjNTB2kuT2/LdVfe1ISVp48MBypKFKxiNUL1/M1Z/6Ismp/ofz
	 JL4jeUtBjcXzg==
Date: Mon, 14 Dec 2026 18:39:57 +0000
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
Message-ID: <5f24890e-6667-4e9b-b544-3ef2c9348f7d@sirena.org.uk>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
 <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
 <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
 <DNI5287FQ23Q.QF99GAFBHUAH@kernel.org>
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
	protocol="application/pgp-signature"; boundary="fjRffiUmtcUBbY97"
Content-Disposition: inline
In-Reply-To: <DNI5287FQ23Q.QF99GAFBHUAH@kernel.org>
X-Cookie: You buttered your bread, now lie in it.


--fjRffiUmtcUBbY97
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 08:09:13PM +0100, Danilo Krummrich wrote:

> drm-tip/drm-for-linux-next-fixes [1] is now available, it combines the following
> trees:

I've added this, it'll be be there from tomorrow and the trees it
contains removed.

Thanks for adding your subsystem tree as a participant of linux-next.  As
you may know, this is not a judgement of your code.  The purpose of
linux-next is for integration testing and to lower the impact of
conflicts between subsystems in the next merge window.

You will need to ensure that the patches/commits in your tree/series have
been:
     * submitted under GPL v2 (or later) and include the Contributor's
        Signed-off-by,
     * posted to the relevant mailing list,
     * reviewed by you (or another maintainer of your subsystem tree),
     * successfully unit tested, and
     * destined for the current or next Linux merge window.

Basically, this should be just what you would send to Linus (or ask him
to fetch).  It is allowed to be rebased if you deem it necessary.

--fjRffiUmtcUBbY97
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgN/wACgkQJNaLcl1U
h9DHtgf+JjgGn2GZzo/8XWLrTq1yGFmsmr3UySvsIGqltISKgJ1ods0MkZn3/f+J
veDVBcPFgtQBYQwP5Xo6GQqK9Wi4RTqqGGpoAy5kv5ADWYuK1EheHCgP7tBBmQB0
Im6Y8LU7i16b3esJ39XqIZupOj641WWLq9Q0qjm1f1aQj//CQ7FO9Ij8HsIXBp3v
JZqkoFGyMLV25o29IX04eoLWXp+o3WCvh728xHQWAwxNs32WwpREqk00fH4WLMpg
s/GeGEmaBeLcr5NzsDa6ugn2ZYfnsLB5NjwDlh3G02Oj3s03EdaevVGAjZtipjfX
F+QeWNVkvGAclBA4vrHOhYYvwzWGAw==
=k9LS
-----END PGP SIGNATURE-----

--fjRffiUmtcUBbY97--
