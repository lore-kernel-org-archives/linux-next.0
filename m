Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956217;
	b=MNiA6urXvNMFWUy9zZscZU261Hj8YwLGYcKyRHzIyrEHINUiqgLWAUiEQjfICeMV8IDP
	 Rx+259zlvdFF+mtGMPQ+mCrhINwnZC1zdnguFGci8dGBfYRmVlhxvdsUCNnwCiMUqgB4d
	 LxAVJJtXpGrbpk6pL9GUuMXtsgnzOjwYqiSFlsvj0fY/r81zBzRx8hkbzHcF9CWlPM6rc
	 LDAXl9JaanzV9bAC1x4SGt38XpzaktLcvzhpa5FTqG2ZjPVTNJrpPz5Ojcg9MOx5SphwJ
	 7RvDO/hzjkdXJV/E7G1zjbeH/fZLoEJ+n3dyf0BOqeXUeLbTesh6e7CxqOb6auPx+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=QnOZWPxFTILsTED6uSMnhKTr6gvZcNDalZqPacc7tfA=;
	b=hmnf6fEZQV4TSrCXAN87JOg5aJ05Up/QfjxQoo6IrDcCl5iu+9Hwxn3RGrNzTIlG1YoT
	 b/WSEEV7bpankXh7siHl8ap1GWllERyZODmMSG5Ifechlmy1rM/QDupLBTJ4YUP+YKXUi
	 AlS0AThrbbyMekHqAdGgNI9hDpdoT8wVvgy52//ql0bB5SPtRE8Uq2yZiDY1sEec17eLV
	 sqJnKDLkzZndTtGH1uNF9DtmQg/6N/a3Ay+kxuuzY72QfV9lzqRUysw3oPqKeXbZfXXTF
	 1K3z1niRTKhJoYZ0MSYPrMR/KSTg1MGPFjuD3I8Io2jP0/pIQbDSsE1vJxYdKjlvUNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=jhqWNLaE;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82ADB606A31D
	for <linux-next@vger.kernel.org>; Fri, 11 Dec 2026 02:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82ADB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=jhqWNLaE
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1074982c88.0
        for <linux-next@vger.kernel.org>; Thu, 10 Dec 2026 18:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796956215; x=1797561015; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QnOZWPxFTILsTED6uSMnhKTr6gvZcNDalZqPacc7tfA=;
        b=jhqWNLaEvdkgI2qvVVOXpeGVTvKC0HK+cgVJhzRVbVlUQfNXnxFM8/o9ORQ7y3U5s4
         w7lm8JuX5gOnKz019ORT6tIFz/0zCZ2T79wiREBWLaj8HcF5HkfKk6NJ4T6xSokAx955
         AAZSioOFScZpF4Xl6ZZxxOhyb9HRT6u2oMy9DCal6Xb9Wx0VLyrodt1jtPMTgjGVGWUL
         NUJ740iBpvtnh8dusJbeNu2YVYu976FwfkBdWNTTdcO/u8PqnEIZp6xLw34VyvZrT+Ty
         PEByRkuVEO9VZV1g4uDjWNWynf0/W3cfb2f1tRr/xLYRsd1YkuhrGX4wRAz2+FwX4LWK
         3mvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956215; x=1797561015;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QnOZWPxFTILsTED6uSMnhKTr6gvZcNDalZqPacc7tfA=;
        b=PCxZhzLC55AjT/9XuAgkQRYNIvLau8y/mlML27+q/gxT5ugDQ/+2IlAP/W5xPBu/KU
         B0Q03OEpTA/CmRFdRMawh8unQ3ZvB+t+we2XX1qAFGkBeYTMDm9a9a3avocaukOzM6nP
         rb5HDc6zHjKU4ZgGNHVf1RDBP+96jbANsOPWf47x2JRmmVgQMinPPUU63Zs+DIk+dZh6
         rZEZL19TEoEQHvqQaruK5L+X8mbpth2jbCDfR7uImgkZaVX7y45yA2mw9m2+2fOgJiIH
         SFuYQnR/8xWYsaLJfrmESKg8bGIOwVl6RN5CvZ2pzfaq0iUNpQocYqZA7aXX38Po05EC
         T2xg==
X-Gm-Message-State: APuU4Z+yNyjDNhHXyi7OG9Ej4082u5JPoog3XR589ycaLUnmUo+Tfi1i
	URLaiVt0fAEs7ALBkmSnOBZdK3WA7Hz9kBtFfGD3+qbEIR1FlKuRCq5/i1GhTSGR4kPv/sxvVyS
	Vk3kE
