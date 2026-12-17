Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505587;
	b=quJgNEGV8AvHWCsSY9kmrRY70Z3lkKO9rMREusdafMPpyVks9NNKnr84PxlKNVJov6tG
	 sXaiD4AjkaaXUcU8bxucmkQXNH2hKkepGLq4NVNKRI2kOyAy1gyaTKnd05eGvDB4sgH0e
	 mmsUmrA0wV0qsdOGmjT6XPONza5PiYsjkflIWn1xUHJGUeKmyhfLs/hC2Mw4wbml7uXXB
	 LdrUgvGAeBLXFi0RrAYsT40rWkZMS46kLE8aT5D3kNrf9uWUIjqQtqKWo2lyQFXTxJH/D
	 rHsvQNjUIGnlEuu7t44qeGFbz/O/PpupN3EVt5IeE3pE3idLMzMEhxtpNZ2qFNjRJ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505587;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=BmzT86qUVKySvyOa/0RDwS9rnx2+Da7wPiQ4lsc7pTs=;
	b=P2PnkOg5ZW64K0rhVD8YVjhkeUpcUhaBvtsz8I8LD4uO0ETgVCuebz9fPdpfXyEShXeV
	 lQ81t4yyMbgVwUPLRb4Sx4giaUlfx+nt/xQG7+jPVLfKaVpcgTVKwqr8PbZsc3TDei8qr
	 WxnA2Ao5n5K93S9llArLcx+PNg/QuywJQrls7YlO21Zl/EbNvr+OvPzoCy2qIWT5i7tJx
	 OsohXo2htsSmrF+2azx94T4Zgbq5OwUC39I81X3GxWqQUOZVIpyekCuQapmUrqjpPM3J8
	 BSuxRraQfIhU2zoUT/UnHEXEyQ8MlpHEnrSfscoZ9oFuwsKlFj9SDq+XGsNQboO1luA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sdmDjKqT;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3C8606A31D
	for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 11:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sdmDjKqT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 767D91A1AF4
	for <linux-next@vger.kernel.org>; Thu, 17 Dec 2026 11:06:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 20FDA604ED;
	Thu, 17 Dec 2026 11:06:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 15F04103C1D48;
	Thu, 17 Dec 2026 12:06:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505583; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=BmzT86qUVKySvyOa/0RDwS9rnx2+Da7wPiQ4lsc7pTs=;
	b=sdmDjKqTSi4C4k9SjznmILbo59biwzljkPVMJMxUFJznw7UjwDNyYBlPtDf3j07QL1nzbO
	UCDDB8ri1MuuvSv1+LuYxf9yGLR8lYUgdPPj6k1/07l41BXEv3ixfiPysCKwAfenudbmGE
	Rd27SfZioofXeszk1RivvFQfUaTfp3++EuQUH9n8rv4kf24uwOGgYX1+lLA40BgBHYMbNf
	Wi3PNUzi6slwF65DR7Lg69oTnEsZyobpXmfZfGqO3oZRgtEr6ojx/bwbsFfHGN+808v00R
	uu6tPFLqnk4sVPQpQbkudrVVKHLH34KEqJUzFOTMpWhnR8DPlRy7VApNp1aHPg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Richard Weinberger" <richard@nod.at>
Cc: "Mark Brown" <broonie@kernel.org>,  "Richard Weinberger"
 <richard.weinberger@gmail.com>,  <linux-kernel@vger.kernel.org>,
  <linux-next@vger.kernel.org>
Subject: Re: AW: Missing signoff in the mtd tree
In-Reply-To: <871p7hcp8p.fsf@bootlin.com> (Miquel Raynal's message of "Wed, 16
	Dec 2026 14:46:30 +0100")
References: <axqsAycJnfFxLHqS@sirena.org.uk>
	<8d8ca78e-ed07-42d6-93fe-2f26e7aa1206@sirena.org.uk>
	<mxnoz4nx.939ed6cc-e861-44bb-a29f-6e8246e1be7b@nod.at>
	<871p7hcp8p.fsf@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:06:21 +0100
Message-ID: <87ecbgf9oy.fsf@bootlin.com>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 16/12/2026 at 14:46:30 +01, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
> On 14/12/2026 at 19:54:59 GMT, "Richard Weinberger" <richard@nod.at> wrote:
>
>> Adding Miquel.
>
> I didn't know about those 'next-utils', thanks Richard for updating them.
>
>> Am Mon, Dec 14, 2026, 20:26 schrieb Mark Brown <broonie@kernel.org>:
>>
>>> On Thu, Dec 10, 2026 at 01:41:23PM +0000, Mark Brown wrote:
>>> > Commits
>>> > 
>>> >   d80191f4b4f68 ("mtd: docg3: report the maximum bitflip count across read pages")
>>> >   f972a5c9e6e4b ("mtd: docg3: return the requested spare bytes in the selected OOB mode")
>>> >   017b11217b58e ("mtd: docg3: correct BCH errors in the buffer holding the affected byte")
>>> >   f04ea8352684b ("mtd: docg3: invalidate staged OOB on page write and block erase")
>>> >   2136066eb6c26 ("mtd: docg3: check whole-page OOB writes in the selected mode")
>>> > 
>>> > are missing a Signed-off-by from their committers
>>> 
>>> These are still present today.
>
> I missed those while reviewing, I will take care of it.

Actually it's because applying them required manual handling and somehow
my "add my SoB" hook has been skipped. Fixing it now.
