Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878399;
	b=2noFn19rpa7FtcDNm4aBgbya4vxftZXTVDiX2OHqsul7gBJheJehiria6yfjy6VLv7Pr
	 qvlE4T7uRQYBVNf2dlVOw3JSuLyXRkuqcweyajSZoc0FeLXnP02t454mGg9yXLh5lB1/D
	 8MgEDfaLZrhljm43b1E1/fPOYy4z84aiXudPXa3wkrWWIkY3Vx9rvKJDs7QrE7uyMIN2E
	 G6beN8tBCj2FKidxG0klQNVUKH4VtFCmLYD9P5nMbAOxNJFLgHxN37+nxdpJfPkUN4Wja
	 cEPOZjwREk6OTx6OyP4t1oIW1gw0Cr/HTTW92/JMIbTdxyQxAAduaNl9iLSrSMddTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pGOFXg8LjLr8guphS/fgNzaAIMtA8uWcpz07Olvf/BE=;
	b=IgyHP5kox1gyRuQ7uVNHA7WPP/o9SenHrgPcH1AaLiqX1I7o6bJTB5zUbBqeQQFI7j9x
	 4bf+kuo41zAfEZtNLKB1NTI3HO+Y4VBd03ClP9WFF3FYAG5GKu7zvwz+09z9yoWLe9OWx
	 hdCan74I6M+NrJauLEZ7xxB62bf+WGzJ7TZg76v9qPEto4bJRjxXa93le5RuRLQ/y46OG
	 WeapnRXtaOu3ul2rnbaDz7oEr/rGnt4jJk+r1F4shb1pmKGnG70nOApBF0AfgfPkl92bt
	 mpekWO+9KQHjGTOBf+lzqT3ilQdlaWH5wESMIT3IHoz3W8TUtieKzBX7/q04eAuxEsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d70NxVD+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEEC6085E15
	for <linux-next@vger.kernel.org>; Mon, 21 Dec 2026 18:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d70NxVD+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8411F00AF5;
	Mon, 21 Dec 2026 18:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878399;
	bh=pGOFXg8LjLr8guphS/fgNzaAIMtA8uWcpz07Olvf/BE=;
	h=From:To:Cc:Subject:Date;
	b=d70NxVD+NZFsHGA9g4iKYmO5VvpTqYrJAN0C4m7MH1kEiLwPr3zYvw2s+Md+ioJNX
	 7H3iKmGUTG9Q8QSzapNZMqq/RnxeGi/zMBYyKBDgyHONkQPhHSDQF0Jy61Rz0+/HVb
	 BN85S9lN+i3ISxZK53csrxaB1C/8QJxnvJNjg6A6YkAD2pNrLz7MYbVxmpGgZHSExM
	 eD7wqARHQFALwZxJc8JqTxmfBMz7OsbL/TH1ex6jBN/mk8Ty0iV03mtelg8VhOFsvY
	 P0QkGXPa+/yJ95Y9DW2UorVLwaJ2iYwQAhIpliDhCNTuePqAv1A85MmfqDddcmHxOT
	 5YiutM+AunCzg==
From: Mark Brown <broonie@kernel.org>
To: Breno Leitao <leitao@debian.org>,
	Thierry Reding <thierry.reding@gmail.com>
Cc: linux-next@vger.kernel.org,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH] next-status: Report the tree stats for pending-fixes too
Date: Mon, 21 Dec 2026 18:39:54 +0000
Message-ID: <20261221183955.827201-1-broonie@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-next@vger.kernel.org
List-Id: <linux-next.vger.kernel.org>
List-Post: <mailto:linux-next@vger.kernel.org>
List-Help: <mailto:linux-next+help@vger.kernel.org>
List-Subscribe: <mailto:linux-next+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-next+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-next+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Might be interesting (it made me notice all the crypto stuff is pushed
as fixes, I'll need to chase up on that).

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 next-status | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/next-status b/next-status
index 7403faf..700c215 100755
--- a/next-status
+++ b/next-status
@@ -69,6 +69,10 @@ echo "Non-merge commits relative to Linus' tree: $(git rev-list --no-merges --co
 echo "$(git diff --shortstat -M -C origin/master..${REPORT}^)" >> ${MSG}
 echo >> ${MSG}
 
+echo "Non-merge fix commits relative to Linus' tree: $(git rev-list --no-merges --count origin/master..pending-fixes)" >> ${MSG}
+echo "$(git diff --shortstat -M -C origin/master..pending-fixes)" >> ${MSG}
+echo >> ${MSG}
+
 count_tree_commits()
 {
 	SHA1s=${1}
-- 
2.47.3

