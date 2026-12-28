Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798481385;
	b=HH85e+iYNvW/ukJOErwk97DvvaeOFkX/sZbjt8p+JFCY+DLHDuyFhIkmHkCud4A7Klm2
	 rYna1FCNeU9v42o7arMCOiRZHBnDkzQ1BUZDsbUE2lQKcabsKQ35bzEaMZFKgDjJNDpW2
	 GZy2dUe13oPZxh+sPRX+s+FdX4wScM/n9hYN18lAlNXAkQfDC9yVjWBGPbb+xCgn1Z6Ea
	 qoy3H5F774ADVCQP0g6TAa92C4LNw0GUBK8BNOiQg2FCVzEjuTkEJgWvD4DU6OTThD5aq
	 DTdSR+dHpf1zIjXAMK/5zFAOGxP4NGbF7PgDYltUJgrdBOuIoAdSexEITgXAuJiOBCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481385;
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
	bh=DmQ8s9GJwAE37bIZZ5QQHkG+qWNUXqAq2cL9U2ya6+k=;
	b=XMCzmwT6UFCYPz8zI0olq5MiuGOaqslorffRTVav99gEc7yVDIw9Fvmov+MvfwTU91uP
	 dn4CEPW6jZ5pzsIx11mLZwW5LutvMcEj0gYx5Pf/WJTrDW/sfqhLjwop4jPwcG8Uipcfm
	 eLdOd8fF7Hz3X48fNQOslRnogVr+H3FACBgwUwICe+QMioWrSRb1+sT13UrTnGXAorUDH
	 qHIIm0Yvc8vAJSwRrTrtALdYvfC7dDEaOmHVbGrYRe1gxcjVvhx2nN3LZ2/F31Sgk58/8
	 SemKpqpeBnScrxf11RJyhL6Uq+5gEj1hlDWW/dBTzzxpln5LTF1XtFqTnWn0lAXsqXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OfjJWoxU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.15
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011015.outbound.protection.outlook.com [40.93.194.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3120606A31F
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 18:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3120606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OfjJWoxU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t/IBHsVurlz/DGu/uwlbLtzq+7FXpsBIUpE3PzDbGrRTwMgnxiqTkyz7YYStZngNrvj0wrT5CKfqiQDTH6MzLkvIJJV81dzMUGQjz0Uah1R+hU0y5WRimzlsxHysdFFaNFGGyH+n5myUKIxkCdkMI5PXb+epMqHBzRz9aytit1lxBYY/TBE16h1Y6QUHJM6k5mRPI0+yDRXXyZMgaNDGCwOBl6Rsk5jaBkEaPt9pd5SidfNs1RubZRuVYtGYWFu8ZnX05YIiWgx8xYkKpdhiOCQ3AMYRuUmmq9QK6tgRL+9pAj3urjl76lh5fR7YksjsrPprTRFBn1zDzpPTKTEs3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DmQ8s9GJwAE37bIZZ5QQHkG+qWNUXqAq2cL9U2ya6+k=;
 b=k/OJ5V2/M0iVqn3OZuK74vv4qRxyy3jm6BpTzj5o/TtX5LzCUYIubHB/C4JoPN9VRPzs8w5nyQrHjflQ+W0G9E6qL71zyAHGW2mNWc4MD2RnHOQFihDO3Vp65LYoPr4xvyp7ITRdblNaT+SsjodD4cSHs9Bwd4ShhnmHf2TXT1Jxx0czIlbKduC+svq9sj0yUAUyhSogCeDlwLWFJzo/So/y0JGm4GpTrbQW+kHhHFrOpTNYBOLjWGQAmvMqpOrlUfguxIOdJibo9bFTIa2XOI4xSSphiyI762QNgO/1Frr2/JCOckng/YEZmRxXs78bdOGh3xDiSqYADLCpOBqm/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DmQ8s9GJwAE37bIZZ5QQHkG+qWNUXqAq2cL9U2ya6+k=;
 b=OfjJWoxUtAj5LY5bqoRBwRKldCgCq4DuShvT1LaUkcLYBowr3BMs4CNvqreD6wVLpXNB46LFg6b+1PHN6JhZSmd09seTonqEkZkxP65kjPnRYIRxy2fg0JoBtEoj2XecZ5HOkd8/M+UF0ihv/2cR0GGFH5CvwHB7Au7hhZnRCTV6YGDxDHEppyglk67tEWV0sfnZz0k7URMW+gj3PJlxwB19Qvle1ugtIiMtEaE7gBwajSut3Y2WEJdmkbdo3Z2uEXR7jWbmAXSmyCXrmJtn2eLD60noJGuf66ZvMcrTUvaGkMUjOhT3pKlFC5D99WqMEkT5wsp5ODykIZ0+gOzYGg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by IA4PR12MB9811.namprd12.prod.outlook.com (2603:10b6:208:54e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 18:09:41 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 18:09:41 +0000
Date: Mon, 28 Dec 2026 19:09:27 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH sched_ext/for-7.6] sched_ext: Avoid self-IPI for kicks in
 wakeups
Message-ID: <azKl11IznqkLmrcY@gpd4>
References: <20261228164716.15516-1-cheng-yang.chou@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228164716.15516-1-cheng-yang.chou@linux.dev>
X-ClientProxiedBy: MI1PEPF00000AD1.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4b7) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|IA4PR12MB9811:EE_
X-MS-Office365-Filtering-Correlation-Id: d66356c2-ee88-4998-93a9-08df650dbe0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|5023799004|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|261021135927099003|261021123027099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	P65cgVvZGHd7WQ1UmhmLBZCmKfJNBmEyrd4eM9sXXZTd92tLJUh7C17CW2gxI9RufrlsibPUgwYX32cj4ht3e5x8zk1IyUbxWGpCnXrjX6MqQt787lZMJ61oGwBShrxk0BHAT1R5ymMY5q1KAkMjQGZkoQURvowFcMinCqQaEtaIMGrwxHi62tRBqrJtDlUZyWhGiTvRQC2LgZ+yJLtyJpqsait8H322TcHo3VC84KtLEq2h+59h3M7gN7LEUxA7GC0sOV0PDAXZJUK/d2nJfEZKudOKLcSkAtgABTitnjDMpKpKXDCb4fUINCjCPG18sHvE91SKEmclVkX6FKZvxNJQgP1t4yRCD2XwhFpQnOIeiQgwU40f1WZ8KokhUweZRL17uzleY06pO2JO+f7fOwg4oZWdpokE91mykSq5LSqQ+xZSMcR5oleT0KJgG5I0mtGEnw0QxvaY0LgQe8bxInUQD5Cm7z2kEflYmOx6fKLhk1sT/TpGspswrdO/7BHxXyWvBzI6/ue5Oxiwix2f/BDP7fa4UGHG1BAxCrf6SseANReiaT3zas+wg75K93ZkjwnlRarmdk4rT3i9bF1RSKmRDmXcnswWoCbugYMtBnwO77VOephunbAV3yisNzOLtCbtIw07LoxXROpEsCCdn3MhTrX/qEBy+AKaG3cwiC0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4eJArRq4rSDo3bwaZCZZRgpscOsrWiqO5wp/L5lZ22CzNoNE2+7JSIz4GjPo?=
 =?us-ascii?Q?FVBYj+UzortaNbnjz7qcwUiYugADAEjpatzLt2Dp7LA+9cDjH5nXeJcMGyyH?=
 =?us-ascii?Q?H+gU+srEGV1roeTLxQEXrofX/ZFwUCCoEgStQvJpSUTZJ/Xfi6Z6k/luiR17?=
 =?us-ascii?Q?HA+Ek5znn5QZhLLTldQpcWfY19fieYPV8zwLqUuTSDZOkg/ATB9F33+FhbVw?=
 =?us-ascii?Q?rNraJi+pDMBnqCOkmdkkBqZyGhDp5krjt2mWsIs8CxC8sAhK7VXjuweLahaX?=
 =?us-ascii?Q?RxXdf/u3fE+etcrp1wN19vHADfK6t5nKDrXgVoGdQkwltuqIgU6wo26xtzNO?=
 =?us-ascii?Q?hHdgHL53FQCwHXVqa7xrAZq87Xur9bLhjRzvITWQlKWknbwB95w/J5ogueFl?=
 =?us-ascii?Q?wUwj/Qjo4mH2Wc+m50yUUEgVe/BaHRdsEI2v1Dn9d59Q7KK+XJhOI1VvBGqa?=
 =?us-ascii?Q?xRtM2cKX/ba148n7UY+h5EgZga8oCS9m15DkVyk212ze9jOVlebaVjXLhyh6?=
 =?us-ascii?Q?53mZH8QjMsx6pDUEhZn9HpqG9dD3XyJ9cnxTGUULwcsPVMMF8YAt6nnJu3Qb?=
 =?us-ascii?Q?01KmPGSQ1lIxYvlcUOXq6VrQzhzTcf+aejgU+mIk3kBGGjl46HUWfplwgGD7?=
 =?us-ascii?Q?fwcBB2o0gKuV+/IqD4diiu0tj0zSc+s2R+pOboKIeACgdMAVwxS060ZSVdf9?=
 =?us-ascii?Q?2Midsqyy9r7ae/SrGifVxhe0VXFYq6juoJjBdYjEt7Xd8GsiYc5vXNfFeva5?=
 =?us-ascii?Q?Xu/qOF4nvy/i4WeA2RSOs+fsbpKebe/OqlNjjN2ORlbAuXPQMCOWOIx7/lja?=
 =?us-ascii?Q?eZBZ7SFWS0QrCCcl0ncGLK2z69Wv2cVOPqhws36QY2gyginXcZyvEEgnibpt?=
 =?us-ascii?Q?AAeFqTZOosAyCrBMrNUsd4MkB+uVZOI7NQFDJwqVKpVSWnDB95WgF8cs03x0?=
 =?us-ascii?Q?byIqLs+4UtkoGL6ao2eZhPzbL9Obws836z9gyljoqBF6dfQsyp22svJjkLYI?=
 =?us-ascii?Q?uaeP/yrPjbqZncbAnsKvu0ZZ9xXPh6sIda2fqHFp1wM8EzSOOoxKwJLufPRB?=
 =?us-ascii?Q?tHtdlF/EhXm9361IbWGNgiTM33c3Vmy3U5S14vqKx1sH7Y3EQFo9kh6w0Lfw?=
 =?us-ascii?Q?VFj+Onyy0W49ZfVQgD+rvHZb8J0kSmIHcvbBrTI5yl2lZ/59QsgFClAb9/lu?=
 =?us-ascii?Q?qIP6uaxpv5bNGvBHZUQWNDFG39TXZvDkANkbY0yTGCHtUKG0534nWd745t+f?=
 =?us-ascii?Q?MtaLbP2iAo3COjmboKT94pxrXz7Lrf6aDcaUuJac5TsJGkbw6ophwd+LuwX8?=
 =?us-ascii?Q?TmHcmt45aJh8ALnIj+rkeeX7JJATvrjSW63Z3y1WE+39oTY+9aXljMJDNeHg?=
 =?us-ascii?Q?WE9tz9x7sRINLujXgILC+pcRDOgDUJUhb9WzCQAh2xlf4g6gaMTiu3Ar/6Sw?=
 =?us-ascii?Q?oLd0Hb5nTvnRlk2J+Nx7e1DrCJNnFTz3xIJgvxm+Qa6HMGtwiYvpf4p0SjlG?=
 =?us-ascii?Q?OQmSqNPNudeE/YDFyUF5W/PnHVKFpwpPBxq9SfezbdWOC6pEb/8IBL7rztSi?=
 =?us-ascii?Q?gs7xlrV6Lsw5er15+qxp7qL8Uv1u7EIyAc8x1atP9kihCRgmAp6SUalR15nv?=
 =?us-ascii?Q?6HnZEUZVApfCBnCDQ4wcFzGEGQCFEHYfaxR3Crf4KfO1HbMJR7/b4S8O0Vb8?=
 =?us-ascii?Q?5O3l2sBYOXuwQvCagvuu2XMp4W8Zmkb2p4ntZud3Uq9F241zlKAsKgW2jzwb?=
 =?us-ascii?Q?t6OTxclvdA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d66356c2-ee88-4998-93a9-08df650dbe0d
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 18:09:40.9247
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bernU0n4zvb+5frbDgeaOeR4ckcqSth0Z/Fwh18rT41tGbSjzeYLuhueoZwtsmq0d08kRNQinGBUNM+p3gmYig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9811

