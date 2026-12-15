Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301817;
	b=eJyLoH8gbHD9fIepuVgw+BVTVhQR7RCH2xQCIpEJt7hTFKHz6ngW7CZhliOv2oaaYmIc
	 J/63xabONqqySSgpjDczyPROmsjtWZwxzsNXLDpJxKINEhOJIYIMa1YwKbh2b+Us6kL42
	 wa4xjs/R3hHWFkrwKtIRX80HlSpJIzITQFVFgjAxO+6CABvxqFdgjq+prdejHTz5sF7BI
	 KrIO5IZH0EHRIsHyOAXLYvGyuRs22/Nt9eFOKUUC29cOZcY2KT8fASREJ4i1po5RpfnVc
	 eQmAhUorLV3YQDVialExo5ql5TzKCVS/Ypy+mFDUJKy1Kd3/8kiwu3qfj//Zh1m/RkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=+4a6na1T/7dn+JbVcrBc8F6bjcAE/alxvvQxtG8BATs=;
	b=p72aNoHK4254l/uYuc2/qyardDUcCfVmkdtYtcOu3gh2UQbxmThdF3EStqrC55sdCuf2
	 2AgF8eIoFE9+9CLTCBrgLkinXxRvfQArCntcRWPC5VMNdjAy2506RXcraVKJY1W9q6Jqs
	 cbBaIh41iZ1xxfhsrQsVio0QNMF9Qnwfv2Ibswg2nO/Xck2CNW3xezj24mQgJd0Bdpv+h
	 GWSQF8CWjNTk0Nh4CjOGsTH7A+ipllTNteaF+u7W6gu/roAL3xCcl+lfc+1Tjy5KhMR7w
	 Qet9Y6au7v6xwOs5WL6YgjJoc/S3HAsaShJIZ5bfXhwjvjKWJ+1pJAhYTJ4UK0n48qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=CNNCtC21;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A04606A31D
	for <linux-next@vger.kernel.org>; Tue, 15 Dec 2026 02:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=CNNCtC21
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so349516c88.1
        for <linux-next@vger.kernel.org>; Mon, 14 Dec 2026 18:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797301816; x=1797906616; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+4a6na1T/7dn+JbVcrBc8F6bjcAE/alxvvQxtG8BATs=;
        b=CNNCtC21zp9jAA7g/MkldaXkH6YuIDvxnyALxHt5p1QNslns+dDZOdXELPZdiKcQUx
         9/6c9a/uIBmTOQ3XVako9bp9zFJrxDnF7HE3pt8KNSNTUudZ8ePPDq7dCar3JSjrSykQ
         7MS0WzNNnwnVMRA6Kkbw7yXKnVXfJaGiQMR+OYSw5oqoNAmuve7uiBI9DQZviglFitmv
         dCTKylHgmSpW3W2HD5R74Z8GUparD9mvUN188K0wzAW2YI60g0CGcg5lXZjBV4ZZ0l3f
         Tm9UpslD479z9Tfa7QMrS9S5Sk0AnHreHxPFC6yBUpFq2YDWKKZf2VxxM8iQdOHg6HuG
         zb5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301816; x=1797906616;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4a6na1T/7dn+JbVcrBc8F6bjcAE/alxvvQxtG8BATs=;
        b=k+5BRCaT4C0ARsNkSP09bBzTFZKG5/9hpNACvxm50a7Xlby66by9c9ak2RcwHnZXwt
         sCZdBKr/mqpMrR2W0zmt8c6+ffSs1km8jllMLx7UeZo8F/ef9I/73VPvhoCjCkFMNj5D
         aiSowNPu7yVS/1/izmDAfmsjuz9Bozj+qw78pwhtAft9+W6I2nTzvZT8DAFrvXE04nZ5
         KKgK7QLktZP6ykxshODF3gCNEYcnLX+8dKu9DKAFiYHl6ghcRz2W1gOE/6Z8VWHiRSOB
         tm0MappONZHQVoqgqjiv2k/DR3+QTSckR9hzUHPyjRbPXykTnsjKZ88X5quSsPmT8yyH
         vyZw==
X-Gm-Message-State: APuU4Z9BdpluDFc0OuitMeWWVwndZmKGgOWwYFvFFpwtJ0ucq8rwD3CU
	VIuP3onGtryif3/lNrftSy4hl0BVyT8KKl5ZVY+hFYpH9OuBa8GSJyoBqFcRQ3NdiXvI4edRJgi
	KSpG/
