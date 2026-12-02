Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214341;
	b=lpRsPyPrWerC2jVwTtScC8l6xWjKwjh44yt+WB+hsq+sJFyaxASKkwg3Kz9UBtfMrsD6
	 13e6pw6/CNiCPKbjE7m6qV4Qik5zGavJSSuoZ3utxazun5ukgvrWfJHH7/VWibpQWuOhr
	 cfWMP8TRbIDv+Qzr3cGvZ/a2zgd7xIFO6zQgF0yt1981btGpP+E29k+K3iXcAe/3UcBlS
	 xv3hEwnQDUsa3pi1jdwftMxBS0DucvPR4Cs+SmdWUlE1dHwnTdmr5NnATFfHUWxdAwG25
	 V21Pcww/3vp3hcM829FSg7I9lLX7EwSulgpD/9cjqsbWJIdEBCvnyadLb5qW++C59Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214341;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
	b=JxkJY0uwzRx1FBjEbFN8T7sP3OWP2QkZtqlWwKyvosPXbGJkRoa3jxh9v4kxf/iNCkVi
	 TrvPvrAbj35K0Y34Yk0sMSMN7BBpIQeXqUVsd7wHjr50p4EIEEv6mUktvyE4fVkjLTdq6
	 mEa8nmwCMShzl/iTPyhQnT2IqmY0ci/bWRO5Cjt2AabK4OiCOyNg0VfDVgRAjhcozQG/w
	 nM07I/0A5o86SIjCNk741qiYTVrArJQlGzaAguse4a8Hh4kd3DyaFuwSy50Z2CkEaVBF0
	 6noFOvd8jrKlL0htz+oMh/r12J9FRi/bqf+sDSAiQLOHYIA6LpLQSTmUHdQK33KSv6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RJVGDmor;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qt+2a1Rd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DC0606A323
	for <linux-next@vger.kernel.org>; Wed,  2 Dec 2026 12:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DC0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RJVGDmor;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qt+2a1Rd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796214339;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
	b=RJVGDmorOZSIxiPDvChD4olMlZkHcS4gYgO6sLyHZfbLXal6UxR4rlGTMFngdh5oLKyWOv
	Q/3LUE7f4XoItJmbAemHvhwF7loVQd19yxuQFKY+c+RZApwEPpQkEbQhA1QQIdIMeA5po7
	UvaQZCheC92G/OXaoubr8y9StDtac6o=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-593-cJcFd4IFNkOYWQUci4-h6Q-1; Wed, 2 Dec 2026 12:25:37 +0000
X-MC-Unique: cJcFd4IFNkOYWQUci4-h6Q-1
X-Mimecast-MFC-AGG-ID: cJcFd4IFNkOYWQUci4-h6Q_1796214337
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c514c051a65so1177149066b.2
        for <linux-next@vger.kernel.org>; Wed, 02 Dec 2026 04:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796214337; cv=none;
        d=google.com; s=arc-20260327;
        b=iU9PGNg8ANcfOrfoU1HHBsqusCubSdjzfrbdO2ADovLStbggtVN4UKhjSta38mjcUe
         8NkKAmMGdPn3k3ik9SE9XlMU5+iXhgmgQGqnanF9jFJpHv5fSHW5Yfqsjot7znP3lK+O
         X2co5EzsuPDMvJdNzeMIXIk4Bze4YMZEcgINbTOt+SOj4S2a2YZIG2Qz8j9ewQuWhs/C
         b2aCWE+ly85HCOG20y/7F3Hhx/SMf4z3uNFFOnxwRZDC+T5XJ7mhcrUCdqomEfmXK5FW
         WhQc5MFSQmHJ1mlVJw44SoENQ+7zF6hx2rIXoyje/tap0ykwSV8o7Wj/JeHfaosQLmof
         D3/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
        fh=gwZXQ8+cNQYjmfbja7D4zXBsNU08Ny2peded4LaaTxI=;
        b=DLnZz4leXW+r0rUOCuspGHPNrCDn5IjhDRO1ybB7GLEnsUqvydsr76n0sesn4cpOyZ
         USgF4JMIFwJMfrbusZ1bQu3bBkMkyB9k015wqdULvQg2zOkh6qCqTYk21MKyHD+nRBRZ
         t+V9Fjz0Te25dVTZDY33ypyeV4T/0mAZftQRd1TuUxSzU9V4uCSZicCK6N6GitI3vnx1
         oqEvkMhByG4Hc3jM7b8GUfkNsVTI+raRbQ8w6KI3hGClVt8rP0e0lH6e2XUdH4Pii563
         GDINGmPDdBzJqybPEO2xLggAXNvors2aoyaDXy9JqRRZXxpcWZx/+XXpTQLKDVqCPCgP
         VNhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796214337; x=1796819137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
        b=Qt+2a1Rd7iqj1T++bYbmzCZmhu5BO3VVrNN4kqGQInZpAuvZtGHSzOC9XpGaQSLazD
         yD7NNtLkShKTf1z3Kpsm6tY3lrVNIHRU4L5vue1NsBblQiASpggWPvFS8OtXDNLCX6zv
         eR3DYgr6wMyB/H2x2XChQe6f4Clmtac8YHtlDTcozbb8s8YmMVdXTdbVROpkRHaoz+7s
         i89uyikHAYu0knSfU1h83T2G8p6LkqVfc8kkGvfe935fLhg/WcGfS+7w5/cwiZxuUwGH
         OWE0eYSYlcyD4ce6a1g8COb6E2wS7RQ7pKXlJcz9+5xoPg7CIQq2MOOK777vktJaRXuI
         6wEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214337; x=1796819137;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
        b=0zX84+wMrAFuff75bsV4DfgLYMQRMi70cYsE+JsWWjiBKJ5g7g5ZFay3U44FbW0lcC
         tNxybHQRpxL2lm5p7g3NcztGmzoSXrzjvY9AEk0L4SGt8gl3OtJXTSg+HaC3V0eXFLhy
         0mW06UfkE7xUpSXJjRnhkBEUUFidRQKzYNnCROjEI2fGUHDiazFxJOmdT5SnY5jw0SjF
         agJRTF83jIg7YGWJ0+PuimFk608uDuLXkmhNwZ5qyktCs4xs8BHstibrq/BuIn74lPSC
         UUw3vyz+ZY8pmd3aYTH0w45qH8lLZf6dNlWd8ZH1gze4O2KhxQ7pUQK5VK7KvppJ4jTK
         oCfA==
