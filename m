Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265063;
	b=YwqFXHipM5CwGGgCX7aYEcUswG8usnFork3Z0Y1y/ht17dZJGArWKPv9NbofPd1LrJXI
	 2oNK/3ZNjzqIZxread/1ZWRXna2q+H9Z3WkrlvoQrV1NvVmTIrvtIo2tNAhzn4CdMyeUJ
	 ZA8B2TjRjhvSZFwogFsq5sM9CLhtyD5XdhS5qNb6pI0vynUmhHTwrmLnwMvOjT7szL824
	 xuIOOfpluQBvggHUgeSuR980Z5HGF+HmzQGvG14sh7kCNt3lt4ZeGvflxXR2meuUwuExv
	 Q1sJ6QjyioTFdKZi+bpzv2vdqJQhLkTq2B+zNWYUqhqqJ/nIpIdQz/VyE4rTDIajr+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=0QHgQfai8jv5EfN/XmWmikP5PWk5ysj7ns+QSGMaPw0=;
	b=FjjU+w9ybKdPRJ2u+kRgNleOHVwtP4ZMDncB+w1WlJ0NIlX/XYvBFjMLixsaBX+2RKqo
	 sSs/Q+U9AouU7JHqCzTby7qlGxI7+wN75ukvS+CVB0yz2sfV5rBGsRNtJlLcxF694mRdL
	 ZF7tr4hsaG++ulynpO6Ag5/CF7ZRK3eTPnv9n1dK3kmovBx6Fdp9S6mjQHCG2m/DpsVq4
	 RkYdrAwayjMPXGTF5z5xH2cm6581qHAHp65E6kq3Nwfsl16FyNGoqnsxQyRQrGBMpoYGo
	 vmtMa9D8J167yueOBu319y4HoQpLhoOpGWeGYQ5cR1Ahsrsd8PwBHeDwWHgTNYEHEHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=FqS8dRNA;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038D8606A335
	for <linux-next@vger.kernel.org>; Thu,  3 Dec 2026 02:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 038D8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=FqS8dRNA
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4481452c88.0
        for <linux-next@vger.kernel.org>; Wed, 02 Dec 2026 18:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796265062; x=1796869862; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0QHgQfai8jv5EfN/XmWmikP5PWk5ysj7ns+QSGMaPw0=;
        b=FqS8dRNAsAcH9qcEon64UXOPnH04iNdUAnGkp4PqZsXq5G+XZZjRjZOM8feC6arW6s
         8tgEWDGHuPNw1oWfqzuADscm/CDBkdHCSiG4Ib6NHFeOlri7+5gwP5/yqs/PLEST9055
         kaFWPIzBmOdslfVxXbX22b/2blm10AQfJwGrfDj50lgv5ntM2gh01ezLf/QquCrrWrJU
         cKr4+4Ty6SuChLnyYAyuwYyHhu5Ic0u7M1XbsKhyiQ6HOqeOfZEP+bfL/lGpknoQl1An
         G57X265D0egl3qWVUGxszF8eTISmpK3p+zT2MgwKt8xmrIhiObVTUcWF4xWpb5/n4zad
         /sWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265062; x=1796869862;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0QHgQfai8jv5EfN/XmWmikP5PWk5ysj7ns+QSGMaPw0=;
        b=ypgZPgdLpLKV9O6zFgNYF3se3RKBpccqWg0TMcmZRz/y9v2PLES/U5T4AvnCUhh/Qy
         /n7cYP/bKbntKn7VoNosTH4/mws/maSUBXRg9UaKf0SPXY7t+ri9YgyCaEzrSu2ax8Oq
         AAOZNze7j6sfyixMxXA22h8LO+SFwg93HPHU+1oJ2P6Z1RqUeIhKYdDG5oRRpj9aMPNw
         HWXMXghlnBoYTIjC1GTJUHoOKfdgSTt2SYpz7/2kowPk10MbhRvAArzzwPBg2IB2b51Q
         on3xDApbeiOcJr3G/I4JpaRZuZ+/1Buq3bFJdf19B5CbQfhiswnt/EZTrhkuYAiSll8n
         X71w==
