Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241316;
	b=rdAlPHtqtFcNo6KdG3Af+/gZIHaYnYMZ1EwCUxf18nlm63yYTUTGLpCEurEUF/+Pdv8a
	 RJmshBlFNTYKB/luDFc2pXFShcqiVTZcypEPTKZXwG4NVwuB1GkHCpvwarY7A94Xq4LBD
	 lepUwfy9Pkbx9Bs5HzaglXkIjaNTzJM/WVN0Zu8k7u/iSM7J/J+TuzHZrBVgQG0LfSze4
	 DUUYcGG4N6YUs111Az7RI3EFdiNyi6hc4cCn3fzi/QbmAcbUogwk/5wh1WND5L4fkVcAS
	 gsUWXCPd9CuiMT0hAqdhtMiEhcCYpusmt9iXlB8/q9pZ6neKF4A3WSlHyEFTElr+P9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241316;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5xNbAPdN7YHAkTTd3l7kFyyWwfTnKhpSyscQGiqUoV4=;
	b=V5fRq9K3V9IgvS30SzsDd4uSkJElTcBrBXGGpi0Co+azH2flpD8kx/DgLhYznWUnOLqw
	 iMTHGDKwnjPpR4aL1pPsgW1/Mu46ju9KoUF6mv10U8Fb7W7V2Pf3omw0YKgIYdL0fnZd8
	 gT/sec8vjST4qlJFZREDugBSTSzPIcfwbI3QTuvS4nwK8me0Vm9tZHeMR/VGXaPxbG/WJ
	 ZoBeb15DEJ0FR89Y/qtdTH+D0zC5xvw3uJy/uLoy+NDVNxfY0+kCh6iWNsgR7G2rx/pXq
	 +F0CjIdhjDIaj7ANGW26mhPWwXRWKAiAPQ7QWvv8kQzo9OswxisBv/oevI7tLzwvHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=c+0ev22h;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=135eyhyT;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EC0606A327
	for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 09:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EC0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=c+0ev22h;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=135eyhyT
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 81E6F7A00A5
	for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 04:41:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 14 Dec 2026 04:41:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797241315; x=
	1797327715; bh=5xNbAPdN7YHAkTTd3l7kFyyWwfTnKhpSyscQGiqUoV4=; b=c
	+0ev22hq5gEd2G4X/QzaI/ftePEFtVAD5iY2eAFiiKFveni1GTXTMXNM3T4y1B/L
	WkyreV4GD2NxixQirhFm7pjkdqhc/EhwEYLN5gB/57cM/8ucxm0Qb7HTnPRXyjVD
	XVFH9wCv0jgRg7XgtepP1iLYXpGHnd90qLdWW+ZisdEmPSmFTD7aJMOVKkxp/bS2
	4HxxgTOLeE72bQWquoat9w0job1s3f7R2xpW2QIBdzkEzQtQ1ctX5ELuGFEWbL4j
	zJCnTYguBtPZNEgz1DH3T6CxC67RxgLcfeDxPXHiQD8c5rtG0ic9L5l+UGNpi8Ir
	xAZ7yCXgXaT0MdctULdhw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797241315; x=1797327715; bh=5xNbAPdN7YHAkTTd3l7kFyyWwfTnKhpSysc
	QGiqUoV4=; b=135eyhyTQ+AfJAL+J89hT5Uc+4TY695tk18t4kgkxUEpMdcry1B
	qarN+wck7mhqQQj4FsKYNht2DDPzoA6LXBb4bYTquF8qWl94tKJsFmP2pAum5Hk6
	uPHSQ/nOxOyj0YBPnuIYAuAgLRlm+Cb8tyO9m7CODwLfBNPG4iFelBHH81oE+ckC
	DKhoo9JH0KB8diRC/RWQz4OzGQbmjVi0VVkjYvJHKqsHQkW546N4SKDk0JKnwUbl
	XpbNiGxNeoZH2S2U6g7XUL0IbOkoYTTu0JQVNNUZLqdMDAO939U71NRth/N34rOM
	tywQB2NHaQcZOXuEAljORNWgEyydqlv575g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797241315; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LW5leHRAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:oVPe8Jun8PjCVcI+F7x32f2i4SD2z65y3kIOaaPz9IbnNPp
	y49gdAXZ04VDbBm+PQ9LwyrqQfAz8Mh/gCAjKpNXdiB8NvmadrUedlIQB5B/nHHM
	WH/aSGBWvLTnINs2lbHlYqDQCdKNVHIQNuSvyvKwN5FJSHP7Dx8n8SKZuoQ0MePM
	65LI1OaQ2Gs+FHe0aTuF5Mc2JkM3OBGHHRiHctxw+pnKcPQtnKGXfq+7uRM4NwnQ
	9PYPZgUx2XBUm9kxOe+BAvlhO5Sef2br49t3tjdfhM85bpsYfvQNBcwAcZtDMeBR
	Npwad6MM+Hu4Rkjh+lNJNZB7NhIZyL4AEbZBBbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:o40empgxfQq81ffRlu0gGl+lLrqhcqFTOi/EqDEatqA=:/HYTR6uDGukFnet0rwiSX6KcCNY7C8EaE9aEx2LG1Uc=;
