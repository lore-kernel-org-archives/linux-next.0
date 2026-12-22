Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906614;
	b=2mUP0ykEx1LKVWZsFhEQDXdWycEHnnVihu7pxTThId7IjB4QkD2JZ6AefM1Rip2aieht
	 m7tprQE80B0B5u7as/U6hXkU59xVVN35Obb9BCV6zjK0JIGOQoh91YVG6idsH5l0dmTwp
	 nbDIBRyC283xSdaUm0cdgsTVy185bgsVW+k2XqE3KZz9EgXn+D3XyinbQTGCs+5KcqjAf
	 3TVvyuY6rXsbq5yanY3sQs7HLmFez6cjNlCJH6xj2l7fnHbYZ7+Sww9L5ZZzQzdHq7Mng
	 dpg670oJfzi6lhSN21F8AQqn29AHtMTN6QC1T+dky8gwpcQwUBSnmTFBW4R76+HeUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=dOArvZomUnzVyxTz8CghB+0Ew0bLWbl/zmpIQkmnUYs=;
	b=DrhTW8Un/yt4e8g9SH2fz3uJ3+9B6wKFJtY6c926mFrxJ83NaBiglvucIc0sMAJ4zrtl
	 +j6IaMN3wLX+VIFBaQfoTbL4UOkxalmms9PoqY0DK9EyuuDsuTAa8eVTHfmbslRd0bCUl
	 sGrtMSCds9Lzi3xRa8u2FDYYsu9JofirudXnuU760l0t4WNsP/8hIm5MdbeEfqTryybXk
	 bCZLfWHiC2sS0GL+0irqf7QzzZRUsQb2Lbh1WaHV9QwdkD4wvBfhS9hy8I2htnZwGaC/8
	 XjqPDrGVyB81n2HngoDqL29GCQ3ynA4LHLJOqAUTq6jV+ojbkaOIIrNKlr/3qzAFxAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=TNX0BHO4;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C77606A336
	for <linux-next@vger.kernel.org>; Tue, 22 Dec 2026 02:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C77606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=TNX0BHO4
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so393131c88.0
        for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 18:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797906613; x=1798511413; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dOArvZomUnzVyxTz8CghB+0Ew0bLWbl/zmpIQkmnUYs=;
        b=TNX0BHO47tt9SkPbtBWR3e9ieGeDBF4qbP60V/GJijizhhxpw2jEjQYa7FlKkY+Rmr
         XUVdu9+ODKqV+Dr5XEPiwB//6PjbwztvwDeezCHr7uhagX/B6X9HoRayhzsJiQEayqyD
         mCyUlxPNOV8Qlg1+EEtOCfFdm37OFJ2G5drVf0/GJqN91v+gAVVTmpMlS17rSdpuVtAj
         SpQTXl3DmZGaTwSloi7bZyiKMX36TonBQl9AskpqMz4OGKtPlyE4/sl8LLQSXUA5+1cj
         7pB5rsVNpY/wQRHotF8BZir6HTX8pTVBS9U5ggRrjXgxkv5AiOnFTD5X9ZlCMUsRA0+t
         vcvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906613; x=1798511413;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOArvZomUnzVyxTz8CghB+0Ew0bLWbl/zmpIQkmnUYs=;
        b=ku5TnsUbOonxUb5tgN/2OLBcZ93Rzng0qnGyui0HP0e9RITjJDowF9+hfLQ5ID2Orw
         CwSnna2XcWi0aE4H29/NzBBZyegEn63r0W9yNqzwyMPyqLnkQFDEnT8Cs+66nNShgz7b
         1yJKbpVfUUPWyjpMR5/FI2buqVIA1ndVY1ktEqR6S46oaLD+dA36kBTX0KiBr5nCAl4F
         X2Or5QqIqm4cBEUU445mmF6Q5FMop4NvfuEAyf9pbUpF983yxcwv82lyA2Pu6SGp8z6a
         qzu4j4QfHmLsjeAMMg0xgtlrpai2fGpw2y/Jx9uS+msAzqz6xj8sn7Ygc/ys9WDCVsdP
         nipg==
X-Gm-Message-State: AB4q+uH185E5FagH2um21HueGuFJl0jxGvVC/M3v4M49d54fJbqKFhfZ
	jx/CUEogwttMZC1MG3yW50p9VtsuroaztKqzK5DzjQI6a4jFtC+is9nh8Kg0D81Obnh3iNu/iWX
	zI+A4
X-Gm-Gg: AZFdTZel+O2ZBsXKLjTvyKMd6IzfnsiO/A5/fn4f8Zg116H+MFxyGH/R79BrYKD0iMx
	NH1I5nHvaqBNlj8PMwmdus/pERZJmCHilGyYpUbLZoQY/QkqHu5tDpaILSofCKxZy919fpO2j+5
	OXs2ezqR1dOa36mc8S3/8t8QIlvRB/4SM4l9luKPNZPmqEoqbpLjgBQAWvrMzJiMldQ6Y+b3z17
	EyTvTL3gpXBcYYDaMwlVbrFOoKgCBm+OdYavu8kEnsjXIj8Mjfth6baZuMj8y7FifjKwWFG4aPL
	h0MTDwta50NNUBRdwtHEU9ASNcZG4AgU0hqm6ivYMyYdqmCyKnqGbqK6UjI8wSU7VCgXvpoKnPn
	FUpag/TXliAh9e9/y4XkHU20TjAddRIVpckr7fNaInKQic3ga7d91y4BPAg7ANSO9AydDgCpGaP
	cqt+M8kXqwLC7U9Ub1LZgT5hoTeRG+bRtT5iJM1sFo6JE5kRdfSbyBoXH5IjMZmmSil4MiIj5ah
	URcCcrsTZw9PN6Z/Ch+VhQOzaV0cOJqhFr0HSV1xWCXWpZPdpYgKd+O1N0+Zxp599Qj5FB9+KYN
	tz0UBCXyS1pdOTBRDFl/bkz+YK1UbpY6aMpcIzjqVu8=
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr599751c88.0.1797906613053;
        Mon, 21 Dec 2026 18:30:13 -0800 (PST)
