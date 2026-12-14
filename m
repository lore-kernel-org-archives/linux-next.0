Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269192;
	b=EUgKPjXKsfIB381JCkK0xpiBQbpyFHMTxlywlTmw3OkSHbiYf4zWxwfdQh5BPz1TIJUs
	 aGax2MU4FBVa/adSnOryIKozZCDt2esdiivNiKUBV3AeQQCHfmHa75WfyZ+/j2e9178j1
	 VdIqARk+pK3JC64MgFU2T+ZoRHTQLZXBN+pUViCJUnI3otGvbkoS1kLnCKBedlQvv7+v/
	 smmU3/svq3w2iHlkKRXj8zkv3ssM3rkadtmbJtJlOPH1dDMKfyCWTUeOOhlg3WvfNQ7/E
	 tJL7lPzlQ4OBBgbyGEHBiCVJso+gYWC3gnHRSGu6jaEFJjVFTvOFlTnidtwniWlp1QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
	b=FcxSCVv7TgrJja8JcTx/CK+DUAmgRkxjwwKLUfKLZy02wX66UNNwOFQcJXIwWeEEnlQ9
	 QYzEUgpaZ+wi//RTz3EChFoZFG+vuSWhb5C7nwfYDF4pUTE5WDHvHydcaqJcTzEmW1isA
	 cL9HXNVQ9WB1FPBjAI8edZSN6MkElnav8+bxFZE2+K+0B5+CWJAXI7XVoGgqa9s7wfORD
	 w0Rg9V47+EqhnMRhnBH4QWoxte2rB8Y6FeI0/J9V17dqie7LjijsXmG9U8fqTHjvBNlEV
	 luZ22fqmi/qTz5p2wdEMlSJCwOo4g8iGfRR9cAEq+aHYSTuJbmwT2a8IgG3PM14I8rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJR1WtlJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCB6606A32C
	for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 17:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCB6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJR1WtlJ
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so328812e87.3
        for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 09:26:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269191; cv=none;
        d=google.com; s=arc-20260327;
        b=k7Y4oaLNlj7Yg4rD1V1gWOG/bmxFJhM6735I6R6/efr6YXvj7Ug/zUSNp0K4zMoYPG
         Bcy5Qr2zEbwY9Aumqt1eT0hLdDOfUIg5ej6CXps9O/QHZSml5eg1FsWoNfIvWD9mvHsp
         mon2D1a31FOZ5kjaUFbJzcMMfaXI+JrG3k1sdWvDs/TNjXloOTmHmV+jkbScOpG4aaEt
         pXmKvWldQdkreYtlnky6Om0u+yVPdsqWJS4oMGBX1nlZi7nLLwKsrkMB98CPmSo7jisB
         B/2R1vWssxVL9XKnJrzL964OIpP43MVjwtkVXeN5YRWcEec4PoNGkrSG7FL1t3dJZfqK
         m/Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
        fh=ylKZ3rxjEQshsIQu+owzvl+LjZmisLVYQ6KdzNoAx9M=;
        b=C8s6xwwMTe+nBw8Ao6WJkAoNJBZ8bujfBMX4rko/Vm8s7xSlGTkemkUpo3ffrFbHCj
         x7+exJBpRfqCpo5LQnt9iqHWNrF2nnh5Ij9KTfVGKsuRFvPPRGeSz36pG5qO7+qzfg5n
         ax0D2hczSN6EQ2EIWC6dPHsDREXIqK0AkCqHHAPCPLiuBCUvB+3qzKreefSP978Q9YVI
         K0JOjHCiHuG6RAtBFImI9j6uiC/BM9c+x5dv9MaQObXTHvuZg2rv0s55yDP0WFubLYnw
         tx52mA7eme0LrhieB8XoNSh6m6HehAUta5uFejWsEDbrND9Ixk9GFNkKARwzBOUsL+dY
         0ZfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269191; x=1797873991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
        b=pJR1WtlJfU8yIoTP6IbzYI1SgnMN0ePZqhmFkr6mGSCt3zeLaN1GavXtkoeV8mukm4
         baeXuahuXbK3Ui/epj0XmY/ZDkXoLvl1qBJYsg8xIc/UBXdo9YAHpQk/j6wFsIUuiO8W
         6kpIkbjVUK9Tu+wh2l7ohRro1TtKtkqapuPHLGBRKSEIPpmKxq4X9Txjkslf8a/PIb7T
         PKv0P0XNvrI60VWHpCX9u4RXc6nsEnYOKWKvtPNwab3W3leMrb8ehnusOWnku4F7H/MQ
         GFDKHd8GnbWra3SRoUGcFdoUpr1FpqJTQsK0SlNlaZyyxHKG/hwrKKG6ZR+oQ2Nkb6HY
         493A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269191; x=1797873991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
        b=fSO24hCC2PO33m2tBmWt7vJK/NvFRr6dkT3RtNTNUn8CwKJ1wRwHbguINFjgV6vUGC
         5Cx7XlG+nQrRKywvXX+WETu16T7zyQwBC3fuyR6gECndPksUuTT71dEE6JWhmfyI/C+l
         x90bEQBxmf5v9XKk9liLAvdp9vwV/uT3pXMEriNmcc4jBgczPMiez3KKubQutVDs1LXu
         rs7nQC4++fI8bOmhgcUy4iGrOD+UB+hH586RXwzDStXrv41ox1d4OQ4Eoj9RWpSm/jQk
         8VGfw63yc8gaEBIEg2ULqAqN3/7XztipSk3oaSiEAMrB89g3cNCz2TWiMfLPWXIxNwYX
         L+Lg==
