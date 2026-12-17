Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522583;
	b=PMyJQT0jRou6WCjfJXsO9tQoP+caFhu6oEwxeqp4Miouv9W+6y9WCzRxQFsjcW+pN+ik
	 EgRL7FududXPYzkFYm/86J5vqc2lSVlPdFHfYBCSG9sD/p4QJP5U9MsyBlaK2oMkqkc2L
	 QXylseJCcTqduWo6t8QHuoHxzSw6waWHqKBSDdfamp4u06KbO4lYJuXU10VCiWT8+eJab
	 gEghSLWb+whNLHanu+uku04OxigT9/3fNQtmaO679zZITct3bqpv7dBusnNpbo2WBr2Qv
	 jS0VTpald5FZRE/r5p920Dp+u/L9xFFCSSAziwtkGkf7X0kW19Y6tCqpqA4tHglgztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CtCvmc4hqtZfl5wJOiC6FMnmsd1vGu6lpFBHKmP/YtY=;
	b=kCY7JXALNx8rWGxYc2Ty7Uai4Rlno5bEwt7BH6swSuaK6kBseVG9hdZYPbyITtlWmTSQ
	 b/9rrYfSvvlk0HUTOijLIOELlGwW5rUkHgRzsxmpBJvAoOXOafEAEf9Tht2j87GIwr1Qm
	 ihN/TwVwwK/5mEZ20PODj3pyrKLUTl5iLd9wvVFA9dGh2indDh9Uwe3+VrbJDUXafs/Cv
	 5z4Gmyzmb7tWwjmYcaDPx157YVq/Fse7tPohfuJZ5M0HlIlcU3o7HAW8mgYed+k6GvXe+
	 aGjorzfdNjkwOW3YqtaHFmKq8NtS5zDSHCK9d/GExIa6jzsxEHE/n5FOg2/O/CR73NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=w9SwnVvC;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670F3606A32C
	for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 15:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670F3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=w9SwnVvC
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-53dda625f63so553462b6e.1
        for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 07:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797522581; x=1798127381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CtCvmc4hqtZfl5wJOiC6FMnmsd1vGu6lpFBHKmP/YtY=;
        b=w9SwnVvCbbQk08nPONyRTluShsn4qd1D/HqiYXraFMXsBDt4c14lTkI5k9DDAGK7Yf
         nE2sao4B5kDKCgQTlmkwZvaGCeYEkwCS9Imnxu5z54N/51ASD+eRpc2ylmFdTKAxqJKq
         I8cRu/EZeFEhT02AsdyCrgB+K833SsAgkZg0llvfMsuuXLIUqVotQXGpsIvvqwpDnkqu
         Fd/5m4Y93RDS06nmwhPbTq4TNSeszrhNJRP4uDzdySiIs+fZnZK3dNoa3t+gyilQPHRA
         F3Xe9zwvXtxcVjEhLz2jnm3vyScnxvMW4ae8eSlw3XaC+ztPa7kRKwmvtyi85wCIxLsd
         Q1oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522581; x=1798127381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtCvmc4hqtZfl5wJOiC6FMnmsd1vGu6lpFBHKmP/YtY=;
        b=1lkHTqnzHejez/KHhe1U1K3NofoZSk4ipBFwuXLqZ70VpbW50oqrhX3TeXlOZ9oICf
         dIPuvBnIvypY0mvMIsvOT9jjouCfNKFA3btTbRNoxvJn7y+FBuutzsgUFKRZbeaUUErC
         w2k3re0M5FcKvxWNSv17aPEJqU6Dl76TJVx1aQ53MI9TKykM/AtVgk+Zjd3JEzN/2ZM7
         DnPM59RaOFL2ZW5UsXiG7pLunz5u5Hv0ZvTlUmNa8oWDQBoN8fvjo40GetGJpxCcQZwF
         CMQfFXEVbuD+hPSmzJFhPa/0rVUYJsAP1kNLpL0sopmHu3iEK5TewnymhE8Q16MwaF44
         0mEQ==
