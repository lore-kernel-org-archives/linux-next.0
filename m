Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092233;
	b=K/xA12yv+NOrw/xiDwS5YY/4VJmgkvY1af8b5f3P3XxAlbSSYDtdzk6cLc8IPFi8Dw0T
	 YQ3sC/USLDvpi7dWv2fIyGXTESZYMZMEdMrukM7u2ywiF/zFtgdyHW037Y6B2AlFk76CM
	 gvwTK5ZnTazSPxmiF2vJ7h/TCLA/ESgAf5QsiJ8OLfflZtaK70e1Qcl66PXKxK1ru1X/R
	 yvWt+XYqkE2rWbvz7RxgJ11FJjxiUZHSndB/M6dJQ/PZogfyWb9KsXKsfOnskfHTiv3H8
	 kcWp5pFHo8vbWbXdQhGX2QzebsCZpaXvYEjliOzW0vB01ACjrJJMxWHoF5KAmn/qdgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=OBYb5W93JpTWJCuEzqV9rEdzgbb0StSA1QLrwfBw+f0=;
	b=MjjRjvrq9C7hh7Ssz4bPz9/hOOSgHitfZJpVaNhepnuDw4mx+7Txi6XBhR4Y/p3V0ZP+
	 Bto5FjGbxc1WBgLiURskusq+VcLui7U+01j0s8kdAMI+Aaxxf2a4NjMrLQAUN0Xq4MRKr
	 4iLtdB2gNmq5uQFZP0mU4rTdvtCpAMNcAF2TbnI+xdo+Tf3GxDDdYrrx1IOsK3J9aexde
	 mFK0dHVvxSOahAobme6EerY0sLG3BfjJBY1crf9wdllUE8RQ1NqHil7nYVF6c/Iui14wA
	 ZmHynwVydH6Z9AZB0aKqtNLJBIxZS79vDXxoXsKWs/8c5P+hSeQREbemBYkYdVHNRDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=dVGFGheJ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B505C606A329
	for <linux-next@vger.kernel.org>; Tue,  1 Dec 2026 02:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B505C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=dVGFGheJ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so4636062eec.1
        for <linux-next@vger.kernel.org>; Mon, 30 Nov 2026 18:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796092232; x=1796697032; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OBYb5W93JpTWJCuEzqV9rEdzgbb0StSA1QLrwfBw+f0=;
        b=dVGFGheJ0zVDjsw2AKbx+8ehldi/mYvRt21Hzh6xEJ9Zp1Y2Fo9DI6hFcqIx8jU48f
         8HmIbr0b8wqR+5qG9BaZGNM9Bs6/UVUMTpaMBaxXae8QabE7Nc/bpPoyZkLMtTxjqXIm
         Mi8EMaL3HCBfM0uknIL5B8NwTfsOA11PJbY4ows+7SwoF8OZiBXmeVEdlzm6+ZUDKeIc
         HnlI3wUo1Yz+T0zk/u5w9Pp5oYxn0fUi8Kn4NemXDVQP8UOX+4vlPlpidppD+xO4g1Yi
         hMjyR8slscNMApH81id6JJ9Ov23QxUu3UDFgzpWM8AoQSa6EvJSJRBNPIoXCi/uZQOBA
         SXMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092232; x=1796697032;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OBYb5W93JpTWJCuEzqV9rEdzgbb0StSA1QLrwfBw+f0=;
        b=uxWqp0fN4XoKOy0KubYKpEecKnU3WR+z5VnGplyhC6T0r6hgwJo2Gp9CPp0Cf4PKoz
         eyOdXNb5QpSZmKhGLLHOSRl/HA/lbG7FmZ50XbPXAJEwftdtqN4dzRc+zDZOjyGxcFyo
         l34U03zFgvWltS6JBA3F5uU0Q+gUikboPi+IofVvKvpd5w/qQ4zLHFTDsNB5QlMJeK+4
         AnHOscCkLdPbzAMLRwJUqV7Nvimc2UybTk7cSTtkE5bN7kiYsvzLTTFdn3SeA1D3SIkM
         n7dHauSyFK71cOFYVDkd5c/aeesRLoMJITMAQZuR3PpxNx7ZmgK6nD6v3wb0rr+O+58D
         rBNA==
X-Gm-Message-State: APuU4Z8qoQXVrSMacVqOQ2CzD5Klf/XUial63cBQTAoW+ZWsqj4xCVZ2
	ZDxs9UkZc7WPEqzX1auUzYCTos0UztAIkpQxSseh1A/HisoRThFamCzUMP5OcZXlpxPczjVtZrL
	LEGjd
X-Gm-Gg: AZFdTZceMdddRV1ZwzcaaI8c7WVv7u/CEdzlP/gskcDcTHvrgCN4mcd0RHM6VstDJx/
	u+U0nk3p1otU57fadJlRhVOsg0mUCjCzTbRjlySOQzX/dZqgsXKKMz2vCGvW0yHqYQLGMaowpXx
	Xokfs9uiToeY94T9ZD8n+O6+VtBkLZppX4ownObALh+TWr+bGUEUwNR9aOVWkAspjxsMSVQTLCu
	mx5k4sEUOI0UugG1fKMWkSEC4vKOFA4GqSlmTYZYrqdC157AzlvleYNzXR0TjBujN3phBB3lwf7
	BYhOpzoWbXMQume1Pdlns2sGAtDCnOby/PvBAu8CbADs/KqTLCP6PtG95X3z6NPW1mbw60+j1yT
	MbKJhR9nBs1dNnzRVyIDht0rCBCr2W5ubrATRG0fdK3l/rIuGy8VuKIoSc4t4drrNwGudsCUpWS
	cjfzq30K10TpEQsnCD6cWjtsaRCJpoyQlCpGMTgIW+yPBkyHoOg0O79hlmRdOiYZTYvoynJDiXb
	aXsBYkVl254xH4mylv3I4Z/JAg6dU+JbAQVMNbo0+h0G5Dyr6SPy/HWHsiB1Q7dAGNk08He8tCm
	V38Q/ZzF3FvlPSC93SH+Uw==