Hi Cheng-Yang,

On Tue, Dec 29, 2026 at 12:46:34AM +0800, Cheng-Yang Chou wrote:
> scx_bpf_kick_cpu() delivers kicks through an irq_work on the calling CPU
> to avoid nesting rq locks. That is a self-IPI, which costs one or two
> extra exits in a VM. scx_bpfland kicks from ops.enqueue() and sends
> about one per wakeup when all CPUs are busy.
> 
> These kicks nearly always target the CPU that the task is enqueued on,
> whose rq is already locked. Kick it directly in that case. If the CPU is
> in dispatch, keep using the irq_work, as need_resched is cleared after
> the pick and the kick would be lost.

Nice, the approach looks good to me.

I was wondering if this should be fixed in scx_bpfland instead, using
SCX_ENQ_PREEMPT, but that doesn't fit its logic: scx_bpfland queues the
task to a per-CPU EDQ and the kick just asks the CPU to re-evaluate what
to run, then ops.dispatch() picks the eligible task with the earliest
deadline, which is not necessarily the one that triggered the kick, and
other CPUs can still steal the task in the meantime. SCX_ENQ_PREEMPT
requires inserting the task directly into the local DSQ, bypassing all
of that.

> 
> scx_bpfland with one CPU hog and one thread waking up every ms per CPU,
> in an arm64 VM and a nested x86 VM with 8 vCPUs each, and on a Raspberry
> Pi 5 without a VM, average of 4 tests:
> 
>                          arm64 VM       x86 VM         rpi5
>   self-IPIs per wakeup   1.03 -> 0.01   1.02 -> 0.00   1.02 -> 0.00
>   VM exits per wakeup    4.67 -> 3.63   9.30 -> 7.12   -
>   wakeup p50 (us)        20.6 -> 14.4   54.8 -> 35.8   5.59 -> 5.06
>   wakeup p99 (us)        33.5 -> 25.7    119 -> 86.2   7.10 -> 6.46
> 
> The p99 change on rpi5 is within the noise.

