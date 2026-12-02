Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178906;
	b=dHM15w/zxHQp1ROpqU1Q2Z+0fbj9gQ9m3EOCz2ecT6/fqdcd0A9TEVOyL4mVc3qZC2ZT
	 0SNQznwa9ZPRtv8Xxk5/x0at7lFHmx96DGU0R4UJ/sfqfVI2C1QOU4lGlbwVV5SUjB9vw
	 dotUrNlWhB+W5zaXKulMzXlna/9JNM0QOLKMoh/TTxfq+kLSkPSdZdpZjgG764/Uept6L
	 PsISaocd5eqmEUCevOeMZPEIrBO7Giiy3SukPKQWVvuzYWlutj0xTub1ujXcibCazn5TU
	 Ch5IW/FGfgJJQ9BulCeh212hzSh2tTHNtSgImGrOu+aitJfGj5/yMEi4AcAa3/hVkyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=IuG0nUT0dpVUETWmoc5nNfH6gi9C7F6L+RNc3Wnmye4=;
	b=nzvzGrFZuFWOsViBo1+JylndMLnkE1cCkfqdqkCGWk8b31hq97qJHtTb01z1JhK8U5Iy
	 e3C6Ai5mo4vwOGdYVNIp4SwMnWDkgyYztSNRZekI5eo4XjO+IiDGkEVNpEqLKBfRElHvW
	 CozXx8zBPGAbQSCRYmqBjzbd0fHorRkMBgNXxYsHc9utPo8mEd5uD95MjIr0SldvlqRFK
	 4C7pHuWjEtzOCQ28tZZAgrsth5CEkc1i1Ns5o/8AezQVkKPQeBaTOPiFxTTCDu/03Ay4J
	 uvRuhL3mMon5SAEiqrwu45tkfBrFihAle+dxSr1bZoPAF+viaI2QYiVk0wIlqgqF5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ZPhgomZU;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B7E606A31A
	for <linux-next@vger.kernel.org>; Wed,  2 Dec 2026 02:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ZPhgomZU
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7835771eec.0
        for <linux-next@vger.kernel.org>; Tue, 01 Dec 2026 18:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796178905; x=1796783705; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IuG0nUT0dpVUETWmoc5nNfH6gi9C7F6L+RNc3Wnmye4=;
        b=ZPhgomZUbJzy67/bPQodZLqMChEXn/8QQNeI3SfRYdCfUiuqjzl3Hz4n04ctvHGdVO
         lAFQUdO2BS0KmueURb8pRl2I+AqIc6mD9r0IYXVFzOcB7YMIVhuL8nvR0Wkqr66mNa7e
         q5Yy39tO/csKHorMtpvCGDg4GLOL5GKC93sWcZxs2CffUdnHQLdtQ68bGrKzlAkv6G+o
         08P6VFXQFOMin7qoEMWNwrfaHJe+iDDasic6Vidoe1kiVd4zQPLgFS++CCPxpyB8GxQm
         WPIt9w0BJ5cIzMfzBb4Ur9nETC7b1KbbrxfQzTLUsQeGrVN18+SFB/NbcAoMaypR3CnF
         cThw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178905; x=1796783705;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IuG0nUT0dpVUETWmoc5nNfH6gi9C7F6L+RNc3Wnmye4=;
        b=rfgUHQlsarO+y+B2AwKVyLAz+iiFcF4HWMBqOl18VDBq6vuBsACjhv3VfYc0w0V90o
         uq7kvHE+bUM5IfkneDp9rgmMsfKYXUQlQDym8xe6uIuxmAaHZ9GukyWnSfrogrogVCGU
         xs0TzNBIOfAuxH0U2K/yeEnHuHw9PmspmGMAj/cnXysIX4s8q9Ntmjkh/XIHMMbObGfy
         4eGnej1+r16J2bPJJTt2ZGm579dLbV3ptvRZvT+ED8P9Wqxohw7X3XWazZva2UicRQ0M
         0f+SYusn5GkfiRKxBR+xG0mPRR9+WdWO2mh953Eo8Sdv7LUQ44iBkVYHvygYVtox7ZEf
         qwiQ==
