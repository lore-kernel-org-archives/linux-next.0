Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869819;
	b=KpEBD+4eIAAFGoMxtHKMLdcTu4VR8AEIwciPk8Uty70ck+5aZFH8Hy/G6KJY4trG+BKQ
	 ZljrVxyUrVeL2kQ7SEsZ0PFqMUe5VgHo5gyBFxKsP2UvfCG3gQPFy1jlFTeKl/FlCjuqP
	 QcbFwu8y0Jd1KNH34oG/qPJSMMHuL98+jx7/7thQF+M+/6jR8WTiQtONwtwgQj8GlRHdN
	 ESxd50yGZwa+483e6RyIfhlDh6om8fZW28hc7wAfqXTxYWKYwJooVVNDyUD9GZR9Miys6
	 nWrb4lll3Po5ijZ4e1BWZzvBJaZrW0x+z4OwHjKTyoQeA7EHm7zQDVnyYrAolMTG2nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=0cVVk7NOzL8Ht/rWE2vFDh92ix+WJVuZ4LcIkRl+ZXM=;
	b=FtBjDgXS177ByEZhv7f0RmEC5dI5QS21naD/iHYI5UAwr4/UCrdJkRQ/H+quuvjS3vmo
	 fo58fjQtsc6lomZBv2nfNa9QYik4rqLDjnIfH/uV38pGReLDSLgXpV77dUyhZdt9h/iSF
	 U1KrQGXTwsCX4h+oea57V/KqK2sf+2kyqxjLKHGSsN8ET6z6PhaU1TuXdLRJ31qgtaRxk
	 l10Uy21084VsiAdvrVtzAxBCAkIxt7FJOLjAYsIJe73ZTrrvN3vA65vimBILER3sPPawX
	 P6SNzjrlhcsBSKAqpYiURwvzHCE9JWWe/UJeMwicb8QeqPDsKQRdGRdMnbwLwtZyEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=IKWBwltc;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EF5606A33F
	for <linux-next@vger.kernel.org>; Thu, 10 Dec 2026 02:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EF5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=IKWBwltc
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so2791330eec.1
        for <linux-next@vger.kernel.org>; Wed, 09 Dec 2026 18:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796869818; x=1797474618; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0cVVk7NOzL8Ht/rWE2vFDh92ix+WJVuZ4LcIkRl+ZXM=;
        b=IKWBwltct3ktxxZrqkT78vtsZ4TxkK5W9QjA+GPtbxlPYR3uinooIK0dBg3ugQEwnz
         NPuzntjxTgrmXJEZITyNCygn7GDKuGkbGI/1dYyU0E1fwlRWvLLFZWCEyT8bDsEiLCMd
         mCf05Tt5PsGUgM/igRwXjiT1lZKeHQdKWFYWqgml8SG96dZN+jyjAYG4RS/t7VpYdXyd
         2qeCBGfVMlBrmps1T+RqW69k9Z1/afF52tHExW8iw9g0H2K+hvH5EX1NgGDaOm5jajoQ
         pf0xT1YUx0tKu/rGKMAHt0DBUpwkpPtGHj7fQOudJNYH4AsI4uyHWpt8YwiQP+h6L1YE
         zNWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869818; x=1797474618;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0cVVk7NOzL8Ht/rWE2vFDh92ix+WJVuZ4LcIkRl+ZXM=;
        b=etig+DpM2NJfiGdPKeM6YG3G7Te3loVLgAkQglss2St+lRcSktbetC6akj4DEg5SX+
         03AlbllXCZhBwJbGykD299ECR4E91bKzgNflxBX8HlzwH0ZgCXO7JvDbFvJqm8kvsSXd
         eLsxVPtCiYbBehtvCEkJgsBMkQc6UgpvGJAoQA4N9g2EF1dRbwKkamIM0BbQtTlRV2za
         WD9WWagc0G95L0fTXdCYyYsvGqDUAvsNs3clcp9TT25SbfpqoDQW1ZkgO1NaYvghVLgZ
         VVHtVLxcbqp6XTmcPEuqtxUTBffOyXJ4yHa9B6yxTrwHoxuhV3K+4a87VgUC5u/fJntC
         Jf8w==
X-Gm-Message-State: AB4q+uH66aNhS7gkk6omPt/kS+tyqkNBWRxUH0rCFNvR9KRvPcd7K8NW
	JPWCJ5isJXnI1n99ZfeL3+7oIQB6v68dBfThDETjHXXjfO76na8pY1CD7vcVtfB4NeKGVVMX7BM
	Qigg7
