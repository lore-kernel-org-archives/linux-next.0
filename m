Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932322;
	b=ETMAVpkPZzT0G84zTZ7G/Mq2CjfctaiJ/n+UTlBGa1dE4MuAyq8nGVpcnfZpC4lyyTzX
	 nAAVPtBcnA+kcrgDXrbe2wL6En8oJtwG7/1eG8s2K3Fm2wFNWH0IVbxuSkOcClkNX8zRm
	 YkCfsB2DHoiQ0qNXde+BSPvteBCLr8KhJtRcjEcydPwlRPcFVgJoApPojlyX1LkQy6E8v
	 J8r2SfhVeDwh7cLKthgPBhGIhvc1S8L3TXnzSRHUfwsMLWwx/nYJsp6QB3I9X+RZ6VXu5
	 ovGy7fw0Rdbd2XxqzVI7yElU+HSf2v8RNLJ1rYGDckQMwe1YcZ3H+pdm7UnjKLbD59Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932322;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=mYT+h+MsSnshLdEmQs1RiF0XrStYzUfB7RxBg5vrXg0=;
	b=mRGxL4yRJJiHqxvj8fDJnnIN5fowmAJRDHVmB5qGxqyXBu4VRX3O6JSsrcfcuH2dzd6y
	 FiPEJp2sCD68r0qIwG6w4OTfdCDMeVwFyDoulQfQbw4rSw4Me51BvUQWPdSF2XlqDOlkd
	 6fIWuPN4mM5X3/ga6xQ1H0UTJAhFxqMUXiENhMc09NfHBAmNkuKDRYDunc4QthOFP2TUE
	 nl4CTvRXz+jNX9hEVz6kqwnwDsWdc361/lbsrGqf8ABYK6CPXzuNU9MtGyLiR992spXaK
	 mrf0Bb34J2vBNoezvjma/6tk0XJ2OW83824hPYwZW0DbolNhHUg38TFUHzwSiw6pO1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8C7606A333
	for <linux-next@vger.kernel.org>; Tue, 22 Dec 2026 09:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8C7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f1cbc9f25aso173507e0c.2
        for <linux-next@vger.kernel.org>; Tue, 22 Dec 2026 01:38:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932321; x=1798537121;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mYT+h+MsSnshLdEmQs1RiF0XrStYzUfB7RxBg5vrXg0=;
        b=kH+Q0tKDMYEZ2Hf1ucTPF/sw7fcw5X0AYFUt6utEzA6hH1vV/IGNFFvfJGitdBwvlQ
         4x049cDKj8BxwhALe5nrGdCgn8nvyZrEu4JxGsIs7SUEn5W1lg0QrKr/caxui6+pZhIp
         wUvW6Qf9SshWorAcelWbvQrLd5HSlADpylP9+WHDD/BiKsL8mtb1W1XLSBZdpNVML5Vr
         /54ItvUFbbXGAFUunPZzmLPF356lW7bVs7u9BLSH2wQ3k7D8dCtDEUuuL5EHMK4AqBqW
         lgaKYvabQnfkUEKlQb9mibZh3vwYBKUGMmodMRo5FXRm9al5JtQUKBnpG2PEpTk4ydKs
         Rv6w==
X-Forwarded-Encrypted: i=1; AL+hErFVghjRMkbyUFAz9OiynYozCSaunCnH4gBOJ4gZdsW53qKS2As/y+9nPlEAJjs4JhRNcrBZY3TjgmFM@vger.kernel.org
X-Gm-Message-State: AB4q+uGO9U24fBTPmzhgPpLdilGvy/rBJ24cgYSnef546JNuBVN+RKga
	7Ei+nz+q660Y/dqRtKs48WPdlSM/y0i4jGjnr5TGMayvJcv/4wyAUi587P6+9tLq
