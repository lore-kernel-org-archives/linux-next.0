Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345705;
	b=n1VtGRbzUJJeMCPCreINv5VpDED67iZt/6Lxoab47Ko8CecuxVTtLhMj4LoiodEFiRwr
	 xbLkBZ9H7woald1lcJNmPADj9epEjyMTAwYGKCjFdLeDiq25NIDb9EKkWXnXu2iveDuvk
	 b+4eXQU9PvtyuC5HugAlTyoXmN/M7mo1yfQj1j/ri9AgrfXWTX0x0P9vODn6QJs/6Dx61
	 K7v2HfQAkxaML0bB7PjRLmPG3mKutH2mRtyBqlN3N+zRSmEP8oujGi7+atI/pqMLY1kf6
	 wz+d9w+x43Su54bnrWF0U2oCz+soKKRLO372BNUK+7/4gQ5Gzf0BBb7ukfbhgd5Eaug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345705;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Xr69791lYzoMS4VJ+ShfRVip0riXvgsuRCRyUh50KoY=;
	b=bMRZ2UdWoFrip3xdDd9cKms5IMcoHllzvFksn3DrVsfY+yDLR6HrgWVIEH9l/ydQRi+L
	 BHj563UBH2adKOKge89THLBZEExm1FoKrMO4XN2LlQG2Vo1JH5TRuAwWkJQkGH1VT8QZy
	 XVx9Aag5TyCb0CTxqqMwU3ZRlQJT4VqK2gceERixhmM8+WQV7WpgW45KQqRW+YRkB6ZSG
	 vtSYeoBYn2rnsSNCQj+G5H6qcD5PXKTK455omYnQOnmUab7cxhkhAro4LAMhHPLbnQxhB
	 ahmW4NKJ5OrL/MInDQdTEwBnb0/UAmjDCA2jmy22NQwuTLTGA25fpuyi5GlDTvoDbVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ayiLswFV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v0BEDyUD;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEB4606A31F
	for <linux-next@vger.kernel.org>; Tue, 15 Dec 2026 14:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ayiLswFV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v0BEDyUD
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id A249A1D00065
	for <linux-next@vger.kernel.org>; Tue, 15 Dec 2026 09:41:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 15 Dec 2026 09:41:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797345703; x=1797432103; bh=Xr69791lYz
	oMS4VJ+ShfRVip0riXvgsuRCRyUh50KoY=; b=ayiLswFVKeopAoeYbuVQ8t2Ado
	we6Kg4fb6TiUo4t/an94fM27OhhRiupPOYFrrNNjknKGsAGbzC4wA9eI9TKicLkY
	npZ9/D2Oj+b7H019rDTNoj272jH3dOlJWLF0GE2Bwh3QgR1oY0bzGaaJtX+h87PM
	kLDdkhOlzryX3ECVevlcjK54oZKkCtyIIG9m9S2IDIbFcZLz3GNKhSJVWfZFAYJP
	I5YIGSnvBSmizNNR7SPuIi3R7V6pFG5Gj1IL4S0fzOPMvblFijKwAeKCxa68oAJJ
	+cUvoZeyDLE63kTA1pIznzIHBlM6wWwEjnEqqcZ3E/qbUYft94C8tZPJaVpg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797345703; x=1797432103; bh=Xr69791lYzoMS4VJ+ShfRVip0riXvgsuRCR
	yUh50KoY=; b=v0BEDyUDZBdc2WIP1IDs3jFyPqvlKSTN9F64YNl2UhWjXj6Ehno
	ZmPeis0NB40wwrb70ruZgBv4tpTTrI+7ulsBIgCFTgUZKh3tWyYtPsbTrCx5yoNs
	hnhLRvZa/EtCctj/8WMrc7UcFv/URlFd3l/yBMThg/zjbaKUzsWxHz/1tSIBOAfa
	/cmVg7jDfiZQAORT7G8HvAZkdLZ7qpZ5ikuaydapBSjEDQipoolmBYOXWDFgwedw
	1G7scx9f8L6fu92gKLaFiIAfjQRTSgFNr5JApdOkE369MXqbopZhFQvvbuyLAXcv
	kcXi3FGo+bluBaiW9FqI4J6KM4lp1D5hSEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797345703; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LW5leHRAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:iOznOoSn9yeGBLMoDxrEW0xLXi1whCUT3QC98dj/uC2QffU
	2d//HJ2+1/P4z9CT95JpkWs5jIyCe0rBocfkAWi+OoWA0vbstK5HaN96tLUaT3MB
	FDSL+JkHcylaLi7nhkHr/0H3kzhwCYb0LF2smROUZdRFJFQJm1NEfe20wE4PgAtA
	58C2PFX4wrPWwplaLJI4r4FhWsVu6b+gSYRrAWUn+UKXpINjqc93wd2e44qah+o5
	/8m32xQq48JKLFvpjBw6t+kjwzK6wkxnADuv+IkHg3RGetmc1y+0qF/QpuGkI+S6
	jl2D8s/MkplRAWUoiDaHcMVjdCjIkwxcmABa8AQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Uj9bXL/n2Sdz8sYWZmxknTdoktKdz4VRFhplmlJ0/68=:uvWgBEjHPZxBJHkYiBGmvPxmKsHg7GuHKAFTR1eXcp8=;