X-Gm-Gg: AZFdTZcIHdcUT5HKL2v4ntQOA8MwiHlpeXTiMm0cKPA1dgccvqq/Bie8Y3ow4Ev2nQ9
	AUaXE/Vm6DKc/WH6Y5f1vCOstMYfXNf73MedShAt1/qIOvgC6mU2DUUu9QusLmhwL8/1ZTZGNWT
	7O6y5Iv8BSM7A6dvCcmxDY5HBRnZNe5K8kgR8dTk78eValKm4cCHqJu0c8n16IDz+97jDCX2Adm
	9/r1fQESpxf0NprWqb5DjAjSHX3wDffDnWgab66gABRQb85YLQlZoxD7M6oV0pTHNixJ52lQmbw
	08v6yji5T84hUmIJdk3qniYB0vtAmyUfTF+0QdCvLtbsPsE+0U6kPWhRbJVgkk9oD8K7hbcq/vV
	JqQm8ZU/2ltGOno0rKrRgBgUbKgYwq4/NhIedNNYXGjd+dFMbkNq7zb8vEttV0nkSM+9NXIdfru
	3I/M/SVbXtozDMrL7XXhGyRG0gFoQlEvmHnPZ5UiJHDeMSLehx4UXgdmshwE/HjdnKaxCKapvLM
	8h/FKAK7dEgknUxzyRLqW0f9yBQK8he8BuDC3sI6lA9A5FsbTYsj1Kor9LnlADbjTvrV3ZRe0N/
	tMXnvDkrCKguuBJBia/dnA==
X-Received: by 2002:a05:7301:5091:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-389bc354ed7mr4360163eec.19.1796869817588;
        Wed, 09 Dec 2026 18:30:17 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm12081013eec.19.2026.12.09.18.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:16 -0800 (PST)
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
Subject: [STATUS] next/master - 15908e5a31434d8e401f705a065ad534c8a6b22a
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 02:30:16 -0000
Message-ID: <179686981590.12637.6742158345927655616@87d7d9e895fb>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/15908e5a31434d8e401f705a065ad534c8a6b22a/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 15908e5a31434d8e401f705a065ad534c8a6b22a
origin: maestro
test start time: 2026-12-09 17:01:59.061000+00:00

Builds:	   72 ✅    2 ❌    0 ⚠️
Boots: 	  192 ✅   19 ❌    0 ⚠️
Tests: 	40339 ✅ 1966 ❌ 6350 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a5531849c4b872dd3f1e
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a62c1849c4b872dd4a91
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: acer-cp514-2h-1130g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a5551849c4b872dd3f2a
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a6591849c4b872dd4c7c
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: acer-cp514-2h-1160g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a5571849c4b872dd3f2d
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a6621849c4b872dd5106
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: acer-cp514-3wh-r0qs-guybrush
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a55a1849c4b872dd3f5b
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a65f1849c4b872dd4e98
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: acer-R721T-grunt
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a5591849c4b872dd3f52
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a6941849c4b872dd5b94
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: asus-CM1400CXA-dalboz
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a55c1849c4b872dd3f64
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a6591849c4b872dd4bdc
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a5581849c4b872dd3f30
      history:  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a6291849c4b872dd4a5c
      history:  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b19a6701849c4b872dd5380
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a55d1849c4b872dd3f8b
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a6961849c4b872dd5bba
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b19a6b31849c4b872dd62ed
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: hp-x360-14a-cb0001xx-zork
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a55e1849c4b872dd3f90
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a6871849c4b872dd565d
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: lenovo-TPad-C13-Yoga-zork
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a5601849c4b872dd3f93
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a6a81849c4b872dd5e3f
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.breakpoints
      last run: https://d.kernelci.org/test/maestro:6b1998f81849c4b872dc1657
      history:  > ✅  > ❌  > ❌  
            
      - kselftest.breakpoints.breakpoints_step_after_suspend_test
      last run: https://d.kernelci.org/test/maestro:6b1998f81849c4b872dc172e
      history:  > ✅  > ❌  > ❌  
            
Hardware: sun50i-a64-pine64-plus
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b199a031849c4b872dc219d
      history:  > ✅  > ✅  > ❌  > ❌  
            
