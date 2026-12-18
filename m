Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561035;
	b=jLNnMYFk638x5L63i/YYQtA/ZFTHLv0NaKm1aoJtyBkW7OxB41FfFr1Bts5aOEHt5b5A
	 c4qzpZKMA7V8vqtOiq6lKOfjRIENt5zdfTVDO8y3BOSEZ7UANq30hCeObzouaCFg8X7EA
	 SKK0BBoMy0t4UlNa87UUwRvjYiQqtPWCq26SmiEeeZHH2GxYM5F/UBDO0xZq5rw2rhkM0
	 WAiojt/IqDAi2qRO8O7eDwtBWecWlWHTeOZBlteq6Bz8WeJpdwMgXXgMuVYWhPK+CvZe3
	 rkW5+kWzC1FD64dNizJ4u1EybD2E9uwLzVK9GoeuHuHcEGqYfhgXp4FokFiU8uwCEYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=qWN4yyGJxsrfHaYvlZrrs08e1TITyeCyRp993FCokpQ=;
	b=EdALq/NQhwoYY46iU+M4T/bmFLOBF93SFgEO1deBLCkWmvqGuKNTXO1k08JXP9twBcKF
	 8BMs1/PSr8My7QKPAAP4SFmLgnd/BsDH0HKB3utiuGnSvq4XfYtCAQlMwRiomTb8RyoDK
	 c7WimakU+wcWrUt479Xz0A4kC6AGpKg12TtWE+giaCZc/FzahyqwOaWKEuazEZ+oUHMRF
	 XYfwsVzkBCS8Gd5uUynxg7gHhtq3JydKc/s52yplPWxZh40joIgnBHQveXIQuwCNie/Xo
	 vIES82TrGfUKLzyFkKwBDm0J9JkBTVcz4V4N3cXz5CYy0wNQ0KzXICdXge942OXW+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Nj6c13Ie;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B89606A32C
	for <linux-next@vger.kernel.org>; Fri, 18 Dec 2026 02:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B89606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Nj6c13Ie
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3660810eec.0
        for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 18:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797561034; x=1798165834; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qWN4yyGJxsrfHaYvlZrrs08e1TITyeCyRp993FCokpQ=;
        b=Nj6c13Ie5h6Ht0Ct27Kr9GBaZGrbYVBrERXkbPyvE8EoRPm+JJZu5HpfocTbaFYLLC
         QQxQpUjdY+pP6V+doev/IJSBtjhJWdtwSTKl/BW0Ql2BijrlPSimMh5U44znhRRXrsGX
         phaT5ZnRr/AWkKkw/HYbNVeQZw+kZwHdJobUoitznXSD+6R/HdNixymq3YrE/hanYcMS
         AazslPJ0Z8PMbFxqR+BXZvFD22NsbCAxabfKsgn/X9oVouGnNEMFr1n0Ny126nO+KGzu
         Ceq7cxN+mPwUmwAfnAVbRe2sD4Pzyan6sBoeb8Jd41nUvpxmT1VGYSxeivDwj+TnlPRw
         taDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561034; x=1798165834;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qWN4yyGJxsrfHaYvlZrrs08e1TITyeCyRp993FCokpQ=;
        b=0oAXxFXs44bZKzzhJz1N7gcUGFCTgrIGd4E+XvKG+LHbGFNpGxwCmUl+EEAX1ren4+
         EVxSWHnwCBo5fuyacYnQlnL9UC1wmUYVOAFHcmv6y4dvpEdkqPeSlnXFskOkUc7yvh0U
         FRXAuBk27NTvjpG1L9HR3By8SqwE9+6oAeHUalPBNNtitXtsSAp/XSbu1EZTfnDZhHoA
         y9ki1UvGw53RHjQDCvZcsTcsV9XN+gDtK0/rttoKllCqmTmZfkkjRYAYjhGnYLoxl7sf
         dhq+dtzGV3UTM0WeRwn0HbTuWlYWOMG5eEAfsuu+WYkqZumQvOTawjKUEod7KPjy7DQm
         lEnw==
X-Gm-Message-State: AB4q+uHO4sIDweCxOYAwSRsvg3jou0otpJfS1koaVeApkcFM88qd3lSw
	t1Bq6XLRYzraM+ioOvEN26wdsvl7Kr1rIcST1Ks2J3Y38Gx39Osb7e8Ve4PxNr7uL/3paK+yjnp
	LnW8BVVI=
