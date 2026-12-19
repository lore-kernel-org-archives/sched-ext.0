Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693371;
	b=V8tlBLBC4kHPbovg34LsbcT0djfRqM0IodXTXCAHmmpIx2axTCFLcqitUouesNGr8eEk
	 bKwuLnobzUWjuGPCY2NaBg/0ulUbS3t+21dFxRXscYajQVS/goh7p4I62iuREGp96ds8j
	 Z6ndpzOLS+rWn3QnLJLuYYE4Pjt6GEEuqNFLDvWqVwBd5S8XtvlQKQmbDV+zqSE2WajZM
	 a5SKBCcRo+g4/7yF6OcVSZBtofE5IHSev5pG50tW6oK/tWAvaJ3ceSOAOLX2yNnHTQeDT
	 4jb1slyuvtNkKptlk3AvBNN5NZ77jHztmXEpD9CvkoWxKAAtz/OdJjG4ekFT52njNvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693371;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KeMWGZ+KW1poiGBo2EyKGaibxKrpvRU1T018sC5ZtIc=;
	b=bV5842IM/0EpaWpZHICzWf5/QxgDXo7JLz+USYAumTN+A1lz3IiK00zyB6hJxv8HuVwY
	 NQxWWxvMRg+o3yWn+PpsWAvvnU+6YY+STCuR0z8ch0i7cfzEp6lUsFlJiBu1Qa01yE0e6
	 jEgCp486rIk1pshmOggGgUdpfx56VxDro2YiJuyPw1SE/RjktmyFvUAYZ33865WoWFyj8
	 VwIMoDrhxMhni8HWER0uE6PbReBJ0dwXN9FCX32beGloGH4zNzt7OyX30EyFRrz55HbMt
	 41Lhg8+RpAjxDT/SMNb58asiu6qtP0N2sYZtJ+pHevk6tHr2btlzMBFrRmdegRNVWug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atRVhhcF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78CE606A684;
	Sat, 19 Dec 2026 15:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atRVhhcF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5236D1F000DE;
	Sat, 19 Dec 2026 15:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693370;
	bh=KeMWGZ+KW1poiGBo2EyKGaibxKrpvRU1T018sC5ZtIc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=atRVhhcF64of6wMu1CTU49cCjYD4E1oV30Qe0tc0NhwWm2Mr3izEHjkcDtYQyX2j+
	 bbitHjBU7suVDqfjTvLoyhZJAL1Y6dcZhsD58xTlTHvl0+MLYeXMcKKJ6IxYTGr7KP
	 TPJIO7f21U0XC52qaCc+ntCRB0DeDP9JyOfmnI8nNsWDzhbtolGQ6vD3G8mAu692It
	 KpiyZ0b6CkxRtg7OL4h0g87l7N8I07eJTHBZt5tpG09GoFLeVQZRsb3LPWdDza10rI
	 9ePbsv9IPWQzfOzJ5DoI2oekCBN1T9qv2o+UfX0+Jj69/Ctdo0KF1IksJNV/l18xjb
	 AZQbzys62ILwA==
Date: Sat, 19 Dec 2026 05:16:09 -1000
Message-ID: <80947653715baf72170b49ed7fdb9f17@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCHSET v2 sched_ext/for-7.5] sched_ext: Reenqueue IMMED tasks when a higher class wins the pick
In-Reply-To: <20261209164840.1867875-1-jpiecuch@google.com>
References: <20261209164840.1867875-1-jpiecuch@google.com>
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

Hello, Kuba.

On Wed, Dec 09, 2026 at 04:50:27PM +0000, Kuba Piecuch wrote:
> Note that forced idle CPUs don't reenqueue IMMED tasks. This matches the
> current behavior of rq_is_open(), which returns true while the CPU is
> forced idle, as rq->next_class is idle. The IMMED task at the head of the
> local DSQ waits for the next core pick. Tejun, can you confirm that this is
> the intended behavior for IMMED tasks on a forced idle CPU?

No, that's not intended. The IMMED task can't run while the CPU is forced
idle, so core-sched forcing a CPU idle should trigger a reenqueue too.

For that to be useful, I think a forced idle CPU shouldn't look idle to the
BPF scheduler, in the idle masks and ops.update_idle(). Otherwise, the
scheduler is likely to put the task right back on the same CPU.

That leaves ops.dispatch(). The core-wide pick calls it for a CPU before
knowing whether the CPU is going to be forced idle, so a task inserted from
there can get reenqueued over and over without the BPF scheduler doing
anything wrong and eventually trip SCX_REENQ_MAX_REPEAT. AFAICS, these
reenqueues are paced by the picks and can't turn into a busy loop. Maybe
don't bump reenq_cnt when the task being reenqueued was inserted from the
CPU's own ops.dispatch()?

Thanks.

--
tejun
