Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783423;
	b=c8iIKUjxOWigJKsmCrmBXNqae4CJ2KXAa8XihmX1N7znHBNtcTibPVu5/SQLc7nd9Dn6
	 bXxiLiyyVEAWPBmKoRl6gcW6UbdOluxEJvl7WWkbN2cU0jCrEj9ksuG4+a4kCDoBOTzG3
	 gL5Rfn5/xlc6y6NGJviGSTppsV5iEvSpo/RWg4Lc36onOhbPJhz2W/YqLjKNTHlixJ4zY
	 ZJrBIiHEgvNlQfEmkSZvo8e7WTXpUBoqaZCpVTi0YJNaNiR+eSfgQmTU+C2Q3OJu5Rwc8
	 wNW04ZvbjKQFvTQH27FYyvItQXnyvbRTZ6QT1mEy/dySqN4L9p7/1hkViqeAy9X/3AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=8w7RRuW2DEz7OY0KZ8rZn90DupYk2xM15uGLIvTeuXg=;
	b=jIK1J5oo81UgjeOaE6+9yoonuqMg9RsOItAcXy4xEKCFOMdRj4JFic+7FLV0doTcQWIJ
	 AljUM+1ojwE2xM8XzeQBMezzV9lqjq3+R94vc5tM3fcx6YBgj8/mN2zBV265/3ftBNJQ6
	 1uwx3PZcEo4q3FNW3Eb2CeEKolQFS142YPe9utauWoAigZz8RRZDzXH5SAhmX7eBX+fhX
	 McYGwp0HsPGZazwOYFOTNf+1zs1KEPkMBpy5I/6+dsyav3rp8d1OkK8XM8kutytNO+tH6
	 z9B4wNnQ4fDD0XHg//HfCiD5RD9M7E8GlNZyM42PVOUgCw00oNTjfHf+kzvsIpi27aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=fedV0Rok;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBC9606A31D
	for <linux-next@vger.kernel.org>; Wed,  9 Dec 2026 02:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=fedV0Rok
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf1681so225698c88.1
        for <linux-next@vger.kernel.org>; Tue, 08 Dec 2026 18:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796783421; x=1797388221; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8w7RRuW2DEz7OY0KZ8rZn90DupYk2xM15uGLIvTeuXg=;
        b=fedV0RokYSh9TLUHpXYl9xLWJhP3UIYyZFk1fHjZduosWSWhVsfWUmuCKAofjmIPkp
         7S76xtSkxOqvzMqBz6G1JwZaQtWUsfO9NMogMA2GyJYWosZBpyZCJDQg4R0b1CU8rUtS
         UKD/C5fJTUkmBRW1zTiL7QHwSjIZNuc+FuEi0uFaMves0bVJwngVFV+ee5NNUIh1nJBQ
         peOy7LI14b8bLyqNo3t43bRkxJbdaPQL577Qf0Q8RN2dHFJSyDWfXjhtncFcJgedRd06
         Ae/kYnM45WLje9STTLnrQCriEdmCDWF+6UegNZxfgGU9Sx6dXnCQL32tbbi8PYlyPKs2
         eVvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783421; x=1797388221;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8w7RRuW2DEz7OY0KZ8rZn90DupYk2xM15uGLIvTeuXg=;
        b=sP/oyf69ts7ZzvSzNbkhLeyrfOyCTmbjy4+VkfoKEcaj10CSg6ha2NcfGZB5saagNv
         Kq8Zlb1OLW2tb2tn1K+2cYMsOCUpz1myHRP0ZSlMl8NKWxlf6Osq/hon7836lWblEqev
         kC2GoF9+GUZzjDbCtAiQI4xg+9OFTwkqchPCQLCzuQfQu96v1+xm8E3H+ZjLdUW1LXmr
         /Y8ysr0+5l0546cG07gboG11zcKcCjvQGw3UZPPjZbD/tQ69cInFDAWjrtJhB1IpBmgE
         Ntj73sNhUOEkHJH8kWL/MUYtAQ9odoTJijFLxBzUTBCE4G4ekfVWxal0xOu36t9WV1Vw
         2Cuw==
X-Gm-Message-State: APuU4Z8JFHASSUVdXxKHCkIJqUIkLGMMYDC2aB3ANsgDTL9izeJovzcK
	PnTAIOrlJskuF1cZ90Ji0dL7dvsbRQRh3kg3MXL8Ci9DeyT/urfcmb+7UacT0CTViOgTtSI/NP7
	P1Sxd
