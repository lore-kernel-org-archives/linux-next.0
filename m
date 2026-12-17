Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530348;
	b=Cxlph5ITUKWhb7/JFYajh/mTCNeDlJm7cppiMcgmNcUIR8ERAki7x4PaKMVAlyfJ8h96
	 w+PE6YLpweECefWD/9msl+Fjl3C0Nla8mb94F8DVrK3yO/pzgRinyPCU0OceqvVUBQN+1
	 YmXwsK7lhx13RA7G0HaNabSL0cmFNYIFUoQ5yUPP/jOow123oysXXaLbyh2e7+wBSo74d
	 7Ly3jsJzk/np1xj1ha5Cplcuw0CxRuuJENCHXq02eSu10c5OgYT7QfJQtNZC3S3AxH/Q/
	 QOxlDK2oqtCYXBz2Hegq0K3HPhEiy3XJqSNbidg9XkOplmyXjfwODEr1hkRiXVYeXcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:Subject:From:To:
	 Cc:Reply-To:Date:Message-ID;
	bh=/kUYVj4iA8hC1DwugKBo7lEn6pF5K+5vNNDze2/CKoE=;
	b=yn90Vn2164hJdrZ3ULlrfSC6S9SqORLxp82RAsIDUnH6aSDk07OhKcsdMnV7ORC8qlXP
	 GPaG5cMqFii81b76N/OcLzWBgxJ7CdUthc0Y+8Du7CRwgVxJTKvLxNXbu2qPK6kFNE/7M
	 snYJYehuk/5gVEPmxi360szEy0GNl9r29o3L3Z0WpbQlTrdc343xoGVVkLUs0ngut979B
	 ZbqPwvS7NUxK1x8oieuJsJq45ryGXmH5qoqix+0XFSYnqh+3wOyV15HTYUtkcgI0tHv6d
	 641v7sRueCpdzcwXnqLKkWVilAM55gdO1aq4ZskfCE1OaK5skpq8nA/D2slU/PggsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=HhTgvBO+;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50773606A31D
	for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 17:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50773606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=HhTgvBO+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so1232807eec.1
        for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 09:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797530346; x=1798135146; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/kUYVj4iA8hC1DwugKBo7lEn6pF5K+5vNNDze2/CKoE=;
        b=HhTgvBO+HjSvTgSpa6kyfdduSH0EykPoADsN5mhKj8XmGUadl/PjFxcMr2pptuuRl2
         gMm745UcOwJCaRRlkb7rvEsSFC/QIPKb1GoCBs6XpjFDNty4PKbC1fquOg2NAApiYmcB
         NIOzlmf7WWLhy7wKUKZ+apNBTdtX8ogUqu7wpju4YfJlxbKHrRxxX0MK99oJdWf1bxp+
         e8RJmAu0UjFHurrHQiUi4O17QH8xxZAWV3Vhu1+pvAKF4Y03KJgy3OM34lGhDNb3V/Oo
         V0ejImXyEMH3qXN55FZy8/yNsVpndKR2L9lf7cGouiOn9RMnAvzPCCX6wYkXy7eYtmWP
         6jEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530346; x=1798135146;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kUYVj4iA8hC1DwugKBo7lEn6pF5K+5vNNDze2/CKoE=;
        b=C+qpmrK03m0cHSnlBnYvmhLxKPYtFjIkZrGzVD8qxRA31o8ukusjx7N1m75lunxNur
         Yi/L3oVPKJWYykfJr1Zb/p/bSOdLRMVPzjijW5XBWhK1abYNgG72xy1JthR4MKV8Llgg
         L7R7thXlUm6tDFwTx9uG9qizAwBGDeunfmp3Y82nVodbrHlYnPkXmjOk/ZIqmqubCYzB
         3vLppOz7MTHCOzEML/VKkjMSAxJDIqZEyPTYlpWnX2Q2kl04/dDcCIVBiUSBTJ0Z/yYG
         Uv9xOOjZeIahxXRhehvV9AXu+/jT4/ADFfvB72S5yqm2EnvrKF/UZADvRFNw9cZdqK4G
         4rTw==
X-Forwarded-Encrypted: i=1; AL+hErFx/2kbkkjMIxCJpM81Qkad6XBPb+SEfe40JcjJ933j6+ZxYYuQJ8ID4WyMxCNo12Myg0wS75ZJNCAz@vger.kernel.org
X-Gm-Message-State: AB4q+uFjaSrWELShgSciXCyasoX4tZ2wWh4RQCJ3cICaoCJqKyDLPh8r
	KF5y1211A+WTpkhvlad3QJJVsFoF53FMfXTNRgHqYdTOh9EGo4n6QVhfQUfxyvc05FbK5VKszFb
	4ceoDExo=