X-Forwarded-Encrypted: i=1; AL+hErHGYQcpYoggX9OTld4dmYIaNg2zSPyavdJgYX7NpMTUgIhKMHokXBzNePPX66IjdU6z3HkCA9eW9nTf@vger.kernel.org
X-Gm-Message-State: AB4q+uEybIjeA+z7XioMkeXLM0zx2X94SAcPoreFUHSC85GlHgO45hI2
	YlsO/zGQfS4Jzb2+hq0NBWD+ZBbvzYc0cVbeywTDvzVY9izFNQP51/RvMeWS+f14Sa4=
X-Gm-Gg: AZFdTZcC1hHL/TcQ+dbv+Q9YKpe4RLv48XXcANZYaYdQTjFbMzFDPyVbJvNaNgwIQXu
	MtHedfZZbEo+IaFudYyvfQczV9lRMk+zYRSC4hU8Raw3OFyZTnOJYWkzwqU4Asj8+QTrAhAZp2V
	aJaDKBnxiypVmA/uvvWISkM66bbUtscAmJP0OdMGY5SnEjytroRyLUMgUVGh8440eUen0bUpXYk
	F7TKwPDezS1Y3Hwp1Wg8D9jQt/s0fqT4FI63hkDJFdnmezjr8/Lk3sBD4nbFDzzWWC0VqifNt0q
	RyqqJI98oHZWh1eRkTtgb/6qj1xbLZHMyZ+SqGsFYnsTfNq0iTuCNht774C+FJsAzmj+5PYWL5Z
	uwvjWwPzMhLC+JbnW2G0cmjuGdCgNoXlxUee92tmpa0JNe0dNqh7p7WRj4+AUlmIfKs5Ugypi/x
	lictbNNwaFt1xT1++wZVKLgnI1SoV06wa9qiB6auS2f1/YtYCRP7otGVy6o3Cja6qM1xSV7b87l
	6MZrRUjCbXmX9nnONPRIgQ0sKhPv7uOGqq8wJtB4ZcntQf2HinAvQjnMqk2tFvTzmysL8hKml+7
	duteVcqJhOeEOp09xoICsGpP7txxSyd0YuM5mUHZvx5aVia8DWCJoYTUsRTq0t2pf9k7Of/Hdq7
	a0LsuUBroSInt0ilfox9YOO/MlFbud08GHdxAyrDEUlch18sE0bChKyvkl5VMRmM0UvALKg==
X-Received: by 2002:a05:6808:f13:b0:572:e0b1:18dc with SMTP id 5614622812f47-58272c9df03mr1406352b6e.22.1797522581297;
        Thu, 17 Dec 2026 07:49:41 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm6876072b6e.12.2026.12.17.07.49.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 07:49:40 -0800 (PST)
Message-ID: <3ae72851-1df9-406a-86e2-4edb35ef5645@kernel.dk>
Date: Thu, 17 Dec 2026 08:49:38 -0700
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
 <0c19f319-d299-4fdc-af24-3ae40a4ef9c9@kernel.dk>
 <ae85c1e6-aca2-404a-8254-515aae883294@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ae85c1e6-aca2-404a-8254-515aae883294@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 8:45 AM, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 08:15:40AM -0700, Jens Axboe wrote:
>> On 12/17/26 7:19 AM, Mark Brown wrote:
>>> Commit
> 
>>>   a8a5057be6f46 ("md/raid5: grow stripe hash table with the size of stripe cache")
> 
>>> is missing a Signed-off-by from its committer
> 
>> Would be great if the committer would be CC'ed on these kinds
>> of emails too, as they are the ones that messed up.
> 
> The expectation is that anyone who can commit to a tree should be in the
> -next contacts list for the tree, that's who gets these mails - if
> there's people missing for block let me know and I can update it (or
> send a patch for:
> 
>    https://git.kernel.org/pub/scm/utils/next-utils/etc.git main
> 
> in control).

That seems odd - so if I add all the sub-trees that get pulled, they'd
all get notified, whether or not it's relevant to them at all? Seems
like a much better idea would be to:

1) CC whoever pulled that tree (that'd be me, you did)
2) CC whoever committed that patch and messed it up. That'd be Yu.

Then people don't get unrelated noise, of which there's PLENTY of these
days in general... Your scheme either sends extra emails to people that
need not care about them, they will just delete them or be puzzled why
they received it in the first place. Or it creates extra work for
maintainers, which also seems like a terrible idea.

-- 
Jens Axboe
