Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419421;
	b=3pRA/PKl8yQzfYQ1aHxWBZX7gjmJqtIjCtELO6xb0e4qW9C4oiQvOd9T5zy3Be848VnE
	 KBaw/Wzo9KhcdHjB7wgCZa1Df7U+MPyYbygA2f8GttJmnesGi5eeyWdRML6dmP8WKGa3w
	 X4gar4ZFfLyLcgltPH/oty1eKHC6r9sKxSvrqoDdSXXpc4CMGwp9an+0Pwl0iTl6VQJAt
	 AIeJEPQYTfq9sVzXTgEIyXB+uvpyHbfJUvjmxDg8F/QmhhZCIRZ4v3aIbmUcl9ogIxbPb
	 X9dndBT1vhlv7ALvFjsPYrCnVrDXuAVNc4wpCoffVu/r9myeRyL/m5tUbMpScaib/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=C1ADS5RJ2XwY4fXkqABtU7yGA7N55bdWsAKV1yHiwqk=;
	b=zPvatNBvCSukjog/lvxIivnF6bysnUnw3TcXmlklSETv3R47G4lqp2at8l15uPssYGhI
	 q76yfZC0AuRo+xu/g9+CPlI04BQGqVcQ3IaUSeMnPd2RC9YaSUtV3zTNeY0ev12F9wm24
	 CQeieAUDhkhfaS0+bFnWaEz3jqcQYUAlW1tiv5Aef5siZjcUc+79OH4v2wPkswBF1fs5Z
	 qo9jH45QbthMs/jNDrUh5ECxO45JkEqReHGBsjSgs5xbuR8kpceQNflFN3n/HrFRtzPeu
	 tKmH/MOF1/HxGMewtK184vyhkg+CcU/Y29NZFTsMHMuYDhVVrCsQ4mpG81WGkXR9qQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gkIuqRJa;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2442A606A32C
	for <linux-next@vger.kernel.org>; Fri,  4 Dec 2026 21:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2442A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gkIuqRJa
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8df43ca2a45so346036b3a.1
        for <linux-next@vger.kernel.org>; Fri, 04 Dec 2026 13:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419420; x=1797024220; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1ADS5RJ2XwY4fXkqABtU7yGA7N55bdWsAKV1yHiwqk=;
        b=gkIuqRJaQLCnW9T9uvZVRz5s1O4SEPWKOHtOjyuw+NnOkUtxv3TASguZtfl1sxMfDF
         G/wsy9riuKzls5y10V5Typ1k0i0DT8y2Ps/g0sZV+WMt97kedCBVN/d/LjTp/K2d5rG5
         ivYB11SlaDwUSuKaS27kYG/1dVwG5ySnmRrKIlVIjCAiF3wuHbfhVUMx6mKAwjxV6885
         aASVXkbF7QdEOYbMHlL9yz8etsO7EP5tSETcYf+Eq22B1RxjjbpfUxXvFKejVjOMMnJd
         L8smXQoEcsUa3xyebVqw45EZ/5RaA87qVUMXlHqUvPTNZxRn+8QsGnIlibV4GQ8bMDr0
         GbQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419420; x=1797024220;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1ADS5RJ2XwY4fXkqABtU7yGA7N55bdWsAKV1yHiwqk=;
        b=d5pDcoBn57oQyXl5oFOsxBt5vLOuXu/Y19EJWvX1CwoRX8dGFClgwWP05hqDQ3jWfS
         L2Z5jgi03iZLSYxjWCJ2nJ6sF2do1xCBCOSLhNg0JQQfLfckTx+w3aJVFHY86xRXLFF9
         WerE5baeYEvMW2d5yx4/c9rbPzWGU5yxQtFKc26WtZQ2xMEU7/SLz6/qs/deGbhkLIuT
         kAyZRmb4mhZ87C8VAN2Nkuw+oHvhgvKaQ3GHDpF8gEDOokNyVcNvX1gPh5TIm2Ejh8b8
         rEbjZYl3aBEh0PrhV4IL1KfGUMftaACUY3/f1hrAkaz6e0mU1d+8FvCp8csLlvLb1S93
         IArw==
X-Forwarded-Encrypted: i=1; AL+hErEG5G0noaPu+ME8fUoRk3epwHpKYhQDvYAzaS2WOEbLGzQ/iP9DeX571nUO2OovlhOr3GB+QkBrIDof@vger.kernel.org
X-Gm-Message-State: APuU4Z8BgO0vGpNNg9ot+R4v7do1t7yToGSZqBpwIpS4YhWNV1I9iPFZ
	exvjgtNCYuhqZmDqMVk9KoF2eQxbMutoh5TUh+8EQMeC5JMj43yjVE6ZekHsOlVofQjh8GzROlb
	YrGEsLA==
X-Received: from pfuj2.prod.google.com ([2002:a05:6a00:1302:b0:89e:d261:98c6])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:9a4:b0:8b1:af8c:73f4
 with SMTP id d2e1a72fcca58-8de2c860163mr2956618b3a.16.1796419420144; Fri, 04
 Dec 2026 13:23:40 -0800 (PST)
Date: Fri, 4 Dec 2026 13:23:39 -0800
In-Reply-To: <axK3uIq17KpkKyQU@sirena.org.uk>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <axK3uIq17KpkKyQU@sirena.org.uk>
Message-ID: <axMvW7Ag-AMwMNYN@seanjc-mac.roam.internal>
Subject: Re: Missing signoff in the kvm-x86 tree
From: Sean Christopherson <seanjc@google.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 04, 2026, Mark Brown wrote:
> Commit
> 
>   f2579e5bc64c8 ("KVM: selftests: Make the x86 SSE register helpers volatile")
> 
> is missing a Signed-off-by from its committer

Fixed, no idea what went wrong in my workflow.
