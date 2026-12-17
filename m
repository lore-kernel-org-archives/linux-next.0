Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474614;
	b=3cF+d655tTSFQz7vupJEZoJLvC82HdYzXXyfKmTheDLOmhawvp2aT2jIZ2oTAoRabAH1
	 sQkESaP1/ugpw2S8Zfk/bERZNi8aK9lASNvvIUjv9ArDvgxqHaDRtR8XX5sWeprltEfVp
	 KuTk4+o+cFvyoEMLNm9gAsuDzznSjTix5y8SxEOObuu+L1+XFoFXibH4gTf1RO0QV5CE9
	 3EJgO90Jek+c4JzVNbaxZfda+aHCuqOZxCf213s9SEoZnvHyNVMLYEHpmYTlHDwgksKns
	 ZiyNUuYeVFw9FjWwH1Q3g1t+A0swwHEntRQtoXzIoYpdcAiCmkvtDY0+x9/wY6CwLXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=l3HawafeVZ9rgHCadr68gm3f6PXjaYOmLccXOxh7uxg=;
	b=c7w6GZADJR110r+sAUs+NAVLNIu7b1Ill3EovC6/AQi2e/8ofGTaYLE2BgNkk4OlKDkv
	 VFyCdgh7o7297ezrcldDu3LiOvL9yjgW0Ek9WQq3koEAc9MLLeP7pHDCidhCHZMCh6USv
	 byYbql1cftZy3xot/zJAzxzyhyA6uKMSTKjwC7XVWZzJ7iUt8BB6uqftzJYb/UoVV0ALr
	 m6dQZtRUWQmfZEO3k2sZrOLlAjoiqx6AfkH0rzwgHPI4i7JkoPWRSF9YWr/wzg5kh+OlL
	 ePp/iYHX/b8joOH+P4cZlTd+mOVG8sbqDW4DVlcKVPz/4wDesTXMIIfz5iLOpQXhm2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ae0mp8bO;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72EA606A324
	for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 02:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72EA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ae0mp8bO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so244176eec.1
        for <linux-next@vger.kernel.org>; Wed, 16 Dec 2026 18:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797474613; x=1798079413; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l3HawafeVZ9rgHCadr68gm3f6PXjaYOmLccXOxh7uxg=;
        b=ae0mp8bO0PFZh2HXZzZFYwcWKLRKRqj2aH8Hzy44vbU9y2ehVGPmX+cSz7mD8oN+YZ
         AT09GznSd2+BfNvqW7mHjF9qjUr2ybCTSjrw85uFhKy5YLgCAuFw/PAbcWArMhhleKS4
         kNBTeQlaiNngp6wXma/8J7xEuDnrnvbhORDR67X5eBml1avJGBrOZEC80TdDc1vgHXNr
         BHnj2DoLj6J6DegCZXl1sauLB09mzEGQl+QLybDkEGb5D1+pajh0HKGe61kETmDHVHxj
         MZ5EJblINN3/ffJaUsz9Ije6iqrdevt6cktpkqY8Ej1lGO1Xx6QrYFhbhHrEfjBEbAWI
         PjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474613; x=1798079413;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l3HawafeVZ9rgHCadr68gm3f6PXjaYOmLccXOxh7uxg=;
        b=nyH2D94XHTKFzEdBnKSYVCJH+tMduSbXl12zKEfrKjj8kK2hTEV4mxRJkseU0nx75o
         P9wkSgDvtzFtpTzQknxDJzqPlZ7ydj8+G2vpmDiO6rM/lsxt2ovxzNtsm6ZtrYRY5Zq/
         MRqlGs2deUnRn7ZDzRctoUCZ0Wc6vhzc8aShzP2u9KloZxhTB/raPr397I5N61SD6hEi
         8pK+k8WxsGqjB5LRNGGeN6SMaEy9iiOSazqn+sd+83vvXuK91Q7cIFipWtcmsIRWZFxO
         gB5US1nh7XVOdjqYcjZBJpfKwPX0fgcDlmh0wdjud8Y28Fa7oZ8DnFq6hfdlVyd5pgsj
         A/zw==
