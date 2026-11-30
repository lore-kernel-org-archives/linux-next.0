Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079085;
	b=IFtF5qiOfGvjLkspazulx2dS1Lk2Iecr+r5a4pPd64VG0wbIhwe2o5p6HeJHXVZ0Y45J
	 UiXMQbwhWuTSKIe6wRk2HReaEEZrHZLhRZlQRWs7/MOj/tyH4BIiDNjboFsV9dWkp4GTL
	 Y1jfe3EnKZILLfIHYUn+kXXSF5qwz12JkIFehiIaDKFMuRmm7bVWQOw9TmzuDKD2DLT8x
	 Vt0xQBu4WaIbPCZlHQQWDU8zGqgEZguuSjXUpqYhDxSkgXLv9eHIw/UKrWZf8c9obXu2N
	 9pQCwqdjF0YQME1I6Mk7JZVXkUwjYekdH7Qa6OWiZccfFN1nvFqK+yerUlJBojPwcSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FKacYSG+1C4lLkc6e6s7IdKZOnTp/D8NOkl+ke1vqCA=;
	b=y7ClUVoav0jB509PfsU4zVN7RsTrRDshbCP8cfMAnHqfpaDmkXauUqGnqjU6CXR87ZiB
	 WJ0+QilHzu2dhAyVmj5RBRXr8jQUfmYsrVGfwpeED2e9wKdawf4E1LCtIq19IqJfajshg
	 kMuDJcU7rarD1dC/MeCfSfWtNcuiR98+41Q0E00uiBgxX5Y/1AOH/XLl6XskseyXQdQRF
	 aNr7vaXvBX4m7/YD+BkWnXKrrMRMT3qoY5p+YM4442z2SH7S3XUd3hoV9QC9o8qW8JdzG
	 oGERrqGE0U4G/b3lJHPOfs5i1BuciJSjWkCsPzLNmIFdiPQWEp0b11oM+rYEtyPaIeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z+WlUks7;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A41C606A320
	for <linux-next@vger.kernel.org>; Mon, 30 Nov 2026 22:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A41C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z+WlUks7
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f11330e550so19935305ad.0
        for <linux-next@vger.kernel.org>; Mon, 30 Nov 2026 14:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796079083; x=1796683883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FKacYSG+1C4lLkc6e6s7IdKZOnTp/D8NOkl+ke1vqCA=;
        b=Z+WlUks7/mKWoG6gW9TqXERqj/pszpWtU1nCLl82p1kGM9QpsrhGP9h74KRAfrPPa1
         KLTyeu52pdGFkKwHP5oKE5CGU+I17pirpbndkLJOnD5LJTE8u01TBm2Q4toewI9D+OGP
         vc9tS7ncw14Y9XKBSPbLcc318kIbO1TPlWLzo2Br1DMB+XwvS7qLUsfKtL2pXdMmxD72
         p/TQJoJ+RXZlILVvbI7lnuhqWqDSZS97Q1VFNLQk42j4iSNcR6fxAmj8M+30WJlVShW5
         6O4xui+Eswshe/OglNHBNDlXPrhpg1WxImBkshQs68QqR+OKe+U9OvbcVLZce555nmpE
         7Vmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079083; x=1796683883;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKacYSG+1C4lLkc6e6s7IdKZOnTp/D8NOkl+ke1vqCA=;
        b=LT6PbLxLVlMGcLlYD2eiOdNzOR0vlK4DZWnE1VWJ+WlErTmia1t1esmIDykNJPumDa
         OrI29W5CPDgeg56Db2bAILROW2WVzTC2lWOPgdzteKYy6rnAjFhV0ncgjeHrT0s6hGJs
         SRLPLS6mhnjiTefYQYx7L9f57LLHs4UaxI/wHPUpmPMVRLl+iSOlFAg5iHNLcxWC29lD
         8s0DAjwKydvUT4XxORu5hBd4kzWPXhkIe2ZVsaGO7Xfe6PTci4iZ7Y7JIFIhkjr6/NRw
         W/xXU7hZhrzFeaTmeyxHFxnEmeUvb1D5ecBlYzb8dKdLgDKHwIoVU3v0TgnhslhFYogy
         OImw==
