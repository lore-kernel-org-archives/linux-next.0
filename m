Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520545;
	b=BuwqIWNaksQ6+zZW8/kVqynP3eoKOxywDi0LcfyBnTw4wITzvOk399whCFvNaCw5+Ks7
	 rf8R1x2sAxlUIRvFwYUq5bNm/rTPzjoPQYGeQsjWD0+uTc1Xg5k95h1z0n7Gfm2yXmpOB
	 OunfhCADQUm2ZTL6CKRSjZYLNHxkw/l3/oUDWY/6myQe381uGUccuPxNpvKa89lhK7DtU
	 Vub82LrnCNmLvA0Y14cOw1NpnU+slW06XFcnR+Kk5CvzYiKYPxoIYIBXqW7XkMRed1Q2f
	 UFjeU599M5RBLQFdJWk7CSjpU3+eiFFxdcHVOdBZaAQHFE+cKLmfzQA7IZZIGULKpxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kolA2Y4AJfMGwoRATcRlo1MmTtgkGo8kYkJBCq2zdrk=;
	b=iYgpsawbFi6M3fzlFUYSaoSVxIGWz53GxOiJh3aGC/owmt85vElO+i/kWLd03Wjah87/
	 E9AcyNsSci24Lg7Wn+p9f+ie80pysw9qwarRyOh3JULo4etrh9tHKgtCOZLqJmRCWuUr3
	 Dj7xQgP4Rx4TRnmw5steEYTsyqQjm6zy7o84+KDWg0y7nDVZZr2kvLFTbEr7/Oleupx/E
	 n/7zMZVEV5u6+V/WRml/iW+hXP8ZQtAr5oZvAX4FqIgUvqZUHNZJk0bDeGXXszw5mwZMP
	 IwW0Q9Jrt28ucIvK5YoRHjqvplmIprQELGlyMw6tSuoEeE/CgZ6+tToyTUKrdXy3jeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fQsIArf2;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F962606A323
	for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 15:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F962606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fQsIArf2
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48ed188ee81so487861fac.1
        for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 07:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797520543; x=1798125343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kolA2Y4AJfMGwoRATcRlo1MmTtgkGo8kYkJBCq2zdrk=;
        b=fQsIArf2hvXs71NMvchbqobsSBuS3Uxk9Lrqc10EwzEJNmiNZBaDk4N0QHKtoNqwM8
         UZaDOAk4MzpIJjAGBqtL5gCaP/XSzTaJeIEXpXsYUyMSoND19f2vn0rQYCUex8/D+5WF
         a6E1rHAPv81UWpPxCoCmjojzNCM33RJsJBH+xCos5kuVcasOJb5GRjQvQmrtLidhP6iQ
         6MK9XZ86ratXkXiF69K58KOBUYhhuOIDxBMlJnpgjy+IA3CoYTU5MhGjcVo/64XVuYeJ
         D+eEEhCYpFhu0qbe1Zv4MnqazV0C3S1gLEj2pvQL3J12qhNsmgivuPDyT8VefUVRZfBo
         UH6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520543; x=1798125343;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kolA2Y4AJfMGwoRATcRlo1MmTtgkGo8kYkJBCq2zdrk=;
        b=ta0w4ri2S5OMNKr69cQNK9D/TM9UeR9YAKMzfVeMtjF2WJdSnEknevMFYCR7G5iuR2
         V9Md7oHZlonBjn0IF95ccUX7Kp6Uvkn4QqKOriAAMUpgi5UFjgmvx+FHkJ7PjP1JH3FJ
         fhA00K/E7ihqKR1oNYbevRJZhTJJEsDcfNDJK2X7ni1Z95C3/mP0Hyd2p/eIuIL8vJD3
         przdWo5lwHZ2oikStXT/5Yy3q0mi3f01AMgaNqObS+1ApCeG1wCO+NhXejBtBgPsQ1xG
         M+RzhAAnD8hNukcNeDiju+QqhiVcurSwqVgJS/Pt6swnsefI9Mz+rhw91fv1PphDRVYI
         u9RA==
X-Forwarded-Encrypted: i=1; AL+hErEA87ILlh5/8kjWN3fZi9v4yZH8j/Wy14HrS390AtmqFnk0r0UwULXpkkZZRX68tEsBiNUUM7rFYB5E@vger.kernel.org
X-Gm-Message-State: AB4q+uGMVV6neWrZ0cd2LGS3rXg2cfZWvXnzLB7n32gG2l6iNIBb0jBH
	HSN++SOtMJhtTwVOsYpT1wK7wVgsVU0KU6F2lz0AcXngeM/qS+jQ92FOEKKxe9g+RYI=
X-Gm-Gg: AZFdTZfhDcl1IGwaC0Phr0+MvzSxGjQNiBIe5XrP6pL6EyJOyoSGIyHP5FxkATbUPR9
	zTXf2ViTIqhvOxhTycIKL1VkRvYCo4VVG8UEsw4b6cKs3nwEcqic0LlteQRUAvGUcCKOEbX+aUu
	eeLMrsBTRE8yQBKowPJBz+mEuTQm723szt1NM8woeGcClZszQvmuDLdShptymez0lC5z5zKfJC8
	1gWKvjdhrJTZUroxGrjO9B92BEpcG085/omXTP6ace8jZqhDt5XDTj/HROTAH8Vym+1ObtwaWyz
	htKWrM9l/n+0Lu/d5bMl6gdIOQhaiHLgNhH/jVKrx5xAV4/veBpbrSqiRDC81NdG3LMt6KIoJpc
	fQfEzAfrT58NZezX9ALVFzg3JskzlpWMAxGEsOKKGs/mAYs8Fqi30UW4dFO6A+jp2e/t9hIo7em
	19cZ4VUpz5XQvhMYqoSvESh9zvkD0YzQyFjQWcPj13l3I1cS8WWBf8agMGeHiL76E8V+wiVvXS5
	uIPzXtMz/iMLK5xn2yA6TmC7eQm9j/fz7fXucPyQlioWTUaKLTg0AcnaQx2bGZ+QiW+lNdCe8FO
	F1V+QT07vtiisI3F1jDxfGBUNr/KpdcMyWPVdfsMQvFPRVofpbz5VMMjAznwa28ngXN8XwB9ZZ+
	QlAP8sxnlBOHhV4lYNvmGFDNywlJEE1WCdB1wP5EozokvczcqWeKYtD0pHRtNPVEp0eIo
X-Received: by 2002:a05:6870:700a:b0:48f:e0f6:bd58 with SMTP id 586e51a60fabf-50c8eed1d07mr1467811fac.41.1797520543123;
        Thu, 17 Dec 2026 07:15:43 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm7608734fac.5.2026.12.17.07.15.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 07:15:41 -0800 (PST)
Message-ID: <0c19f319-d299-4fdc-af24-3ae40a4ef9c9@kernel.dk>
Date: Thu, 17 Dec 2026 08:15:40 -0700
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
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org,
 Yu Kuai <yukuai@kernel.org>
References: <ayPvap44K7SVmgDO@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ayPvap44K7SVmgDO@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 7:19 AM, Mark Brown wrote:
> Commit
> 
>   a8a5057be6f46 ("md/raid5: grow stripe hash table with the size of stripe cache")
> 
> is missing a Signed-off-by from its committer

Would be great if the committer would be CC'ed on these kinds
of emails too, as they are the ones that messed up.

-- 
Jens Axboe

