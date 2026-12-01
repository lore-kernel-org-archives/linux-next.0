Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120367;
	b=tdVnob1Fj58i+677Bi9IL+vJqRN8Emn/yN3LUC7SFK8akbRJ2Z/UO7vO1GSZYPe0WBVI
	 iPm6lB4GJDDO8vfWzeJx4qmdIKQWAZSq0Bu6OBfPxm1+0oPPbD86v3GwUBkcKmh0EHO7S
	 brdm5kJJCjH/2YJW25kWwt0KFM17igrfnOhGtgnt19W5GTpBvwXWBYgeRIOMoD7GWLoy6
	 R/rErOLW34ioOjpbpnpHzKXoSEVdAusGFWSmgSOAwVhjtrC47Xzjt/J81uvV6CkU9B+Ms
	 z0jHXfEo5BYvTu8SnVhePZOr7/DNdUxvxWx+wXFaflG6RhEUIYaLqz0QmGFTTM1i0vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120367;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=;
	b=f2UL3sEF/knrdox1gNB2tvU/W2gkw/TckbrNNjYtiMV5ivHMV4/to0pi/PzwCLFUX1NL
	 x0/luP8tyDw248xoYjH7ZnZ6JadzSWhXNABcn2+aBKhJRLYjWVO2sLpZSUU3jtMmeboti
	 KaHYudvL2+yQSqNows8OGFI+iBXJe9pnXmylKR78xKnar1gchMiraFfIo9SrQoalL9kk1
	 ZYpEz9ifO/CaxtYOdG/zp6nRA9AR9T1uQV5JLNmBg+PD+5qdmPoJRb30F+YzZ2LcDSiKK
	 QhukarWroC86OZ9f9B6OyYoAJg5EmMvuwPtznt08YY1aCxXH343f5Brqy0NMtn1/AVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2dVxHk1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBqQTL5R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FD3606A31A
	for <linux-next@vger.kernel.org>; Tue,  1 Dec 2026 10:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60FD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2dVxHk1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBqQTL5R
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18aOV8851730
	for <linux-next@vger.kernel.org>; Tue, 1 Dec 2026 10:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=; b=S2dVxHk1LDTYBp0G
	y/QKvor0Bkdyk+BNRIu7Z9xZ34pOEzjN7L1xReq7EtqB7oMqq78L18821NElvTcU
	yDeGCUI27Zwnz49f0Eu2Gf0kp3GaYQuPxmQNPkDocaq1OQd0mZufmm2ApQ6FWlMx
	veiscdXYNflFE+Uh9LftQiorxpqJ2t+ZXDKw/BNOgyEFPK+gjYRiYl1FM1hDenOV
	dCk+EO+MdoIgFiaz83WGFUv0NFXwdCBP5vgRjoOwKv6WH7ofCcrXjyyClffuutCE
	M4BWX/PnDiNT06jwV/G4GaxP/cCFWHs8RrMamRRHmK870mYxBwH6mxYbzvn1iMvv
	XdqnDw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg8ek9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-next@vger.kernel.org>; Tue, 01 Dec 2026 10:19:26 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cde9044a96aso7772497a12.3
        for <linux-next@vger.kernel.org>; Tue, 01 Dec 2026 02:19:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796120365; cv=none;
        d=google.com; s=arc-20260327;
        b=or+6ujd+wNkdzw79JMPGWEUbgl9bUYnGG7uo/hqYWFkam6esAzTgKbxSqzfRO+Py4O
         gooayZD64iHildG5N0F1oTP58BtDJ40K6HXbB3YxCFY1TYRRK3ZhQc/wQZTNJY+rfWYY
         bSENGsh1mtKFma/9p8mCLpZtBsGJ5ThlCpXwRn3pT1RO5MDwFQDaagNccN6iEbpeHxol
         GINdLO9HPWqbYVoV20pO09wPfDPrwbtqAtbZAiyv3aOwHwqmdpajZ3ZLsABGTu5RFR5J
         iDO4m3gpFEYD1AvLd7AW3ljmIXsDmv8fCh6Y/eEkVI9mBgO12LwmWIHOUlY8JIaa1EtI
         37JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=;
        fh=aDrp8ai5DODwU82HdcE+YkEoKl3cBbPFd9k8KruJnbA=;
        b=pgss/xhRk3CH1I3+1Dd0T3FHgxAUX2PvT7CNtQgCqjhyP6ItI0zRDhW7dwUqOEmt5+
         +PGgCF3IpCRRUaFQJiQXxkRFWuPfgeui1i4yeoRv3adBlZnkxvZK0T2z0BGeu4KkAqO0
         kxXIEYzmYma7wn5C8yHpgt+RRj2JzE4RWEinBpm9bkIZpzUXsQCxCtNK96zmlnzXmXJE
         bcgG7o9F3G7Vo9X90O4FJ/lHHFfSV5jxeefh6HvkWbDgdQf4WSifgSMhPLlzx3hUzkT3
         svjpCnWYpBbEhR9+HDNoJOKPDDWURSFJ5eSP0HBGzP3moyuV5MvxlBA0Bk85drzClyT8
         KNkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120365; x=1796725165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=;
        b=VBqQTL5Rz/0FscH0p+laOuUDJa86SIa3DDCExA28y1Zfw5BfY+5R9kRteMYW0/nQmr
         IrxR8WF8RazlblpuSznNHlMFh8RAJTwrkUhhuEVUF83EmAfJMlwYqU5Y541d6q6d4awh
         c1gTEXMV3zYqjxGvYl6D7qPEq5vMNPiWzhsu7I9QF+aVE2SXA85Sxm5pDCngnI994tEA
         r9+9SWeZJhExdK2XqqAaoSvaCOyC9jDfiZ5Tba1KzsWCBsQGumrkvIBU4SUhACpKYqRR
         mN0RZgWKrhnPnLfPn0zKhgFRigMPfOBa0d1kbrqk7pSu604CreMJ3f/8E0c3Lghsfng9
         Xk1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120365; x=1796725165;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=;
        b=GQHPhToKlXQ/e9UZgA/SDcRZyHMsXTK3ZoQFeOpHvodXabaw8tDfFTgK9skRHhcUC/
         ps+NgrekYE9AUIIdNqI/ORPTwgq0OeikSOXKyGX60QMPec50C1fRlUgqRwcxjZelEhqC
         bwktEiVC+aE9svtvZ75o62Rle1J8K8xuI8U4hKEGIwtbK3Dgib2q5etU6GbRpnceQfXf
         5ixovxOAwKFdT5UagmcQcp7FbXbtsSGFLbqbFJ4qqQi9hADSwJWks08PxVYshyn1eg+V
         orqawZNV6rPfg0UWU9nu+VPme0wPDFKdC+SlS4pFg6W1GNWEtlIUcCSwMIes/g1F4E4G
         +Gpw==
