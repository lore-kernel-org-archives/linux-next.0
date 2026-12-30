Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597808;
	b=zbt9AxQ8oZX+JfO1MmveWs6tHME4365GA+mhYRd77YXi9l2ifaLiU9IRs3vC2LZ1gl0G
	 y8FQVMPjoHJlEIITUoZnkp9FblCDhi5xjNgmCdNmRyeRQd4Z6JFibQGj9mycXwhi0Aj8g
	 T9CZRNC6Mar/Uhx2aFhpg/srcI6eNhAlU9NtBg1pQIKZQup7WWJEP7CjfCU08VXK3vAD8
	 YFegeMmnXLL0p1nhjLIC9Mc3/Jgk9ztLWFhcgJUMSe6nJRcdxfA+2s9AuvQprk07w4RK0
	 lVvu6w37JKE6X8fwUMwhoUQguwUU+O8d/JttSrqYHLfLMpixl25LMFYRgaDoIXIQIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=5tuT28TzkwEzv1gM+ZOGEucceNcln02YhF090/CicUQ=;
	b=jjirq9+B3evVrLli/giQP4PjpDgHVuijj67zbl7sxGU/2NVCe3aLVlKomTTbF2BiW3Kw
	 TP5k02Iad+Hq4HXaJ1XaAKJ8qPrUXOddkqqFTPEqb6VBcMYzGQMlSd+M5gaxaIdBWBndK
	 u8zV3cfjeQyKTo1w7Wzx93P2JsmYTlxeezhJ3P1hUwUGuIUfeJ/eZEvx7JAFgKoDN0c/w
	 vUuJkz3W9ldNi8OxjqxFfVErrEG1RouariAlkL3j/a/EllRUAZQ4FzeKh0Ds6l51TjtEy
	 0fbnmo5YeSRx774plG0dsoM0zRKxosAknC8MBomoqvq3sywDEVnvUnXqvFpusDQsnfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=FG7AlgoL;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F16606A31F
	for <linux-next@vger.kernel.org>; Wed, 30 Dec 2026 02:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=FG7AlgoL
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2954387eec.1
        for <linux-next@vger.kernel.org>; Tue, 29 Dec 2026 18:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1798597807; x=1799202607; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5tuT28TzkwEzv1gM+ZOGEucceNcln02YhF090/CicUQ=;
        b=FG7AlgoLPQRS9lX9IvZO9pDzEvBdggdvMwQ/ORBMKqjySq/1DYOEs51G6UIiWm7ycH
         5a2uQNUj7BjLqEABZ8wTIY5/H3Sm98wqeBYJHQ5L8Z5p0XjYLea71/S5nAzEzkK6LKiZ
         Xof+3Lt/G/Rw66sW03K/uM11yEKePdTgUqBX/omGNM6ceLtROCrsn38E4AEkXLH+Ri9V
         ZHCiUR93KIhNy9PB1oDj57Z813ncLemUbZ0gB2SxRVchIvTjc6KQ6XcXvpm8oYJBczxr
         dZLsj+8riuHaptaQKs6JbP98p3vKkxWGR+cBLp9tJbujl5g6vXMrerxTT5826JfEuni1
         EhrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798597807; x=1799202607;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5tuT28TzkwEzv1gM+ZOGEucceNcln02YhF090/CicUQ=;
        b=uBcPWoPW2KDN9ajT4sT2f52lVUH4tWB9sGei4PFrY20BB0znQ4yc9lbLD8RZtvO2AL
         9V4Cb3LV9eTDRYIhH665BiGI+/FdJq3BRmBPdWvEE3WR2TYFO1Jebj8TW1wwlB9/NSLA
         vwtjwwUvcpdW9sY6JkXOOT6pVA0rQq/e33D7ArHo8X/eCdwSJoBKUg0YVNmUiwlIPSjp
         tsa0vtfmYHOs2WUGU6cjqxf2CPbGVHr3RTsmGdPnVTWz4++5R8fclw4+MCSeunIh/zgW
         kXcuVXw6VpK7gBxgxGUFJXofGDtwi2wSf7QEv85y9iDvTX9OVYuBS8azNrc/x0K3Pmlx
         Q4uA==
