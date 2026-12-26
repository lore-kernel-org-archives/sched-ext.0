Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310522;
	b=rb00gUWJ2dFO8q/ZqNcUUhC5fxd20JnnZ/evbbG9F0Ln/bPmDD/KymCmhgdSPF/oLPCQ
	 UTb9vSmlR6QfE+1amOb5ebiRxP2i6NRadOtHF0IvO5bPR+XoU7gWAAwCaLqIMVfIlsNh5
	 O6ktJaBkp/+ZUJ/6trIPWyL/AT6Toqhr9BUnMTnUA3g4qAOTaAmYe6g/atGrzFE63UAqT
	 y9M2szrJrR1Q3BnjJdYUvqFHZtdLUaWe7Cln+XJTTMcBYGXNLshTGev2xCr81RKzYYj/j
	 xcny+69qDci8JTOpMB/dfjDQz1uvd3SGLsV0dyJvRrmXz0ebXXZ/sC+Y0AYam/GcoVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310522;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:Feedback-ID:
	 X-Zoho-CM-AccountID:X-ZohoMailClient;
	bh=XMfxfo/jY5T8bYus8A2Nr1LI9nm7u7aCpuZBh2AJh9A=;
	b=uK9xNNMaWFlC9N2NAT8EBCa8EYAygwAtMZeCTL0O58hTXo0NSOXNwGYiii/ZC+POe2JV
	 +/mtl8qy5sgX7e7DdcJSROCMJmN8JWra1D/t/TfIp2eMzUdOY38kIbCQ8P21LhuLslyGU
	 8zTr9MTxWLTpyziluREQvZ3ZK8dM+gNdU0oa9abHD+Jjl9xXUdg0OigV2BQhWT1ou7EUi
	 NAzOU8r3n6Dk0CNmXKtuoVqboVTCfrfdedfxeFcaxHiTHTWM8oZwYsSYRr/wbDKs+H/zg
	 eoE2Zp3OAqMAb7xqKLE2DOOM7/EmMDcrOCTAStgg+B6joJbdVBzTEwNYsfqq6LaaH1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b="E2APEpW/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.92
Received: from sender6-pp-o92.zoho.com (sender6-pp-o92.zoho.com [165.173.180.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9AC606A31A
	for <sched-ext@lists.linux.dev>; Sat, 26 Dec 2026 18:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=E2APEpW/
ARC-Seal: i=1; a=rsa-sha256; t=1798310495; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NL+l4kIQSePt1g7sD8NRjUcY0lMnmwalqywKuLnEYQOHq0yxoJLNyXnrhsGAnrHFUUYFc+7vy5RIXYA73PegM1VxNN776DITfNpTMphGASXUEhnPl5FbQCifM4FRKPC3vJNRM3iCRyD058ShsOQK66GllwOGSu0yYpovat/9Igs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798310495; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XMfxfo/jY5T8bYus8A2Nr1LI9nm7u7aCpuZBh2AJh9A=; 
	b=cLPm4BnFBIjKEPAss7zXJo2G1cH63onyrBICsnjK7Qmg/ONfvtypjW6WONTaJna4b7urYDSnKu1t0eczlcv/8IycQy+4cZCuBIMcuTLbtCF0gu+KYShAeiPF+7/warX6yUjK6hVyHeNqfrQj6MbnhhyGNJIxfoslZfhquKdevEI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=kingxukai@zohomail.com;
	dmarc=pass header.from=<kingxukai@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=E2APEpW/WpdT+q2xXQbeLGAiPae2xg0MSTvMwo3wJGeBUg/VUa8k6y6+A8VKvEKxfR2sJF16mRYXFBHRKnOpP32IVMFZoBH+H2FZ2R30x+R7ruOPhpyWiLV44c231H0j3s+6STmP3uXlh5S09s1kZt23r8P1ti/jMgyr7/EV5Bs=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=XMfxfo/jY5T8bYus8A2Nr1LI9nm7u7aCpuZBh2AJh9A=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798310493077270.2504183436913;
	Sat, 26 Dec 2026 10:41:33 -0800 (PST)
Message-ID: <7922dbbc-f328-42c9-9cd4-ee36c18ef63e@zohomail.com>
Date: Sun, 27 Dec 2026 02:41:26 +0800
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v4] sched/core: Separate task selection from donor
 commit
To: Ingo Molnar <mingo@redhat.com>, John Stultz <jstultz@google.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>
Cc: linux-kernel@vger.kernel.org, Tejun Heo <tj@kernel.org>,
 David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev
References: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
From: Xukai Wang <kingxukai@zohomail.com>
Content-Language: en-US
In-Reply-To: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Feedback-ID: zu08011227c98f0794d4db86cc5ee24446000007ad508a6d44da443a4d52b834acca41a680e99743c185fbe5:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External

Hi all,

Sorry for the long gap since v3 was posted in August.

With the addition of sched_ext support for proxy execution, I ended up
substantially reworking the patch, particularly around the separation of
task selection from donor commitment and its interaction with sched_ext.
The rework and testing took longer than I had initially expected.

There is no rush to review this over the holidays.

Merry Christmas and Happy New Year!

-- 
Best regards,
Xukai

