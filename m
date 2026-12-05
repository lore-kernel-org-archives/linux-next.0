Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437817;
	b=jkkv70qKNTkBqjJefAv1/n0IXyJVJKT/Df8BHOzsiHrnxeFLBrjqTuY0sPqVIy4Uo5F+
	 1i2ky30r2sL3+PwNWxGpFm4+ZyePO/gluuOYDL9ftE/cQev9zVeCE+d8En8vWzWiFgdwP
	 9NRZzF8HEHc0enH/RQ3Yfw0V6z8GLPN3SeRM3Vs9Erv0LXk0R0cffQU+Iky8VmIFQmSL4
	 aUVQueELskWApXshn4gpNb39kHSPsXXl9iBmsGo1lqt3u3tFCGo9spCHORUypJDTruCl8
	 uP6XT3+7kmkoGwH6jLyZ2mmq2ohBJOW/wCO83LS2O24BOR7/0p3t207gpNKutluaiBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=Y58QRgdQtmnIJA/LsRyyVegDf84lS/kNGg3lHk+IP+I=;
	b=3K6OcCiEzK6DVRGsoU2M29eYHFMaB+WDFDWefZzrRk7Bbh5/Sg2lXClXhasaFhhG2Rs/
	 TbBwc0sOuo7SGP0f/3hwGcP2dLr4ZvlWhrWyI5jRwa11yu9HEh/6BstBcmYec1g+mucar
	 jHTbv+twZ66G1ovgsmqQOnBd6mpeIBiO48gOrqJhL5o3n+Luqp3HN5+pvFt2Z6KIFU8AJ
	 fZf1Uemry2AqQNlY/Cpj/+psexZmK82suPfJItOV+xTCxhzqi5L+nXA424U3FCrpCn1vp
	 LYSx19xlwUib+zWeaMuJx1zBkZwdQApIHPJz0T0mPCiocl5K83jQGXOLMPJb/vn32Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=FOCezvp5;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56958606A330
	for <linux-next@vger.kernel.org>; Sat,  5 Dec 2026 02:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56958606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=FOCezvp5
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1820204c88.1
        for <linux-next@vger.kernel.org>; Fri, 04 Dec 2026 18:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796437815; x=1797042615; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y58QRgdQtmnIJA/LsRyyVegDf84lS/kNGg3lHk+IP+I=;
        b=FOCezvp5CfodAi2rh09iqnxegXFwlKz5IkXb6OJiNDyLNlKTIfgh1Tnstz/M25xTgM
         LFVa1BH8wHn3Ia/uY3VBjQJfdpzz9Zou/ACpwOsH8H47EqvMErqPptYribY4uoB+UPGH
         7wN0TxFCaGbdi59BrXQTsZJGg0js+BOXPffCevD3vYOdCrN8DRLhQ9IhiwdXolNK/W00
         MAhOLZEOspknBe/LiiihvACYeLzg8z+NG+N26ld52+74KLUScwBsLQPxZ8AUuQOhhuD2
         f2lqxkhosDFowxgH73ftWaOqHdjzNYBKUV+9AQKVbBx+MiqMFOxPk6eO0AoVlCv672Pn
         lg9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796437815; x=1797042615;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y58QRgdQtmnIJA/LsRyyVegDf84lS/kNGg3lHk+IP+I=;
        b=1LvMu7+sUhsJdtX4qzb0kjRZJYYJuln0VD/jbnqQW63Rl8tLFBVxeZO+wEoeCdu3ei
         zdxG+7Qd1wcS6PeansNWlOMRINP87FtSbuBCQ1P3I8gpM9M+w7MxZV50r2+VSP/s9TcV
         YAK594X4bcKQ8n6oMBbfZQ/ThEKQjldEecjMnxM15EhzStJl9DHMAA9AjYjq1qkihTzR
         9C6dFRELl5YZEjsmjW1B6NG1Bx4gCuwFxtLT5W9FJm4Y1P6UfVVsiTTYSRvitnk1koGe
         ay6K6Ezd1GsaUIo1lU458Z0OwcULnYHZq5txMVDK8Udad/Si0OMZfXAE5RJS+w21WXrt
         cybQ==
X-Gm-Message-State: AB4q+uHFONqPEMldqr3zGkHl16YuWOD+zod/dgzEeTOaqslvrUn6vThP
	UCWfd7+3UTHu8qlgdRJLPzxPWmr6T/EN0jhzxtlT2iYyuVvcBD2fqeMyt2skqHoq4OE9xWORTHU
	Zylyd