Received: from d6824bba8b18 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm29262104c88.5.2026.12.21.18.30.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:30:12 -0800 (PST)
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
Subject: [STATUS] next/master - 742bc5bf1c12d4ca86de3d45fc3347781332dd54
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Tue, 22 Dec 2026 02:30:12 -0000
Message-ID: <179790661188.16767.6209184504951019856@d6824bba8b18>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/742bc5bf1c12d4ca86de3d45fc3347781332dd54/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
origin: maestro
test start time: 2026-12-21 17:15:22.108000+00:00

Builds:	   74 ✅    3 ❌    0 ⚠️
Boots: 	  138 ✅    1 ❌    0 ⚠️
Tests: 	36282 ✅ 1735 ❌ 5894 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b29682dc296ef0aaa8bee47
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: qcs8300-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b2967f1c296ef0aaa8bec2c
      history:  > ✅  > ✅  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b297770c2818e6d3e789050
      history:  > ✅  > ✅  > ❌  
            
Hardware: sm8750-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b29801fc2818e6d3e793687
      history:  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b29801fc2818e6d3e793663
      history:  > ✅  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b2988a4c2818e6d3e79d283
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b296f9b3847d8d7daf27d63
      history:  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b296f9b3847d8d7daf27d61
      history:  > ✅  > ✅  > ❌  > ❌  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000
      last run: https://d.kernelci.org/test/maestro:6b29830fc2818e6d3e797ed0
      history:  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b29830fc2818e6d3e797ece
      history:  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: hamoa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b29cb4903637809fbc9ded0
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b297e3ec2818e6d3e79053d
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b29a80203637809fbc7ec65
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b298659c2818e6d3e79a3f6
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b2994e4bda007027b7a5c57
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b2994e4bda007027b7a5c56
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b2994e4bda007027b7a5c54
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b2994e4bda007027b7a5c52
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b2994e4bda007027b7a5c50
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b2967eec296ef0aaa8bec26
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b29997503637809fbc6f672
      history:  > ❌  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b29a00b03637809fbc7311f
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b29928abda007027b7a47fd
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            
Hardware: qcs8300-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000
      last run: https://d.kernelci.org/test/maestro:6b29739d3847d8d7daf2b5aa
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b29739d3847d8d7daf2b5a8
      history:  > ❌  > ✅  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b297546c2818e6d3e785748
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b298dccbda007027b7a0aef
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            


### UNSTABLE TESTS
    
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b2975f9c2818e6d3e785f28
      history:  > ⚠️  > ✅  > ⚠️  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b29928abda007027b7a4759
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_Test_wakeup_RT_tracer
      last run: https://d.kernelci.org/test/maestro:6b29928abda007027b7a479d
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-02
      last run: https://d.kernelci.org/test/maestro:6b298935c2818e6d3e79e004
      history:  > ✅  > ❌  > ✅  > ❌  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-04
      last run: https://d.kernelci.org/test/maestro:6b2988a4c2818e6d3e79d27a
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
      - fluster.debian.v4l2.gstreamer_vp9.VP9-TEST-VECTORS-GStreamer-VP9-V4L2.vp90-2-15-segkey-webm
      last run: https://d.kernelci.org/test/maestro:6b298b12bda007027b79e61b
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1b40000
      last run: https://d.kernelci.org/test/maestro:6b296f9b3847d8d7daf27d66
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1b40000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b296f9b3847d8d7daf27d64
      history:  > ✅  > ❌  > ✅  > ✅  
            

### NEW BUILD ISSUES
- Issue: maestro:81b1c37a210f0eec7aa34c3dce32b74bbb913e6f | version: 1
  Build: maestro:6b295fe1c296ef0aaa8b4e40
  Comment: mutex 'data->mac_access_lock' is not held on every path through here [-Werror,-Wthread-safety-analysis] in drivers/bluetooth/btintel_pcie.o (drivers/bluetooth/btintel_pcie.c) [logspec:kbuild,kbuild.compiler.error]
  First seen: 2026-12-21 19:22:53.226830+00:00
  Culprit: code
- Issue: maestro:81b1c37a210f0eec7aa34c3dce32b74bbb913e6f | version: 1
  Build: maestro:6b295fe5c296ef0aaa8b4e56
  Comment: mutex 'data->mac_access_lock' is not held on every path through here [-Werror,-Wthread-safety-analysis] in drivers/bluetooth/btintel_pcie.o (drivers/bluetooth/btintel_pcie.c) [logspec:kbuild,kbuild.compiler.error]
  First seen: 2026-12-21 19:22:53.226830+00:00
  Culprit: code

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
