Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042649;
	b=ZyKg1BpTUymB7ITftqWleChzYrQjh+KO/myLKwAtcybzu/zb2DDN1oBjVRldQA2Gy/Pk
	 UJbE5BofMh1YQ6gbAxpLriqVev8aLOzRA0nRCwdKRZSaSmSs9Jq1Kcs3hlvc+EVn1+WVP
	 RwK90Ym4fXVN95+qBfS/ZslwuXiCUF8M7gZ/CjqkG7OLzAR6zD44WeoYgeIDRBadpn3gr
	 ochIy9ZblLd1mjKvz8aWb+S383U2vL8WVt9usrLS3Vz0quDQITak4qsLVJLx3xxBRHX0s
	 GDQMV4rWojsWpOLSASOU+PUUHENbn2ZgBT3QjhD2+iB+FWjsiQfutqIaXrZb0TgLjpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=Dl0CWj/238BFiabX4YXxervnXHeBIO88uV5t9suQDZ8=;
	b=n/4e3QcwrYzQzlJXww0owiuAthbCZL7BFXPZ6w6wYHafuZmEqbSv4GIn+2QeB1n2dSaO
	 MZ+yOevGdOkMAl4ahs870M1BgW+5FGOMVlDM2+v8tsj2ntMJkVhcMkPq7ZHDQDaXYe6Rs
	 rdPO4ymeI0W65QWgFWA7WbHHI8jeJXPE4cGwRGYPWKbejaAXVpLVneMy4cj5aFj0OUqHE
	 Vs0cIWpm6NWyEhSKmIn7knsilyO6BTTotWtQuuJ3Lgxzp8sjNFoYMuZCkJIDxG0v7ZpM7
	 31kLlurO2XpQ3u8oHrQfAengd9a6hZ6fBFlkPxp8Nk7vVfFPXqk4irl9MyNXfib1XKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=KTrzBG+0;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD04A606A31A
	for <linux-next@vger.kernel.org>; Sat, 12 Dec 2026 02:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD04A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=KTrzBG+0
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so2589933c88.1
        for <linux-next@vger.kernel.org>; Fri, 11 Dec 2026 18:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797042648; x=1797647448; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dl0CWj/238BFiabX4YXxervnXHeBIO88uV5t9suQDZ8=;
        b=KTrzBG+0G6e0laeAjPJFkviCqKTO72gq8B0VQiZh6pUlH3sVc26UZgt+CiG/9Qjwd/
         86lHKdhw6jQvpMtmTuHVDYZEdGwRyb73jG30C/uk65RXGEn2OcqkRw+cYqKoTUEzL/4k
         far+LnW3YupKbcFDeTmvQFIi+KhPTSMtM3ifRH5qy93WIITabwCu/uQ7H70k/b0f6LJ4
         8LwugGOgQpXZPUdO0tgqc+5tVaQAFier7TgiPP8ldGuepWwK2FhDkG1oCFfx3AVC1KYu
         XRlf0JHYoz+f6Kfx3kDe+FowNhkU4+veDpy6itSBFaXLpqcLxIbG6Nqb977uxYrcFj0D
         5e9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042648; x=1797647448;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dl0CWj/238BFiabX4YXxervnXHeBIO88uV5t9suQDZ8=;
        b=ZQHyL16W8Is5ojnoCCMM7go35r+IzOOZUTRBBbS+fx78X2d4J+9VjWtHC3h9Wnx181
         5RwxwuGQFb1dA4bw1oMEofRgEhuCYrx8Y2s4M4tAwrdQPSqs3mOHtM1LFSM8Bjp1WQ/h
         uulWEChIUqqS2Lt4NLkCVveeSun6olYWTIOsj4iUqIKdwZ+kw4+/HDTO6htGrezd2hsx
         0t5RBWf6K7hU04Ju5f/DOknyRn+kR7AE/5krBcJoUxwKZu3H0DS7ymq/CWmBFq7UWKg1
         AoEasVwt57AjwDPtVQwzdaoF2HhlNkvBvJUgf0CukYm3couYkxCPbHG6IfiNx8mGEMSA
         uyHQ==
X-Gm-Message-State: AB4q+uFl2Lw/E7k5M2BNM8lTujdGw1HFLah78WTZPn6ep591gjk2yPK7
	Za0ziHtb1Uu14q52W/CcvLVQucZI84q2/5QGBo9Sv1Ivyxe/Bezhdt1O8m3b+h8KIYU=
