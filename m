Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730215;
	b=E0S+yWUgOjiG2J+2X3lHGuICTVHplk6WI5N+V9r7By80mESLsoBAS1APmYw0LlmsCd4o
	 0M6tierlcHfzDC+vFcVX2ZZBb2lt9xXpWWqvxWZjEF2TvzH3n2yb/Rt+tqjpV5xnn5QVc
	 eNshPNSOhZQYYH3J4tNlKfFdnlpk7KT4eDkgrKKz6r1SXlkl1GTpda7tbdQfN96AaOuXo
	 aFkjxHCjDnGr52RLZc5lYmyH11POqgbFQd6FX7wn8ZxNpI6iep3eJqUz59NZS7QTPF6OB
	 /ibIqq5wBV2puHk0tHR5EQARaGKRlKx0KUD2yUXDvyQQv7pCwjYH+sEeriqLLsDEpZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LD3qyceoq/gLdOc4tYXJmnmlcA6AW3PLK5H3ioxEmqo=;
	b=B8jCEm2ILjgOhgwukCoHQpjGV64dSTLpFcX0IiN77EIE/yyynwUMg81BLZtAAFohEPlM
	 tulywkTRxwYZzlaq80igCNF3jSFa0cKB2NryDmnzCpgm0fr5kCZ6Ie+Zih1Yhx8OFUgWp
	 XtaHIFLV17EAhRYZdSi5MrmgLcBQDuNYInBnLKvCzB0rGg2Uuij+/BxjrxdEC0uwJdh0F
	 0zfQ3YI6Y3a5XOkv4k2KRQ/RPZp62fI/pYQJ62PRf1FM9qs2v0z8YabAWi4VkpbXFME7r
	 VcMke/+yvGfxouDdOZafAc56p4XbT8aRfhgjzdCXoT8PEm5pdxXrCvgrRChaf60afeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nvP5oEYH;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9363606A32D
	for <linux-next@vger.kernel.org>; Tue,  8 Dec 2026 11:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9363606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nvP5oEYH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2655139f8f.0
        for <linux-next@vger.kernel.org>; Tue, 08 Dec 2026 03:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796730213; x=1797335013; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LD3qyceoq/gLdOc4tYXJmnmlcA6AW3PLK5H3ioxEmqo=;
        b=nvP5oEYHgS8e8Q7JgytqrxmW2YtsFVnxOgCYOK5qxUcHbaluxaddR3JjtNOVTvtf2B
         r6Uu2H2ygYN2rFRrXLMrPBvYHbhVOvw9W2LYqVvXuqLhbY1Bc+hhmEtNBFH0A6htwQZ+
         06Z7b/M04m52wSr4hSqUUup3YVkQpMR97sB/cl7gv5AOef8ty2/x9Wv/84UAC3vLaHXZ
         nEdmhUaDW3Q34wLmccv0pHOdufAgrzp5ZgQBHsgwNrbRdyrU8f3eZEIVGKG/k6EEchGQ
         4L59fgxQzWYaE/uyxJTGCuxCQ1nUK6+haXWyBD9eeyDNeDAvFhSiHrAgx1m0V1VMXrhN
         hDXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730213; x=1797335013;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LD3qyceoq/gLdOc4tYXJmnmlcA6AW3PLK5H3ioxEmqo=;
        b=n0MCi1MOrZ3QhcN7tRdqS/fTfrLnDMbihHUFbgr4TRgiXuQSPd+BzZvtNyyYK2q+kH
         NbJkun/f2nNurbJKlTLwow5Mwweph48O8cO67Fh4Txz6xWMcXafqNimCUuVxcDoFY4wP
         d0JBS8pSwS2KYFOHOAfhPr6TP1CSgSHEm0WTdN66cutQHd/fmCxyxM3JzCgrRuiliL6F
         1O4xcU6VoFQerI4upDxg7EZ9HXe5YQoKmt3lrr1pt/iRMTPO7MIJpzF3fuVzj89ydumm
         zV/YmJVMULVLG8IhfDOO/vgwu21vICHlI8Fc8Z0ecv5i0HW4hYsLF7ez8ThlRZMlfxzO
         bARw==
X-Forwarded-Encrypted: i=1; AL+hErHal0ccsoXrHlduQIfnjX2W9H47dkbjghu9ZKKgi1IEg9GwJmUTgaBX1v7f8UCaKqBsaXOQ9YmBenSi@vger.kernel.org
X-Gm-Message-State: AB4q+uGIVWlRdXpIAzMHyMDh8lOzI4nHLJCOsp4FQxbJhHjY9d8wkN2D
	4FdyIGUX2g6RwIo28k+EGfiomhzQe2XYpxPYDk8/IDYcz+LEyoBSys3MDYQhk6GitEo=
