Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672121;
	b=WZyGe9eZInjQb3x57ptQGv9BzQPpT6q+KTMhD5EviZrS5RB0a9SfcXjU6zcmD8KhtTRT
	 fW/dfgIlHOuQChlhRInyE+j8fRuivkbIwdmHM1XcceYuFNgEB3BSnP4TxW+K4UNlbcbtw
	 a/43K2pyyJnGbL5Hw5DOwDXMDQw1HaxuKmh+GS2P5UxvjnrejJ8vf0guiMR6MZQK4lo59
	 KZdg8JW44f3yLwsdh3bCc338My7qYCzqGJKb3k456eQrIYsw5lZ2fDhjAf06xu2OmB3pv
	 VxBL7M2pk1PJCfLezeMRjNcw2sWD5d/hnze+b6eI6CM/itpX58qYHSfOQc+6UxGPgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
	b=o0edQS4N44cc1KFS194mThRjLhuez8IJc8ZqomjR3kWMte8pNDnspE371N2ZtDMXng40
	 fch7UdKKnaaxFevdkGjEpP3nCcVuG5RAZmO9dvSYvqKri1FqVMbtOE5mFu0HwcXMJoJtv
	 DPOugnp71RatOwdbGcT6XtkN7I2Brx8GDenwdK4HhICErviv5+QtBYbAd2FZERmLVUOsP
	 FzY7iqj1fv84IAqNFDMp8wlcr/jx1NCrLgneza7Kcx1YL8QGKSsbGq/+iUlnc0L1u7qaE
	 hkcjiaq6EtPy4ImIxM59/gQyFZ5wpJTZE9Pdvg4VBxOLAfxyiKBWqzGNk9W0AsvhwvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KX0b89U+;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79409606A334
	for <linux-next@vger.kernel.org>; Mon,  7 Dec 2026 19:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79409606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KX0b89U+
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-77bf892b496so1187123137.0
        for <linux-next@vger.kernel.org>; Mon, 07 Dec 2026 11:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672120; x=1797276920; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
        b=KX0b89U+7xafl35g+GumVwUDYZtiN1w5RP4v7+yPiT5BfiT5YNhasEn77mgm/lTJ+o
         qVD3PsRjSoE2Bwaa9RPdxZft19MgQ2dXDbHmBYpUM5CsSVNX+bBtEHfIH22hrG1m4PhB
         Gmf2xAB66GyNGzUUpd9Ij2idiH8zOGluof8ioFfrQgGCyiRw6Et5NUHcpniibS04yprC
         SpOSndqHluRP0uNnjsN7+rg1RALAOlPDE7Ma5eIeYiOw6mNRk8yVScq5QybFzVn4NdKl
         orDtaKarSctFzGJTx2tAkAb7O8GuXJ3068FEQ4d8l45g6xZba+WOu47hRKaHpg/wDppE
         AkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672120; x=1797276920;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
        b=Q4nTnytRZ3aS175FGEDPpxQzBVhaR5Unuvey85OCr+KbZD5EwzEbr2sWtU1K42nLEH
         9rkee0RuszCyD7EuoFQF67BKSDn4qKEUKwFwy2xNPYkI7ixLLesm4fTqhtSikPqmVpCK
         C++fwJjsENd4b8QLN9IP6QAcZbgGxf/+jY642Bb29Qv3rphiQFzt3umlknAXS9Vjy8II
         JwuAKwylWiCHVQN9tIboYfdlsJfDPLjpp487i6TM0ueCD2eg64oIhj7sy5jK9LL97CsB
         NdHaJY9qw/gJY1JiQZp/orR/bIg7GKTxAX9VeSbIuQo5e894XIWT2vNciwXPlfhGR3ue
         2/xQ==
X-Forwarded-Encrypted: i=1; AL+hErEFmj5S8sLrEWkUhr1Wv1gabDGlHnH/f5TV2SSLPFz/kyb1DZjKLziVHGCLH5PWzG7wdDOgbjG8ETgk@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ5RV8Vpx5DCFQTrUgSl7bv9T0sKmMBvUaAUYGrEs5aoOpdppj
	FRy1kMkeVmmzgSy6koJxYzEDSjET7LDzUfWoEUm55AO5woYumCe3i037
X-Gm-Gg: AZFdTZfaX62SDgfDAoHLQScKJmzdZzhF4zqyVqeoImLx8D9REP9txJF1IOEZkd8P1xK
	7nuLOjaec9LuFmJvyMGyj+kYTK1iBQqgF5lZiAralNVK/AP7ieMrH4ppA5RVsskOnGZZFTwOYS4
	s1apdQ4KacHW+0mJjDQarZtiW8BQ9C3uTgud/Vgi1FVQmN60JFRzXmeU0bkgl08Z1FdNJHbPPZc
	fLJ2/20cOXUhXfvSpt3WJLVUOta6Mora26d0xqsOE4UaFI72RvFcFJ9DP1paqMnDKx8P7Y2kl8d
	j+JQoie1BOktykeE5r2G5YRjPCZwxRzMhfou2LQuC7B+hkjPn6SO64209l4jbGcgKdVgUbGk9DM
	H7uwEveUKVi6umEEYJrvQNtS18Pzlp05aa0dkWoKNEVm3zs4EulkWbuOm8r1HaVFH8rnCKsZ8NU
	+RoQ9LtIdoNFaMEmPrghl7v4nAWsJ4M6p04mFpjNJVGj9kmQPNov6R1lVsRfUE1K6Bx3zKXB2+4
	CPgFfgBp60AirI3+APesDp3hvt9hQ1hWr0A47oEOJWiNe5n4ALAnz6sCP2KuTXfADHNnAlGyrZK
	212X42/YphxFf0m6sWKMEVa+mVNiWkYUnPqQ5zwrhK7rsFIV2HiqNXiOS+fDMNWh9wjJ7btOqvA
	w3B21fNHSm+Blsln6EYhOgmFHT8CnEvDwiuAl
X-Received: by 2002:a05:6102:4412:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7daec9085e0mr10179864137.37.1796672120221;
        Mon, 07 Dec 2026 11:35:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1038057cesm288982241.5.2026.12.07.11.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:35:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 11:35:07 -0800
Message-Id: <DNER3VMWJC47.2DQKI601HV96@gmail.com>
Cc: "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>, "Linux Next
 Mailing List" <linux-next@vger.kernel.org>, "Mark Severson"
 <gr3yf0x87@skyn3tlab.com>, "Yonghong Song" <yonghong.song@linux.dev>
Subject: Re: linux-next: manual merge of the bpf-next tree with the jc_docs
 tree
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jonathan Corbet" <corbet@lwn.net>, "Mark Brown" <broonie@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "bpf" <bpf@vger.kernel.org>, "Networking"
 <netdev@vger.kernel.org>
In-Reply-To: <878q203nzl.fsf@trenco.lwn.net>
References: <awhFZdaQIUEMbV9W@sirena.org.uk> <878q203nzl.fsf@trenco.lwn.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 7, 2026 at 11:11 AM Jonathan Corbet <corbet@lwn.net> wrote:
>
> So I pondered on this for some time, trying to figure out what was going
> on here.  In the end, I reverted edb9f53371e4a, so that Linus only
> receives one opinion on what the minimum version should actually be.

1.24 is the right minimum. Thanks.