X-Gm-Gg: AZFdTZdnjsCRZcfp6ssAeJpCbgkEyGs6sEMuW534ImtbQ/DoqLSm1cEch2SrHoiwTvr
	F1rQszz6H3p6yIRMT8FjIhGIs1eKsg0Q2DKnoFYjs2tYw9acDK7MC7xhIwk4rxW/uJcDER8Aroj
	KzTW9Hff4RoxrIxjfqmpMyJeiueOGb3WiiotyonWxG8D8+Iu+GWoFn5euQux/9tO1uhpq1xEKMy
	uFTyHV93WGL2Eg1ma69mlq2AbSTY1Y7Q9QoWkxR1KUNomXCNq3Cu6Dy1Z2pITUBaNu6GbsoV1da
	n5Zrrp2ZcOgHKI3UdZpa96q+Muh0TTYyzUJahKxxYsAEMq9phbEiE9QGKWXYnOmAg67IaC1Gqk5
	4IVLU5ZuNp+UDBqQfnrV7hWMXezLFKAq0Ssbioa7dyqZDNlPhlO3VF9j7T8OnkXGdpo6z1xrrx1
	a+95pkwcRCaaVZ0+qCVaLA7eZB39iACJO9kKgjvVXkwEQgVZCIrARXh9FMZwX5F24GvmjVbvuDB
	izh0+57T2aqNnUbCrKJGjfHQfcrhtzL9oDg4xwfE3HPqLWRNakNEwABT3Cza6MDE7ukwMtVf8Wu
	K8fCvByr8eqF3HcGze9w/Ts=
X-Received: by 2002:a05:7022:ed07:b0:1a9:cad6:5b58 with SMTP id a92af1059eb24-1b5fe88cc4fmr988446c88.39.1796783421026;
        Tue, 08 Dec 2026 18:30:21 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm2787349c88.6.2026.12.08.18.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:30:20 -0800 (PST)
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
Subject: [STATUS] next/master - 9506959bd8b31926e29de94eb4edadf4ff2b1653
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 09 Dec 2026 02:30:20 -0000
Message-ID: <179678342001.829025.7618002095195228179@52d83ede7c60>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/9506959bd8b31926e29de94eb4edadf4ff2b1653/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 9506959bd8b31926e29de94eb4edadf4ff2b1653
origin: maestro
test start time: 2026-12-08 16:09:49.905000+00:00

Builds:	   72 ✅    2 ❌    0 ⚠️
Boots: 	  187 ✅   18 ❌    0 ⚠️
Tests: 	28788 ✅ 1954 ❌ 5941 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1836051849c4b872cf75f0
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1836e81849c4b872cf7e62
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: acer-cp514-2h-1130g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1836071849c4b872cf75f6
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b18373b1849c4b872cf87d6
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: acer-cp514-2h-1160g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1836091849c4b872cf75f9
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1837431849c4b872cf88fe
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: acer-cp514-3wh-r0qs-guybrush
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b18360d1849c4b872cf7605
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1836ed1849c4b872cf7e8b
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: acer-R721T-grunt
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b18360b1849c4b872cf7602
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1837301849c4b872cf85f8
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: asus-CM1400CXA-dalboz
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b18360e1849c4b872cf7608
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1837551849c4b872cf918f
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b18360a1849c4b872cf75fc
      history:  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1837001849c4b872cf8184
      history:  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.dmabuf-heaps
      last run: https://d.kernelci.org/test/maestro:6b1836e41849c4b872cf7e4a
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b18360f1849c4b872cf760b
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1837771849c4b872cf9a9b
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b1837401849c4b872cf88b7
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: hp-x360-14a-cb0001xx-zork
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1836101849c4b872cf760e
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1837771849c4b872cf9a95
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: lenovo-TPad-C13-Yoga-zork
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1836121849c4b872cf7611
      history:  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b18371a1849c4b872cf85b5
      history:  > ✅  > ✅  > ✅  > ❌  
            
Hardware: sun50i-a64-pine64-plus
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b184b541849c4b872d05fa4
      history:  > ✅  > ✅  > ✅  > ❌  
            
Hardware: sun50i-h5-libretech-all-h3-cc
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa
      last run: https://d.kernelci.org/test/maestro:6b1848eb1849c4b872d03cf7
      history:  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b184ad01849c4b872d05acb
      history:  > ✅  > ✅  > ✅  > ❌  
            
Hardware: mt8195-cherry-tomato-r2
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1835b41849c4b872cf7466
      history:  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b18397a1849c4b872cfbca5
      history:  > ✅  > ✅  > ✅  > ❌  
            
