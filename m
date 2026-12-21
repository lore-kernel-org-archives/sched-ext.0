Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888525;
	b=hWwB1P/QN6c20cLzyhb7DqhnJKvBhh2g27+Qd3dDoooaEOdQZaMeIiEyGV39AahVU6h8
	 KY5inlRG4g3drx7PhYtLz+UI7mjB2kFFJ9Y8K2sXsq6GS+ap9uqb66tKb9cqwu6D6R0sH
	 Wl9OXO8je/Lw5fZgir4mGWTLOoF5dt1pdD6D6law0KQkzDskw90Aa9P6OQXhMgwakeQEp
	 Di1oO+ve43EnTbogEZ6g1k0EfGCc/5O7dlQeVZvyfwACfWMzueYwkszuFYV3GnA8BQDW1
	 gC4TwogmnfSHrMl3FCf+p176bYM6Uu5D729amOfjYnD5W6c60lVO0IxfBR1pS+h/EBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888525;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ew+2nLk8JI5KZV0w3nYeUGIljBZGTw35ynmy2hosoqw=;
	b=viNEUPmtS8fqjc7P+zGf0SLWbTLdBTUwPLVd9gZINL3/Lql51QIk/1fYOSP3rIEnGbk6
	 udoCHjVByLqLDM4O1HEapuZc2jRe1+84EnxEm1zinYYAg/xGdhJBJ8Eu5MZPLx3rIXEqX
	 En5f6WXHiEi/7+ONQ12v8xmbLCb9uOxAzVZCaFF/8ICddjRXu0CEtHtgcsgj9Q7mz19BX
	 imgwWeh7awoaZ7JgEP+DHxQZ1pTWyeBFim+17AJj4h5nreSaPHhBPXSCHZFZiRGpvERC+
	 GX+YvsmZ+9qnfdESmIEwe8J6RfkZJ2jTAaPBjSwBNXacyu37AAQk+hUEktBH5cRyADA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BX3ytOzp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217A0606A33D;
	Mon, 21 Dec 2026 21:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BX3ytOzp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E34E1F000D9;
	Mon, 21 Dec 2026 21:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888524;
	bh=ew+2nLk8JI5KZV0w3nYeUGIljBZGTw35ynmy2hosoqw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BX3ytOzpu51uQifDNypABHlXYNjvH3jIPNbbCso784Xqsk7aNmJQB4qjObbB7jpWC
	 F87pvjtzRk116A2d7ZQMwHWptcGfySzYRe8chF62lqqWqdAkLjHJqNd+WpUaHsLvGD
	 u7WIM1SIb4HIXcUrslEmykXLpVx+8iZ9nKr1gvUA4tAbghkOQM3VTdoe/pYPGQi7Q9
	 Zul85DDBjsG8u5pPQBjRMMBJhZ3mkDy5o+cM62x8lxdTfEHvhOBKm6X+Fsib5Pn3Tn
	 33e8sC9LErHtvAzhYcH8xRaoWo2Z6k3uYBhjntXee5LmtkEMb/55y+C+ZrNJrQGVnc
	 n4IwI/0Z4pxAg==
Date: Mon, 21 Dec 2026 11:28:43 -1000
Message-ID: <ab1626c9fbd84b9f52756106ce413a52@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, Emil Tsalapatis <emil@etsalapatis.com>, David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND sched_ext/for-7.5] sched_ext: Expose WF_CURRENT_CPU as SCX_WAKE_CURRENT_CPU
In-Reply-To: <ayV8cJjkQoii-fnt@gpd4>
References: <20261218174055.1964442-1-tj@kernel.org> <ayV8cJjkQoii-fnt@gpd4>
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

Hello, Andrea.

On Fri, Dec 18, 2026 at 07:33:20PM +0100, Andrea Righi wrote:
> Looks good to me. Should we add:
> 
> Fixes: 5d3b64b97096 ("sched/core: Renumber WF_MIGRATED and WF_RQ_SELECTED consecutively")

It was already applied when this came in, so...

Thanks.

--
tejun
