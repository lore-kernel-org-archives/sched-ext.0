Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407183;
	b=BzyNg04cRy0SOrA9X25AW83p7L1mILpBKkBatztZfyJzr4gQq4R1K2J5yZT76AIriN9c
	 1ZTwxk8SRosG2ja5xzNcpIvRFewsqcuIokFIuI86AEHEfGL4XbX9zr5zRY0CYOD29WHdN
	 TzYMw2cVsMW/1bwAQvrt8Hu3WeGSkG+boCdS5ASsMFCcD4iG/Ehaz/u7wmP0AbKLPLf2U
	 4y+PHGHWTZKYXanR1spBQOL98UvxAV3ZAaokAQEo/kXJSz8sgyQ8wtAur5ucOgQINqZ1u
	 cHW1WjaJl2xYmI5vevqjuTZobKhLCdQw5oygERxUR2778PI9Re1vBPV6+NAvFmx/Fig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407183;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=zlCIKCtuMOq0y50IP+LuWKpATZ5pfY435vILpr7JcsA=;
	b=v2lEHHBHFjdY/cAM2QdUoLlMFEGB5scD/WMA1vZXIoHDl3ifbKC76Tct2X38fJAzYD+5
	 tabvCyPSVdbs2FcYQyi8DK/6kNb+abh33vbeGb5z7+YOA+GFNvNb1zgaoTO4MxWEpnzSo
	 Wg3Jk8LZPmuttYOKkzy/9rzqhM7SvKt2h0hRaTuy+hDKhTbXID6jWjqoYWZMBBwoiqDnN
	 R3Wl3u5+0HPdsiGgqK/38xAjpKcpqbE1YjaOezf35TPrKr08wVm8xA1IIfl44MhnzZJaR
	 RMi3m09XP+8yQJO74iSc2/pytNL+4kZGCuOwiMs2Dz1DwXZr6cTq6CO9fgJpVme8kSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=DbKEKYmj;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA191606A68D
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 17:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA191606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=DbKEKYmj
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 86434402FC;
	Fri,  4 Dec 2026 17:59:40 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id AA68F2000F;
	Fri,  4 Dec 2026 17:59:37 +0000 (UTC)
Date: Fri, 4 Dec 2026 12:59:36 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, Tejun
 Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Changwoo Min
 <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Linus Torvalds
 <torvalds@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin
 <sashal@kernel.org>, Zicheng Qu <quzicheng@huawei.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261204125936.266738db@gandalf.local.home>
In-Reply-To: <axL4je0Q5iOzgKOx@gpd4>
References: <20261204093507.424049cf@gandalf.local.home>
	<axLe54vTUeRzDJdk@gpd4>
	<20261204105914.51a4c499@gandalf.local.home>
	<axLrTuS-7A1nfa3_@gpd4>
	<20261204115331.01dcd127@gandalf.local.home>
	<axLyrpPnFLGgBREH@gpd4>
	<20261204121618.2f8f71ad@gandalf.local.home>
	<axL4je0Q5iOzgKOx@gpd4>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5h1bxp1mmtcmkpj9m9bj5esetyfmjduy
X-Rspamd-Server: rspamout08
X-Rspamd-Queue-Id: AA68F2000F
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18OvarVRUEAl8Tx4iK5mFtdFikrghA6u3k=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=zlCIKCtuMOq0y50IP+LuWKpATZ5pfY435vILpr7JcsA=; b=DbKEKYmjf/nXowj4cJjC7HoILlCvTfNefgVvrmjNwJGEl+UBISAiB72qbdHglb4Furs/LDfkjlFsqMTpdHoYtHlCqse39kIAFUCosV67AMRss6iPfsKkEyKyITlYOI186G5oxDptU4nN+2S3hlTBUdSjd7rNfthCXLWBYDq6L2s=
X-HE-Tag: 1796407177-191017
X-HE-Meta: U2FsdGVkX18EhXb61g5Wcfw8l8hx29WU+LdoWrns/Oei33P0L1NqCswpStonHYig17duSo8hCOXKvsJ3Ue5/C783GjwA8zZ+VseYrftyvzP8wzCgqPVD0LnAlzU9I1TLH34OxaIQ+ESNYVO9q/TIQvpT1MGutc77sLO75Cn14AzUsjOHjxiYhB2VnmQac6tYRqiK9vRUCs8SKyEvjQJ8ZYYUYth3v1AQY99hItHEGdKE6oNsAGotCTlAvTwdofOrw1+tr6lmX6kbNOLxOSs4OmXbXcFTb7ME+JFKHkiLfLPWgXfHyrNH+dwGbNqDjMdFXyazXLSUxKQ9Gg2Yw7JOO50Zy9qmeBaU

On Fri, 4 Dec 2026 18:29:49 +0100
Andrea Righi <arighi@nvidia.com> wrote:

> > Thanks, I added that, but that still requires me to pass it a message id,
> > as I don't believe it can browse the list.  
> 
> If you have lei installed, the agent should be smart enough to use that
> for the search/browse part. If not, just mention lei in the skill.

Actually, I replied here before working back with Claude. It figured out by
itself how to browse the mailing lists without me adding any additional
skills.

It's proving to be a rather competent junior engineer.

-- Steve