Hardware: mt8183-kukui-jacuzzi-juniper-sku16
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1835b21849c4b872cf7463
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b183f851849c4b872cff155
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1835af1849c4b872cf745c
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1839b11849c4b872cfbfc7
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1835b11849c4b872cf745f
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1837551849c4b872cf9188
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: acer-chromebox-cxi5-brask
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1836061849c4b872cf75f3
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1837bf1849c4b872cfa864
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: glymur-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b1844201849c4b872d01771
      history:  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b1844211849c4b872d01804
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1848a71849c4b872d0399b
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b1853c41849c4b872d13653
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b18450d1849c4b872d01e31
      history:  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b18450d1849c4b872d01ecd
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b1844bc1849c4b872d01c2f
      history:  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b1844bd1849c4b872d01ccc
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1848a81849c4b872d0399e
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b18516a1849c4b872d0eecf
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_read
      last run: https://d.kernelci.org/test/maestro:6b184f441849c4b872d0d994
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.timers.timers_nsleep-lat
      last run: https://d.kernelci.org/test/maestro:6b18529f1849c4b872d0fe98
      history:  > ❌  > ✅  > ✅  
            


### UNSTABLE TESTS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b1836301849c4b872cf766e
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kernelci_sleep
      last run: https://d.kernelci.org/test/maestro:6b1836721849c4b872cf7a79
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b184b9d1849c4b872d064ec
      history:  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b184b9d1849c4b872d064ea
      history:  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0_wifi_0
      last run: https://d.kernelci.org/test/maestro:6b184b9d1849c4b872d064e9
      history:  > ❌  > ❌  > ✅  > ❌  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b1844211849c4b872d01805
      history:  > ❌  > ⚠️  > ⚠️  > ⚠️  
            
Hardware: hamoa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b18450d1849c4b872d01ece
      history:  > ❌  > ⚠️  > ⚠️  > ⚠️  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_clock-controller_3d64000
      last run: https://d.kernelci.org/test/maestro:6b184cc71849c4b872d09648
      history:  > ❌  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b184cc71849c4b872d09637
      history:  > ❌  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b184cc71849c4b872d09610
      history:  > ❌  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1848b11849c4b872d03a1c
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b18505d1849c4b872d0e3ce
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b1844bd1849c4b872d01ccd
      history:  > ❌  > ⚠️  > ⚠️  > ⚠️  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1848631849c4b872d036d7
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b184bcb1849c4b872d084e6
      history:  > ⚠️  > ✅  > ✅  > ✅  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b1845361849c4b872d02057
      history:  > ❌  > ⚠️  > ⚠️  > ⚠️  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1848661849c4b872d036ed
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1849131849c4b872d03e95
      history:  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b1848a41849c4b872d03986
      history:  > ❌  > ❌  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-polled
      last run: https://d.kernelci.org/test/maestro:6b184f441849c4b872d0d9a4
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-polled_global_epoll_wakes_on_removal
      last run: https://d.kernelci.org/test/maestro:6b184f441849c4b872d0d9a5
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl
      last run: https://d.kernelci.org/test/maestro:6b184f441849c4b872d0d991
      history:  > ❌  > ❌  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_getdents
      last run: https://d.kernelci.org/test/maestro:6b184f441849c4b872d0d992
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_write
      last run: https://d.kernelci.org/test/maestro:6b184f441849c4b872d0d993
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-writer
      last run: https://d.kernelci.org/test/maestro:6b184f441849c4b872d0d981
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-writer_host_remove_while_writer_faults
      last run: https://d.kernelci.org/test/maestro:6b184f441849c4b872d0d982
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.timers.timers_set-timer-lat
      last run: https://d.kernelci.org/test/maestro:6b18529f1849c4b872d0fe97
      history:  > ✅  > ❌  > ✅  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b1836f11849c4b872cf7edc
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b1848721849c4b872d03718
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1849141849c4b872d03e99
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b185dd01849c4b872d1d26f
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b185dd01849c4b872d1d26e
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b185dd01849c4b872d1d26c
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b185dd01849c4b872d1d26a
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b185dd01849c4b872d1d268
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            

### NEW BUILD ISSUES
- Issue: maestro:17cacf360c2264946d1e7dc66e7d241b4ef4ee11 | version: 1
  Build: maestro:6b182cd51849c4b872cf14d1
  Comment: call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration] in arch/arm/mach-orion5x/pci.o (arch/arm/mach-orion5x/pci.c) [logspec:kbuild,kbuild.compiler.error]
  First seen: 2026-12-08 16:26:30.812399+00:00
  Culprit: code

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
