Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279972;
	b=c8Bn2XX4bYL2y07b15l7N+oXJLVqrumgt7UgiL3mXCwvLNEtgd0ZJZYwBrnqR3LChYrI
	 Y65Cg6EHweb06+/O4DYlHibWyZ1DA8JHykWXFCirNFPb9uT4XQIhLTKibvXVAZTica0I6
	 Rg5wF9sDxa485wcUU9AUsmlxyosdjbiax175FzrO1Ns9JpRaEiCCllDchxjapl+n1XCKQ
	 SltGwwD2dee515vLeV5AaapqJh2jTPMf8OHykSLkHnjHgWo+7MKSpTXrOGDs/X52MC8YC
	 U+FeqRYL+fzRwNcVmyMEMvTev7m0zfYCpLBiykILp5thZ19knefUmlsMBkmb8c6uKIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279972;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	b=AUDMyM4Tk/IhQ4XsQ28cQMcYq+sxk9YctOKE/OsKIlwieI0IGzHj9GhZSG9uzjRP0Xze
	 c0TsKO7SxDB22Rd362kyftxqxr3DBH0oyZODunpmPN/HUHPjWegaWC4/tBdlR9vaPEUBs
	 oIi8QessDikeRawj/qsjH90a2qvGPaBNYOjSfR3/c3wqEzQp/dEWdpF/XhCNtKedYG+eg
	 e4vtbL/y9Dv1uwROn1boCNEDXOBLFuemlKeOcx+ASdp7Z/zO9fBi5cS7FoHufKAHH3ZQI
	 xzxWypjzMeoehhE596ECzajfslaJhjnlGsiCMs7fDgJKyj95/9fGGcXL4qdM4BdpCMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKdotlku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAF9606A324
	for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 20:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKdotlku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFF0B1F01565
	for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 20:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279971;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nKdotlku1naEuSfRo7VTt7UDAmNgUZQdsOlsBimoUHuMrUZa7XWAZA045CpRu0Kts
	 w4mE9nxztfgrRnNFFHPhhJaqPC4xZDW+INWFMngkerYxtfO5cFdUkcTv11KCHqslbE
	 Iqu9JIwSYIHJ2rKYH8GKvwn/pEPDFKv8OLxvyuMwf4hrsqu96U4bYh5ONR5bvextpU
	 jXRtukbnuAM7g0SmX3bCKrv0W8shBP4rodA1x+1wCvaO/yJdAH4fIGwVOy9MlkplAP
	 R+RmXKyGcG9StcMwQNzcgnaZmiBokw0LEYrAfxg3z8AQpzfHvNtQ/JY/cWgVE20x3b
	 h8W63QujIRs3A==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso2632197e87.0
        for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 12:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGyImPlWQNeowD/u/rQwgo4D58W9xVeEeDGWeIfc1NWVXQWoFp70vN/C+7fIiBEOo1ibohbapYl1CQu@vger.kernel.org
X-Gm-Message-State: AB4q+uG2vzHQG/tfW57wKEHje5nZW88sSpoAxWGeCT9oRBToBXGdeHsH
	YRC3gOcvAm54YC1G1h0RFswqjiHt/GZOLNMd21BUVz4ME7Sy4gNS6TqBLyB014/73ogBmvHhYCh
	OqKVgXhHjUcHEM9wbLUGsxVXMb7wbiMI=
X-Received: by 2002:a05:6512:124a:b0:5c3:94a3:883c with SMTP id
 2adb3069b0e04-5c51836048bmr2052237e87.4.1797279970722; Mon, 14 Dec 2026
 12:26:10 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <20261213173918.1574091-1-sashal@kernel.org>
In-Reply-To: <20261213173918.1574091-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:25:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
X-Gm-Features: Aa3M54pL6mtZd5kbhpq1xxwhhSwt5JqGtflS5RvFM_qj55bRC36T-EsFWG5Y_rc
Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Sasha Levin <sashal@kernel.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>, Han Gao <gaohan@iscas.ac.cn>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Norman Herms <dockseed@proton.me>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 6:39=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:

> 88af039582e5 ("Merge branch 'devel' into for-next") resolves the
> conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
> per-controller IRQ register base") in sunxi_irq_base_reg() like this:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                 IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
>
> That adds IRQ_REGS_OFFSET twice, so on everything but the A733 layout
> the IRQ registers end up 0x200 too high. It should be:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                hw_bank * IRQ_MEM_SIZE;

Ooops, fixed it up.

Yours,
Linus Walleij
