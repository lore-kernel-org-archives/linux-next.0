Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144804;
	b=ooTwAwWRgqGJKLs17yXHncyzhhTg/fjAI5TVxmL/cnTWxkYu0F6inl5ujiEkc7bIGGrw
	 8bcFomEoxsk03Lre+xW7verX9uS4FBVIqrOBEeWNbPbSYzKi4MbTW6il1sdMJ7us8zeBh
	 02Ytv7dMv5HKK7OScS2VCVz2Deaztthztyre/z/eFwE5rj5XNQsu3quPT9s3wLfPmWv4F
	 2dz0oyhZLkNki7xOYnjtXYHS+6ihfXJs9ZrAa6PNWy114Tad3oNmdGi2IPqWg1gmbgPEK
	 l8ZoLOCcdVkcNJvcOKDL+LKTssbU+gdSi+zEZdj21XE68vmgrBbQOALQTRGK5zqGYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=20pMg3ya+qdk/NX363v3dxF0U6WONG6G3Y+z60SB8bE=;
	b=dINpd+OXYHtYBWcBjPZDvRY5xe/CAH2MR0EDV3yFgWBho3FBL4Uj8T4yva4eBjQSZ59W
	 OHSUaT+MT+UNJnWXBsT7llGdVnnRTih3u1SLdl+j00DIiCCctXur1htP/o0+QdE7q6tS6
	 nB7nUUhhvJh21nAbHHxhuHPTUnM1GL/y2alK4tmZDxBOhnPWarF6fsJv3tBD+x54kcnHu
	 abYljaiAHgZA22MzXakRi0Bc1iHfINLmgQifyAwipm9t4hcCISo2PhwWcjFXc73upX5aG
	 Kk6zkZjO/cCmZUZmMq0YqNHRL90MFv5/LX+utxe7L9zoW8piVsFWa07KXGoqMVWvkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ehAzESLt;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDC8606A320
	for <linux-next@vger.kernel.org>; Tue,  1 Dec 2026 17:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDC8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ehAzESLt
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4395d31228so2091364566b.1
        for <linux-next@vger.kernel.org>; Tue, 01 Dec 2026 09:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796144802; x=1796749602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=20pMg3ya+qdk/NX363v3dxF0U6WONG6G3Y+z60SB8bE=;
        b=ehAzESLtgePDDd3dp96f5MiSpWHvXn552DhLQrAVPMXHZftZPbdGq+9mlwJnTpnVo6
         WkJsjMFWprcg2O0p1R0fTKA6NGAuD84Os6fUO+A+XBsv3/DTfoOpehp4x3lZWIiAtCcP
         vUidwFz2Ftf5d4D9AlMD2Yzqkq8pRJGfKyJY0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144802; x=1796749602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=20pMg3ya+qdk/NX363v3dxF0U6WONG6G3Y+z60SB8bE=;
        b=Cn9Dmig5mCuRiUmDeZqyyb1cOPL1ItRPMdKM7a7Ca91dCytPAlvSBuPUfIW2/n4lRK
         ETmUnQuY7Vb4SKrRShEOobPHhdRb4rFpbb/azQsHA3WwulOGdYsYQJ4tw4Ouk6wgI6v2
         hnik08hwvW8SIyicwLOB08AjJdGBEZijpo7AkbGKKRtkVY3CDWvw3pW1FHEnipw75l8O
         s5g6VEZFOdBgrqARpXJsRKiZRzUh6JG5AFkiP9FnvT1n7yRi9SFdqCzCAqGPC041feYn
         oDyYUkWxdYEViwXAM/BT5ye8s/WaieV9A0/fvvKDwg2hb2nC0rDbL2/3WhH/pAaLgf5f
         QEjQ==
X-Gm-Message-State: APuU4Z9W3povUK53iRlZzg3JuVHc2CrTQ/9akfnyQGK18gDsiYen2yc/
	W6dVJW7dtljY2IYx6XVk5m1kJdOML4jdTPn0lKRz1usguz3PplrbMZ+W12uZoP66wCQXeQTj89B
	yB/1zH1o=
