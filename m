Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428839;
	b=tr09gw8vkzCGNrsDJ/HNOEFyejids+FgJn2OgEZFRy/Sxhk+PUJ0wRi1t1lPQ9cFFoxB
	 v0jOhtD3qWqRgGPZzByxShlsTT1nByPb4oAej9teY0zdfwHe/CsOd7mosFAFtOm8fYs/y
	 x1jAQoHiyYnDDfB8LmJrpzKIW1hggVg0tEpGJVLc+BW5PEMx2qbOOvlkOrmphBKZg8oue
	 jSBDq682gDst44XMNw5F/5tjaX+gqjq7qx17qkMrC/EdP3eWgCZTy00nsfT56AoNveJaQ
	 qMkb6bu9BgLqnAQYJ+rrIiaPvAdOiglHzetnNgEKp3OA0syXdb0tTOEQSXVg6ANqbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428839;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bxHANR0vN0VdcIbrg47GPiGEsqQ70g6K3WVNKEr/9Go=;
	b=m9Q+gOG/JzDbU7xaMNiUcjZHq4oroOjey7ySC6I5clTzxfnDFkfgw70Ar2zwfjov8Zo0
	 smqEf2s2opG6Anj/a0hQPC/XFAKBbh2uimaFHcjkURhTPbSiLxQKMkzaYISP96Ed3Ovuk
	 ZDaBBvNVAhWIfU8CBPH7xcfxedld015ImbJQ36bopQEghA9XpBlGr4LfuWh9MAdw41tF3
	 2y48cK+NyxddJgWqSAlCXCO5sID4R43KC5wo+7YMI4nhe2ENKlR9dXpwQXdLB7wonSvU1
	 mXOa4g0NQSGsRWw7MHO2nzuTB2iiMn3thD6Uu5vnnocVYzzsM/jjhDkYzGgJaOTsEyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b="cHs//EbC";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C0laJMmy;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E998D606A338
	for <linux-next@vger.kernel.org>; Sat,  5 Dec 2026 00:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E998D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=cHs//EbC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C0laJMmy
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3F5141400181
	for <linux-next@vger.kernel.org>; Fri,  4 Dec 2026 19:00:38 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 19:00:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796428837; x=1796515237; bh=bxHANR0vN0
	VdcIbrg47GPiGEsqQ70g6K3WVNKEr/9Go=; b=cHs//EbCIrpyF3xpCumudLWU1o
	otaK7kVwLoH63Hd4hxFHOLmZgbvcFgBTjMKuId6AUuchmGsBSLVVdjNfF6XF63wm
	DUjwUY1Dqa2mBhmwOrdOSQpkXdCOojRoh48uNB+xLqJ2d+RCwKNFC1Xvysp+vafx
	eYvIpxMdqoRy9iuxUBPPf1tij5Uv4AF4/3szQRDbO3xI57+H1xX+Pof7inp7lkKA
	NAjYNIxJt/Uf8+STDp3mJGGhlczvqqs4i6sUK6+v55kItFPbmW6aAzk1WPnROXyh
	xLCzpJ7wTp+TiuHSI6x2a7edzeEDnH2IH4OWi5HeUNOMLgoKWeNcb0ktgokg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796428837; x=1796515237; bh=bxHANR0vN0VdcIbrg47GPiGEsqQ70g6K3WV
	NKEr/9Go=; b=C0laJMmyeeVAF7Oqs9AzOPfL6O+b1cFnsyITnsQnvqXetWmoqc+
	dX8bNgHF20vc60f7C77NeSzZPSpBpmZBOJNwvIUk/9r3O3hUMZsl2ZlWWebxqsj0
	lwiyHc/3GsjTBg7pCOaFn8Ft7CaE4R6sOsGclgaoUgXjBSvaPyiT6yuYxF2A4+d8
	EVmKNpkEghWJYF0XBaEok4tqS/aGDxHOz+0Q108aJyUaeniHWNPvYp8YmJpDw5f4
	AUFFoy2W/dl3VfKa1Tid6Dm7uoSdg1fJxVwBjAFl2Ddn2IkbnjygIWLaZWNdrsg8
	yWhbsNjVZsfpGroXHqDM0Q5rdlQwzK094WQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796428837; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LW5leHRAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Wjj/4B//JUPKCWu1CcYyd6Cu1uJXbfGnaKh9unMr2wwp/qO
	ZDWi192sX9Tlrp3IzFXHmRjSTKu+pElT47saFHfYtcw0hw70p6vmMwVrN+iDHXGJ
	FPv2wbYVF/dbntNEXyHAC1isK4+affSjMK1Zv7vdzRlV9hVNZYZPtfqXixlMxeV+
	wQflJ6RTBQgIESofnGgERw4EOO36MUDD7YzZTr4IrwVIf8BEbjcAo058kLYAy4hh
	Ko56dGz2Uzh44uboXYGZb66drvEjAbMcc9QNwqvVvLr8k2jx3Vg53yxkygblbdMa
	/D03NiRRqds/UHo8fLnZRWz29w3fzRcsq6y7v4g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:37monzJZLTCRnvC7NQMvTK+qSz8qxI3eWJlg1JCs9LM=:ObOfYD9ph1pVNVNaBV0hzEdkNh8NWIuq4j0yvuGnr5E=;
