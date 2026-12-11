Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796959491;
	b=i/1O826jr5+0mZ92+v2wEe4YgTLKQy9LbwTTkp+ycEU2XG6c+edmNHO9o3Fzbkbpyd6y
	 V3yxcpEXgwRSprATvmKDpDWe+xO89ITH/ULLxs8Onl+EmAE0FzxTfH0EOA/zsdw/uwiMf
	 3wgMQwSBDle26yLOhKrxaSqQ5mmoljBJQzh/svat6DGYqKwEXAgCf6Huk7tsrKqveLZRZ
	 tzwpQ1/2l3Z1Q5uyLc6lUD9NWvCgN83hNDk6ocGE2jM76g1ZMF3kiK9io3M3alHlkTIei
	 1zKQIs4+ejI7JsYdxoVVMLpJfLjJNXKo9KTcpgeHmisSZpCejOvEIOXmkOE+umBuxWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
	b=u88lDycKoxzP4OEd52LHQqvKBi4Ejhe8YB5P8H+N1CNXGC+KfODozVoB5PW6lp7R6Pc/
	 fpwa4l9GzPv+eSauObYKdmcTMC35CF1EH1mEBX00Yr/AKzldCbjK8CwIiI76BKoKIlOgH
	 azHcBWdG1QWyIbqom5Kg9pOHL4GiDDA5kd1unQWBETQuAcSMwSlQg/Oytbr+w2UOovQIq
	 ZWrRDsZs0owEbc3Pphxu8QvXX4pPOMJdIHgrOmTA4rD2oM6m3Y5FlybwBEgFr5vD+1kO/
	 7tvPD5QrZ2b2FnyFsCL81LYTMbz3wVEXnO0xDaRzPlIk5WAkw2KL1B7v/h80uiN1tiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKCfFOkq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68611606A698
	for <linux-next@vger.kernel.org>; Fri, 11 Dec 2026 03:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68611606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKCfFOkq
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94961ed97bcso51037685a.1
        for <linux-next@vger.kernel.org>; Thu, 10 Dec 2026 19:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796959490; cv=none;
        d=google.com; s=arc-20260327;
        b=kIPngU80YMjT5/62wIkEqDf3exzKYbu1yTNc5mgtQPoEIvoEAL8i5ai5tf1dChU9jl
         0MW+kfhJlveCdVUqnzfvryalAaRHXeT2rR42zvdgzysT5b8RiYadw9Reo35w+AuD7ErP
         7/qwIKnkXieMNxkvYh5XEBqxteLP5942oKsv6dpazmu4RPysCKci/shJNeeXQF4waElZ
         FA5MnRl9+T1Zaf4EtoB3bEwwKr7DQz9WoB1hFPbtqB02s2bPwcQpadGIpkpHJjy4MAGJ
         GHmVAA5WFvMU1s9Ph/DB924ivniyoWqehvGfnOoDuOZrHycXs+QtQLa7jl7fNoKgTCby
         ytvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
        fh=8UYI2rdSBOwbr4lLLEvwSZVTq+/yzaJqLDi5eJbbw3Q=;
        b=V3U0siVesSz9UIUUMe7YIhAnazkD6NWzh3eHyn/CV1NJs28WVb21Htm1Pjn2BSF7kJ
         BE/6IUmYo6HH9ort/vCJVll0/yrxzbSGVCCMnz5YJ0a2Y5hNpXOtgS44fI1JXJWNCVQ/
         djUQr9lVR8f+/dZAtMQUG8ilE2r/ZSB4LzjVbQg9IG0T3i3O+3pqTJ95C4Po1pCbBEnK
         Bur+k8LFv+6st+SfhanutCiKEKU0Tn9iKkEhDhOi32r96snqmSdTqcud1TwAMUTjBIlS
         kOucIJTO/72+SFaWceDVF3EmXsHM9B2j6iA3Ycu8s/+tDsXZeBRwqt+8xVwCq9ssOMFd
         FC0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796959490; x=1797564290; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
        b=DKCfFOkqAx+YgnGeVg0CE558TJOykNSYiK350rsohvMwqxFM1PaLdgf61t25/fxdfp
         EEZGJnrrzs0Vii7tbqLdPK2TYwSsR9pJ1F/LlYj38ToP8GbedKcGUG3BrBdows0tPeGG
         pZQUPX9zH+4WCbuXSrbF8nD/lG+8xeQOSogpqEP49tQhc+sbfmZLb0vbEg2o5v3ujcxS
         lUv+QMaGw34sVoFmYTCYtil1qxbegep8wOdjG7vy9XrAzGsoPNkEBfbEEhPywET1DLhP
         9sDj7VVvgdDe6FBAEd4GvScCxvmf8/GvURI8Pw87xTSfMrnhjL9ciFUfMqgpVJlrL+FI
         62Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796959490; x=1797564290;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
        b=CckJ6LGXSARm9ZOdu4PoY8FJOLQNuegGhQOL9sTfTduf0x3t9naYNBuAZlRspmG/Wh
         6siONlp4upRQpnz854AyYyby3kCde4tRw1Spdfed7TUvg2LZPUtIZVM2FfBgJzaiTR0A
         TAdNH7Ga8W5oUTOftSN9RK/2KrfnU0kd4xqU0mw1sBK0aEzKp+RlfuQNoxBGpg+e8D8Y
         cNGFQOPSdL5DBQUFnRMrzHFm534d0H1fAlUojLEnq9Sl+W58HMrjFGgzY6NJZMwft4P5
         v0tWT1KVzG9OGesR0+eaOHNnTKFFtMZVg7dn6065mONf2rpMoAbB/dfhqDbJpPN7Bp/v
         ZC1Q==