X-Gm-Message-State: APuU4Z9nZyHIuEf4qm57TjzgB99ENwd4w9vtwwHWUf+6JPmEIDTPsFvG
	cFXMeK9hwB5buW81oSkJ08Po3UgxrBC/4hQHx/40R+s+b09hKBcV7517EH4NA9vepPyIIP7C3T+
	wXT4+
X-Gm-Gg: AZFdTZcKtsYo2Wb3PO1MlapgLmSBUT+1cBf8BpPtZWIndeWAzLbiF014KhYWYRHkas0
	hAbiDlAJEi+604Qv3o7KpVpG3Hr9aCIWzn/Ra3cVkIoYm0L3B3NkGmk6hMo6ql0w5BCMpNAHlZy
	1R3fkd/EnupGh27qsemZbg9iLyB1C+jRkz8o2khP7Lo07n767QMUPvV2k3E9bGDO2zLrG4oozDK
	KUXSvsvgflyEcedJVua6yQChQ32lclZTtfH1alOLUCYx2zBy8snZKO460botHkM9lF7v/nFsDt2
	P7Qamj5ByoL6TvE5dlUEBBLOYjGMro2J4BBYnhc/ip4+ikag+ImYKJGmEvXADBO9BY7Et9uxSXn
	Us7g3lL7e5Zh/PF285WkfDZO1n10oftPQl8SK9UiD/+nScoWuR/dPsiyPFsxLs7bXyn/vroEdhh
	jnKmvOxMJOCB0rSgvjS8hQ7mp3xbe88sCXGjH1ypN0pVFAIbuYS5Yt/LsMvHThzsglGKpTXdQiz
	W49WsvpXqfhxR2KiqHYYIRDJVOS4fDmD7EiBfFK35D2um8gKr52/NYM/BInFn6krs8OwVVzh3F4
	gxOHlv12s05CcxyDkOWyjOqNAocdPuyue20ihxMVseI=
X-Received: by 2002:a05:693c:414f:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-386cf0c8763mr31188018eec.24.1796265061637;
        Wed, 02 Dec 2026 18:31:01 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm211996280eec.3.2026.12.02.18.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:31:01 -0800 (PST)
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
Subject: [STATUS] next/master - 799dd936553182df5770dde7f38d94c8337df75a
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 03 Dec 2026 02:31:01 -0000
Message-ID: <179626506073.505369.18400342073869630482@52d83ede7c60>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/799dd936553182df5770dde7f38d94c8337df75a/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 799dd936553182df5770dde7f38d94c8337df75a
origin: maestro
test start time: 2026-12-02 15:38:42.919000+00:00