X-Forwarded-Encrypted: i=1; AL+hErFTWnJNICgiWyIoaTUUIxGXM/DL0xA7PZq6GsshHwoqmF6z6Rw/arY1dEhaRVtTO96edLNvkZPrsIlb@vger.kernel.org
X-Gm-Message-State: APuU4Z9K6A3NxLw5y+KzbyYuDigvI9JIhAbxEcS+9wiohR5PQ/p5SxCy
	qBc+QYu3zR06zvQNdo+l2/lQp6UXbSHnRjX+/dtgBcQeu/BWLy3lNt/Re5YEtfJmFwYFT5Sec+j
	TCAM9WUcfPdPslYo2iJrHMJ4AcSNdfodnXF2g5+Ec3YE/n49YRllMf0eODzpers/jqPwlUFWX3w
	zC+Miu7Lr4zrIepdkeNYQQ2vXhUyvPuXfxsE2pEIs=
X-Gm-Gg: AZFdTZeu1gV7d9cQD5/AU1OGVc1w8H4LZ/0+rEIdRsWtgLdZNsmgy9jt3i+Hk3MAKBl
	7uoTEm3QGL1mkUGgEy4tjaH4p1fou24DUtXTZFMVnOaQCGI1RL4OIj+5yN1NgKsAaP2sHeOsWcK
	yEaNtGrY4HGWwgN29Nx4AxDEAw+LhnozhreZiAft9pA+nOaPXlA/0mylMC6w==