X-Gm-Gg: AZFdTZeTVKjbA5d+Vrvq0jnsi3hgcmxhel9Hwu79gtHFu9pF3hSUUNJDvLvZHOwt4aO
	EV4IqY7wvehNcq0TEaJDc9JVl71UYoaMkKARQ21hVvrwPe7hUUJDfazEp0t7MTf15793Qxr/3Gk
	WNqULpAYzK/KXS9uxx3PCrc8ShvmkPJJmh6EcNm6jVEJXEsdlM8ogT6Sb7ZICOjo52WT2u+X0is
	sMH+cDZ0S4DKbcCJs8nrvNUC8BVG/VVoWisbcDITWRxlIwyxBoQ1qj8CQ9R5ASAsJUoF9FVKvAP
	HtKfqbn2CSCUKSOEqYJRB+NxQFzT2maRHmDSAJPbMd+ughh97dhxZhi46THR/GQvI3Oc9ErBvi0
	XAQljLyk2gzM+UOWO2TA4aIXXu5t7G6ARZOwN/+s2G9RNdKXKS0TAXUlDC1haeelhJTy7gSZK+v
	8YTxWilUZ6ZUo/nUJ58exEqoeOEU5i4RPoP7LUjhCcwWVv2xCg0vQ/h0smBIC4ZYQaNt9yt1RwW
	Fsaz1i66DapzO0f0oxHHK+EP6Yu36o/NbQat8SSs/ZaU1l+oHuXzr0sYOvisQdlA36lz3MngYnK
	dUFf1QZSgd9GZL7nIwK0866FJ5Dg3Er9gYTRHtaUUFx+k+okXNIm1ffogIJSwMnYtYmrsJ0YA6I
	OqKU=
X-Received: by 2002:a05:6402:13d6:b0:6ba:857e:ae65 with SMTP id 4fb4d7f45d1cf-6ba857eb48dmr23817840a12.24.1796144802062;
        Tue, 01 Dec 2026 09:06:42 -0800 (PST)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com. [209.85.218.41])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm15803919a12.28.2026.12.01.09.06.41
        for <linux-next@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:06:41 -0800 (PST)
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4395d31228so2091359166b.1
        for <linux-next@vger.kernel.org>; Tue, 01 Dec 2026 09:06:41 -0800 (PST)
X-Received: by 2002:a17:907:9692:b0:c40:560a:462 with SMTP id
 a640c23a62f3a-c513a897e27mr3226011666b.32.1796144801153; Tue, 01 Dec 2026
 09:06:41 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ad35bf0e-4a8a-4ba5-bde8-a79c7235b12c@sirena.org.uk>
In-Reply-To: <ad35bf0e-4a8a-4ba5-bde8-a79c7235b12c@sirena.org.uk>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 1 Dec 2026 09:06:25 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi0CgFPc6SJrqEadLBq8Z8XFCbp=_G=fnS6AUrC3+wtFg@mail.gmail.com>
X-Gm-Features: Aa3M54oHjnUwfiC81IJkApD7DmaVub6a9p1qGImqdT0A35Cblfezkuppbsv8q7o
Message-ID: <CAHk-=wi0CgFPc6SJrqEadLBq8Z8XFCbp=_G=fnS6AUrC3+wtFg@mail.gmail.com>
Subject: Re: -next status as at v7.4-rc5
To: Mark Brown <broonie@kernel.org>, "Ted Ts'o" <tytso@mit.edu>
Cc: linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 11:57, Mark Brown <broonie@kernel.org> wrote:
>
> Nothing especially stands out other than
> the test failure in your tree

Is this some new test failure? Or are you talking about the ext4 one?

I thought that was fixed by merge df99e82b36ff ("Merge tag
'ext4_for-linus-7.4-rc5-postmerge...")

Ted?

                 Linus
