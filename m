Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527307;
	b=xLy5SLAjcQJIco796yCIIZ4s8UcN8C0CYlrhMylQQrdR6Q0Dmu8XwqoOFYedE15stSWg
	 VsUQgVmfn6dabqhRENCwLWWv7mrx/INyS0GteNUJsSJZZh10slGGSNjgkwf86EmoRdV7Q
	 yEpyEzdBixfnNetJwrtP6j9gFfVLCs1zFvqA4dXxnoEaDbjTS32VE7ruJOOQSn0arLdLw
	 cxChFDcanesLpKnDGdzxxuPUHfevjTi0J+v8m/GG7IutRacUl9g2+54h1JXzFR+hAKY+n
	 LqZ0b0WLFyk+BSWHNEB/T4+kvWWXaQCx0CFJFoOqhAkakjzS6hm3YMbLQmrSRm1EOJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mNZPxu0qDU8SFHvFc53vhKQYaPciVR4oHQ415/O330c=;
	b=ztRMQBROCzbZPpqDtnKz5ldKgNLlQ6LxZ6u3atmbUeSJIL+u+m6ZmU7ch1MWAveVDRIY
	 Xpk2L2bBzmtsklzD3umuMx7SI6ChIBgurJmSea4y+unZ5Yik2pBAgYbEr8zuFWZewjPKb
	 V6z6qKs8v5UCUOyyd4B5x4I+iRDeUD7s0BlrpNP+gjcJXEg2nZGJMw7DhAQ1rVynSQABM
	 Z/fOaQKIOeJLE4Dx6sHRFam7F4uWay5e/1jn133UslB5gKJqjwtJv9fUZm9pEp4o35edB
	 MnYAoN/wTaNtZDIizdCA0HGJG2mgNrM1HPkYLMJAJuvb5uq6/K3Rr6VP4wPyo7Qe/fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFYVykeQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CC7606A323
	for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 17:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CC7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFYVykeQ
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c566b9e2899so191886466b.0
        for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 09:08:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527305; cv=none;
        d=google.com; s=arc-20260327;
        b=VkyjSMBPaM9I9+JWA8gW6ZTO/XV2jKmPUDI19Eh23j1zS8v1XkEIG89AUJYAQmanWA
         5PelronuoVQ6t60fTrR3CIS/wW54Z235ahcGSt+4ZGRUCP1OwTknfRNxVAupyGhl4H3R
         PDdGvEE+d/IzUujGtz7W5LMBopHWXuRxvNTzEQCkSteV1tBch8TrawvXFB6nYbXxi8Lg
         L4AESJQDEDyNr0noq6/FQpSv47vqht/uuBdI7qT1t5hmOLRVn9TCPqQOmHrVh76G8KwN
         i30asxUVArWRRbxdkYmSDpQc93QneM9PJZlLZW4N59k2ZrFG8UrHZq1PqpbEn8GPkILT
         AzgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mNZPxu0qDU8SFHvFc53vhKQYaPciVR4oHQ415/O330c=;
        fh=jhgtASoG1Pt4AsYgDRi0Yw5czmqWuM125P1S/Wtc8hY=;
        b=WvXccmGEu2pc69zXt70Cp4weyOFeDmddgnp1fFQGXjIIof9KE38E6VT1ogc8H5xzAm
         opvtxsRIK/7sFT1k7BzknHrRMKB1bsuTUZFDMydgFJoMGDZDzotDZLoo4YyXQLZOCvni
         Zp2JeawBq961iDknm9BtRmBqd7SS+zilLBUPVmlNny3eI/IePce5tUCy8NgJQ32SCdMc
         EgQ5LGYnByy0bqLTkU+3ZWpdhFcAanV+IjcAvVCVDtBiVMkoQHhBALB787Jfdrne5twR
         GbC8TH37RHRVsJkx9nhyWv645R0xSxPa9T4U1hvoU12n3920n3KK8p8yKQPfZyDMnisO
         FHcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527305; x=1798132105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNZPxu0qDU8SFHvFc53vhKQYaPciVR4oHQ415/O330c=;
        b=vFYVykeQZVJW/HsylGqTxRPT8NUAQbX8IaVpO2TNZnYyqhIVddEYls3J6/FTbxydp7
         sMiNp58tmxpPOeeAuFHzlHXvK6kllQarkVWTQTQXsOQs0rDyXs8s1qhKCrh7xPLUyPzI
         yQnDNSSZGEbaTHEAo3ZwLkNo+YYKmi3n4u2+f01R4lSeDiHjqfQXVBdvnFiI0hx7cTom
         DByt9i5VwjL7iEaVR7UCCNDuIpGN3BDMVChs8IyCshl0dSHSezgpgdnJQwmrYtnWSveV
         dld7BqYBIpk0TCeFIPY4Jx8Wy5YAg4uX3PXBDTDghT4ZlC4ezT2LEyPE+zhsMXTEJ/qz
         6VpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527305; x=1798132105;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNZPxu0qDU8SFHvFc53vhKQYaPciVR4oHQ415/O330c=;
        b=CCm3HwR9PME/J26/Vz55ecv9Hp3hYKT+kS++akJ00LySpT+UlpnXy50YdwKV8OOinp
         l/lHEqGxYJKrcKLG88XVQQOwJBvgUtLO+eI+LnN1j2+pHA1nXLyA/UmiEWrqAfGwDIAL
         2xxkbI1aEMv6q7ZES+W3BoE2mARo1sZGgqxTdz9clI+O+ECZl/NQ18xeMfL8bOggHnyu
         pKISKPdj//TQEjjuS2fTR/O7ya/AiFpY5V9BdAf9cu5TN8Y7LBdoCa6S3idzSrAkvcjo
         Wj8UF4DN9XR3xi7Diy3ian5+lOIm9jtSshO1HOwKtA8xLpX2wh9YfW7EKGw4O8tdfNGZ
         fhzg==
