Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715518;
	b=V+gymSzJy4EEYfoQlhaSBF+SqzcMyGGUeOkLJVO8TVmuR7ATiX72iPgraeXySbITOq6v
	 pbF5k3Wysu/fKUJMRAXNWf7OTNq2XTNgoZ4GZ9TYSWbMFz6YZZsQVv6k5EZnaX/cuD2kI
	 qJ1wgLjSPvUBvrAG3EokKi3wu0InnpW1AQyLTEsjg0R3fwD9HNP1G4qZQeDK+WsWX+Q/m
	 Bw/HsJkVvtO0pCXrgWggsn2YJYkB03NCtwVteuiZUzEzrBML816ILngYTtnXH3CFNeTbV
	 evLgC1Cix3JeJzy4oIM7vxHGaMCZLpdiO/jC1SvCA0rX7Uxo0V0QgmMifF6UkTXJteA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
	b=zGlnWZpitV/lJkfds8sadpCCylBsItbJmgebnJafgXvv3NilN5Ec+24jLx2SrIduRA1z
	 UFKeUZ48Ec2wjl+fg/cdLLlIKkmJxGqxaywQyxEiWc/3cuyII3nvTAYQIG1j1nXx+xJRL
	 AFOlMFQNHGIB+rCiuXU8PyZ+UQcH67RLMBck6TRtyFQHcaEybT8VTkMGyTG7M282sL13U
	 GrVb3XeYFIG8uu6xo93Z7ac9OUi+pwVElJTTiykIIgPI2RAF6SRk+wKLeAkoxZTitW40t
	 JFampNR9sSpHuyFBvb8kQvwAjezLn+GWf7MO8APQImV65bibD5lz3ccPC59euod3cQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cuNUS7XD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F5F606A333
	for <linux-next@vger.kernel.org>; Sat, 19 Dec 2026 21:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F5F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cuNUS7XD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so30250295e9.1
        for <linux-next@vger.kernel.org>; Sat, 19 Dec 2026 13:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797715516; x=1798320316; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
        b=cuNUS7XDtFPbT6PpxVkZ6/DFDitGda/cW17OCkZkSlFaOENQOj1tVRVkvTs7BVo6pT
         ntQlmiO7dWoa3P4AR6LzG7c2GZhkwKbhCuoiYTUD0WZ6YqiGXgrEMtukc/WFwhrScdle
         Us69C9lPXbDfWfuhrRB1n7sHBRSL/T82v/DpAiVHF7y0zMuBeXNRbbwiyVr1QdKRcgi2
         oRiUoDCZFaqMQFohDLUOj1fWtZA4HhUnO7buYZm3mUR9W1XbjDyQQ/e7qEWt1cYBYOzo
         OyUYCY0PMtiLBI8ZTKVlv1g6CcftHQ05kik/lWFr54YctNyxE9kcxc8cOvxql22liE0g
         43ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715516; x=1798320316;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
        b=geNKwllVm8b9gJaDmAG12zcx4PB4Pe4x8Rs6/xO99E+jI915C24WZU97mhhQRenKRg
         2t1KmqJ3z6xXHQh77ztMcwYowbjbS/LHxBOsc5amllVnDjozu66FvVCPf2e9Qq+GFB7X
         eF5nK/D1fbA0loEYJ/MTWIbZPxpUJq+SVYXBmf5t8gAQuA7PXtzIk49V5YnvxwYRBGzW
         efR4MaWLaPq0Iajyzm2vWx8tGi8OKT3Y3g4W8i+4kg/aru5+sIby5qG8hYQvEj4Xa9uY
         dWILFHT/Yze65ggs5n1KNTTiTkXZBXi2xndJb1qtm/az4rqGiRSS5w4/WZdY7yfXA9rL
         8zoQ==
X-Forwarded-Encrypted: i=1; AL+hErEB+S3ACUNbOQFrSZluKTYzFUAro/zMEtN7QHum7HNMyTGht0aVCbUlVoXYGzjJey0KtGFOGUf0pHyw@vger.kernel.org
X-Gm-Message-State: AB4q+uFWJIU7xnLxCH74EO7CewHs5WppoK1OU56DS9UmCmRh3THFzYBU
	Nza+LucYQxr0vD0VuLx/lLuKYol2rLPJiTDEeGQvva3RrqxnXm8ss1uQpLMjZhAe9DXSw40QQXo
	HZQ42uLA=
