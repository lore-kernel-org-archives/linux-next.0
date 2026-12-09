Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796860004;
	b=DuLZE56RI9qEOHibM/Hb8Fl7C2oq3cJuLxIyiwuOJkfAtdI4Y8H2GZaY+WpJCXbz3IgQ
	 FipzMWfZXqN4wGVCGVSeKNrwjzckb/9/eK0btfe0cLJ3vXfIDXHO8HN+MbFYiKscKuzXu
	 9lROezxaAmmCDjc62OcX988LTqn0u8lBKs4FvzW0BarIHc9NRz1m+PY1HQ3r2Ps3csIYR
	 +RFNamWFxqHs3D2feWQWTUTHA9yWj07ga+at/UfxofXhsehbbPUMIGyb+NlbCu3njzcQn
	 ECcLUokEiYOmAP3HLLhFlH07UZfL3N7zgliU1RDDwWx+KtkFzc7WzrzbOuurrlsMgmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h47qBD5DSKvdwF5QxitK25Pwr0kjDwgdUfGkRBgzSg4=;
	b=We+v5aRn3UFZipLgqGQeSE4HSlJzuOC7P0YpD/OsOy3/2UrFmb4kszGlI5WezMilCtO8
	 l+nKv91sE6Xynjt2Z2rJKbafRbmQyyNyK5//Q3Gw6FDEOV764l3ycoYyeN67C28thh1j+
	 Td24VX4sPpAHjRvfpL4c8010dLVdgONMpTgOyJAbhM08g0A/BNegQi3UsLtj2dPLxVsN5
	 WU0Hzftz4/UpZwKDLjkGRga2SkUz6U3bl9cmhokCHL2qHtxiT4wmDsn67HZ+T28A2wYG4
	 Gd6fSvIAoCftlHz11TDw+zFXTANROLq2I7SiABSG5tr9GrSkTggBLZqPgg97jGQYmbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="J/g9pvx2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0333B606A323
	for <linux-next@vger.kernel.org>; Wed,  9 Dec 2026 23:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0333B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J/g9pvx2
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5272b99fabso204222766b.2
        for <linux-next@vger.kernel.org>; Wed, 09 Dec 2026 15:46:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796859997; cv=none;
        d=google.com; s=arc-20260327;
        b=cMl/BYyHCRqi9fv1E+NAmYkCyKBUZaqnGRMvpC+ZGySMH8yp3RM5qVawcqETYKdw6p
         b+NTowcef1/r7xQbGdgGul9lQAxNNHyfhFNfj7ElYI0qZQQ4nWT6VfpufPVcGsPso0ev
         DdRTOTuSyKW69n2a8LIWuM32tScRTgzB6nWWykkM64j/8tNhHhHMPZIZx3fHrILJaAVN
         NQK6ErpyPBbFl3Ho+BNw5wn6Brf6JVh6Huf3LnxALvdS4XprFFncFuyckxaeXI0nAxlX
         vKjKepxrvhTZ2EmRx4fTnsBRxhW2k3w9AH5s1aGyHYxuSu1K//iMQDzYHj5i102bo6yY
         dJtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h47qBD5DSKvdwF5QxitK25Pwr0kjDwgdUfGkRBgzSg4=;
        fh=4DZdQ6YmqDW7RlicHKv+AREy9I98c4RhBT6eKzXw0XM=;
        b=nwfQzBKECClCRpb0Nl8qAkMWmXjUv+W4Qs3rwecDLCtW/Vq9T0O1mBx7GYgwOnc82s
         ztz8nJOFQn5aSei2A+DMNBkjFbLmPysB256q8LNGUJ1Q+mdMom7dZY6NNLb/8d2vQCuO
         F9KNrmBPCCYz4rKHo87ktctfXYTasj//9CUxlqQegeMmGJpOdmcTb2uV2r+L9GLSAsBL
         8iZPEQIKwTIm+0sZjaeSN38ifdFLrSUecDm0qS/sZZ41GNIGPARiXEAJIjqO+vVTmlXY
         oBTrpS+af7JNscvqZ+Vey64ajxCEuyAb1f2mHRu6/QyMF4+BiBMFn1aM4jkPQ0y4lD06
         gzXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796859997; x=1797464797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h47qBD5DSKvdwF5QxitK25Pwr0kjDwgdUfGkRBgzSg4=;
        b=J/g9pvx2ECM8GfDslYodHbcxpgo40C8XRHbnQ1nPyToNwIZ+woP5curlm2DLN3ai4b
         VfljO4BQWlo0XJEX5zBouO+zivPabq7EWMu8JqGLRyaqDqTYn9cXzpKrcwpGnGbG2PwH
         ea+iCrTDF4feSiquqDEZ8nGlDdV3YrZMiKfjWW/zsz9/MuV/SQJC4HOonOas9eJg+WRy
         Jd5LZx/Kq59E9UM0jN31KbnvvJht1158Tb3nsXMxWQ2GEmIdUZxWRrkF3d18Lvv3RWiU
         7gC4bRw1g0vbfid2VnBd9m2pBlYqywa3Kja+jfCufEKGXdSgOY0NEa0HH79jk6EvKw3O
         h+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859997; x=1797464797;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h47qBD5DSKvdwF5QxitK25Pwr0kjDwgdUfGkRBgzSg4=;
        b=Moy5e2j7itmOfqMzg30jGfeqr9IVNIdI9IcjV35dQQddGiE2KE918h+3cxyzxaIBuS
         TBKOhnUmJ+YvqbSSJpZ/aH5isEwgSJJPTsE1N5ISN5t/XCoKfU0By7oW/hE5R/eip6E0
         uTNnMKZ+2MBTJw/X1MtrejB1DLX3gQo2v5jEXpyfM6HDP3UgqF3y6VW/fOj1fJqXjE8r
         5ctiDtjoVfMg1SipP+kacgiE5GWfIOUeahdpt/g8mTIXgX448mJruOBW5EJupqTrnEvV
         jqjWAe1S1dPoO5c/J5EnAzG71QpVqlrKMyM9bFoNEyxbqjyXCR4d3r2avy8VeD+6cBva
         r/KA==
