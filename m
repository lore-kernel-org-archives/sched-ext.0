Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795940736;
	b=1VwOiSonubE0Iqqq8snj1YSm0ihheqLfvL05xyfZPfNyQRolwFA+JzBRBg8OZOHyCqph
	 1mxf7b8c4VN5n2UF06Wi1f2GtDLXJPTe0d8qgjYN914viNwzeWqBtaCLAMqdN47wSRVlC
	 dLmPJmbCeX15OrvSozETm9H4Tw2qmopyuLTSpiWeQc0yuSBhG8j91HF0Q0qHgcW61Q//y
	 7iXW8TZwvVeK8Sdg2nqheLvCFRSFkc7/Xap3awMi0Mzjzo43J1Uo1I/1utKkWKOB2Yrh0
	 VV6E50GPVV96Fd+OiACA1lVegc1YKPDgfRSJnrsXPNIWbMa1rxgb2N3hQhHAnUflY2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940736;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QV7cMEkq6BomaM3GLA97CLwixLV95H1VJxZsT6+pK4Q=;
	b=cUZ4GKv65fJJdcBmyjLG7Hslg3VI1Zp9jrd3epN3d9+zFY0n02bOUwQyJ9q1A8xSuMps
	 8qjLsF+qbYn81D+OfO58FNYVEi9AMbMZMlCvUM/IW3LUpP8ZJPC3BAgQ0aFP9PAFhQbVp
	 KZ/rK2I7K1OjnBKHN1mIkZh6lqaOD+3rmHbyO+fSTzerm+kwI0OhPrbZ1wnHPfe2W1XJO
	 oh7iqgGi+c/L23lvX2her0KdzxGQMpbFCVdUXI/4KrXPGjMxVJ1PdWEZHrXQJddEpEh51
	 M5smLM8Mjbxu2RpEMq0wFf4aSn0/2Bt8mZoI68Kra/rxHC+Ls4qMPukF/JZENvMoqOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XltTmMkQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.11
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010011.outbound.protection.outlook.com [52.101.193.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19FE606A325
	for <sched-ext@lists.linux.dev>; Sun, 29 Nov 2026 08:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19FE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XltTmMkQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=feuWI0yFwyDRHssfCLlh6LMCXVf17si36pQADAMvE62PsD3h53umTbjGEjHWZyCABKM/ndmmTWOlKSgu1GmrGfCMeMBXhJN7N8O02akKIowPMtaOezU+wPUEu0erIGWABW6XzcdxKmE9Uaw1kz7xzEfhnmotduHCgGPiKgSno0hRXli/dg0wPEO/y/XsysH0+D3W+5BUbqhb4kqPV1+zS+ZT2uRdx0hrrSpwhCuyqksp+n2s5I9hmT0jNVAgn4dyAZ88Ne4xSzL6iwVXdPqgLqa3ZHxxjjUXLB8sKkHfq4Gbr9AJmy4/+lQgoOHVji6ScptFsrt4NT7SLQhPuXFQfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QV7cMEkq6BomaM3GLA97CLwixLV95H1VJxZsT6+pK4Q=;
 b=IWVAGrMJe21YHFd6eQD4GJ1N6xmhvj+BsUlmCQVv8FCy/49mLW48awWJTUtogAe4HSbmWCe3WH9o03GxEkoPMVoYZFUtqnvESmL1L5Hp6FaYIh+DFUZqiD9ezCQ4peF0ggeyjM+xPxQLyFHNRSVQN+j4BAhJKjwVyxVhuCQawFJS9FZG5C65dpcslnpl3IoxGZIv1HjXz0Hc7JTnyvfjCSJ2jFiRv6m4X+WHBDmOizTx0nORCji6zmA4KP7boZBloxbiICIg+3qagHGwTIogriFTLiH3rSNtBbZ8LmnI3VAJTJc086lkWYG1aCDtlHK19xQoVgVJyS5eRP9w1w9y0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QV7cMEkq6BomaM3GLA97CLwixLV95H1VJxZsT6+pK4Q=;
 b=XltTmMkQyUmo4Px8dKLb4QKbW4BsO4Hx9uMCwt1/50SG4iYmnZ3iVPbMgeeFs8/2+ni8l1wnHpR5nPKqga0rPrFiQLEEgZPthX82M240Sos6uGYBtpIcQ9SNCe8ztrzr+dK74LO6CdoObCOAeE1waaIPUTtgoW5x2P6QVURwv15MZCs9TnFhu90YrrcyVd9K4Ql0Fw1jAr5fZXE9zgMs0ozozuKd7EaI5+Nz5tZVmiHbZz9rqeLZhshFX3xcKRd7s/22x6Up9AbTTxwvfnWcWLrCy0cGwL+NM5FjbOoM1aKvuMhXV9oSwpFzeYZmN9xWYVO6zKqcFlMEl+ul53b6Rw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CH3PR12MB8547.namprd12.prod.outlook.com (2603:10b6:610:164::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 08:25:30 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 08:25:24 +0000
Date: Sun, 29 Nov 2026 09:25:15 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	John Stultz <jstultz@google.com>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Tao Cui <cuitao@kylinos.cn>,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] sched_ext: Make SCX_OPS_ENQ_BLOCKED a hierarchy-wide
 setting
Message-ID: <awvha-MRPiK13P9j@gpd4>
References: <20261126111649.208476-1-arighi@nvidia.com>
 <20261126111649.208476-3-arighi@nvidia.com>
 <0e09857f3adcb5a83711458cd7d1b6f9@kernel.org>
 <awsDxUgf18EsXz9J@gpd4>
 <47778dd04d0aeaabaa610e4ca6158b83@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <47778dd04d0aeaabaa610e4ca6158b83@kernel.org>
X-ClientProxiedBy: MI3PEPF00008BFF.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::46a) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CH3PR12MB8547:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fd8d408-7db9-4d63-d6d9-08df4df250e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	EWu18j3ZGg4Ey4HKrHWxXuc4RrR0DoHKXkheKM+rv7Cja397wNglXulqmQ+LqJINbKotP6cHiVqgvbfKyPT5/kuTT170xIA/q3F3+Zd1FIPMOCIN3wBRjrA76tWnzjA1uS0r/+GmLmb4vefbJSmcwk8xEMLJ4Wtday/d2Dzpj2W6GKNfv/MvGqz3gEBDGXvKVqmUEJ/q3OfH3zkJ4+SnDaYhYy47jrqDWMKbvIS5QwwnIkYHy0w59y9slhFIyzXEqoDARBte6GyBtqiHK7nPzRBhcq4USFQ7/zN7ltfEJ1ost8qToObH5ZgftUU7eXZKKiDTlTL+lDrnw5n4PsqiBBGiuXO3P8ZuCCELPGENOUXB5mnHHpTGHlwXBB8b9kThooRePov+reeUglIsa9Oyw80OqfQv2YcSGik3MZ6FI6wNZh/wJvOZrAVBJRO1ZU3PvufXYhdVlW8VqIIlhQht6hbRNk4Kc8ZT+dyrgLNfzpS4+ACVjrbTSKv5TBwmYgxYC9dKBwMFJuonstQTUyaB5+irTSIji5LC5obnIHsOM3fngYVSUJSiALi3qC096Urj4JeiySDgUve/lWPPhlZxNtj5etSVDdWLv6/Ba7U5t6DcALV7Dv7aOyOyVQMadDulqNxM0S7pG0UdK45qmzvcWfb9WXal6rWiCH9MX932Q7c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tRVU4jt+9g3YNljM0zJxA3coiogDWcz8v4jczDWFlHhkeTn0VD1uRqhg1YuJ?=
 =?us-ascii?Q?KbQQfFRTPaouV4fiTkWCpewUEW4UsXuj7q41ziIVkI++lzSCE27imEqc2Fy2?=
 =?us-ascii?Q?tWeT5nxJ2Hy8kvr9mJzz7YFWpob3IHkNNKupyqwO3HUhTh8X0Op6ZlFeXcgP?=
 =?us-ascii?Q?YqFwu4Q1pHHiyfne87pTchPa7Wk++yrHNAs9RwsF9R67UXGEtGZDw++OrCO7?=
 =?us-ascii?Q?bQEgvECsN7Rrb80GNsZkuKvsox+Ilimq9OC0I1P0qzuJBQVOBENqAe457O/D?=
 =?us-ascii?Q?f4ryV8LqXILpWsFzevb+McwllPT3S+Jb274RXeLuluxuwmGGH8y3+VPKWsBy?=
 =?us-ascii?Q?NnEcQX3vc/97ohgS+R6S/aUH+YYojwrad1AAgpkwZPg6mv6Gxn/G097kZzgn?=
 =?us-ascii?Q?VmBbcexWb3ZMVZlppWaQJp4UVwsbNKgDR+LlrA+lbUUvq7+y2c8vyWlMGqxL?=
 =?us-ascii?Q?Kgvy2GQ2FvxeogTSmPdmRxedf8+xk0dBjf/sDuePVT2ElIy+4HngesxkzjtZ?=
 =?us-ascii?Q?nMpVu0DKR+flmL59rTFJLb4X62DuW4CDGz9l16SLthePgQMWe5NHpS6A7p/u?=
 =?us-ascii?Q?9adbVvqJ+C5bxbyRNzCk7idrlEwb9NGwwQzE1xDAN8SA0R5lhNYFEQM04xu/?=
 =?us-ascii?Q?i94FpFeeUJlT9JfhuxwPuwgXVrUtn6SngwRwad6BN6Awl6b1mz7DxdQBLLuj?=
 =?us-ascii?Q?2w8Bte808B86h29nutGVDUHbDHYBEQ94KfdvFZWs6tWlgAurgWT/CeBEf2N6?=
 =?us-ascii?Q?ZIpHTSIJQl1kchORfckCnUSftzxPqNOZ9sqgoHLjz5AZe7KTJhEfM2Wm2R2n?=
 =?us-ascii?Q?YZtGhLXTn8MtpjnuxXEx+dIbBRv+eWAwV0OOjGsOgP3S8k/6ul2xaNaJ7h5X?=
 =?us-ascii?Q?v1G7PzQQT94btLvgBWOJmG0uHyBjNOPmuxMuPg1T+X4eUysZBMkHYtJoQj2T?=
 =?us-ascii?Q?HIBwoBBGlUlbPVQJnCD2yPa1WLRL6HX4i8BJuM2k6VBU6iSoQba9TklKRz/K?=
 =?us-ascii?Q?LzYSsuA8LJ0DjVwe1AIKShFprFneBkjWbb68lPKJc0ehb0XAHINDhaafpqK2?=
 =?us-ascii?Q?DrWJlDCbhSipYeM32WG159PX3tBBWtC3VUgcd+bjeZ7I1vVC6pZ3sVpS7TPm?=
 =?us-ascii?Q?12ADZgOVyhSp1s0Wz/rr2DRByEHA1pn9fLrN5EgNVdypE8X+8SeMxy7PdTuj?=
 =?us-ascii?Q?dO/2gO26CikwAV/wNiJ0by6pvG7hve/IAn83462IvwFClyuy6+Kx7aVmpbiE?=
 =?us-ascii?Q?1sajICfOYZE5A9NWyUfkg/t7s1S4Lvdc3YechgXORQI4AmkWT6eD1HbR7LLq?=
 =?us-ascii?Q?Y90c+v6hhwstesrb2FX/59fn13UgxDygFFH3NS7PCoMy0jLYj2PXSBg2uF3n?=
 =?us-ascii?Q?4ubh2e11osS0WQbbhzsQLlcpjCCX/SqHqPI2xdlxv4195gyMM7PocHwNINsv?=
 =?us-ascii?Q?6O+mnaocasZoo63ALom6QOp5uwrVkBxZ3wERk4LN88Pqy1jxUV9oPFwvOQry?=
 =?us-ascii?Q?SsOkWIKkU2W0pm8DEfFiZif7s6f4yu2hCnxbb39/TzF9HgV1jU6sxJonpluR?=
 =?us-ascii?Q?/ygQ+s72Rng+haMssN7PWe557EYMeH7QMIX2r9RgA+hrzpNiNm92KQ47mptf?=
 =?us-ascii?Q?HllZ5uMlfWPl6EnQaj14km5xv6TSe6CVtRpUp2gEcoXZ2GoVsWtKfKnKupI7?=
 =?us-ascii?Q?L31ueM5gdL1c+cV3oydLv5t1KN25MmtlETFpM/tCl3NDafWAhXkx2p3TZ3Fu?=
 =?us-ascii?Q?LStKlERQRg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fd8d408-7db9-4d63-d6d9-08df4df250e4
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 08:25:24.5926
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hvSYFjeFunns3vPKF+P2zAlmAlf0QT3AUhnxAP/EAtwjkNJPKgT6vQKw5AsT8R5DQg5iklX3pCdTGmnW6DDGUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8547