X-Forwarded-Encrypted: i=1; AL+hErF1TjjRufNI+ZbIKqiraSFL0b43BydvZIaKbFOXU01yE5jR6RSkPc8LqqEWPAnD5w0Or2Pc/4/n6RPC@vger.kernel.org
X-Gm-Message-State: APuU4Z+6Ib59ird/3UK++RJUpw0uwkyC9APCbbDfzyxLk/X1oGSfuvip
	PKJtKOIf3RrDKiKofVJ0R6+CCYG1pZeIrr6JGXWX2m99jTmRoGC2wxCw1mzoJE35JZ0=
X-Gm-Gg: AZFdTZeNrkR5Mt7GK+h0w5MBvtnEcXf94yKr3xeZ33DXNbg1EyRSf4rliDPZzK2I/Uf
	UFvroADWhxdLrdNv8AdSGSwczgzeGJOldzr9l1kC2rDooHbp6OYrgmq/sP07bSfUpJ4mVQARTyG
	ia4ioKIH0eypDNM2sfGsjHGUjTewHOech+YbWAr5y7rb/kf6bSoAp64ebBQiisqGXN/lZFBl9e2
	rhmZQeMHco8kJTObQIYb8uPkz+KcGhLKWD6DKi48T3XPfl5UJU12HHV6gyUKQRLyz/OMbDWafJL
	dQBJ9AE1WTAj4hyC/qnKfng9DZWA8viquy4Nbhclmf5xApa+46WKvRJn6So++cJNQ5hG/d/UUyD
	1FMZajI+flLBCdC93siGO+Qr1REiyrozmHewPi2ryjMtME8Rk5ZtAxjZT0XCj44+G8NxfwSMq/G
	yEoUKK/aJTRbDiDDYYxxQS8Y7d2vHAPnBYqOT19wSdNiIF7usASDrgx9oKVZCJn4kYwmSygaCRy
	cOZKkfUnjhn14eP86cml0FVaLoAX9TOeKIC660kl0+WcqGA3cW33dr3FHB13pX9snkxZ0Kw4cyN
	prnYKkq+RFmsFdeMVwd7iG7cd9lAy8tetqhBQWwVLMgwpYsPShGVJesRTekgShiLo7UVHCsOB2U
	uSs803CuxK8A8lgMGhHJs1l5tZaUCHVLVro34KT9dhBMjXJg8+GXXw5Xx4EC6mUHciYy2Iw==
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr361366445ad.3.1796079083566;
        Mon, 30 Nov 2026 14:51:23 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm172113305ad.64.2026.11.30.14.51.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:51:23 -0800 (PST)
Message-ID: <9f381374-d15f-4d6e-95a5-94f42d22ebd5@kernel.dk>
Date: Mon, 30 Nov 2026 15:51:22 -0700
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Missing signoff in the block tree
To: Bart Van Assche <bvanassche@acm.org>, Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
References: <aw2P96WO6h2OxKj7@sirena.org.uk>
 <ab85e3a6-712f-418b-b4e7-2d83dda1d61e@kernel.dk>
 <ce5b35db-83bb-47f0-8297-9d64bf70da32@acm.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ce5b35db-83bb-47f0-8297-9d64bf70da32@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/30/26 3:50 PM, Bart Van Assche wrote:
> On 11/30/26 1:31 PM, Jens Axboe wrote:
>> On 11/30/26 8:02 AM, Mark Brown wrote:
>>> Commits
>>>
>>>    a4e944437cc9c ("mtip32xx: abort commands in flight on surprise removal")
>>>    6e6abd40417af ("mtip32xx: don't mark the disk dead in the irq handler")
>>>
>>> are missing a Signed-off-by from their authors
>>
>> I've dropped them, Bart do you want to resend these properly?
> 
> Sure. I will resend these commits with a proper Signed-off-by.

Great, thanks Bart.

-- 
Jens Axboe

