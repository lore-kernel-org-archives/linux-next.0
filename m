Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684211;
	b=B1rJvto/NIsDi7DTm0Lfq964JWxm0HZ4X7wf6K98/N3jE2kR6KCWxrLBM+mVHDZohPGi
	 pvwy5mUY8cR41f07VnC52Fb5nTPzx3sC5EddxGKRr27Wxqufqw43wSynDdfPDb7dT+ZyZ
	 DhJu3A07ECdV7RBvdfAQLxgKqQu0R3PBGhuhZHlOH8M7FYEQ4Sv78DX25w12VPQvfLMoB
	 9vJ9cE8XjNDhOIZWxXizpQG32OWX5UWZVqTzaN0LPn7E2Po+RCUXeNUeT3c+JNQlWC9Br
	 pnzE/eHuwR93uz9nkubs0r+x+dowcaMo2Z07g3tEypLlOXqzKkhStHNp8mTS5HReq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ujtW9UtVDvXzqFZ0fKJnfTYCSVZQGLMaPfUkM9wJsiM=;
	b=rddNxg9rievXiRmzoiWgEM+s2UgXezGQxQKTcUidh73kSNbXwcBnj5YXiwMS+8xsvrp7
	 NpRVvi2+dJ+4mIgSX1JAFZcAQSZaht9GI7qilFKqA96XXQMZOOcd23MW9Z4emFAYuJVj+
	 30VPK+1aT0cgSx/jJpjEjPbQnzq/BZj6f1TgDaRVsTGiPFeNzi3Zaa8ll3VFPpqbxSYSI
	 9oqhL+vzP6d19G9UHBLTyEcnfgGu8c/aSAQhMNu3bNsuLXBEoxB79QIJiiVQBht+dTgxK
	 +eUIKAGHNpWBYDAGVUGipa/RsSKKChn/ojn5jBbgA4hY1MLn1zcJSc3kvTiwoeFZJYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cahW+HPY;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1310606A335
	for <linux-next@vger.kernel.org>; Mon,  7 Dec 2026 22:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1310606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cahW+HPY
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso3607576a91.2
        for <linux-next@vger.kernel.org>; Mon, 07 Dec 2026 14:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796684210; x=1797289010; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ujtW9UtVDvXzqFZ0fKJnfTYCSVZQGLMaPfUkM9wJsiM=;
        b=cahW+HPYxb5E5lYp76XWj43FnuPFm3274JWUPsiW7WAHz+dxVv13Ifpm7A6e/srX5H
         quazrOF3RxhmdCiiQ7oOuZioIfAhmnFL5Sr3k12/JDySoDY/f3UmW2tv03mIcvoM3b7q
         QSPMw2nHZlqahsiyfphtZoTSXlELrfiQRc4aIqBYaS7hzzFqfNFrrJ0uux9+y9jhsAQn
         ywF2Doixv9n4sfKCPkyn36v564C3WogG7v+jbJ1Wxqva9HAdrxvZUk/llhpV7aZnnJMe
         9XbgznNMt7QlIsUI4XMVxhfltzJHwU8z0qEQZ/9QhNx5k7Q+0dx8lo1FEVzrrLX0Yj+B
         f3bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684210; x=1797289010;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ujtW9UtVDvXzqFZ0fKJnfTYCSVZQGLMaPfUkM9wJsiM=;
        b=WwmuSJBIsBSuavJCapgjNruR6jtcciYIW/WuHule6w8opxl6F4E3FxvWQNaYuivs4A
         h2MeRqU3wQdHJRgEDaHx1f2hWxVRyWxuNU2kMcSIBSxT9bomzjdRWGRkgTIm/7RoPDEs
         SpSMnFXTh2E7M1tzvhz71xd92dncjeXq1WjRAK0sGKRNWYF4U0Xlu7hndLE13OYwPjC8
         DRpo7+7SAGCsfiI/jVPr38bog4eJ/H5GGDG8rqu23OtVfrKAXL0lYWuqTam5jOnj5HQb
         lxpVkHwp14IOs3HACA2uu+H63WAlPVtR6BuIWd/xJ8PgoKgNAoKhPG04CtAg9fDjNCK0
         97pg==
X-Forwarded-Encrypted: i=1; AL+hErEozz3XFI0bY3MDyhbPlm+qbUZKc4Goscy6/nd5mhU+OloanOFbYrpyxFGYuQp1do/a8uOTW1ln2jK+@vger.kernel.org
X-Gm-Message-State: AB4q+uFuMA+gZ/P2ZeU/XWA4dyLvjNHmXSy4XgsHCegC2VyYJpoeB21V
	QVD6z5APG5SE1GS0kBrRm89mOJqLVnlKErgeF++S8jSoVBOprthJSlrhhhweamCyhud8SRBJhaO
	gLiQUgA==
