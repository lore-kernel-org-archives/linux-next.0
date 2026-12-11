Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982053;
	b=bEyLkgFReYpyiIJ+S5sIpu5OOizODEbnMqH83NYsSYFr4o7YnTVGvlhUPWb/5HwALjhw
	 R3ZA3UX+r1ni2di6XRXlSGMkouzXFZNl1VXJUesyEn9GPE3K/XygI7JPrmVR7YGXtlRz4
	 sMu7pFth9OAs7dsOsSe1kxNikaU3F+vJc9VdLdF+YBoxCTdhNEFi1uzLai70S81je8ogD
	 4ZQBVY7uqbXOdDKo72njK03uq/mfrhsJOaFNH+b4qoBuTiUaF81qyxr8Ov3K/pbUhhBPO
	 GmY6ncOtizLLJUFRkD2cUO+9HKd0VsZaC8U6l5Kn1iw0NrAKze1B9dvfNnXGFI7wjcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982053;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6Ctb5YFgcrZmKhuYYHoGBoQufY11eY5GNpXUHG8lZJ4=;
	b=ic6dZuytK8yE6evXzL2vamLOdrqg6HZKLFqvbcNMYM7MWuwSi2Y6nOtefGRABp0wwUUB
	 zPgmNj8E09riJlfXOtroNYmfk+vmnPAyNxoqMY7+hgAzu5Pki694UNzrtFJLsKBPILg8N
	 jR/cFm3oN5PSV5AqOr5MwCU1BBH8I7x9MZIEuvYB15Pbm9zPJyaYAL40mNEWCrUPs/sNt
	 qsmdN1pjDvc4qhp4QJyjcOS0utiz0qcl5stjDd2DlrSGZFhJOZ06ezmKshviX7KuVgkPx
	 KtuGfoqkbZ7pTq8dhTSh/ViraM2NWQbLqzOGD7miw5xnh1dMzjwZZcAiv5rA/aG1UcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CAA606A334
	for <linux-next@vger.kernel.org>; Fri, 11 Dec 2026 09:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CAA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57148b8ec14so184739b6e.3
        for <linux-next@vger.kernel.org>; Fri, 11 Dec 2026 01:40:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982052; x=1797586852;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6Ctb5YFgcrZmKhuYYHoGBoQufY11eY5GNpXUHG8lZJ4=;
        b=muBWdGrRwHBgB1iMans9i1ONL/Ihpalq/C/3NGnHlrQ5KeBMYymhXbazrRBeqsTE6e
         VdGZ5FF5pDjB9DTghMoz21tUmjvwXCAkD0yCjXmCZgS09pmZp5yN8TNCcVlcccJMsY54
         yTqkJWZk/iqOBo6QvMPHCIQk2J6x8EzFshJpUMcsE7usU71scLDBzSX7jN8WA8uaVbRt
         xHv8gXxF2fWadhpsIi1l8hsl7fzQPIdzHuIc/LVcSYbA7UnykLZomJU+x0FOQWYBL8sh
         blkJFUl+2nXYw4EnCa7ZesJim2UB6x6SeQq5gjhMxKDUanizchrZYWd+2/oiUKx8Wlsu
         LeKA==
X-Forwarded-Encrypted: i=1; AL+hErEHcgpsogAi/H6bslP7895kaIGpH7pOjIpVYNb+EJX1LD6xWlmzZQqSMhtcWwKcXLQ7aUNId66HXS7r@vger.kernel.org
X-Gm-Message-State: AB4q+uGtqTGDJ0r5fGBr+plJ6mFD3E25UvMQJhENvdABcmUh9IdTERVv
	CQSCuu+GE90XR9P0cKd86a7Ig3hatcjsIrqC2jOsEXzzWac3kZ3iUJdPsIdPfw==
X-Gm-Gg: AZFdTZfhvK3L/tR1SYFe6T2+/TG6nxvlzfsFUKNIkNOBWXdqlzgmnU6ZT7p7t09qxO8
	WXbPJbO4pIlcMXojlNHqE6NBtbDDV3/0mBGobehbjeGuTEKgOtwmbEc/4K1NQs6r0rmEwN5q4p3
	vQR5h3snvtP/eGZX24Yo6+UX2WJtpScm9OYIEzgwIcvVgNXfNdCll3uDOAyZgSQHvDG8pa34aaF
	+qA45YQyIKA7PqW/4nRlxiAfVkTMdwSa2qDgDlt5gJOVwRKcrZ15EWDdKdm4jIMJovse8ozjPWZ
	/tfF6mGboRqwSBjRDtR6KSHBl1Ku48a61BJMFZNwr0R3/kjoTM/1Ng7X45KiYgK4Hs6UNcIbHkm
	cEgzvvM3O23gszVZhXq7Tt79uQUqX0ASIk28ZSWxxuCLGUvlfC8uKNjx8izb97UM8u3xnloloBt
	sXV3Oay6b1R41xMnV0B7dtILm9kOfLst+dfM749uyB504I20M8/MvNJMkl+ZqJtIIrH9b/Q48TT
	ReO8BrovV7xMtjoTMClPW84THS35p7syCkqQJ4ylv9wIW7EAZHLekv2LltBPxlR5Sbtau7EKq+E
	sphLuJ70Uyf9dzp+C9MNZRebIN3GjfTTrC8C34FTf9AKlbyaRK1+EBYCC7oiiBxWxV1FGw==
X-Received: by 2002:a05:6808:1a09:b0:575:c9b4:8c16 with SMTP id 5614622812f47-57fc625ae03mr2035801b6e.32.1796982052089;
        Fri, 11 Dec 2026 01:40:52 -0800 (PST)
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com. [209.85.167.174])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fcdee344dsm780861b6e.2.2026.12.11.01.40.51
        for <linux-next@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:40:51 -0800 (PST)
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-563a0462094so310711b6e.1
        for <linux-next@vger.kernel.org>; Fri, 11 Dec 2026 01:40:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH8rcCNZPbYHkDWgxHmw9LcgRrrjBLvsZvpwa5BTJoDzttvZ7NFieLYqbkRE1eLuVQFW6b8ARjWrUEh@vger.kernel.org
X-Received: by 2002:a05:6808:c296:b0:573:f2e:2c17 with SMTP id
 5614622812f47-57fc62afb7cmr2033374b6e.45.1796982051364; Fri, 11 Dec 2026
 01:40:51 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Abel Vesa <abelvesa@kernel.org>
Date: Fri, 11 Dec 2026 11:40:39 +0200
X-Gmail-Original-Message-ID: <CAEZQSscFpbqdzSt_HL33N8O+tK_hXRmJqSttq9G62+zgNH+i2Q@mail.gmail.com>
X-Gm-Features: Aa3M54qa8GPx5MsINMBVxsjZ6XXP4XTVlAKT7Hug6rXAlxXe1Vw3ueUGGuJ3lwM
Message-ID: <CAEZQSscFpbqdzSt_HL33N8O+tK_hXRmJqSttq9G62+zgNH+i2Q@mail.gmail.com>
Subject: linux-next: Update the SPMI tree
To: Mark Brown <broonie@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

The SPMI subsystem now has a shared tree on kernel.org, maintained by
Stephen and me. Could you please replace the current spmi entry:

     spmi  git://git.kernel.org/pub/scm/linux/kernel/git/sboyd/spmi.git#spmi-next

with:

     spmi  git://git.kernel.org/pub/scm/linux/kernel/git/spmi/linux.git#spmi-next

and add me as a contact for it, alongside Stephen.

Stephen, please confirm.

Thanks,
Abel
