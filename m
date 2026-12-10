Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921258;
	b=u8VKhv0Sd6FfMDKPo6GScSiZtEkW3o556SglWUQBqsqV0N4u/qFd4Q/GEM1e+5G1Ydzc
	 Xhbin0ehJSfY/Ojkxy8eWWOJz3hqFHUg+vL9JFQAb7yInXm8UtTGoaTmq7w00JxH9toY0
	 iz9mqEidaUSppN3daW1u2yKLWpA7Pl35fScOIxUS8qCFMsjRj/UA+JxxxkBaOQgIvvyEx
	 qhWKpI2EWkOaFFQNkBVJLcLkWMapfS81lgqAWkAGmDksxifWfbET51l+UP3j6z4n/J/fT
	 MlGi9hZQye1GTZ9f++qYsfJA9BC5v82IIWquyrf9SbjJZPNf3WxiKsk5HCJpF3SeTwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SW56ayE9oMAX5iMvMC4oBzm/Rup93quoHAONuSTNQQM=;
	b=DNrXlLRQCwwk72ONSphPDZUNuGLB4wUjlABrz92u8k/mF8DL4tvobrMaiXOK6VTTPvyD
	 yK6sbhv5eHEnGyKksIKec8HGA8xzO/WcZTc3v7dUbJeQzlDIHvbbSCO/ucSXeuOOzys18
	 71H/6gCbKS/fRKmls6VB5Cn1t9/3wguL0IFty4aUkk9OCJbv4ycSxAZrZZ+tpKh3G20BX
	 AUQWxgv38gBHfWnmsdAzHMgkm5wkRoG3NAeNUMGqIiHmorjuSxwpR0xKNdaMwPC0f6oVP
	 AGG/uNSYvdH4mzAbdjwokbUZbL5nW01YwaFeIwRbetllvOY9/DiXpbi2oWmSulLXvHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=I1GZ3RVJ;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC651606A325
	for <linux-next@vger.kernel.org>; Thu, 10 Dec 2026 16:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC651606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=I1GZ3RVJ
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-5722bc8ddc5so2006b6e.2
        for <linux-next@vger.kernel.org>; Thu, 10 Dec 2026 08:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796921257; x=1797526057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SW56ayE9oMAX5iMvMC4oBzm/Rup93quoHAONuSTNQQM=;
        b=I1GZ3RVJutRg8CB/A4s/FbUTMYV/8NYriCGhoqJ7+2+98oImgDBCL8dPfmBeg7g9nh
         Bol0nY9BA7jad3c40FW7lZIlQfvR+kQRGb2tpPRFnYSptKBfqLrL88H4aIVlovRCSu03
         Iz1NBaeEiBX2SmO7OJpFPkE/Yq24YvsYahP63QeecP7Gg9pUX9482n7FhP1rFM98v2ai
         38xy2/NSdUfl4woWWqxDQLdamTnqeg3JP1jdkpA0Pqh2d3WeqGzywY4570j2jXUDTPkW
         /h3UI62pzt4zTsJHDVqjPnbzLi31fmMin3cSB4nIdwwEcy94qmgwGQ/nlsIhfVItFI7d
         HnvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921257; x=1797526057;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SW56ayE9oMAX5iMvMC4oBzm/Rup93quoHAONuSTNQQM=;
        b=1S1I/mo4El10q5iN5DxcBrOGNVWSCAnPVfHS9dHONuIFMLBDoXDK9pOBOBTJDSXRyR
         GbqLNt16TI3ov0p6mvZ6FQOd4fvv95/R16l+TGSyyZEgSm61VbM2r0hkN62ZQsAmv4o2
         IMINFMYjX2JrfNK6Hsn8rqVYM9s5bnxAmB8923bp82aXGFvlRXW51X/QpRqLg32zieDz
         vp7WjaO34cj05X/mRjr5tlAM/4zH0rxfNBCVYqlLe9yFRR15AgqjNpnnbyR0bRrSYw4K
         5p3uhR0dpRdo2CYivKHaUR0/yp2KNthEjN9/sgKGKT6PjPCkPX4ca2652OgM6n6fDA0d
         ydHA==
