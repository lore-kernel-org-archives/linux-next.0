Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697018;
	b=lalzcI3mXcaKAaDE6gSEBmTzTmn7olejpR/GQUhC3KtMESuggd+FvCes2gMfZ/sgOluE
	 HeBYXWitSGeoejv6sijVNPkqaV6micwqRqE2JfrJFAWOZEmBYH8LSjxzLX+XhJMJJiWb1
	 vxrslcUF9YP38QPLyJKR1lF0+Ra+1M2TH5CBDsFUJzWk0070kNNjpH73WujWYzFts5Aws
	 atFyMr9dZ7WnNjJwK3rMcjUvRZhZA78t5JaIBOt2qnsRBCUwcHx90uPUPK/35MXLW4Abo
	 FzdwBSXldljmOrcSHKObLo7lVcnbDO29d2hLI6xKArLKxlli8qFISun+Prf7+9Tf1Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=Gmxlm4HflPpGtJZbeRVjTE4GPVo0QhHIk48w6oyZ8kE=;
	b=ovL9HSo6Zo2fctikvoReHPzhhrWYJuQHwrxcDUac3tZa6z4QSocPSByf+qj0DdEtmu4l
	 fRMvIqDdshJf1cL3E5H14bXpn3ORgi8zNUb56DSri3b6ngUM1lRjxczKZZblW0wJAHRqf
	 Dlch1jRrhRX4dCMB2mHXtw1iIk09leHaoIU9Pbf9VysX0cMQEWe2dXQfmFGiaKElEjEzw
	 HF18yBRCBLjZQPGczHztkUNij5f5AAxp/Le9RAVnD2gMRRxp8D9e2Yzx+6ObYtK5NaCfQ
	 ZI/j/PJmx9znx8exBWW0usOCrmoQqaCvFpOaJNgwjeUsMCSJ9UZDysLM4thaQo9xt5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=YUk1uZIC;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1775606A31D
	for <linux-next@vger.kernel.org>; Tue,  8 Dec 2026 02:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1775606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=YUk1uZIC
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6702797c88.1
        for <linux-next@vger.kernel.org>; Mon, 07 Dec 2026 18:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796697017; x=1797301817; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gmxlm4HflPpGtJZbeRVjTE4GPVo0QhHIk48w6oyZ8kE=;
        b=YUk1uZICz1DTsE3B1SXlWZo3XrpUtFBpELMeMgLSdx9qoblsHyPAMlDhLqiEXiaz6r
         pKpQ8ieMZ9BCjjvnaCcOpQXK6nKOjFT13knSTlQkmUky3Rg0JcutqxiSIFiO2TCvItts
         /4BNQR+IwMQ0Q5NPvp+EvadNu0X0/gJfbKivpxXjEq1acf+DnAV62OHpARYtv6FiKmcJ
         tIQdz3kWTUtUd4s9LdgtWIhITwtKSjtpRURRnhfZxXql2TGQwjuwWT3jR6yT57fEy9VU
         /ooWRc9R4tsjQxi4heGXAHav9HGWcDvHD+TH1AGIELqUobHJj7gWA9VJnvKE535KZwU4
         o0IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697017; x=1797301817;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gmxlm4HflPpGtJZbeRVjTE4GPVo0QhHIk48w6oyZ8kE=;
        b=TDNMqKztt9qPxWdr7gGaY/diqC4yn4gCZdmaGusSY3nw9Dx+jNjjLFtUKsgl4ml8T2
         C95VS/XSf9ZVfvS8rQg0lSTc/FewJJaWoRVZwvSpKX/xSp9WT8o5FabapM6IQrDt7T1z
         a9pJGSXQmCeFS9kZDMhaS/1vr9d6Oq2/KniE2Slb7F5p6kx5LURVQazeDWR3TfjLzI8K
         VjztsQPXm59AC29pbSCReZL8LakmxBh7rLP2b0DCBl9tKdmv+NXN/bxFH2AFY4ag8ZfT
         TE29OpjOUR2tQWgnc93vjVLE+8L7G51xmN8/BtQaLHtmRj+IIbbxUhbhKpzizFRyd+W0
         EIog==
