Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585439;
	b=Ce1n0ziNzMcEjLn2/NsA1h6lEWH0HRJUJUTa5Y9Wi3i9Kh6d5jF21wMOI0uHMd2KIMhx
	 GepecFEXEWDvykXNDFH0LazsvdzswsPuWnO2YGieuZRLX+an9WoU3RAG2Rnii1qZqFvW2
	 0O9cbaHYgVOIxAUPkexhhyl9pUm+S4B8tarwis6CaRR84o4yy56KttJVScqIJ4h/iGfYQ
	 PywfyiJ9H3r96kfdCUB5eHjcqaIVCKbMuWvNr9+g2DCenWnO0Hz2z+khlj1q3DZ2+IP7U
	 Cc/mK2nl8LCNUDYWVXraeNlhjAmtxwWr7a2cT9Qa1n2rT/lM+fVOgu0eqYpWvUO+17g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585439;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7b7qnkf2LvM9+1sqz+JX+GxN6Y3a4+znpTnfLRrS2qs=;
	b=t70NZ0z6aSuqxiFgUkM57zOv2ffUpu//GKrKSg3an3KiMxUnk6kNun1a78FZQ/pscmxg
	 Q2a1vbJaMVbwC2Pmfc6VDeoPLSA+XdmDN+hg9cZeiELpxdnVdjs4gKZ6w2B8rb8wdMCji
	 HzovFuO3W6/Eb+KGTvSv+3nVWPlv5zsYsZHV4/tLddtPRqhYVBAUy7RQw1UiyfhUGCAjI
	 52Bni1+wxq+1Z9EvFx/qZk6TW9b/mBcDmoDatnxQp6UuDN9DOEAiUdnHZ2DNnwBESkWJW
	 emLv5AzSepGbSvsPCTgM2NE2vx+p/+ZOmqV9o06YuyUYX7QiOVRSyeYSDDxS1at7RRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpRTEAzy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05891606A31F
	for <linux-next@vger.kernel.org>; Tue, 29 Dec 2026 23:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpRTEAzy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E34B1F000DA;
	Tue, 29 Dec 2026 23:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585438;
	bh=7b7qnkf2LvM9+1sqz+JX+GxN6Y3a4+znpTnfLRrS2qs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NpRTEAzy12EbngBRdpr0JTgYLL2BdBMT7CATkAdqWC9jtT807ZhdIj1qoETenZqOZ
	 Ter+I+e1sbK5Sm3oB/HIHJ+7csW7a9YX7dYJlMSY/3XdiEqIm5fHjkWG64zx69YTAt
	 +XA85iO96/UgLhrzpiSnu/8F+unNs0+kOSYdvEAeJhz5fqCcS7jNYIFFI+qlSLda2n
	 PF+6fwGv/V2qjFCwDonsgJCkjNKRQ3myUW2yzvgWpTRGBgQ6eHmuj5qz6FqXVzvI6p
	 RwPMoqJglAYch+BwrDYlaLFivTGexkS78KWp0FWq4AZpa9lpvVIPlLW4jMnW0IYFsL
	 w7pCzGf6IfnbA==
Date: Wed, 30 Dec 2026 00:03:54 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-next <linux-next@vger.kernel.org>
Subject: Re: Update i2c branches
Message-ID: <azQ5T9ObgTS8xJ90@zenone.zhora.eu>
References: <azLnKQED0Qxwnq13@zenone.zhora.eu>
 <05a4c50a-ed67-4ce7-818b-ff52d3eed12b@sirena.org.uk>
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
In-Reply-To: <05a4c50a-ed67-4ce7-818b-ff52d3eed12b@sirena.org.uk>

Hi Mark,

On Tue, Dec 29, 2026 at 12:38:40PM +0000, Mark Brown wrote:
> On Mon, Dec 28, 2026 at 11:52:55PM +0100, Andi Shyti wrote:
> > Hi Mark,
> > 
> > as I'm introducing a new workflow for I2C maintenance, could you
> > please replace the following branches:
> > 
> > i2c/i2c-fixes
> > i2c/i2c-next
> > 
> > with a single one:
> > 
> > i2c/i2c-next-2
> > 
> > The new branch will contain both fixes and non-fix patches,
> > including those intended for future pull requests. These are
> > identified by the "*-2" suffix.
> 
> What's the goal with this change?  From the point of view of -next this
> is worse, as well as the main -next branch we also publish pending-fixes
> which merges only fixes.  This is then tested by CI systems in addition
> to the main branch, we've had some issues in the past where people sent
> fixes to Linus that had unexpected dependencies on non-fix changes and
> this aims to catch them.
> 
> It is very common (and TBH helpful) for trees to pre-merge their fixes
> branches but that doesn't preclude also publishing the fixes branch,
> that is very common.  It doesn't cause any problems for -next and keeps
> the pending-fixes coverage for the fixes.

OK, then we can have these two branches:

- i2c/i2c-fixes contains the fixes for the next -rc.
- i2c/i2c-next-2 contains patches for the next two -rcs and for
  the two pull requests I normally send during the merge window.

In short, it's sometimes difficult to keep the -next branch
fast-forward only throughout the release cycle while satisfying
all the dependencies. This is where additional branches come in
handy, but I need those to be tested as well.

This also allows me to keep merging patches while the main
branches are frozen.

Thanks,
Andi
