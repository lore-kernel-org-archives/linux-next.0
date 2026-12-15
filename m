Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344186;
	b=iJs3Goya2JrfJ9FBIj4f9emu9zNXa127GA9XvreMWMio68maaBCEKj0yUz6LH5xQQXEC
	 mj5Gc+11QErlyNeUIThN7XpvPV4u8Y0uDV+Zcjvki7xHiD31IF3txuRnae8unzbdEBXDV
	 AAKpnoug8kZrH+LKsppmTSAda3kVXgp81g2sxC6NLHNaW28/uKi7YL/qEIwfV7c4ChNPy
	 CbWwoarBvzwaDWMoVpj0PYBKKcGV0lfFeTL19fep3kc+g5lZbeZ4jhFD6H0Otmw4qmPC2
	 n1vZmaYaPhPI+TJis4uEGa6RnwUDGOUHPPNNhICY9h8cBc5ZZqIZgqupxawMNcRw1Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344186;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9AdxCh5+1EUCYUbCT7yb7zyjI1ssdoggcvW8+pS2aZk=;
	b=i5ktRJu6kszC6MVV9wlU+jE7tQhRihim9cEQ/r1Pq+6wT5bdm/NjhpONb1lzVu0vgc9f
	 5xTYrLufnMxXYktxG2bM6RKfaReRPIwVbkFHwOnAV2o4kejrUdM+Ys+QzAFxf3IXWOBtr
	 Q/DC0B/0kV5d/R256t+x/xfWWY5dpWdgVtNDE6qsvmvbqGCLAbUzVWrWwAMRsaGHk3AP1
	 J3iZ3g0r+wHD7D4Vdi9VGxWdSaekTiDwEP9Rhl0YqIYGo5rwZ9jO7k9cff4JujSnyyx4g
	 RDp3sZwz10jS2li03NERR2SiTx6oydl5HPG+jXXsO8+veHdTQxmQbC2GbxHoyiDR1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=j1FjTLui;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qPQ3aqWy;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB030606A31F
	for <linux-next@vger.kernel.org>; Tue, 15 Dec 2026 14:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB030606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=j1FjTLui;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qPQ3aqWy
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 12EB77A00BE
	for <linux-next@vger.kernel.org>; Tue, 15 Dec 2026 09:16:25 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 09:16:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797344184; x=1797430584; bh=9AdxCh5+1E
	UCYUbCT7yb7zyjI1ssdoggcvW8+pS2aZk=; b=j1FjTLuiNfAJGdIdZqwbOU2cxg
	E4cBML6ogkDNcUP+uzNlSadEyPoOm/G863lIgKLe2WfbIVkCFYXBfoMW8PBKDhu4
	JY1GkinAU2sI/rCY3ofuDW1zusPIls8wqJVD43u3sx1OvNdP10LNLEURJacpifJk
	1tEQNDfIwtfWdvRiNeFQhSP905lV+Z9Jw/rwVUA86x8YMyrLWohbA/q1x7K7NitJ
	VIJMCWmtTZmuRQQhNUNB6AaMvuQ4rwBI65SJxZnSfww37TmITpmKOM6wRvwpkpoD
	PcInbupoSqyJRmaNpxRJxuKQtoFh8K3rNdgcEz818Vyf9O2/sFaP8AOLo0Tw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797344184; x=1797430584; bh=9AdxCh5+1EUCYUbCT7yb7zyjI1ssdoggcvW
	8+pS2aZk=; b=qPQ3aqWyuh2NVuv1gceYl+/OjezNthkX7HhLogQTym6s844S1Dq
	w8Am0x7FUc9lC+gU1PcOT5mH7ns6rp0dA72ek2tGpCOIfOHrKIWS0DkkHuyIUTVo
	8ztmUsGuOM/ypjBesCLuSvwTq/nkTzmvsmqAfI6y5W7SnWjoDYHbXA62uVBpgpVk
	J9tGgrAu8zMwBbTDtH2PdzZzhcakI3JQbt/doKnSVuFv3wWmDKbxXcRL/oiCQhDR
	pVNTy8zpGS6p9SvNp/8xBeCs9afbZLRpkNWCLI8eccc2UYf/aJ7aVWIUq9Lkcl6O
	q1uJKeqh13pxYy+5uz69lyEXALww5qgdo2Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797344184; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LW5leHRAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Ala2QvjRkcaMA7pA/It8jRRtqNacIqRONASzH0bGYC7FL4X
	7aZRiYH+MepC0EhLMtwgFF927x3OEkCP1X5jLF9g2RLDx/+/s7mZD0ZIcchZxeUI
	pgcawxUkfST9DcsPU64ysEQbu9aODFsgfzZYWjxJY43cRJShEzMbFH/gJxtImcNq
	Lg7TM8nQ2y7700AYwicp7Z3wUEvtj1rWdvJQNJ2wGRtfCE2p5rKmouDORVC1Utrl
	/uZB/PyEz39sLZRvJULE07IsqU/xOLaZqVSnFsEJnU3IJYPWn1VpIjFMvbjg+Io6
	+NhZ6ulG+Kp01ahEelzmZ+EWv6PSHJSr7Suy2mA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:faCmby6Z5JEBLe0Y0vvDRW34qH7VbhyqtNqVdVwa9cA=:jVROlTVco03b0rxIES9WbJOVXLPjaUGEmhb0KH8RTbw=;
