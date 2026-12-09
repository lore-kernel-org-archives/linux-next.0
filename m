Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799126;
	b=YzFr6wSlLFEPE6rZMa4H6OOG8u5E9CISYFwVMNzVkJVtmBB7HlrwPcC55fjcKv+J6ZuH
	 OB/Efk00wnyimEj9r3tGjgVL6SOKHKOo+mzQ1Y/mX8KT4q5oaOO48Nj6YiMYUs08vhAbj
	 yC2bOdJqT31dL0cO13OMUGu8URjkRhGqxWcxYk6Pg7dy2H9TsDDVeP2jvqEyHgeXX0TCS
	 e1DjsaTUlyRjfr+wwRn8jYqBravHANvmW4GFIsUeF50GjVjAHH+yS/RTmJFs3t7FkAcQ2
	 bQxCNE0Ma36iv5FMolkB/QP54oSyA57dnFFAwn+LloxD0zwpaSNlwcNSQA2Sm/Dknyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799126;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wLdReaNv8w2wlb6DQEzaFqQP+lnabyk9Zu3pTU6LnIY=;
	b=L5F7t+OlPVm3R5KeixOCE62pyGx4sUVmMvpjvQB4JA1cx/uFAyQYPGQ8ZdZEoyQrmkIJ
	 ujDKUvZYx67NZ08S+rOzt2vrgYEWVeJCf7I0303564S6RlWe/WvXSh1o/ckCeHlFXl80g
	 1qqdBvB8UHy13/2GW4T2CmTdWjlXm0rPGMe5CaRRhCzEpzTnkI5UvWHTo+T98Gwogbp8X
	 PTxGZelTG5367lMv8A8z+B31wQSbWaem3l1tqKf+41blROH0A4ZYVIV7UVKQkd8MtdwoC
	 xdP98hSMrD5r2bOPqtyLcfBf974jY7uMBcxbj2RFWkZM8bPWOY4Xx7fobQft+dyWESA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=e89OhKh3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="R7JW/QUz";
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BD3606A334
	for <linux-next@vger.kernel.org>; Wed,  9 Dec 2026 06:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38BD3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=e89OhKh3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=R7JW/QUz
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 991BD7A0178
	for <linux-next@vger.kernel.org>; Wed,  9 Dec 2026 01:52:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 09 Dec 2026 01:52:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796799124;
	 x=1796885524; bh=wLdReaNv8w2wlb6DQEzaFqQP+lnabyk9Zu3pTU6LnIY=; b=
	e89OhKh369irooLQaiQmxJZghVeXA2cQjUMqGkJ2VmsZxzH4usIwxP5eT8Ov9NKn
	doil28KmvnW/MB4cGHhSez7l33XOMnyuc51iy3eyyyJ6+CtylyvGvPdk5HhpRkw7
	VyIcQwl7QLONYd7CGBpKMGg0x+CYMNd+vmW2SgCDNBrCy1XwVAF4E8dL3LejE+Rl
	QSQRCbXPYhYdlmpTHc49fPe6LyB/wxUmswlYID/BQQQfWrrRmcw+9tAXBKOd4c51
	TLp4g99h2QhQUB0okddnr7BKO+XpK19++4Fa16y4ypBKYkLFde2cJr74zZ1uwzDR
	Y1HYtR1vc7znPPFVYUaHWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796799124; x=1796885524; bh=w
	LdReaNv8w2wlb6DQEzaFqQP+lnabyk9Zu3pTU6LnIY=; b=R7JW/QUzQM5jNZ51Q
	WWgagCrnVRb4z8Ad0/AM92dSIisGKv++bA8yEHCIOuhBzuS9Iar/iCIBXLLoLtNF
	iSJS8piDkvingNU6a2rAVj2vh6pXMP02TiG68pvrbEh+nesKQJwRrTBQPS81KfEf
	yax5E6wAVBiVdTY4kbfL2b/pwF2MkHD9HBEX+w9c3zpWeUv9jsdibF49DbEdk0kU
	5qUMiCRMZK8oYh47+nZg0psVObPdS6w+IUL2zLEtznY/JRzu1Cvf/RRBODtgpJB2
	XFX5MKC+NdEaE6PAfWscPH2SKUB9fngWkEc04fnVwfumE/xXagA0K8EwtFpnj9u5
	jSsVw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796799124; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LW5leHRAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Wl6UehFgWMQEUP8zWwJlbm3X65Pi6Ab4cNmzDGRRWst19L0
	U8zOYPjW6cNRyM/eaDh6tNWSmN25stoli54L9luOvWAZKOcdLDPAj7qIzUOPaxeR
	p9Pmknd5PULYQqUdtOV0MHBbmhA4vINXsz0JFC81d5VXhFNky143OmygmdovgRvD
	kAYV+hqKo0lx2S/q1ESqbEwL4EAD8WhBN1MLO//e5IiRe0Gl+knr0g2QRxU9nMTC
	lXdGeJ6MyCBfK6BseaBB4IoQXvjnsxTueKLSTUA16/+C/qRECapsCmHEWJ9rGOql
	ooROmrxaJnKRrbjGxjbotQhFWqbW0Vd9jdyoeFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-disposition,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to;