X-Received: by 2002:a05:693c:60d4:b0:360:5f7e:2eb9 with SMTP id 5a478bee46e88-3857111f65amr38444204eec.32.1796092231372;
        Mon, 30 Nov 2026 18:30:31 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm130269802eec.11.2026.11.30.18.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:30:16 -0800 (PST)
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
Subject: [STATUS] next/master - 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Tue, 01 Dec 2026 02:30:16 -0000
Message-ID: <179609221598.397729.17894739779339509530@52d83ede7c60>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/253f86660c1f882fbf554db5eaa34bc5d66dc7e8/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
origin: maestro
test start time: 2026-11-30 19:20:48.428000+00:00

Builds:	   66 ✅    4 ❌    0 ⚠️
Boots: 	  197 ✅   19 ❌    0 ⚠️
Tests: 	39938 ✅ 2283 ❌ 5541 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b0dd99c286e1965ece89756
      history:  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b0de3f4286e1965ece93405
      history:  > ✅  > ❌  > ❌  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b0dd966286e1965ece89558
      history:  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bd0000
      last run: https://d.kernelci.org/test/maestro:6b0de0cb286e1965ece91824
      history:  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bd0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b0de0cb286e1965ece91822
      history:  > ✅  > ❌  > ❌  > ❌  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.efivars
      last run: https://d.kernelci.org/test/maestro:6b0ddad8286e1965ece8abc5
      history:  > ✅  > ❌  > ❌  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b0dd99f286e1965ece8975f
      history:  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b0e18cb286e1965ecebae63
      history:  > ✅  > ✅  > ❌  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: hamoa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_event_trigger___test_poll_wait_on_histogram
      last run: https://d.kernelci.org/test/maestro:6b0dfd62286e1965ecea5309
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.breakpoints
      last run: https://d.kernelci.org/test/maestro:6b0dd928286e1965ece890b2
      history:  > ❌  > ✅  
            
      - kselftest.breakpoints.breakpoints_step_after_suspend_test
      last run: https://d.kernelci.org/test/maestro:6b0e0ac1286e1965eceac5f2
      history:  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6c000
      last run: https://d.kernelci.org/test/maestro:6b0ddd5b286e1965ece8cfca
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b0ddd5b286e1965ece8cfa4
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b0ddd5b286e1965ece8cfa2
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0_wifi_0
      last run: https://d.kernelci.org/test/maestro:6b0ddd5b286e1965ece8cfa1
      history:  > ✅  > ✅  > ❌  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0deb54286e1965ece97a48
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6c000
      last run: https://d.kernelci.org/test/maestro:6b0ddfc6286e1965ece90db5
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b0dd9dd286e1965ece899b4
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0ddc87286e1965ece8c3e0
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b0ddc87286e1965ece8c338
      history:  > ⚠️  > ✅  > ✅  > ✅  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b0ddeb3286e1965ece8d777
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_read
      last run: https://d.kernelci.org/test/maestro:6b0ddeb3286e1965ece8d7a4
      history:  > ✅  > ❌  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0ddf03286e1965ece90663
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b0dd9df286e1965ece899bf
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0de0cb286e1965ece91843
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b0dd998286e1965ece896b4
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-readdir-churn
      last run: https://d.kernelci.org/test/maestro:6b0de37f286e1965ece931cf
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-readdir-churn_proc_readdir_remove_current
      last run: https://d.kernelci.org/test/maestro:6b0de37f286e1965ece931d0
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl
      last run: https://d.kernelci.org/test/maestro:6b0de37f286e1965ece931d1
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_write
      last run: https://d.kernelci.org/test/maestro:6b0de37f286e1965ece931a9
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.timers.timers_set-timer-lat
      last run: https://d.kernelci.org/test/maestro:6b0de6fe286e1965ece9613b
      history:  > ✅  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b0deb46286e1965ece97992
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.ring-buffer
      last run: https://d.kernelci.org/test/maestro:6b0ddb16286e1965ece8aed5
      history:  > ❌  > ❌  > ✅  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_506d000
      last run: https://d.kernelci.org/test/maestro:6b0e116f286e1965eceb1b65
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ring-buffer
      last run: https://d.kernelci.org/test/maestro:6b0ddb0e286e1965ece8aea0
      history:  > ✅  > ❌  > ✅  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_3d6a000
      last run: https://d.kernelci.org/test/maestro:6b0ddd2b286e1965ece8cc72
      history:  > ⚠️  > ⚠️  > ⚠️  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b0ddd2b286e1965ece8cc5e
      history:  > ✅  > ❌  > ✅  > ✅  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b0decbd286e1965ece98937
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_gmu_506a000
      last run: https://d.kernelci.org/test/maestro:6b0df1e5286e1965ece9cdc8
      history:  > ⚠️  > ⚠️  > ⚠️  > ⚠️  > ✅  
            



This branch has 3 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
