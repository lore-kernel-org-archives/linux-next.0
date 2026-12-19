Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691782;
	b=a55Xw/+R6/Jl8JU+7nc+fMjqAByPTsyqIcgragFS47fGQAyCSBo4KUMaqMvVW3OZtCK6
	 FMTLJmwAoNWN+pBOiJlmszptT18I2Z6Z97fEmZ8lv92BJEsb6y+zC2G2WtoON8o/A1BrM
	 sa57c7/LXR1pHRWCXD9rY3k76txlH3R2yDxd4cfcKKtoKXLAT+YxZTuEWU1swrOpA5jN0
	 5YhPadqoLKhYfsOJGDapTIPAoFq7FkgcgorbTVc5rdo+ivBxMWcXQhVpkXI77vPjqmWWl
	 nfYtw2KHEuoistAG/KLsZk3Gsvdq4zM5vIRhsy10gDY1k/alrl3lxxGMvK75tuBM43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
	b=KP7PItVoyWJPwLIkYU+C0luPcR7Gu+FaehJnSiWBk6IyCErAv8UOzA4feGGkIYX79Ohx
	 ohsqJrQ7/wWh1JAHtA4W0XS4ytLZ/dMrppduk7RRarNRvHq4RBHf+aj8gCokzaaK62JwX
	 xs3QrP4Lf3vi7YnJ72WdCY0cwrkgL87EAuXaR0/Jj6Lszua9bY32IwDg6g1XRsZzfNTzG
	 zNnw5sMFwn2N+XFEhJSkRej7f8gcDwPjlblZCtH6+DlIRlkq9NqmdoC8/rnZqqHlu2sRS
	 R3sSikou5nEEGMEn73Ehua9vOYiwDgeDnIXzVOD4gsWqW94cUZj+9Itu5U+5bXz2RvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bWLTlxzS;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C80F606A336
	for <linux-next@vger.kernel.org>; Sat, 19 Dec 2026 14:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C80F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bWLTlxzS
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso187160f8f.1
        for <linux-next@vger.kernel.org>; Sat, 19 Dec 2026 06:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797691780; x=1798296580; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
        b=bWLTlxzS47mM2NjZpqP+HQ+B5zqtIedB/De5T4RGT3v75odQ6dt1oE17J3NTXOWG2T
         a2/Y69A0ljVuIvRDhi7u1Wz0DwW54l52JxR2zxOsvq3DmD4RMXNe7JIxPoKqV6H4YGBZ
         BYp/nX43iWgrbWEq77EkdZ38TkBUP2Dxszc3e83oRXHBA0rWPFYD2fM0ds0tmcIENKGE
         zTBJ5MWRnzGQcq1I2TnMMfyDDmlRpCgrWSpt7gEYbH7BlNmEawrbutnUncCEM2nsbMvh
         N+CI8hT5tjRFBGDLcTASOnj3Go9xNPbcRvpL1wFhaOw6TZmh+bOKIWjAtYXyhpZAyz3b
         S7hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691780; x=1798296580;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
        b=JGMVka49hw4Dorfd1eORQmeZOAiV9oxFmKlqeQSuCpju6jhdlqE/tVZtA9A9JYEcww
         9bXDUHc6QIPbw+Nm38YfEakFDZj1rEbX0fp8/TX49nMPVsgrmDHZofXqQx1FOfUBDZWL
         ERRc5pEOYJgg/ImD3W0qwvP5ZE/TtZ1Kns2LGeJqJox4OxxE+Y2qfZOx/gu1U6CK3n4V
         lGUHps8Kl9yC9wmkKh7V9eDogFVqBiRcfoafdn7qTmr+TO8PJN9ZMF0T69fdEMrlXKdP
         3kq+W0lG/ByXWKHjtT+rnokA9L8Ga0iz/Je2BeroW5bI0yPn9NzIIqlH9qn6JuBClcSY
         U/TA==
X-Forwarded-Encrypted: i=1; AL+hErGuoNPvVd3WRjeYv7uENa/STKxLH3otkmDkDoMY9qkWuVE+egl51WZk7R6Ry6C6O9jtNsqSP8eEe6sG@vger.kernel.org
X-Gm-Message-State: AB4q+uFNtFKPrxK5NbgsPloeb59LU3c9iErPd6BSSpp6769A8KNcLoLO
	x8NLTZ6FOZpY/oJLKrzxxe8HHoVLxftkJ8QuIqO2vFT/8bjXDrW07LByzWFeai/hyxc=