X-Forwarded-Encrypted: i=1; AL+hErFkiuoy28a/ALBhXBET+3QesMg5SvSoCAHkw5Jtik60apShRw9QFbc8t52uv4LhyoYA0zMA1WFQ53bF@vger.kernel.org
X-Gm-Message-State: AB4q+uGs8eTmFX22AnxZj9m9HwamID6ETXFlB4iHuQwgL8/vG6rUUd4r
	p5Tqxpb5VRa/u/Ks6Lnmzz8F/WQT9xV7MXND/ZRWA68X+csy+eqbBkg2ojPih/y5ENQ=
X-Gm-Gg: AZFdTZdSrc1CvZpsI0xtDQ4gywOaaQ4No9h2QsNxnGxDvFQ13Cx22798VTz2HlAfnIS
	LC1q0Z+rv4SPdUN0kfuLT7DDaOmDdQogqVn/8CtVJi/V8ZAZIlQVyqcygKq4YxHEMkJBmgVmN8s
	bz/2D+fLfRBCZrbWiaV2s4HjhobrsJWwWLxsCcx3BSebKg5ZFHP4MtvXSdHT/jivpxH1N4M7mPK
	w+hycbpescPbIOr+LNuxEyI53LHFoXk3RBgQuC9zpucmEb5cnEJ/oKYOzRv7uDbNEjayHvxCPYC
	8EDJtdRRDO/al2fUts6PPE5yn8F7KkwZzOUP7RD8L0SYsr6ixZ+w9IqzQhX8IaNa+ESEY8Upj/j
	3nM9l2/OPLWqsrTtNNZdhlIkP6h2LNmEfAJDU6CL8JHUh7dp0lm02bDttIKC9TByEsunr7M4GZH
	sITVpK4pUaiRssDZk0bw/YUkLOK9V+ZvRcr30TdQR7Y0G6r/WOFXoCplC1DAbRbo6zF+qaG2D/8
	CNHVcY5lU+1InLGjmz2HkTZ1u+3vFCF/VIPaYPR/B0J6NKDHcruMjPVSz/jWy5I202VgGcDa7ym
	T4a2wvfdWs4VKpOQSJLhY6OaaOevlv3LtoKaofhNdbNQK4s5
X-Received: by 2002:a05:6808:13c7:b0:4d6:90f3:74a3 with SMTP id 5614622812f47-57f93efe462mr5934201b6e.46.1796921256741;
        Thu, 10 Dec 2026 08:47:36 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f96097180sm4072688b6e.13.2026.12.10.08.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:47:36 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Daejun Park <daejun7.park@samsung.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Mark Brown <broonie@kernel.org>, linux-nfs@vger.kernel.org,
 linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pnfs/blocklayout: include linux/pagemap.h in
 extent_tree.c
Date: Thu, 10 Dec 2026 11:47:33 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <02E747F1-4AA2-4357-B31C-88139068564B@hammerspace.com>
In-Reply-To: <20261208012755.2570332-1-sashal@kernel.org>
References: <20261208012755.2570332-1-sashal@kernel.org>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

On 7 Dec 2026, at 20:27, Sasha Levin wrote:

> Commit f770d34f7112 ("pnfs/blocklayout: report data lost to a failed
> LAYOUTCOMMIT") made ext_tree_mark_committed() call filemap_set_wb_err()=
,
> which is defined in <linux/pagemap.h>. extent_tree.c does not include
> that header and only gets it through <linux/nfs_fs.h> and
> <linux/nfs_page.h>.
>
> The pagemap-headers tree in linux-next removes the pagemap.h include
> from both of those headers ("nfs: Remove pagemap.h from includes"). Wit=
h
> the two trees merged, the block layout driver fails to build when
> CONFIG_NFS_FSCACHE is disabled:
>
>   fs/nfs/blocklayout/extent_tree.c:756:17: error: implicit declaration =
of function 'filemap_set_wb_err' [-Wimplicit-function-declaration]
>
> With CONFIG_NFS_FSCACHE enabled, <linux/nfs_fs.h> still pulls the heade=
r
> in through <linux/netfs.h>, so allmodconfig builds do not show it.
>
> Include <linux/pagemap.h> directly.
>
> Fixes: f770d34f7112 ("pnfs/blocklayout: report data lost to a failed LA=
YOUTCOMMIT")
> Reported-by: kernelci.org bot <bot@kernelci.org>
> Closes: https://d.kernelci.org/i/maestro:e6c2e817bbb13b4860911e73ce6c66=
ae2729dd90
> Signed-off-by: Sasha Levin <sashal@kernel.org>

An easy one:

Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>

Ben
