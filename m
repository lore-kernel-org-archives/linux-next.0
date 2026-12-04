Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351440;
	b=ZDkViOuRjtIyjfSNc5+JaPzvvTQABlDeSVeHZ/2OPVuCShabYtyOBJin35DvIJQqY7Rs
	 yaWAdSb+ewVCAGThZs99j1z1bLY/v14dIth642p0WkC8otlIoMXP1tKfSJog8xcopws6M
	 Levkw+lV0wkbKSx8hekfj0v5sT5wXtAL7JE8BpqkU6xCGlEN2Ph+xH7KcRtOLy7JrLS/7
	 fXlP1Cg3qXKUqg9JUm8+a69DxSqY5AOWPZsuk2rXDHSwERa3CDSNWYDV1o36n1Wr88wfl
	 GHu0qS2DxZtv9S9N3f84YvBPc9mcw78ZOx2YQwz5meoWO5J8c1NTOWWwjHlazPqKLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=a6Tyqyzh/CS8w5B5n6GDRDLP5Lgbp9EXOXSXNPVlAlM=;
	b=hlWYRGwBq6kCxAr6+DfnxoowoL6Wh1pYM2bmRztp1MjjfX7beP553WxxYXDQ+OGI6hwF
	 fz+RXoxE2u7B9bibbukQartASmCZPwTibNNC2xcS05pca34foagi+E4UF/6R8/Roq6BYg
	 sVgWQo6Ti/2PuXXkBhT6LF+3HFAyNG64qdTGJJoiBmCCm3b9g+6cNOsDfXwWWELv59pP5
	 wkCq2DwdYEGyUHoFVJOMn3fMX+MdkOCEpeU4cxyA67z2eYbS4ByxaJF8TLFdPuoZjPQvN
	 3PRMxrarsO9kBxHJz0IWISEEQ/wAob3saVpC/wwsI7K+ljLIdK96Ig3g520hsSs8lEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=jDrDqZYk;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC7F606A322
	for <linux-next@vger.kernel.org>; Fri,  4 Dec 2026 02:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC7F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=jDrDqZYk
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso1180321c88.0
        for <linux-next@vger.kernel.org>; Thu, 03 Dec 2026 18:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796351439; x=1796956239; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6Tyqyzh/CS8w5B5n6GDRDLP5Lgbp9EXOXSXNPVlAlM=;
        b=jDrDqZYkf6I9vATJ4tl8gkxFWm40QsBMtGoMXp56pYkM3DZRUxYs9QEhnGzugimluU
         lXkEe3oiLB+RSqmzbTydmlUcA8njVNVOXUsmHcUsIbVql+4ah31F0HYo3tJMChpgjIfI
         GIsncE5cKheR3eHbs2LoUMkcTfXEbGSfZlCrLAMYv5nDLowrCkmlhkX9n5LgdiHtiYNj
         1g5JQJf3igoMZb4nqBjFJT7xnnBKN4emkxrTeOnL497yUQb+OzuX3AiPCRTwtshWVD2Q
         3cjkPciMNrlR7WW8DtfM4XzC3WsTN0+3uP8BTYBPEZSNfTyCPJtkM1LLxcTRgPgELuRs
         5PUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351439; x=1796956239;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6Tyqyzh/CS8w5B5n6GDRDLP5Lgbp9EXOXSXNPVlAlM=;
        b=rQvc9N29eMnaueXvze/BtjCQVJNmSaTteKvavjUMfk7sXiRUFOEF08RzgBvRuQJ47n
         FG+G9yMGd32Gzi3kwm06bGwITx199lwE1GExSK3rIe7Tpysxwf9qu5zHEgKpTJalyTlw
         43jxx45kB8FrOhR8/6tzeL/OqxYN5GebMY0JGjYU0DvORAUCe8qEDWfK3eXbOj9jkwpR
         1iDJ5MsA3l80bAdlfQRUOdSpRJnIq1C0x6kOZ3rAQew0dTZiEUa2JPKwItT8VmiR7eVW
         PIwiFxueNh4/ErQ2+Y50aHJrOhOho9HEjPHDjii/9DxvZ9fX3Ygr9P6Fpoq1cj1EgItc
         ALiw==
X-Gm-Message-State: APuU4Z9w0QwhtOaMOtWaOtc2ZR2rNw+bNpBhRAgHNcGrlEMOMK304WtI
	hcMRvg+wuabiJ7AOkGnUrAJHuvIgk8SkUOaL1qMSeT8TjikEUnfZsrWzDrApMOy/NKmSsB+UmEn
	EsEMd
X-Gm-Gg: AZFdTZfsEyhfHcwZ4DUtOqFV5tk++96GNXc45n60+xPpt7I7K3sfkwWkc/vysA5T1yu
	2A2xi86216+Z9pM1+/zfZLHjw8PaZaf4uWq4ffjpKBFkQdB9Q0HHBmfemM+lwrA/XhKCPmZ9gbz
	rCJ6TemZ7SfqxQEC8Fc/BCcxV1/FZH5GsIMjRP+cEn/XyVUsLugfoKXoKX9U5GFXMi6jS7kq0Om
	hk7vg3r/bns6RtqH1E4zuc8MoM8IbrRtaklnwP1KP9rSpDDHY8kjQkY5BQxdjjIOLUR99frPq+k
	JHWxhWSXL65xjCTGjJZruMHK51v4QOZsvRsChdmuh82/gubOVMy3MvhcbSrAGlAZ8v+aMoGEB+6
	fkM/cUopJGkiXF+osf+ir/lvwjia0o1TB6g2S2EU0D0ZLZw6ccxFO7WGvXm+7O82ZHQzAqaR/d3
	vs4nXqPMM4X+dQASahjYK6MvEfQ9KIuq4VyqCSPBbAtc2SsadOmibI88Cgq1zjYtfF47kBXy5HR
	mLxMqwOuyeAGJZiVAmKkIMLF1cwGmJHOPfNOP9HhPCGJ7PSWMXSZo/cKSjOSNzJOpqcIYwTE7Nh
	MfT2h5bCFxVXQRUfwkGbkQ==