X-Gm-Message-State: APuU4Z+AEl2eKO/G5Rggt/6RAgay4IoHyHVNRmhhH4mHFvg7E7a0aQ5g
	PV3V+uf98+YtDFMVIZQUc4FGhIuo67N5B7+zducBOtxKUHn45rmLI9S89uv4rM7PpITc6oSojT3
	cdRYI
X-Gm-Gg: AZFdTZdM9izvooCHrcFfTCn8vu9Fdf3je59YRYDBGBF82TEs2W6eYf1AAg98aJbOw/l
	X+fGU+kVTt7229TRB8w0Bel6mn7HDd0tjImtuuMmwH4mzrLV7zL3aAnE5HG8EUN1RbVbRwTr22e
	2spTACJlwd0VwiuxDWivoayUXfgZM8XI93vzs0ydzT78swiR2ttTxtDtwFDKUmePIOukYsBGeHo
	S/Hl3F22UDdxR/voFNfaLxNsC5MzAsjkpFjgd8fu9KiuNjsQ50tMifIZnxmZ5TXunOhXqz+RtrN
	+kqcIH50fZw+8ydDhLng9APQlb7R2gDs0euBI52mRCOCkSV+s7Ix8gl91/k9Uv4zRlhSszO3ybJ
	6nBY1dLHrmhO/r29gOaLIYXnbiPfxz8F/JLPz1OfeFjTvTVQaN0eNTIPVC3+g3zoGB4Ev2ns6So
	WIjOFATRUGzcjCjbh6da09IqVIunoU/qJvCTLpgG7ntQVatRFuzrOebr/FA3XQ4WMfoQZPztepj
	Z/+5xRt32S+KXfiNCKomhWUVLlMtw7s4OCXDdmYdN25pIueaER8Mr2LitteugAsZgp43er8gM3l
	pS22qcj5+OyWR0S+5COx/Q==
X-Received: by 2002:a05:701a:c9d9:10b0:1b5:5fe5:78d1 with SMTP id a92af1059eb24-1b5d70c58dbmr11085864c88.11.1796697016635;
        Mon, 07 Dec 2026 18:30:16 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm41335915c88.14.2026.12.07.18.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:30:16 -0800 (PST)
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
Subject: [STATUS] next/master - 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Tue, 08 Dec 2026 02:30:15 -0000
Message-ID: <179669701534.774863.7238703556302925840@52d83ede7c60>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/065bc586f60ad077f3887e9d1ebf3b8b9600aecf/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
origin: maestro
test start time: 2026-12-07 18:18:09.107000+00:00

Builds:	   70 ✅    2 ❌    0 ⚠️
Boots: 	  140 ✅   18 ❌    0 ⚠️
Tests: 	42233 ✅ 2150 ❌ 6806 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b1754651849c4b872c8ac0b
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kernelci_sleep
      last run: https://d.kernelci.org/test/maestro:6b17545a1849c4b872c8a7ae
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b1712e91849c4b872c4d04c
      history:  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_write
      last run: https://d.kernelci.org/test/maestro:6b1725011849c4b872c5a15c
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.timers.timers_set-timer-lat
      last run: https://d.kernelci.org/test/maestro:6b1727fa1849c4b872c5b6e3
      history:  > ✅  > ✅  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.breakpoints
      last run: https://d.kernelci.org/test/maestro:6b1733bb1849c4b872c6ad29
      history:  > ✅  > ✅  > ❌  
            
      - kselftest.breakpoints.breakpoints_step_after_suspend_test
      last run: https://d.kernelci.org/test/maestro:6b1733bc1849c4b872c6ae0a
      history:  > ✅  > ✅  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_spmi_c440000_pmic_2_pwm
      last run: https://d.kernelci.org/test/maestro:6b171a871849c4b872c5534b
      history:  > ✅  > ❌  > ❌  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b1733bf1849c4b872c6ae47
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b1737c01849c4b872c6f216
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: glymur-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b170c511849c4b872c488d4
      history:  > ❌  > ❌  > ✅  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b170c511849c4b872c4896d
      history:  > ❌  > ❌  > ✅  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1713291849c4b872c4d9b4
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b17242c1849c4b872c59b60
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b170cd11849c4b872c48b4a
      history:  > ❌  > ❌  > ✅  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b170cd11849c4b872c48be0
      history:  > ❌  > ❌  > ✅  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b170cf11849c4b872c48cc0
      history:  > ❌  > ❌  > ✅  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b170cf21849c4b872c48d76
      history:  > ❌  > ❌  > ✅  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b170d561849c4b872c48e55
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b170d561849c4b872c48eeb
      history:  > ❌  > ✅  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1713661849c4b872c4db49
      history:  > ❌  > ❌  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b170f111849c4b872c4a91f
      history:  > ❌  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b170f111849c4b872c4a9b7
      history:  > ❌  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b1712ea1849c4b872c4d050
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1713671849c4b872c4db4f
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b170e2d1849c4b872c49d80
      history:  > ❌  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b170e2d1849c4b872c49e1a
      history:  > ❌  > ✅  
            