X-ME-Sender: <xms:JVQTa0b2rUjqV-wDw7U8QVgPb1WFjddtniUoCfLBxgmmc9p0L1s70A>
    <xme:JVQTa-3jQxXVfWGL3Ae0_HqQyppEfRvJ3QAaot8MWik630CUp2PbRPULt6WxBpOa-
    CkGDLcSdJfhAwHiFAOLhCKKhdbmkWQadosp3i7RCINsMYxyIj0>
X-ME-Received: <xmr:JVQTawD_VUUIK8W6mKo29qxC8yhiP3f7HZqjkF-FT9kVDDcq26EVNVvED3Hh>
X-ME-Proxy-Cause: dmFkZTGWZCPJkt9gP9jqiu81x+Po3OeaN7ScDrNu7+Q8F0J9KUfrLVUuDpGzT8rFBkkJDv
    S+A+iwmfBfVkGVnxEP9L9ym/XTentUYEMlg5B7M6juafM3dQ/STB29yuIstuAkpUh15yTV
    agv9SciNUZfOgSTeRqFUX234CbiN4lvGX7NDBt8sNLop2WXx7RxpUF/jfy5/K93xaRXcNC
    NsQl/1z/eKFZjtAHw84RD/vS70Cg8c9NUYfenJKgM1H9pn3oLgYEUWpUcrRe3F/CEaTPmP
    ztBOvwQ+oURXRPMh/cBa+CBsNZ85wz+tQvSPBRcxDP2Jk2c9cNxNYF+DCBuXbRSwv3wUnf
    34o2Y1V656hYKGn+thGsHSnYSwCERsZw1jhODykM5AB3hrqajcjOxXoI4E3ol0FT5g0w13
    A71jc3AmgEQoN8NhZwcpYM1H5liQ0Z09lhN4oQgE+jNCZXMXoYx/CQ+crC1RvVSK+d6tPh
    m60f+B7A02Zx2UMsbgmz3aVVMShyAKMzKNsHRytUXb1JeYRe7gM2m7GVf+HzOcj6ARMZuv
    wvr4zhQm4ZxJHbR1j3vGm/3cDGRxAeyy2C8cqFjAdQVe3Qza3KUKWpoz4UJwAz3+fb7H8L
    VT7DVVhFD7C0olBSHvmlR6vffyKk1HFWl0CTUabFxqa2Lf+lkrc1SFsY1LHA
X-ME-Proxy: <xmx:JVQTay8GYhCuqgcmHhBl7TTQgKIT8o6Wd5XuDjM5LJonlceGDj2I2g>
    <xmx:JVQTazVMguGHytOMfWO242rK9wmdx1c_I5x7YsrstayxTpV4zjYekQ>
    <xmx:JVQTazLgX6IIFljZe95pXMh5pIs0t-yeUbIyyPhx7wKXUmzxsrCJdw>
    <xmx:JVQTa_BrAmtNylj3fhm65k89wypgSxow-BSO8hs5d8QZjD3Aca3SPg>
    <xmx:JVQTaw5LEzJaMtRTcau29tAGS5x0VU_H9kvMwKy4mOs8f8cYW_Y5SL3A>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 19:00:36 -0500 (EST)
Date: Sat, 5 Dec 2026 09:00:34 +0900
From: Greg KH <greg@kroah.com>
To: Mark Brown <broonie@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: Re: linux-next: manual merge of the char-misc tree with the
 char-misc.current tree
Message-ID: <2026120525-underdog-arrest-56ae@gregkh>
References: <axLkdm9ApyCL0Rfd@sirena.org.uk>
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
In-Reply-To: <axLkdm9ApyCL0Rfd@sirena.org.uk>

On Fri, Dec 04, 2026 at 04:04:06PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the char-misc tree got a conflict in:
> 
>   drivers/nvmem/core.c
> 
> between commit:
> 
>   cd6984bf99b34 ("nvmem: exclude disconnected providers from callback admission")
> 
> from the char-misc.current tree and commit:
> 
>   ed86af5dba81f ("nvmem: don't use devres in subsystem code")
> 
> from the char-misc tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
> 
> diff --cc drivers/nvmem/core.c
> index fe9b8a3a5ea02,cce0348650852..0000000000000
> --- a/drivers/nvmem/core.c
> +++ b/drivers/nvmem/core.c
> @@@ -1115,6 -1113,8 +1143,7 @@@ void nvmem_unregister(struct nvmem_devi
>   
>   	nvmem_sysfs_remove_compat(nvmem);
>   	nvmem_destroy_layout(nvmem);
> + 	nvmem_sysfs_remove_cells(nvmem);
>  -	kfree(ops);
>   
>   	device_unregister(&nvmem->dev);
>   }

thanks for the heads up!
