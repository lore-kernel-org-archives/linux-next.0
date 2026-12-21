Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797885258;
	b=ZqqxgIq+AMXvzxZVzesWO8C79oTNPO6MUC8XgWk/X98I8wJ2Y0E6crjzQNgOjU61HxX6
	 kJlUtt0qQA1GfFlF7G9Ce0dS2bmdoenEdm+Vzarsk3DkD6A9QfeSmDy/NkUSF3Q2QRayn
	 NCknYmipILKLwQeZFkGSheurHSzp+Nge0iuKVVYbnT91QnWEnYyQSQ1FaHgPLsA4PfsYU
	 upoSbO9vnPChM8aSQ3gJHY2pn6nvveuHn1+zviNZbMCSWSrD4oE9/6gITz7tCjbZ0HAAl
	 nFNtdl1+NCEWy1Uqt46+Yg0D3TsjOSfvbmefWHsQBQLkKMJkpLQwxPP+qC5U6XZXAxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885258;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
	b=TCU2slK2W//0eHv8Rs6T/P4SD8fJ0wRShVysG6ISLVaT5rzZpGdKtDh17JbNSfimwT8A
	 1dEcngnV3J1IoBuXWyAq7i/xp2R7BuWMk83C9OG5R/thXlRxOftvexvJpOFh037TeZJmk
	 zxmM2tMXlcuHMA2NswhQxJXKbm+7+/+Zlg0z9j8aDDTmMsBMhyB7OcKNT0SIUB5JgqeYe
	 xZ0NWHkJ30OL88xxyTWrkaDiotuphPbGkLQjRKMAwk1s01xiL+RmywdN1sShkQ4cD8SqJ
	 ++mWXdxnN0g0hFENJP+Y+IB2pJNz7PBNW2jSBPoGsGnk5kQqiQ1rx7Qx8srgvllJKCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AqOzVxOx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cFHbL6uH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6598606A330
	for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 20:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6598606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AqOzVxOx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cFHbL6uH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797885257;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
	b=AqOzVxOxkBWHk92kLt7f3y5jkWkvCptgqrpAvpcVG9jnHyB4Udnr9Hv6U6VHJkry7HSFAH
	SXFiIUcSjADJ7Xj5LfIc8MIEt3FzPj/0yFEqhrcfn63h8GMkAP3SuzT7Ed7oU8aggEQtl6
	5MmYOXJCOA87RDoqvZU8rg2ddXjUa44=
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com
 [74.125.82.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-493-5MrBhtrUNHeYEcSfkUVqeQ-1; Mon, 21 Dec 2026 20:34:14 +0000
X-MC-Unique: 5MrBhtrUNHeYEcSfkUVqeQ-1
X-Mimecast-MFC-AGG-ID: 5MrBhtrUNHeYEcSfkUVqeQ_1797885254
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f57so53704c88.1
        for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 12:34:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797885254; cv=none;
        d=google.com; s=arc-20260327;
        b=knmKDje1QSnW1vK4dZoanZNR66TzvSPZ59JHrAPW0JfnUK1JfOxxOjUveJCAaluSoF
         RnYCuCFF08B71Lasog5gmX5gtQB6VKg5xGpXnIglUg0qNsPs5EOh+AOuY2Yj5FGVbNk2
         WruXzSTp1W/P0LL40TFC9HfWSdpJsiIXySlaJTgnz7XDPwd7ELdx0ZGSWgGLy2Xy4p1g
         sU1T0MDgKiMdsBrD1C3MCkmR3hzbFYvpiHgDM5I0CUfcsGRvnTZKrWQ5gPR+xZ77rfQ8
         nVj9S8AUcZZDSup6b8PLJn4Le0DL835nk5IltN68nhJEKBT58aX5FsvskShixQIEaWfn
         wuRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
        fh=iVLFWiPtOHDyJHP4eTkaiKsn4TWOOHZKyLC1j0Ea7zg=;
        b=hXZjNUYKhek1n+CR47i/dYfQg6+tFeHuFYDo7sA8AfXjTeV5yY9EMWgabnaWXvZq0+
         rJkbdlNeGZOVQDtbBvvAnod38DM3LxwFOsWtFco1bGWhstuI187gkQ0VWbGe08ovSUTT
         UjyftHsrBwK9lVJBshOyZNn46V0p9hytkSesuPyz5irTpNSBSJmw8cR1JDv4J9mO3ZJ0
         Y5wXP2AQplFR/k9pHYO46GxyYgFSFSpXSTlKbjRgQ1sCeukk7kpcYOEkS2J6JD5s7EQN
         bQdRDTuSM2XaFqhB+hd5/T8PPnP0dS8D9WjjrO/vaKCgE434QJ+LYh4ZBYxHOjirdf0c
         GZ3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797885254; x=1798490054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
        b=cFHbL6uHzi/rNjq6vPUSCbMSVMQFxWLJ0SAZOTDrJTDe/Va2il1hgLqaawCXtRoBdB
         gjEHX5IKlZFKqBxTKwa6Z2bfpfZWfAFROFNQHFlwQ/VHCMn+S/wxVwaPwiUrTZq4sKhl
         yF5LiDMCSyAAg22hTE8dF96SiWtqCDGIc2nqMPKSs9/3b9v8cKbeJsAZVq7pRvpJwSXV
         2NkYz8JOo03PDoAY9JqlleZTn5yGmTETf3q1bnvBC9LVKeummbTdEkdo6HtSb4v6fpFz
         ExtFEPASbgX2V4AQHc5Mir5vsgSN82vr6V6pvSBd9sZ0KNPTIwzHe05Di5ugidFBf3ao
         20JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885254; x=1798490054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
        b=te/Kl+RpxMJz0TIC5qFljWqmv0Pgxy5+p0h1J+wh0IfMxL2zlVvvO+M+vSR5z0ov2x
         uj2qo2KKmclr23U4kNA9EOYLrUm4Foqbggb+6XAsuhGrLwweBhHAkZx+9CwX4XaAYEeJ
         5MIG1VP8B5b8nuPbGY7dkx5sKkvFxT0TEzU7H0FqT9ZUwJ/t2wM9GSfItPRU78qALIhw
         WcjRurJiC2npJpxevWEe5rUF0twEjs2nCf3vumCjyjijmnwBHYrRfKuiIZu/E2j8NE5D
         Nrqmsj/Ag3R3TRVo20IShKSyHlVKmioKDp0zDl5AKBVdXgq/GDJzMU9hyA2Cs6nNYzop
         7zqg==
X-Forwarded-Encrypted: i=1; AL+hErHzP/GNztJyltXFUuONTpWoip/u30qa0JUeSyIe1a/cppJKdeLZBvGzx+cjAFbGa/8DejgzatZkmoUH@vger.kernel.org
X-Gm-Message-State: AB4q+uGlPShefJrnAF6NcKzFmmLHBI12BisalPIB9Hc5SDXUp7xq0QI/
	Co5mMskwlpuwYF7mVjeintgYGNCuqD2dzshh0wTNpWKTN7HlmBcNV7Yu6a4Ho/mz31iemqtvptf
	luRIB4o7bH2mIw6FHlbZrhV0ug4IL0oG5eLexYq3ytBLhW1LyrTeSDiEigHPagFIVT5Qotf6WeW
	djKMn3MoPcXHOMOBgM+jdySudBtwRu2A42u8+o2w==
X-Gm-Gg: AZFdTZfmwkhdEm/5OgDldbhLgI/u25QOe2TI0jRZBylMkQpgaHuxlwdqbAIT7xrzDiO
	V0tA72uCEXEm4SEjNBknCSi3tjU2vFCHzm6OLrp6Ra4L72DExou5VBgyx7W42hBTpsPMOOiR5Pr
	x3pdHpd9VWVe/iVaL09FLuMbnYQvHWSrmKlxL10iZDXGny1W4kD0x72lEvnRh0hZgJPjS510ZMz
	Xwk6+bBNQMRGNk6qj8KWfRfPss=
X-Received: by 2002:a05:7022:299:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1c1506ba29fmr7794193c88.21.1797885253558;
        Mon, 21 Dec 2026 12:34:13 -0800 (PST)
X-Received: by 2002:a05:7022:299:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1c1506ba29fmr7794166c88.21.1797885253036; Mon, 21 Dec 2026
 12:34:13 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayk9fVtuh6G5pFE-@sirena.org.uk>
In-Reply-To: <ayk9fVtuh6G5pFE-@sirena.org.uk>
From: David Airlie <airlied@redhat.com>
Date: Tue, 22 Dec 2026 06:34:00 +1000
X-Gm-Features: Aa3M54prFSw20gjstvTku4oDJK9QuHuZJCoE4BjndP1BEOouov5ohMGEHjDgotc
Message-ID: <CAMwc25qZ+kBxVbpJFaHzDX6fFXPXo8BCast5OkBitHAa08s-EQ@mail.gmail.com>
Subject: Re: linux-next: build failure after merge of the drm-tip tree
To: Mark Brown <broonie@kernel.org>
Cc: Matthew Auld <matthew.auld@intel.com>, 
	Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Danilo Krummrich <dakr@kernel.org>, 
	DRI <dri-devel@lists.freedesktop.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 12:54=E2=80=AFAM Mark Brown <broonie@kernel.org> wr=
ote:
>
> Hi all,
>
> After merging the drm-tip tree, today's linux-next build (x86_64
> allmodconfig) failed like this:

I don't think this problem is in drm-tip, but we get a silent merge
conflict when merging into Linus tree which has to be solved on his
end.

Dave.

>
> /tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4664:13: error=
: redefinition of 'amdgpu_vm_flush_entities'
>  4664 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
>       |             ^
> /tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4637:13: note:=
 previous definition is here
>  4637 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
>       |             ^
>
> Caused by commit
>
>    573316d8720c7 (Merge remote-tracking branch 'drm/drm-next' into drm-ti=
p)
>
> duplicating code from
>
>    1d54c8ddb6669 (drm/amdgpu: wait for queued user submissions at suspend=
)
>
> which is itself a cherry pick of
>
>    cf687ae9c658a (drm/amdgpu: wait for queued user submissions at suspend=
)
>
> both of which appear in history.  I have used the tree from
> next-20261218 instead.