X-Gm-Gg: AZFdTZd0HhNLZyJWhj/IYTl6Iv7C5i0jqzH6mxUCUP04TwA5bgyE7oDOtHuD4z34G0I
	g2WK0El2p30s4JOacOornvlm2qJfK759XPqr5bxjIrFYIgXU+1Lv9E0Jr5driOPCAdYLR1/Vxw5
	YrhW9eo8dbXIH4nFXlnxRWoGAnZ2kelfUPNlduSXJXDJ2OZ2wTdo0qdwKsHTx8HAEsmaBFj1LMx
	+nOtA217b6lhdap0MZtUvPHf+C+Q8VE51GyvskO57WnCNE4ksQVxW1eqe9vTJkrbLgsUSCm1GXQ
	01DGH2XZbIxlJV1V6zWePcCOF04bMHKfJLtkB7K/UNS543xBp6itWaz6Fl7gP04w68JHpv2qlUL
	exvZBljUg8dDKV0ZHocGxz0CXdHOebbpnReThpa2Y021YCiQ0WPL6lQ6GT/L54df7E95OD9fewt
	gi8VWTq1JXzIOoDvun6pR0O4E2157QXCHK2PzMnTjfrI+jHGKu0tUkl3N0s9CgJO2ogXUXj7okC
	KK+BL7TDbXLbi7kOT1IgVTqZUmM2q0UFnKc88cM4OWBgA+EBZug5dHyIfV1qnKkiKNwl6uEXOaW
	7kZkWZF63qUQuPrsfWpBTg==
X-Received: by 2002:a05:7300:6417:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-389f636f821mr522552eec.19.1797042647574;
        Fri, 11 Dec 2026 18:30:47 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm3365489eec.18.2026.12.11.18.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:30:46 -0800 (PST)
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
Subject: [STATUS] next/master - b9e6e52465c9671bf006314041a9f8fd5277f9b1
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Sat, 12 Dec 2026 02:30:46 -0000
Message-ID: <179704264658.68167.518039477715000774@9d4d863af3b0>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/b9e6e52465c9671bf006314041a9f8fd5277f9b1/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: b9e6e52465c9671bf006314041a9f8fd5277f9b1
origin: maestro
test start time: 2026-12-11 16:39:12.273000+00:00

Builds:	   72 ✅    2 ❌    0 ⚠️
Boots: 	  203 ✅   18 ❌    0 ⚠️
Tests: 	39385 ✅ 1818 ❌ 5674 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5ce01849c4b872fea32e
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5ec71849c4b872fed843
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: acer-cp514-2h-1130g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5ce21849c4b872fea334
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5e021849c4b872feab4b
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: acer-cp514-2h-1160g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5ce31849c4b872fea337
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5da41849c4b872feaa84
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: acer-cp514-3wh-r0qs-guybrush
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5ce71849c4b872fea340
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5e3f1849c4b872feb00c
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: acer-R721T-grunt
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5ce61849c4b872fea33d
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5f6d1849c4b872fef172
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: asus-CM1400CXA-dalboz
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5ce91849c4b872fea343
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5e111849c4b872feab5b
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5cea1849c4b872fea346
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5df21849c4b872feab0f
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: hp-x360-14a-cb0001xx-zork
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5ceb1849c4b872fea349
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5e5d1849c4b872feb4e7
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1c41881849c4b872fcedbc
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b1c492a1849c4b872fd7bd7
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: lenovo-TPad-C13-Yoga-zork
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5cec1849c4b872fea34c
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5e4b1849c4b872feb094
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1c41c31849c4b872fcf003
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: sun50i-a64-pine64-plus
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b1c6d531849c4b872ff8985
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: sun50i-h5-libretech-all-h3-cc
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa
      last run: https://d.kernelci.org/test/maestro:6b1c67831849c4b872ff6d47
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b1c80791849c4b87200e3e4
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: mt8183-kukui-jacuzzi-juniper-sku16
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5d621849c4b872fea7f9
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5ed21849c4b872fedc03
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5d611849c4b872fea7f6
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5ea11849c4b872fed298
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: acer-chromebox-cxi5-brask
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1c5ce11849c4b872fea331
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1c5e491849c4b872feb089
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b1c5d081849c4b872fea3bd
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kernelci_sleep
      last run: https://d.kernelci.org/test/maestro:6b1c5d441849c4b872fea764
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b1c417c1849c4b872fcece2
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-04
      last run: https://d.kernelci.org/test/maestro:6b1c601a1849c4b872fefb9e
      history:  > ❌  > ❌  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.dmabuf-heaps
      last run: https://d.kernelci.org/test/maestro:6b1c5cff1849c4b872fea39c
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b1c5ecb1849c4b872fed849
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b1c5d121849c4b872fea3e1
      history:  > ✅  > ❌  > ❌  > ✅  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b1c43fa1849c4b872fd0eaf
      history:  > ✅  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b1c43fa1849c4b872fd0ead
      history:  > ✅  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0_wifi_0
      last run: https://d.kernelci.org/test/maestro:6b1c43fa1849c4b872fd0eac
      history:  > ✅  > ❌  > ❌  > ❌  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1c417f1849c4b872fceceb
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b1c79881849c4b872005ff5
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b1c45491849c4b872fd1e65
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b1c45491849c4b872fd1e3e
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1c44641849c4b872fd1207
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b1c41481849c4b872fcea38
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b1c41b21849c4b872fcefac
      history:  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1c41c11849c4b872fceffd
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b1c44c81849c4b872fd188d
      history:  > ✅  > ✅  > ✅  > ✅  > ⚠️  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1c41801849c4b872fcecee
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b1c52581849c4b872fdfa68
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.breakpoints
      last run: https://d.kernelci.org/test/maestro:6b1c410c1849c4b872fce5b2
      history:  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1c41381849c4b872fce9e8
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b1c41b61849c4b872fcefb8
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b1c5b231849c4b872fe9606
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            



This branch has 1 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
