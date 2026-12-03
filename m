Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314996;
	b=HVAPRJVTJrtBFj1RRqDdFIre6frveu1Ouqp29ygmzPFUzzc7EtA/4lpvQu07+aigrDEc
	 ue7GW9eK7eC4v/efwO+atD91QgxUEmZPqEz9mfWhXSJ8yq7rOu7p/GyKNFn2OYmC8R07P
	 BN11KwdPEAWe3tx9U8bPXLQ2IuL4X68iP4oSA1lri9tAi6GM0+lJ3/COOWyq1D0/lY6aa
	 M77myfTVwpETaMXRjhNGmkiwp3gog9zKFLbDg2mkx1ow3al/k27jEbdIvsG1jooeuqoZq
	 ccTynmzwA8PXP0tEp5xBykNGdZHTyZxcR3yTraqocmGWcFm9xn7QOFgOE9LszCJAcmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314996;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
	b=hXTi8d/m+ow0UCv3LSi9xSt+YfHtQ7UsraXW+gL/tkFDLnn1gmXKDaFWHfJ932hKIeWG
	 nhKrEoikKrahhfdgxcwcdyp/TxgizNsBXlUql2gsEW+6T6XeBKpO+9oqOT/SOYY8Q4Xr9
	 fBFO56ZtMCeI7QMDcofAhVQQLzzXA1fHEYMM1jS0K/8CtYly50/QOUyr9AxBQOax5Wpyj
	 BeyPmKpmRryyYM+pqsKT2hYbkrgDhFUSwoZiftJGTxyKHWOT4mwhQ/eWIg1GyIQT+FzkT
	 HGj1zT3y9Rk51ZqMvnXFCZpRbeKn7BziXLfhg4CjI15QnkLmZk3/HlUSW4ZpZiLDf5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AS184E27;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TOOlzsjm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDCF606A330
	for <linux-next@vger.kernel.org>; Thu,  3 Dec 2026 16:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EDCF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AS184E27;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TOOlzsjm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796314995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
	b=AS184E27VBiD+hn3oefCV2RQ+TVdGE2fXNYoZfTzE+r6PBNz5N10xMppYwGL+2WB2y3tbk
	1WX7hjwZaMoSjH9f7ba5b41Xyn0UyClLUTIZ4j57fwzv1xA0E71anYZa0Db9ekS0Pk/3q3
	LVzs2i94Lwv7C3APLIvnjUMPR0t8t9Y=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-711-vsBzT3XgPuShSBBmxzCAyA-1; Thu, 3 Dec 2026 16:23:13 +0000
X-MC-Unique: vsBzT3XgPuShSBBmxzCAyA-1
X-Mimecast-MFC-AGG-ID: vsBzT3XgPuShSBBmxzCAyA_1796314992
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c41dae9db9dso2782566b.2
        for <linux-next@vger.kernel.org>; Thu, 03 Dec 2026 08:23:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796314992; cv=none;
        d=google.com; s=arc-20260327;
        b=Daf9mxdW8CubdLJsYk0+hYjsjN0Hj4xSZTRoaLY6K1l6DFbthff8ZPdjt7QiXOJbvO
         Z76dUB138yeAkdZFUdJGBKemoq8kQx+Jso3+PKGSWiu28gb3X4o5sXXZ3h37uNbC+66c
         6hQYBovRoaaCBi4uEkpTaBNr+IgcaY5It2X5cy9x+yqm8Erh+9beQh10ci/tjRIIFVF5
         8O4t2dz7IKVITVB1crHB5ztec8PVkScxbOLbAzFjFe8iauoWcNgQU0cMgYx/TOCFAcG2
         T61JRuUVCMbroFGmm4WzO8jMU8odF18Q44nC4JLe0JDtEDIHIPKSDYwNaWwwKQzYUILz
         Fgug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
        fh=O/YTSeU5LFfluiQv/MI28qNQ4Oto9dB1n7mymV2r2FI=;
        b=ZautxVBXoZ3vOPzuZ53VF4YbiXWyKrn1LunSLIPjcay3CCnjV0lCxR4zWv7w5VW84J
         Kjqold/MRlc4DtXmbZwuqKipXy6nQ7Rrlf74TfLQYEzdWrAQrlX4RBm7k2Mgz08Mle84
         XnXy4OwKD8NRda1sL/IYx5ccI1wo4rHfhDeULnk6Tke05DTWho7+fxNLiX306zElfklj
         pxxPM6tc7Jlt4vjZ/lOhEEyLQTs0q7gG1uANWIvcqv5tIlh94NnoyjYJXlOG4k8L9hG5
         Votc6bYVreEjlohn9ikCf5F4qYgVAMEaMdLCI//e1+vgsQKjUn/mtze7kWPhuwlPeTyR
         GEYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796314992; x=1796919792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
        b=TOOlzsjmHpAkTIbQXge76zHv5wXes947qZOcr89cdjRYNTllJf3ThGIQepZdqxEKuV
         47V5YgSLtoXiKA+uo/q1NurC+yggKfBajc3lLwI25Xy5f7VV0TgCw056vchpylF8KfWL
         Wx/Yi2Ouz5mXrma+mdaWEcyZZQedT+1RxduAqkpK+v6KoffcsZgmu6imU/hF0X+No5nF
         KsXSx+iTv/ZABGynXj5hoyk/NNEheY+LuZ6iQ93Bd5r1CK3QABRWDCWdMPJmTobQuHQ/
         9VgQcN3eAfntTdDCLGbFbPkREYQPvu5aFO9XpqH/VMJkOkrDrWwGBUktLyfGsU0+tNnN
         aZPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314992; x=1796919792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
        b=yxNFrNkxOkulGLiOu0ccclSskIm/N8EH/Ws5SzSPpq0Eb+rIiaUi8ZPMGaNitUlRXO
         1rJSkg35NLLFtPFvOz+yuigT1Jjrjew4dRRTfbt9mKKD4TqMzUtjqbG2IlNl7ZwRUW6Z
         2PerEhzk/FpUrmHDsopbaSJyCQAu8PNC7GqrO3t+XYyu7EiwWCwRrrdfu4RqtBtkbE+F
         2pI60NM3a0SykIsWzYpSBBQqmt6Pkv6WYoZWiWN5FdtuPHGl8D4VJnsjWPS8cYsN0XsY
         TGJi3HKeknoh96BPbMX7iROV+qpAzOKOdVQirPr7/Z/UF6I6YWrG81xNkJZZ2BUhXb90
         w7Tw==
