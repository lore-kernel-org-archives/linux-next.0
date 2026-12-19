Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647414;
	b=k2rDnwhtnEmi2sFLpjPfVW/0GH+NSig5qxmRyYOO6PcMM1tbir4dSYY5WZSyyUa801Ic
	 R74lmlum/CbC2OusJoLg1czjWIYOX47B60R0eC8ggX1i2VPCA139fzKsR0OLyVug47yhQ
	 5YTbB+dQBkNbKmjm5VYBCuXcev/LANtigVrpD1c+siUdlg2bRhW5P81yK+wazlWqjlkVU
	 PZ6xfvcEnsBALZcUijcmmJiiPD2e7ETF/Ykm3GNJP9SxpESfV1Bb3Q3kLCY7eQ3wJrjTk
	 JAIVc/MojdM2pKvrAvn5lQapPuJibs3ywyCPd18+sX71CMAeaGi7wz0V4+BRn/8gClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=7rIChPOGK2io8bk9gjotPRx3Wiw1vD0ihQ1Q7M9/uWQ=;
	b=zqs6wkEMWgT8IQq9AKp5sgo68P2F+SUmWNTmFHKwFKHdJMQCaaZj++KsAHUaUqv/W3Z5
	 /XJU57k1/ETr/qKw2c9afq1rIBDwwzXXBNZ37EO5RMwpav8eNnSmwmswac0it7JveYrCS
	 OK82j5Y8wAvpUIoDX/YZzYDp1e4Yw5rxRUEON8zuVEsv9eXT2Sb0g6YzzxcwXZSVwno/Z
	 ZlRe7/y5uXDyEQnPb5Ni/xazKo4o6k4RM2cMPmSlV4/KIOxHMHVXfPmNg27vt/t5PZ8eM
	 6k9jqSy21laiH7Eb8oZgYmc3HrkpAq0BM0H6DmyAOPYij8v0XCXo6bqLf/QK3kfefZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=LYSRytmo;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02761606A32E
	for <linux-next@vger.kernel.org>; Sat, 19 Dec 2026 02:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02761606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=LYSRytmo
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a18d15c4cso4050618eec.1
        for <linux-next@vger.kernel.org>; Fri, 18 Dec 2026 18:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797647413; x=1798252213; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7rIChPOGK2io8bk9gjotPRx3Wiw1vD0ihQ1Q7M9/uWQ=;
        b=LYSRytmobPQjVUJaUs+31WJW46JN/5VxM/exJiZeIvNKBjdHFwFr4bJCvtZo61NyDU
         0FutKDIIsT14aL19b8WCBIXg5kdZL53+KzjzwUGmsn9D6bxTR+C4mOx4kJRUNrW8EDa8
         i/4IT1N+JSVv4Onwb4bqVg9dfiFUJBTn0jbMlduM6h6OxWCfvs/PKpPIK9e1JpRdRKxF
         xFFxeKDv/QfvlfjhsCNvl+R6w33wzeH6UtNaTaMsfJWdZP882pGN2c3IL57sY1g1iwyc
         xWemGWdkfrV7EIcTAMPmNud5/xNTbcKK29u7Sk2mD9ylc7tyYrhx8wbKlZMXOUpO75zX
         52bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647413; x=1798252213;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7rIChPOGK2io8bk9gjotPRx3Wiw1vD0ihQ1Q7M9/uWQ=;
        b=GDqCviAWoHkOTvN6t3SpnDFUx9o3Cp+hoDKdBeI99ewMVYdR1fVBCEKmTfi6y0ql+Q
         IW4+716V1F2T6KOlI5L76Pacwb/VqUMpr4nOMDljOg9eaJTM4dU8aY5YXeeuYjKV/iG6
         o8YKsOOlviVjtClPjWd34AsWz1Phiz2iHl5FyO44p12nqxWJLPRXcI6WEvx6JGxaFlZU
         EHeZs9wtyYoFF8RUkXOtE1DwkVdyidscAS8a3dvdhM65AawG6/C46grrOrIoRr34j+FQ
         r+WOF3NB0F9Lqb1OxEOqgpAmUalGdE5rqVc4UdxrpyV3D7ehsOs9nRCRNlsGWoyJvWSX
         4Hlg==
X-Gm-Message-State: AB4q+uFMZSjTmMjnUeWu/5F17STuF20r4vh9YZPvJrNMlPkzdy2QugwA
	2YLQp216lfXDNs2WNsREMnyuVmLHZPB0ufJBQZyQp3GOZctv22B+e/EihqfBP6LXA8U=