Hardware: sun50i-h5-libretech-all-h3-cc
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa
      last run: https://d.kernelci.org/test/maestro:6b1997c21849c4b872dc0a79
      history:  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b199a2f1849c4b872dc2796
      history:  > ✅  > ✅  > ❌  > ❌  
            
Hardware: mt8195-cherry-tomato-r2
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19958a1849c4b872dbd7ca
      history:  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1996b01849c4b872dbee0e
      history:  > ✅  > ✅  > ❌  > ❌  
            
Hardware: mt8183-kukui-jacuzzi-juniper-sku16
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1995891849c4b872dbd7c6
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1996cc1849c4b872dbf5b1
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1995861849c4b872dbd77e
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1996bc1849c4b872dbeef7
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1995871849c4b872dbd7c3
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19980f1849c4b872dc0ec8
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
Hardware: acer-chromebox-cxi5-brask
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b19a5541849c4b872dd3f21
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b19a68a1849c4b872dd586d
      history:  > ✅  > ✅  > ✅  > ❌  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b1993eb1849c4b872dbb6b8
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.proc.proc_proc-remove-polled
      last run: https://d.kernelci.org/test/maestro:6b199cb01849c4b872dc46ec
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-polled_global_epoll_wakes_on_removal
      last run: https://d.kernelci.org/test/maestro:6b199cb01849c4b872dc46ed
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_getdents
      last run: https://d.kernelci.org/test/maestro:6b199cb01849c4b872dc46da
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-writer
      last run: https://d.kernelci.org/test/maestro:6b199cb01849c4b872dc46c9
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-writer_host_remove_while_writer_faults
      last run: https://d.kernelci.org/test/maestro:6b199cb01849c4b872dc46ca
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
      - kselftest.timers.timers_nsleep-lat
      last run: https://d.kernelci.org/test/maestro:6b199fe91849c4b872dc9511
      history:  > ❌  > ✅  > ✅  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b1994641849c4b872dbbaa4
      history:  > ❌  > ❌  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b19a57e1849c4b872dd403d
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kernelci_sleep
      last run: https://d.kernelci.org/test/maestro:6b19a5bb1849c4b872dd43dd
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.dmabuf-heaps
      last run: https://d.kernelci.org/test/maestro:6b19a5751849c4b872dd401f
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b1997581849c4b872dc0314
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b1997581849c4b872dc0312
      history:  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0_wifi_0
      last run: https://d.kernelci.org/test/maestro:6b1997581849c4b872dc0311
      history:  > ❌  > ✅  > ❌  > ❌  
            
Hardware: hamoa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b19942f1849c4b872dbb9e8
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b199bf71849c4b872dc396e
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_clock-controller_3d64000
      last run: https://d.kernelci.org/test/maestro:6b1999f71849c4b872dc1f33
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b1999f71849c4b872dc1f22
      history:  > ✅  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b1999f71849c4b872dc1efb
      history:  > ✅  > ❌  > ✅  > ✅  > ❌  
            
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1994371849c4b872dbba03
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b199d4c1849c4b872dc5154
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1993e11849c4b872dbb68f
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1994301849c4b872dbb9eb
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b199c351849c4b872dc3c11
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1994711849c4b872dbbad4
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b19942c1849c4b872dbb946
      history:  > ❌  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl
      last run: https://d.kernelci.org/test/maestro:6b199cb01849c4b872dc46d9
      history:  > ❌  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_write
      last run: https://d.kernelci.org/test/maestro:6b199cb01849c4b872dc46db
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.timers.timers_set-timer-lat
      last run: https://d.kernelci.org/test/maestro:6b199fe91849c4b872dc9510
      history:  > ✅  > ❌  > ✅  > ✅  
            
Hardware: qcs615-ride
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b1993ed1849c4b872dbb6c1
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1994721849c4b872dbbad7
      history:  > ❌  > ❌  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000
      last run: https://d.kernelci.org/test/maestro:6b199f9b1849c4b872dc8fd4
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_display-controller_ae01000
      last run: https://d.kernelci.org/test/maestro:6b199f9b1849c4b872dc8fd3
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_displayport-controller_ae90000
      last run: https://d.kernelci.org/test/maestro:6b199f9b1849c4b872dc8fd1
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_dsi_ae94000
      last run: https://d.kernelci.org/test/maestro:6b199f9b1849c4b872dc8fcf
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_ae00000_phy_ae94400
      last run: https://d.kernelci.org/test/maestro:6b199f9b1849c4b872dc8fcd
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b1996121849c4b872dbe1df
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            



This branch has 1 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