X-Gm-Gg: AZFdTZfoitgpk86jSeRX6nUrytpZCtYaBo+QVQVKuGNX5IBIB3yjGM8Gw4VqvNJHxHW
	nypYIY7Rn8KKpqK68tWQOUmVBwq79jPUhXd1oZvOkkCmh80U1QE8KZOtLIFfEe/GcUuAHT7ymuz
	ylT51T5Y0kIkUWPaA6g9wL4hreI/Dmj2VQBYbDvPfxD9dcWIRkqn4LA334RvPivk19h6K1+AR83
	1cAtsmUfRSPbmjDJQnvq0uOUEIdO6DgJENEnOuOse80q0ebzJaWxI54n0DPUzov/DYPe2XEhco7
	CiUgCd/Rfd6APdmHN3jg5fdOFdoH8MsJNRtxlR/Z5BszZyocQQDiRP1VOvuQwDtS693XMxi8DJn
	mcvODyPr+v7WMME6vnA9JqcbMxiMAdEpYf0w48SzVB34lcnmWIcDoe2sNyZYGCIK1oH2cIV3u2n
	YfOZL99nfAyK9fmrgHfElK3N69D842wzs6wrcCSa/wGYMfz+3gw9UG7J66dYfjC7Q2dFe0j4gTY
	Z2OaT99zbCGeXMZ5XLauH8Hj/AmE+VZqfq0k5EsDuhQU21UnQvmTqFwCLCaZXg1o8e29BwvPJj5
	+47CuWzJcaM8cn+KDKW0fQ==
X-Received: by 2002:a05:7022:ef07:b0:1ac:9ecb:acee with SMTP id a92af1059eb24-1b614dff7e8mr1493137c88.39.1796956215378;
        Thu, 10 Dec 2026 18:30:15 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c384a3sm642761c88.12.2026.12.10.18.30.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:30:14 -0800 (PST)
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
Subject: [STATUS] next/master - 0caf783ff13f7742f816097f9beab830026a5983
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Fri, 11 Dec 2026 02:30:14 -0000
Message-ID: <179695621432.14506.13464557193859054401@9d4d863af3b0>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/0caf783ff13f7742f816097f9beab830026a5983/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 0caf783ff13f7742f816097f9beab830026a5983
origin: maestro
test start time: 2026-12-10 16:51:42.543000+00:00

Builds:	   73 ✅    1 ❌    0 ⚠️
Boots: 	  197 ✅   19 ❌    0 ⚠️
Tests: 	38246 ✅ 1984 ❌ 4905 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cac1849c4b872efeabd
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1d561849c4b872eff0eb
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: acer-cp514-2h-1130g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1caf1849c4b872efeac3
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1d8c1849c4b872eff681
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: acer-cp514-2h-1160g7-volteer
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cb01849c4b872efeac6
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1dba1849c4b872effc1e
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: acer-cp514-3wh-r0qs-guybrush
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cb41849c4b872efead2
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1d611849c4b872eff116
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: acer-R721T-grunt
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cb31849c4b872efeacf
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1edf1849c4b872f01b8e
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: asus-CM1400CXA-dalboz
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cb51849c4b872efeafc
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1de21849c4b872f004ce
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cb11849c4b872efeac9
      history:  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1d6d1849c4b872eff16f
      history:  > ✅  > ❌  > ❌  > ❌  
            
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cb61849c4b872efeaff
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1d9c1849c4b872eff704
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: hp-x360-14a-cb0001xx-zork
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cb81849c4b872efeb02
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1dba1849c4b872effd12
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: lenovo-TPad-C13-Yoga-zork
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cb91849c4b872efeb05
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1dc01849c4b872efff8d
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1ae6651849c4b872ec880c
      history:  > ✅  > ❌  > ❌  > ❌  
            
Hardware: mt8195-cherry-tomato-r2
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1f391849c4b872f0245a
      history:  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b23881849c4b872f072c6
      history:  > ✅  > ❌  > ❌  > ❌  
            
Hardware: mt8183-kukui-jacuzzi-juniper-sku16
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1f371849c4b872f02457
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b36811849c4b872f27710
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1f351849c4b872f023f2
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b2e961849c4b872f1bad7
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: sc7180-trogdor-wormdingler-rev1-boe
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1f361849c4b872f023f5
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b22181849c4b872f05280
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
Hardware: sun50i-h5-libretech-all-h3-cc
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.alsa
      last run: https://d.kernelci.org/test/maestro:6b1b13d71849c4b872ef6f3c
      history:  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.alsa.alsa_utimer-test
      last run: https://d.kernelci.org/test/maestro:6b1b4f7f1849c4b872f3bd0b
      history:  > ✅  > ❌  > ❌  > ❌  
            
