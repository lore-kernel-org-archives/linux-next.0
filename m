Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679978;
	b=CVrAbMuisGjmn8rX0ZXcAzPp3qvtpswZ+VFJq8WAvzlsvvPWxWzFjtZmiFdjqmwJBOMC
	 pimpTu9tVCE6qppmAfMMy5E5dYUF9YnO93+CfgzYYir0t2e56tpyB4021m3UM+ANOp2Ks
	 hOYWCoaBPgUS0xacefDDD2Gz3G0+WDxbBbOJPTcMCBx8W8pK7sVO/t2d+0IhSC5smnX+G
	 kbLVKwJTaY5jqZ/Qv6hvOB+MwTN5JSHjqGgOZkobk58uQrHfrejUIjDitvWLFXItsXAVL
	 X/NfplDLaqgjvxJ0G8HmdTW1ORwPweAnbqhqSqc27mGv/KZF79WhwaIlyJ8Z4ADvYNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=;
	b=aA72+Gk9OcdsFqe1yRmUXlNW6JO4tCnwWzy4NFpG2VQ5wZC3huqO15hxq1+EwxxVs24H
	 4iEK/fB+VbOMVPOzmr8iWIq3Pn2kM+kEUvPM5sN28a5bPlpWKKV3qZwIAKxTnS0nTIZsZ
	 dkWeQ7DW7b2LQ938rxX+lGjQGiQ/6T718w6GoEZ7yt8ovGifcc70W96+TNWLSllr4eT4Y
	 G0O3lu9TyDtvFYr4J6KjFxz3wHWP8xaENinew162H1hoOFVwGuROtLrINAJgzcZ9wvtxf
	 WCTcydWBQ/OF7mftlgAqNWd9Ip95breUCqUCtS+qsALFQPMmyReQ/OOqxTxCCyZf3MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SZR1tRgf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+X1Rw69;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D38606A32D
	for <linux-next@vger.kernel.org>; Mon,  7 Dec 2026 21:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SZR1tRgf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+X1Rw69
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3Fpv2942726
	for <linux-next@vger.kernel.org>; Mon, 7 Dec 2026 21:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=; b=SZR1tRgfiD+ZxY/C
	J0FAXF4ll1gluRRRkwLrjO3MqOKD1tI6BWqjJO0Qby3N3+3ZUVyVTs9aQUP2g2Yl
	S/MNxC21XIIT2A9tZG/cfT96K1SC6wBFTYOVDCCh09WrFdbwSsxfVv1U7WqrTwx3
	4zQZEJLJwQQ8EmTzGKNQMvvx3mKgIufQ3Yb43+c/VYJnRPn6gu4TLkwSGEz5s3Hz
	VGATF1LrbzDU2BGV5f5oAu1k0/wRmWZtLQ9HzSClqTJThtCsaDYz4sC9kmoJto9d
	Z9lEfKsQhzfArB2Ob5Kca1L2NMDOpOfOG5WXby1g8SQ4Yh6T0ujWsXteB+A9hjVN
	Q0Q/PQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsjw45-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-next@vger.kernel.org>; Mon, 07 Dec 2026 21:46:16 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so5426993a91.0
        for <linux-next@vger.kernel.org>; Mon, 07 Dec 2026 13:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796679976; x=1797284776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=;
        b=f+X1Rw69YvjGHJEq465N+Diotj+EyiegWZ5FfPr26u04U/0CxBPYJf0jPI+dWipugp
         yENrBeLBWBpbIxZcdohLhMs/3CED2sDY/MMEwUk3cKiorvIQdXUtv0iCVJBIFqI+0+c9
         pukmyXJVgwhJx2hzGoClLljcpEwlDuunzkSrfNEXJexXW0PxoertReEA+AzD8Puhpbkz
         xc7II/1lo75vQQq1K+At4EvR7g5wVMvwnfuXSujB0eHPCG6Esgdo/6WDkmbTCkrRFPuf
         HTmrnUwz/Z+3G/ICZUwFz2tzK3sIuGGYS4XSxqxV2kWNa0h6ynVpzbrfmVbvKEXtTmvw
         R8RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679976; x=1797284776;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=;
        b=eMar/Efeh3oOelW3x9Pvx93QVEAPnK7bmsSNCCUQxbHvstwc56cwXuoaL9oO4aasvy
         dkLemLcK3OaGFSOdDogCXq22yYHhK5CwQlVcfvd4If9TIiixoIe3RiARyNmmdIWfqxQy
         ksAFeXksuz3c8oOfBtN+UPd0CfGSAiPkqSfOCBzpAj3A7Qp0QiwVGoIrmKg4UfeQo7cN
         d8ikufOc6Fys15An65p5B8fk+aA7Til80d/stm64jghOoq3/kBb7A7Y3ScypqOhq+1LC
         s8ZwlfgJwIl9+5g3OxTa029tUlVvGXAWG/8LLhD9If7szz5UU9A4dywkz3WIEthd+QzS
         aRwQ==
