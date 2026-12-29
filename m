Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555694;
	b=HLb6iBCzCiV+plk/j8BWJuemWZxJeqLWKjuC/zmrXgoCyuHvxz1y0fYxPvaD4gKkTNWR
	 emH3TwoXGBc9c9VLy0uExwslZ1CNCfVWl9kYhzoXOjNPJrH5dUCxmomoEdOa7rmteTBhB
	 /r+k/X9CJFJYtwzAEMMXkddbqU930S8rWD+j3a1gc+TeUj5xeNnfVB/R9/h+F7yOyK14E
	 1ahH7C7KTuQ4dO5XbRGIW6w2tsBQGYYC0eqMB14z1A5pB72EWg3OoxjaUc1leDeWnT3bc
	 6REx1nKijJxTNdekkInAFB3yIRjuvXZLSkcgjktONOI58bYHp7I5oN9601dht9Lf2Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LiI+P1dgS2ZGNFhiq7hkeQCkofleA6VhcGYpxn694HM=;
	b=rYbcp9ttbm0K7VUDA7lKw2QczglpL5E7ORfXowVbSvxtrHcCt/EuuoXVhUkvQaIEB4Bn
	 2WO5LsSy203j6EdLdPfVw9T/PPjWdF20Wr4sZdTHnSgKjzOOjS2cFyZb8uc8p8dmLa5fU
	 i6oIF6HFi5ACANYgnGrBwOgEA/Q6FaG4RNZrC/0Itzp5UWsMLqAKd1Sm2LabwmBfcvbU/
	 KSZofrmF/iAodRKu3jjFOtTB57cvy96OokXEocyC3nmQd2T5COEgO5kdjvAzQpbNlui/c
	 Qs8BmpUd25WmHS/ettMgO6gizteKj1OP7nP4DgdZtZRG/srxqMUbz9r1qIfsPcT66Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SWNxrm1A;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7721D606A335
	for <linux-next@vger.kernel.org>; Tue, 29 Dec 2026 14:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7721D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SWNxrm1A
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso13955625e9.0
        for <linux-next@vger.kernel.org>; Tue, 29 Dec 2026 06:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798555693; x=1799160493; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LiI+P1dgS2ZGNFhiq7hkeQCkofleA6VhcGYpxn694HM=;
        b=SWNxrm1ATJKmuJREvx/wl8PthuVxlyGjlLAbXKPd0LuK3SHBWjjRIf6VinLrGQVC5N
         VlDWxxJHeiJLMsXn59FRLvD1Ccig5zlBkHvYB09hXPTQhPinMF5OC2cvZBv45jS1SwDL
         Dpk3KVAb+fbIk7WWlgmc/0nCzYq/vYO9XYksaGmMFBAagwx2myYqQXeI0b3DsaCdGXCH
         tIfdLfroUDWJK7bCUK64Ya6zx2I2MRFGZgyjy/c0g+wcu2vgzlUzLL+jg3QtFeUWYh8a
         eU5LlTQV5CxjeNIe2e2vk3rKTDWgoL+rXbWp4GDQf/xqgLdgdXSXY1ukCY82kMQwFFic
         JtkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555693; x=1799160493;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LiI+P1dgS2ZGNFhiq7hkeQCkofleA6VhcGYpxn694HM=;
        b=2BnzmfyRoDh/Z4faQnlx7sjzPd5TjrzoudSqhIjukTtSkr9rICgMNBWv7+RKenIkPp
         I/SEdOqZ3v5sF+TGSpiC0nCua59Me++pRqSQB9RYPU/pEY0zAhdi5o3hXavLJzTEPIF2
         v4E9vekApx2epF5w6oKpq9fXbxRLW9GHtbkqe+HKJfwE26/MarKHpwn7Ae9hq3EaoOSF
         c9SmtRh67CHIp+wKEGAx/mf7DLm03vJHlhd+JmKfSAkYVvQZUbCrwEvifHKm8Nr1sCW1
         YvcJtEs/YPTVJgglKQv13e4+yXsXCGg+OdOTmgsOq2UZXQvCaY8v+dQnDszFFF8RzLZc
         qmTQ==
X-Forwarded-Encrypted: i=1; AL+hErF3I2kNHfnqU8NqnbJyOJh0lTHDnU6v1hglS/yqE69aWq3wL1IBEWk/7haN+ZObMszsB9z2z8bbllTV@vger.kernel.org
X-Gm-Message-State: AB4q+uHpO5JSIkpb7oiu2xdv4tMlO1ce6beloZNMJJPTbs5S9uGdk1UV
	hf5o7mfcOYQ6KSSYhD4xa6zowz+nB+xzgz2+2bcs1Djt2pbyBiz/Wg46Y1Pt9SDLb2vz7RcpFKE
	Uo9T9nQ4=
X-Gm-Gg: AZFdTZc7c7CLZZYUr2f+sqEQRVVok5STXsPDKDlX/+yaoRaB7MgaKaPsMTrnDdyOCFk
	51EqIzEfZEH4pR7kLxjIpmMnvVoG7tgTO+WJMWZZHY5xaGgZeGq662K5K8d5IR/VWR1EDbdyBrr
	RB2duzcZSBweo4nfMYVJJMXQIdMTc83RW3T5HieH9JikDfRPXnHFUxiDjvrbgqVT7SxY8mjrh8F
	jSrAlHImv6eZCKnoJtrQ+RHFV0lWHmOciSb9AMsem4A+cKI5Q9njAXYct1iSxVIftcnYQBbISpy
	NcYx0S4OjapASYSmKMWqv95e2wXIKp5FL7llc3ujI2jT0zUqn/YCw57+j4PhOupFfCxuxPLXnn6
	C6YvHWYshGZfh4OJBI9p2t5ETitJjnYb2sbSdjhEZ3vH+oR1PKqeewqCNArTSbYOOYqi1mFxs78
	zLEQramaodRwvo09C2bgmL9abRtLwtgb9blbM+F4GVu7Hi2cIhmgPHlqEPBFC55HiJ+HyftEffd
	JW0hrDmIT5JoLW2novfgl8S/JDyjCbpkiGYL5s15Ykf3WuORSRAm06Cg8Wq6j/Q7qZO+uNm2cDx
	bAHjd+P9rkoNCkmu4IqKF9MsRLlE4UAEqyz6BIQNL1Tfgru4mnwB03H8a0z2EQ==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr383389925e9.19.1798555692952;
        Tue, 29 Dec 2026 06:48:12 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm645317745e9.1.2026.12.29.06.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:48:12 -0800 (PST)
Date: Tue, 29 Dec 2026 15:48:11 +0100
From: Michal Hocko <mhocko@suse.com>
To: Mark Brown <broonie@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the mm-fixes tree
Message-ID: <azPIK_u29phQE9ZX@tiehlicka>
References: <azOnkjoNIPv5XgCk@sirena.org.uk>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azOnkjoNIPv5XgCk@sirena.org.uk>

On Tue 29-12-26 12:29:06, Mark Brown wrote:
> Commit
> 
>   cbb1e21336257 ("memcg: wake v1 OOM lock contenders on unlock")
> 
> is missing a Signed-off-by from its committer

Fixed:
 + cbb1e2133625...1e4f656529ea oom/for-next-fixes -> oom/for-next-fixes (forced update)


-- 
Michal Hocko
SUSE Labs
