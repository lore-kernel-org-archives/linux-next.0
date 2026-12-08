Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749147;
	b=Ao+GvckcwLhei5SXhR6yWX0gdM7nw7i+LW6D4KVk1UVKRXlVy5aU2SDhB1rwg4CHZTEv
	 ndKhlHm+8L1qtufWWbQAeF8cZj6w/uPoaKEe0XRHlMqzO76+/zPJrSAr/Q9Iqx+c9WNue
	 WDqgjkHyNofVOBBXzfT7ZPRfIIEmF64/gsRRFG9VDWzxwjZ9JNstyo96c7+TIDcinWcvE
	 HMWqBuKBZRA+RZvn1mc+XfBgx/Scy31CqbIpk1LFWXfkj13yGDE8kVhuPTHTV3Ru3HuB4
	 6t3wZCdO1oX9J9dq0sCKjK1jUem1sO5XQxfbVIfuweg2FuZInyUOn3ORneCIufD4dVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:Subject:From:To:
	 Cc:Reply-To:Date:Message-ID;
	bh=dS8GrqqfZbFnh8CzrRmSnMVWebVSXbm0muSyYm5+EBk=;
	b=cb/TjAzF5ZAcpvQBX9kdY/oTyyf2g1EIsu+9TSbYD206canrWifSAYp8sY/9T6CaOyMF
	 ghe/6TvrvXiuNuPjMPl62+lxQFrFaKjk+B9F3Fr9tYlUAY4HPWmpxu4YkBoE5sSczztp0
	 w+tojAcuO7f77HIRC3aqB5PkGfObxq/lscF+iAb84PBagnoK+zv2VMH1rw7WpTzCQ/iMS
	 UvmOOOtpMR3dSTmu9+r2OaYccxz4btE577tfpjvD0T4cIvZBGSQhVMkXJO0a3SBGPdHlz
	 0fpovC595o0XRXY9lUJwh6FDMcpyedns+qlbVELU9YyiC+GMzO7X23ihf0uRGaGr9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Fr23Fg7t;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395E4606A334
	for <linux-next@vger.kernel.org>; Tue,  8 Dec 2026 16:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Fr23Fg7t
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so5702800c88.0
        for <linux-next@vger.kernel.org>; Tue, 08 Dec 2026 08:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796749146; x=1797353946; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dS8GrqqfZbFnh8CzrRmSnMVWebVSXbm0muSyYm5+EBk=;
        b=Fr23Fg7tUTZ6IqIVYNIXONIBKkBSn3lAYU4hejQVoMw2vbqxauEXN1XshJcPWPh2wk
         D2gmRCjrXYreI3p4XsKLSbYPM9EmH2S11U7Cv2Cnj4P2xpqao5nlY3PWEi2A+1ohAOaj
         qoMBU7zP6Eo0E0j/gxTmdeGz5Bvral8BWe1DWArJtaBtXTmvilTf0gWWdVULKiPjCNLI
         YzKv5yRKHiY9Ikz4hgBNFjaVn3LxqabKkMN+pl/YoAFXwokXIHjzI1azcQ6Nhb5HyhMz
         rXAAQ6GMZPhllBDzCGJ2onGrTvJXvRuToHRVt6KGsFCBPVqapYsx5zjN9bUKPDbH5tnF
         JZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749146; x=1797353946;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dS8GrqqfZbFnh8CzrRmSnMVWebVSXbm0muSyYm5+EBk=;
        b=Ws0Q3OduDU7Vwzehgj5ne6zCbgqgbyngowO7ahvL1MyHwoM6/uzLo0vF0xEhJZF5eP
         4uvVYXpZh7/hZlcK6DdqmW717yDqnyBPcwS/2j3k/uubST31sn9K8HhxUAJLFMUdesN1
         dgYydVhHvUzSl6AJoKS+cyAGCns8W1IPPh9MI99+CecsS9x7ljg0WJqwEpj6pCLgckVQ
         2nPcrqXzN5qyKma/j4jhFyjPU22xwvqcZYdN/QMZujeZNnHl3TdMdThuUpvyBbKaI0f7
         yoBzvC3ahjfotSX0xS3EBDHtJAxy63qUsXNkT6DWfl7C9rFMI7T/qo9tYmH62schHS7o
         ZfYw==