X-Forwarded-Encrypted: i=1; AL+hErHNjW2uGwi6BCtfzwbs4foDEzty1Uxrv66SqucW/qKniYYgBUvp4q8/L5L3JAmS0sh2mxyzpSWICmig@vger.kernel.org
X-Gm-Message-State: APuU4Z/iPbFsTDZf2TxXmzjE9WQQUR5kaStyPMEqgt6Y96c5Whd64XPU
	nzEL2DnZoro/7WtFhd/RRTaKBDsvvV1sAoUJ9td5FZYnHl2r/5jGiXuJjMnka+6VIRqbsVCUuc5
	wzVJZhThE/YZMwKQQ9KWYCQD1vUedVjOsoSM3OT/+vsNyd3xkxRWlEKdovyOyUUbZXL47LzM/+r
	CgsRJuUaei4LjepbC8NqumdG2I/LxnRXWFFPZz8w==
X-Gm-Gg: AZFdTZcR9iq7WnR/5yxA415RS2P6FpOTzWrTBnPL3+wjXdxCct86k1PXVMsaj2r4Kg3
	CmxxoxcwssyO+BYdfLH8nSx9UYy4AdLiPzOtRV8E+1KqpeAHzQLqYFMygLYnG1NBibKrBzKKc0q
	RP5YGKWPrOAvQdjpydHPe9ekM5acPu+kY5mrwxuy3T0a5I+pAMO/AvHSm0jK8CH8w0qBW2TbXTq
	aRbCg0MM+I3Z9BS
X-Received: by 2002:a17:906:d0cc:b0:c50:48b8:22bf with SMTP id a640c23a62f3a-c513aad45e3mr2499887366b.36.1796214336740;
        Wed, 02 Dec 2026 04:25:36 -0800 (PST)
X-Received: by 2002:a17:906:d0cc:b0:c50:48b8:22bf with SMTP id
 a640c23a62f3a-c513aad45e3mr2499884266b.36.1796214336262; Wed, 02 Dec 2026
 04:25:36 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axAE9uEUKpfsus8Q@sirena.org.uk>
In-Reply-To: <axAE9uEUKpfsus8Q@sirena.org.uk>
From: Brian Masney <bmasney@redhat.com>
Date: Wed, 2 Dec 2026 07:25:24 -0500
X-Gm-Features: Aa3M54qKKuuXb1eW4XXzoz4zSNE_96Wy9FOqBKhRbCHMdY7dzTVRUpbeg6RNSwo
Message-ID: <CABx5tqJ=AOigmM1FXW1yn7mQVV0g2QpyQV+4z2EXDrzP4RE6Tw@mail.gmail.com>
Subject: Re: Missing signoff in the clk tree
To: Mark Brown <broonie@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-next@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+ Angelo

On Wed, Dec 2, 2026 at 6:46=E2=80=AFAM Mark Brown <broonie@kernel.org> wrot=
e:
>
> Commits
>
>   6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_clk_clean=
up_pllfhs")
>   a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into mtk_clk_re=
gister_pllfhs")
>   2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using set/clr re=
gs")
>   4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock ops to mtk=
_pllfh_data")
>   7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set/clr regs=
")
>   b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization delay definit=
ion")
>   efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off sequence=
s")
>   696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register offsets")
>   e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related symbol na=
mes")
>   294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 system/base cl=
ocks and resets")
>   dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 dt-binding=
s into MT8186")
>   833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 dt-binding=
s into MT8186")
>   09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 dt-binding=
s into MT8186")
>   3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 compatible=
s")
>   cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cells' requi=
red for MT8195")
>   1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cells' requi=
red for MT8192")
>   51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cells' requi=
red for MT8186")
>   24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top clock IDs")
>   8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP clock IDs")
>   afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen IDs")
>   3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID")
>   dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
>   8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
>   336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask width")
>   351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask width")
>
> are missing a Signed-off-by from their committers

Hi Angelo,

Can you take care of fixing these and send an updated pull? I have a
clk-mediatek topic branch with just that pull from you and I can
easily rebase it.

Brian
