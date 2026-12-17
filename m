Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549748;
	b=RnhXhJyUsHImNH5e/Q5+G8RTKuDrD2CT8iQZWVVQvK3IhkVZxHDWMKr+2OWYYk19Gkoo
	 FdX4qKDwahD6Xt155c7Pz7cRdN8WSsOkFHd8GYsuRS/0gj/eqZRa6KBe8FjPPp5XAZZz5
	 PtGf5SRolyKhDt24HSNMjvktxBU9BHYGoLaxvQLNl69REKeyf58I9fzCIBEWpul+vWiGM
	 ZWQwN9fHH51MwHfTYT+7/QQPOnJmhjVAtv+f41Ib/q7nM/xO/sUotBTI/tiuGNwRYGHGf
	 gBrZzwQnnu8kLHpVcgcrpxS3nlttl1+xweaPbKIs7WomB1mwpFOPMQz56g6V3QSYY/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549748;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=7On78J0zuRtG2zvNXhx7rx3WjFfziMedKfNNpduGJf4=;
	b=g/3y6jPZv8krxoOgNtWHEftyDSW+wE6zPz6DTslYuNACocnDoRJy4FH2z26KqGJTvVmU
	 6t+J39msZ9CO/BEpvZigj2FDGqMMZtEGeW7JIvXg7GBnF/udu4VjOseY1x5e0vP2F585v
	 1DwZM3tYEibOz2NvvCaWp5bkOGKom3v3cA7YGWs9eMWSxz8TmTMa18GopY9g4m06SUQ6G
	 wTqzhzHF/Q8XlgbY0y2znpyH9dWwpe2Oc1gpDSHUuWCUXdpC8Kb65WTu51GKXliEeUKHD
	 Kcd897fWdTQlp8Hxz5xcpOuI1CRd2OH5o9t+1uU/aNJrxAXmtU0+cI6fUKukJeyIEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxR2Tk3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14BE606A31D
	for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 23:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxR2Tk3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58BC41F000D9;
	Thu, 17 Dec 2026 23:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549747;
	bh=7On78J0zuRtG2zvNXhx7rx3WjFfziMedKfNNpduGJf4=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=QxR2Tk3IPQgvW8xWy37eunQTvnfB0Q9WFJuJ5sEFZ9yWLUU3pWKqUZ51tpkIJmRaI
	 DiGk6FglaRucYALrQ/zNbbNhJvvWRMjJ8lWbkf5qUyfNukpnOq/xBu0uZ4EM2fioca
	 HKsziuWGpfUCo0EIE3l6360lNo+OTWgHKF2wSbpQunDzC0nCZxk1OmkizYT7HrB1fU
	 Yqr1GwkCeD3mEH1fXsN4URltqzV4OX6/VuWwjL/Ke+MSNmL1l/dFA9lJUosCDC2KKS
	 10Gu7XD47oxcqMGLjDktsbncRRlKB2Jsz9497dPgZjoe/zVb+Oog+bpTDAu34P8ObP
	 4iq86RkZwE5yA==
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 00:22:22 +0100
Message-Id: <DNNE7BQSB1YS.3AG99MZP6B3W3@kernel.org>
Subject: Re: linux-next: switch to the unified DRM branch
Cc: "Dave Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Rodrigo Vivi" <rodrigo.vivi@intel.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Jani Nikula"
 <jani.nikula@linux.intel.com>, "Joonas Lahtinen"
 <joonas.lahtinen@linux.intel.com>, "Tvrtko Ursulin" <tursulin@ursulin.net>,
 "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 "Alice Ryhl" <aliceryhl@google.com>, "Alex Deucher"
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, <dri-devel@lists.freedesktop.org>,
 <linux-next@vger.kernel.org>
To: "Mark Brown" <broonie@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
 <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
 <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
 <DNI5287FQ23Q.QF99GAFBHUAH@kernel.org>
 <5f24890e-6667-4e9b-b544-3ef2c9348f7d@sirena.org.uk>
In-Reply-To: <5f24890e-6667-4e9b-b544-3ef2c9348f7d@sirena.org.uk>

On Mon Dec 14, 2026 at 7:39 PM CET, Mark Brown wrote:
> On Fri, Dec 11, 2026 at 08:09:13PM +0100, Danilo Krummrich wrote:
>
>> drm-tip/drm-for-linux-next-fixes [1] is now available, it combines the f=
ollowing
>> trees:
>
> I've added this, it'll be be there from tomorrow and the trees it
> contains removed.

Thanks, you can also remove drm-misc/for-linux-next, it is now covered by
drm-tip/drm-for-linux-next.

Thanks,
Danilo
