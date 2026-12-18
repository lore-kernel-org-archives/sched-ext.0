Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589820;
	b=KI4lgrCl+gq/VG/RiWv0bx5dR26Y4dU87HkIFnqI3xfhlSP2j0zJ6iI2fxT0KtR4XinX
	 CvIDjOIQH7+DoijlQ+dy3vBTOS3RQ+dWkjrqGqzrPOt/bt0WrbQZ93Q41LK8M7/0TLGTO
	 /LGPCqqikHb5RRKVqvfRb+GUTRb7uaW0VfTCauxJKY/1/1bBTuOPoStE0jG4syH+Wo6Tz
	 rltnm42E/04eP4UEytLxU3a8s/MRZbBF+D/ADYyH3rcwQdXOdswfijLsUI9OVBc9MKLT0
	 4htJV/YfYhXMBpWWYYRXqg//q/qgPB+KqFqhkb/nyN5OHvmMxkV2dJwFxM1WbtUiuqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589820;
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
	bh=yfYKgkWb9J8iei5BF717TBOJ73lbCJ+zvItsg5kw6NI=;
	b=WZcaTRxW/c0DHA7P3t0KZY7o0eXutz/Joj0PxYpjKZbK/b2qOW8ALT0nTkjR28DbaFEh
	 32RHBgP3wD5+l+oUXVkksAhFdYfwuDXO3RI7F8ZYVNn6v1RU42LtKxvsKtB74Phw5ikEa
	 wtENy/BkWIcO1fqyXg2FenBYrPEHUrE9mY36f6xpBMuzBmlufTLgXL1F76z7+MOarCmll
	 TVGrAUnzUGzYAlUshrIdETOU9l+WnLXzB8pdl33h6cb4IwrDTwQeaHXGUeXjT5pO6pC9E
	 Q6tYycu6uctMa4iELLWoghr+pyTDr9bC4USL7TIG+xYUQZZe+ZXNR+KLW/gN32oKE0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B9fJeNmn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.45
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013045.outbound.protection.outlook.com [40.93.201.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439EA606A331
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 10:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439EA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B9fJeNmn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rzcr8lj8eBQvFQYNcNClb8E34Ubpzxx3SvKoAzK2hY+3SihucZsiFwzQDhC5+ecen4GEEOBvaaq5BaY4vHwsvkLsZWfqZg14Oe1M7S1987Mu6OMCqanCtXPRiJ1UR+W3z4VxrH4H7nK7CKdDyagLx1k+CXyr+uhkNk6Xg5+e5HNx6xOMGd9IaOa2mvDYBeywjBqdygw4qLqAaeiLQ/+F2bo9cktCw8mOwpughfUMou5J9+J7SD0l29ZzlguN2EmEWJHGjJojZGRAdS4UEohB5qDyLqS2607bDykZ04HqypGk5MvBQkEFzzFJ5X18VRiDsLemhPf2zpAkHuoF23QZPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yfYKgkWb9J8iei5BF717TBOJ73lbCJ+zvItsg5kw6NI=;
 b=iSiog9GYgUchtDCjGi8mya7cF5cbycKxE7xsdvWdoAQEXT4iqF+1h/5TGp2YW5d0G1lrPyYlInt0O3FDMMqpuVR1sqBkPCtw07L1On7WLWaUyqQmLgKwchlzwyMRFRxUBfRivQcW1tHPeR3k+l1epItu0mjzaLCaqBYVuvwHcSEMhh51BzrwBPrGDIelzcEb2sI2EXLEljdkxF/qKF8fGmIHNGLNKbXCsHHVLdKB5o2BUYIu7WF6ji9cWNA7YPQgDohM89QyPaJMjE07UOzMEOg83lNtNyz41dw2lSOZOhWk51A2yzwSvpgMf9PiDZBNF9ubfrW8/KzlySTWu96t8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yfYKgkWb9J8iei5BF717TBOJ73lbCJ+zvItsg5kw6NI=;
 b=B9fJeNmn6P4sBP4AZJ2ZfQ1llRcQZLLI0OXZA9BxKD2j0gZhhvEjLKXpMVw4YjwPv3u+Wy2tFOSkInWO4LoBsclUmfKZFEcKHgLVV2A21gzC0JaHoNkDpt+ck9mS9wZmO9xIb8lH+9H5fIz9FUCMJXhUlJTCHPOvkxL+5vT7SPMqpQ2oeOc40dCnzFb82tguECSaCGgPMuqsNgpzTvChMPQcxctkQUsDbtJyeEmwGqjIOyZqGOKeKage+PjS5KhSKonvMozZPdzYUb1qYMRp8dycjFH8X6Xk5JiEJ7kIKA/YpCHdKllkLKxE4wyWwg5of/rACVgV+YQo24Q8uN0qsQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by PH7PR12MB9152.namprd12.prod.outlook.com (2603:10b6:510:2ec::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:30:15 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 10:30:15 +0000
Date: Fri, 18 Dec 2026 11:30:07 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: John Stultz <jstultz@google.com>, Tejun Heo <tj@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Tao Cui <cuitao@kylinos.cn>,
	Peng Huang <penghuang@google.com>, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] sched: Let switching_to() decide whether to keep a
 retained proxy donor
Message-ID: <ayULL-jJomLyOnsM@gpd4>
References: <20261217165341.2976299-1-arighi@nvidia.com>
 <20261217165341.2976299-2-arighi@nvidia.com>
 <CANDhNCoscWBZeqS__jkJMysq6RLoPT7FLCd0V_vFFemY+SNPgA@mail.gmail.com>
 <ayTduu5ftLA6KXVt@gpd4>
 <20261218101648.GD1480904@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218101648.GD1480904@noisy.programming.kicks-ass.net>
X-ClientProxiedBy: FR4P281CA0435.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::14) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|PH7PR12MB9152:EE_
X-MS-Office365-Filtering-Correlation-Id: 400b6015-9df8-43ea-6015-08df5cf1e7c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|22082099003|10067099003|261026121527099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Ml/8C8wxJ9ApjLgOgUIA2SpGzMFInwTeZTLA3mT0Pc62hC3OuMcFUJjNQ3cE43vpPXLa0LctZtPw0PCLtld/KWRs44fFSm03gbHlGtUvyxASAmHboX6YZKt0YPq1Aee7vxYQ7xvpAnmXxeUgcaCB8Nhhz/5yUibfgWBYvFSplU64MPXVhNe/lljydtoY/4n978xPMgieCOAu93V9bJV3qYq3Kj6tdpEapBB0v//BxO4tQQSpMHm2D6jP884mi6/JBabaCTpXB0D05WLNYGp/j9a5zgyd1PKS2G2ONMCb++ZCSF3VpMcLebkJ0UZm7+0phI+0bcY2NCEwWXmVlwDdF98Md/XyGryzZ0IhFJ7eoj198If4Nyb6MDxbNRM2jvStV2jeQtem++szTLwee9UNYPyazZCXQH5Izjy+7srQIqWjlP6yDHIxVixLR2RNIe1WxHSLPN5eJ01k+jdoyolgxWy/Tn1la/fU68CSE3HFEYUEk59joOSIfPeXx71AxFLZlFx3l8t5VtiipXh9+oHzY9aO3+yEe8BtqxBd/e1EOYY1N0KSntuEUEP1HypbabUPLXsfcbgd2puMev5zMDd8kkYE/ojJVUjxjJ4rXoGj9Cu0MZ7Jb9e1/1T+qjEPH6h8OmvnXJlxeb2joaaMiKATnvjF7OjDkMwkqyGiL0dENbA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tA1nxqKBMsdOmGF2QRrSgEYMaIAjX3MsGCJBrRWFfadMeD7tIn1g3onkEPHe?=
 =?us-ascii?Q?DA+Zgv5DnYgfWvbcLWTExJbSPaSx3tiI/anMRXxa4XeiThktvNeetwkxW1OJ?=
 =?us-ascii?Q?aPSlRS1Zx5zR3zvE4YcKmVE17dhhIc8puA/sU+lRojGhAswx+1X8ldsB/zDc?=
 =?us-ascii?Q?4scehzPGI/R7EIIoIxdoXqxFgMbzoRelAtwvYkuuhMLtvl3WvjagfdIbHWGz?=
 =?us-ascii?Q?T5PdTRwRrdsLvzkBjPh6tzPNTHnB6e42FJaZOPvEGZFlu7JBOGush7U60Ors?=
 =?us-ascii?Q?kq0xhw2ypxbWnAUJP/pj1PlCnlfN+Kh5VWxL6jB4/Ov0p48HPN34JlVill+b?=
 =?us-ascii?Q?T9C7iABaFutiId5pdGxBEj38QcFsRCx9tjpBY7Ri0lJ20LH1fHBXmBIiQ9E3?=
 =?us-ascii?Q?n0p0wIlbln+9hLRlPpAMKPZc1BUqBL2MkoNge2Es+xIA+Opddd4EUyzGHuQR?=
 =?us-ascii?Q?V7kkcyi6N4ut8woQdJ7/4ptSFbq6Mntp557U9X6S2kynNTxtICkWf/j7Y5Eu?=
 =?us-ascii?Q?DgXS4EnOlJEh57VfyB0ODU3MdyXMkj1/u+uMhtzx8iPLuUigT+pZCV2XU5oi?=
 =?us-ascii?Q?jH5PLL3i/7OZYm0VJ3g0i5M34BsHRIg5dMMU/tOVBtViH5dNfQiClh6HD99G?=
 =?us-ascii?Q?dTmDrtuXpVdrFkap9fLVqTW/SoTAq0+3MQKFm/AhqFr5p+gaWJSn9ipxuPsB?=
 =?us-ascii?Q?ujN/k4x7bqkuHl1xIGUitN5nRLmcgF6NS65PrTN2Xwty7Q2/+d+bfzFpxjaD?=
 =?us-ascii?Q?pLiF2NXClCvXQBjDTjDUZn2SUmHXKTT8dRJrAiw90FJk2hJw9jwimDyjvGKy?=
 =?us-ascii?Q?G1n3pGfCKQ0rfHaEnQfo5H3WQ8UtWnpXhHJJ1plsGV9klOOGvpa1EX6h9snD?=
 =?us-ascii?Q?i8k0M1LTgD0eN13AT/9a8b1AyUTaFRv5NlkkIiEFXsm1f+fMBubu62iZdput?=
 =?us-ascii?Q?SpNWCvxECgruFuoF1MHIYZwrnPZemJcaJr4/ndnuuYwJxTIT7JHMbMn+UjZf?=
 =?us-ascii?Q?WnPICSaSpJI0r4jYyfHON1IY02RXqlkitKQ63j9zriroz8GvJcnL8WqO/ypM?=
 =?us-ascii?Q?HfTWBG2OhmySaJL3OGAreacVuO4ib0dSKiZ8FOuCjKYJBcry14Y5AFiSa50y?=
 =?us-ascii?Q?OGkPxYdtV2JNxRovgyM0Mv5fKlIkEpFHM6Tg+tD4GMRSzodbujBedJZXm7xd?=
 =?us-ascii?Q?mjJJqPzhxlwBQipkR7AKVHsAbqz3k20WpmevRL61XpyNUAcKMwLLnhgcslJY?=
 =?us-ascii?Q?T2N6klpRXUM/EZ3rhUtTiYsDfo40qoyGcnNTth65/DG50MsAAVWeOjGaQQyH?=
 =?us-ascii?Q?5H7t56C757klWNcJyUK0b+4Xt7vwEKGc8tWjRqw/9Gtxykm10hdSIAlg101i?=
 =?us-ascii?Q?1Q5EwzPVPEWHUEXpY4HBTjmCIvOrLZNIypAm/UvCjv3m3Bd372sG6du9ZIjb?=
 =?us-ascii?Q?g7lY4kUAtuaPQGRK/0Ago8S5M1zwQ7gFEIylcO/3ae2wHQlv3HOoGl2lDpDN?=
 =?us-ascii?Q?6WOhJrQgGbuaNsU6wkBN0h9ikdyWh/nREZlBchthspWOawggtKfi1oejfLUz?=
 =?us-ascii?Q?FOAD3iM2OiCMDZYojhgLsxK7Ye9Kqo74+KDRhYNVQ33I1eGKk0F3XDtZ2aCI?=
 =?us-ascii?Q?MqAafoVvg0s8+aSKbnj5p9Usg7l7M2Bj5l5Jw7411w66QKMqyrFEyZYz65S2?=
 =?us-ascii?Q?uusITG8bc3s4RlQaGCICFri6lwbnixCXvGVs38KaEeWadp1snybAFTRPz5f1?=
 =?us-ascii?Q?LOyZ/lqlQA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 400b6015-9df8-43ea-6015-08df5cf1e7c0
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:30:15.5963
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yyh4l6yK94jkYq6rq9jh7Vk/sJA7n4+uHxpIq6Xx+JuWybTY+bICGIXq9ALLdgV+MyO2FyWFaqiHZCrMKNZK6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9152

On Fri, Dec 18, 2026 at 11:16:48AM +0100, Peter Zijlstra wrote:
> On Fri, Dec 18, 2026 at 08:16:10AM +0100, Andrea Righi wrote:
> 
> > The rest of the series doesn't depend on how the donor is replaced, so
> > for v3 I'm planning to:
> > 
> >  - leave proxy_reset_donor() untouched, so the series doesn't collide
> >    with yours;
> > 
> >  - make sched_change_block_task() switch the donor to rq->idle instead
> >    of rq->curr and resched, letting the next pick choose a task through
> >    the classes as usual. This also gets rid of the balance callback
> >    zapping, the rq->dl_server copy and the "is rq->curr still runnable"
> >    check.
> 
> Right that zapping is getting out of hand  ... less complexity more
> good.
> 
> Anyway, I'll be off for two weeks, as mandated by the emperor pinguin;
> so I'll be look at this new version somewhere next year.
> 
> Happy holidays all!
> 

Agreed. The simpler version, without the zapping, is in progress and
I'll post it once it passes all my tests. No urgency to review it.

Thanks for taking a look, Peter, and happy holidays!

-Andrea