X-Gm-Gg: AZFdTZcJfWbk04XuyAVnQxxILVNBUajwCl2JnCUpIqDBfozQ4BCy6dDBQe7PWtj7YPz
	myJCpch3ZCN6Ff1MiA/IOqoAjkLZiz3YDBDdv1/IN4bDuVrYcrMFyJUGw0M7734XfUgvrsKZtpK
	AN00vVUxXJiHudBAuJj+Gr5MSGq3M7cgEwv0pC/7Np1gwLrQS6ATq/fA2P2yfSp0ulifOUKiD/K
	XSmu5zR5tvcqKq7Oz9FjB5tGuFkPmuyuicUgRfr4pkuhJShsenU70chdvuhX6kBzU30Fuj20bqL
	qxEm1mpzSxD3LfU3IJbUBS12FpXbZ8oy1HIMuSr3mtKBiwkp5t9FevgWG1rhDDCN6ne4G+oKuP2
	pSKPuwKaQVjaTYVZOlk3y16n+BaKFGv3hrjQkmYCxk41RCcPgWPhQZWdfOudLfhFIIkt9ByByyC
	4HbbItjwvFzHYwEMLkGzenoHl83tIR5C9eBt6AAu1HlmTXrmBbV4eqGHoqarxGGaxE5iAKbE8vc
	6G4xzt0cAWmf0mvIw9TEwkkA6ItX09AirJoZ6o3jqbiJjq3LMAoBQASxstXloTkTMUxETEvMqs5
	eEzfy7/q18A4/+4HeHmnTA==
X-Received: by 2002:a05:7301:6405:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38758bfa222mr2447000eec.17.1796437815089;
        Fri, 04 Dec 2026 18:30:15 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm12460527eec.24.2026.12.04.18.30.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:30:14 -0800 (PST)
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
Subject: [STATUS] next/master - 29beb21c21ada7207692b2d69fc58dcd15dab6e9
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Sat, 05 Dec 2026 02:30:14 -0000
Message-ID: <179643781375.614372.18071548157154239041@52d83ede7c60>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/29beb21c21ada7207692b2d69fc58dcd15dab6e9/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
origin: maestro
test start time: 2026-12-04 17:52:15.034000+00:00

Builds:	   70 ✅    3 ❌    0 ⚠️
Boots: 	  172 ✅   17 ❌    0 ⚠️
Tests: 	39683 ✅ 1716 ❌ 5444 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b1326951849c4b872a80e72
      history:  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b1326951849c4b872a80e70
      history:  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0_wifi_0
      last run: https://d.kernelci.org/test/maestro:6b1326951849c4b872a80e6e
      history:  > ✅  > ✅  > ❌  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers.timers_nsleep-lat
      last run: https://d.kernelci.org/test/maestro:6b135b991849c4b872aa97ed
      history:  > ✅  > ✅  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_spmi_c440000_pmic_2_pwm
      last run: https://d.kernelci.org/test/maestro:6b1338b51849c4b872a8d217
      history:  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b1318f11849c4b872a6d9cc
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b1318fa1849c4b872a6d9f0
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1318cb1849c4b872a6d944
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b1318fb1849c4b872a6d9f4
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1318cd1849c4b872a6d94c
      history:  > ❌  > ❌  > ✅  
            
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b1318fd1849c4b872a6d9fc
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b1318f41849c4b872a6d9dc
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            


### UNSTABLE TESTS
    
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_clock-controller_3d64000
      last run: https://d.kernelci.org/test/maestro:6b132b931849c4b872a82b86
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b132b931849c4b872a82b75
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b132b931849c4b872a82b4e
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b1327351849c4b872a81246
      history:  > ✅  > ✅  > ⚠️  > ✅  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b1318da1849c4b872a6d977
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b13190c1849c4b872a6dc3a
      history:  > ✅  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-polled
      last run: https://d.kernelci.org/test/maestro:6b1358c61849c4b872aa8b5f
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-polled_global_epoll_wakes_on_removal
      last run: https://d.kernelci.org/test/maestro:6b1358c61849c4b872aa8b60
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl
      last run: https://d.kernelci.org/test/maestro:6b1358c61849c4b872aa8b4c
      history:  > ✅  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_getdents
      last run: https://d.kernelci.org/test/maestro:6b1358c61849c4b872aa8b4d
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_read
      last run: https://d.kernelci.org/test/maestro:6b1358c61849c4b872aa8b4f
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-writer
      last run: https://d.kernelci.org/test/maestro:6b1358c61849c4b872aa8b3c
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-writer_host_remove_while_writer_faults
      last run: https://d.kernelci.org/test/maestro:6b1358c61849c4b872aa8b3d
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b1355281849c4b872aa6409
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b1355281849c4b872aa6408
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b1355281849c4b872aa6406
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b1355281849c4b872aa6404
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b1355281849c4b872aa6402
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b130aa01849c4b872a5d3d4
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b1320ab1849c4b872a7d74c
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            



This branch has 2 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
