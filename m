Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443048;
	b=S7HY/8ZshPkVQKrmC1YrRapOeJEoo1t0fMGyoADlo3qAGAR3Xxq3G5HdvR5Br9zfquha
	 0VlOmburqn3pF7Kd65pnNMPbiDWslbX+i3/AbIrmmmJo/Ii9NmfbgToPRQr84JlcBHAeP
	 8DXSYg14rFgythtT2R6AHUs6nGyt8XXU4lZWodroMZJxGJ/cup+XJ4h1yuEXGxR2Tb8a7
	 vUHYjam2XJZVAlMv6NdZtqqTD0ZiezM/pN7/OthK3UtT1CjxRDKUyl9BsTqkYJKsoMyC8
	 q4xEvOr4EfN02sJouYUTTJ/8CZoLCe7liFjlvDaQOaS1z7LSfUcmkxL8U8NkVFFBcXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vp7MvhHM6GprmES4R4AmTOeqSxHO7nJ2i1/rALPXGdk=;
	b=f0WtUPatli/4RaCndNwVTg2io79vFF/F9XzHSJsddEIU62EpHoViup6li/CFDXq1Epe9
	 UYvKndgHlIhAzCiO+3rUcx1m3/yyMGWnV395kX0H9OmO51AG3/gZNVd/56vZuXPsIXBG/
	 x849CzSo0yEzWq1wyH/2bY/HttTnI7LyaFnxAB+Jrx7+XSaWBKPGeKNEs4kqRKx3NlcyD
	 Uc4KYvYriUJgB1rCBeloqMP3Y/tRgjYkAwUHwBdmFDCYpHxPVhuUdFqeDXRLlcPK8qv6o
	 U1jwSszAuXsvB58D9w4aB9qcLqTOml9XJ00NZ0QSLBqcxR3SSYYDmqCr1T9meacv8FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BYKCdBti;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E04606A326
	for <linux-next@vger.kernel.org>; Wed, 16 Dec 2026 17:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E04606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BYKCdBti
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1806715f8f.1
        for <linux-next@vger.kernel.org>; Wed, 16 Dec 2026 09:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797443045; x=1798047845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vp7MvhHM6GprmES4R4AmTOeqSxHO7nJ2i1/rALPXGdk=;
        b=BYKCdBtiW+nE1JeLkyw05fecGrDAvNwTSRk7NSC7hHD1aYNqI9bDMDQqh1t+jzXXSA
         ZYt25qjQifH/hnIvVPsBtNNchdakpAeXjquWJrHTmMn/Xk78GDbNChkE1Vj1YaQLOM1s
         zoXAFLPLprXnSlzxE3uJ4QlgARlkMNxuFnl4H/LsYbgsNj+lTuKFaVjfTPHx27xZWopd
         eqKEobpNl58CJq41k6Y85A+mwDmhZdhbCLFZGt572rJIvnpnwjA2HwKFlfvK1FGsM+GM
         z/ze13kOAbFSn7UQld8dcYrf+vBRq297m3nk+tXkqPHfZXJYWUKLALvqIZHHneOR4WjQ
         uf4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443045; x=1798047845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vp7MvhHM6GprmES4R4AmTOeqSxHO7nJ2i1/rALPXGdk=;
        b=vpMO7ii2GZx32DBgLYSwRTg3BiKpCzsh+tmgcKUP459rvD9dKGKXX9guiAla4zlvFM
         n+PGOQwHPvJ7YG61zpRbb4n4XyRf4ccpUDeINKjyi7lxBKf0iN5A5bEMxdV6JQlXGapF
         Ub/55aen9QW6ww8Zbxa5fsnlAIdN6qUnbbqoL2i6aqXucLn3qXv/HlTIWBVdnMP9KwBc
         g3/TXk6NZt6O8d2NIGapDPPRKrjr5hIFq66u2zgxKjgyz8sDYyJ+I3Gek7V2lx3B8WVk
         kkPkqlMXSqzaeUXTijY0FGjJSA9Zcl2hfN0pjwk5QwtdRlh1fMiVoafMRTyJ+lB4/nVI
         Yvnw==
X-Gm-Message-State: AB4q+uHW002CCXmZpTwwn0RvhAwpRHFFTEikAtUBqiodoltAxHDGoowO
	JOPA+Nxec1iOl1spq+lgJlc6iE1C4Q+wrwo/zXh5hRyy0JlG+6vuOQdsfwNbYef/mJM=