X-ME-Sender: <xms:t0sha2Tk9RQbFA90eQaJ4sezSvDV95fG-vPmFlbO1WTBeE-fHdSwgA>
    <xme:t0sha6RUmvuPUJWdjsKpcHOOJnv9dUOLjL-SCqAm--6DOButMYIH5wMUve30Il8xu
    sDl22o1FUstXQHaNDqQcFI8SfKWI8mQdXb9i0vmYiql_o3jNBs>
X-ME-Received: <xmr:t0sha6p97X17lIZEYkpG-WwhpWSJxvzEDK99UH-Nrjzz-APmNse7_W_iGdHWXHOH-Y45nT12j3gP63MeLNJFun2U>
X-ME-Proxy-Cause: dmFkZTF0/PbYGvf73ZOgmt0FGMxrn+f3JNdVFLE9gKQ+Yu7btexzMrKKUXsqG9zgyIXjK2
    gIN4BFUJaNY5mUKWbhw9SQ9En2qFzcd/x/r5mI3ah52m8szGae4RVbHtGNahSK0ZEO0kvR
    2U6JVNKuer+nAPWoun+vcWZdXs4h7ES4V3EvWjd/dImxCsG4Ahz5BWanKWDOn05BKoXB9y
    rLiQu2RGKa+AF7hFCYCxQQUxxT3r85XbZYE6T8Yiy0IjQQEYol4hhan5PcKnF/HFWKMTxb
    meDr/zUxdJh6uWy++hKHeKR5cOaLBL8g7I5ZOpaI58T1LevTPdhThNMfBZ56tY+B9icILG
    JLWJhmOFbqzzfWhDRhqsTVglMhHFEl9yD8TXakd92LC1OY/k6LwHiyAGivMP5Lyk966kKn
    CGyggUgM5Uj2kpD1XEP4cF5WIZr6inT4JjlNGaqOOFH4fdcDnYshvP7MFK+xHOlwyPMfgm
    m/EvfNKFgcGlIrO0l0SeoHkAQviddcQRCEst+ZBjG2YXbmXhxZjueHtzbv2P+fRNCdE4kV
    Y2Fg7DXOwiVSVk4mFD+lZT324GFTCApzthGBAkXjX/Y0tuvQWneRDr/7PI4waPHKEqCnFA
    WSGabXAz7gRAxKBK/wpQBY1Cn+dnQvMhw/noILCwesYoesG+xJXCHKdKPa+A
X-ME-Proxy: <xmx:t0shayCJIxO7mdh8mFMiVwqxa01fDhVHEVd2qF92M7JDZZ17O9tjKw>
    <xmx:t0sha3tg0ww8aACX9jX2hGnlo6sbnQ68byoKls62r-LiY20U_dEzAA>
    <xmx:t0sha5YUSzZR7YiPNBIdODp9yi2-2hXhrOzXhB3DSp9MUnRt9XP8iQ>
    <xmx:t0sha7GNa39os6pu9EZpM4PF2_KiusFXpExfONeIljQvA-i1HEd6nA>
    <xmx:uEshazQicN9kZX3Ma4Kyi65Zj9s-j1ipjdX6WNPXr6Z_ICLuF1OS_2th>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 09:16:23 -0500 (EST)
Date: Tue, 15 Dec 2026 15:15:36 +0100
From: Greg KH <greg@kroah.com>
To: Mark Brown <broonie@kernel.org>
Cc: Chen-Yu Tsai <wens@csie.org>, Chen-Yu Tsai <wens@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Long Zhao <longzhao@ambarella.com>,
	Maxime Ripard <mripard@kernel.org>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Subject: Re: linux-next: manual merge of the tty tree with the sunxi tree
Message-ID: <2026121530-scurvy-handiness-2eeb@gregkh>
References: <ayFKOx80R0vtY-Fi@sirena.org.uk>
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
In-Reply-To: <ayFKOx80R0vtY-Fi@sirena.org.uk>

On Tue, Dec 15, 2026 at 02:10:03PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the tty tree got a conflict in:
> 
>   Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> 
> between commit:
> 
>   beb5c3add70d8 ("dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733")
> 
> from the sunxi tree and commit:
> 
>   4ad25aeb5b21e ("dt-bindings: serial: snps-dw-apb-uart: add ambarella,cv75-uart")
> 
> from the tty tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
> 
> diff --cc Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> index 532392dd54cf1,f380cb0237a96..0000000000000
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@@ -60,7 -59,7 +59,8 @@@ properties
>             - const: renesas,rzn1-uart
>         - items:
>             - enum:
>  +              - allwinner,sun60i-a733-uart
> +               - ambarella,cv75-uart
>                 - anlogic,dr1v90-uart
>                 - brcm,bcm11351-dw-apb-uart
>                 - brcm,bcm21664-dw-apb-uart



Looks good, thanks.

greg k-h
