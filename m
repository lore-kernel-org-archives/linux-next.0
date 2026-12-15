Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797298349;
	b=oK4UJwjuAJ2NQjlZ+mDjljGfdsQH5yg3pc1C3Ee2EtlKcQ3W5dyJmeNmlWzUdB7Rbf8F
	 PpitnLu0S3SKvohDWGH3mUkyJ3R+djGA66wBTM64Wr7ZQXyni4415cjwtf6YnQAsI4tPA
	 2eFPvIf9KxNDtIwQhinh6Hny+3Ar0IyqvDdqRkTnkbduQI/rxt2H2CrgkPV18DAoJ9OMh
	 c6IvEtuIcWi9QqKNE9GvuuDv3k9ZBv1oBTJnNhFk+IXnvL4jFNSX2vGZy0r+mIDsgsY6T
	 log4FvUCnNpJub0ExIGehL9mqdnCcLIPR4TnHW9/bqsJ1XZCD7zOshSrcJ+sMnMnPTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
	b=EMhQvNdjzGEpVWfaaCQD/cPOt/TUJBbhK2LvUvjBozLWdnTgEIfPHpPskonkAIiRjAvr
	 V6aFVF9GGfEWyqNTAu1N1yIyi/qbgDb12TE6e3RHrDFEz0Hd4bQA0Ruapx5BlATNN+N2T
	 1wu3olyMOl507VGCtGCx7T2Zt1WeiRKth2zq5DejsuCK/2QbHPr9MVVLzKoT+9AZGS7GF
	 LsJhFTNIQKK+LFiJmTw+L25ofQbY4ZovBX8KW+3Tvq9N4VqS9hk2YWpwdANSsbUEDzbUR
	 MCcYLwOr4xQHKjEujgo0oU0gfV2uLWr/2MVb/vTHy4fjPlkz2lOILVWn+KZID8aoNfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MfaHXfVR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D797C606A32D
	for <linux-next@vger.kernel.org>; Tue, 15 Dec 2026 01:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D797C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MfaHXfVR
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55df91cf1e0so166401cf.0
        for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 17:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298348; cv=none;
        d=google.com; s=arc-20260327;
        b=DAfORoEsBQBwGRkwK/HPEiK/OFzRmlfsm09S5CMNRN8vPpVm/1VvlyeGupyoj/bxOc
         4bEMZ4fSxHcQKvlsXNy94I61B6c3d8Fw/SrxXr16ZVLSZUDcvwfloox39wQ/oQFd8EOA
         QBg+DXQIbzVaAEjkBTENessld8w3TbuisyG8QQATEMf9UvLL57tDADIEFvPaJiAb/u5V
         JAkMN1p+LlfQ9074cy1pu5JLB8RduYlPUpb+PUCszIn+djxMh0z759/wOuxMtbumyFtq
         RLNfQxyLrY8IieHQVu/I8iZTR9DcHBWwAQjY8bHTWTRq2CxpbBrvtfQ5HyoN9BGeSLVU
         Wtqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        fh=5X6cJXNfB/MMNNyo4GYU0J29DHOCu7fNbndXPohnYFU=;
        b=rYLYVB0zeFWQi5VwiVI7doYoUfC4t23glE7rmdBxiLZjVKcVlEFLxzs9S93sFOsQkN
         6QbhOjMf5UqmKQnxZXYo72mFqPMUBGlaEE7bC7F4xH1YapACy9QANJj3DnAZr3b/HM6b
         9zNOkEwm6xgge6SFJoNmgtq2G3KOJgful4EO07zOGfZLVFRPo8UfsASwRG/Du0/XrV/G
         iX/vMRjxb3OnO2m+q5cWb69GRCtAhdZuvFv73H+rEnA1qqNjoFq9esHGXK8bysTgS18d
         ukBUgI2UGsL1cXR/Zy0gX3uRGsVx7o8+/f8zCrD8WHcp9e2dBXAGAmhOrY1ciJs3KGxM
         QI2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797298348; x=1797903148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        b=MfaHXfVRHF6VfYVSOrgWHRqhMuNsT8K33xWN+XaLmGuvDJxfuxPu7Iq27D3KtmoKXi
         yVawx2AZba2m3qc5NYFBKuDYrPwNK6DYP3/gRJpH23D11MdRd8qWbH0qAjMsRCXhiyZT
         GhM5xwZvQvzrJVEtzqOihCGRSPfKhXKSNAf3eYjIAZBLkrv7nvA2nylsJdaWm/qhCXCn
         TW/pH5egQKgN8Lw6e/QPueLfUYWPbVz+VBepka8MiQ8Tzx1r5d2+xvBSc3ldMatvmrjr
         iA8m3fE2J5f2xI25UeQeAp5V/ZkRB9HBsYSGpUHTGT9Nvk1qt7O/sIpyd33u2bDFKzIB
         Xkdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298348; x=1797903148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p+/L8SKXRdZmsJEfgphg+e2vmMa6/h4UTGZEmj8an5A=;
        b=bxt/+aeC3O+cCZ/NgsbD9xHLQiq0No1IWjoNUlCZSaYCpIv2/m20inrWJXmBOQlUIU
         mWWAeYgLLqYXEs3oXRlefJF+IGSNZFb0dNDQ1jZfZN7iIfCVovBNoDyYB1M8lSXKrAFc
         N0Y/qgYBf/cogDIptDFsUb3iyLStM0AnTvBtVQ2IUD+/5E03keGrnZouNDIMGazcVmLJ
         KFLjHfEhpGafYnz7M/hSkrq12ez7ivGfPcNXXyUILi+tBmfuqtsjNrr6j0cTpfmmHkKQ
         pmIbPZu2SL3sl7P7Ber8spUP7+Ta0Tp+hf6XQmxU9IzwYtbNZ6YC0NAr6RLQvOLga9jo
         Jlbg==
