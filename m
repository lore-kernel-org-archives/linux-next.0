Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074311;
	b=CBYnxJEDbK1Ig/KPd1waCfhgWcnihOg5SztTHOmzFn77A17ul1kHFSTCZdbq37ZtPRAk
	 /NJqfwO7IVsDCKWBFJrM4wvulFS6Mw5se5pa2ZkaQKScVNxvLUAZJou6h0Ysz1L4H0xgM
	 oXBInEIvHvitEuAlH0S0NNJwQFkg8zjrRnOJy+nnjH3Fv55/O0XMgOXVpWo67I9UN1ZmU
	 gK4nZrS1ggt89b6SjPwjhIgGn3J/jmCrO4o1k+N0yaSlPeTLESomXUV70AqTepzJ94+RX
	 QVTwJ98Pc5F80kZYaFLF/c6joip5Zn0AdcfLfR9kQ+SYqjGHXwneNd/ZwjvdeMhEWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LCwNoHM8jPJm6i8r74BABz6DXGAJUdkJa0EeiU9AWrE=;
	b=EK6dk8D1tu10jHRjQNL0BZK9k+9NvPsYDULfv9E92EP/UVUfVvSOpQXgFAsu7vmpbpMG
	 qSKx0YhTvos3jKo8AcJNGTcmOSsitSNMclfi8Vg5rqoul4KLgnxaKNgA/bZRdFHeS4iGA
	 RKWi7fSSv5U86TjNAlYNgJWi5u8iJSRXRV//sDI07Ic+SXvS7B1ybTu7OZmsdPp7D/JRS
	 5xnnH2DpIIpuErEAMm9MjcG82da4+m66VQGZDwweHautuAsCx4n8IKlQODF9RY4eSLaq6
	 mIDoo7d/P2fGNyUMKbwCdMud/WVVI/ddUVoAiQ6K9j6nDZvLM+FULJ1XeGbC6zn+r6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zp00ZdgB;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DBB606A320
	for <linux-next@vger.kernel.org>; Mon, 30 Nov 2026 21:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DBB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zp00ZdgB
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so4343796b3a.3
        for <linux-next@vger.kernel.org>; Mon, 30 Nov 2026 13:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796074309; x=1796679109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCwNoHM8jPJm6i8r74BABz6DXGAJUdkJa0EeiU9AWrE=;
        b=zp00ZdgBpTQCU1RoYfS1VV9Qwq8Be8egzICxQZCdFw5JZZ1H0PneDd1to0g9TUuftf
         M/KnUr1BEx4un8IHWYO6cNKiGp8HSFMXZWlY1MMuJIO4MZiNl3eq1JRvoqDzkcdCbhLY
         ZaZ5ljt1fbKVvTIgF+xdIxPhIwa6NIVJKbD1WqSqcsKWprcF8SF7wtCAIeKVegQwk9Ds
         f6LAY91yUs+7oOPO1/p5hOvJWEAP7qjPEg/t6g9P/ieo09Mq5TO5oSOH/Xqx7ctaobw5
         r6mxSv4qd7nr9Cs7mSpBtTnCK0+856eorR3OAeBOVlW/C+9TN7MGLtu8vhxV1dLt6tjT
         kMiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074309; x=1796679109;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCwNoHM8jPJm6i8r74BABz6DXGAJUdkJa0EeiU9AWrE=;
        b=1TwkmAg+vPzl779I72xSzqJrrjF24/4bTju/uCZIo67V1HmjtwsIlUvEYLb2TomSmV
         oqG2cALONFr3z/Kx1pxqdJcnMBuT4bv9Mbp23v9OrYKYA7raWpIHRa+Vjgg1fc5P9xJ9
         3BS0cM/fvSTb4LeA17unCNoH24Y7l5F4LkM2hCOatEZN3OsKOz/p7EV3PTWVdW0n2xTt
         ctjqjt7mDXKmH2qCp6ROjU5wTvejF3G+e3Xhmjk0u0N4f27vCcX34pnfMzczZeVBKlJJ
         1Hkacx/gbnfh2owDSKI+mSvwJwaRL/Q1Log7XP2UkiZ3cY19y61TcEuwbEkSskjTGFtk
         x2/Q==
X-Forwarded-Encrypted: i=1; AL+hErG6AhTNXWWGxjbXJg/OXgS9taYl8ihBDBs++UAUQsSfNZWj4WSpM3t1xtCY6pxow+rwsNHKyvAOCWmr@vger.kernel.org
X-Gm-Message-State: APuU4Z9ON+HtO48z7SZojvwWTtMiLd91PAlI4P1u/VeJwSA2UF093QNF
	UsMB/mh9DmtPgICFt+lHshyuWsBkkxvg9tovBMRTxN9jxx1Uh7+0uyK0X9pG0VIIFxM=
X-Gm-Gg: AZFdTZelX+0nBfpo0f6sK+8BoosJnMgp7bU0TfXI8/ZVcpPmdAmN+BKmJDZjgiu+0/3
	SVa8OoJQr+7rSLcZEYY2Zt35FzulHXdXkBmL67JJYPRDXmVCb8QbewXgsAKfcWRh56AcOB3B7E0
	Pjka6Fuy/CJ6FfiT7QV/dIhjFUcWW4QzLZAyN4WN8nqIR9UEl4DXHS4F5yKjN8vjwzUmVOhjzpA
	tuXtx/4wqQK8U7kwMHnVXlAU+Sqqp9IJ5vmEpOQsuqNbqZD6K2Wi+xtWopkvJ/u4TkkxOleg/qB
	3Krj8pYutk4O0UinQ908QRgV9L+dLZ/8pOwlAUbhaVXjReaztq7c8lHJ6WugR99AACudIbn4IdT
	7W1I0BcHcI/e0+JfFm2laq7juaIzpsupJ6Z80Dt0f8NA5HW+2CtoqCsHKNLiZdil2JTG1Iev40X
	+GO1v89fhTdc2GDw+y5HUMqytN51WJoX+2NRBqTrdrUZRvwAa5kXAVJeIYy4xXjGPyWdncw3a3o
	8h3AJjH7J2ON/9af+1qSc0JWTXsEfg0uCFkCOVy3lJbL4Z+c36KUrtg82PIWx4CMjFViZIACPFg
	E47/D6ZJjHUbnWVWPS8WjLDav+XHNfWzGOFeoESa/duGKMpDDZfVkANT+ssRj07S9rVwMPtH0Fe
	+ofrWQQS7j9nX/DYfazZKVoUperSu8rW+7qmZm4tnORrSeeBA
X-Received: by 2002:a05:6a00:4518:b0:89e:f2d2:1eab with SMTP id d2e1a72fcca58-8c87cf2a12amr30045138b3a.42.1796074309418;
        Mon, 30 Nov 2026 13:31:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm18201004b3a.57.2026.11.30.13.31.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:31:49 -0800 (PST)
Message-ID: <ab85e3a6-712f-418b-b4e7-2d83dda1d61e@kernel.dk>
Date: Mon, 30 Nov 2026 14:31:48 -0700
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Missing signoff in the block tree
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org,
 Bart Van Assche <bvanassche@acm.org>
References: <aw2P96WO6h2OxKj7@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <aw2P96WO6h2OxKj7@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 8:02 AM, Mark Brown wrote:
> Commits
> 
>   a4e944437cc9c ("mtip32xx: abort commands in flight on surprise removal")
>   6e6abd40417af ("mtip32xx: don't mark the disk dead in the irq handler")
> 
> are missing a Signed-off-by from their authors

I've dropped them, Bart do you want to resend these properly?

-- 
Jens Axboe

