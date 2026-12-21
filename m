Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883146;
	b=E+kvmH3v/KbGgEUCaiMqsL48DnGl/aUiqHaO/rJb46f5yI/Vx86D/qLMwtSyg9i8W6lb
	 Vm7qMdoLKRmLefncGMUmwHJACgLzTjaEdYcB1VLit8DIeu+zyQQJCGqPOCOuqcJQdN4Bc
	 OHa0wstSEf8bacPDhPE2GpR+ba/4p5guM76o4hlOU6CQImWZn0kEFw0pqMNNzNtWGCLby
	 5zshpjQC8uVhYD130eL2oReaJacttxZ3yMWQP2KcgtEpZ1Juj4eEcKPwfHzZ5dM652aq2
	 vV0fM4Jlw9/5OsPcE2Adx+/NGPOhiuXO3dj2frhwP4iYwSuPo8XjzexyTy6ShMsQWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:Subject:From:To:
	 Cc:Reply-To:Date:Message-ID;
	bh=EPhMF78tubUbq0m8UfZsGORVW4+m+YGnRC1AGe5rK0Y=;
	b=tIc3w5U2Ca27cv1fWuWDQ+nOE+RhaeJSE/cx9TcPcEJIrE231YrfjSG+KQGi9337f4u3
	 P5WAyR51fBBP/97Lw/jO0nq9zjTarIjgbQB6fDCGH74FVspt/0dvUQmg2TtWAKwxMKcqi
	 ns6BEQLe2QcX4BTzdJyQ+Saj77swL4kgcExaqcw1H7v+qk3/jrAXZFCj97eI61sk4al8G
	 F84pvEK//2eKsw2TYvKz4BBLZG1UypBtYZtHXTj52Zt/AIdVZ9ho4U/hq4a58D5KjACZw
	 8lx4GKasxtJFROENAk4mKF0uHFx8F58QAp39GYFJa34s7cnJ/viCjAxXEkG9mQgs6RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=cV2xSLa0;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6E4606A31A
	for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 19:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=cV2xSLa0
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so241081eec.1
        for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 11:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797883145; x=1798487945; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EPhMF78tubUbq0m8UfZsGORVW4+m+YGnRC1AGe5rK0Y=;
        b=cV2xSLa0fp9FpGKyouizA0gZNxag4QVBIvDGnX1YALWjU87/e25OYzJ0JlJ0unnP41
         +076ToYf3mW/QmziZH9r0f4wiNVtTbI9eoNuxE0GwEIE4YdupKVnw8REZd3/O5PXtQJm
         q5MYOv0+/6ahXkG/dexoSVmAviTcY/Be8OPza9OFb5ZJi/AqwXZwGxfx3Um0BwR/IVNo
         9t8CS+ApQ5Ihrwo3HNYj0+pn1ZgoptisQ0ylvDvx0hXJkI1WVkh++6zjXqLnd6g9oBFb
         oDvFrHOd+cOVcLyZyUvG4YbGDALBYFT6AsWy9F060lYI+EOS11ivYRKNB6cmtXfbIGCJ
         kSOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883145; x=1798487945;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPhMF78tubUbq0m8UfZsGORVW4+m+YGnRC1AGe5rK0Y=;
        b=k3Kjf+7XtHAdNj7Q0wBvcuWHDO9qXFiJi/PQo8dxuHPrcPm3JvBCs1NXBpLJGIYYGC
         n4jWK6RcNOCpDig9K/WZhXFHGRPbTbb4KxYY10Z8y39MwXq5KJg1Ix0pYuve7Pxs0EME
         Y4Qr7N5fN8icRrGzzAV9kY8SC+JF6zf5bFg14Y96N9VDzrx/8HDn/EjtZymbCne0K1uE
         8E37BlUmnYveZ1o6ilXU8/NhcL4dJM4yln+WJ4mcghsOvwMAt61/2qM5k1yW2rR6jwd6
         lUc/ysSevDFVglGjVXWEoBfQvFD5bR1ixlY3S4Ow7p3OyRYiH2n6Cr4oBAI3OM3uAcui
         sM/Q==
