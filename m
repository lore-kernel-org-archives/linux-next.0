Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550784;
	b=uOryKmiGSHjfDcN3nzm+nSgld11euSNCKpeLOuJSCLuVaLn6Nq3kLGY+aFNTQxlDSakp
	 R4rnWaIdeQ9wCJ0MRGDSfZDZm1vcUTe+hJW9//dF7uKcafBo/NayouR3/gqfnws2HzIeY
	 eUwlyJESytHXBlS00C6FwnaaQbCi98ICbZZ+mE53VsTgIbZ9+MWy2FTX7+9NGokv4CB+V
	 cEeUuDQnfi5WRNbMmPL344GSWG5tBOmtdQOjPxcuql4ew2N7Dgy74H4WHGUdiZWYLcp1W
	 JVUEpcEf4WCqXyVLBaAZj5yTefZoSNK8/+cn75wwJvy/f7dtpvRpcySRXpUvhAGDq5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9frdYWTJ5UiHhhlT5VNHvIktEb29oL/PIBNXuhe0QLE=;
	b=Qq+3y6Aorn90jcJqzgHAzZ3KjWqwR/nEE6bXeSWcM+E3GhrafFyaMHcFLqDy/pYd3iZt
	 ///FyGU9td7Am1jU6jdW7Hnpnsy62swSMuNEs+BcH1uV4oHfvMuoytKm17RbypfQe90xo
	 JAw4paOeM+QcQqK1UoXiucmdK27L/wycTYhF30Qog4/XdQKUgxacCwNGxI2XiQbOENNju
	 XEmZDPA3S4naRMGgnf1u4QY8ZeV9L8Mjb5QGXHAKdy5O7t+TIekC8jkBtg/MxqilOtmx4
	 CAz8jyKYftPZ94TTA754QhsruSqahitTWyb4+Gex86p2VuVzKa1JbqvUUZiuiY/pKNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NwlneRX4;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6073F606A31F
	for <linux-next@vger.kernel.org>; Tue, 29 Dec 2026 13:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6073F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NwlneRX4
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1cd844d8719so1385022c88.1
        for <linux-next@vger.kernel.org>; Tue, 29 Dec 2026 05:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798550782; x=1799155582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9frdYWTJ5UiHhhlT5VNHvIktEb29oL/PIBNXuhe0QLE=;
        b=NwlneRX4b+1es04X/a53mlPppOKFEEFTfouhypAWIrwJSb9k2uC26LBR3aplSM6dzg
         PDzSVAOuMEAlGan3kuDZssixOKp2pKBhyiPaz291eD2PYVscO2nXWkp8O2A4dxNWOKRt
         fz8KIS8KnvAl0kyK/i5ilemBNzzvNVGye4c0NLltuYZ08f972+5j5mroz8FVSr7eRdC3
         QZbIsDupgEtuHDWRnAAVW8OxlRtWs/4zGdsbmiNQPZhxsL+epop1VhLSX2BJyOpRTSn+
         ale+5EhzfMLQVMO1pWEmyby3ujU+px5o31zvmImmAhyH7GcNC50MbOsqMOnrN5jo18pC
         GF4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550782; x=1799155582;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9frdYWTJ5UiHhhlT5VNHvIktEb29oL/PIBNXuhe0QLE=;
        b=w2Zcft0gkwIDeoUW6jfjbvWRLU+ZDMoNG0kbTAaNeJwslyZNT1Iyr4Ugfbc5yoUAW8
         BDdHjC1dK0sSgKXyQFsvrNus12Uh4rKzH5tfnT97YzNk0LONfe7JiGhVbOq6iGeG0Thy
         UrBGcQaH19aSaumg5f65e/djdVgUlsLbl/1z6G86F15mVscBSN6oD0+wjCATJQM5PR8u
         51NASu1Z2Lss3LJV+ERG2HpTXqoF56zMtDTM7pvArxBx+bVWj6nVpSxqmJHAlVIPcw5f
         5KQM81QIHZ6zldN9jYIjtf/fh4F+0pxdlvX5AgJ1ZbsYUzy99NnLaGtl53T/4rQxcEzZ
         dzvQ==
X-Forwarded-Encrypted: i=1; AL+hErGCwjpSghPKcBOAuSc+B9oXL7slUhsxoELeq3ePz+3rpKw80DBpFlgjvvcawsRGMI6jGWStwAUkGecq@vger.kernel.org
X-Gm-Message-State: AB4q+uFqJVrOc70dMJcCrUg89mnOKtL6FX8tSdJ9nVlHz5CKSQP0CO0I
	qXbXFoHtMHiDD52hR5C4fGyV1geIebV1Fq/J00rkLQuph2xo2NOVBH4YEJT6JaTskfw=
X-Gm-Gg: AZFdTZeu9FEX50FIYLygsBpuvgSQR5+4spS4NdqlYBF0SZbdfjF/yn5CJ4Pja+d93pO
	6VpDva+ocLIWVhzFoorRZ8E5RmfH0Fko05dqIA+xDb8ChuuaS2t+vSIqA+Ch6kmqhJHAxxGHPVB
	2eO011bbDTOUbfjSIKnXHHBozaRycurK5DFwPLDv/3s/zF5048/I/QMv0FZCClQE81qlgZMNTa3
	bwHvrSn21eI8EERzqMA9EZjTfX1/yzruz8CZXybdXzahKOfHa0u4/8FwXGWvNqmJXS4guhoOW05
	GwI53WeITkJ5b6G84b6lsphjCJT4I+q0YfxxEgan9JfOo5CkKaTAO3TXFi6nJAMt9V0IO0G6Czt
	buLtR4HqozVcY1l2cNnHDYbj2x+mBC7gA+QCR+Ve8oLGG6bA2JG2p5+nMeNC8QC7n0b7s02PB6e
	MqQoB+CgKMge2fS33MNCayXPkKJvGG1Ot8HmAanQS+WCDtOYhEa+JP3Ox7UyIPDEIV2kc4Y2LJN
	wfKkZYY1LwrBPkKsO1IMa5xfcw+4S6M0315PsEjA22FsBH9suSNskXl+JbQ3WoMA9/KdzCICiNi
	IhDtK8O/0bgUEGK/ghg45GFOCPqp1kzq5BhmkWBlCgv+2vxaBF4od7jaonGA1Od22kTk7nSaKW6
	21/XuloHnZoXPEJfrnUeBzT/i/FBBttJoIfriAOD3dt3Et5ka7gEvBKbAvC/T+LfLodA2fRJ6
X-Received: by 2002:a05:7022:798:b0:1c4:a969:1554 with SMTP id a92af1059eb24-1c9b7db106dmr32023121c88.30.1798550782087;
        Tue, 29 Dec 2026 05:26:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm97883164c88.10.2026.12.29.05.26.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:26:21 -0800 (PST)
Message-ID: <f3626ac7-e97d-4add-8397-4b1e657f4075@kernel.dk>
Date: Tue, 29 Dec 2026 06:26:20 -0700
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
References: <azOnLG6sTPud5bDM@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <azOnLG6sTPud5bDM@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 5:27 AM, Mark Brown wrote:
> Commit
> 
>   053203ff7e4de ("io_uring/kbuf: add consumption alignment for incremental buffers")
> 
> is missing a Signed-off-by from its author

Fixed, thanks.

-- 
Jens Axboe