X-Forwarded-Encrypted: i=1; AL+hErEAjqWjZyZa1zCtrr1lZghXcZzG0bdaZsiGJG/CRa4vvekqiOXs18/phbPNLSWtBaLwxogJYXBbEt3D@vger.kernel.org
X-Gm-Message-State: APuU4Z+xwVbAPZ9tqv8xvXbO2uoTsyKWQyaEs3KWwqoGXOsKtEWyh9ht
	a018XJFGX+GvF0K4vk30/ROCSkdRyodGLmarvWvcmnjZ3bBEsJuEv1vc0MMNksqTr+w=
X-Gm-Gg: AZFdTZc3tRNDmFtYyNBjZx0GRndIL4Xg7mFMIMJ6auAWZ/a/QF/BsZ6r+FNBDb+tluT
	CBXiD56T9+eKZzJrwG2Vo/YIHoQ7t8DtaKraSUW/Gs2uCq2+eguGklmrj6YGEgqtNCvmzejsrT2
	YfToSB1UZl1u98nqgw9k+p5A81BkYM9oh5QPVQ0QbJqN1y2RA9ghnuP6r3rxsIrMJv2Tshda70y
	ihHkkC1aV7oycBeWxs06ZOVNFuRzTCPZQB/BdnHLuXa0SGyHrr5QQwPV/xCLtQf4Kh2Hs2jrg6k
	ibTgsiuNKBqS2qlAxvU5jymaVLglwgi+jrQeuof4Z7bEyOyiITxRr84xb9ReAR8AOjF2CF37LzZ
	Rm1t6CUraOI8OL8WIU6OcLyoix5q9/NXcFw9aDeScv95o2zcinFuQRMpeQg4FSZbXhU7gwCKgQQ
	uh9+b7O2oC9OMfR/pZ2ZYJAenG/nuwiykezY2mKwe+Vq5BtF/cfw12V0AwezUu9dI7quiZTu/gE
	SDE22lDZTSLZ8rHSIlA7cvYwCkPfmZZllZFQV68mynF7K1y4eZ1+xxXouPQZCugzhJMv6LeiJo8
	ASvrEopLPnguJOcbbXzukg==
X-Received: by 2002:a05:701b:204a:10b0:1b2:3497:5998 with SMTP id a92af1059eb24-1b5d7239187mr14544972c88.36.1796749146173;
        Tue, 08 Dec 2026 08:59:06 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm45581913c88.7.2026.12.08.08.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:05 -0800 (PST)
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
Subject: [REGRESSION] next/master: (build)call to undeclared function
 'pci_bus_assign_resources'; ISO C99 and...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Tue, 08 Dec 2026 16:59:05 -0000
Message-ID: <179674914399.807319.7897220021848678242@kernelci.org>

Cc from: regression/next.yaml

New build issue found on next/master:

---
call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration] in arch/arm/mach-orion5x/pci.o (arch/arm/mach-orion5x/pci.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/arch/arm/mach-orion5x/pci.c:1016:4: error: call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1016 |                         pci_bus_assign_resources(bus);
      |                         ^
1 error generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179674914399.807319.7897220021848678242@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:17cacf360c2264946d1e7dc66e7d241b4ef4ee11
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
- commit HEAD:  9506959bd8b31926e29de94eb4edadf4ff2b1653
- tags: next-20261208

# Builds where the incident occurred:

## multi_v5_defconfig on (arm):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b182cd51849c4b872cf14d1

#regzbot introduced: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf..9506959bd8b31926e29de94eb4edadf4ff2b1653
#regzbot link: https://d.kernelci.org/i/maestro:17cacf360c2264946d1e7dc66e7d241b4ef4ee11

#kernelci issue maestro:17cacf360c2264946d1e7dc66e7d241b4ef4ee11

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