X-Forwarded-Encrypted: i=1; AL+hErH6jyGdkVHjoPrhu/hQrczRJr2di/ZjILrTuUtVVTcxTBoP9JlbFXtlotEQBJYysBfpbqOJtTo2zfJQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGJIpC05kyuvjXJETycMAxjDTRzaYKoekQt3RQjvHn+n0QQ7h8H
	9N2XIIg5dZ7NJLxahSp0z7RW0TYvUESfjN2c7AKQGcS38Nw+E+8aLOiDnFPvi7y3Gns=
X-Gm-Gg: AZFdTZeF8xIpXTmFpaf1OuZvrERyu4XV58BORbqchFcBQjM7nv0N/ZkneBK3JQzzss0
	bCMCtGyIf6nxaJ0ph6id39dEisv3LHhLPce8yH9J0TaMDuu+Qrx+9EHMjlWZWGeVkK7w7VTDr+j
	4ntcN1SCENecv3kvbypC6oG7pyiXE0slrOlMMAU+07ypjoiZZ6SNQry7Kzp/cQuwZ+N3PjSxS8R
	RKJn18cxpf3EMve1fFECescOX/PpfKCkOWp3HeZOh9hkpChEST54KcL6Llz4NxzRrBIQs5krHWw
	Lc3FzBj3iALzQkOYI2km4JE7PEPXFIY2SHrLCA0t7avKKUj1fxmsq2QwMrTKbiQqEYZN2R4HGJ0
	7HfDqezhwYXaxvbjkL5QU7d9XZVBGWLLr+K6HK/mBZfLw9eiLecgDyizzFtGAO4yAbe+vC94hDx
	1DHSAU1Q1oPb2tNw6wdg2RiaQh+zQiOddvoYvngQfJIf3k2NKSsyYh/BOMTXo0UKQrJScL11Bxw
	IdUb109LltfCQUDSk4uWe12BUNYaLn8daI8azrUPDEOiRshL1OT3NFlcZfR4ziQ+RBFYWMfK272
	ns4Gn3kCinX72qKX/hs+Qaab0fI7M6qDlhOLtnqT/Lk=
X-Received: by 2002:a05:7301:2f8a:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38a9a019824mr12775509eec.5.1797883144811;
        Mon, 21 Dec 2026 11:59:04 -0800 (PST)
Received: from d6824bba8b18 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm26478042eec.28.2026.12.21.11.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:59:04 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] next/master: (build)mutex 'data->mac_access_lock' is not
 held on
 every path through her...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Mon, 21 Dec 2026 19:59:04 -0000
Message-ID: <179788314369.2005.2010655934655676738@kernelci.org>

Cc from: regression/next.yaml

New build issue found on next/master:

---
mutex 'data->mac_access_lock' is not held on every path through here [-Werror,-Wthread-safety-analysis] in drivers/bluetooth/btintel_pcie.o (drivers/bluetooth/btintel_pcie.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/drivers/bluetooth/btintel_pcie.c:1202:12: error: mutex 'data->mac_access_lock' is not held on every path through here [-Werror,-Wthread-safety-analysis]
 1202 |                 for (i = 0; i < config_set->num_pairs; i++) {
      |                          ^
/tmp/kci/linux/drivers/bluetooth/btintel_pcie.c:1187:4: note: mutex acquired here
 1187 |                         mutex_lock(&data->mac_access_lock);
      |                         ^
/tmp/kci/linux/include/linux/mutex.h:193:26: note: expanded from macro 'mutex_lock'
  193 | #define mutex_lock(lock) mutex_lock_nested(lock, 0)
      |                          ^
/tmp/kci/linux/drivers/bluetooth/btintel_pcie.c:1260:4: error: releasing mutex 'data->mac_access_lock' that was not held [-Werror,-Wthread-safety-analysis]
 1260 |                         mutex_unlock(&data->mac_access_lock);
      |                         ^
2 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179788314369.2005.2010655934655676738@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:81b1c37a210f0eec7aa34c3dce32b74bbb913e6f
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
- commit HEAD:  742bc5bf1c12d4ca86de3d45fc3347781332dd54
- tags: next-20261221

# Builds where the incident occurred:

## defconfig+allmodconfig on (arm64):
- compiler: clang-23
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b295fe5c296ef0aaa8b4e56

## defconfig+allmodconfig+CONFIG_FRAME_WARN=2048 on (arm):
- compiler: clang-23
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b295fe1c296ef0aaa8b4e40

#kernelci issue maestro:81b1c37a210f0eec7aa34c3dce32b74bbb913e6f

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