X-Gm-Message-State: APuU4Z+2LpfJ7ZFDk5Ub1GmZXxsSBG2crTW5Tvt/naH7v7/+MSBEPM2A
	pcesACwf1zYrNTtQ5+EjBJNzX7rrGl/f4rmrsEuXE2AnvZET3nDWqqMpaGY8lSomQhmMto9uWXp
	SJIJM
X-Gm-Gg: AZFdTZflpmBJxWyd05FVHsAGRGohI/qkgld/cJsIhnr0zGRXe4+mPUMfcPRKJNHbCox
	aiJLRR11wdzd9BY5OYQCRy45CjDlUqsibQahm99BUXV/NtG+l20B2M0ExoWinoxYgeBRXCuL6+j
	qc2B8EN15FzOFEHkE/qlUMTdoja5vGQAVaevOSXb71sLBYwMG7kV4hpF/GDHGbijMswIHt2LCBb
	3sbeSrjvTRGp/JFT+HVwOVlmDHgSGMDlm+c4BpvhIT49oP21oBw1/TusaPxcxhMkgix2tNnpJlV
	E8V2MBVg85f+9Udfy5noY5FcgPyMY0SiEV6EFjIsFnAIM0xlf0WatMwtFaur5ymXOA9TZZkbUBe
	iZgnAoLu0MX89F3yfG45SWq4/CMLPS6yW5UOy3w3rPAH0G0fucBO0YuBVMH6PNGAIVtE8OEsjPH
	LxRRg9GZYLeLehJwuTpS3e45X5rY99pKF/ZFqznC6GCrNhi0HOjFK+khsanMin0bgPqZypDFE0q
	Dh1lcjciBiHztQlFV8vpMJ8H70PbR/PV3lJGhGGb7+zS3aPCRAGdgQhs+wLRcLKLqJL0Dc78SdL
	QORdL1xItNnwHVrdIl53bw==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr58110257eec.35.1796178904458;
        Tue, 01 Dec 2026 18:35:04 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm99458285eec.19.2026.12.01.18.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:35:04 -0800 (PST)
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
Subject: [STATUS] next/master - d138596e9f822033490b2e577ec2ea64f2aa246c
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 02 Dec 2026 02:35:03 -0000
Message-ID: <179617890369.451670.18283474475884545539@52d83ede7c60>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/d138596e9f822033490b2e577ec2ea64f2aa246c/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: d138596e9f822033490b2e577ec2ea64f2aa246c
origin: maestro
test start time: 2026-12-01 16:02:40.227000+00:00

Builds:	   67 ✅    3 ❌    0 ⚠️
Boots: 	  194 ✅   16 ❌    0 ⚠️
Tests: 	41351 ✅ 2119 ❌ 6071 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000
      last run: https://d.kernelci.org/test/maestro:6b0f400437f1074a9a1e48b0
      history:  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b0f400437f1074a9a1e48ae
      history:  > ✅  > ✅  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b0f18c9286e1965ecf6a0e0
      history:  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bd0000
      last run: https://d.kernelci.org/test/maestro:6b0f1f9d286e1965ecf721ff
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bd0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b0f1f9d286e1965ecf721fd
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.efivars
      last run: https://d.kernelci.org/test/maestro:6b0efcf5286e1965ecf46c6f
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b0f190d286e1965ecf6a53b
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b0f40c237f1074a9a1e4bda
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b0f1c9c286e1965ecf6d3de
      history:  > ✅  > ✅  > ❌  
            