X-Gm-Gg: AZFdTZc1supHlU74LiVrdFLM7LyOxAIK0hqm5Dq7v0VuriqVZDuEqtYUFhE797EEl77
	MRziB1okArBiXdNX0h3IOypsiCgjLtKpr6ofYdWlzyh5rxpaZv+Qc3W/y4FrNOixkt44IXZ8uCL
	VQY+ljZn+pEkFps/h8BaBi6W8tChHTHr3maxJzrF1J+T2e71h+HTcYXL+bA6OPc5ZW/MzRb/lL3
	um2vf/CGQUW64VDFTZ2UhQ0PwXFd4m+O6p260GdEsOwcOxiQxhvRyzuvjOrMPfVJSOskt2V2/Ve
	KiGQG7VKPi3/X4QyKCTBudPNbHmPQby2/mHgmj5+BrBNRLXTwbYzvXHjlkJpS489GehagbcS8gS
	1tZNWsEei+pisR1ABqBrNEMYY9oFcdWL4uKKTtAFv8uTUXZp4ipNyLYMMi5P7QhIkzzUHIW167w
	0Jvx3Wq5Xw95AqNAFWrZssbYMngoQuGXsjhFr7wKqVUeQ632zyKifXZ45PsdQF09BHrW9jMBnrS
	JOHEBzUp1UGNn1iSSOdAG9pd2rfD5gT/Bfu8NY3cqh1Zh/tD97Bl1xui8tHu2UlhjRK1pqIFtKU
	XEVlWfo5Cq5ppOvdC+EKbGzwg01XC5afqgsZzgx/44hj
X-Received: by 2002:a05:701a:cc9c:20b0:1b6:233a:65 with SMTP id a92af1059eb24-1b62529ead8mr6266902c88.14.1797301815580;
        Mon, 14 Dec 2026 18:30:15 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm1012258c88.5.2026.12.14.18.30.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:30:14 -0800 (PST)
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
Subject: [STATUS] next/master - 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Tue, 15 Dec 2026 02:30:14 -0000
Message-ID: <179730181421.229305.13934105016779720080@9d4d863af3b0>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/18bc3012f24ca15c0650f707cbaf55e49d3d64f8/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
origin: maestro
test start time: 2026-12-14 19:15:19.531000+00:00

Builds:	   73 ✅    1 ❌    0 ⚠️
Boots: 	  199 ✅   18 ❌    0 ⚠️
Tests: 	41404 ✅ 2105 ❌ 5769 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: defconfig+preempt_rt+x86-board
    - Architecture/compiler: x86_64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b20836c1849c4b8721d50ac
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b20759b1849c4b8721c8e66
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b20759d1849c4b8721c8e6c
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2075a61849c4b8721c8e91
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2075a71849c4b8721c8e94
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b20759c1849c4b8721c8e69
      history:  > ✅  > ✅  > ❌  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b20759e1849c4b8721c8e6f
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b2076261849c4b8721c926d
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b207f461849c4b8721ced0f
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2075a91849c4b8721c8e9a
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2075a11849c4b8721c8e79
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.dmabuf-heaps
      last run: https://d.kernelci.org/test/maestro:6b206a961849c4b8721be8d6
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b206aa91849c4b8721be932
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b2075e71849c4b8721c90c0
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b2076581849c4b8721c936c
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b208e031849c4b8721d8ffd
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b208e031849c4b8721d8ffc
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b208e031849c4b8721d8ffa
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b208e031849c4b8721d8ff8
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b208e031849c4b8721d8ff6
      history:  > ❌  > ❌  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b207c841849c4b8721cda76
      history:  > ❌  > ❌  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b206aa41849c4b8721be909
      history:  > ✅  > ❌  > ✅  > ❌  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b2078a41849c4b8721cb926
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b2078a41849c4b8721cb924
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b2076251849c4b8721c9264
      history:  > ✅  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b207e4f1849c4b8721ce692
      history:  > ✅  > ❌  > ❌  > ❌  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b2079d51849c4b8721cc65b
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b2079d51849c4b8721cc634
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b2075e51849c4b8721c90b8
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b2075ee1849c4b8721c90db
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b2076561849c4b8721c9366
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b2076651849c4b8721c9395
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b2078101849c4b8721cb3aa
      history:  > ✅  > ✅  > ✅  > ⚠️  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b20766c1849c4b8721c939e
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.breakpoints
      last run: https://d.kernelci.org/test/maestro:6b2075b11849c4b8721c8ebe
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b2075e01849c4b8721c90a9
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b20765a1849c4b8721c9372
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b2097d31849c4b8721dd36f
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-04
      last run: https://d.kernelci.org/test/maestro:6b2082191849c4b8721d402e
      history:  > ❌  > ❌  > ✅  > ❌  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
