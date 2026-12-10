Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923518;
	b=SCPTdxZ5nxpnNOAAXqJfSbBi8sQE4Du+KcCfA8VNsyQOu6JcPJKBK3devbKI89Pf62iz
	 WhEo9JGtQDgEy/c2Txey9c7D2A+FEZEULTD97ZwrdzxkZx5CA1LCJOrx8kMSIPNBqrN7k
	 D3gqY6h0yJx2h8uJF37Ff8X7ZsPuekTaIwQiPYMkZzRHBT0ywUcUO3WS1pSjrTVdq0+3T
	 lu3stycyDx6ErXlpv1CHBtjK5htJGvhegpXTtuabqZWI2xfoOTFFDckOGcZmJUqUSN2Vy
	 EIEhowTRxHFja0mVDP65d/s0/IBV5l44A1BcJB5eAsP+ruZHxFaJtZ7WwkKkgnxstaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
	b=DYF0icttb0/obt/AvqE5xikooeLkJ9zRnwg2gIhIotg+pzpxIOKiUCPE6vYrT/c7QXkE
	 2V7cIepENhuv7uv2UG9uZqVXN3Td0ywglPgu8JClQPT2wSqdczsfgRNdW3qUobC6C1s+y
	 frjlnArgQTRYWA+CDBRfFew8RAV2qGvZMGQGTaFCGHpJ6PfdZPKtcENfAAuzxYJI5bGGS
	 lS/gjhtz1uXDEdpDyHaBTVWeTXjLsEWUCx4xelmdfU47gw78t1r7q+9DtyGTq29J9/aTq
	 fjfoaHShHvkfGJGzr3iFsFobD1QWqnZ1EeRwe8a6jn0DN7SGXQiZyCXeLI2OVsUtiPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GT/E3zSE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A473C606A31D
	for <linux-next@vger.kernel.org>; Thu, 10 Dec 2026 17:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A473C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT/E3zSE
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86156081432so32251a34.0
        for <linux-next@vger.kernel.org>; Thu, 10 Dec 2026 09:25:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923516; cv=none;
        d=google.com; s=arc-20260327;
        b=ofdC/etoGPOj3EjCLHXRLaU4Vr5NLHyA7DFPEKkcET61rBt0FWCRt0aOYNAMDIbzeR
         +0Xg6XtNO6UF2muKA+cyWHTdzMmafTUOte+eFhJmEBwt8Mu+qq9t39Qa4uo2QgYHa8US
         C5Odz6wepuW8Hi+qQHS70INLkJdhO1QkvWv1kU+fNJOGwY6u5BokjcCMZHt+kDVud2Ve
         GgxX/ynVtIprXxqmrHFR1E5ihMsK/vT2QxK8xCX7oJtCVc/icQeqUvzxSsSw6eWqgug+
         Q9GTecFKrZPWwmAQ9AyGGZzAMAD8HRx5yiPymaDz7HS9v/C2dww0qhy0SXuvzjmxSiOZ
         jOmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
        fh=4ku2t8n3EHYsHAqCbbrT+VzGx8tMkThURWXMibyprjI=;
        b=VLlRRdQ9ccdM70ZnxG3ay7vB/ocp4XmeuxFfbRP9VUZ0nVHJ8rRJbzIqKuRBTqAglY
         12hV/ZVg3VOHF2urF7mbFMm97BrXD+x9DbKEgkYVar8DRQWvAGa+tKWHR5spyRWngzDS
         ifQ3RXyLIFinLJGJREy/4Ey9D6DyQYhNEUZG0czdecVXs8rj5Dsb+zUM7OTMN/GtdqKc
         tG0wGD082+a1awa58mfDsPcHe8eM3Le211/FDUGKHdSYm1EHcooyIK95iJ3Vom4GSBJm
         2f5zk44SVZKheYVxNGR1DGOMArUeTIIqxwa8KVZj4DfXfXopj63injs4/mAHWzICHQ6/
         CUPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923516; x=1797528316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
        b=GT/E3zSERkIYJat6Beysq56jL8rdjnBCM4ubZO+G/nVJqVeE3z5+04v/ChM17CAI7B
         9qt7TL+TzDn+8b9qDf/4S6YiP/ECc2+KeK30vBboRGR0jGyuXWI25E9u+KLIQd0lX6wp
         hwkNyLIuEGLRTkpw++tyOEvAjYrY5baVFJ9JUBV9s+t4pzO6UpPzmyQVotqyLZ1SW5is
         X9gdCZE8+3KxqgnrtAqZCQWjYDXCyUH6KRDl5r/d0Bo6U2uFUA0eyl1/ZWuapp5C6uWM
         pZIzmfagUwUQUldqqOS2O4h7e373G5XwygOK3YecPhUAHAL54BNFj2k2cVhZUGTZVy2x
         yJ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923516; x=1797528316;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
        b=GsPOg+zmh5qkQIbkXsdy29DtiPgAFf9YXoxf2l1iLy+Mn0F8Wz13of/IYuqYbZ8sv3
         q5rnEtImCAWikzcIQnbQ03s/uef6/Gn0uR0J1HR6QV2ESRX9Drgp+/U4locQ2KrgRiTr
         sWnCXGRpHnoHsh5GdPFE8u29TPA6XIZSA0o0OZu06/Vp4yzHFAvnesAaK4TNi5T5luzm
         SO6fkXN7sKi7q9/6Tfv1Z+gy3vIZOx65eeRaoZlj96ag+1bvwd3nr113wJnKqVTfHdOm
         0rAihqcT2I5TToNhVzzNGZtuOiAurHI6VjX7IsD3wa961HocyoYFmvV3RGRvdDm2LW+X
         FpEw==