X-Gm-Gg: AZFdTZc68bhBzfXXb7TYTckemA43+12crJwfyOu1GZXYPNBl89FXhx/gdj8onLeOZ0H
	2FUpRqPdfSzLNjZDfhOeeoUjDymJ5YQ8Aoj/7EtunHRnFjuTQ1321YJOTLYzUIiCLV2w90fm0Zc
	KHEgYVfvdx0e/cUOJMlT0Da5dQsS1ErQk8P0uYyX7Qce41+bY/Ukl+TdqthPWa8wdSf7bAV39b1
	/ubztpaKNUwxCcYsnx2LDI0mhYlzML1J/DYv+p5FMWvQ/cZre9NgLPPvZybjfu8137Xg4DDE8cH
	/ATBFC7kxUt1Vh/HhXzm5QuoC0SCo8rc3sQp5msI8Tzy5dV7RQdmohyzWzZv5pizINvHBEZkNq5
	PZWNcmtD5P/i75h2qsTLBI1v6eNoYulNrLpIyxWT3DhEWSnPGJTFev8xTMX1nibCZCSzWlsdSK2
	U1WnAwjsijYI6dVNxjN3kalT3c1MbPY0HJ2cMrAuaXgf7YuY40wUkK7xea0yHahf4IW4TMjRTjk
	/wvdyeQeLLc8AKytbLFXQeaxg3wnIsZDtQwb2ckLDpdE4cyOEl+lhLa1LhrpI/msvj8vkOKkuVn
	Vrkq9URIU3xsJmmkSYAVYjF0La7B9Wz+su6liMRGcacMGsI5Pm6dGVkkvg5K4wRmNnIMDW7QpUl
	BaL5JMQw0u7AfWQ==
X-Received: by 2002:a05:6123:92:b0:5ef:cbcb:3e68 with SMTP id 71dfb90a1353d-5f1f4be0064mr311283e0c.23.1797932320519;
        Tue, 22 Dec 2026 01:38:40 -0800 (PST)
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com. [209.85.217.49])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm2860578e0c.6.2026.12.22.01.38.38
        for <linux-next@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:38:38 -0800 (PST)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7dd8bc634c0so134132137.3
        for <linux-next@vger.kernel.org>; Tue, 22 Dec 2026 01:38:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH30rvR4fC5ieikUo7G81vd97bXeqXT/9I9AVEbdrrjhzjrfeTFB3OUSwYWqLc34mtAK+w71g3MQZgB@vger.kernel.org
X-Received: by 2002:a05:6102:3f0c:b0:7cc:a3a4:2a04 with SMTP id
 ada2fe7eead31-7ddbfe5c9f8mr355529137.3.1797932318230; Tue, 22 Dec 2026
 01:38:38 -0800 (PST)
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axbi8Z2liwL0t9Y9@sirena.org.uk>
In-Reply-To: <axbi8Z2liwL0t9Y9@sirena.org.uk>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 10:38:26 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW=PdC1MvoOLUFueMqYg8Ut23ksaLwO79b7P8C0YhfYRw@mail.gmail.com>
X-Gm-Features: Aa3M54qMMmS8kLuF-ukBXQROSjAtq2Zd3-p0Mq4kEHJTtiVyl_Arzd1S-mQrIW4
Message-ID: <CAMuHMdW=PdC1MvoOLUFueMqYg8Ut23ksaLwO79b7P8C0YhfYRw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the usb tree with the qcom tree
To: Mark Brown <broonie@kernel.org>, arm-soc <soc@kernel.org>
Cc: Greg KH <greg@kroah.com>, Andy Gross <agross@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Elson Serrao <elson.serrao@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Mark, soc,

Thanks for your resolution!

On Mon, 7 Dec 2026 at 17:48, Mark Brown <broonie@kernel.org> wrote:
> Today's linux-next merge of the usb tree got a conflict in:
>
>   Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
>
> between commits:
>
>   931e632655ccd ("dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing")
>   b990e0cc9a29d ("dt-bindings: soc: qcom: eud: add the QCM2290 EUD")

Actually the above two commits conflicted semantically, too, as both
commits added an "allOf:"-section.

> from the qcom tree and commit:
>
>   7db55c8bd5424 ("dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing")
>
> from the usb tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

> --- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
> @@@ -145,19 -133,6 +145,18 @@@ allOf
>         properties:
>           ports: false
>
> - allOf:
    ^^^^^^
This indeed has to be removed.
The duplicate is still present in the qcom tree and in soc/for-next.

>  +  - if:
>  +      properties:
>  +        compatible:
>  +          contains:
>  +            const: qcom,qcm2290-eud
>  +    then:
>  +      required:
>  +        - qcom,tcsr-reg
>  +    else:
>  +      properties:
>  +        qcom,tcsr-reg: false
>  +
>   additionalProperties: false
>
>   examples:

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
