Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547924;
	b=nz0KrZvS5w5UXOkW2/9jkFePU0CIHeJqjv6gvdi5QC/Asqh7tr1kwkdeAe4106b136/d
	 VCDA35849xTzk3bM7DWhhTgaAmUKOgtADP3zsljQxWZxjyJseGp2NzVRoJKmy/z3nxUDA
	 nDozooM6liV+DiRWCMw31T6hVIBGyoJSxBinbiGThI1tCvQbIBQvle3/sTlc2rU4++AD5
	 AyU5fQ7dSRdipjPZnAQZdjio3p7VrQ1SZJlts5PadeXl8qRzCq2LSxvTECjlP4cv+Je/A
	 tInXG5d6zjBIfCoB2DkoI7BoHhpvhF5Ufhv03IkinFKwulFqYH7rSjEo7ZudT2V3qqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547924;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=YVEFkfxX0B2U5Eh5Rt6SXP9cfc/SrkUnh/sl8G5GNw4=;
	b=kkdSdlVXhF55SCfoqc2A8wyOxh2eHQp/f8Bew6OjBaKICHh+LYVG0amim34jMH+nxoya
	 CMO+pFnOBuokVNaYcj15LSgH0GsZO5LmZYC1t7haRUCA7tPZYcEUGgCB9Tks2FoJv+erQ
	 ediBDKzBh/eRiuej526kmI/dppK4h+DzwLwbetczR25f2JDZwiMHnMZRouk0q2OVJCJdx
	 fmuM653np35S4TlyAw1UWOTCwK/c56AzVZukShhN1VNDKqY54HPp3vuhHWZMzEfQslyn1
	 0jY20axM95DrFTOfaX27pbmNGhPTu0273reoeDGh4FlcuwKiUB9du5HXu4RstFoUd3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx1Ul8iY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22574606A31F
	for <linux-next@vger.kernel.org>; Tue, 29 Dec 2026 12:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx1Ul8iY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1638F1F000D9;
	Tue, 29 Dec 2026 12:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547923;
	bh=YVEFkfxX0B2U5Eh5Rt6SXP9cfc/SrkUnh/sl8G5GNw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hx1Ul8iYC8rtVIIObfvKSTNCcc1M+n298BHgMM0HJ40H8MD90uWoFKy9Pv11qzvX8
	 1HYxIvJC8PGk2UYR7kI3dw+pZcbc7eGzH9FQ0L2mQ4UoeVBb92rYHU1kb/yEtCIjvu
	 N9jEUxoMTf88W4KKBJJQg97VLmJZFvOWFzCAdE9arw7odFL45dVh5Lx3l71CTZObVA
	 LA209rlZdI84E5JeJgDtZlw1qpAS9VBRZliuUYRvDxzDkxKnw6He+wqKohbdSeQaIz
	 2lW4x8f8enixVDmEQFCmejwaCFgfg4ZgljEwQfR1dU630+Q4L8YN0InKy6Wjy2bBmJ
	 sAqBmn/GCKa1A==
Date: Tue, 29 Dec 2026 12:38:40 +0000
From: Mark Brown <broonie@kernel.org>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-next <linux-next@vger.kernel.org>
Subject: Re: Update i2c branches
Message-ID: <05a4c50a-ed67-4ce7-818b-ff52d3eed12b@sirena.org.uk>
References: <azLnKQED0Qxwnq13@zenone.zhora.eu>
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
	protocol="application/pgp-signature"; boundary="2loOfeWi6PG3HU8j"
Content-Disposition: inline
In-Reply-To: <azLnKQED0Qxwnq13@zenone.zhora.eu>
X-Cookie: <wiggy> bwah, vodka in my mouse


--2loOfeWi6PG3HU8j
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 11:52:55PM +0100, Andi Shyti wrote:
> Hi Mark,
>=20
> as I'm introducing a new workflow for I2C maintenance, could you
> please replace the following branches:
>=20
> i2c/i2c-fixes
> i2c/i2c-next
>=20
> with a single one:
>=20
> i2c/i2c-next-2
>=20
> The new branch will contain both fixes and non-fix patches,
> including those intended for future pull requests. These are
> identified by the "*-2" suffix.

What's the goal with this change?  From the point of view of -next this
is worse, as well as the main -next branch we also publish pending-fixes
which merges only fixes.  This is then tested by CI systems in addition
to the main branch, we've had some issues in the past where people sent
fixes to Linus that had unexpected dependencies on non-fix changes and
this aims to catch them.

It is very common (and TBH helpful) for trees to pre-merge their fixes
branches but that doesn't preclude also publishing the fixes branch,
that is very common.  It doesn't cause any problems for -next and keeps
the pending-fixes coverage for the fixes.

--2loOfeWi6PG3HU8j
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszqc8ACgkQJNaLcl1U
h9DSRAf/VTODN2QU2IM1M+ZZV6V2baVkIcSdPHu7M3MfpcMLfGoEC2hMHuH68siN
dVY5bYtWU3k+xyF8SKcNWnxGJsOUktScnqWgDQST7gVcGwIChqJFJux4KejSqXgh
7jiNRW/+5asGjC0vGc1wqOne2YuBQKpz7we13tGFU/2Qa3YtnL4+ypQNyox3gnrh
gy4mt0VOfl0b06w3BfIvfP75xFAbBENFfWUdqonFuZs36ZocvEBuzwv3OfjXk4hi
Z2I5994O5V/n6Wtn8Up6J0XDzLdbV8Q1T8gLTBYVWmjGDyF6duhMD0cxXaZUwtJK
mdcJW34qlFjcu8GwHyZuWR/Z6gpqVA==
=+woN
-----END PGP SIGNATURE-----

--2loOfeWi6PG3HU8j--