X-Gm-Message-State: AB4q+uH7Z1O0UfNOQ334eypdW37MTmvBK9tLssiu8x5/luRDHehZPttG
	VcrOG4B7OfY18YTpoKsHNDm3FD9yvNJ/iHIVJkveILpXErLSfFFlrJHiVLTkktqk+R4=
X-Gm-Gg: AZFdTZeGM19QK+NQpymLLLhXXrP5/bkiOBqpDz6EennXQZyHSED08iLn2ftHWBEs4b9
	M+CqpbP7QTSYnCBr+xISQG3nfyqTYj2Q7+cYYbobULuIZl1fP4ComVt2r5iNQe7BCeg+mARum1n
	vyzfejxfOpH0S9sEThvB0OXZwdjYWvGavRrfZrWekqnlqRxewxEmkyx53EwbcrUKJsYllJy9EAA
	XozcTsBKu1whqpYIhkqmccW40+LfHBeatM9tS1bzrcBVEBUhyIbkPyJ9+jLfboK4icVVyDH9D9/
	yKHRPjVxmP+LCoGzTUYtEEH0npZgvDkgSyNbf183nC7E8/M5KDmh1W5a43BSLbVROzoERTl3m1M
	iz3NmPjziKgzZacbIkMSOnSCjt4Lwrm0wl9HKWNUeb1k6AJfjRIkBhO/7OGMfsVMxAL+iYv7b8F
	qoHQzuAb2EG6sVErD2glAFzljZPsuub7TGAZTonF/fHXKKwbCmEKJK9hm6ALeE8Q3JbOrvXtAEF
	IEOty3SsAwEsaxiuW5nl4ENnnaWjr0YIUmpiOJJigH8VPi7w4Jtq5Hxw+Lj2kyynvcR1txLB9Jd
	P6HfMVFhghByvEz9ADTlC+KqIiR/egT13Lo2I/qIZhQ=
X-Received: by 2002:a05:7301:9f0a:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38a722151cdmr361890eec.4.1797474612687;
        Wed, 16 Dec 2026 18:30:12 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm16151324eec.7.2026.12.16.18.30.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:30:12 -0800 (PST)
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
Subject: [STATUS] next/master - 7689e5ba871e9f586cf016f475187f3a31f645bd
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 17 Dec 2026 02:30:11 -0000
Message-ID: <179747461146.338512.17703972033218578134@9d4d863af3b0>



Hello,

Status summary for next/master

Dashboard:
https://d.kernelci.org/c/next/master/7689e5ba871e9f586cf016f475187f3a31f645bd/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
branch: master
commit hash: 7689e5ba871e9f586cf016f475187f3a31f645bd
origin: maestro
test start time: 2026-12-16 16:51:06.146000+00:00

Builds:	   68 ✅    1 ❌    0 ⚠️
Boots: 	  105 ✅   16 ❌    0 ⚠️
Tests: 	24239 ✅ 1032 ❌ 1151 ⚠️

### POSSIBLE REGRESSIONS

  No possible regressions observed.


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS
    
Hardware: acer-cbv514-1h-34uz-brya
  > Config: defconfig+preempt_rt+x86-board
    - Architecture/compiler: x86_64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b23434c1849c4b8723b5083
      history:  > ✅  > ✅  > ❌  > ✅  > ✅  
            
Hardware: sc7180-trogdor-kingoftown
  > Config: defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y
    - Architecture/compiler: arm64/gcc-14
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-01-intra-1416
      last run: https://d.kernelci.org/test/maestro:6b231b941849c4b8723a2ec8
      history:  > ❌  > ❌  > ❌  > ✅  > ❌  
            
      - fluster.debian.v4l2.gstreamer_vp8.VP8-TEST-VECTORS-GStreamer-VP8-V4L2.vp80-03-segmentation-04
      last run: https://d.kernelci.org/test/maestro:6b231b941849c4b8723a2eed
      history:  > ❌  > ✅  > ❌  > ❌  > ✅  
            
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b231b381849c4b8723a2a82
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
