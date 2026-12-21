Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870919;
	b=M2BfNuViMrV0zDWyYEvt5pE5Lt5/rL/Elt45IfvrAHdahU5pjRXAxi8VkFjjOQAy5JzI
	 fBhppWYvTBI2Nh2Ae/S3MwLp6fXA4GqHuHddnVINAUzT+ornUDNdC9OqFjMAf/0qeUHTp
	 SY91Hi+dU7E2C8nbYl6dRoqHdSbcIH5u6nCJ2/KX8UaNnoja5mtcE02jL2y4ShfcsfAml
	 O/Bm6/gkGI3qfoqVgPXV4Fuzs47uHDZPYRz+/EKM1ZZAxFtk9MbaJE5FuNQ4Q5qdW/rjk
	 z1MKPMkWcBw+GK1WPsjJZ5qJ+Jfgdp9rZ1d4l8svRrmCuvuC29BfqBqN9HbOmlRvCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
	b=UJbh96HTgtlUWFTZ1eHS7ATruU/x2gVboCRSz9icddTM/mlag/8+a8Sow1W6PEnYRqd5
	 yf4WO+nLHj7L7d4KAHlD21MYT0xjDzRNFE83TreS9r/Gbppwu3Zx16k8XtiMjk+62LNc0
	 7yRHw17yOoTi8ubJhsYIOoTgWQfJIQydAYy2RNFRdm/9fEF8ZosvxSna6NQGWbXztr8FM
	 jbNyrF3aJvGtVpKFil8CkmDCIgDdEmhGPCaGf1VAX/P7B74eKZKeumxNj99TIYRwbxKge
	 EUk8ZX0J8R1geuC2S3q5pMugexpIq4qwEkhqCnXLzFIiK3mEglX0YCTInfznG6DyxBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDxQq1Im;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE23B606A686
	for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 16:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE23B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDxQq1Im
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f0394b923aso2524583e0c.3
        for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 08:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870914; x=1798475714; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
        b=DDxQq1Imx41Bn2iCSc2GUZ+CLtf/twwwu0IK+RIIeP2edqI0FB7faG1K+rxlRpa8wf
         aIUlVbgm+uO3o31vtJhPng6IA/m9AaAGklCAQJk0iqn8DJnc+HcYuVIY5gNxv9+7PYGA
         Ryh/SKMRNH/EipJr+Wd4K7XNabqeqDiQLJa0FMWIIQ4ijWMEafu2mpS+jgJuGW+RyK3W
         5PnyDPHo0Rpb+5Dt8OA4DuFxIOTVIuhVyB5kHPcZ6ZvkAWcWBJck2V0vX6O2NHKgs+u+
         zSIDmb/I9QJajJnlsyX01x/heu/QuJTURZ37pkdrtNwhQsENmTXBzVns3rjGDo5fMoYA
         aOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870914; x=1798475714;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
        b=pOUg6rEEqDfEC76OdApV956fJ617k2YQtMm3Gero+A00xpwRH7NcZtkpcZb4+5N9sF
         ayM0v0fPv0bIvkvm3ttKu8y/nUvJiBDmt9MazA17JjhPLDbHPHcCtb0FJYke5FGmHdnC
         3ifHmtFz+pJHtk33mP+xbKo98E9ofMRIRqMbc0jeLg1lh1iH7he5DsJPGgOb8nCNI4e0
         W31RGAN3Sp8S3Apz2TcQ109/eeN8GdJcBD6GGa/pkitxBIuYmQbNVcFpCYsSI0htDq9E
         TVPl8cJM//7f9Fz0B/A31SRX5u3aZa+AMJiWcJ9+4Vlqei3OUH+otn76BOOw4s5yipvW
         DJhw==
X-Forwarded-Encrypted: i=1; AL+hErGnnmMW+ModOr90ZUZgX595Grh6fjuHFrZ5SStpmXFXB+omsbSViD00JQk5kW6dPQ+ATFX7ZHagLUUJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGupZPm2loaSHMkWH2UHdQfP+VAj52gx6RUDY6MfiXdhFR9li+B
	jBd0S1vZFZkmZZs9l1O264C8KHPTtui+iKGFlUIJ8zECfeRDD0VAYBsU
X-Gm-Gg: AZFdTZePpQ+qWtLKc/v9O0JOSU3Pm7MBD33922HoWg04IycWzWv3rcHkZwbG0ZOhYrs
	/PmL8HKaJVPObKIWM1Wh6gHOfNib7fREXTOyMSQ00ivRJdGAwfxdWrPg7vnDQvG/YYxQ07taT4S
	oQR7t4V7VoktMKduoCaPhAPfktXsxL1R0u6EV62C9VcJjvw0V2VMEOTmaMWKrDitEV7Nc69dZ8U
	zXNHlb35dirwnek3ZyOhbDc/ozJ6d7gpt/y4rYubjbYAtZlDKbpilhVssBZXKV1C+j8LSbofdpr
	p1xi5+sfnlpLh90QrXhINWoutft+MbXxRk6guesc9jRvf6oL7GXDwpVXi4OndtzUVLAwTLLlkGr
	qs2oJIYwWXm08rLGZKH4/ODGR0C6O01fKSCqP1FAUmty3pvof9hEzC7D7Pz/QqTScPqJCnNX3Xr
	fVPXExaNPGDfKUIjcUJCKwyN52tvT/IZMHmGM5HAftcJfcg+amSKtZqa8vDU07vpiDV+rGeLQ6M
	VHreLGrKt8jozkLUdlbSbHGy/8HnZtbT2Eyl38CUfZH5zfQNjTSlrQQ/k1FC+VWTSQS5PP1LIa5
	WS5TCIO3RbZaCt+7fb8OjE6Bgt3zD4tsaluk6r2fzzfXcdiNy68tGI5RM3IVfUMJalO8qMvN1H8
	HYNdmgN5r5ZwJOpxqYt3RDhOZmKGn25LmvPbtrhpAXpDEJSHrBcPZ1zy+IjctLIJ2z7C1iLBbQQ
	==
X-Received: by 2002:a05:6122:d2a:b0:5f0:50f2:769e with SMTP id 71dfb90a1353d-5f1d9f4d6cfmr2368320e0c.20.1797870913585;
        Mon, 21 Dec 2026 08:35:13 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm2245724e0c.6.2026.12.21.08.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:35:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 08:35:11 -0800
Message-Id: <DNQK1QG59ITZ.2VJ42Q8VNRIZ9@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Linux Kernel Mailing List"
 <linux-kernel@vger.kernel.org>, "Linux Next Mailing List"
 <linux-next@vger.kernel.org>, "Samuel Wu" <wusamuel@google.com>
Subject: Re: linux-next: manual merge of the bpf-next tree with the origin
 tree
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mark Brown" <broonie@kernel.org>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "bpf" <bpf@vger.kernel.org>, "Networking" <netdev@vger.kernel.org>
In-Reply-To: <ayk2M37Gf6Z4Bo1O@sirena.org.uk>
References: <ayk2M37Gf6Z4Bo1O@sirena.org.uk>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 21, 2026 at 02:22 PM Mark Brown <broonie@kernel.org> wrote:
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Thanks. The resolution is correct.
I already mentioned this conflict in the PR to Linus.
