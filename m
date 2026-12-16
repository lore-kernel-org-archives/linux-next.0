Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388219;
	b=wLvCS8qhKRlSTCw/vj7S8I4rdPH1DLWjhMmCUl+ZgBdPBF0Vi+jlHZ5UYgUHU/vJzMZ2
	 SmB8RMnul8j64Ec8NuwfaiZGwATB4lRD0BP8K0Alc64AzjZf5oDvWkXYYof3wqahkcHNU
	 7fJyNc5od/u2C1OLvA1HI7GhIJ0MBWzMxk4Q22APf8TSG1uWpSf1fmnRuqyb/z2kt6hr9
	 81PTAR/FuLAoUS9DNLib0+4u5OJZzRwZ93H9k9Z/k7RsJjV3f8egsDkZpyb56B7ivg7eb
	 0xbTJ5mbiiRUkowRrBvC0PrIOTu1Ocd6fOsQNIMEbgklyYuDVF6V3K6dOXxpQ8y7PNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=JU5+WIrEzo/YYFt79JPHksn2sHf+vHYkNNVQOf6u48c=;
	b=atOztFr44Ukw0YptwHIbsgxE2UheobUo+aEFrZsv9OG1LdTHO1PdU7cKDURhEZbIYQZE
	 R8gYqQIdySxeOKoyTxHHJV/FSvHerLeYXDst22rxzoLgxA6rf8zZw+TW+lIVZIhgXTcFG
	 4Jz5Qt8adpb1UI1EkjOqCipdCXWRDaZ0jf7VTd59MEYgSUxlSfXcECUyv4XnAmAhsRrSC
	 d1GLxBSmIW0s/y5enkUBQAb64HvrjzJc4DnC6MnTzgoKNjn+Dig82/Esp9NKxKGttffaa
	 YYO1oSNM6jaTWE9dSdezjvif1ngfe5P9/DXP9Jxb/YVPsfJmmcc5mOVh1Q5fzyA8A9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=NSxAEnH7;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C44606A33F
	for <linux-next@vger.kernel.org>; Wed, 16 Dec 2026 02:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C44606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=NSxAEnH7
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2374250eec.0
        for <linux-next@vger.kernel.org>; Tue, 15 Dec 2026 18:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797388218; x=1797993018; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JU5+WIrEzo/YYFt79JPHksn2sHf+vHYkNNVQOf6u48c=;
        b=NSxAEnH7wgCQ5cJpjEuktahQmUUtq00jmRuLz+BANICr2dkMYTN6HSPKKstPNLWuuR
         DVKv+6DzQ5dOuHH14vMRqRa3/nsR4XxhRzPf5FI7lUB/WTqne3PGUS6hR5UM0ioN02+0
         O7CH6zquGQj3js/KtTZMhFtGK+MET024Hp08PcDvq3Orm5Dd4W3m/yop1QI2CFh9RnEF
         ayg8bNNWW6c2PhvK3FUGW9j154SOLh+RQ6AYVCBAWMuDm6m5atiVorBdZBMmighKzV9U
         UngEBTF6lrWMaJokupEVzZHSTZOZNx90OZuSQmUy/IXp+BakwaNJoEfrfcdQ3xoNKMJs
         /SFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388218; x=1797993018;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JU5+WIrEzo/YYFt79JPHksn2sHf+vHYkNNVQOf6u48c=;
        b=l9aIZfYsUBvT8qyokr2NdFQABVdPNTRkWFDYe7ZNODoNpr4WIwuhWsi+evei26MW8u
         a+2wFZ0aDH+J6WwnKlz01RgaW4fXMGWUEcDbVrpygH1khzYH/QUmZ0p8hWIzXSeMjDh8
         7S+bTWirSL9EysbXOB6TIH6m2HqFoefXKGSRKkEa/sdMURley5Re5D4ZaGnd99Pxp5xU
         0uCglsS3Veh1W8zMIeNyc0k30CDsT1OdVAR9S/DqZGna4E06IdUcEXGyPxC4TNtDJa7g
         uOJFD17h/2kwMFbxWFFKWlEvVvmEZMyp/TCbfc/Ui5rzWi785X1JqvHiXR+Lz6/bV8nF
         WVQQ==
X-Gm-Message-State: AB4q+uGfe82jOD39zwrWOPCm14u4IRDdCgD90xFC8VC18G52MhQT1/or
	/rsnKY5N0bacQKdm6nXiYD9zirzMmH+eaf1+hfbrGKwhj6KmmZRsjLn51/cwEXUHtSIv+puumwP
	8Vzdg
X-Gm-Gg: AZFdTZdX/pPWZzUmUvzUrmUSq1nnyiCESse8b/k6hufJ47RP+i5LvS/6TkLLTR1479J
	Q+qTtwuG0y5zU+V9XziXa43O6mJ1J+epl36B/hOQmMKReuJXjON3pLkySgClI2MZ6rZTso5L/7C
	Otsh0K6VnO8ou+uSEXkdPyS8FECAUTdXj6gIkEZc6o2rB//pBl2bIVNeUoGILLfMIZencMrgVPR
	ZZJqsiLgIE9TqeWbD8KGSeSq+5YGexYZbzVD2pR/wsl25Qa8gUUYrkQWhT1xFOZsc65WkFrJD8Q
	CBqyKJcC2uKLJvOzgJLeWXs6wv8lvXYjIGbyC4bbEgDwuJgAh4duzL7A8V4LIwqmDwMj45rMCH6
	SiS29mp7VnKILCblUm7KfdkTLuft3hNDvHLH9W39B7he5OM8DaTaGnrVN+ov6s/3vJfJwgkdSz/
	Ms/XYGxOeSo4vmVRS5XM2RsjK6dpIkRBxkX/gGHke3yJif7vfGzKeTL1Vttvbi6p8Erqg8TTGwo
	qHioYW2bOALS7ui90vTLH1Hw/XpDlWzE4KT4rFhlGtMgD6GHLYGb5tmAPIB/85vw2sQoN2OuC5j
	o+/6NEToH5IbnUOlJY9SvLOmvmzr55woz8rBUucaYmc=