Message-Instance: m=1; h=sha256:yD8p59EjasqLqQyZTkACmSBAdB4n2lZZjtJnjnmeM4w=:wnFXP+34AVCeWztH39TIAgQ4Y3eFS0U9pUNQnf/A1eA=;
X-ME-Sender: <xms:k_oYayOBPoxdskTlD2pkecgeeox-qoMaB6yH_0FXf1p--vjs9Mktwg>
    <xme:k_oYa7cVou8747h6r8t3OYrZrtbpcc5s4MDdcINkE90KSXLtlpOq9EwVKckobJ14k
    luCRW7sY4PpbU9jg6uATpoFyGcz46_uiApkzVN0hy3lhimKjks>
X-ME-Received: <xmr:k_oYa2NGX6TcUVemmC-4KK6iNJRltJJOPYvY7AoFporN_X_X_IhiV78Wz2nXsJPtFxL8kD5i3iI2BEhR3AZz9KFQRg>
X-ME-Proxy-Cause: dmFkZTFdhOlXbmZ89wV6YnPb/2BTWCfSvSqUXksx1ohcfXtBVuNC7T2VslQTXkcTzdJRSr
    RQzCOrH5tSS4KVqyhGCMdiuaOHTw2WwMFroY/J4igfWpSe8zEZYSGS7is9EdwTSBsjnmph
    m8SNT4b3vuYfxlggperwXnya/n0hzNrBW+Q86eED8JMVLda2SAszvOCDOvFZcD+FcYoEFJ
    Qg83KajoY5obc7EQYKgx6Q0yuSv2CBcNjzw08+rEsbP3KzRa/YZgcyaxfoBZJ/j2H90qX6
    3pYae7Me7XP5v+K56lfkdB5yjMlUZK68E/5fgUpqeQYNItf8IxIrOYOwkJO35HSwdCvBPK
    Yn7Tne3bEt6EDoiEJJfjx0n0pFesOquYdaw+DFVp0tJVCgVXqyM3/LJJsNBYB0SB0YKnYo
    mdnFOv9x/i7SgYxHhJUOtGeZKVIWMNafocQnIwSYAZlyGQQQQmyPCacBm0bcw2Mwo0gIwa
    +ONkijVMHJCQRga4X2TYQzOd7UeE/jZrTFZULf1x3buB7LGUgHcNK+uH2nLQ19ytHOju2P
    RahD7/kN3WuLrEXz+BAPZD6kDZ88FxK8xWvHlsplSiLQ5vNOb4rI8pHsjOJgPnZ8AX6bly
    iITIKs/RRo3Dm5xJmHN7g4MHY2xDnYzb03JacNitmRdhATsV8brku7gEj6YQ
X-ME-Proxy: <xmx:k_oYa1axfm4C7sGgmP2JyFJ5JE8hSmeTOvoJM9HHI88eexRjuwr3Qg>
    <xmx:k_oYaysJS8PnXB0WumO7zDRWkq1d8pm9_eYX04PE7uu2Eu9A-_SVxg>
    <xmx:k_oYa0rgC2Us-OrgWTYtdeajBSApL5iqyLuCutwDvyBvVN0phRscWA>
    <xmx:k_oYayR0gJmn4bbZgEJLiu2XGti150S_mI4Ma-OuWpfz0jIa3zLHJQ>
    <xmx:lPoYa3c_qdKDfIngT5rRMHYfABBh1cck7bRI3VM4_7sjjivsbTY8S_6x>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 01:52:02 -0500 (EST)
Date: Wed, 9 Dec 2026 15:51:59 +0900
From: Greg KH <greg@kroah.com>
To: Nicolas Schier <nsc@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>,
	ChunAn Wu <an.wu@canonical.com>,
	Nathan Chancellor <nathan@kernel.org>, linux-serial@vger.kernel.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <2026120938-crease-earful-1602@gregkh>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
 <20261208144949.2562130-1-sashal@kernel.org>
 <axg1EsXcg5uv1Cud@monoceros>
 <axhXwbxl2zFsK0yj@levanger>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axhXwbxl2zFsK0yj@levanger>

On Tue, Dec 08, 2026 at 08:17:21PM +0100, Nicolas Schier wrote:
> On Tue, Dec 08, 2026 at 05:51:36PM +0100, Uwe Kleine-König wrote:
> > On Tue, Dec 08, 2026 at 09:49:49AM -0500, Sasha Levin wrote:
> > > On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> > > > So I shoudl apply this to the tty tree, right?  Let me go do that,
> > > > thanks!
> > > 
> > > Sorry, I should have said: it won't apply to tty, Uwe is right. The
> > > list of device-id includes in scripts/mod only exists in the kbuild
> > > tree. tty still has the mod_devicetable.h catch-all there and builds
> > > fine by itself.
> > > 
> > > It's only needed once the two trees meet, so it has to be a fixup in
> > > Mark's merge, and a note to Linus in whichever of the two pull requests
> > > goes in second.
> > 
> > Alternatively if one of the two commits is considered stable (or can be
> > made stable) that one can be merged into the other tree to reduce the
> > burden on Linus and the one creating the PR description because then git
> > gets it right by its usual magic.
> 
> Thanks for the suggestion!
> 
> 
> Greg, I pushed tag
> 
>   kbuild-mod-devicetable-deprecation-cont-7.5
> 
> to
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git
> 
> which could be merged into your tree and then Sasha's fix can be
> applied.
> 
> 
> Otherwise, if you can provide something stable from the tty tree, I can
> happily pre-merge this into kbuild for v7.5 instead.  I think that would
> be even cleaner than using the kbuild tag mentioned above, as we should
> get better bisecting compatibility.

Very cool, I've taken this in my tty tree now, along with Sasha's fix,
so all should be good going forward.

thanks,

greg k-h