X-Forwarded-Encrypted: i=1; AL+hErEtMPQQDNvBw+XOxl3xJ3e1Ffgb320a0ZIfYS5s8QPGTCjbMSEBO0+zZ9k1cV5xug0asWFAT86akFPN@vger.kernel.org
X-Gm-Message-State: AB4q+uHWgPfDkSTmGN3Tbb0i+oNrfgI9ieaVJOen2FjlAiKrVPBRr33s
	cnObPyi5dRfqS1if6rfAl13jS/kz+d5KR8DsZob4roSqMo5mY+WGGRro4q303qv8/3YaPirfis2
	+rRaPX600lZvcNGrDvdyqcsk+Qviob3s=
X-Gm-Gg: AZFdTZc0hT+EfeadU/HK5CwY+CTN18LGYkW8MQMXpDAsIpFRHvcTeqC8mRCEvRFdzU5
	HBFxCPzThJHRYelvYJJJ8uBpTtKhHO3hj1pXXf79ngbVj3k7UmlNDKRcqqr3mUGX4+KQjMsj2bg
	/iUTyQgI2ZYUBjLcRHtLPB27dqyMl7ngwdQLaGdtK1GOt2sntF2H4qPrgdDxSgwmJvFyfnzPcyP
	OLdsfYejuzclgosaQWYd0THnZXbu0FpDPhTPMf3ayZRsyhmx95C1JYDo88sYk/Ca+WH176r4CcD
	TOHKxsOcy45QABzLV+Y9jcndlOthRbfWqw1UGp34mmZ58dEwtzeo9H80MJm28RBBRae7SFwWIZu
	hD3+gankKl2ifqBXJbr/cMWE7pco+MbPLlvnXwdemCYQYid4/O6nUkzGIpea0iOakYyx4DZ1D84
	n3E1vny4+cYWlgXJxCn65AVUxxzEqJGixSiL1G3ub2q9wtXQ+HPHZ0Yy3nX4CVaHWW2uQiEfvr/
	f1wFXhR9mcGFeaWZrZy7pravwhljqwyiBHsCvAF7mcPf5ftKALxM85pVAXJCtDRDZ08qH4=
X-Received: by 2002:a05:6512:3e14:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c512836a2fmr2721936e87.6.1797269190768; Mon, 14 Dec 2026
 09:26:30 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayAYwfckVFsvoKCT@sirena.org.uk>
In-Reply-To: <ayAYwfckVFsvoKCT@sirena.org.uk>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 18:26:18 +0100
X-Gm-Features: Aa3M54oFJNP7Xvz39f6IkTCz0mF7nG5GDq_crNvTcMDyOTO7MbwpbO2QNGXKadA
Message-ID: <CANiq72mAH+42h3g04i-YKv3RNhPz0y85DN9rj_vw_YqHOdQ8xA@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the rust tree
To: Mark Brown <broonie@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>, 
	DRI <dri-devel@lists.freedesktop.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:26=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> I fixed it up (see below) and can carry the fix as necessary. This

Looks good, thanks!

Cheers,
Miguel