X-Gm-Gg: AZFdTZf+D1h2ykTmgNfv0Tsxzy0VyPr0H2Xf0EOCPfr5w7j27eIVQ9xEkNPBRVZ/dki
	uPYIEw+qjSQEI2rCEAArotlHOCNnnPJXJQ4guyhU+30cauLA0ZiKvpoQB/IfWjEU7VyiU2d1dwy
	7pdqCbFXCnRFl2Hk49g56u2hPJ/uj8v+CA+NTZd1SS0QBXnrpQtSbPOYPhL9C7M3q1O96miHSNJ
	irna/+d0M1SwhzgwQtgP9kkk0+NCWtCR/WzHggynPGizYzEkLVMNqepPEctGk0GBatWIAM7qEOe
	LpY4Rq27g2ZaJSswwLd4I1UAL0kPds861cp93wAMU6ViIF21bJ+r07E9U/jJMT8QOOTqZ/FZHaH
	G6RRC+EWiosG07T0NHoHszVHIEpM4eJCmMtdklrPIpefNQKdCmhxOz0x6yxefQbC4O4XJkoy00a
	HXPrCTmLe2BqE4UMCnsenKrNWpVeULh47B3D7BZ8j7UfODmg9guqp467/L6RfKVgPBDWVW/LN2q
	W/ATklJlhKpNxEHU3zoAHDGYXjuR2qLyUEm7Gs7rmTILp5S1OIlSzLbv565+tUIX3SBBzmfUgIT
	PeOevEbf/zch6Ldfs3DhR2t/or8NL5AwQGx2sMwVuG8=
X-Received: by 2002:a05:7300:1887:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38a725d1848mr3100407eec.17.1797530346239;
        Thu, 17 Dec 2026 09:59:06 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm11490618eec.16.2026.12.17.09.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:59:05 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: 
 =?utf-8?b?W1JFR1JFU1NJT05dIG5leHQvbWFzdGVyOiAoYnVpbGQp4oCYc3RydWN0IGJwZl9w?=
 =?utf-8?b?cm9nX2F1eOKAmSBoYXMgbm8gbWVtYmVyIG5hbWVkIOKAmGV4Y2VwdGlvbl9ib3Vu?=
 =?utf-8?b?ZGFyeeKAmSBpbiBhLi4u?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 17 Dec 2026 17:59:05 -0000
Message-ID: <179753034377.372741.3311689763717706038@kernelci.org>

Cc from: regression/next.yaml

New build issue found on next/master:

---
‘struct bpf_prog_aux’ has no member named ‘exception_boundary’ in arch/loongarch/net/bpf_jit.o (arch/loongarch/net/bpf_jit.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:153:49: error: ‘struct bpf_prog_aux’ has no member named ‘exception_boundary’
  153 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                 ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:153:82: error: ‘struct bpf_prog_aux’ has no member named ‘exception_cb’
  153 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                                                  ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c: In function ‘build_prologue’:
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:170:49: error: ‘struct bpf_prog_aux’ has no member named ‘exception_boundary’
  170 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                 ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:170:82: error: ‘struct bpf_prog_aux’ has no member named ‘exception_cb’
  170 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                                                  ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:193:22: error: ‘struct bpf_prog_aux’ has no member named ‘exception_cb’
  193 |         if (prog->aux->exception_cb) {
      |                      ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c: In function ‘__build_epilogue’:
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:292:49: error: ‘struct bpf_prog_aux’ has no member named ‘exception_boundary’
  292 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                 ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:292:82: error: ‘struct bpf_prog_aux’ has no member named ‘exception_cb’
  292 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                                                  ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c: At top level:
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:2821:6: warning: no previous prototype for ‘bpf_jit_supports_exceptions’ [-Wmissing-prototypes]
 2821 | bool bpf_jit_supports_exceptions(void)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179753034377.372741.3311689763717706038@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:bff77b646ce9c24fd3d57ac390d07432718c926e
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
- commit HEAD:  4ec6bc80cce1534fe02ad10f031a47952b7affa7
- tags: next-20261217

# Builds where the incident occurred:

## defconfig on (loongarch):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b241607503285801335535d

#regzbot introduced: 7689e5ba871e9f586cf016f475187f3a31f645bd..4ec6bc80cce1534fe02ad10f031a47952b7affa7
#regzbot link: https://d.kernelci.org/i/maestro:bff77b646ce9c24fd3d57ac390d07432718c926e

#kernelci issue maestro:bff77b646ce9c24fd3d57ac390d07432718c926e

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