X-Gm-Gg: AZFdTZf8OpM23R7kedk5VOXrQgzYTyNsX42AFwTfav84HWPcZr1QA+ZH4ThnTmNUImz
	D/3795OVYVTmRGtuvYoAtoeFzvwGbxdG0V/AGxDavlnYGF3no8y5PVjiPwWy7k1WtwW1gVtEu9x
	gt4fAwcmlwD/U/0Ish2eI40mtY7t6z6ThT92jL0GKO9kokJv8OkaMO1ffpCbEKzyJ0N1U1Svwi0
	yrm9UElKjhsgPZKNeRJ0BxfpJUN3xxAB5vXJJWwFrz248k+jUAoki0qrCDM4fFsRdEY18fgKZjr
	WxY8S3fYvwV+dBaZT8/23+E3aUc2pkwHi4QVrrrndcZhqc9gEweQuYYkRVYhLE7nGl96DZMOb5Q
	5jpnzL13mEh0oK4sANQnVBVTbLF1SjcOrED9TFcjwviYhZ+co7hkaoBl5SoSSTKh5XG4aFXY0eg
	+P0M0owADGwjlZxCbSolFgwZR4yip3cO6sM/9KPiR7ueR8sODBdnMgGSRHj8AKtMuwgQwoUCrFV
	M9svtcOg6jdsy7MbUIq/1slNyIXZr2LK7Qtt6fylOStvsfwlRfNmt7se0oiDawK8vNOhZaElZat
	LV1fhkv1ZcctZXIDDByPOeBLXkzH13FHlMv/WBtJgPfxLC9BsAjjWI0CqR1V+S4PLuYXidZNWoP
	Xjggb9E7DOY2npVMdcKc=
X-Received: by 2002:a05:6000:2909:b0:4d4:1345:611c with SMTP id ffacd0b85a97d-4d413456125mr22158938f8f.2.1796730212998;
        Tue, 08 Dec 2026 03:43:32 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17302b07dsm30137913f8f.30.2026.12.08.03.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:43:32 -0800 (PST)
Date: Tue, 8 Dec 2026 12:43:30 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg KH <greg@kroah.com>
Cc: Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>, 
	ChunAn Wu <an.wu@canonical.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, linux-serial@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <axfs90RheYB8YSlU@monoceros>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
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
	protocol="application/pgp-signature"; boundary="pzlgzt3yvgabqgb6"
Content-Disposition: inline
In-Reply-To: <2026120839-debunk-ducktail-ce82@gregkh>


--pzlgzt3yvgabqgb6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: linux-next: build failure after merge of the tty tree
MIME-Version: 1.0

Hello Greg,

On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> On Mon, Dec 07, 2026 at 03:59:46PM -0500, Sasha Levin wrote:
> > On Mon, Dec 07, 2026 at 05:07:05PM +0000, Mark Brown wrote:
> > > Caused by commit
> > >
> > >    d3b245616fff4 (serdev: handle devices without an ACPI or device tr=
ee node)
> > >
> > > I have used the tree from next-20261204 instead.
> >=20
> > This is a semantic conflict with the kbuild tree. Since 3727d0f61858
> > ("devicetable-offsets: Include the needed device-id headers instead of
> > the catch-all") and the matching file2alias change, scripts/mod lists
> > the device-id headers one by one, and the new serdev.h isn't on the
> > list.
> >=20
> > Adding it in the merge fixes arm64 allnoconfig here:
> >=20
> > Signed-off-by: Sasha Levin <sashal@kernel.org>
> >=20
> > diff --git a/scripts/mod/devicetable-offsets.c b/scripts/mod/devicetabl=
e-offsets.c
> > index 1ff2fdac71eb3..8aa00a2cd32ed 100644
> > --- a/scripts/mod/devicetable-offsets.c
> > +++ b/scripts/mod/devicetable-offsets.c
> > @@ -43,6 +43,7 @@
> >  #include <linux/device-id/scmi.h>
> >  #include <linux/device-id/sdio.h>
> >  #include <linux/device-id/sdw.h>
> > +#include <linux/device-id/serdev.h>
> >  #include <linux/device-id/serio.h>
> >  #include <linux/device-id/slim.h>
> >  #include <linux/device-id/spi.h>
> > diff --git a/scripts/mod/file2alias.c b/scripts/mod/file2alias.c
> > index 0f1c93e8cfe80..fbebd441f275a 100644
> > --- a/scripts/mod/file2alias.c
> > +++ b/scripts/mod/file2alias.c
> > @@ -162,6 +162,7 @@ typedef struct {
> >  #include "../../include/linux/device-id/scmi.h"
> >  #include "../../include/linux/device-id/sdio.h"
> >  #include "../../include/linux/device-id/sdw.h"
> > +#include "../../include/linux/device-id/serdev.h"
> >  #include "../../include/linux/device-id/serio.h"
> >  #include "../../include/linux/device-id/slim.h"
> >  #include "../../include/linux/device-id/spi.h"
>=20
> So I shoudl apply this to the tty tree, right?  Let me go do that,
> thanks!

Well, not if 3727d0f61858 isn't in your tree. I guess you're aware of
your options, if not, feel free to prod me.

Best regards
Uwe

--pzlgzt3yvgabqgb6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsX7WAACgkQj4D7WH0S
/k5a/ggAj4HfkzjIZpEQo+S3oi55keoLGgvYk/mzvr7tfaDlAP/+49gl1M0SzLXl
GpP1RNTkCi2gpSvqQc0a6e2kqAMAAt++c3r4AXvXX6g6VelmmhywH6gGTbnbXxDO
BE8mow+R0J2rqPKPAytPaoEOiy6FFj188Bqpq621FJVQbSkyVTTu6RScF01gGKbM
wPc2Q3TjgpILORr6F18GrWCm6UIzpgY4ITMGL838ZnS0bDdB5mVpzN4j/xELKcsb
wYprwORgwXVdHsz0/AJvjAhEinXy5izDSWNnMt2xDe6CjLm4Tj6tdfLZXEmuj9EL
gXF9B/9WO23Re4MxbjcBLNf2em1EDw==
=d+UI
-----END PGP SIGNATURE-----

--pzlgzt3yvgabqgb6--