X-Gm-Gg: AZFdTZdMfhsBRfjHK2R6tIyaY8rFjWCScyEJ3PNdXWnIqkhT2Sj6yN0LkvT6Q87UsI5
	Gq+SLqBEWS7DWuoyZ+W8Fi2kiK3UmHRIp+xqHmC2dhn653SwNtBhr0MLUTGkOBYx/WS7N+oKNE9
	CgvPfB0cu5/PlmvgYp4VJLTJydrmZOChhy4oSAtkwnojWinG/duQMAjX8Z8wqA1BagFT9lSieoX
	wq9nxcRjLHeDSUOrwGgXIjIq1IMnyRRbwuOQ4PACKaEIiuv+83Fd9Gbp12IoJR/174FtV21mINh
	tOu+pIR1VXfzb+kkdt3NgEpNtmnEWFlB4HbEA/8PmzidvWLD/aBkUEN2PdymdQjKLZPWzB3UpKF
	dtbYtSd1FdOswLkGUcjsiCqmPzLbJ6JPLDgetqZISvmUqYU1PJlP3JsfAnKj3enoJIz/VsX6Kn6
	37LBCH9vQBWIV6uUccwgt0vmAmPB4qdiNbhEGVrozr/crMksXLfmb8RriwRB1FUtH9PrmpWv3Zj
	DGFhG66EipUjDGcL7xeqAL6xW/cHn4aXesvq7SncOwKrbQ+e2/lLsR0FdMDc3LR8r7t0re2uzYR
	PL/s+CwO7ORNyvit07h/EUyJ2BM/+kJhVkpz6vbHPsYPXyk+A49ZxFg=
X-Received: by 2002:a05:600c:3e0f:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bdb256ee77mr45135735e9.27.1797715516216;
        Sat, 19 Dec 2026 13:25:16 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e25sm5892317f8f.7.2026.12.19.13.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:25:14 -0800 (PST)
Date: Sat, 19 Dec 2026 22:25:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>, 
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-next@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
Message-ID: <aybyQT_cgnMCVjXZ@monoceros>
References: <ayaW_d8BYlI9X970@monoceros>
 <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>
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
	protocol="application/pgp-signature"; boundary="6ymlnkw57dkllogx"
Content-Disposition: inline
In-Reply-To: <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>


--6ymlnkw57dkllogx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
MIME-Version: 1.0

Hi Thorsten,

On Sat, Dec 19, 2026 at 07:26:20PM +0100, Thorsten Leemhuis wrote:
> On 19.12.26 15:49, Uwe Kleine-K=C3=B6nig wrote:
> > starting with commit next-20261218~57^2~1 =3D 664c6a508d93 ("RISC-V: KV=
M:
> > Introduce gstage TLB flush and yield callbacks") (which is also in
> > next-20261217) a build failure is introduced for an ARCH=3Driscv allmod=
config build:
> >=20
> >   CC [M]  arch/riscv/kvm/mmu.o
> > arch/riscv/kvm/mmu.c: In function =E2=80=98kvm_arch_flush_shadow_memslo=
t=E2=80=99:
> > arch/riscv/kvm/mmu.c:210:14: error: unused variable =E2=80=98flush=E2=
=80=99 [-Werror=3Dunused-variable]
> >   210 |         bool flush;
> >       |              ^~~~~
> >=20
> > #regzbot introduced: 664c6a508d930cafd9d3c7d7d63d693eed30a180
>=20
> FWIW, there was an earlier report:
> https://lore.kernel.org/all/20261217183907.GA599975@ax162/

Ah, Nathan was more successfull in identifying the thread. (But that's a
bit strange though, the offending commit has "Author: Anup Patel" while
the patch in that thread is "From: Kyle Zeng" and has a Fixes line and
more people involved in the S-o-b chain. =F0=9F=A4=B7)

Thanks for identifying the duplicate.

It would be great if the commit log referenced the mail thread where it
originated.

> And Anup Patel afaics provided a rough patch for it here:
> https://lore.kernel.org/all/20261217183907.GA599975@ax162/
>=20
> Ciao, Thorsten
>=20
> #regzbot dup: https://lore.kernel.org/all/20261217183907.GA599975@ax162/
> #regzbot monitor: https://lore.kernel.org/all/20261217183907.GA599975@ax1=
62/
>=20
> > The commit originates from
> >=20
> > 	https://github.com/kvm-riscv/linux.git riscv_kvm_next
> >=20
> > and as of now is still in that branch.

And additionally that commit is part of
https://lore.kernel.org/all/CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0=
eMyQ@mail.gmail.com/,
i.e. the KVM/riscv pull request by Anup to Paolo.

I'm surprised that a patch that makes a riscv allmodconfig build fail
makes it that far.

Best regards
Uwe

--6ymlnkw57dkllogx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsm9jYACgkQj4D7WH0S
/k6AzAf9FPxTHiVOwM3ErhEfp0M+G3sjuRkUehn+OgdVLfE+1HCkZwphpENeulq3
ZZqg5pDpfytI8/6M0kloAxcWEqD5tLTcmJ24gAJoqgnrhjvN7BDofHOW4OuMSifl
v6MfwswqwUIop8ozsGjZ7bQ1n497nN97BI1dlJ/Bn/dqRrjDgalVN9ojlrO38C1e
cn18GTY/Gr0tjdbUeKRCkGScVljLqsNTbw6xME8krmF0sY/knQMUbZ5BBQXPdz9u
5joaapm7DSxDNep7RvQ84/Zn7+7rTE7XAFJ3slkSyQcCL8QrArT4KMX4iCKAdNR1
FNJ0LKo9zyx5gWaDKPRB6VlyQrs+LQ==
=17zh
-----END PGP SIGNATURE-----

--6ymlnkw57dkllogx--