X-Gm-Gg: AZFdTZdh1g6TI75Xwr8lGcNGVp22skmibbR6x60BbA75iBtHfQpN0e/34XMqe6NVef3
	0YG1s0nsxnCUuyJwzHQ5g3i5FRDWvSvBK7pHykAKpz+v7cVkhp0KqihKe7Ms8gGw8Qr361ucxf4
	W8453DUB8jUhdWa6dODOmxrj5NXfum/j7rNjfGAU9TNkvPgNBqwiTnaXcwlGtzVsvHiVoTti8pm
	T3fcUtbDq7Q9zi00tiIFG3opKp38Qu/zSECaPjOCdB9VgYPPiePV4qs4sl8tRdD9otXxJhv70Qa
	qDYY6Z8VB2a91nVwL0QheZEFxsKXyoiEk0vuN64Ze9FU1wIyRF9DyTJp9x3ZRKTxIHk3CtXiJz9
	KtmisoGTGRs+KWMxs/w/szpqrcOwg4buV1luxRaZfGEkCIknqLRhQO/Pj9Ar4H4mNZIo9bHSPjr
	4T3VHFI7eLSmGK1RuvNInGJtD3RDXl6dYvel866/o1Eetp8I/MUhuBP5GJbtS8JEsN4VcbzUq8x
	v3sT/B5ilLJlwxgw8lUcxmDGlemIXJjCmdnQj87mtEaYfexKws/BjMfDrqdN+J7WB1BWT1gHc4Y
	tqn5On8RUPT+Twso8NhBj2Anw44g5a+n1vSRMdns4eA=
X-Received: by 2002:a05:7301:4593:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a721ec931mr6239568eec.3.1797561033721;
        Thu, 17 Dec 2026 18:30:33 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm14467240eec.16.2026.12.17.18.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:30:33 -0800 (PST)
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
Subject: [STATUS] next/master - 4ec6bc80cce1534fe02ad10f031a47952b7affa7
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Fri, 18 Dec 2026 02:30:33 -0000
Message-ID: <179756103281.392114.7827066308603005360@9d4d863af3b0>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/4ec6bc80cce1534fe02ad10f031a47952b7affa7/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
origin: maestro
test start time: 2026-12-17 16:28:16.825000+00:00

Builds:	   71 ✅    3 ❌    0 ⚠️
Boots: 	  222 ✅    7 ❌    0 ⚠️
Tests: 	47959 ✅ 2248 ❌ 8975 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq
      last run: https://d.kernelci.org/test/maestro:6b2440315032858013391f23
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b2440f35032858013393328
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1b40000
      last run: https://d.kernelci.org/test/maestro:6b242c60503285801336e57e
      history:  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1b40000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b242c60503285801336e57c
      history:  > ✅  > ✅  > ✅  > ❌  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap
      last run: https://d.kernelci.org/test/maestro:6b242188503285801336023f
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
      - kselftest.ftrace.ftrace_ftracetest-ktap_Test_wakeup_RT_tracer
      last run: https://d.kernelci.org/test/maestro:6b2421885032858013360283
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: glymur-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b242036503285801335efcd
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b2420f8503285801335fb83
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: kaanapali-mtp
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b242088503285801335f3cd
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b2420f3503285801335faa2
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b24234f503285801336179b
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b2422795032858013360ee1
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b243e445032858013390469
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b24218850328580133602e3
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: sun50i-a64-pine64-plus
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b243289503285801337b6a1
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.alsa.alsa_utimer-test_timer_f_utimer
      last run: https://d.kernelci.org/test/maestro:6b243289503285801337b6a2
      history:  > ❌  > ✅  > ✅  
            