Hi Tejun,

On Sat, Nov 28, 2026 at 09:46:25PM -1000, Tejun Heo wrote:
> Hello, Andrea.
> 
> On Sat, Nov 28, 2026 at 05:39:33PM +0100, Andrea Righi wrote:
> > Right, a sub-sched setting SCX_OPS_ENQ_BLOCKED under a root that doesn't
> > is safe, it would just never see SCX_ENQ_BLOCKED. My concern is that
> > it'd be silent: a sub-sched that opts in and implements donor handling
> > would load fine and that code would never run, with no indication why.
> >
> > Maybe we can accept it and pr_warn() that the flag is ignored?
> 
> I don't think we need the warning. On a sub-sched, the flag indicates that
> the sched supports blocked donors. Whether the feature is enabled is
> determined by the root, and I don't think that's all that confusing. The
> state can be exposed through sysfs too.
> 
> Imagine how it'd work otherwise. A sched which supports proxy execution
> would have to query the root and then modify its struct_ops before loading,
> and I'm not sure what that buys when this is a simple global state.

Fair enough. Also, the root's flags are already visible from user space
through its struct_ops map (e.g., bpftool struct_ops dump), so a
sub-sched's user-space loader can check whether the root admits blocked
donors and, if it cares, report it, error, or whatever.

Therefore, we don't need pr_warn() and we also don't need to expose
anything new in sysfs.

Thanks,
-Andrea