X-Received: from pjbos11.prod.google.com ([2002:a17:90b:1ccb:b0:3b6:3258:ba79])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2ccb:b0:3ab:1481:69e5
 with SMTP id 98e67ed59e1d1-3b5e0659504mr11757981a91.11.1796684210204; Mon, 07
 Dec 2026 14:56:50 -0800 (PST)
Date: Mon, 7 Dec 2026 14:56:49 -0800
In-Reply-To: <axbN3eKahCVhnErQ@sirena.org.uk>
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <axbN3eKahCVhnErQ@sirena.org.uk>
Message-ID: <axc5sWnD-f_jr9ma@seanjc-mac.roam.internal>
Subject: Re: linux-next: manual merge of the kvm-x86 tree with the origin tree
From: Sean Christopherson <seanjc@google.com>
To: Mark Brown <broonie@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the kvm-x86 tree got a conflict in:
> 
>   virt/kvm/kvm_main.c
> 
> between commits:
> 
>   fca5e4804655f ("KVM: Set mn_active_invalidate_count when the VM's mm is released")
>   fd00a80aa395b ("KVM: WARN if there are in-flight memslot updates when a VM's process exits")
> 
> from the origin tree and commit:
> 
>   70659bd090ecd ("KVM: Destroy memslots immediately after mmu_notifiers are unregistered")
> 
> from the kvm-x86 tree.  This really needs double checking, especially
> the ordering.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

LGTM, this is what I've been using for local resolutions as well.  FWIW, after
all the dust settles, the TODO and squashing of mn_active_invalidate_count can
be dropped, but I'll send a separate patch for that.

Thanks!

> diff --cc virt/kvm/kvm_main.c
> index 926040ed39644,88a131b13735c..0000000000000
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@@ -1325,32 -1352,27 +1366,30 @@@ static void kvm_destroy_vm(struct kvm *
>   	}
>   	kvm_coalesced_mmio_free(kvm);
>   	mmu_notifier_unregister(&kvm->mmu_notifier, kvm->mm);
>  +
>   	/*
>  -	 * At this point, pending calls to invalidate_range_start()
>  -	 * have completed but no more MMU notifiers will run, so
>  -	 * mn_active_invalidate_count may remain unbalanced.
>  -	 * No threads can be waiting in kvm_swap_active_memslots() as the
>  -	 * last reference on KVM has been dropped, but freeing
>  -	 * memslots would deadlock without this manual intervention.
>  -	 *
>  -	 * If the count isn't unbalanced, i.e. KVM did NOT unregister its MMU
>  -	 * notifier between a start() and end(), then there shouldn't be any
>  -	 * in-progress invalidations.
>  +	 * Sanity check KVM's tracking and internal use of start()+end(), e.g.
>  +	 * to detect a unpaired start() or end().  KVM increments the count in
>  +	 * kvm_mmu_notifier_release(), so the count must be at least 1; and
>  +	 * if kvm->mmu_invalidate_in_progress is set, then KVM unregistered
>  +	 * its MMU notifier between kvm_mmu_invalidate_range_start() and
>  +	 * kvm_mmu_invalidate_range_end(), so kvm->mn_active_invalidate_count must
>  +	 * have been elevated further by kvm_mmu_notifier_invalidate_range_start().
>   	 */
>  -	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
>  -	if (kvm->mn_active_invalidate_count)
>  -		kvm->mn_active_invalidate_count = 0;
>  -	else
>  -		WARN_ON(kvm->mmu_invalidate_in_progress);
>  +	WARN_ON_ONCE(kvm->mn_active_invalidate_count < 1 + !!kvm->mmu_invalidate_in_progress);
>  +
>  +	/*
>  +	 * Squash the invalidate count so that arch code can update memslots
>  +	 * as part of VM destruction.
>  +	 *
>  +	 * TODO: Drop this once KVM x86 no longer relies on setting internal
>  +	 *       memslots to munmap() the corresponding VMAs.
>  +	 */
>  +	kvm->mn_active_invalidate_count = 0;
> + 	kvm_destroy_memslots(kvm);
> + 
>   	kvm_arch_destroy_vm(kvm);
>   	kvm_destroy_devices(kvm);
> - 	for (i = 0; i < kvm_arch_nr_memslot_as_ids(kvm); i++) {
> - 		kvm_free_memslots(kvm, &kvm->__memslots[i][0]);
> - 		kvm_free_memslots(kvm, &kvm->__memslots[i][1]);
> - 	}
>   	cleanup_srcu_struct(&kvm->irq_srcu);
>   	srcu_barrier(&kvm->srcu);
>   	cleanup_srcu_struct(&kvm->srcu);