Builds:	   71 ✅    3 ❌    0 ⚠️
Boots: 	  189 ✅   17 ❌    0 ⚠️
Tests: 	38077 ✅ 1922 ❌ 5201 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_clock-controller_3d64000
      last run: https://d.kernelci.org/test/maestro:6b105f1d37f1074a9a25baea
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b105f1d37f1074a9a25bada
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b105f1d37f1074a9a25bab4
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1051b437f1074a9a24d775
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b10517937f1074a9a24d5e5
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b10925737f1074a9a2919fc
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b1068c537f1074a9a2633df
      history:  > ✅  > ❌  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_read
      last run: https://d.kernelci.org/test/maestro:6b1057f937f1074a9a254e56
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b10515537f1074a9a24d532
      history:  > ❌  > ❌  > ✅  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b10515737f1074a9a24d538
      history:  > ❌  > ❌  > ✅  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b10516037f1074a9a24d581
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b10516137f1074a9a24d584
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b10517037f1074a9a24d5c3
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_read
      last run: https://d.kernelci.org/test/maestro:6b1054a637f1074a9a250200
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b10515837f1074a9a24d53b
      history:  > ❌  > ❌  > ✅  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b10515b37f1074a9a24d544
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b10515c37f1074a9a24d547
      history:  > ❌  > ❌  > ✅  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b10516337f1074a9a24d58e
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b1049b637f1074a9a240f78
      history:  > ✅  > ❌  > ❌  > ✅  > ✅  
            
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b10535837f1074a9a24f30a
      history:  > ✅  > ⚠️  > ✅  > ⚠️  > ✅  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b10535837f1074a9a24f308
      history:  > ✅  > ⚠️  > ✅  > ⚠️  > ✅  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b10535837f1074a9a24f306
      history:  > ✅  > ⚠️  > ✅  > ⚠️  > ✅  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b10535837f1074a9a24f304
      history:  > ✅  > ⚠️  > ✅  > ⚠️  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6c000
      last run: https://d.kernelci.org/test/maestro:6b10543b37f1074a9a24fe56
      history:  > ⚠️  > ⚠️  > ✅  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b10543b37f1074a9a24fe30
      history:  > ✅  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b10543b37f1074a9a24fe2e
      history:  > ✅  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0_wifi_0
      last run: https://d.kernelci.org/test/maestro:6b10543b37f1074a9a24fe2d
      history:  > ✅  > ❌  > ✅  > ✅  > ❌  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b10567f37f1074a9a254157
      history:  > ⚠️  > ✅  > ✅  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6c000
      last run: https://d.kernelci.org/test/maestro:6b105f1d37f1074a9a25bac8
      history:  > ⚠️  > ⚠️  > ✅  > ✅  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b10537637f1074a9a24f616
      history:  > ⚠️  > ⚠️  > ✅  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b10537637f1074a9a24f56e
      history:  > ✅  > ✅  > ✅  > ✅  > ⚠️  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000
      last run: https://d.kernelci.org/test/maestro:6b1060d637f1074a9a25c7cd
      history:  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b1060d637f1074a9a25c7cb
      history:  > ✅  > ❌  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b10569937f1074a9a2542a5
      history:  > ⚠️  > ⚠️  > ✅  > ✅  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b108c4b37f1074a9a28e47a
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b108c4b37f1074a9a28e479
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b108c4b37f1074a9a28e477
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b108c4b37f1074a9a28e475
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b108c4b37f1074a9a28e473
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_506d000
      last run: https://d.kernelci.org/test/maestro:6b108c4b37f1074a9a28e455
      history:  > ⚠️  > ⚠️  > ✅  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ring-buffer
      last run: https://d.kernelci.org/test/maestro:6b10484837f1074a9a23ff3b
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b10490337f1074a9a2408a9
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: sun50i-a64-pine64-plus
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa.alsa_pcm-test_default_time7_sun50ia64audio_0_0_PLAYBACK
      last run: https://d.kernelci.org/test/maestro:6b10621737f1074a9a25d8f8
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_506a000
      last run: https://d.kernelci.org/test/maestro:6b10481337f1074a9a23f8f7
      history:  > ⚠️  > ⚠️  > ✅  > ✅  > ✅  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b104a2437f1074a9a241177
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b10517137f1074a9a24d5c9
      history:  > ✅  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.proc.proc_proc-readdir-churn
      last run: https://d.kernelci.org/test/maestro:6b1057fa37f1074a9a254e7b
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-readdir-churn_proc_readdir_remove_current
      last run: https://d.kernelci.org/test/maestro:6b1057fa37f1074a9a254e7c
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl
      last run: https://d.kernelci.org/test/maestro:6b1057f937f1074a9a254e53
      history:  > ✅  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_write
      last run: https://d.kernelci.org/test/maestro:6b1057f937f1074a9a254e55
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            



This branch has 2 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
