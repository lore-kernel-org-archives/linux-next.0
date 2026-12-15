Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334393;
	b=A6gStU3AEpEXjayZsQ3G7o5uY+8OVM0OzqtPgNw3t4wAaYC667Lvbd4PlirY6owUGho0
	 XztmrhtuT2bwtbNnwOe+x3i9JW06/7cRA4pJGrLAQ92vivdEmZiRFZfRg1PUzq/cW/DvS
	 rgEUxwXD+tF74fYjYSobxFXijw/hyUMn2DPHEU9YxEnor9eEiLgz68ZtF5BxtUFWoro78
	 Ea/CgC1Uxdye42q0Tgi0udRaZWkr8S9RvC6LyfZ4f4ntMGEWTGg+8Q/rYg3LuhIcT06Yr
	 PYwaPjG+/pE77rVmwViEMY5O26RQJd9sCM0QEAuRFAzo1msxO+tOiarop+B16UXlZ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334393;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=bcXcl/R34pMEHyEgtJswBskH8CxgKa/IC9BkBDDEzb0=;
	b=VdWRFZhsdbITnZCnktm2omCQaekeJMcaQ3cFyDWHUKtqCYhAblHkI2xnre44yYaxzg0j
	 8u78RDeVF8lerFXNgu6vVemWobUGRqnbmTyid/q1x1xVmwDJhn4J20UhlyCvHdSI4u0zb
	 tjD7ys2Xwctxt26gFO4lgWXf5SRy1lchAgAQD1nKxKzuTnxcaf6/l/7QDBC7NK6YizxSE
	 4v2YQcPrT2zSIuBkdubf9WXc2doWZ14DCdvSRFvkzF9xH8gxl5lg00W28eRHqSbn/XwqH
	 Kp63s5AugE9NSr7sJioz98IQul1rUKWHDyPelpXbnkBB4oB/+CudrrVNVrK21Ge91cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ug0/WiWg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945DD606A31D
	for <linux-next@vger.kernel.org>; Tue, 15 Dec 2026 11:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ug0/WiWg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E238A1F00936;
	Tue, 15 Dec 2026 11:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797334393;
	bh=bcXcl/R34pMEHyEgtJswBskH8CxgKa/IC9BkBDDEzb0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ug0/WiWg3KFyGFGwT7+yj1TexhHeFyJM0R3n/Z4TwNav5GPQIl6rHhHStW3nLNCSo
	 HQr86KXXTyR73cc+kagZExervvnV1lx837zPtrnCQcYOkMkeyvGyyE2GHH4ONUdruw
	 Gi+aM01yCYxffEF/8lCf2iyRSCCNedCtX4AmmBBMQYGKxCqBWuKfHKT+QKIp/uYo8o
	 WlX4y0+DMR8DKO9UVFKAAyF7ragtkr4OmKcu+0eUa75ffUrkf5to6erIXbiclBX9Q0
	 CcPA5QDjD/TpzDp4xIuMSKg5CiQTnSQE4+zRzaEhynmB156NDmf6Gi82Srb726dMPG
	 DobfdrTa+6xpg==
Date: Tue, 15 Dec 2026 11:33:09 +0000
From: Mark Brown <broonie@kernel.org>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
Cc: linux-next@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Subject: Re: [PATCH] next-utils: Sync mtd contacts with MAINTAINERS file
Message-ID: <80b35124-7767-415f-be1e-eb2dbbafb59c@sirena.org.uk>
References: <20261214205702.4177138-1-rw@kernel.org>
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
	protocol="application/pgp-signature"; boundary="E9Jz4zUjmFEy8mFA"
Content-Disposition: inline
In-Reply-To: <20261214205702.4177138-1-rw@kernel.org>
X-Cookie: Slow day.  Practice crawling.


--E9Jz4zUjmFEy8mFA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 09:57:02PM +0100, Richard Weinberger (sigma star gm=
bh) wrote:
> From: Richard Weinberger <richard@nod.at>
>=20
> Cc: Pratyush Yadav <pratyush@kernel.org>
> Cc: Michael Walle <mwalle@kernel.org>
> Cc: Vignesh Raghavendra <vigneshr@ti.com>
> Cc: Miquel Raynal <miquel.raynal@bootlin.com>
> Signed-off-by: Richard Weinberger <richard@nod.at>

Applied, thanks.

--E9Jz4zUjmFEy8mFA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshJXQACgkQJNaLcl1U
h9DfWAf+Kxp6k771z5I+KxluBMzdibwSoY+e6kfrtVKFhlgNlc4EIzSbxThAMQ30
wKtCFGCYofRybKi5KVvgXBc6OFv/CnxTYHQzpjcTptJrHYvhBuYW4tVkSqKxKAHB
sLhk+tzIg86JXN8fu8LyicJ71XWVUwm5ckOIaZLAR1Kxq7THX1/SSgf/hCJmUdbO
hd2S1jbI45YIIDmtfhOFL8+fBEZDd3TPOiVBhoYO9dHbP348uLckVtftFiNlTvOe
5Xw1gfjNPpanIqrVrAbBQv1tWfEGumGT/K48nESBOXXXMhdzoRy0pzGaUE+Jfd1+
7zPsyUTxVZLWdFiaFZtspOaY6wB7fQ==
=nZx5
-----END PGP SIGNATURE-----

--E9Jz4zUjmFEy8mFA--
