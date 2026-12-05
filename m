Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428828;
	b=xWT0ufl6D2+7shKC0Vy+FURT7MPissxzS2wMpUKu5LqzQmxDvdNfr49wJ22FxQ88Qszo
	 WUKy5ZO6grQZ7hUE7maf7zU/W7zvNsEu6hZ4ldle+WiyvulPA1eomvVmKCpxmskg0sChQ
	 rCV4Xztv2grWkcKqvFmjmxFaD8V+HT0L5QvPIe7KfmVyERStbNKphzfu6byOlyn2oapb3
	 slfEEzZj1VhyjIZxL8euTO7SAdm23Wm7Q+ujefXukJ682m+LbBaWQ4UILIXT8dWCNLYyB
	 Rsbfl1ow5GPHDg1CToJfhwrblBc5AOln39A19xyqZqDNEzNZG6lVVksN7Y+gPVwSzNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428828;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zWoMnxvYDBHsaa0C7jD9nACuLm78DB3OypaTjrP0hi8=;
	b=zATwLw/F30Ry9tR1as53K4wp+4XQFDEhCHw+EUO0T11HxP73IddqU2LJLQllCjl/oOaa
	 H4vxorg5LqC3BKhc/28980ke8KMf5BdWKuVWOKARl+DFXDOQBVIFQXJQWUQDTe9+R+vfi
	 ws6EZ0LiIYDvyzrFUUztuyTO5GZw1WocLgevWVGfvFFmfTpxl6CLNifQ2Fx+FrSuhmzUE
	 zhpiXI+GNGhHwqqfcukRcGPRm0j22RY5lDzIuVKSOJd6Zm2e2wrb1onMJ3DaiKJXUXZNF
	 iEQI/PHVvMKUnRxGlYRst8a2PHRP1q6xON9tpS2P7ns/TPVGhDsBqekz+nytY1KxkOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=jIhZ4P03;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=STYB3vjw;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6E7606A32C
	for <linux-next@vger.kernel.org>; Sat,  5 Dec 2026 00:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=jIhZ4P03;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=STYB3vjw
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 7702DEC0340
	for <linux-next@vger.kernel.org>; Fri,  4 Dec 2026 19:00:27 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 04 Dec 2026 19:00:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796428827; x=1796515227; bh=zWoMnxvYDB
	Hsaa0C7jD9nACuLm78DB3OypaTjrP0hi8=; b=jIhZ4P037eXP5C0fDGdbUBR6J5
	Nmzb7iCttyM9sBth38u+Jm3TP2XevykZGecs9Ci0Ka+Oq1ikV8+rxdVjKMf2XL7b
	gM5j4EzBZdppp75RivYh+GOK6AJQFVfh3Bvag6nzl7Y5i+rK/uMkS3b5RENZ/fBu
	wE6HSJ/r/ldoQoHoavARdkBgPk8ApiaKceR5Wrpntk9YLEX7RQRqz/sgvN3oMIrH
	XOomqRxv48EtzEJjAg7aAyv/ieNwBVwfQymOB1KG+fcpLflA81+jCDPGqb86bJ53
	/FFShpHHJSxOIfddr0zJVPeorvFuPqJt1aWOGEZN3OHJtXuZX1K6af6S2IPQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796428827; x=1796515227; bh=zWoMnxvYDBHsaa0C7jD9nACuLm78DB3Oypa
	TjrP0hi8=; b=STYB3vjwQo1KcisRbjWSJdO1DN+DQNye8H4NhUS8tWE3Q7MDKyH
	75PZ7uP0FFhiq05JeMsabelDFGxMQZxIbu6G5GFe7rSysvZLoavcQ9Nlucw7W+Q3
	nf3WzL012iEBgFQo8WU1Y842xgnrzs+0nig7SXTjgObwFf5Zb/ps3aG7bO2bkipV
	Mz/eTp67T+3fKB6Zl7YwF8nkVei8suXY0FqwQaR25iO2MEGLWvvkFlg5MYlmSso3
	HwSD5EAIzuZuyYgBClcWhdHsQBtIFWrPy0q3Ukk5bLO+95sYIR+v4mPil3zynLvL
	2xNtHBXoPVlwIN6ruN3sdbI1nVFwxgODo2g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796428827; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LW5leHRAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:WANyzs3z/WUteEghLYRLXjTDiRQD0D/kAU/rBcJcR0GJOi3
	ryobWu+YfRoudHnbfV4OZCW/tohjhIbpPuyMRYlB4xLQSNJdWGis+JTRfSU8iV9z
	gO1YNy1dDCHlTxYAXvI6p2uK/PaeFG0yrLlnmjLNBFEGYGHGLgplk8EoL7IfI28v
	zARYex7OaUtdXwmNpQdZL31wNeMLKpzMCwVPY/ilCbHFQxr3XWDTDCHN42YJEdqa
	y4kJswQnUFsZQ41l0CJ9I591IzTf5Il0Qc2ghuKQuj2OoJBdAAwbYI7biWc/nvru
	aysvEpbZLvJ7INSRAANMd3i5Fo2rwvVL5qh6Vfg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:e83DwBlMQGt9DuQFF7WKZNFOggg/TB9qU5Yt4//lWyY=:wxEocVTMariIxxlsNwX4Z05hfa+M/FJdN4+CfEESqdk=;