Does this test cover cross-CPU wakeups? With this change the resched IPI
is sent while the target rq is still locked, so the target CPU may end
up spinning on the rq lock until the enqueue is done.

It shouldn't be a problem, since SCX_ENQ_PREEMPT already does something
similar, calling resched_curr() with the rq lock held, but it'd be nice
to have some numbers for this, e.g., perf bench sched pipe with the two
tasks pinned to different CPUs, plus a CPU hog on each CPU, or something
similar.

> 
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> ---
> The arm64 host is a ThunderX2 and the x86 VM is nested.
> 
> In scx_bpfland, scx_lavd, scx_cosmos and scx_eevdf, 98 to 100% of the
> wakeup kicks target the locked rq.
> 
> This patch was written with the help of an AI coding assistant. I have
> reviewed the patch and verified the tests run by the tool.
> 
>  kernel/sched/ext/ext.c | 55 +++++++++++++++++++++++++++++-------------
>  1 file changed, 38 insertions(+), 17 deletions(-)
> 
> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index d690cca8dec8..0c148e49b833 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -9803,13 +9803,13 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
>  {
>  	struct rq *rq = cpu_rq(cpu);
>  	struct scx_rq *this_scx = &this_rq->scx;
> -	struct rq_flags rf;
>  	const struct sched_class *cur_class;
>  	bool should_wait = false;
>  	bool kickable;
>  	bool preempt, preempt_lazy, wait, immediate;
>  
> -	rq_lock_irqsave(rq, &rf);
> +	lockdep_assert_rq_held(rq);
> +
>  	cur_class = rq->donor->sched_class;
>  	preempt = cpumask_test_cpu(cpu, pcpu->cpus_to_preempt);
>  	preempt_lazy = cpumask_test_cpu(cpu, pcpu->cpus_to_preempt_lazy);
> @@ -9850,7 +9850,8 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
>  		}
>  
>  		if (wait) {
> -			if (cur_class == &ext_sched_class) {
> +			/* a direct kick can't wait and has no @ksyncs */
> +			if (cur_class == &ext_sched_class && ksyncs) {
>  				cpumask_set_cpu(cpu, this_scx->cpus_to_sync);
>  				ksyncs[cpu] = rq->scx.kick_sync;
>  				should_wait = true;
> @@ -9871,9 +9872,6 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
>  		cpumask_clear_cpu(cpu, pcpu->cpus_to_wait);
>  	}
>  
> -	scx_rq_lock_drop(rq);
> -	rq_unlock_irqrestore(rq, &rf);
> -
>  	return should_wait;
>  }
>  
> @@ -9881,9 +9879,8 @@ static void kick_one_cpu_if_idle(s32 cpu, struct scx_sched_pcpu *pcpu,
>  				 struct rq *this_rq)
>  {
>  	struct rq *rq = cpu_rq(cpu);
> -	unsigned long flags;
>  
> -	raw_spin_rq_lock_irqsave(rq, flags);
> +	lockdep_assert_rq_held(rq);
>  
>  	/* idle kicks need baseline access too, see kick_one_cpu() */
>  	if (!can_skip_idle_kick(rq) &&
> @@ -9893,9 +9890,6 @@ static void kick_one_cpu_if_idle(s32 cpu, struct scx_sched_pcpu *pcpu,
>  		else
>  			__scx_add_event(pcpu->sch, SCX_EV_SUB_KICK_DENIED, 1);
>  	}
> -
> -	scx_rq_lock_drop(rq);
> -	raw_spin_rq_unlock_irqrestore(rq, flags);
>  }
>  
>  static void kick_cpus_irq_workfn(struct irq_work *irq_work)
> @@ -9923,14 +9917,18 @@ static void kick_cpus_irq_workfn(struct irq_work *irq_work)
>  		list_del_init(&pcpu->to_kick_node);
>  
>  		for_each_cpu_or(cpu, pcpu->cpus_to_kick, pcpu->cpus_to_preempt_lazy) {
> +			guard(rq_lock)(cpu_rq(cpu));
>  			should_wait |= kick_one_cpu(cpu, pcpu, this_rq, ksyncs);
>  			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick);
>  			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick_if_idle);
> +			scx_rq_lock_drop(cpu_rq(cpu));
>  		}
>  
>  		for_each_cpu(cpu, pcpu->cpus_to_kick_if_idle) {
> +			guard(raw_spin_rq_lock_irqsave)(cpu_rq(cpu));
>  			kick_one_cpu_if_idle(cpu, pcpu, this_rq);
>  			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick_if_idle);
> +			scx_rq_lock_drop(cpu_rq(cpu));
>  		}
>  	}
>  
> @@ -9947,6 +9945,18 @@ static void kick_cpus_irq_workfn(struct irq_work *irq_work)
>  	}
>  }
>  
> +/*
> + * A wakeup can kick the rq it holds without an irq_work. The CPU can't act on
> + * the kick before the enqueue is done and the rq is unlocked. If the CPU is in
> + * dispatch, the kick would be lost as need_resched is cleared after the pick.
> + */
> +static bool can_kick_locked_rq(struct rq *rq, u64 flags)
> +{
> +	return rq == scx_locked_rq() && !(flags & SCX_KICK_WAIT) &&
> +	       (rq->scx.flags & SCX_RQ_IN_WAKEUP) &&
> +	       !(rq->scx.flags & SCX_RQ_IN_DISPATCH);
> +}
> +
>  /**
>   * print_scx_info - print out sched_ext scheduler state
>   * @log_lvl: the log level to use when printing
> @@ -11008,9 +11018,10 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
>  		goto out;
>  
>  	/*
> -	 * Actual kicking is bounced to kick_cpus_irq_workfn() to avoid nesting
> -	 * rq locks. We can probably be smarter and avoid bouncing if called
> -	 * from ops which don't hold a rq lock.
> +	 * Unless a wakeup kicks the rq it holds, actual kicking is bounced to
> +	 * kick_cpus_irq_workfn() to avoid nesting rq locks. We can probably be
> +	 * smarter and avoid bouncing if called from ops which don't hold a rq
> +	 * lock.
>  	 *
>  	 * The kick masks are owned by @sch->pcpu, so that a preempt kick can be
>  	 * attributed to @sch.
> @@ -11046,8 +11057,18 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
>  			cpumask_set_cpu(cpu, pcpu->cpus_to_kick);
>  	}
>  
> -	if (list_empty(&pcpu->to_kick_node))
> +	if (list_empty(&pcpu->to_kick_node)) {
> +		if (can_kick_locked_rq(cpu_rq(cpu), flags)) {
> +			if (flags & SCX_KICK_IDLE)
> +				kick_one_cpu_if_idle(cpu, pcpu, this_rq);
> +			else
> +				kick_one_cpu(cpu, pcpu, this_rq, NULL);
> +			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick);
> +			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick_if_idle);
> +			goto out;
> +		}

About the Sashiko's report, instead of going through the masks in the
direct case, how about passing the kick flags to a common helper that
expects the target rq to be locked? Then scx_kick_cpu() can do something
like this, before touching the masks (untested):

        if (can_kick_locked_rq(cpu_rq(cpu), flags)) {
                kick_locked_rq(sch, cpu_rq(cpu), flags);
                goto out;
        }

And kick_cpus_irq_workfn() can read and clear the mask bits, convert
them to flags and call the same helper.

This should fix the re-entrancy issue in both paths and keep the
SCX_KICK_WAIT / ksyncs logic only in the irq_work path. Moreover, we
don't need the list_empty() check for the direct kick anymore and we can
avoid the raw_spin_rq_trylock() with SCX_KICK_IDLE, which always fails
when we're already holding the rq lock.

Note that a plain kick and a SCX_KICK_PREEMPT_LAZY can be accumulated in
the masks for the same CPU, in this case the conversion should give
SCX_KICK_PREEMPT, to preserve the current behavior (clear the slice and
reschedule immediately).

Since the irq_work part is a pre-existing issue, this could be addressed
in a separate patch.

For this patch, feel free to add my:

Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks,
-Andrea
