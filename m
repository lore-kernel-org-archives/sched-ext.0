Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797526442;
	b=TYcqfU6hfWOJfqhjK+c2/r7Ywv8y8h2pO6kJX2peNpVPHLuC20y9M2mYeKditEeWcCrO
	 LlKojmoRILkdgH6DUeAnJZS1WUAp2UdFw7kN8SAiIfpYMZ77W+S9BkvprleyZPrvASNXK
	 bvoNgXWjZXv/dUWkP3yxOZ8nAjF7eItnUoKdY0GFhUiTkxTLJZOpS9wpfUhURoBV2Vnta
	 EbvvgBg4uGDkqT/DoJscSKeYUzeOR+T4jQvlRmCjE1QCvaJRL1lu3Y3t6U/tJ2WHt5pDm
	 UVho08xTunAd2cXb3XNctC0zpeSSRZYsYVNYQWDdRbIWwng3FnRFOUlEPKI7A3fP3BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526442;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=2a809+MEKsN6zWuG+HDrFK5EUIgMe8BsgntE2yU0U3E=;
	b=q4xEkCImOzwjB2vi6K8q3eXj5QhHUrmjbRI71Au3FzZREhfrhSCuHFgT1as7trCNXzQg
	 MAMlb7Uy1tREBxi5jAPkrSkfIGptSLlwJ8c2qLt+C0gNzS9Uhr4fVae3Z/K40ku1Sv6PK
	 XIjEX8T75H/dS77oq2YVlHIc53n9OgHoTHwD2dmFW3E9W6LxBk7jUgh8Fvppfd7C88NKn
	 kGrB2Hvm/syLBx07EvdQOsu1oChFyK7Di67T+qhP/WQCEUYEP2hMlj59VZCuzyFOzMR9f
	 eL3XI7k057peO7SUNH+NV8OwQIAQlYf5KU3vGzjcABCq06rzDXCxXE31m5wpzdX3P3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lItqSNkC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A239E606A32E
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A239E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lItqSNkC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VwBCYe1r//5Q3v7U6FTbcNTWxt3r2Cuy/p/PZ9fik7i8mNddcaLfwXMKvDNY0FIM5EYTzMf1suNVN+xRAfM6ioQqtdah+pasucLWlx5pc1gf0DJn9OdyYFIzWBWNQfChA+8bj29EdNXybEwQD7RRpbIBvQl0nPP9bFi1cArTiKwm8jFbQW8MTH4JQMBkFihixvnqFxZpwU6IeDAapmfzih+aloUgpw4M0UsaPJvYhungdHpNh4m98vN+3+B3JggBaepU2flrYnwTh7yu738rm4lYYKn45ukGzgFnXOqUusP7SX8ezqM+x6kvUEXlGkm5NH2ahCiPyGuHwSqegPV4MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2a809+MEKsN6zWuG+HDrFK5EUIgMe8BsgntE2yU0U3E=;
 b=m53ayEGqdwJI7VATq+X6jj2POHAFvuI64DxJU2Q9xcpAneqy/Y5aVVQZ8lX2v2j8/mSRTU6ROwLZ9775eS7n1OK1XRqMPAmo4URP0iBqe4rE2AHDjlIzFFZHzpOVBGlIL5RwxT3xiIl8eF9RUjQwe24n1biaGisWQVLRJSv3xPOCXF7Rq50HcVYuu19cgNJiUP51EEyTbC+XcyjxU1v53hxL5lYxNRwrQsdvEVUm19kkYbss1vwcy/hkU5C/jPz8g8FUrcdOaufWlzi87oJ5BgY8rZqoAhtZ0oeAZM0XGLWbOKExPYOSaHEOasgpu2xbuUBPXwAX7sFZxwbqBEQmMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2a809+MEKsN6zWuG+HDrFK5EUIgMe8BsgntE2yU0U3E=;
 b=lItqSNkCdZ115WaLG6ki30tCjLZvpLuP2T2fUjodDs1x9MWsb0492ZpDqUx7e12bkxvThqLJ//Al2y8LxKSWwtZRbwuWGnB6cX01GBHBiOQ/1oa2L9B3mRGEA9J9TMTHhUzd2L1Kb2h7I7ba6AO/vB0eWVJUKr1ZwlvR+mIjnyioDaH2E/8tLmMKN020BuVBaScXb/c5O7c8DJ5l3ih5rvNGM76iX3Kr28V1Vv5AGqa5MlFjEmAFiWatpbUmbnoRfz70fVryEI3UfR/S1xAezhdEgPtT/Ifmczf5ITZmHLx3mgzuupBWS5aznMda2xnehfqxerru9nrokY9uQXfm+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by BY5PR12MB4243.namprd12.prod.outlook.com (2603:10b6:a03:20f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 16:53:55 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 16:53:53 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Tejun Heo <tj@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	John Stultz <jstultz@google.com>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Tao Cui <cuitao@kylinos.cn>,
	Peng Huang <penghuang@google.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] sched/proxy: Handle retained donors on scheduling class transitions