X-Received: by 2002:a05:7022:1504:b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5d70e90ddmr983485c88.23.1796351438779;
        Thu, 03 Dec 2026 18:30:38 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm2458356c88.15.2026.12.03.18.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:30:38 -0800 (PST)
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
Subject: [STATUS] next/master - 0b5bb03d26a268f2606e3f574b277a1105136328
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Fri, 04 Dec 2026 02:30:38 -0000
Message-ID: <179635143794.559941.12622299547503061096@52d83ede7c60>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/0b5bb03d26a268f2606e3f574b277a1105136328/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 0b5bb03d26a268f2606e3f574b277a1105136328
origin: maestro
test start time: 2026-12-03 20:06:33.601000+00:00

Builds:	   71 ✅    3 ❌    0 ⚠️
Boots: 	  173 ✅   19 ❌    0 ⚠️
Tests: 	37513 ✅ 1594 ❌ 5024 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: purwa-evk
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ring-buffer
      last run: https://d.kernelci.org/test/maestro:6b11da781849c4b8729c8fa5
      history:  > ✅  > ❌  > ❌  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ring-buffer
      last run: https://d.kernelci.org/test/maestro:6b11da6f1849c4b8729c8f5e
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b11f5971849c4b8729e3116
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b121d3f1849c4b8729f0928
      history:  > ❌  > ✅  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b11e09f1849c4b8729d1d9f
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b11e09f1849c4b8729d1e38
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b121d411849c4b8729f09ca
      history:  > ❌  > ✅  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b11e9f31849c4b8729d824b
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b11e9f41849c4b8729d82e5
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b121d4c1849c4b8729f09f8
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b11e5f31849c4b8729d5286
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b11e5f31849c4b8729d531e
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b1221651849c4b8729f4325
      history:  > ❌  > ❌  > ✅  > ✅  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b121d401849c4b8729f09c3
      history:  > ❌  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b11e9c31849c4b8729d8097
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b11e9c31849c4b8729d8134
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b121d421849c4b8729f09ce
      history:  > ❌  > ✅  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b11e9691849c4b8729d7ccd
      history:  > ❌  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_typecast_and_percpu_access_syntax_validation
      last run: https://d.kernelci.org/test/maestro:6b11e9691849c4b8729d7d65
      history:  > ❌  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b1204121849c4b8729e9ee6
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.futex
      last run: https://d.kernelci.org/test/maestro:6b121d461849c4b8729f09e4
      history:  > ❌  > ✅  > ✅  > ✅  
            


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b12215e1849c4b8729f403f
      history:  > ⚠️  > ✅  > ⚠️  > ✅  > ✅  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b12215e1849c4b8729f403d
      history:  > ⚠️  > ✅  > ⚠️  > ✅  > ✅  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b12215e1849c4b8729f403b
      history:  > ⚠️  > ✅  > ⚠️  > ✅  > ✅  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b12215e1849c4b8729f4039
      history:  > ⚠️  > ✅  > ⚠️  > ✅  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b11e09f1849c4b8729d1e39
      history:  > ❌  > ❌  > ❌  > ⚠️  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b1221651849c4b8729f427d
      history:  > ⚠️  > ✅  > ✅  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b11e9f41849c4b8729d82e6
      history:  > ❌  > ❌  > ❌  > ❌  > ⚠️  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_clock-controller_3d64000
      last run: https://d.kernelci.org/test/maestro:6b1221121849c4b8729f3eb8
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b1221121849c4b8729f3ea7
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6c000
      last run: https://d.kernelci.org/test/maestro:6b1221121849c4b8729f3e94
      history:  > ⚠️  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b1221121849c4b8729f3e80
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b11e5f31849c4b8729d531f
      history:  > ❌  > ❌  > ❌  > ❌  > ⚠️  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b121f4d1849c4b8729f3250
      history:  > ⚠️  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b121f4c1849c4b8729f31a8
      history:  > ✅  > ✅  > ✅  > ⚠️  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000
      last run: https://d.kernelci.org/test/maestro:6b1223201849c4b8729f4ed3
      history:  > ✅  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b1223201849c4b8729f4ed1
      history:  > ✅  > ❌  > ✅  > ❌  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b11e9c31849c4b8729d8135
      history:  > ❌  > ❌  > ❌  > ⚠️  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b1222531849c4b8729f4926
      history:  > ⚠️  > ✅  > ✅  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_BTF_event_with_typecast_and_percpu_access
      last run: https://d.kernelci.org/test/maestro:6b11e9691849c4b8729d7d66
      history:  > ❌  > ❌  > ❌  > ⚠️  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b11f5911849c4b8729e310f
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_506a000
      last run: https://d.kernelci.org/test/maestro:6b11dc471849c4b8729caa42
      history:  > ⚠️  > ✅  > ✅  > ✅  > ✅  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b11df081849c4b8729d0f40
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            



This branch has 2 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