X-Received: by 2002:a05:6a20:6a05:b0:3f9:6c37:4b47 with SMTP id adf61e73a8af0-4014db57b07mr42166614637.60.1796120365213;
        Tue, 01 Dec 2026 02:19:25 -0800 (PST)
X-Received: by 2002:a05:6a20:6a05:b0:3f9:6c37:4b47 with SMTP id
 adf61e73a8af0-4014db57b07mr42166598637.60.1796120364763; Tue, 01 Dec 2026
 02:19:24 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <awg6ABOt_8dO_WHU@sirena.org.uk> <f1e66350-b2dd-4b6e-9133-5f397086a56c@sirena.org.uk>
In-Reply-To: <f1e66350-b2dd-4b6e-9133-5f397086a56c@sirena.org.uk>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:19:13 +0100
X-Gm-Features: Aa3M54q7cqZXC048Vm9PZ8Sd23JVZG6UF038Zm6_g53ZbumyLiCbHKdzvJOSpBU
Message-ID: <CAPx+jO92Z3dyyPjAEZUg2Je+shOb2He+xg_THfnt_KmVW5+6og@mail.gmail.com>
Subject: Re: Missing signoff in the pmdomain tree
To: Mark Brown <broonie@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-kernel@vger.kernel.org,
        linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: BL19YfEEX26X-Cz1sEGUEs5VacxSdp34
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0e9f2e cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=5zC2H1VBSPvWF8QtQdIA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX7jHoVsGcAmgO
 yBwNE7PBnNmduBBiobHPHkaPfICQcR6btixr1PrnRc2zaAltd4hxH0az+lIvYAY0wyb0W1Alc4c
 xAKi0L1dOo2pwvlSShHrsuxf9E39B/AcRkY5SH5XlRiurbLe7XIHFj9//v1omFREs1LJFdDeITb
 PGEnj3xOuiKUw+ujXtARBk3hn9peJML9BCfHbsn4mOic62jTJmX7gFwU6ZsNtNDGY7uY6mtmd2Q
 BBXGBbP7YvY/ku4KncG7Zq1KCrGzrix4IUq1m8JhoypLyOubtUx3i2mSBbLl1L82Cx8HddVlU8+
 uFZGZfbQpT1j/yI0GDFqz9LYUSez3vdioc/OkHPpBgLtuuiLjMfggoUOptdd2JF1Xfsh+6DUQoA
 J5yCx/YFnmdsu9Jyx3AF+0PNBOsd/D16RtdkrEKwyYfy+Vh/Mn71qzXdr4/FWfoBB8WMtSh4Yzs
 dvbRXCMS0qKoRIcQmjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX2YCHaJupveyh
 fmN+2XXfV+oktm5hmwKH+e/pCFJ0E7dYOaZGKFL1AOnVrUAnrgLCvFkJOiDlW+ldboPCDoLcCCq
 Fa0rErkWsBScjM4dfuUhMV6SBbxF5xA=
X-Proofpoint-GUID: BL19YfEEX26X-Cz1sEGUEs5VacxSdp34
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On Mon, Nov 30, 2026 at 8:44=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> On Thu, Nov 26, 2026 at 01:54:08PM +0000, Mark Brown wrote:
> > Commits
> >
> >   070c5d79917e5 ("pmdomain: core: Remove unused generic_pm_domain_data.=
data")
> >   050f9c1b2717f ("pmdomain: ti: omap_prm: Remove dummy generic_pm_domai=
n_data handling")
> >   38bf1aeea3bbb ("pmdomain: ti: omap_prm: Use pm_clk_no_clocks()")
> >
> > are missing a Signed-off-by from their committers
>
> This issue is still present today.

Thanks for the ping!

I will rebase my branch on Monday on top of v7.4-rc6 to fix it.

Kind regards
Uffe
