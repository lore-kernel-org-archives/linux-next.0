Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599914;
	b=IxBVMQcp+1hVNdnducxoeDUV56hTgjY6UolZy/3Z76IZLBWVN8ON4cVdzF1XpChHSLYd
	 YcVghpMZMcRQz3s5uW9SW1cCwqkrvBUoAhRyqgr9puMH9HDoUM0+ewhVg4N7XLJoD39mp
	 EB50OAz2eWVIl8Ix6DWdHIKXH/1mT1Q7K/vn2hfpdPjIPA4UL+VE78aK+Y1BCiIg+ZK2C
	 4oCgtjL0SU/9aUPz8X/mIoKe0FyzLJ9wbiEG21tlEtRWNDmCCdnvK+N47+NwVjW6ael6s
	 73Gjq26idmRw8PrbmLySy46F1DUP2Hb4pytSQu2pZZcgAnw5vsz1nQU/NSJRzmA/YFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599914;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=kVJ00vY18glny8j7PmTjfo0v90fLoOLr00cDaG68vTY=;
	b=ujw9QAikf293ALPJhg1sCgMb6DedDiZUS6sqdl4g/VQLFDBJe5dgKU9vRG66BcWAZ5nz
	 aVf5XMM/swjsCDJrNW+ficWD4CXE5zc86YZ10bR24A5NFM53aQDxTmbKU8pizHftvTRjj
	 V9X+IUTFyyrWildnVO5DOUNNccNpgRhgNj9yaajGevt+EEi0aGu9TUtndT5KyFp1a2Gz9
	 FrlQS0fi/5BaUXrIGwEeTKkIKYkUzqQiDCHK40JQPB3yknVmyocDjgiRcr1IIIrU8H3zY
	 ytdhtPJHmsVwB2ZiMnRXpSB6RZ19evnZ1NJNAmCQ1I4VMsWpEvFiuOJOlqLKIGCZcmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ebn1wMD/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A7E606A680
	for <linux-next@vger.kernel.org>; Fri, 18 Dec 2026 13:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ebn1wMD/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5D71F000DB;
	Fri, 18 Dec 2026 13:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599914;
	bh=kVJ00vY18glny8j7PmTjfo0v90fLoOLr00cDaG68vTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ebn1wMD/JjBTDaXm87L4BPn0f5GmSp647U7hkzDT2NtVallJm5IHFNzpHFCkJLesq
	 I/KCBhtRP8PrKqqQVf4kzdNtme4gMzgui8T39FxNbH56jEr4IKPTnLOwdtLTYzR6AQ
	 CufzYDSg7O0q4ek2Hkx2ynYtNmc0NYFjvuCTtcS1/x7o2LSPZPJGZJ60NX+y81vtfF
	 kWOTTDmkT9pXv8/SYduvJTlvyOrujOVmltEbdZ5q9iixAxykrlUCwXppCSPhsC7EEe
	 RMbU89dqV9sjFkJVk+Px0J9z3QO1XUByJLD1WQAIQsRPKO93yBvUhudGbw+vWsEF+p
	 xo6R+Gm8llQfw==
Date: Fri, 18 Dec 2026 13:18:28 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	dri-devel@lists.freedesktop.org, linux-next@vger.kernel.org
Subject: Re: linux-next: switch to the unified DRM branch
Message-ID: <9eb17873-ecec-4bec-92ad-b8f3c06658a0@sirena.org.uk>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
 <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
 <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
 <DNI5287FQ23Q.QF99GAFBHUAH@kernel.org>
 <5f24890e-6667-4e9b-b544-3ef2c9348f7d@sirena.org.uk>
 <DNNE7BQSB1YS.3AG99MZP6B3W3@kernel.org>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="BdKDne3B1s73WT2+"
Content-Disposition: inline
In-Reply-To: <DNNE7BQSB1YS.3AG99MZP6B3W3@kernel.org>
X-Cookie: Alaska:


--BdKDne3B1s73WT2+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 18, 2026 at 12:22:22AM +0100, Danilo Krummrich wrote:

> Thanks, you can also remove drm-misc/for-linux-next, it is now covered by
> drm-tip/drm-for-linux-next.

Dropped from today, thanks.

--BdKDne3B1s73WT2+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslMqMACgkQJNaLcl1U
h9A5LQf7Bbl3WOOmv6zH9g9PUvbUQhl4+NchzATSwhRPbS8xTdAyCpF/+slQnlhv
ccnJX5YLhnjMsTbEWt1DM59K3WgvkC/LmXzDehhxl8MzYnOeTLdyPCz2Y5iHx4mf
g+TlaDeaKgMtaqh1Nygw2+ZCfhFRsmzYLyUvtrp8mReEPyB48YegFsk8s359kZZv
7j9cu43QHVrumsZLqGPGdWXF8p0kURuYZvFLs8iXPZTMc4E3i88emBcvCt8uVbUp
k5Vs/unrez0f2ePtl9wkVDCFRoFP7QzEn5pUvAIM7GBVuUCVWDF1I2I54q7tpfnd
Nw5OTx5CEIVNXJTjN1RXhoKb+eUHFA==
=FKc2
-----END PGP SIGNATURE-----

--BdKDne3B1s73WT2+--