X-Gm-Gg: AZFdTZe0l0X7ukSPaM4e6zsZUzf21MLR6PB3zm9noHM7isLrzHYxaSV0RnZy07krXGf
	a6GlxiG4V7JMoI2kc/vl6gOstkmQX4GZOPiQgtk7utuATi6HoPF6/TBNdOKERm7duV/MHqTpuoo
	VcFL2zBg5ogIZu2bqzUO/CocP1Kn60g+F1C2aEFOyicVvZ6Sj8+zB2xLxVChsdUK+c1/Dtm+ksX
	F49wYidEpIQK4s1tpULggn/3WVcP50fRgC5P7yWhRyXoIWA3seMFUTPecv69Vbmk6dAOdNa9hQq
	YCJqxxK8qkHQzpKpAxf6cpjqQmx6yf3u/x3d7tncqrYctfSS+NUhsdFV6Rcx2RRzUmqifsN6Xc+
	dFCmGcgxRp4OXmkYkQx6Md69pjgHpikfKtWX8xeftoTyaCWFYTSc7mT465y7a/oRaNaLeI8/G3O
	16y1Uq5atYysl40Z2b2e2ppzCHP/eYDuwgWdrb2tH2S+V8UV3fcPSlDQ6d8J+S7Tc+71GivKKEm
	7ybu6VurVqJKCkT/6vOK0dli8I50C667jNKrUnH38VomssTfJkmw0ncH3qLnMbGi84+UZofaXv3
	NLYZ6zRPVaP5tWDBvF1jmH7/PMj1PWviNgX5BvH2a1LKAAZPy1xY6ZMN
X-Received: by 2002:adf:e18d:0:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4eee38b9342mr3542681f8f.25.1797691780008;
        Sat, 19 Dec 2026 06:49:40 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm4240957f8f.33.2026.12.19.06.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:49:39 -0800 (PST)
Date: Sat, 19 Dec 2026 15:49:36 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, 
	kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	regressions@lists.linux.dev, linux-next@vger.kernel.org
Subject: [REGRESSION, next] build failure in commit 664c6a508d93
Message-ID: <ayaW_d8BYlI9X970@monoceros>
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
	protocol="application/pgp-signature"; boundary="kyhjju4lpvdomayh"
Content-Disposition: inline


--kyhjju4lpvdomayh
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [REGRESSION, next] build failure in commit 664c6a508d93
MIME-Version: 1.0

Hello,

starting with commit next-20261218~57^2~1 =3D 664c6a508d93 ("RISC-V: KVM:
Introduce gstage TLB flush and yield callbacks") (which is also in
next-20261217) a build failure is introduced for an ARCH=3Driscv allmodconf=
ig build:

  CC [M]  arch/riscv/kvm/mmu.o
arch/riscv/kvm/mmu.c: In function =E2=80=98kvm_arch_flush_shadow_memslot=E2=
=80=99:
arch/riscv/kvm/mmu.c:210:14: error: unused variable =E2=80=98flush=E2=80=99=
 [-Werror=3Dunused-variable]
  210 |         bool flush;
      |              ^~~~~

#regzbot introduced: 664c6a508d930cafd9d3c7d7d63d693eed30a180

The commit originates from

	https://github.com/kvm-riscv/linux.git riscv_kvm_next

and as of now is still in that branch.

The fix is to just remove that line.

I didn't find the mail thread where this commit originates, so this
report is sent in a new thread.

Best regards
Uwe

--kyhjju4lpvdomayh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsmmX0ACgkQj4D7WH0S
/k4V/gf/Xzkqa88GNyEmWlv98UUsg5tdvM/fftFW1mLsv0sr4zI7PevWd5RfDkye
iJspcHqfHtr6aqn+bAbHqxHO8iW35kzQsscRSiefjEgFpYMyS9tVvsAo7E/pIaE2
SibxvCd4hszOd4cfCOB/C2JL72GCTXHe+64KvyHFrpbF0Y5MM4mHoZ7GXQxO1Ae+
5s2ofOR59M7fDCw9MbpoeJS0b+oE7H0eVxndsWHvxtXvduQ8pIHEvm5v7A6ipWQR
U9d2034nUL9ZHz7LkJvtejheX+dD7Ke+ip5na+5DyaNNEG4ghXZauOriG/HUp4XB
UYdE5CKd3fgJ9P5mJfXObq8ukDamIA==
=XmFC
-----END PGP SIGNATURE-----

--kyhjju4lpvdomayh--