X-Gm-Gg: AZFdTZfD47TDI07xH/EdLY2loiCeFY7x03C9TKjnrirEzfp80tinuy5L+ecwt/MKy+m
	O0KN849YBUvbvxu9dZxWBfWVALmoFQqjFDfhxSK6Nh6pRCIPaz5Tt3XThqjrQszVgs4NfWDqDTc
	6uDZSD6j6bmXVDR+6vKZFuwT8UXa8bBTRuCTuHGV4WChHsGdi89BJZlxx4Vu2q1/qNDEKhMWsBJ
	/ulqK+2p3MZdRdr6nsFIGGWZu9lnfm0a7Glnqp/z9G52wME/N81SY1gfgExRs+HJIUtYtukVdi/
	cIvIX0TAcSza39hAU5JCQ2tey4Pt+6llwZ4Y2Wu54OjDRsIdgqr+/1ZksddHhozAzQID+48zrx0
	p4ZHRj8AFswRXyi+xqkKLCyp+f9L7kWMVPTcDRbYMZJKrQcmIhy8VUiS2tn2OHGcaXw0KySZOln
	IjIECGwcWTDWAmKH9amCQ1qCqE1NLxU00k4JDgdPLKgSh851bMG8NSmbu3MvqonQrZdyJz5Hx58
	AtGc8F9E1s7M558ipyHgf1Du6cXzXrEN4uDPrYL4SOVl8TrwuoENddh68gTv1rRfJOa2LXQZUKx
	mWh1MM6GVEDajVk6aVYOcJQ4NudDS/aWpbhwHJRkHGJlspMMi4UOJxMJ0c+srVBJNQvDxeM3Onm
	JkC9KTYzC8lz3ZMz2VM3doi5PpnfA/+i2heWQTyG4sw2B7DAq55TBzNrQ/A==
X-Received: by 2002:a05:6000:40db:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4ea5c2316b5mr7124728f8f.25.1797443045291;
        Wed, 16 Dec 2026 09:44:05 -0800 (PST)
Received: from localhost (p200300f65f125a08b6cce7510b401125.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:b6cc:e751:b40:1125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm7820348f8f.38.2026.12.16.09.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:44:04 -0800 (PST)
Date: Wed, 16 Dec 2026 18:44:02 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Mark Brown <broonie@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Daniel Palmer <daniel@0x0f.com>, Thomas Huth <thuth@redhat.com>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Linux Next Mailing List <linux-next@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, regressions@lists.linux.dev
Subject: [REGRESSION] Re: linux-next: Tree for Dec 16
Message-ID: <ayLK_VgvwdSZITco@monoceros>
References: <ayK0NugVhE9_u9Vt@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="2u3jelijv4uq5x2k"
Content-Disposition: inline
In-Reply-To: <ayK0NugVhE9_u9Vt@sirena.org.uk>


--2u3jelijv4uq5x2k
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: [REGRESSION] Re: linux-next: Tree for Dec 16
MIME-Version: 1.0

Hello,

next-20261216 fails to build ARCH=m68k allmodconfig. The culprit is

fafe6f4bfbb5 ("m68k: Add helpers to read and write the 68060's PCR")

(from
ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/geert/linux-m68k.git for-next
)

conflicting with

625b37748a14 ("treewide: Stop defining __ASSEMBLY__ for assembler files")

(from
https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic master
). The first introduces a new section protected by `__ASSEMBLY__` and the
second (together with it's parent) is changing `__ASSEMBLY__` to
`__ASSEMBLER__`.

This can be fixed by using `__ASSEMBLER__` in the m68k tree without
further coordination (as this is provided by the toolchain and doesn't
rely on changes from Arnd's tree).

#regzbot introduced: fafe6f4bfbb5
(Marking the m68k commit although the first actually broken commit is
e44feefdf971b8ee26e22fa2820e36c2b579e80d. That however is a merge commit
in next and thus not very suiteable to be tracked in the regression
tracker.)

Best regards
Uwe

--2u3jelijv4uq5x2k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsizd4ACgkQj4D7WH0S
/k7+0wf+Pp5THMspscmxIpwZHzU+m+fhpwAvYUFzlcqJB2af9/NSZCMFdt522mlJ
jXSIkHeRmPKT7TZ0q3QnuJWgvBdpHcH5rzEGivRSRnJ8XhtlvXY+B7HQesFQx0rt
+T3D5jjMlKNx+8PJ/r/3KyhQunOoLV0QU7SZx+P24j9ALCtSwwuN1J9Yao+8P/NJ
AJWx37drGLE1rEiypsxMVcfGFJRY5b9sekVP07uYlYXPMhF292IOwPUKjhaGUbZa
Wg3bCdKJ2mhi4eh/07yt5RG/2rOipphW2v+DlRNGd/xriE8VWAr+LHoB2B7UXR49
6W1JfrleKeV9lIv6AdftJZmm1uw1Lw==
=NWsi
-----END PGP SIGNATURE-----

--2u3jelijv4uq5x2k--
