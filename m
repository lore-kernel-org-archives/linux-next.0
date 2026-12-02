Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232435;
	b=FIq0Ul8MTBdDPCDK2SAG30ToHxFeHmLF+qvp14Wc+3b8fob0YSLjQVpJPt23Jmp9QTlh
	 G+xIW3P3Setf76IaRZ0mCktcEDk8iyQaHE09NZJ0m3UTbv9F8hkzZT2piUhxPLZWpaSx1
	 OBIvJ+Vq3RS1lX7TnR7kwiAhVh29LIyWbLuH2uk89a2CRvhMS2bBtWZ5hqSzssh5sGNRh
	 wSGtBGi4jje5VyYmxP2G5dS7hDgPBLQIbDq6XHrAV3toE+l4Fbb4/EWiLgI/nFxBMCAFh
	 /JQ6hONCkf6pU0OPsCZsiRnRLDp3bc06VqSkgbrErjBIcDjpH3+qE70sY7hNM5p1fVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TXe7REHW5EJOydsRhpB/NKFshOG9NQRRgmZYzznyamk=;
	b=V0JRh55FgNFG+loMUAosx5lZyw2WAzJhcLQH2dguu4IQ9m4XP9+vaZXEToujVRu2fW73
	 +ogoEfzhan94kiyvcEirNFGciUyeu4i2hTqZj1k2j3TSeSpuJlXIJBLYyZxaNWMrzQ9h3
	 9oSZ8XytIScYXFyMfqiPfm8qhpeDoyJyxqdqduS8SMeOUqf+AJDI659czo9wHWUX7lZ92
	 UXGvBVLp8iVYaKy75jPRVUn7UpPpMejESU760oWlWgrvpc4Fe9TZkFsxZJCBSTeGxFbw2
	 rZcUGDjjl34iE8WH9x7JNxNduNkYfg1VTLSZsRbc/d/vhpWhBmlF1eDMfo1LGWFMeyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiqN6BVC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D25E606A327
	for <linux-next@vger.kernel.org>; Wed,  2 Dec 2026 17:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D25E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiqN6BVC
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3adb75e65ecso9183071fa.1
        for <linux-next@vger.kernel.org>; Wed, 02 Dec 2026 09:27:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796232433; cv=none;
        d=google.com; s=arc-20260327;
        b=VZuEBR5X7Bw0nxpPWexOFT74dAb0QZxk2IeIQa9Zd61vdIyIj78soSe1QuXsn/MPEF
         uGmwj6nQTqoD1kHBK5D1YYGEwJpExzcwmH7UzC1hVd2UPmytzjRS76xsm63R/hQZZnBA
         bF4+YwjFYu3v+z5jriet6JduPZGT6Y+tMW5HbioCanWUsf4tNpz9N4iUC8SfXyNWymlV
         mziwOZfXlIo4+zWlZch5VjiH78jytDQOnBVjSxwJcAENLK1rHwcOUTtPNiVioNBZfeSX
         KrCPulIPWNFVzLWC0grIo61+9hXWGfhC5kLTEw5dCpypgkWTG3HbNP9hKO/1V1S+HcKc
         /s7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TXe7REHW5EJOydsRhpB/NKFshOG9NQRRgmZYzznyamk=;
        fh=2gruDdAs9/kmWplVGc4oOip2+5ycHoIAizsq96MH8bk=;
        b=nXm2LE0p0enn4mDEawDpronUiPpbsYsdSWP9IPo6NB+OnQsK77Ub3f3z36t8G2hSbd
         DwEENjQKWmHnP9fiuRvJroCnyx1QYow6YXkbPpkSLDX7wpqHr+S9TpH+9O19kSvWmpwY
         +vIVu1vDLROZoXPjpVOr0YBaRvKEo5GDCM5K+mxkCRfy+6p7dUzGPKGj8BrI6/Y8lDsg
         geLrKaBHzfZaaBacVfNQXP8d/We0f23p3X442yyZ+3G0Dcp6T6xc9lWkfmV7PV1L1feM
         I+xqa1W0w1JIRNxRogugACUVja1RxBGQnYkd1S/lQ8H/S28g02X9dsmj6RqbDOU7L2h0
         8iXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232433; x=1796837233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TXe7REHW5EJOydsRhpB/NKFshOG9NQRRgmZYzznyamk=;
        b=wiqN6BVC9GGjNW48/HN7Qyem8u9FvDMIXtj/WCTm6h0qTif7ew0biJGBJNRni/t+0j
         clpJ+Id/kqfcYuUvyj2afMwug5EJehDtAkH60Y44GjTkuYkxKi08HLNQPiVJ3oLO87k5
         6vtPBRyhE/M8gmaO/W+d/XM+UA6rIMb20oWproW9OXE+pu0H2QVJsUS/0kXNjIFzrKtj
         sQe4J/T9LKXA6QGpGMkV7ZteuF87F0pYnDc1ekFIYGZUqV2BebZJD5dSrvXu3dRsZe7S
         yhGMO+XCv12gNrMogfHP/B36LGTQNlSqany4Pto9tK2C2+J3vXiSLqpkmBqoKSxxlUzU
         LKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232433; x=1796837233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TXe7REHW5EJOydsRhpB/NKFshOG9NQRRgmZYzznyamk=;
        b=wAZ5z+a6XTcP7l/VDEg2M5YzFVO36uVcAOH/Ry6/pmfkYvke7W1VLxGYO4anpAGP0l
         MnCYjYI3k/QC4Ov5mhRVIENpTO4SHHgBqYFFR0kUwWMmp0lQIwu7SMTY6BmfKbutHSOq
         up5gspoEzdOtnxpHa5PoEsEolH8ubFJnSI1J7Mmv9CieV5VTxKDwwETXIPKnj0Il7Ctg
         2psN08P7lJt0d9FJOfe+vXHQPfemn4mpKQT9Ea7dthdk/5B8NhtbmhwFZjYWFNhgh2uq
         lWh7/TeXauS/RBZghMgptRbtP/OCaalVEMlQAG8CdLgQLocpqi0ek4/CEvzvhTIYpDPG
         VW/Q==