Hardware: acer-chromebox-cxi5-brask
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.cpufreq.hibernate
      last run: https://d.kernelci.org/test/maestro:6b1b1cae1849c4b872efeac0
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.cpufreq.hibernate.cpufreq_main_sh
      last run: https://d.kernelci.org/test/maestro:6b1b1da11849c4b872eff8d7
      history:  > ✅  > ✅  > ❌  > ❌  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_clock-controller_3d64000
      last run: https://d.kernelci.org/test/maestro:6b1b363e1849c4b872f2751c
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b1ae6d81849c4b872ec8c30
      history:  > ❌  > ❌  > ❌  > ✅  
            
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1ae6e71849c4b872ec8c68
      history:  > ❌  > ❌  > ❌  > ✅  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers.timers_nsleep-lat
      last run: https://d.kernelci.org/test/maestro:6b1afb0e1849c4b872ee3f1d
      history:  > ❌  > ✅  > ✅  > ✅  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.breakpoints
      last run: https://d.kernelci.org/test/maestro:6b1ae6301849c4b872ec85c6
      history:  > ❌  > ❌  > ✅  
            
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1ae65e1849c4b872ec875d
      history:  > ❌  > ❌  > ❌  > ❌  > ✅  
            


### UNSTABLE TESTS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b1b1cd61849c4b872efeca2
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
Hardware: asus-CX3402CVA-brya
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kernelci_sleep
      last run: https://d.kernelci.org/test/maestro:6b1b1d151849c4b872efeeb3
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.dmabuf-heaps
      last run: https://d.kernelci.org/test/maestro:6b1b1cce1849c4b872efec8c
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b1b1cdb1849c4b872efecaf
      history:  > ✅  > ✅  > ✅  > ❌  > ✅  
            
Hardware: dell-latitude-3445-7520c-skyrim
  > Config: x86_64_defconfig+lab-setup+x86-board+kselftest
    - Architecture/compiler: x86_64/gcc-14
      - kselftest.exec
      last run: https://d.kernelci.org/test/maestro:6b1b1ce01849c4b872efed92
      history:  > ✅  > ✅  > ❌  > ❌  > ✅  
            
Hardware: glymur-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000
      last run: https://d.kernelci.org/test/maestro:6b1af0c51849c4b872edcdc9
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0
      last run: https://d.kernelci.org/test/maestro:6b1af0c51849c4b872edcdc7
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_pcie_1bf0000_pcie_0_wifi_0
      last run: https://d.kernelci.org/test/maestro:6b1af0c51849c4b872edcdc6
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
Hardware: kaanapali-mtp
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_display-subsystem_9800000_dsi_9ac0000_panel_0
      last run: https://d.kernelci.org/test/maestro:6b1b363e1849c4b872f2750b
      history:  > ❌  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.dt.dt_test_unprobed_devices_sh_soc_0_iommu_3da0000
      last run: https://d.kernelci.org/test/maestro:6b1b363e1849c4b872f274e6
      history:  > ❌  > ✅  > ✅  > ❌  > ✅  
            
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1ae6ae1849c4b872ec8a32
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b1b3b9d1849c4b872f2ac6d
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
Hardware: lemans-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.coredump
      last run: https://d.kernelci.org/test/maestro:6b1ae6631849c4b872ec8805
      history:  > ✅  > ❌  > ❌  > ✅  > ❌  
            
      - kselftest.device-error-logs
      last run: https://d.kernelci.org/test/maestro:6b1ae66d1849c4b872ec8824
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
Hardware: purwa-crd
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.timers
      last run: https://d.kernelci.org/test/maestro:6b1ae6a61849c4b872ec8a1a
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
      - kselftest.timers.timers_rtcpie
      last run: https://d.kernelci.org/test/maestro:6b1b3a1a1849c4b872f29f12
      history:  > ❌  > ❌  > ✅  > ❌  > ❌  
            
Hardware: purwa-evk
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-probe
      last run: https://d.kernelci.org/test/maestro:6b1ae6e91849c4b872ec8c6e
      history:  > ❌  > ✅  > ❌  > ❌  > ❌  
            
      - kselftest.proc
      last run: https://d.kernelci.org/test/maestro:6b1ae6a11849c4b872ec8a0b
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl
      last run: https://d.kernelci.org/test/maestro:6b1af9151849c4b872ee3178
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.proc.proc_proc-remove-slow-sysctl_proc_sys_slow_write
      last run: https://d.kernelci.org/test/maestro:6b1af9151849c4b872ee317a
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
      - kselftest.timers.timers_set-timer-lat
      last run: https://d.kernelci.org/test/maestro:6b1afb0e1849c4b872ee3f1c
      history:  > ✅  > ❌  > ✅  > ✅  > ✅  
            
Hardware: qcs6490-rb3gen2
  > Config: defconfig+lab-setup+kselftest
    - Architecture/compiler: arm64/gcc-14
      - kselftest.devices-exist
      last run: https://d.kernelci.org/test/maestro:6b1ae6dc1849c4b872ec8c3d
      history:  > ❌  > ❌  > ✅  > ❌  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b1b1e2a1849c4b872f011ba
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
