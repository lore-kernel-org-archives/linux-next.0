Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881375;
	b=g7SO9GXpCxfns/SJs2PLl5nM79sF6F0L+xG+f9o4NVtQI+YoM/3v8xN2AYWcFSFYam5N
	 wzQ+FuRkb11bNLPafq62WD2Rnk9WQ+jgSdOHB3/FzQ8DQ7W36Sc9fpNCjMsOwdJgOEN1q
	 U6FYzGY+w89flMSPSBje6GVn6UsdoEzU9KbuL6Q9aibiBOnZ8tyrtA3nhLDN2A7biL2Ic
	 MzgjXquV+LuQehwhOPE5DoZzXUPYK15bw6YfTkZ3ipOmOVQdEA874h4C0Pb7XqXh4QdPZ
	 Pvd/OZpLtR0yh4jvAmV2aPSuIeKHqA3/lADv2mXBw8A4w6ZzNSMAqDxjRGVg238GwvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WO1rtJ2j9qvB2WyjCWurJigZhn9kE5N9GvWLksfzMX4=;
	b=tTX/zo7fkwKe87odG8y7/QEtCpXszr+GUi/nWxNoQggSyjaPrHbSltYm29MbsBefLS4C
	 hg3SyoEL4qGwXqGwEgYTsTJc9Fu46EcOs/P2qQNHLpkMi71/U4DncBHnz+z4Ec79ciw/w
	 UuUWpO+eAms4YBuSTuKLyXjJvM4G53+8ZjhXDYsUyzf27L8Qzk1rlAU+L963vjew5Iivy
	 hm+KfMVQvGOSiYnSk1tfH0x9H3SKBopslEMKibrXom04vnQX57XnRa15qFwVBB3JvjfGF
	 JqtG8DW/yXKiY/ieGPwHYlSDJHw7zEOoOSawVLZcIXrRunEQBVG1UHk/l1ahWpMsM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OD9uyFL7;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE6C606A330
	for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 19:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE6C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OD9uyFL7
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab327ff1bso43729eec.0
        for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 11:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797881373; x=1798486173; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WO1rtJ2j9qvB2WyjCWurJigZhn9kE5N9GvWLksfzMX4=;
        b=OD9uyFL7uXqE/Bebsb1iT6GPW6td0zT3C6ieH/9BIb6Bl9VC1twnFxQvgCm6fQy4WM
         EKha9+FN+yCNBxUFVmIrK1uEa94AticjQTqx+J7+C4ZSQ7+tkQclXHseGd1C21pAq66U
         +1sL1PVuBE6KFdtCa2rnDqeG9r9oGsSM0uKHGjpaySTiKmkUhtvgSloW57yuBLqV1sT4
         6beZyeJ4AMhd18oZ4QzrS6xLIK9hFIFT0EzGPLaWkqpJeIQKcTbuQX6zZlln+VfoFKai
         Z/buvP/YFUrkub0+w/I8GEKHa6c9aBX4B+471xxk3s6ybNs+JYYbTQBVNZNG+GdDXvNR
         dGHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881373; x=1798486173;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WO1rtJ2j9qvB2WyjCWurJigZhn9kE5N9GvWLksfzMX4=;
        b=1Iv5gq1iB8Jygl1p1g7i5QARJZMjQRpzU3l8AwA19dnGOS5gKfgmEpTvv+U0O2ltrJ
         h7aPpEpYjh772XTx64dSa+F/oZZzdMM9OyXhmtntnIhDMVrsLpFk2senfxsQH4uzA8Du
         2PKmNE9sgqV0pcenC0nWd3rkiERLBF5RHoqlx7JLzlNboMLm0mRJttqsDr93cvQopfWk
         ZpBniqpAS1o3UptpmlzL7QZB3yY2T47UEdBOIZqTxA7zKtJiZY76BkGN0bQZPDns49NF
         AS2XdynmUfGOdZZ38iioaGyzUzML2hBkas2pjYC5q8rfd9jXHGHdnQYKwDlr0oIHUrpY
         xZPg==
X-Forwarded-Encrypted: i=1; AL+hErFbhlLgYg4ZWWU5cFr4wsWwQu0tWnnJzcFhGZETL8zsTELCc0VGl78KhC6Duim88V0uDicoLuI1usBw@vger.kernel.org
X-Gm-Message-State: AB4q+uEsT/28yjzelfsUi/SrVM0RXYzkNE5pGBO27hwDuHju/72zZGU4
	akyT6M+saG/lEHzyk9r/YnPA80WSpZebDlkJd3C6/1rYamMOOCkto69+s3x1Rv3kd4A=
X-Gm-Gg: AZFdTZcPuUlaJnN21QqPxTZB6qRA9+c/O4B+w/9T3IaAPOj40zWUX78UQ6Erk50bNzf
	g9UcZ/ymga0ZlruIGu0TLj32EZpMn0O6UthVrBGhSdbi9iJFm+W7beN6rvvv+ED47kE4KGfQnqN
	naituupYzIw2FMOO1fxK+vrPr+7BW27BkiIYSAw3wqUCv4Af4yLj1hOobTaLwk4iez0/CcO5Yzp
	ckpmYdjqXjiU7m/tOC934KWynX0I2IgARciU9UkKcQBU0JjfU24g093f53AOIVr6+hdndgRzSHb
	/Rgo1cmNeHqKaE2fKL7P5wFrscTv47j1QUt6Om4vnlpGC7aGDiBCydGqKnamHRCDm8Q0gzcclFv
	HkEjbAbWlNvoulpWzDWv1VXvte3JMEVH2j5TmdW+syHzaiFbw4fOkp6wvjlmMIwS6dAJ7uiL8QF
	YDWPxRaLQN68btHEVnYTOStY4PUI5QYDsutPMOeGhv0mna1zhlbcxIWO4thnU//NojBbtLljDru
	9gTtyBewGDDUts7zjvANa9OCf4FrlEoKw1jgbG5GWQ4hRRCIjWDDFR+EeUO+n0OeYQ/K07VxHmS
	2HgdeUA3oGmC1GoVHSvGAD5uPjoMhqqeVHiGqRyXNHAgRi7BwIoZIIqoZTrBbkand5PD5ZLqj86
	0T3LGM4IZ2SDCs4cv5f4WnXXle3tu4Zhl6axRMBOMCoiT98mJ7V8af516PFPGoiSsWir3f64Ji8
	iQO0NDBLf95VVfGIE=
X-Received: by 2002:a05:7301:712:b0:38a:b8a7:832 with SMTP id 5a478bee46e88-38ad4a4957cmr884657eec.3.1797881373242;
        Mon, 21 Dec 2026 11:29:33 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm26343723eec.21.2026.12.21.11.29.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:29:32 -0800 (PST)
Message-ID: <12a57439-6ba1-441b-99ed-4724b43f56dd@kernel.dk>
Date: Mon, 21 Dec 2026 12:29:32 -0700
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
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
References: <ayPvap44K7SVmgDO@sirena.org.uk>
 <459f02ef-cecb-461e-9ef8-1fd0cbb1cbda@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <459f02ef-cecb-461e-9ef8-1fd0cbb1cbda@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 10:57 AM, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 02:19:22PM +0000, Mark Brown wrote:
>> Commit
>>
>>   a8a5057be6f46 ("md/raid5: grow stripe hash table with the size of stripe cache")
>>
>> is missing a Signed-off-by from its committer
> 
> This is still present today.

Yes, I did not rebase for this, wasn't planning on doing that.

-- 
Jens Axboe