X-Forwarded-Encrypted: i=1; AL+hErEIpyjLfzmGy19TKbkh4ETWlN5hexa5loshTyilc5GeBFxFldDb/Gqp0qAg15NzbfHtewG3yDzxjAzk@vger.kernel.org
X-Gm-Message-State: APuU4Z/JkD+sYRZJX8vP8ArydVnX2hSkinuzqLdjfhw/t/K2FgAHc2AB
	MkbtjXgZ+qlI7LFmrasASsGhc5+hPVIHfP5u7Ovv4wtihIT6TB5puSL3GbV0iHyTlu03LuIbg55
	vAYXOjhSAYnyAB1UtgETi18Q0iL3CMs8=
X-Gm-Gg: AZFdTZd3Vn+NO2J7fMggKDN/FfPlvNTC5ettHTbYTeDEqy7LSdDME320JZkT7aDHcFd
	MVaA13B8skvphDPS9FYVW6HqA4JQe8jS25Fr1AZx8OnM90+1JgedQFJ22GaCWP/NjFRf+WKV1fz
	J6Ud79Tr+lE/i9A0hvk7LjC9hYkBx5hRNCQ5oPquKbgAOOQIEVESb/Y6WNsfpe5jaFl9OvCkKdf
	uGqSKANF+X3IsXqKz38N0zt0pRfoshDHQL6S15HHHBjdWIHD9Dj7CLVqiCVl5KN7KaGrMVvAZW4
	+It8cNeaW0sucbZKtHhhKVaiEtXIHHvXlSsaugy96WQePr6X9ssnREveSuE0gwikLTwrqLgB/4l
	h31/mlE1AIysSV39xoGWbQoXfs2/n6RlUKZ7UFlGJiQ+cQwU13+DUBH0+CupDiUdAYbl/kHTOjO
	4s0oepxiHa2tjyQBnEoEaAVcPr0xsuZWa/zni68wsj9LVoKkvmf4Rhfw9ceTc=
X-Received: by 2002:a05:6820:c0c3:20b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71c30a1e05bmr4767562eaf.0.1796923516339; Thu, 10 Dec 2026
 09:25:16 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axq3MliwtNjjHPNt@sirena.org.uk> <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk> <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
In-Reply-To: <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 10 Dec 2026 12:25:03 -0500
X-Gm-Features: Aa3M54q5_mcZkTZVzqof-k1n9lGedEVMaRn7vtlbmAtiGpolkkYanproAtbVpfY
Message-ID: <CADnq5_MUUXRSkN_BbG=xa=Mdq7SvE5HmRc1oK6Avn5LmNcwYdw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
To: Danilo Krummrich <dakr@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, 
	Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, Dave Airlie <airlied@redhat.com>, 
	DRI <dri-devel@lists.freedesktop.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Pengpeng Hou <hppiscas@163.com>, 
	Alex Deucher <alexander.deucher@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+ Harry, Leo

On Thu, Dec 10, 2026 at 10:51=E2=80=AFAM Danilo Krummrich <dakr@kernel.org>=
 wrote:
>
> (Cc: Alex)
>
> On Thu Dec 10, 2026 at 3:56 PM CET, Mark Brown wrote:
> > On Thu, Dec 10, 2026 at 03:51:17PM +0100, Raphael Gallais-Pou wrote:
> >> On 12/10/26 15:29, Mark Brown wrote:
> >
> >> > from the drm-tip tree.  This went wose than I'd hoped, I think I mig=
ht
> >> > merge drm-tip before drm tomorrow, that seems more likely to DTRT.
> >
> >> I'm truly sorry for this trouble.
> >> I don't recall having merge conflict when I push onto drm-misc-fixes e=
arlier
> >> this week, which is odd considering your conflict.
> >
> >> If there anything that I can do to help ?
> >
> > This should all be sorted out by the transition to the drm-tip tree onc=
e
> > that's completed I think, it just looks like a typical noisy DRM confli=
ct.
>
> Ok, so this is an interesting one. In your previous reply [1] in the othe=
r
> thread you mentioned:
>
>         drm-tip is actually just after drm currently but I expect it'll w=
ork out
>         until drm gets dropped.
>
> Considering this, I can reconstruct this conflict.  The actual conflict i=
s
> between drm-fixes and drm.  drm-tip already has a resolution for this.
>
> Now, since you merge drm-tip *after* drm, you already have your own resol=
ution
> of the conflict, and since your resolution and the resolution in drm-tip =
differ,
> you get this conflict.
>
> If you move drm-tip before drm (or just remove drm; Dave please ACK) you
> shouldn't see any conflict for this at all.
>
> That said, I'm not entirely sure the resolution in drm-tip is correct.
>
> @Alex: To me it looks like Mark's resolution is correct, can you please d=
ouble
> check the resolution in drm-tip? If I got this right, it should be commit
> dab95b94f727 ("2026y-11m-25d-14h-36m-36s UTC: drm-tip rerere cache update=
") that
> carries your resolution.

I don't recall running into this myself, but I went ahead and reverted
that and redid the resolution.  Seems correct.

Alex

>
> Thanks,
> Danilo
>
> [1] https://lore.kernel.org/dri-devel/2f2a886e-4d28-40ee-aa21-163425a73bb=
9@sirena.org.uk/