X-Forwarded-Encrypted: i=1; AL+hErGtsOOhGmS8HnaXG8ErLyCeb7mC/iOtYKcX5nHUrkmmrAT7IPB1V72ipX1mHODwelxPR6M4nYu6se2g@vger.kernel.org
X-Gm-Message-State: APuU4Z85fBYsoPF9yt5Ox32c2xgRlZ50tEr+Myt7pgQZsBqDIoBblP28
	d6HYJHh9OPvBwW59GL3YBogCMDlj1JbFpCLH9WENaCcoyW5J5CSDWfj8y52UTc4SaIzrDFHTNLu
	Z+BW0zx2ac/mdB7i/oSm6xGGPRNy6VxEOF0wDq/I70ub/KnSxo0XyTltRL+QnlTyzYLasaypZvo
	GFk0P6yeVuhLexC1o9oRxREVyZGsUfHFFCMVvj4A==
X-Gm-Gg: AZFdTZc0Se0OhWETB7ssaECG2/F9WNf+OpHp33T09Z0njDm2X4CgKblvjUihmReKZI9
	KDdGsoa1DxWpGQiaIUcj47vkXgbkM6KKR97JoCZIjr+Fw30/ahVCltYZZNC9OWJBEqiyiaiUGaQ
	DYe+cQBt0eU3ciSEPtOdTkFKSGF/yCEJeG92r+oMFeGS0z0DwbYVDNmkuVY/yoL/QL40juuS65X
	Ff/roO/Sk/PtSQd
X-Received: by 2002:a17:906:d54d:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c51cbded0bbmr2179316066b.17.1796314992022;
        Thu, 03 Dec 2026 08:23:12 -0800 (PST)
X-Received: by 2002:a17:906:d54d:b0:c51:cbde:cbd7 with SMTP id
 a640c23a62f3a-c51cbded0bbmr2179311866b.17.1796314991403; Thu, 03 Dec 2026
 08:23:11 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axAE9uEUKpfsus8Q@sirena.org.uk> <CABx5tqJ=AOigmM1FXW1yn7mQVV0g2QpyQV+4z2EXDrzP4RE6Tw@mail.gmail.com>
 <ebcbc945-20f1-4f32-ad33-7a3318187661@collabora.com>
In-Reply-To: <ebcbc945-20f1-4f32-ad33-7a3318187661@collabora.com>
From: Brian Masney <bmasney@redhat.com>
Date: Thu, 3 Dec 2026 11:22:58 -0500
X-Gm-Features: Aa3M54pe5uyeS591hF7CDE9c4rJSLI9L91_dJ03c6AOjW2e4f0tq1c7KQfDwjH4
Message-ID: <CABx5tqK2S2fcgBEonUEU0Y-_nih_jakwrmnH7SjFqFXbYmEiMA@mail.gmail.com>
Subject: Re: Missing signoff in the clk tree
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Mark Brown <broonie@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:03=E2=80=AFAM AngeloGioacchino Del Regno
<angelogioacchino.delregno@collabora.com> wrote:
> On 12/2/26 13:25, Brian Masney wrote:
> > On Wed, Dec 2, 2026 at 6:46=E2=80=AFAM Mark Brown <broonie@kernel.org> =
wrote:
> >>
> >> Commits
> >>
> >>    6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_clk_c=
leanup_pllfhs")
> >>    a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into mtk_cl=
k_register_pllfhs")
> >>    2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using set/cl=
r regs")
> >>    4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock ops to=
 mtk_pllfh_data")
> >>    7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set/clr =
regs")
> >>    b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization delay def=
inition")
> >>    efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off sequ=
ences")
> >>    696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register offsets"=
)
> >>    e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related symbo=
l names")
> >>    294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 system/bas=
e clocks and resets")
> >>    dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 dt-bin=
dings into MT8186")
> >>    833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 dt-bin=
dings into MT8186")
> >>    09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 dt-bin=
dings into MT8186")
> >>    3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 compat=
ibles")
> >>    cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cells' r=
equired for MT8195")
> >>    1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cells' r=
equired for MT8192")
> >>    51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cells' r=
equired for MT8186")
> >>    24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top clock IDs=
")
> >>    8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP clock IDs=
")
> >>    afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen IDs"=
)
> >>    3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID")
> >>    dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
> >>    8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
> >>    336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask width=
")
> >>    351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask width=
")
> >>
> >> are missing a Signed-off-by from their committers
> >
> > Hi Angelo,
> >
> > Can you take care of fixing these and send an updated pull? I have a
> > clk-mediatek topic branch with just that pull from you and I can
> > easily rebase it.
> >
> > Brian
>
> Let me check what went wrong with those... I have no idea why my tooling =
didn't
> put my SoB tag in there. That's something to definitely fix on my side.
>
> Will update the pull right now.

I pulled in Angelo's updated pull, so things should be fixed up now
Mark. Thanks all.

Brian
