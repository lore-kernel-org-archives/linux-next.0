Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147714;
	b=V8t1+LCOZY6dcIObO5ztE5cug9Ptu1N+XDgclOCWmiCii89iPwxYHUhIFBskpInZFhFH
	 UGYrv6sBnqtZtehQO1tYJx4TBWMrEvDC17Owk7tnwEx7X5FbZZWjxmAPfxoyprIptFEql
	 YQSnUoyy2eNLQRQCaqmA8hnKGfVWQUvWRftWS/kY6dSvx8v5ephV5y3GrV2fzRP/rM3aw
	 BMbnpLKKAOcbOYS12T2M0FUhjfkSerOrULAvmrW7KZsxEQhnouHYpkKSyP7/GTMhya9oJ
	 yqnFvlRJFvYHPANh0JACLaV0DN6NBMf/1nFB9WoBPbHYNcovJFWH47FAUaa1MPH+puA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147714;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Debian-User;
	bh=VEV2wXl86zq73JgZiPNPo6cjJ1nTRzmPSAxw9k/BnPg=;
	b=e4TezMKO9zsyaTYYCMTRgiquvc3wzxYYueR3KkEgYr4opIeszBxikeCxx59nFUn03aMc
	 JankJ+8XhZKrrMtYWWU8YoqSCs9sRnFrCLS8136msz0WkaQhIZZd+7oa0014dDc6eZHt5
	 MO0mazCPSDBVVCxu1zJ3cqEfG46wBe2VQqffwYCoDVwbc4B7oFeWRFXPNUW7issvVQ8Ol
	 pgfIwCgqFYCzOO3ep45TRBGpRtjDciCS/ERzF0PYstKf0Ic6fajcW4D8nQXb37QropUH3
	 3TNdYGtEfeB/aFE0Poc8RrCEfK6hjWNXGv0Px3paW1hbz8/vU+8L2WRoN7eD2yDCx0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=C4YxWPj1;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3355C606A31A
	for <linux-next@vger.kernel.org>; Tue,  1 Dec 2026 17:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3355C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=C4YxWPj1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=VEV2wXl86zq73JgZiPNPo6cjJ1nTRzmPSAxw9k/BnPg=; b=C4YxWPj12N2Gl+E6EQzBxrA3Hx
	e2t6CsLM5xRJ42I6rbnglBIrLeXZXrUcDOU8FbgM7Zbz/nGWys7oAOxhl+exiC9knCgUbHbbDcZOg
	kKS9XRottMHlOK34PBbmCPH/iRBp1kWGUC1R33bQAhMgfbQTy4HBdJvPMmAgeEZE8DCLB5Fqis1yi
	gSYlFR3KqZJnrxnA7X5ndoIuJp2Xw/lPEaF6L4EnHcCFIPIYwqZsX88pjLN3BVq4fCONiNbq6pHmp
	Y/57wf9Pn/c7ju+vd/kGsIkg68Ye3BVhps3OqiFTKqADm3l4pzQSSpwBVk7ODdBSXFb6OsBpPn9OT
	pLB7sxQQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <leitao@debian.org>)
	id 1xYS4N-000uye-1I;
	Tue, 01 Dec 2026 17:55:11 +0000
Date: Tue, 1 Dec 2026 09:55:06 -0800
From: Breno Leitao <leitao@debian.org>
To: Mark Brown <broonie@kernel.org>
Cc: Thierry Reding <thierry.reding@gmail.com>, linux-next@vger.kernel.org
Subject: Re: [PATCH] do_merge: Make the build fixed update consistent with
 merge conflicts
Message-ID: <aw8J3lXfSyTYkyeH@gmail.com>
References: <20261201144647.994582-1-broonie@kernel.org>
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
In-Reply-To: <20261201144647.994582-1-broonie@kernel.org>
X-Debian-User: leitao

On Tue, Dec 01, 2026 at 02:46:46PM +0000, Mark Brown wrote:
> When reporting that a build was fixed we put a blank like after the message
> but when reporting a merge conflict we put a blank line before instead. Do
> the latter for build fixes too so we don't need to manually fix up.
> 
> Signed-off-by: Mark Brown <broonie@kernel.org>

Reviewed-by: Breno Leitao <leitao@debian.or>
