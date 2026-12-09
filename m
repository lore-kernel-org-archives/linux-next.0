Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827090;
	b=t9Qjx/E/8VuXPn1HaNnSmK+g8v+YWnZKbjHcQutP6rUGKlZ4/ne58YmuPZmB174lDU6X
	 QJTS9xuY//SPmXcgTyRKLrFJu2qbsfZ4+4WaTq6XnlCJee6c9nom2rYALZi/4wbnV/3ZU
	 zBCDe+Wa1CgD8el64LnMd5U3CFchefAQRsDAuY++56qX3RZmsfLTe3eGqavLPJdVqTT0v
	 fwQYR5TRC4b4R2vp6ANoAO2VHPXeayijD9O91WlNtkopo3HOnyP638V8mBNhC84Em2Qb/
	 KaDoue7zdPkD6isMhjq9cgiE2hx5wvvLEtdLvy8X9wqPcbC2OUcrncl3HSHv6WxxHFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827090;
	h=Received:DKIM-Signature:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:Content-Transfer-Encoding:Mime-Version:X-Mailer;
	bh=UvImmrmzpqOAtpxMf1vKav8WeNT4SrJSe5/iVOYbrqA=;
	b=cORK7f9fNkdYxm+5YjQd0rzCbadyRRLKWSRgPKp08KZo4ti/y/8yqkcZj7OKJCZDmI9I
	 6wxgOWyHriuvYGoiLDZ8VPHrcd3ZT1LT6AZmmYNznqbbVZv+ZoAZCcfStFQpcH4Qhlw3G
	 3b7pQUiDKPJlV7Db1A7cPsRRZPSn8VfatQrP1CE2ygaBe+3u/0wP20z1RfikTw2YEnRrZ
	 DVYQ/3Am9c2KYXNkJ8+3VrlSrajaVRDxeemajdTGF25zZ//xoTDTTL13fXDC9HBJspK7w
	 +8GW5ML9IwqOZZSO2UDYi1mSg6JkF+ibmIK5jvtHl9ZcZMyFqAL3pAKy+a5fyklSqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiwrBh08;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA31606A31D
	for <linux-next@vger.kernel.org>; Wed,  9 Dec 2026 14:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiwrBh08
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E4B1F00A11;
	Wed,  9 Dec 2026 14:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827090;
	bh=UvImmrmzpqOAtpxMf1vKav8WeNT4SrJSe5/iVOYbrqA=;
	h=Date:Subject:Cc:To:From;
	b=kiwrBh08a6wvFjlZp3yKt3B+fSQEa9LrXspJ4Rwv4LH43uNGsNG3UOfhOCCw3kxzx
	 VMw0gFv1RxYMwwNdPZ0XjAdrTtjhs4OtNf+UX9aSwsLD5Ace8ozCIdbV8UT+kM97Oq
	 ruXYBU++tUVJYybo2M4DcBvCN3ljFmTZJsx1nE021iFpL7X5P9kwhf1ivKi0flWnG0
	 hEon6c622eiAbHYHRXQuVkcy9aMo2ASJsj6ymilnYs6KYR8FaS2ghV7rPCWz9Ulz7n
	 fBVjycLpn3EWs8bxXXLEQoAE3Tm7rhL0mvo/jdY+ZESh4AGxESvhCA//31YvAo7LBx
	 OWrDQrEfURv/g==
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 15:38:06 +0100
Message-Id: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
Subject: linux-next: switch to the unified DRM branch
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
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3

Hi Mark,

The unified DRM branch discussed in [1] is now in place, with drm-rust as t=
he
first tree fully covered by it.

The branch contains drm-fixes, drm-next, the -fixes and -next-fixes branche=
s of
drm-misc, drm-rust, drm-intel, drm-xe and drm-amdgpu, and
drm-rust/for-linux-next. Conflicts between these inputs are resolved on our
side.

Eventually, it will also cover the other trees' for-linux-next branches, wi=
th
each tree retaining its own cutoff for the upcoming merge window, as descri=
bed
in [1]. For now, please keep their existing inputs. Their maintainers can a=
sk to
remove their separate -next/for-linux-next inputs once they are covered by =
the
unified branch.

You may continue to see some of the same conflicts you have been seeing so =
far
until the other trees have switched and their separate development inputs h=
ave
been removed. Merging the unified branch before the remaining DRM developme=
nt
branches should minimize conflicts in the meantime.

Could you please remove drm-rust/for-linux-next and drm/drm-next from linux=
-next
and add drm-for-linux-next from the drm-tip repository [2] instead?

Please wait for an ACK from the corresponding DRM maintainers.

Please keep drm/drm-fixes and drm-rust/for-linux-next-fixes for pending-fix=
es.
If you prefer, we can also provide a drm-tip/drm-for-linux-next-fixes branc=
h
analogous to drm-tip/drm-for-linux-next, but containing only fixes for the
current release.

Thanks,
Danilo

[1] https://lore.kernel.org/dri-devel/DMW50R7OLMBC.2937FMZK59SIH@kernel.org=
/
[2] https://gitlab.freedesktop.org/drm/tip.git