X-Forwarded-Encrypted: i=1; AL+hErE6BkxGMaBhhjBx9KR4ry1TnjFAnYQVeQXShrOvlFoodGyll4U7asvasOc7s5bbtTReMug9SdAthkAQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9PeOxD7Zqg1EbJvYcwuM2Ml0ryYxJbUUlGimXIO+pWNo0jj0fb
	QdKucQpnIHX1UyptLH0R7R2I7vs5vgcUg+45wwOLEQRZtQN/X73h2YupWA9p9XzlR7GpLPpZqec
	A5CFmYXtvLThAGVXKhBGRcA6H/CQqT2g=
X-Gm-Gg: AZFdTZcWd8qs0kEBp5BII+SWQw4iQ1ZUf3NhUEU7hTEtG1P+9U3pXbGJKFmJ+rsiwAH
	P+O2hymaEr87byhReUTpkeCwm3NfjfkxivF1U3U40mlRR2LFANIm7n40E+QatWD4w5qBadYFZeZ
	Xc2Pk/E59nRaeD12dTKpN62/OgoFIguhRcPmeOeemIbNKDcUCkfD2fPYzv8/JtK9YIZnIwwfiSh
	962UrQzp/Ko78bWepQAK4HJZtTKCvH9fgfvWNcRfz9vreBvZ/cdgxFW7uqpvPTJIxRFlYKDZ6yX
	y9VlPU0WzR8BFjCgNznrn4bJZNMO2drDStMWatjwbdbrlGN5UFXETtfa1ZYWPbKvJvflMXFqVEb
	CNaXfiOaXnzAXv69F/GrTgBv2AmnZ5VboHAHqIjWsQIwDr06xoYXZZRa2cbiOmMZyX6UEUCX5Dv
	y6PY329tJLJI6aUioHY/XALA==
X-Received: by 2002:a05:620a:4094:b0:949:57b4:387a with SMTP id
 af79cd13be357-94ae6d150d5mr186212085a.36.1796959490257; Thu, 10 Dec 2026
 19:24:50 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axq3MliwtNjjHPNt@sirena.org.uk> <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk> <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
In-Reply-To: <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 13:24:37 +1000
X-Gm-Features: Aa3M54r7kpPj4OQSJNIUhv6l9LWcB0KjmXACbp7sYDk9CsAEn-qTQe5vGeZrhec
Message-ID: <CAPM=9tykPADTCJCrEDgiSM7xU=4-yyk0TRhCuh6GMtvcyssM8Q@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
To: Danilo Krummrich <dakr@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, 
	Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, Dave Airlie <airlied@redhat.com>, 
	DRI <dri-devel@lists.freedesktop.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Pengpeng Hou <hppiscas@163.com>, 
	Alex Deucher <alexander.deucher@amd.com>
Content-Type: text/plain; charset="UTF-8"

Ack for dropping the drm tree in favour of the drm-tip one.

Dave.

On Fri, 11 Dec 2026 at 01:51, Danilo Krummrich <dakr@kernel.org> wrote:
>
> (Cc: Alex)
>
> On Thu Dec 10, 2026 at 3:56 PM CET, Mark Brown wrote:
> > On Thu, Dec 10, 2026 at 03:51:17PM +0100, Raphael Gallais-Pou wrote:
> >> On 12/10/26 15:29, Mark Brown wrote:
> >
> >> > from the drm-tip tree.  This went wose than I'd hoped, I think I might
> >> > merge drm-tip before drm tomorrow, that seems more likely to DTRT.
> >
> >> I'm truly sorry for this trouble.
> >> I don't recall having merge conflict when I push onto drm-misc-fixes earlier
> >> this week, which is odd considering your conflict.
> >
> >> If there anything that I can do to help ?
> >
> > This should all be sorted out by the transition to the drm-tip tree once
> > that's completed I think, it just looks like a typical noisy DRM conflict.
>
> Ok, so this is an interesting one. In your previous reply [1] in the other
> thread you mentioned:
>
>         drm-tip is actually just after drm currently but I expect it'll work out
>         until drm gets dropped.
>
> Considering this, I can reconstruct this conflict.  The actual conflict is
> between drm-fixes and drm.  drm-tip already has a resolution for this.
>
> Now, since you merge drm-tip *after* drm, you already have your own resolution
> of the conflict, and since your resolution and the resolution in drm-tip differ,
> you get this conflict.
>
> If you move drm-tip before drm (or just remove drm; Dave please ACK) you
> shouldn't see any conflict for this at all.
>
> That said, I'm not entirely sure the resolution in drm-tip is correct.
>
> @Alex: To me it looks like Mark's resolution is correct, can you please double
> check the resolution in drm-tip? If I got this right, it should be commit
> dab95b94f727 ("2026y-11m-25d-14h-36m-36s UTC: drm-tip rerere cache update") that
> carries your resolution.
>
> Thanks,
> Danilo
>
> [1] https://lore.kernel.org/dri-devel/2f2a886e-4d28-40ee-aa21-163425a73bb9@sirena.org.uk/