Hardware: sun50i-a64-pine64-plus
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa.alsa_pcm-test_default_time7_sun50ia64audio_0_0_PLAYBACK
      last run: https://d.kernelci.org/test/maestro:6b0f1f62286e1965ecf71a1f
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b0f18e9286e1965ecf6a1f6
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b0f18f4286e1965ecf6a342
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b0f18f5286e1965ecf6a347
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_geniqup_bc0000_i2c_b80000_keyboard_3a
      last run: https://d.kernelci.org/test/maestro:6b0f400437f1074a9a1e48df
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b0f18ea286e1965ecf6a1fc
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b0f18f9286e1965ecf6a3fa
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b0f18ec286e1965ecf6a208
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b0f18f7286e1965ecf6a3eb
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.breakpoints
      last run: https://d.kernelci.org/test/maestro:6b0f1893286e1965ecf69eda
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.breakpoints.breakpoints_step_after_suspend_test
      last run: https://d.kernelci.org/test/maestro:6b0f350537f1074a9a1de5d9
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b0f3b1637f1074a9a1df1a1
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b0f3b1637f1074a9a1df1a0
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b0f3b1637f1074a9a1df19e
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b0f3b1637f1074a9a1df19c
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b0f3b1637f1074a9a1df19a
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b0f18ef286e1965ecf6a22e
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b0f18f0286e1965ecf6a234
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b0f0624286e1965ecf531a6
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b0f18eb286e1965ecf6a203
      history:  > ❌  > ❌  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b0f1f2d286e1965ecf712ef
      history:  > ✅  > ⚠️  > ✅  > ⚠️  > ✅  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b0f1f2d286e1965ecf712ed
      history:  > ✅  > ⚠️  > ✅  > ⚠️  > ✅  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b0f1f2d286e1965ecf712eb
      history:  > ✅  > ⚠️  > ✅  > ⚠️  > ✅  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b0f1f2d286e1965ecf712e9
      history:  > ✅  > ⚠️  > ✅  > ⚠️  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6c000
      last run: https://d.kernelci.org/test/maestro:6b0f1b5e286e1965ecf6c429
      history:  > ⚠️  > ⚠️  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b0f1b5e286e1965ecf6c400
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b0f1b5e286e1965ecf6c3fe
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0_wifi_0
      last run: https://d.kernelci.org/test/maestro:6b0f1b5e286e1965ecf6c3fd
      history:  > ✅  > ❌  > ✅  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6c000
      last run: https://d.kernelci.org/test/maestro:6b0f1e5b286e1965ecf70777
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b0f194d286e1965ecf6a68a
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0f1bad286e1965ecf6c765
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b0f1bad286e1965ecf6c6bc
      history:  > ⚠️  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b0f1d15286e1965ecf6db9c
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_read
      last run: https://d.kernelci.org/test/maestro:6b0f1d15286e1965ecf6dbc9
      history:  > ✅  > ❌  > ✅  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6c000
      last run: https://d.kernelci.org/test/maestro:6b0f400437f1074a9a1e48da
      history:  > ⚠️  > ✅  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0f246c286e1965ecf75bc8
      history:  > ⚠️  > ⚠️  > ✅  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b0f18d3286e1965ecf6a16a
      history:  > ✅  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b0f194f286e1965ecf6a691
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0f1f9d286e1965ecf7221e
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  > ✅  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b0f1906286e1965ecf6a45c
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-readdir-churn
      last run: https://d.kernelci.org/test/maestro:6b0f1f59286e1965ecf717e3
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-readdir-churn_proc_readdir_remove_current
      last run: https://d.kernelci.org/test/maestro:6b0f1f59286e1965ecf717e4
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl
      last run: https://d.kernelci.org/test/maestro:6b0f1f59286e1965ecf717c1
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_write
      last run: https://d.kernelci.org/test/maestro:6b0f1f59286e1965ecf717c3
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.timers.timers_set-timer-lat
      last run: https://d.kernelci.org/test/maestro:6b0f2417286e1965ecf756b0
      history:  > ✅  > ❌  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b0f0b2b286e1965ecf5bc0a
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.ring-buffer
      last run: https://d.kernelci.org/test/maestro:6b0efd33286e1965ecf47a04
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_506d000
      last run: https://d.kernelci.org/test/maestro:6b0f3b1637f1074a9a1df17c
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ring-buffer
      last run: https://d.kernelci.org/test/maestro:6b0efd2b286e1965ecf479e6
      history:  > ✅  > ❌  > ✅  > ❌  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0f1c94286e1965ecf6d329
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b0f1c94286e1965ecf6d315
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b0f081c286e1965ecf572e3
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_506a000
      last run: https://d.kernelci.org/test/maestro:6b0f0210286e1965ecf4a8a4
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0f24fb286e1965ecf760c1
      history:  > ⚠️  > ⚠️  > ✅  > ✅  
            



This branch has 2 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
