Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004519;
	b=LYyTWR9Wv1XJWZJCVqG7fFHtTyolMt27sYBRiG4zy8+aAcANeDST7SSD6ZemioVi4ZRa
	 zWVmpe5jXc+MVg0LQZgGw/7zGE6Tnmunh9YBwN+OylORTiMKpfmoQ7UDyq3c4ib8aqrzF
	 3TzinfMrngeCOvsTGoXyhHRG0HIiBE1m5GZy9HAgJSUtGKk8v/jK0y/JhxfuaFhl3Kzik
	 y8xlgrv3O9mBWpSwzy89Kjj7T/WfBkY8VPiV/urNsu1UWERHukjnl1kB6G1cf/1JZt21n
	 bT+dTwM9c4DBMBNZNpBdVtKKxE/u7Qw60mzoA+j+1IoNI44u9vFBhL/YUi7VSUcxFzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004519;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=ARtQgIEkzozEgb9y1UCf5Bk0lYqZTp3F0XQMQ5cWuwk=;
	b=nZFhDkIDEJ+RSvHkyN8M3Sz96o7E0g4i3Y3+4H4Uk86xprGKU1tttlE6SIS+wEPYpW2w
	 Ro+4M3PaIZkDIH7cBcbo8UASu7XwGUh6b9t1zyDfxqOpDi3JXqd3A6oKHfzbGDpUfwasP
	 CCFQXVzB5Ur+gpZzWYZydXDwh8638pfalMYKffFoYvRel5JHEsksAEPH2mhDs/8E1m2aX
	 jQLorOEOXrr7D6lCPAn+Qh+Z5F9A860Xf9W169TiNNI+j29Vuwxo4sOV8buzIK7LRD4z0
	 aP3MBbxVtEBN3PVvEERoV+sxNIOIRWIu+pdGb8pVdgjeaUTmbSKowTHDxugqsaO3C+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mfv5HW/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B175F606A31A
	for <linux-next@vger.kernel.org>; Fri, 11 Dec 2026 15:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfv5HW/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873941F01564;
	Fri, 11 Dec 2026 15:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004519;
	bh=ARtQgIEkzozEgb9y1UCf5Bk0lYqZTp3F0XQMQ5cWuwk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mfv5HW/rxyfBofSqmUbDY7Wq0WCkHci8Zv9n4StlibBw2qR1HsTufcQDyhoulHZaW
	 nRI7So6RxG1i4+WQkVIVtRCbUsFRf/BFQTkubeC6Dh45UCAzcYBotHkxqBuh6LzOVn
	 BLE/ZRhZWUi9qx3cH0CCayUeiTZOgoJbYbapE3tmnzJcaNcvfVYe/lxkiW0AyQHBb6
	 vzHsLhMjQYH8u/M+u9CVfT50cHiniZsbpWrR4o78VxyY9HsTKQRNY/cpDZEM100/W5
	 yByYgHQLI6kKZEMC49vGX0qJcY6tRl3AUNH5Lo28pKQIdUUpBU+rh/gtqXg5xFgz8U
	 kzYmLzwbOWRxA==
Date: Fri, 11 Dec 2026 15:55:15 +0000
From: Mark Brown <broonie@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, linux-next@vger.kernel.org
Subject: Re: linux-next: Update the SPMI tree
Message-ID: <9a7c12dc-3268-4fb0-90bd-0b93870fefef@sirena.org.uk>
References: <CAEZQSscFpbqdzSt_HL33N8O+tK_hXRmJqSttq9G62+zgNH+i2Q@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="zhOeXJOsAYQ14KrW"
Content-Disposition: inline
In-Reply-To: <CAEZQSscFpbqdzSt_HL33N8O+tK_hXRmJqSttq9G62+zgNH+i2Q@mail.gmail.com>
X-Cookie: Never trust an operating system.


--zhOeXJOsAYQ14KrW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 11:40:39AM +0200, Abel Vesa wrote:

> The SPMI subsystem now has a shared tree on kernel.org, maintained by
> Stephen and me. Could you please replace the current spmi entry:

>      spmi  git://git.kernel.org/pub/scm/linux/kernel/git/sboyd/spmi.git#spmi-next

> with:

>      spmi  git://git.kernel.org/pub/scm/linux/kernel/git/spmi/linux.git#spmi-next

> and add me as a contact for it, alongside Stephen.

> Stephen, please confirm.

I actually made the update before I scrolled down far enough to find the
bit about waiting for Stephen to ack so the update went in today, sorry
about that - Stephen, please shout if there's an issue.  Note that
https:// is generally better all round than git:// for talking to git
servers and should usually be preferred.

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

--zhOeXJOsAYQ14KrW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscHOIACgkQJNaLcl1U
h9Arygf9FhbE5+BBNa14WWuSaH4RQ6Z9G5mbNGUwNrBzGzZr60yNljc7xeUu0r5/
SrcxvVolIaJurL129/c2oa/GTiG6jwenAEaHZEfIt2DDcwms6RJzoqLMGQGf9Wh6
ZIjtUC+KmsC69H51Ht1fsD2zjVNPWd8WOzb1i3CxpiV2apCcT+XMezo+4AohtqAm
nlGyWDGySM3ld7fQKVUYlXKpfkCPPqj98JHC+RjcpoeIZ3pXmNwoUmq+Egtka20y
jDFG+y4cozKx6SmaS+EzwjoLCypyavQI0pqKuxPBDT2ID343PTRmv7uGluvPI9Ww
i6JFuGzJUcdqoc2PgyIXt6TKyKZs9w==
=Du24
-----END PGP SIGNATURE-----

--zhOeXJOsAYQ14KrW--