X-Forwarded-Encrypted: i=1; AL+hErGY15Iuo/rjIfZ2z/MvFl6Skqu7pEnsTk+ngr6UCeTPrIGxB8BkBMtwmBJmy4T9tngpdk2plZwfmT73@vger.kernel.org
X-Gm-Message-State: AB4q+uF9buWaHXKKIJ4E4Q3VPVKSTXz4J0rSEq78G/krxmIdvVjBDh1i
	01ZmwsgQz/bRKuUHkg0e5Xl+LWd0JmGYZlEh4An3CyfGQ9KRDTZWSHAqSYPxk3VRkPFlHh0gkkI
	fxHqeDNw7w94MGiayeimGVqaJBkvoTVw=
X-Gm-Gg: AZFdTZecPV9dJ82sCqB8WQpBrDvkrpNIaOauhLSAwJ8u0HT7YsQQGUXyPsdl442BLGt
	O0m7JEMfkDo1COgCaRc+tCDxXaBiK9LM1UNz1JmCbrtnAhtYmBI03ipfG+T+Rd1mQe/9gT9NQ7g
	YXJasf3bin3xHSON0lP8L21nncebRYQMvqG3zJOweC8bvaj9gz4wucFTgHzqQWa9qhEG0ARmf7t
	N48dn/vt6oaw0Ik4/s0WlmirzRQScCMIeY2aTZUKPcOsj49AOCOnBUdjXQByDr6kSZoPGBqy+lC
	8Rppt/Tmn0FPDB6TowoqA7AGDl3H/i6ApYUGPjg9ZNEVDnmm3bM1FrEpwQdsRTJLazemKEnQl+3
	KHOzmCm6NrMhmTVvXy7tK6WusI7ggg/ktMs9Iss2Th0XmlTmG95O8r/vfdxjyXsrcXpLZ6JQIk9
	Be55x5rbmVf4buNTif9sLVAGlB9b+FTSFM1OHFXVuE+lerfVV4/xwO65oRnIwNaeZL
X-Received: by 2002:a17:907:94c1:b0:c55:88f8:755 with SMTP id
 a640c23a62f3a-c56a3764df1mr191632866b.42.1797527305237; Thu, 17 Dec 2026
 09:08:25 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayPvdAOy6NUdTAgv@sirena.org.uk>
In-Reply-To: <ayPvdAOy6NUdTAgv@sirena.org.uk>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 17 Dec 2026 18:08:13 +0100
X-Gm-Features: Aa3M54qD5qyfUX2PEdTZhex90NLq2jn8xAgtUQOYOFA5wsPMMZmJLHyObWZ4pHA
Message-ID: <CA+=Fv5QPSpbJjJ1zVrj_3XOHZ52Zc8wMgP_tCPF_gaXV8bhvbw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the alpha-magnus tree with the perf tree
To: Mark Brown <broonie@kernel.org>
Cc: Arnaldo Carvalho de Melo <arnaldo.melo@gmail.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Matt Turner <mattst88@gmail.com>, 
	Namhyung Kim <namhyung@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mark,

On Thu, Dec 17, 2026 at 3:19=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> Hi all,
>
> Today's linux-next merge of the alpha-magnus tree got a conflict in:
>
>   tools/perf/check-headers.sh
>
> between commit:
>
>   916894832f20b ("perf regs: Add alpha support")
>
> from the perf tree and commit:
>
>   d2e9d78b903df ("perf alpha: Decode ProfileMe raw samples")
>
> from the alpha-magnus tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
>
> diff --cc tools/perf/check-headers.sh
> index 5e4db2a693769,de66bb1487549..0000000000000
> --- a/tools/perf/check-headers.sh
> +++ b/tools/perf/check-headers.sh
> @@@ -37,7 -36,7 +37,8 @@@ declare -a FILES=3D
>     "arch/x86/include/asm/msr-index.h"
>     "arch/x86/lib/x86-opcode-map.txt"
>     "arch/x86/tools/gen-insn-attr-x86.awk"
> +   "arch/alpha/include/uapi/asm/perf_event.h"
>  +  "arch/alpha/include/uapi/asm/perf_regs.h"
>     "arch/arm/include/uapi/asm/perf_regs.h"
>     "arch/arm64/include/uapi/asm/perf_regs.h"
>     "arch/loongarch/include/uapi/asm/perf_regs.h"

Thanks for resolving this. Keeping both headers is correct.

Regards,
Magnus