Date: Thu, 17 Dec 2026 17:52:33 +0100
Message-ID: <20261217165341.2976299-1-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0029.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::16) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|BY5PR12MB4243:EE_
X-MS-Office365-Filtering-Correlation-Id: a3447955-739e-46d0-e9e3-08df5c5e54ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|261022075727099003|18002099003|261028144727099003|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|6133799003|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	25k/Suz35fQR8gRMtylzhlmqTPqV18kGQFc/2IsO4PqFZCL8gwNp6gBb+M4L5qqbGgaVXJW9xn+lX3j3kq3U7fQO4YHLLZPt7INyJ9DVs/77+q74CFL29V4UYouJCWQWiDgsTOACraj8bUBvcU1VFaJZ+XBGEe4JDYdzIBLvmIjY1y1b89tC9Os/iG1/kZ0wA9nv8htYSOl3eyCNmlm5huzXCFUlwaF5ASF1+s/hYUUQL/2mQugX/H411JPYuaytG+pOpyCaz+tWHkPqQ39qe8E1yU+n5ikuqzcmZj8oglpoYDZM8Ytix2IkE6DOBjL0oT49AhXzES4lnBE1jmmbbzwH3aINSuclzLAoZs4LhEy1/ql/ug0awBWEu++ElHG08hs4DW5XoHJO/3XVccSJ9DCV9aSZ6X3Qt7lW4JGeU0nWxnNBoc9ooJMd/eJMwuMkUp1t61QU8/KfiqEkcXGOLc4f2WH720iOVPark5YrW8yA8e/uQr+xI3i1Zc4jS6bZQmk7bjMofSwcWkFf9OcPxWcouJYS/QsBsOIrXsoSIhOK1NIQMNIHn00H3FdVWbmpr6glnGJFRFAqQWuxZt+JJbChx67YhN0gmZfd33GhzQGO6xTrIMOUks7GPqdS4t8lKq7snWeS5xr9qyehQTOLpWEIH05if+dgKjnkrwwKSJs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(261022075727099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(6133799003)(11063799006)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dEsPbTT4mLcF+r0ehTkbQfC18LeUeo97IywcmXlcfl6I7RFyt5uBoo2hyF4M?=
 =?us-ascii?Q?8yK9Jc3Y+TliOSS6BXqzDbgCj2DB2XUwA7pyuQo6UlNJvaIUXYWx//b9+AXg?=
 =?us-ascii?Q?YajreBrxp9O1b9QnqP5VKNWGQuiqL+u38vrl7vc1/r6VQtUYZQu/elHeBgUN?=
 =?us-ascii?Q?eZM3S6D7P2KYrZm997gMc5yhWZu8nc3+vWnZhovKL1Fe0g0gL5t+z5KEiuXY?=
 =?us-ascii?Q?cSuMcZG9vtJLB8CZ7bpOFn+cIaC4uuYC9r6zxTcjxZGnrQptSwkhEmGwo098?=
 =?us-ascii?Q?GRa25H2169e85Y+8pcCA20usXfOktD+8cG9gNGw88Lr5uKEh6LOrJzVcRKxA?=
 =?us-ascii?Q?bVJ3HhL2oK56EmO7tmvcu9TnY944oJfl0UvPhm0Pn/oOVNR3nYR5IYXlbxko?=
 =?us-ascii?Q?55HotvVjrg86IEdpEcocAFGBKP8wLS0moYij7RXkjrpdC88LVl3SqSWCAUHx?=
 =?us-ascii?Q?bhGsKgY2M1NtRCJnKtDZUvFnlnoEBQOo0UIbwwUijKpehpmi9eOiC5cVdjCd?=
 =?us-ascii?Q?X+8G5Vk+VG1G47oqD5xgKm7ggB9/tBN6pXltmN0egX6TzqH+Fi42NVAMm224?=
 =?us-ascii?Q?aLBlD4rspWI/RKv3R5Uj7bJnj8dbw6JEKyIczQ3FGX9tRaUJfKbJZ95UnUq6?=
 =?us-ascii?Q?M0/igEOTidzKY0DAtwdJ3TGkS1aEZbTaRL4VW1v2LhNca8PkPFCNh9xolQ6C?=
 =?us-ascii?Q?oLqaqb6PE+rZJ9MZqARERNjd9yYNW9sJ9Pn5z0w7AieZgi+bZFcQ896uylts?=
 =?us-ascii?Q?E1J/aa5cqE0TZvKm17yI419i0TwLVr4PtzlvrpKiGdbtX2Jh5CmjNSorKZvg?=
 =?us-ascii?Q?VNQq/O1Ows7IkR6qYV7sPlrvTDkqHfP8hUvbQc+3JWvEvu/mt3rhgYU0uNep?=
 =?us-ascii?Q?A3X2IUKrqWtPHHPJ2Sm/DX2ha5yA/4q9EBCzb2f7DWBL2WysSMgpNaMUFhCR?=
 =?us-ascii?Q?BbBJs4zwCDSDT1R6muBnLUDtHam9waagtchdHPcQnd4vEOj6GeuRpmIceUf1?=
 =?us-ascii?Q?W2bEIJrz6ePLO/vkEvAHRQno9eh5IOj0Ug42w02ouEqz1bkFKXt0aS999GE8?=
 =?us-ascii?Q?c9RgkVdfMxMzOHYvOtcFicPlu1lu2XAchlhuObYaFwZp8kZkwwZQGHiJkzSw?=
 =?us-ascii?Q?J1Snrh53mfbaCPyxI8QI/JMpIgBA+xEQBPvmw8lahi+OCIarxMJfIWh/LFEe?=
 =?us-ascii?Q?qTSqsM6WlnrU0LUPNcFqAtzbaqMwNmCOcb/qBr5oNzvhN5LEontC7tCinuKv?=
 =?us-ascii?Q?knv4XrBA2hoADMfBk+AZ68MVTZhCnSzm/uaVOItxEdsa8cmkNJvdFJO4CnRD?=
 =?us-ascii?Q?V3ZOGTwiQm61Y2P9ytoFfEiJ3fJ4VgF6GVpB5KeAcM8lV4o6SGbuFH9btAm9?=
 =?us-ascii?Q?zHn6UkhVs9rDpAQFCo0YK38XKqvfLGioH5T5NiXdzNzKOlsLOr2hE/2fQvjj?=
 =?us-ascii?Q?UbyB9Bt+rGvg1uRuEQsHcKvJq3mekWdk/DwCVwPZw+XHNbAw405A/v883J6q?=
 =?us-ascii?Q?ht3jh6IDXD3gFqICfTrGw7apbTEsVrmWooSNdApn7gnW0W+sKD37Coc+aAfe?=
 =?us-ascii?Q?7oYu1b4QGGfR6d+GXLF8peiO8wNw4EoECFo5Lp68KDeUrWUTmJf8SHgxtKca?=
 =?us-ascii?Q?U5kTWIW3s9+Ay9JAwAoCGuJ7sKkkOHuWEtlgcfJREcR0Mr5lHdBsBrVc/JxC?=
 =?us-ascii?Q?H3iKFb/ZcYS63e1x4Tl3BsMIN5Os3Y2Wcni+cxpWKAzN8s8PsK1w9rrCp0po?=
 =?us-ascii?Q?yLTCY7kyFw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3447955-739e-46d0-e9e3-08df5c5e54ef
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:53:53.7349
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9K3CZpxMjPpWv5QECjdQSi4aYZCZmOPfoCSB1joLOW7NeLHsyXDvC5PuU+btP98rr4Mkc9i2yT3KQ2zGejhJLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4243

Proxy execution keeps mutex-blocked donors on the runqueue. A BPF
scheduler with SCX_OPS_ENQ_BLOCKED admits donors that block while it
owns them, but sched_ext is not currently designed to pass it donors
retained elsewhere, regardless of SCX_OPS_ENQ_BLOCKED. To enforce this,
explicit hooks at the entry points into sched_ext block a retained donor
before sched_change_begin() records its queued state.

Tao Cui reported [1] that rt_mutex_setprio() has no such hook: an EXT
task that is PI-boosted into RT/DL and blocks on a second mutex while
boosted is retained by RT/DL, and when the boost goes away it is handed
back to sched_ext as a queued blocked donor that the BPF scheduler never
admitted.

The same can happen in __sched_setscheduler(). It calls
scx_prepare_setscheduler() to block a retained donor, but only when the
requested policy is SCHED_EXT. When the BPF scheduler takes over all
tasks (no SCX_OPS_SWITCH_PARTIAL), switching an RT/DL task to
SCHED_NORMAL, e.g., via sched_setscheduler(2) or sysrq-n, also moves it
into EXT without blocking the donor. In both cases, a BPF scheduler
without SCX_OPS_ENQ_BLOCKED receives a queued blocked donor it never
admitted: the donor is enqueued without SCX_ENQ_BLOCKED and, once
picked, proxy execution runs the mutex owner on its behalf, even though
the BPF scheduler opted out of it.

As suggested by Peter [2], instead of adding more hooks, let the
incoming class decide: switching_to() now returns whether the class
accepts a retained proxy donor, and sched_change_end() blocks the task
when it doesn't. This handles every class transition into sched_ext,
including PI deboost, and replaces the existing explicit hooks.

Moreover, moving a task between BPF schedulers (sub-sched enable,
rehome, punt) doesn't change its sched_class, so switching_to() doesn't
run there. Rather than keeping a separate hook for these paths, let the
root scheduler decide donor admission for the whole hierarchy, as
suggested by Peter [3] and Tejun [4]: if the root sets
SCX_OPS_ENQ_BLOCKED, a sub-scheduler must set it too or it fails to
load; if it doesn't, a sub-scheduler's flag only declares that it
supports blocked donors. This makes the remaining scx-specific donor
blocking, and sched_proxy_block_task(), unnecessary.

Behavior change: a BPF scheduler with SCX_OPS_ENQ_BLOCKED now inherits
retained donors on class entry instead of having them blocked. A queued
donor is passed to ops.enqueue() with SCX_ENQ_BLOCKED as soon as the
scheduler isn't bypassing. The current donor, like any running task
entering sched_ext, keeps running without going through ops.enqueue(),
and gets SCX_ENQ_BLOCKED the next time it does.

This also supersedes Peng Huang's series [5], which fixes the same
problem with an scx-specific hook in core.

[1] https://lore.kernel.org/r/20261112144935.583937-3-cui.tao@linux.dev
[2] https://lore.kernel.org/r/20261112160136.GF1922751@noisy.programming.kicks-ass.net
[3] https://lore.kernel.org/r/20261112164149.GE1813469@noisy.programming.kicks-ass.net
[4] https://lore.kernel.org/r/0e09857f3adcb5a83711458cd7d1b6f9@kernel.org
[5] https://lore.kernel.org/r/cover.1797477291.git.penghuang@google.com

Git tree: git://git.kernel.org/pub/scm/linux/kernel/git/arighi/linux.git scx-proxy-donors

Changes in v2:
 - Assert DEQUEUE_SAVE in sched_change_block_task() (Peter).
 - Let the root scheduler alone decide donor admission: a sub-scheduler
   with SCX_OPS_ENQ_BLOCKED now loads under a root without it, and
   scx_allow_proxy_exec() becomes a static key set at root enable
   (Tejun).
 - When sched_change_block_task() hands the donor role back to
   rq->curr, drop the balance callbacks queued by that set_next_task(),
   like proxy_reset_donor() does, but keep the pulls queued earlier by
   switched_from_rt/dl(). rt_mutex_setprio() runs balance callbacks with
   p->pi_lock held, and sched_ext's kick_sync wait would drop the rq
   lock, enable IRQs and spin on other CPUs there. The next pick queues
   them again.
 - Do sched_core_dequeue()'s forced idle reschedule after blocking the
   donor, which the DEQUEUE_SAVE dequeue skipped.
 - Rebase on tip/master.
 - Link to v1: https://lore.kernel.org/r/20261126111649.208476-1-arighi@nvidia.com

Andrea Righi (4):
  sched: Let switching_to() decide whether to keep a retained proxy donor
  sched_ext: Make SCX_OPS_ENQ_BLOCKED a hierarchy-wide setting
  sched: Remove sched_proxy_block_task()
  selftests/sched_ext: Check that blocked donors are never enqueued unadmitted

 kernel/sched/core.c                               | 188 ++++++++++++++------
 kernel/sched/ext/ext.c                            | 106 ++++-------
 kernel/sched/ext/ext.h                            |  10 +-
 kernel/sched/ext/internal.h                       |   5 +-
 kernel/sched/ext/sub.c                            |  12 +-
 kernel/sched/idle.c                               |   2 +-
 kernel/sched/sched.h                              |  16 +-
 kernel/sched/stop_task.c                          |   2 +-
 kernel/sched/syscalls.c                           |   2 -
 tools/sched_ext/scx_qmap.c                        |   2 +-
 .../testing/selftests/sched_ext/enq_blocked.bpf.c |   9 +
 tools/testing/selftests/sched_ext/enq_blocked.c   |  18 +-
 12 files changed, 222 insertions(+), 150 deletions(-)