X-Forwarded-Encrypted: i=1; AL+hErEDcNixrnSk2+e7Ws+PtvDAM+T15kkU/A15ySibCMVVrJPbaN9j4cGgw68Yd695BJTN/5WzVyP/v+mL@vger.kernel.org
X-Gm-Message-State: APuU4Z9SHGP7gDP59geLH1MqLILgTz59bBaeysgU/qg91670armuSp3/
	GzW/ikKoTDvYuRmbjJEUDUFvjzySVkO6tajggzSPwvhFJOQtvdlTX9EuMBt9f+RyzfgkH5iORfA
	LoQ1VhYd0ASq/5J8FRFVrRm6rJpXJKdk=
X-Gm-Gg: AZFdTZf/nJyJaUhRRiyaXjOb+oAF3VNW7WC+MmzOJRFtzQHp5hpauCdrG0XGCsERzKn
	FIzItLUQmi4uXmgankld48dLMfHrTrrffe5WAwwSAHNHHB6YK2MyIcdOOtWV1PzzGgsbiwnK0w8
	mnGee+5+RHAZ/fYVib7RuKIPqugt85JKQwzkRZzkfCkaSoaANUXFLnW8Et2VEWqYwMr11VZEBFy
	7U3+J+yEOALT42wqO+72l8c0urJj4iRzDtqTLnF7qrfMKlOSJTucyB4mld3gGeWqB9CUl1CR3oq
	UiH2jWiyXQoCWOt4GXwIWmlVgKKXpTOUcecavVMnpKO46s9Z1ABrcxeIE0TbyT+32l99hJO9aEr
	FWpg9In38pHybSC21QZXFV4a0+iGMdC5XVNBDr368uC9v0YVPOM+D3/KhybsuQl8vS9gjfTOtk2
	W8UXOlRe7fC74AB85GsjC22kaulCdRsi+Wd9Fljc4zMi/nZKjENNXn1xNTh/a3BdGu0sd+jUcFw
	FQGU4SgqAcPcpG7ycusqfChKaz84Wg+JS0bAfQu7Nbm4wigQLn4PE19vladUwNjATDUcsJ4MQ==
X-Received: by 2002:a05:6512:6718:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c1bc55528amr12101328e87.0.1796232433239; Wed, 02 Dec 2026
 09:27:13 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axAbqV0pePZWqctY@sirena.org.uk>
In-Reply-To: <axAbqV0pePZWqctY@sirena.org.uk>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 18:27:00 +0100
X-Gm-Features: Aa3M54pGr3mcEGxb3cC7zf_I4t68pXMTLiV3NxM9NhqDOxNOn4p3bcHimSfXW8E
Message-ID: <CANiq72nYC64Qy8AK6hQgF+8xdRqYVH4RjW8mzGftFvvTQkRhiA@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-rust tree with the rust tree
To: Mark Brown <broonie@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:22=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> I fixed it up (see below) and can carry the fix as necessary. This

Looks good, thanks!

Cheers,
Miguel