X-Forwarded-Encrypted: i=1; AL+hErFXzYtqjU06F9gNHuLlW6eS/hDGZgbtEKFdSgmS9mza4sGmBAKoxgp2SpFl3tmKWzRNiU+vBY0m9FYm@vger.kernel.org
X-Gm-Message-State: AB4q+uE/0GTOs+dN5W0vIzofRTVUXlnDGhW0wa+VJWlFqPFusSn4pP1n
	P5UuSNYFR8BzfpuLgx/1+T4po3nJDtMHXf1lx4meIGg/ASmeNNObA/r+ojNjNtXRZRMqzl6CFnG
	1E6u0PCSkppf8FDh/MNQ8sjY19cmM5wWgK+7ED8ymewRcYkP3DzwvyoIqTEP/UiPl
X-Gm-Gg: AZFdTZeWuzv670uLN6BaOuphB62J2rpM+7hS0UZn5I1kwrTYTxaoXh31M7oCpehEXjh
	yhSwegXIWemiegTWNoQS3LyZbIFaY3sF5erz2U4rDFJK+nKFeSxTOp2MlVcG1mi8cQsQXBAmbo2
	iJFvnVClCMGoPW1KieDI/mFksi9O3vTm4JLUhDYlR+/NGEgLN+T32InD1TbtVMf2KA6IvzmSeRU
	RJXwS1KDbfhZ24tAvuUpv+DSbzYC45L8P6caNhxua/E2+6h4P3rFiY26nK3YL69c0ziQwrH+Pl1
	ULemgIApVn8uzDv9t2CzLMlTwpiyxMg3a+GtEd/su2dl0N5PjWx7W3Xrar258GSUxIOgMk47cjH
	TtOW/wY/Tm6QdlwXZ2TxLEFiqYgUfcIIZYz3Xumpahv7a2Y9gEprBUxV02xMUmBzWgTLafXmxgy
	lhzajX6ibP/sL5Q0OucJ9K5/tAXbC5DZD1gR+wNg==
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr11961020a91.53.1796679976195;
        Mon, 07 Dec 2026 13:46:16 -0800 (PST)
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr11960986a91.53.1796679975788;
        Mon, 07 Dec 2026 13:46:15 -0800 (PST)
Received: from [192.168.1.8] ([122.177.244.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm892524a91.11.2026.12.07.13.46.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:46:15 -0800 (PST)
Message-ID: <6b530989-7e31-4fa7-ae67-5aab4115e6aa@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 03:16:10 +0530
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
Subject: Re: linux-next: Tree for Dec 7 (usb: kernel-doc warning)
To: Randy Dunlap <rdunlap@infradead.org>, Mark Brown <broonie@kernel.org>,
        Linux Next Mailing List <linux-next@vger.kernel.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        linux-usb@vger.kernel.org,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <axbzbym3ZoxD150q@sirena.org.uk>
 <5530708f-04ca-4248-9a78-9414aa3c546b@infradead.org>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <5530708f-04ca-4248-9a78-9414aa3c546b@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfXxIAChmXBQ9PA
 ZHyf51lf+Rc2fwTSZPeTvyiSmV+nHYwiIdFQ7IO3MCcR3/CH5gs5URDVT4wkske7gsFv2jiGhog
 tfACqZlZYc+zV4l1UwfPKfDZSilU+hw=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b172928 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=zq5uyZp/pLdBroSWIaAu2Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8h-IKWCPG25VXuXgZL4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: b5AoQXjCCmHX6u980T19b4BQM-0Ik-FF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX/xmg4hTm8w7M
 eHVzhg2GBfl3QrrHslAutnlx4JK/E2pRkp6+PMAS2vMt4c6ZRT4jxTUKa91VJ7dfDuWIdHLXbot
 E5CgHA6PqDJ4pxVKPBNthVeN21WK00xAXy58q25pGMlsS1qoi01BkXvohGr3TNKUlaO2djOAvX8
 cQoAoFHLcRlA64rVTQN58/oOg0CXGJ0YtCOIVxR8sMT2t5qBP6Rg7dB78ygvrtbhzgFdQ1vx4mv
 q3eNBxoRFfYoXrrHYV+KSMJsZqUi1utzSK0OxlXFX9gelbEOE46ZwuZgHHx4+4r91aob0KGf3GL
 zq2shiwEsdNKv740WPRHJ5FtIHqH7HZ5RENvK5Plj0zxpQ4ZLODAjQ0sNELgD1/ipMAsaOO//zV
 XDe+zJBTcQ0DT1+gBkrAKGLU2PdNOWuWIg+NgDjjecEDK6umNTCg2RCx5yNU+jnW4q8qmsTs0kQ
 eqAPO1mURp7WTTTAVxw==
X-Proofpoint-GUID: b5AoQXjCCmHX6u980T19b4BQM-0Ik-FF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070076



On 12/7/2026 11:44 PM, Randy Dunlap wrote:
> 
> 
> On 12/7/26 9:57 AM, Mark Brown wrote:
>> Hi all,
>>
>> Changes since 20261204:
>>
> 
>> The usb tree acquired a conflict with the qcom tree.
> The usb tree acquired a kernel-doc warning:
> 
> WARNING: drivers/usb/dwc3/core.h:1462 struct member 'skip_phy_init' not described in 'dwc3'
> 
> 

Sent [1] to fix this up.

[1]: 
https://lore.kernel.org/all/20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com/

Regards,
Krishna,

