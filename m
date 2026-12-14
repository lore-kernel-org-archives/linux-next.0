Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280132;
	b=nRHyncaksssnUsP+Dp9D36B9j0/Gt+3m47mynhUHd9Ir0uFhAcY9v//5NOnHkjHz8uAi
	 3uqrjGWKni8m3WvdHccF8uIM4MV6Plggr9A+MwM/Lo1FubMFcU6C1v3lYm5AkpDB6qVaC
	 hnIyV9ayb7zQe2REyLvk+4rIz2HoeQUsEYFmk+/UuoJP+muXxFeipPQ4IJ/4uq235A1NY
	 tTwIvjQJVDPqhLDzV66qgPu+V842+R2kjp3nzsMi8odekTgX5MAFPIKY8zSYYQvhLXmIn
	 ItBSCPcPZV8dvPygIMjr/metYkXZ6W5vZm6T63pobleNAFTJrcOJNBZEWI0BDTbknfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280132;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p5C2AUbJEFHPig4kZEX+V45zCRD1QYyBPxcGkH9v0i4=;
	b=K5+MLVHSVYZ8ZYLLl1lCXLWzO7GzxinstAIS3WlAIMUtK2oJIQhz2yWs1GJqllrK4bOn
	 2a788Fh/TS3i5oIEhvsqYJQs+13ORvcyD33y9LBmjgrImqhvWQBlDXu2urfREGPak+6rb
	 qapPMYMliwMS8xwUXs9OGc31+wqGgWsfGlBrfsQ/lhMPxAc4/5kFzV1wC9PiGB/IcO87z
	 9mTZTgfW5mwx0t/eOZYJhofgmJG3N+E4Vb/gbVAgCgOWc7yOCbOfD6AagEgCphEPSe7OI
	 akDcz2S+nKxl3zITflbP6Wi1ib7zOYXIXgbjki7H83Z8vLqE/q7lDRLRRZco40vJApQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioEN4nb2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C755D606A68E
	for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 20:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioEN4nb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A47761F01574
	for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 20:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280132;
	bh=p5C2AUbJEFHPig4kZEX+V45zCRD1QYyBPxcGkH9v0i4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ioEN4nb2Qy+roOs8XeRTPEhnbjwMzFFXs+P38w5YI/y8FabGAL7hm46ji8x6l/tm+
	 ZhssV9YzNpmGJjSHz6zmih76PvRQhLmxWcA9pXeD6R0x7pzyZuSXlYgG+g8VREKfNc
	 EkSFpJrtuuEPrL4soFhgnoGuZi3xgcS7RUbzQUez6Qntwppp7WRbjvI+iM5Wka9Sq9
	 npzGyBfTvSnVTJZqZ5J5yKgsLRW1sBlnupm7IJXDqDz9PyxG+YIFO0DfcTDvIC1j22
	 l/bp7U+6GnxWMZ7kTMNX3osbaVzd8VPVAF7367uSfC3WRE8lI/XTJPDMCJjA26/qJa
	 CJoH9cTeMK56Q==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be4fea434bso428550e87.1
        for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 12:28:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFLSnrYi4pxKtuuqJinW9jQXBb98SSmgk9RyPdqRES+4zBFR+EU/HJ9+iRpdhfjt2jPs4GuS9DIUUn@vger.kernel.org
X-Gm-Message-State: AB4q+uFrnSs42FI01qXVYzXaDihnH4ExC9TzqSzLF4yief1drswIIY8Q
	iG7Rf/dNY7S+abEEl5qQsHfHaNSk+YdomSscQ/+NJGmztLV8f80+tk2Gv91pNhGfdPE5SZBDXRy
	RX1RQc9FZMtEmg3mtKSf50EDY/rt3uNs=
X-Received: by 2002:a05:6512:407:b0:5c1:4ef6:ac11 with SMTP id
 2adb3069b0e04-5c53ef3d774mr28766e87.42.1797280131421; Mon, 14 Dec 2026
 12:28:51 -0800 (PST)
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
 <20261213173918.1574091-1-sashal@kernel.org> <20261213202551.3974476-1-sashal@kernel.org>
In-Reply-To: <20261213202551.3974476-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:28:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLnQqLZ9XFoYGCq=cDpJpFWZjFW0Yczs2zixvT_cZObZAw@mail.gmail.com>
X-Gm-Features: Aa3M54roSot1c9yoCM64_SgOxeO1z3Od27FJxnWeSQZiKhyIOEmCveoeJ5T5Lco
Message-ID: <CAD++jLnQqLZ9XFoYGCq=cDpJpFWZjFW0Yczs2zixvT_cZObZAw@mail.gmail.com>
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

On Sun, Dec 13, 2026 at 9:25=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:


> One more thing in that merge: allwinner,sun55i-a523-pinctrl.yaml still
> has the conflict markers in it. Under input-debounce:

I did a classic: resolved the first conflict and forgot to check if
there were more of them.

Fixed it up now.

Yours,
Linus Walleij
