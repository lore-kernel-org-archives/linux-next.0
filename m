Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418384;
	b=ehfdA5J54XJsC0aUVojW6I8DMx2mv4NY1TEGaqQygG96uJGfG5bnxzI4sSVu+LcsVKDn
	 lIPjMS4aqVKUzWb4aJgGR1uPphrTVRwVW+6A6Z787yrkmXJn1FpRSNzceDVGeeqjk9z/v
	 P+C8aVZrPD7X/+pdPRe99GBEkbkwtm83umqzw9ckZq4kG0el3geMVo1kglkyPG3LJ4RKk
	 Qvy2NfvPPaw2qIsKZpaZzxCqPfe1c48o9XNXM8Ss/s1kyBno2aslJKpHUeI+Wy3+Ulrnh
	 oRx9SEri3ZuYYshp76VxviNbM+Uek1JTwMB161CI4ucp/CR6LZc/MC3I2uFjlHyspog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418384;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fpjOpSrS6vHOqpcl//QOsSDWu+5uWEIAv5jRVBJF+NI=;
	b=ezN7BAUzcrEPvDF99rRXMV9vyKKAxrPZQm0B6+B6Owv0WQUZ3yNopOJLC1cqWkS+1IUd
	 x7T1gFDdyMExgCjabWYjN3n42HoPZy9ujJDmDydHD4m63CoIIpZeU05bZRaKx4WY/t90k
	 SlKX7g8gwbF79UItlm+gC7Ekbs9vXaF/YxxAeZVT8pvlNj3dp/u8zcnZGX0ZALNMJjMmZ
	 oWcpbjFcfqLNNUk6TOoypqwXtsyMGUTri03GgavsIDzCsIrL3GW1fl2xf7Pi0QCBa6n4m
	 45ubPaUdW0WPMIci5rS7D60OfqEguKg9ADyiXus+toFRyMpjzOzlTRZlsUiaNuIe/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tuc30HcN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20F9606A32C
	for <linux-next@vger.kernel.org>; Fri,  4 Dec 2026 21:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tuc30HcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681501F00A13
	for <linux-next@vger.kernel.org>; Fri,  4 Dec 2026 21:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796418384;
	bh=fpjOpSrS6vHOqpcl//QOsSDWu+5uWEIAv5jRVBJF+NI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Tuc30HcNrSx8uFGc4SkbyV0kXBGi3pG58MqjkDcmen1oiumis4HeLaT8399PiB4DZ
	 EDoZNAdf3sKIln0WZyDgzoL/yFnhv8BkL1V2ktL1xtDnBeVfSRhycIrFdzaZoOpvcO
	 gCHsExk6PuycjlaneM4njaHv/WnjIYXmwN/aN1sMPlAlhpbx4VZqP0sG4Fr92N8RJ0
	 IqCUCMI2hLcnacUyp4siAckb6kq34FsmPaGeP9QU/INFGaKjE8vehrohr0l+StCn5R
	 NVEWm8FyYwURfzLiDovhMT06S1JWTm+6nJpxGwnDPTikmLCKUkYJzRt0mkliObRFoP
	 f7fu873Acy+uw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1505340e87.1
        for <linux-next@vger.kernel.org>; Fri, 04 Dec 2026 13:06:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGeZ8UpASeH4GPzs15vUYoiB5E6GHj5Yr60Wu+OCzKujtxYYAFvefErZWrQTMj8NkBJgZwczcWvlivD@vger.kernel.org
X-Gm-Message-State: APuU4Z+UjgyDudsigQJvQ4cAxsZmWVY9rVAI491m/cuOICdwxzDwHCE8
	Se7rTs60Os6fN1s7Pc2QnBtp+LsxqewM4u29FLd4H3jOSBIr+dhds3B2HdFvAElnx0lD6kCK+gm
	aLIJblcUYhAop392HqbtyEZFkgqgyj9g=