X-Gm-Gg: AZFdTZeSMoZplKCP2S9A7CsCkAA/P3HWihcuzgFbXjYZC036aZh6+dYYghK2RQ0vvr7
	n++vnj3tTEXq2LLAQ9GE4tddYpJ9ayBxIkICe4Iiqdk8/cpxyMAVSBTnja42TLmRymZXW2Ft2A1
	qHxX0rHRpipI2VsD2ftlvnI9EhCap/ezof7HyKg7DgzTigYnKOkAWf849WQv5ftrvgRkE2GpWkz
	T+jXS8NuQ12MabuxXPG7iMZp2WYqBQsbaSS0RjRprDiv/WR91gUONz70WWDoyCIpQO9HeL2G4/7
	vuc1EWcucRrFkHmF0nSTwRGSZdAL8/+Q9yBPRA1+clVEt5sdVFgXAY6yhDmYQM3cA4v85pVxPfT
	nvFY7fZS8JA+CU61ZZpuV/RwG6mCWv2CkMhzdZM2OCy2FcZ3MhyB7Qv92h455FvjvzzzXc5yv5b
	1mrZnarMrLs8yIK+bWYZafSIUXV+PFyeAMr5DDgWZRfnz4SFJPGhMcU1qqz3+DGqZJzYNykqBuf
	YCFmxHarhnvODy18fa+d5uVlwrf8qdTgK5INoNpAlBjaGLPj7SHCOra6whQbt76LfLvWiUVedui
	1kW/Uftuo4eLBGfhcTTFvnuOR8k9J2mQMavn0XPIiCQ=
X-Received: by 2002:a05:7022:b191:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1c14e40a652mr631806c88.5.1797647412756;
        Fri, 18 Dec 2026 18:30:12 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm1373875c88.12.2026.12.18.18.30.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:30:12 -0800 (PST)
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
Subject: [STATUS] next/master - 1c7085b7b1c1af7a491a7c8275f02acb853e4045
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Sat, 19 Dec 2026 02:30:12 -0000
Message-ID: <179764741158.446670.12174069707956037974@9d4d863af3b0>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/1c7085b7b1c1af7a491a7c8275f02acb853e4045/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
origin: maestro
test start time: 2026-12-18 17:25:16.675000+00:00

Builds:	   72 ✅    1 ❌    0 ⚠️
Boots: 	  214 ✅    8 ❌    0 ⚠️
Tests: 	35427 ✅ 1688 ❌ 4702 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b2588875032858013489c0e
      history:  > ✅  > ❌  > ❌  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b25a2d550328580134bd2c4
      history:  > ✅  > ❌  > ❌  > ❌  > ❌  
            
Hardware: mt8395-genio-1200-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_spi_11010000_can_0
      last run: https://d.kernelci.org/test/maestro:6b25967250328580134a9bd0
      history:  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: defconfig+preempt_rt+x86-board
    - Architecture/compiler: x86_64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b25749f5032858013465cd7
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b2579db50328580134699fc
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b25884a5032858013488aa2
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b257ae7503285801346a6cf
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b25884c5032858013488aa8
      history:  > ❌  > ✅  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b257bef503285801346ea3d
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b257a85503285801346a1ed
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
Hardware: qcs8300-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000
      last run: https://d.kernelci.org/test/maestro:6b2599c950328580134ad8ac
      history:  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1c00000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b2599c950328580134ad8aa
      history:  > ❌  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b25883d5032858013488a22
      history:  > ❌  > ✅  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b2579825032858013469741
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
Hardware: imx8mp-evk
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.kvm
      last run: https://d.kernelci.org/test/maestro:6b257d60503285801346fabe
      history:  > ❌  > ✅  
            
      - kselftest.kvm.kvm_pre_fault_memory_test
      last run: https://d.kernelci.org/test/maestro:6b258be6503285801348e234
      history:  > ❌  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b257a2c5032858013469e21
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b2579f75032858013469b33
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            
Hardware: gs101-oriole
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b25909c5032858013499efd
      history:  > ❌  > ❌  > ❌  > ✅  > ✅  
            


### UNSTABLE TESTS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b25939f50328580134a3117
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
Hardware: acer-cp514-2h-1130g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b2593a150328580134a3134
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b2593a450328580134a313a
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq
      last run: https://d.kernelci.org/test/maestro:6b25937150328580134a2c73
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b2594db50328580134a6995
      history:  > ❌  > ⚠️  > ⚠️  > ⚠️  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b259b4250328580134b3481
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b25980650328580134ac1e8
      history:  > ✅  > ⚠️  > ✅  > ⚠️  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b257a85503285801346a149
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_Test_wakeup_RT_tracer
      last run: https://d.kernelci.org/test/maestro:6b257a85503285801346a18d
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b25904850328580134993be
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-04
      last run: https://d.kernelci.org/test/maestro:6b25904850328580134993b5
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - fluster.debian.v4l2.gstreamer_vp9.VP9-TEST-VECTORS-GStreamer-VP9-V4L2.vp90-2-15-segkey-webm
      last run: https://d.kernelci.org/test/maestro:6b2590f7503285801349d905
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-02
      last run: https://d.kernelci.org/test/maestro:6b259041503285801349929a
      history:  > ❌  > ✅  > ❌  > ✅  > ❌  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b25958450328580134a82be
      history:  > ❌  > ⚠️  > ⚠️  > ⚠️  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1b40000
      last run: https://d.kernelci.org/test/maestro:6b2598ca50328580134ac8c4
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1b40000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b2598ca50328580134ac8c2
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b2598ca50328580134ac8c1
      history:  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b2598ca50328580134ac8bf
      history:  > ❌  > ✅  > ✅  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b257ac9503285801346a55e
      history:  > ✅  > ❌  > ✅  > ✅  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