Hardware: sun50i-a64-pine64-plus
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa.alsa_pcm-test_default_time7_sun50ia64audio_0_0_PLAYBACK
      last run: https://d.kernelci.org/test/maestro:6b1754c21849c4b872c8c0f8
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b170de61849c4b872c49ae2
      history:  > ❌  > ❌  > ✅  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b170de61849c4b872c49b80
      history:  > ❌  > ❌  > ✅  > ✅  
            


### UNSTABLE TESTS
    
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b171b6c1849c4b872c55d76
      history:  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b171b6c1849c4b872c55d74
      history:  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0_wifi_0
      last run: https://d.kernelci.org/test/maestro:6b171b6c1849c4b872c55d73
      history:  > ✅  > ❌  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b170c511849c4b872c4896e
      history:  > ❌  > ❌  > ⚠️  > ⚠️  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_clock-controller_3d64000
      last run: https://d.kernelci.org/test/maestro:6b1720f41849c4b872c58b11
      history:  > ✅  > ❌  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b1720f41849c4b872c58b00
      history:  > ✅  > ❌  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b1720f41849c4b872c58ad9
      history:  > ✅  > ❌  > ✅  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b170cd11849c4b872c48be1
      history:  > ❌  > ❌  > ⚠️  > ⚠️  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1712dc1849c4b872c4d011
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b1718581849c4b872c53750
      history:  > ✅  > ⚠️  > ✅  > ✅  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000
      last run: https://d.kernelci.org/test/maestro:6b172db61849c4b872c66020
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b172db61849c4b872c6601e
      history:  > ❌  > ✅  > ❌  > ❌  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b170cf21849c4b872c48d59
      history:  > ❌  > ❌  > ⚠️  > ⚠️  
            
Hardware: purwa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b170d561849c4b872c48eec
      history:  > ❌  > ❌  > ⚠️  > ⚠️  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1712df1849c4b872c4d017
      history:  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b17131d1849c4b872c4d8c0
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.proc.proc_proc-remove-polled
      last run: https://d.kernelci.org/test/maestro:6b1725011849c4b872c5a16d
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-polled_global_epoll_wakes_on_removal
      last run: https://d.kernelci.org/test/maestro:6b1725011849c4b872c5a16e
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl
      last run: https://d.kernelci.org/test/maestro:6b1725011849c4b872c5a15a
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_getdents
      last run: https://d.kernelci.org/test/maestro:6b1725011849c4b872c5a15b
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_read
      last run: https://d.kernelci.org/test/maestro:6b1725011849c4b872c5a15d
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-writer
      last run: https://d.kernelci.org/test/maestro:6b1725011849c4b872c5a14a
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-writer_host_remove_while_writer_faults
      last run: https://d.kernelci.org/test/maestro:6b1725011849c4b872c5a14b
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.timers.timers_nsleep-lat
      last run: https://d.kernelci.org/test/maestro:6b1727fa1849c4b872c5b6e4
      history:  > ✅  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b170f111849c4b872c4a9b8
      history:  > ❌  > ⚠️  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b173a371849c4b872c72fdb
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b173a371849c4b872c72fda
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b173a371849c4b872c72fd8
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b173a371849c4b872c72fd6
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b173a371849c4b872c72fd4
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b170e2d1849c4b872c49e1b
      history:  > ❌  > ⚠️  
            
Hardware: hamoa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b170de61849c4b872c49b81
      history:  > ❌  > ❌  > ⚠️  > ⚠️  
            



This branch has 1 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