X-Forwarded-Encrypted: i=1; AL+hErGHcoeTQwv0Cy07e+RSuXksZo0IFZP4k3Gp+8hGwRzb7XI9dPsoTK/HtywJz22PFfeJP1BYBRdOwBq+@vger.kernel.org
X-Gm-Message-State: APuU4Z/kic9txiSlKug14RwcQW6oqDh3eqM/xLptfU4E7invMpD6FHux
	wCHu04Qbt04vtQ0U69ssBE2jW4a2lbqL17Xiw1zwRQMPsFDM/eG8MBlpdeHw2fAspa1KV6bZrHs
	sjj2SNKWPq35Qze1GEuUAMBV7lLBr7ZyYnkFq3JRO
X-Gm-Gg: AZFdTZdMRF5dEjpLfwBC6S71B1qkfMr47zf7QgL2vSOPeC4D6UDPft4gDLe//2WoNq3
	7A6spyTDN/K7wJSvW3XDS1WJ0iOvT9sntECsUNX/7Putlv8ZQKU1Io4+UL6FMkcespf+MSwtz/j
	wHQXZAFbgdlLbCS03YM9QeUBUZHPuLWPY+yrlhdT3KrlglFY3havYXIvHIxLIBv6KMJczDQ6YLq
	J7cQpyCaMJMl9HencuRWeQtUzgtReGF0izT8gkiLTm2o7H7SiypBgehpvj4d66FFApZyyhcZKcb
	vymERi5OxDQhpiFO/x+fgiS7KS3mVYm+3sC2qL3ZzssgZsXNOdaSthiUPLrFX5FmrFkXyJnfykp
	pq8JLdHja8G1OXrb02XiEY+Wlpyzf0e6qcdsbbJKswsyWKcTyrNfx9RBNLX7JCoDaRHiPZ9MNxO
	Kj6L8IUz46NV3XBi6c
X-Received: by 2002:a05:622a:4c0b:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-5602f38dba3mr5045531cf.14.1797298347137; Mon, 14 Dec 2026
 17:32:27 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayAFbiq0ReugLA_F@sirena.org.uk> <20261215004057.765865-1-sashal@kernel.org>
In-Reply-To: <20261215004057.765865-1-sashal@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 17:32:16 -0800
X-Gm-Features: Aa3M54owWwUY_H20yRnPXcBhqUKqum_F4-CONu37fFIs7mlnCjK3v3tf27owHtE
Message-ID: <CAJuCfpGthqDB0XFtzsAXKKC8TOu+x0tpXX_qv6BLSEG=9JB-tw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
To: Sasha Levin <sashal@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Abhishek Bapat <abhishekbapat@google.com>, Hao Ge <hao.ge@linux.dev>, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:41=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Mon, Dec 14, 2026 at 03:04:14PM +0000, Mark Brown wrote:
> > + static const struct proc_ioctl_arg allocinfo_ioctl_args[] =3D {
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
> > +     PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
> > + };
>
> ALLOCINFO_IOC_TOGGLE_TRACE needs to be in this table as well, the
> tracing test in tools/testing/selftests/alloc_tag still fails on
> next-20261214 without it. I sent a patch for this yesterday, it applies
> to today's tree as is:
>
> https://lore.kernel.org/all/20261213184407.1714862-1-sashal@kernel.org/

Thanks for the fixes, folks. From a quick look the code is correct but
I'll do some testing to confirm.

One point of confusion to clarify: Mark's email says that the
conflicting patch is 9614a3959d6a7 ("mm/show_mem: avoid unsafe locking
when reporting allocation profiling"). I don't think that patch is
involved in this coflict, instead I think it's the "alloc_tag:
Introduce IOCTLs to toggle allocation tracepoints". Please correct me
if I missed something.

>
> --
> Thanks,
> Sasha