X-ME-Sender: <xms:47kfa8epgHTVji8VxEDbwNRAe9QpiiMRvFChbSgMHjCF9dFYLf8Lng>
    <xme:47kfa1-XjzH4jQ6KErv9TrV-m0Vsw7xSztkJv7eBTG-3UgnflQ_rSEfAp14Q-2H-e
    Qbm1z55nDVjquVx6Pe0smkx7pcBHyTNyQaMV0M3hJYkpllhKy-FdDDA>
X-ME-Received: <xmr:47kfawlJGHQJUrxyCFC9TTRvGr01wXU1aHCL2ePKKDJKw_3KL4PJ5Qi4yEcfOGZVSSw2UriHNrHV-5H38ODayC4_Ae64>
X-ME-Proxy-Cause: dmFkZTG0Ndl499GkM+/b1HWRKrqKwZjLI3ARGO5jjOXFllYeQ3tNiq4P7eoGdIJD4JVggw
    34PYe+LthaiLQ0LfubcWGrn61r2yOXmMoGlxgw7LfdSkX4+8YP7RfhhH7JnfvG09rYxZJ8
    QKaI6xcQ4mujKoRwhJ2YLLu3uUblPZlak/bbDKYJlbG9/zeqaTa4d05Lbq0nZ5OmkvYPXD
    L5CTUG/gmicBIPQqzk/1v8/FbIOQ9TwHamYCMlO/uuredJbmw55O2XY0/iLm0t1Yj285wU
    MctuYNyDb9HxbgcM/ggGf80UqbYJYEjNIyfqsFuuss7a2alBo3+kZnLfGKNIlQsD/DJ/D8
    7mWlRwadBcoiQ/nOfaFK30tEbm4u3RLxceNl0e5HviYe+vyQwvb9EzguIu764YOFY2PvNS
    KPVwom1qGuh4VpcAwSt9FfSDQmwff1pYKlOz5QBpmjYz2JqSQKPj/SOFCegD9dHVKt2EjL
    3kiAF+mxNtuLdzAKqhaxnCuKG0Xjp8O0NLjRISvdXuI3NSEjSA0rL5Gden2axZ/yTBtbui
    fpsUPy9d48gETfdGhx85TDoSVZlrZJE9YfRLdC3A8XfL8UddDI5hidPnyH7rzFtxE8bDYA
    +UxDgXYdQHwUgGrjUtawxjBrsqo3ecR0yb236xFe1A7wrfyB3yl/aehN1X4Q
X-ME-Proxy: <xmx:47kfa_-v0mw3y3Z9VmpQiTfs6EyodvPx5-cvFBTrrfuj79EoxfxmsA>
    <xmx:47kfa2kTu24rG_CBMSWLgp6jJTJwqZX1vTjDmiqW1a0O4wkKFEU3yg>
    <xmx:47kfa01aEo_QVnj7knd5605pS2NtZfS6ASfG-P7ISrlHVtQunnk1dg>
    <xmx:47kfa5qu19r4b6OL41J94k3qWT3-ncOXUGKUg4L5Advkx5o-D88-1w>
    <xmx:47kfa-Nn8iV0l9CsKYj0j7agjl4NT0GjAsT0tcCcskKoR-mxKyMtVYFB>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:41:53 -0500 (EST)
Date: Mon, 14 Dec 2026 18:41:51 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the ieee1394 tree
Message-ID: <20261214094151.GA14942@sakamocchi.jp>
Mail-Followup-To: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Mark Brown <broonie@kernel.org>, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
References: <axarky4tRO0YvjsG@sirena.org.uk>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axarky4tRO0YvjsG@sirena.org.uk>

Hi Mark,

On Mon, Dec 07, 2026 at 12:50:27PM +0000, Mark Brown wrote:
> Commit
> 
>   33fc113b2ccb4 ("firewire: core: use IS_REACHABLE() for modular KUnit tests")
> 
> is missing a Signed-off-by from its committer

I've just pushed an updated commit history with my Signed-off-by tag.


Thanks for your patience.

Takashi Sakamoto