X-ME-Sender: <xms:p1Eha-ynsGdVYBYbnulMtS3z9gOvpS0PGUF4E5nXF9dyMVoz-Q5nGg>
    <xme:p1Eha4zFKzJA9427dkMPDC7FV2IrF81oQyiM8hMGjrWN90C0ap_-7ZZezbchRCXTX
    58ec584-iT1fbl6xhmvqqP9rayzx6HojoNSclBd6E1W7Df_lDw>
X-ME-Received: <xmr:p1Eha3IAK6uRNTcKKMj94zZTQdTPYKww9KPeKj8EtwmJJiZl1xOVK9YZS97LRy2u-CJAOPRb-UaWajU15f5o69y1>
X-ME-Proxy-Cause: dmFkZTEJuPZ1PNHJl3md2chPlE7hPHCiVjUK43n1cAF5TskF+UlasBjZNljUFTUgPp5RmM
    R4Bgr3AXDf6hfJCU7Cg1EFLpAJFrSU10uUHZtO0AL5RnarrR3J3rHHhJt98DR1r6oSr2h3
    oskcwTZmNuq7CAKkhf6GeoicPquFD21XEc2SXq2A25wG5+mhEWj8b1AmyyifLJnUmsnUKP
    3ITMkitqNDfn+81FBhozYlLBrPSlo7XuvE5xwsyjg8+x45sr4TNaVdXE7IhFQh904vcaFE
    vQIfSR/DJSYMpDVcPqLp70mYFXcL2IglG3ZFUCJy2jMNY5mL8hxD7iHoLOBEdSwWQkbxeE
    HNfxBq9m6XEIRcqbntJpkU7J0qY3bx03zCvkKxhATUlj7HiyleDHyb566CtkNs2QL0F5bb
    JKhcsi2a3FGKsBMgq1dhbBJ0AXNlLvvoPdmb22z9D2LNIcF8KCfHlgnRinxdIJ8xMW+hcj
    44mOSYl7jGfZuR1Grjed+0K3dtgeW/tiLwTv4qNf4B0//0/s/U0rWeh7h17LP0qSRO9pF3
    0KkTdZOtPfcnXmv72o4kgAyAf6Nw2YIu/4Z/dQpNtF/SlkDB+LTt2ZoK2YEaCeNtPkfwU6
    9u15M68AppqfTH279N2blpkaWyExbLOWh8liqPAFhibwEmiTUPTE47d1kbig
X-ME-Proxy: <xmx:p1Eha0joM5qDSAfwciuUAwWnZUHrspvEw4jD1K8kgi_KRPKGCPWeeQ>
    <xmx:p1Eha4PUKa26ls8Wa3Qdnf6FvULHkIBmo6OOgt3B9MoJe0ErwqCquQ>
    <xmx:p1Eha_6ruQ4SJU6Vtw2I3ywaHDSnIQlMEQnyUX9AXXPdNB-Xr4sHLA>
    <xmx:p1Eha_l0acatw0Jflgi_HK0wDexYiypXtC_dVM_DL1tAOvECkjk6sg>
    <xmx:p1EhayJKBU5EWr7-_4NPkrHMQ64360pNLmCa57FjchyWW0pt7a5_WviS>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 09:41:42 -0500 (EST)
Date: Tue, 15 Dec 2026 15:29:16 +0100
From: Greg KH <greg@kroah.com>
To: Mark Brown <broonie@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Dinh Nguyen <dinguyen@kernel.org>,
	Hang Suan Wang <hang.suan.wang@altera.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Sudeep Holla <sudeep.holla@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: Re: linux-next: manual merge of the char-misc tree with the scmi tree
Message-ID: <2026121508-cruelly-chariot-1330@gregkh>
References: <ayFKZwM0qZipfsL2@sirena.org.uk>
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
In-Reply-To: <ayFKZwM0qZipfsL2@sirena.org.uk>

On Tue, Dec 15, 2026 at 02:10:47PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the char-misc tree got a conflict in:
> 
>   drivers/firmware/Makefile
> 
> between commit:
> 
>   49c49ca0c4d02 ("firmware: arm: Group interface drivers under arm/")
> 
> from the scmi tree and commit:
> 
>   582960514c4db ("firmware: socfpga-fcs: add Altera SoCFPGA FCS driver with SDOS feature")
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
> diff --cc drivers/firmware/Makefile
> index 926855c83f3f5,d52cb48c9f386..0000000000000
> --- a/drivers/firmware/Makefile
> +++ b/drivers/firmware/Makefile
> @@@ -2,6 -2,11 +2,8 @@@
>   #
>   # Makefile for the linux kernel.
>   #
> + obj-$(CONFIG_ALTERA_SOCFPGA_FCS) += altera-fcs.o
> + altera-fcs-y := socfpga-fcs.o socfpga-fcs-core.o
>  -obj-$(CONFIG_ARM_SCPI_PROTOCOL)	+= arm_scpi.o
>  -obj-$(CONFIG_ARM_SDE_INTERFACE)	+= arm_sdei.o
>  -obj-$(CONFIG_ARM_SDEI_NMI)	+= arm_sdei_nmi.o
>   obj-$(CONFIG_DMI)		+= dmi_scan.o
>   obj-$(CONFIG_DMI_SYSFS)		+= dmi-sysfs.o
>   obj-$(CONFIG_EDD)		+= edd.o



Looks good to me, thanks,

greg k-h