X-Received: by 2002:a05:7300:30c8:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38a5744ff0fmr882273eec.4.1797388217398;
        Tue, 15 Dec 2026 18:30:17 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30a7csm8126846eec.17.2026.12.15.18.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:30:16 -0800 (PST)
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
Subject: [STATUS] next/master - 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 02:30:16 -0000
Message-ID: <179738821616.283824.12875260970478384917@9d4d863af3b0>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/25e3826fd0e2526f64bf8b664a2da5ea970c2ef0/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
origin: maestro
test start time: 2026-12-15 15:58:40.013000+00:00

Builds:	   73 ✅    1 ❌    0 ⚠️
Boots: 	  189 ✅   19 ❌    0 ⚠️
Tests: 	41955 ✅ 1897 ❌ 6922 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b217f551849c4b87225d1ef
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b217fbe1849c4b87225d6ba
      history:  > ✅  > ❌  > ❌  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b217fd01849c4b87225d732
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.breakpoints
      last run: https://d.kernelci.org/test/maestro:6b217f1b1849c4b87225cd5e
      history:  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b217fc21849c4b87225d6c9
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b218b2e1849c4b872266264
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b218b2e1849c4b87226623d
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.breakpoints
      last run: https://d.kernelci.org/test/maestro:6b217f191849c4b87225cd5a
      history:  > ❌  > ✅  
            
      - kselftest.breakpoints.breakpoints_step_after_suspend_test
      last run: https://d.kernelci.org/test/maestro:6b2198001849c4b872277e8b
      history:  > ❌  > ✅  
            
Hardware: sun50i-a64-pine64-plus
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b21a2621849c4b87227be7d
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.alsa.alsa_utimer-test_timer_f_utimer
      last run: https://d.kernelci.org/test/maestro:6b21a2621849c4b87227be7e
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: sun50i-h5-libretech-all-h3-cc
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa
      last run: https://d.kernelci.org/test/maestro:6b219c831849c4b872279ff3
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b21bd601849c4b87228dabe
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.alsa.alsa_utimer-test_timer_f_utimer
      last run: https://d.kernelci.org/test/maestro:6b21bd601849c4b87228dabf
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b218cbd1849c4b872267f90
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-02
      last run: https://d.kernelci.org/test/maestro:6b218ac41849c4b872265bee
      history:  > ❌  > ❌  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: defconfig+preempt_rt+x86-board
    - Architecture/compiler: x86_64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b2187df1849c4b872263263
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b218eb01849c4b872269bb2
      history:  > ❌  > ✅  > ❌  > ✅  > ✅  
            
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b21d9511849c4b8722a28c2
      history:  > ⚠️  > ✅  > ✅  > ⚠️  > ✅  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b21d9511849c4b8722a28c0
      history:  > ⚠️  > ✅  > ✅  > ⚠️  > ✅  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b21d9511849c4b8722a28be
      history:  > ⚠️  > ✅  > ✅  > ⚠️  > ✅  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b21d9511849c4b8722a28bc
      history:  > ⚠️  > ✅  > ✅  > ⚠️  > ✅  
            
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b218fdc1849c4b87226be76
      history:  > ❌  > ✅  > ✅  > ✅  > ❌  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b217f041849c4b87225cc51
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b2184261849c4b87225ecdf
      history:  > ❌  > ⚠️  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b21869d1849c4b8722628b6
      history:  > ❌  > ❌  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b21869d1849c4b8722628b4
      history:  > ❌  > ❌  > ✅  > ❌  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b217f061849c4b87225cc81
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b218caf1849c4b872267a39
      history:  > ❌  > ⚠️  
            
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b217f8c1849c4b87225d518
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b21944f1849c4b872270c80
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b217f101849c4b87225cd34
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b2186071849c4b872262394
      history:  > ❌  > ⚠️  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b217f111849c4b87225cd3f
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b2184be1849c4b87225f203
      history:  > ❌  > ⚠️  
            
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b217f4c1849c4b87225d1cd
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b217fcd1849c4b87225d70d
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b21898a1849c4b872264c81
      history:  > ✅  > ✅  > ⚠️  > ✅  > ⚠️  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b217f071849c4b87225cc91
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b218d251849c4b872268586
      history:  > ❌  > ⚠️  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b217f121849c4b87225cd45
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b218de21849c4b8722693ae
      history:  > ❌  > ⚠️  
            
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b217f4e1849c4b87225d1d3
      history:  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b217fc01849c4b87225d6c0
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2198871849c4b8722785b9
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b2198871849c4b8722785cb
      history:  > ❌  > ⚠️  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b21a00a1849c4b87227b119
      history:  > ❌  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b21a00a1849c4b87227b118
      history:  > ❌  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b21a00a1849c4b87227b116
      history:  > ❌  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b21a00a1849c4b87227b114
      history:  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b21a00a1849c4b87227b112
      history:  > ❌  > ❌  > ✅  > ❌  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b2184131849c4b87225ecbc
      history:  > ❌  > ❌  > ✅  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b217f471849c4b87225d13e
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b21821b1849c4b87225e320
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-04
      last run: https://d.kernelci.org/test/maestro:6b218cbd1849c4b872267f87
      history:  > ❌  > ✅  > ❌  > ❌  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b217f051849c4b87225cc7e
      history:  > ✅  > ❌  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b218d381849c4b872268821
      history:  > ❌  > ⚠️  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
