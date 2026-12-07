Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670087;
	b=yj984gKAlgP+6Kux1CAX2zmcbDER5WN2aFQa9ZLMSNl9wBmBRorxBryvOeqhI2OHsV3a
	 5j3yG39PGQ+p3n2dqa9fenRdNSCshe+9khTR9OH+CcAFe3DxT9/avSfC4JNJ2yk5LHK+x
	 efXDp3TksweDRmAmConJjEcoxZogjtSAwIH/jYX8KFekLss5nNCN05jf+dXd+f/52Wzrb
	 05UCEsUnc8LwzLXf9gMu9Ptla2UTpjoNSTjldhoow7et/u2y4NAOUxh7t0mtdS7xQN4tG
	 o4QZbdYk+2KQrMTXeI1Ix2OJidPylxbK4p57JpKmUrlRzSWF5fcGBM3FugKE0AxhtPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670087;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TlKh0TTLYbbrxvJJjQfaw6DbMShPMDQX9UDi9I/X+y4=;
	b=VoWsHEoGiAEode0RvFryAq618VEBqi44aX9pZHMXe8VKmh0lRB1jf6GIc2Lq1jUmfF3U
	 gdQlyGSdFZSAzhNb37xuJ1mIifOG+/3LZ1Gm/3P2XJbZSLi0t07rO22z1UcmrPcmeZIAI
	 lz8uHfiK/Ido9A7KO3rLTZnPkjBzJKFJNFVdNwfjJS+KvkDmx66eiCusvCi5TqksDwqnh
	 GY/EaGYeJWJ+s58CEQ5ZS6tcrIRtg3NmSWMt7jfcgNzUzpwHMjvfy0khgvlGDnaF2h54i
	 uPcqJ6jsvGnlzU2Mq7zOcOH5Et3VzUeTH4aGPEE66mmh2OXirGazNVL2e0XvxvvN8CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vxi2p8uU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322C3606A330
	for <linux-next@vger.kernel.org>; Mon,  7 Dec 2026 19:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vxi2p8uU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56E51F00A04
	for <linux-next@vger.kernel.org>; Mon,  7 Dec 2026 19:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670086;
	bh=TlKh0TTLYbbrxvJJjQfaw6DbMShPMDQX9UDi9I/X+y4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Vxi2p8uU6XT7kH3TlQbHJ6QURnDOS9nHmr8WXz8hGHia9/NkQS98IxQY7A90JOJyr
	 AE3vbpyHhlEimF/i/ym+sdFeI2Oy6a4zVtNhVd4wLQeT7HTJ4g2zy/h6iv+tELYjrD
	 KmDJex0leAX7bwGGCsgFO6Q38zUbBYDnJXvgcCnxczc0lB7mMbfvXHWhhGmkGMHJdF
	 VxaViWSfUqxec43EGAPOvzbe9ifrniFZ5k4kBS+X2sx0pD/wAP9AJTmSNOC6bjKtkj
	 Sum5t2ztDwPWZMj4q9JHMlwFaftsZ0uWXU1QOS88Tr2DcGT/w7uYFFTE9D5FeZ6jKN
	 micnXLLW826og==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b035644debso645001fa.3
        for <linux-next@vger.kernel.org>; Mon, 07 Dec 2026 11:01:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLnmhs8oLRqxew59BpiDl9dJhh4xXUI4DfPXgHs0nIp64ZrpVucGq+ehRv/UHJhJszBZAWL5W1IWmm@vger.kernel.org
X-Gm-Message-State: AB4q+uFmxEmLM1P1uZaDODk3B+oxzxh5vLNKEs1IWEICtsQoWaasJspJ
	EF+6Sgccijkyu7/e0A1ImuRkRetO0+keBET/EhCOnMGVp/IZ59U3bwjugOz8kFfnDspxokrSFaN
	HIlgr/gehs8yTAdCOMpDf0Bva6lKH8w8=
X-Received: by 2002:a05:651c:b2a:b0:3b0:2dc7:6386 with SMTP id
 38308e7fff4ca-3b02dc7662fmr6886741fa.22.1796670085280; Mon, 07 Dec 2026
 11:01:25 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axbjAoMbHVuGtNJS@sirena.org.uk>
In-Reply-To: <axbjAoMbHVuGtNJS@sirena.org.uk>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 7 Dec 2026 20:01:12 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0j8zWzg4cGfn6sesi+XKY8kWDpy27a1BP1b8r2_EpYGiA@mail.gmail.com>
X-Gm-Features: Aa3M54o7HDVDxypH4wBcnzA7EbIEQM6WfwU67j4CQvoUmLDdUppFXf8JQkIrNDE
Message-ID: <CAJZ5v0j8zWzg4cGfn6sesi+XKY8kWDpy27a1BP1b8r2_EpYGiA@mail.gmail.com>
Subject: Re: linux-next: manual merge of the usb tree with the pm tree
To: Mark Brown <broonie@kernel.org>
Cc: Greg KH <greg@kroah.com>, Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, "Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:47=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> Hi all,
>
> Today's linux-next merge of the usb tree got a conflict in:
>
>   drivers/usb/core/usb-acpi.c
>
> between commits:
>
>   5a8a240aac4e2 ("ACPI: glue: Rename struct acpi_bus_type to acpi_dev_typ=
e")
>   ae3da129e3ce4 ("ACPI: glue: Change (un)register_acpi_dev_type() to void=
 functions")
>   e0e0122f628b1 ("ACPI: glue: Simplify struct acpi_dev_type and its usage=
")
>
> from the pm tree and commit:
>
>   11800e08493b5 ("usb: acpi: Get correct location data for Apple macs")
>
> from the usb tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Thanks for taking care of this, the resolution looks good to me.

> diff --cc drivers/usb/core/usb-acpi.c
> index d12eda1760344,f1462327334ba..0000000000000
> --- a/drivers/usb/core/usb-acpi.c
> +++ b/drivers/usb/core/usb-acpi.c
> @@@ -326,18 -462,8 +462,24 @@@ static struct acpi_device *usb_acpi_fin
>         return usb_acpi_get_companion_for_port(port_dev);
>   }
>
>  -static struct acpi_device *usb_acpi_find_companion(struct device *dev)
>  +static struct acpi_dev_type usb_dev_acpi_dev_type =3D {
>  +      .dev_type =3D &usb_device_type,
>  +      .find_companion =3D usb_acpi_find_companion_for_device,
>  +};
>  +
>  +static struct acpi_dev_type usb_port_acpi_dev_type =3D {
>  +      .dev_type =3D &usb_port_device_type,
>  +      .find_companion =3D usb_acpi_find_companion_for_port,
>  +};
>  +
>  +void usb_acpi_register(void)
>   {
> ++      acpi_handle xhc1;
> ++
> ++      if (x86_apple_machine &&
> ++          ACPI_SUCCESS(acpi_get_handle(NULL, "\\_SB.PCI0.XHC1", &xhc1))=
)
> ++              usb_acpi_apple_detect_ssp(xhc1);
> ++
>         /*
>          * The USB hierarchy like following:
>          *