X-Gm-Message-State: AB4q+uHbAUBpq0HcM3+J+Qk+V05ahnvrEYnpqwq94V+8ZDmKIiX2ZM8O
	HZ9s4GkhiFAgrLat4sltePvljwt+2R79VgpADsf/1xX3zqjHfKFCjw+Xg14mCEVl7+GgUyB74jp
	HQf71
X-Gm-Gg: AZFdTZf0IlNwZhV/E2FGx/AfHqGExHrlVb9Y3meEhvdFTUrsMLhyPYDU3ZaXIe/iX2Y
	CTZF8hEOKpuK+sDdy/JN3FGsVAbWiEqPi2H4bplHNqW+gggLekj1dPPAkdN+68nOP9raicvjwig
	XoD9j0VduG0+dfFEZA2mnYgpVWU5b5+sBz6Cf9HXEzI2QeXAGT21Sef/qjdt85abfRt3MR8cQBM
	nDHdMWfOxLpmkfM01QONFFDyukSy0TWSVHuY0T/xlAWyUfu0JxFj49GJokz9nm9ikL+MnYemCV2
	VU0TFWS9ed1iozU6BHnwJ8U4fwZcZZk9M43pgH8myefzoTDdlFT5GxVf8cxJ3mBSUWPwcuwMHV6
	46UrtKP+EhBImU+BoMNxaxRFDrPCFg91jERQg3llZUEsxzchku8E9nn1Ld+bAE7a/+QxBF21Er1
	wet6Qz+v0324iW6WZ50YsXvV2lhCAriSHXqg9YBooKdKBog2JvGfPsTxSuA/NHdrSSd9X8PBEHV
	omdvaOrXfO5EShvbvTox7vh64fWLy7TZWo7kL4yoStehjHsoMU7kHR6D9h1jeY6Wyq7PcJxOyd4
	PYFVyBQDT0uJvQFRB0B4Y+lHMEE1d5I1665UjfyHz1w=
X-Received: by 2002:a05:7300:a199:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38b27addb65mr39396885eec.15.1798597807026;
        Tue, 29 Dec 2026 18:30:07 -0800 (PST)
Received: from d6824bba8b18 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm63711886eec.11.2026.12.29.18.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:30:06 -0800 (PST)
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
Subject: [STATUS] next/master - 7fb701e686ca2395cb196a473617499557d0e56c
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 30 Dec 2026 02:30:06 -0000
Message-ID: <179859780607.449051.17324808566395953988@d6824bba8b18>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/7fb701e686ca2395cb196a473617499557d0e56c/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 7fb701e686ca2395cb196a473617499557d0e56c
origin: maestro
test start time: 2026-12-29 15:34:08.078000+00:00

Builds:	   69 ✅    9 ❌    0 ⚠️
Boots: 	  221 ✅    3 ❌    0 ⚠️
Tests: 	40664 ✅ 1792 ❌ 9516 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b33e5dba12a50a48fd9ce07
      history:  > ✅  > ✅  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS
    
Hardware: bcm2711-rpi-4-b
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp.AD002
      last run: https://d.kernelci.org/test/maestro:6b3428b7a12a50a48fdb1064
      history:  > ⚠️  > ✅  
            
      - ltp.AD004
      last run: https://d.kernelci.org/test/maestro:6b3428b7a12a50a48fdb1062
      history:  > ⚠️  > ✅  
            
      - ltp.AD006
      last run: https://d.kernelci.org/test/maestro:6b3428b7a12a50a48fdb1060
      history:  > ⚠️  > ✅  
            
      - ltp.AD008
      last run: https://d.kernelci.org/test/maestro:6b3428b7a12a50a48fdb105e
      history:  > ⚠️  > ✅  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