X-Forwarded-Encrypted: i=1; AL+hErGBPNhK4WiqiTfAFYwz180tTCHeoZhHaJ5dsVEoLfAVuMgy4vUc9BzFs4OyZQ+RK/k9M7ENEn69Ytmg@vger.kernel.org
X-Gm-Message-State: AB4q+uHRb7Bs3Pw9sLVHcy1+Q0MrVqclljt02fNZ2LMGzGje8lfRLJF0
	oi8fkxD9bd724dzlMEKf0bI1N4/q0V03ed9UJX0SAzYPSkHNWF0HLfQhgvBshV3/SIR2c164Efc
	7F9cyhwWNtTwm9VYqwISR0RwDft6U74PpW9CzZ+5c
X-Gm-Gg: AZFdTZfgsHm+KQdfgVXHTEeqrUCoLWGwo1MCvwPmip193iKaHtVAvlv3CrBnVhQxOFY
	XnHWm+URm9oldnTIzL4FQyxoCHyd0/WppvfNSwxNfKwzIk8RZtBkAb6GTWQx69TR9t4XOn27fWc
	ejmzkdMyh2dULHOzwPZPWoKoqgQVeNrbDlFmkWxI9qGiaTQNGqtNNh9PnkaY7tPZKUzWswT+teG
	LszHY0valc24+n1OGct58wLBedHVweBZumBYpRGuf1oG549gIL4ajOlYg0uQj2TkvvgdYS2vW09
	NBvx62shQHklxDYxLd9lVHVO8lEAZJ4fs8hRrfybHeZAZ1eXNgLFcAXLw6DG8bmgiBXF5DtXCp2
	JE2RIoovPtA9hSM85g44EgSSuZBfmH2QTTQMBBucIEm9ecSmoYbXytl0ErzLOaRjx/fuzcpV26G
	oMTfmplNKqzGlx
X-Received: by 2002:a17:907:9615:b0:c55:88c3:bf86 with SMTP id
 a640c23a62f3a-c5595992b61mr321374666b.5.1796859997088; Wed, 09 Dec 2026
 15:46:37 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axgglpA1eMFONd3T@sirena.org.uk>
In-Reply-To: <axgglpA1eMFONd3T@sirena.org.uk>
From: David Matlack <dmatlack@google.com>
Date: Wed, 9 Dec 2026 15:46:08 -0800
X-Gm-Features: Aa3M54r9JwyndJFEksGpG2KyAjIk96CL7xprxnaStD3jA2FTtLhouWthXxJVeFo
Message-ID: <CALzav=e=uyZ_2n17VvvnPzKoMA1ShyTDMGX2rOUj0E-+LbAk2A@mail.gmail.com>
Subject: Re: linux-next: manual merge of the liveupdate tree with the pci tree
To: Mark Brown <broonie@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:22=E2=80=AFAM Mark Brown <broonie@kernel.org> wrot=
e:
>
> Hi all,
>
> Today's linux-next merge of the liveupdate tree got a conflict in:
>
>   drivers/pci/probe.c
>
> between commit:
>
>   a9bc2749955f8 ("PCI: Free device name when pci_setup_device() fails")
>
> from the pci tree and commit:
>
>   829409039d8fb ("PCI: liveupdate: Track incoming preserved PCI devices")
>
> from the liveupdate tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
>
> diff --cc drivers/pci/probe.c
> index adf29201acb9e,222ad696a1581..0000000000000
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@@ -2215,11 -2212,6 +2221,12 @@@ int pci_setup_device(struct pci_dev *de
>
>         /* We found a fine healthy device, go go go... */
>         return 0;
>  +
>  +free_name:
>  +      kfree_const(dev->dev.kobj.name);
> ++      pci_liveupdate_cleanup_device(dev);
>  +      pci_release_of_node(dev);
>  +      return err;
>   }
>
>   static void pci_configure_mps(struct pci_dev *dev)

Thanks Mark, this looks right to me.

Bjorn (PCI) and Pasha, Mike, Pratyush (Live Update): How do you want
to handle this for 7.5?
