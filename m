Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355203;
	b=SN5nqQMkHf+b/9/RZpp0aXpatfRAjLvcOTZcy4EiVU1uS+kPv4DGud1RRqRK55AbT9Ia
	 qohoBTgo65Sqg0b0wa7Df/wE641shmDihLTmiarjK+VO/TgtVQjmuAYb7GbOHpMPyfv+S
	 ODI+sSf8ljSfgPpGdbk91NQHais9KburVA1VlEXylsQszswOKl14f4de4DawaoGgOZRAA
	 iUXnXZYTMOt0arPORKLceA/wYQNcY7t7mfgZ2D4ggYu2TXc1kSRGw6n0U7cOAbYDhuvxG
	 0/muFoRHf53IY+wrI1cb1engo8NMfovUOwup5gptIIvO2+vcrTX04PLLRGdSwzA9Y6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355203;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=982aNpYc0t4pEwI/la4uKQPjlrY38PXWXhMcmqcr1KY=;
	b=IccQDgXHu/6c1ETGIPjFevx2RFG5Bi+vzXNxiAgoIjNzXL2qWmhrkqa832DC2mkjLNk4
	 +I4KbeZa1SmKVnR9XBfFF91T2+kz67yL6pMKvSW7daJ5FJ+MKMETJTSiRV55pTnlfMa51
	 cYYqXSIf/yDW2MNMOaO4kbw321Wd8hTtgmBNWfxacCbUEp9/5ywRkJ2Ln6kx2VdNCqV+I
	 FEL8GwTAjuas5VOr0gP+OnS+S8Db4n2aaOZnONxL1CHyTqa9NJTEXAhdwf5IffAIiFMD1
	 5VYDeHb3Zm/IELaDQyoJ/tQ5pNurnijB2ds+43cSxlvGK12Eq7HxDKVz+7BK6sl0X1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyIojmGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C4A606A332;
	Tue, 15 Dec 2026 17:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyIojmGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2701F01567;
	Tue, 15 Dec 2026 17:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355203;
	bh=982aNpYc0t4pEwI/la4uKQPjlrY38PXWXhMcmqcr1KY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IyIojmGEH36eIxVc2+hbr+/OMrls2cXm/XXh8vHDGPN4q2yExVhdy3ytDsikY5L9n
	 j0EzuP4zN8HHYApdn0iLQ91WKgGe8cE1dao091qmU2vvd33GxtThyaL7SFaWWkXl8F
	 KMb+3+jB5LP55sjaRstXGQjWzTcUgDDc080LA1w17LGCOpSTcsB1ws9IvAAVSTWyBe
	 0zr4BRDtuKe1mRQvCYI5zICcCqVe16BMPimPptfX4S6qRvlz8ecqzsSS8XTWZqT/MP
	 X0I0RfD1tmpsjb/adBdLmcp9mzFUSvxXsqKJN3b6j0Xt7r23PD4uviH+bPnRPFTELm
	 g0pZqAPf9YqAg==
Date: Tue, 15 Dec 2026 07:20:02 -1000
Message-ID: <057f2ae8a186bfff7848ea8e673c3f1f@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued wakeups
In-Reply-To: <aw2qhkq7hgv6fsP6@slm.duckdns.org>
References: <20261130130447.2225810-1-jpiecuch@google.com> <20261130130447.2225810-2-jpiecuch@google.com> <aw2qhkq7hgv6fsP6@slm.duckdns.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Ping.

Thanks.

--
tejun