X-ME-Sender: <xms:G1QTa-0iTCCIGax2IrSrMC6GyGlZOX_XnKK1k8XUqflzxuucpxk4iQ>
    <xme:G1QTawjxrvs38Wt9vkREGdE_alKbH57KpBiQgWPjAyAITeQMZipnL-jXgA-_Yi9DA
    yWfgxeFW8xdUFMr-YHhMwayL1uBWpkszJD3FIoj_yxf5pjNd-s>
X-ME-Received: <xmr:G1QTa3_VlA0WBHOkgq99743XTrsx8ifsE9MvXmo_oav5SH-KDKbAtAccFLnK>
X-ME-Proxy-Cause: dmFkZTGWZCPJkt9gP9jqiu81x+Po3OeaN7ScDrNu7+Q8F0J9KUfrLVUuDpGzT8rFBkkJDv
    S+A+iwmfBfVkGVnxEP9L9ym/XTentUYEMlg5B7M6juafM3dQ/STB29yuIstuAkpUh15yTV
    agv9SciNUZfOgSTeRqFUX234CbiN4lvGX7NDBt8sNLop2WXx7RxpUF/jfy5/K93xaRXcNC
    NsQl/1z/eKFZjtAHw84RD/vS70Cg8c9NUYfenJKgM1H9pn3oLgYEUWpUcrRe3F/CEaTPmP
    ztBOvwQ+oURXRPMh/cBa+CBsNZ85wz+tQvSPBRcxDP2Jk2c9cNxNYF+DCBuXbRSwv3wUkG
    qpE1ZqsA8Xf8z+vPcWJ/PwFz8JqupNx+3EywQnBcLw8tmKD0Z2QwN5ASP11oHS4vfZta7i
    bSHjAb8lCScX8CZmIlx5WqpUsI3aOde+4w0qqTpK5/viOkFndgTiG0imJBvrC9VgitBI1K
    PlX1rIDPd9XVPFUSL2CH0LttjmkJq2zNBWCngQtLYeQLsLY8tMYJe0dqsIj1lqPXZyOboB
    fDZeWJaQs9Vaui6rxBlkCGBJHuNPNAmBzSIp2qyC2RbFOmHiwAW4s38hlz0IXmgZ8PJ0a/
    K/DaOHScZu+7uk1I7RBrterGxl/Xn2a7aV2Bsyeymw2ldF1zezDA7zK27zMQ
X-ME-Proxy: <xmx:G1QTa0J07aZzjbD9LtNHGapzjFuaEAOwUmtkCYGe5qHudSLcphITyg>
    <xmx:G1QTa0w8STPRgmA53dczBp4jduQcuDMPB9ajZ5zIazyga0Dq59ly3w>
    <xmx:G1QTa_3D_HanO-ZvOnMaYEJoedPifNQPTVDWZSMWzG1pO_0oFq3bsg>
    <xmx:G1QTa1_Lm-92m6IwqHXRWLZZ521AS0bNaxvpLBnVYT88-VbMEhYl4A>
    <xmx:G1QTa52VVdOdiByFteOCHZtAquxiht4Zv-n0Iq5LIrkWAmL1R_s9tDWm>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 19:00:25 -0500 (EST)
Date: Sat, 5 Dec 2026 09:00:22 +0900
From: Greg KH <greg@kroah.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: manual merge of the nvmem tree with the char-misc
 tree
Message-ID: <2026120554-overtime-canopener-cc45@gregkh>
References: <axLlkKak9xGCiX9q@sirena.org.uk>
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
In-Reply-To: <axLlkKak9xGCiX9q@sirena.org.uk>

On Fri, Dec 04, 2026 at 04:08:48PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the nvmem tree got a conflict in:
> 
>   drivers/nvmem/core.c
> 
> between commits:
> 
>   ed86af5dba81f ("nvmem: don't use devres in subsystem code")
>   cd6984bf99b34 ("nvmem: exclude disconnected providers from callback admission")
> 
> from the char-misc tree and commit:
> 
>   96139b973a2a5 ("nvmem: don't use devres in subsystem code")
> 
> from the nvmem tree.

When the nvmem tree rebases on char-misc it should drop the conflicts.
Hopefully...