X-Received: by 2002:a05:6512:6d4:b0:5c3:3e13:22dc with SMTP id
 2adb3069b0e04-5c3861c9d64mr823958e87.31.1796418382847; Fri, 04 Dec 2026
 13:06:22 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axLgHiAOH-r9fH39@sirena.org.uk> <CAJZ5v0ja63SWfLB1zTS0RT4zKiBecJXkmwd37zRjF=n7y2HgYg@mail.gmail.com>
 <df41c6a2-4c09-4582-80a7-5880b183a743@gmx.de>
In-Reply-To: <df41c6a2-4c09-4582-80a7-5880b183a743@gmx.de>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 22:06:10 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gCS=U9BsZ7+9hhm_60e7db5z88eP8GG=bt1+Y9G5JdUg@mail.gmail.com>
X-Gm-Features: Aa3M54p-LXMRfjtDDDRbamarPpU-zXOMBl7zSsrk21hCDG35ZjY2QSTTHXf5zn0
Message-ID: <CAJZ5v0gCS=U9BsZ7+9hhm_60e7db5z88eP8GG=bt1+Y9G5JdUg@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drivers-x86 tree with the pm tree
To: Armin Wolf <W_Armin@gmx.de>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Mark Brown <broonie@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Mark Gross <markgross@kernel.org>, 
	Jordan Brough <jordan@brough.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:52=E2=80=AFPM Armin Wolf <W_Armin@gmx.de> wrote:
>
> Am 04.12.26 um 16:50 schrieb Rafael J. Wysocki (Intel):
> > On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Mark Brown <broonie@kernel.org> =
wrote:
> >>
> >> Hi all,
> >>
> >> Today's linux-next merge of the drivers-x86 tree got a conflict in:
> >>
> >>    drivers/platform/x86/uniwill/uniwill-acpi.c
> >>
> >> between commit:
> >>
> >>    e8303c339ce44 ("ACPI: battery: add acpi_ prefix to the battery hook=
 API")
> >>
> >> from the pm tree and commit:
> >>
> >>    006fc2bb612d6 ("platform/x86: uniwill-laptop: Expose raw battery ca=
pacity to userspace")
> >>
> >> from the drivers-x86 tree.
> >>
> >> I fixed it up (see below) and can carry the fix as necessary. This
> >> is now fixed as far as linux-next is concerned, but any non trivial
> >> conflicts should be mentioned to your upstream maintainer when your tr=
ee
> >> is submitted for merging.  You may also want to consider cooperating
> >> with the maintainer of the conflicting tree to minimise any particular=
ly
> >> complex conflicts.
> >>
> >> diff --cc drivers/platform/x86/uniwill/uniwill-acpi.c
> >> index 0aee0219cf0e1,e2a6a704e942e..0000000000000
> >> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
> >> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
> >> @@@ -2224,7 -2269,12 +2269,12 @@@ static int uniwill_battery_init(stru=
ct
> >>          data->hook.add_battery =3D uniwill_add_battery;
> >>          data->hook.remove_battery =3D uniwill_remove_battery;
> >>
> >> +       sysfs_attr_init(&data->charge_full_raw_attr.attr);
> >> +       data->charge_full_raw_attr.attr.name =3D "charge_full_raw";
> >> +       data->charge_full_raw_attr.attr.mode =3D 0444;
> >> +       data->charge_full_raw_attr.show_const =3D charge_full_raw_show=
;
> >> +
> >>   -      return devm_battery_hook_register(data->dev, &data->hook);
> >>   +      return devm_acpi_battery_hook_register(data->dev, &data->hook=
);
> >>    }
> >>
> >>    static int uniwill_notifier_call(struct notifier_block *nb, unsigne=
d long action, void *dummy)
> >
> > Thanks for taking care of this, the conflict resolution looks good to m=
e.
>
> Why does the rename operation add partial support for charge_full_raw?

It doesn't, the other one does though:

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/=
?id=3D006fc2bb612d6265eecc704b4c57d6a1242ada63

And now it depends on which way you do the merge.  Or have I missed anythin=
g?
