Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399426;
	b=dkpSStwArtX+OCAVeGLU+USFzsGTSHA3BonA2PWtTCDwn/PojM3KHqvQE0bG4Kx51E8M
	 S9IPTjj6GLTLkaeG/tCdVyFfyPEyh5k2LmTms7tnDvn4Py2wB/z7t5CA0uzKss/wJCv+c
	 2nL08seF7Nnm/Goia7OOq1KKYJkzwY4NNjwVK/DY/ngwFsfEzco36RGPltRhB+oAqZiQN
	 ZPyxYVScUg9LE2cEm7jxX5+ov/wJxlJAsTUNoXgfeWlQBKYzpjJQEbwsni5N/SF8WqUiV
	 pIQs57SdoKb6o48uqZ2Hg8rN0OCCaGzXGuhToX4SNu5DdvMVhUeoX3NGB6JWQRRv+JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399426;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FX/MTYVK7ougViLmVux2Huihh/My46QPTMv9qGkwILU=;
	b=LxvEwgOMIfGoGs+Qa7JAG1sU6BIn+Jc7YiwpbdennTOhg9DJUHErxEChkBh4+roE7Hm1
	 aB3qZhTB7t2UJLXZig5YREG/2/V4LFi//jaYd3i0p9FRB4fjg5r13zNvhFY52IqCnosLJ
	 Uqfr6BvkgwWRfdw+LmSevtOex7ivfjkGz+LRFMe1xSCebZoThf5jyFi6e3ISOyauMKFGY
	 XbJgfFoeYa4bhe07SBS7I4pJk6JLJlFl7VCK29ZVsmQdxybnvonfaKrU7F8Zjg+p9x9/D
	 tkTvxO1enHH2JmJDOc8I3MFRsUnqJSrzcyFXuO9tLUyd+sHsh7kAHs/JgftmEC1nR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5v8ZiRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9931E606A32C
	for <linux-next@vger.kernel.org>; Fri,  4 Dec 2026 15:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5v8ZiRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469C01F000CE
	for <linux-next@vger.kernel.org>; Fri,  4 Dec 2026 15:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399426;
	bh=FX/MTYVK7ougViLmVux2Huihh/My46QPTMv9qGkwILU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=i5v8ZiRb3U5qrqU9w6R1RxMqkA/iBluTrP7wxvDmREUBHBJCSRPSYLh6p9e4beKco
	 O2PGN1OJTvUA8O8HdKXVTGB/XxIZ+utUJVQF8g8LcphYauJZ0Ss9vHotEsxEH3WDcy
	 0/JaxzlmZ2w2OhReGAeICLIFMqIS7v0CLnHP9sWtjNtnZpgIuDSc0Bwdncz0HzXND3
	 7jvZidg9N/R8yXj4J0zNfI3S4d+nIM6Nha+atW9UUENvi6uNZhuXMKAOj7XNvc2w5L
	 z8kSYMPFIzXq9hBT7XUI9tt+3V+MMeoSvhMlY7nJYhLEB/jRbUwYr+3QdgG0tUSvG2
	 u+q0bnWbd+suQ==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so8932791fa.1
        for <linux-next@vger.kernel.org>; Fri, 04 Dec 2026 07:50:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHjNGY2BBPI0YJwk08N29cdI1Zbpcyp5nG1KmZf+ngCJnOtGq6SAxlyS9z6XT5klT7NtvkAP9sr8EnQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/S2dJwbm9ZRWV9duPVtV46DdJV1DSEei9TnDo0OFZUS9a7MW+l
	hJ3eRAgdqi6MkJTuZx7eJU+ZbVuUVxwcoVQ7RB34sNK7zx37fOiZAsVIRx9qp9C7xLltRIcMWRx
	2Gch64UpQ1N7VHujEW9ng0Wk5PyIx9ac=
X-Received: by 2002:a05:6512:114a:b0:5bf:a34d:5961 with SMTP id
 2adb3069b0e04-5c385f30ff8mr652540e87.1.1796399424727; Fri, 04 Dec 2026
 07:50:24 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axLgHiAOH-r9fH39@sirena.org.uk>
In-Reply-To: <axLgHiAOH-r9fH39@sirena.org.uk>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 16:50:11 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0ja63SWfLB1zTS0RT4zKiBecJXkmwd37zRjF=n7y2HgYg@mail.gmail.com>
X-Gm-Features: Aa3M54qHenR1sdk_g8YKIVwofF67pP7vFpoNDhpnX4yrCIf0AodVunFA6Z6bkCA
Message-ID: <CAJZ5v0ja63SWfLB1zTS0RT4zKiBecJXkmwd37zRjF=n7y2HgYg@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drivers-x86 tree with the pm tree
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Mark Gross <markgross@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	Jordan Brough <jordan@brough.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, "Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> Hi all,
>
> Today's linux-next merge of the drivers-x86 tree got a conflict in:
>
>   drivers/platform/x86/uniwill/uniwill-acpi.c
>
> between commit:
>
>   e8303c339ce44 ("ACPI: battery: add acpi_ prefix to the battery hook API=
")
>
> from the pm tree and commit:
>
>   006fc2bb612d6 ("platform/x86: uniwill-laptop: Expose raw battery capaci=
ty to userspace")
>
> from the drivers-x86 tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
>
> diff --cc drivers/platform/x86/uniwill/uniwill-acpi.c
> index 0aee0219cf0e1,e2a6a704e942e..0000000000000
> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
> @@@ -2224,7 -2269,12 +2269,12 @@@ static int uniwill_battery_init(struct
>         data->hook.add_battery =3D uniwill_add_battery;
>         data->hook.remove_battery =3D uniwill_remove_battery;
>
> +       sysfs_attr_init(&data->charge_full_raw_attr.attr);
> +       data->charge_full_raw_attr.attr.name =3D "charge_full_raw";
> +       data->charge_full_raw_attr.attr.mode =3D 0444;
> +       data->charge_full_raw_attr.show_const =3D charge_full_raw_show;
> +
>  -      return devm_battery_hook_register(data->dev, &data->hook);
>  +      return devm_acpi_battery_hook_register(data->dev, &data->hook);
>   }
>
>   static int uniwill_notifier_call(struct notifier_block *nb, unsigned lo=
ng action, void *dummy)

Thanks for taking care of this, the conflict resolution looks good to me.
