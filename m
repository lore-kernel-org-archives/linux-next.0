Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216854;
	b=MCG22vBpjx98OGnbWfvAtCzdFhx2i6gPhXl1OmPKFB7Iw6JSOv1F04+MkELxLTGPZXm8
	 7z4eOyX0orIOBSocvk5evLytduOOX+pgp/B9NlB2E9jkxmVT/K3pikVDkOa4lyTia1OZN
	 ugw9oZfyh61HZ0trbqqqOXAvpjPlQKKT/CdqJKcX64a/AkfRGnNdIML6JZUp6tHY8JRLp
	 aZwNzqaU5fFd7G+DyR1Xi5cc/+A79NP8roJbX13xtle9AGXvbeQ3DnZ9aFYADofHxrJW8
	 Nh43WyHzzIPKMnM5fdJQoS694n2jQBRMhV7MXdGA/dNGzXXgRy5i5u4B4t9wUjJHiGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216854;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=n0MObJ5P913cfpixKHXBE3JNay7xnFg5Kex+XHFJ+Po=;
	b=mW9Chhfo3esXYnX9vVxQuFVEU4lCvML/ojgSkP62xabCJKxjsv+GYRpfS2sWEjkL7hrd
	 cfv7VCoiVAwAlZeZWcrPbGyAF41YeQZPpIB3Rii7T8fQDfcTJqjF2PfzE4BSwi5DAhuUT
	 uFuBT0UOrGXhAeevQ9Wa+w7eh+2uggt1exwcwA+Ma1iCzxrpoyf9OFDhxNXixkAHcXejv
	 f8LndPfmbAEE16BwoQsGbVJ36ZeG2ep3GKOB4CNaqFfhNUkgkFglNS3k8VfhhdbpDUILm
	 /aGsYC9kLVKyKH42XzE2TOGW8Y/PGvUj2qLx7adUbSc40t7jjuktlXR6nXuZqfqz//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWf8mE4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28939606A322
	for <linux-next@vger.kernel.org>; Wed,  2 Dec 2026 13:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWf8mE4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C64FF1F00899
	for <linux-next@vger.kernel.org>; Wed,  2 Dec 2026 13:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216853;
	bh=n0MObJ5P913cfpixKHXBE3JNay7xnFg5Kex+XHFJ+Po=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JWf8mE4LW49o0tusn9vit+Yoq7KJrdLTlJuyO7NqHIxi3Snss6jVL9E38f3PS3FCK
	 apOD6K4jqViz2YbAUtvl2K+e52XRUFScCErAvAVQf9R5WWHmJRHKbcTmzaPKOK69wL
	 xfvYm2rtbcTFrt0qSTxkz/zHWCSAu8li+sEFWxORs+fpEFjqoRG11DOyijnwISIpCs
	 3xS//cva3t7ql81BcEClRSM1YyJLUFbiiWVhoKiNXTAnfdmhyhiKEbdPj4m95gjMcV
	 RT/3Yw0STLddO/AzWw/CzPdOqvao+TaFJriiOCWzekZgx/sV/8ghU8GA7sGgjvYFTo
	 J5+b8d0+lQrVw==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c51a14bd405so1016304166b.2
        for <linux-next@vger.kernel.org>; Wed, 02 Dec 2026 05:07:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFG11VuUFkV8lwUHSM1j/yPnqBOg57vkdX4UVURBeu6674JsTn0wODExOsN5txaL88WfJFoYuCqFgOh@vger.kernel.org
X-Gm-Message-State: APuU4Z9n3K9YXUfr8zy78Hx5A29k0to+UUGRaML1cquX2IfwPKAvCydy
	3V9kZHJMmxtq9qVOaSJAKL3YJulkK2EPKmSXSTQiFBmg9dp+iQGM/mNfl6fp2gWLO4dH+Uh2VAa
	hgN3aQrCHbeukoRrYc1HA6tzzgrsaeAo=
X-Received: by 2002:a17:907:c641:10b0:c42:e6c8:e494 with SMTP id
 a640c23a62f3a-c513ab47855mr2256432266b.37.1796216852416; Wed, 02 Dec 2026
 05:07:32 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axAEsAP5SCZhWqJI@sirena.org.uk>
In-Reply-To: <axAEsAP5SCZhWqJI@sirena.org.uk>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 2 Dec 2026 22:07:20 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8UbOXit7wgYKC0nc30ecBQm2D2NqJspLcVbiab0kPDrA@mail.gmail.com>
X-Gm-Features: Aa3M54oU5ql-zXxxXl2-rCuGPH3URtzu6wtEosqb2Crsch3OZZqFUWQrat7uhlE
Message-ID: <CAKYAXd8UbOXit7wgYKC0nc30ecBQm2D2NqJspLcVbiab0kPDrA@mail.gmail.com>
Subject: Re: Missing signoff in the ksmbd tree
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:44=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> Commit
>
>   9bedc53d7438a ("ksmbd: reject a short NTLMv2 key instead of truncating =
it")
>
> is missing a Signed-off-by from its committer
Fixed it:) Thanks!