Hardware: sun50i-h5-libretech-all-h3-cc
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa
      last run: https://d.kernelci.org/test/maestro:6b242868503285801336b1d6
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b24429e5032858013394d8a
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.alsa.alsa_utimer-test_timer_f_utimer
      last run: https://d.kernelci.org/test/maestro:6b24429e5032858013394d8b
      history:  > ❌  > ✅  > ✅  
            
      - kselftest.device_error_logs
      last run: https://d.kernelci.org/test/maestro:6b242950503285801336c111
      history:  > ❌  > ❌  > ✅  
            
      - kselftest.device_error_logs.devices_error_logs_test_device_error_logs_py
      last run: https://d.kernelci.org/test/maestro:6b2443965032858013398995
      history:  > ❌  > ❌  > ✅  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp9.VP9-TEST-VECTORS-GStreamer-VP9-V4L2.vp90-2-15-segkey-webm
      last run: https://d.kernelci.org/test/maestro:6b2427705032858013367498
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2421ed5032858013360744
      history:  > ❌  > ✅  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.ftrace.ftrace_ftracetest-ktap_Generic_dynamic_event___add_remove_multiple_fprobe_events_on_the_same_function
      last run: https://d.kernelci.org/test/maestro:6b2420e6503285801335f907
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: gs101-oriole
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b2439575032858013386e4e
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b243f8a50328580133917f9
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
  > Config: defconfig+preempt_rt+x86-board
    - Architecture/compiler: x86_64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b2423db5032858013362277
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
Hardware: acer-cp514-2h-1130g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b243f9550328580133918a8
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b24474750328580133a21ae
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2421ed5032858013360741
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b242a70503285801336d105
      history:  > ❌  > ⚠️  > ⚠️  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b242c60503285801336e57b
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b242c60503285801336e579
      history:  > ✅  > ❌  > ✅  > ✅  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2421ee5032858013360747
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b2437805032858013382311
      history:  > ❌  > ⚠️  > ⚠️  
            
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b2422755032858013360ed5
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b243ecd5032858013390bba
      history:  > ❌  > ✅  > ❌  > ❌  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2421f75032858013360773
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b243171503285801337a581
      history:  > ❌  > ⚠️  > ⚠️  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2421f85032858013360776
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b242a94503285801336d583
      history:  > ❌  > ⚠️  > ⚠️  
            
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b2422335032858013360987
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b2422b5503285801336120f
      history:  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_usb_a800000_hub_2
      last run: https://d.kernelci.org/test/maestro:6b242ca6503285801336ea5f
      history:  > ⚠️  > ✅  > ⚠️  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2421ef503285801336074a
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b2437455032858013381c49
      history:  > ❌  > ⚠️  > ⚠️  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2421fa503285801336077d
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b24308c503285801337921c
      history:  > ❌  > ⚠️  > ⚠️  
            
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b2422355032858013360991
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b2422a850328580133611e2
      history:  > ❌  > ✅  > ❌  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64
      last run: https://d.kernelci.org/test/maestro:6b2421f25032858013360753
      history:  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b2435c2503285801337ee01
      history:  > ❌  > ⚠️  > ⚠️  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b243a9a503285801338908a
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b243a9a5032858013389089
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b243a9a5032858013389087
      history:  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b243a9a5032858013389085
      history:  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b243a9a5032858013389083
      history:  > ✅  > ❌  > ✅  
            
  > Config: defconfig+arm64-chromebook+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.gpio.gpio_gpio-aggregator_sh
      last run: https://d.kernelci.org/test/maestro:6b24210a503285801335fc2c
      history:  > ❌  > ✅  > ❌  > ✅  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b241eb4503285801335b6b5
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b24275850328580133672b5
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-04
      last run: https://d.kernelci.org/test/maestro:6b24275850328580133672ac
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-02
      last run: https://d.kernelci.org/test/maestro:6b242822503285801336aa76
      history:  > ❌  > ❌  > ✅  > ❌  > ✅  
            
Hardware: mahua-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.arm64.arm64_gcs-uring-worker
      last run: https://d.kernelci.org/test/maestro:6b2439f95032858013387fd8
      history:  > ❌  > ⚠️  > ⚠️  
            

### NEW BUILD ISSUES
- Issue: maestro:bff77b646ce9c24fd3d57ac390d07432718c926e | version: 1
  Build: maestro:6b241607503285801335535d
  Comment: ‘struct bpf_prog_aux’ has no member named ‘exception_boundary’ in arch/loongarch/net/bpf_jit.o (arch/loongarch/net/bpf_jit.c) [logspec:kbuild,kbuild.compiler.error]
  First seen: 2026-12-17 17:45:09.757414+00:00
  Culprit: code
- Issue: maestro:bff77b646ce9c24fd3d57ac390d07432718c926e | version: 1
  Build: maestro:6b24160c5032858013355363
  Comment: ‘struct bpf_prog_aux’ has no member named ‘exception_boundary’ in arch/loongarch/net/bpf_jit.o (arch/loongarch/net/bpf_jit.c) [logspec:kbuild,kbuild.compiler.error]
  First seen: 2026-12-17 17:45:09.757414+00:00
  Culprit: code

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
