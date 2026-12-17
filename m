Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797526461;
	b=hH8Vxza8uyRsS3UTyMSbGYhQ4Ivofx3JoqhORdBQ1ljUTQ96h43Do7g9XvQxVO/oN15R
	 3NDl2LumH0s5zuD9lkMO7QEvWvCKkOY6xu16/WHw9MeeeAREafCbqwJh6mGzv4BpzLPrL
	 hFbvPo6AM0AYNHpH8DaqMhPk1bqrAxSm6UKq5Zqaz5le4XHKzaEUddT3WUQZ5Qp8uspyd
	 8cZeDbfjyaP0dSzNDHQUTzKgxNz2rA40rVYI0kYZbNRrHxFIR41OiQa5UGwBSENRN92Wl
	 RdbuM/RD7CSZR/kU8SysCSxdv3fvZoPAcK3Otd5wIuXQ5asXQKYbjzyiGbsVAzC7bfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526461;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=icWmtDrJMevyzALJ+ebNhS7+eZyyRp/V+QOgg3899Zw=;
	b=geiRrSU5IuONWpEHhy/XJw2Qr3LHoNGHl8HNlRp+KdXUuRMqlqWseT8aueGcTVL9GitR
	 VxATtQ5ILEZYhWz/s+IzjH6Xm9nomjkGJeKQcHI8tG2+0OrqeEZPCp4BD8UTYygRG89Ug
	 t+Um5cdLawnbSo1sJ6RhqsUX16fQSGbr1RL15/aRVHTulnfv6aWJxRj2rvVflz9T9dHuI
	 DNTPOwmXBRrjAfn4s1qQ3JEkGCi7py3YyatnZ00eQIPUst8+EtmsMZELPwKPiv4ytSoWz
	 Qu0Q90GeTTDm7693DXc7hM1Rh3G8D2J5gz25J2d+rsA9jm4bW8Nm0zLqr1TphrL+agg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=POLcxjuT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.61
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010061.outbound.protection.outlook.com [52.101.85.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B328B60A262D
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B328B60A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=POLcxjuT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=edkCt9BErSPoKS6iqeAskBL7UjolZbzdfhmgXe5irWCjTVgdV9sCosG9awdfss5kmglZlxuF7oeDsDHNeX4qX+WNoScbmRDteJE5y9mQcBYNLbJzvsxsBwZF+iPu1a6idSdVOktVCO7Y4x4ahcKvO6k0rnXgHK9GgdtkcDJXlSADEHMuRKO8geooF+iNsQ1wqlNbCcsgUtV/AtYEL8l9tycRYlvnvnI9wmsWSL5Cf2Kcq/CpYPdu5R302X2f/VpH/iBDe5zKfWt/D6TxcIj1lgjM4hyxxzWg9uBI8LtF9qmq5D+uvRRUe0dkYlHGUYoaiczu3aFT6ZLo8lI0trBxkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=icWmtDrJMevyzALJ+ebNhS7+eZyyRp/V+QOgg3899Zw=;
 b=yoPEP1tiQgK4tkM9qeQeZTXYHyodNaVeObP8Uxk5CHU3q5vfKBYKs/+BFXQTCWLzlo6bGKE88XZJUhQB7hpAuppLHQ9HLD8Ez4KDZST3NIYnWNdlvtowid0a4bVIglScV1pvgRPQxokg6Gz/OYeaUjN0vVf0+1Ix7GjS5n3VFcwtYBgN3F7oLAuzy8gRRfXQypIRONOBAC8rivRH1EPUvSnF86dhQnuWO4mt8BVUY7B9Ry+xnBvtgbxPHhXaKiACeVH2r7wqRNWivs57xM+rdo423NCc4m0L3+WdwnJbJi2L4+5/PkqyM7RNP7aw7TEfmlAmQKsxyEN04m6/7nQCnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=icWmtDrJMevyzALJ+ebNhS7+eZyyRp/V+QOgg3899Zw=;
 b=POLcxjuTtn930VVY6wUrNO6HeLVxpvLoXDWKDWR2ynNPjjedfeNlOxm1gIsnrq0Mpi/vDj4n0Y8zm5tbp0t9fU91gO/erEEcJYkgY/ommK8O/F5uoX32efJ3G63Zqo7aohBORO9w6a8S7KGJKEYLYcXL9YE+e7rqqvVPsi2qdNcZrHvAeXbmfzO+keCVWlzfwUcqxJ3aU7INp/KdruEDXXL7HaRzoM327Y0j+rabMGyfOYjIZP06zlxooOpR1yBuuD1CZ58CoJfDFKCwsJZ8pkFgIqY6s5eCllxBPcODFJh0SiAdBgZjDI/TYW1sGOoTN3JJGMcuja6qjsc6tFwGNQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by BY5PR12MB4243.namprd12.prod.outlook.com (2603:10b6:a03:20f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 16:54:11 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 16:54:11 +0000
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
Subject: [PATCH 2/4] sched_ext: Make SCX_OPS_ENQ_BLOCKED a hierarchy-wide setting
Date: Thu, 17 Dec 2026 17:52:35 +0100
Message-ID: <20261217165341.2976299-3-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165341.2976299-1-arighi@nvidia.com>
References: <20261217165341.2976299-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0051.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cc::19) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 483fee25-36b4-45b6-27da-08df5c5e5f90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|261022075727099003|18002099003|22082099003|261028144727099003|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|6133799003|11063799006|261022105027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	R1LUIpmcyRR1hcCsVsFZNAyz8IxH5C7cz6VOD/NnIWL/Vz6CEzQMY8FVLvJbxi4EnSNeH6fbwG9GSa9jY1uPSl70EXrbPdbvkXh1hJFMaY0rNhY9rY4klr6mlr8BIFNu4Qjzk6W3WajLAbn2MbsrCc41wmcNWANeae0rVLBHmnF9rdkcMdKW0uKUaTYordYXUE2rUax1tWea2jq/4zAQIa3adEUIEXYDw9vQA9mUkrj2onNRF/IE+ZvGOnfOGWZ3G86o3JioDIwG3AN+gmSi8jzKDJ+E2vvW6mQrY53GLBE4gEjM3tS1tQ7ePpqNdBTXM9BE2UVuZl67Qxfvf2ZoBAwnRAarc2GHywBdhTiB7cTAmmXM7FCW7HTti2gzNyLTxrL5hisAxrZjTeuOSJtVaWJSjRKSbdFYB45R0Kgc4RaHesySeewOrLpsUQZvPJaM+UIsZs+6jRWNRvX/xU6iYQ3MeVOS4o9zy4ZG216WfzShU815ZEU7Bd37W5BlSPh1tsBD47Dsw1f6S7L3cYWa84qapl89mmsLVbi3xoDcFC8lZxoPGUNPGmkS4T7IObmC9vA3EoSjOaurIXRXQohJUNMoVU/ZAhy/qNGD/j0TgMdljogR/4HkX+ojtbszygKqHISV/cwN8/3FvRZKH4xl3BV4bATgLDb4cuqylAWOnjg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(261022075727099003)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(6133799003)(11063799006)(261022105027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tIAfxW/rpPn9L7LSZ+AfymFa7dXU66dgetGADwOsFK35k9bBY6B42zUgbWQ0?=
 =?us-ascii?Q?f1xQVj/E5cFXiLElFDg5b1+nY9Wbk6muBMZ0JOKdM00SnBUu3us7C4uDd1Ve?=
 =?us-ascii?Q?6XbzI8cSHaDt2/z9+GmGxv8kywcQL6A4kOsYPkzqRN+3EQx4cXn2lqomc+ro?=
 =?us-ascii?Q?u8ka5PPs33463teBNnbLC74VOfQu9vjOc70kUjyE6DEZpjMR94+K55rpz05P?=
 =?us-ascii?Q?Mx7SfwNd84VRLjPRCc6DmNgvhXF9M2l0VusODrwk4t5bGYh0jitU8uMnYpET?=
 =?us-ascii?Q?P4kohKq23i99lIoNMs8TYkTJrmhVK4aI4UbBrvPlpLVwcl8Bg/T9kcOJcRp9?=
 =?us-ascii?Q?4nrOwzZMKydIG4ZzPMa+g4GNPhaePqzWMO6L5k8Q+A7ggEo5iSXaAEy29aPI?=
 =?us-ascii?Q?LFmjDUclgsqJKMgT+xfLlTJQbH+bA06BBKTx1Jpv5SreGWucgmmTvY9XSVMB?=
 =?us-ascii?Q?vTUKlMbok/f2qtGF8W5CP96rK4QZ0czE8oMw9ejXZ4OxQZaWFmqE9HyEYKAd?=
 =?us-ascii?Q?MwpKk3/Qgq8A+J21j8MenWJESXyBDey2Hb2RNdGlyWBSqr6aIWGvigpZY4Xa?=
 =?us-ascii?Q?ogFiIYngXWXcQa2W7kgnp8Y4gOv9hOWkBOhJXPewjYmIfP5fm7jetfrKOVWB?=
 =?us-ascii?Q?qQxuQsUlmivicX7XO3AgmHPWAFDGQSa3gr1HJsfkPsK7muxHkAnkPH1mfm9X?=
 =?us-ascii?Q?MIdZ3gAAJyPCAT3WQjmqQFYgNrZ6NxWEY+NS7kBYOAc/N8OJvclkyqLiI7/9?=
 =?us-ascii?Q?xiiHZj1VIJZLaEyoLR/DZnHMif1RInK7K2lpa3Lkt1zlVm1rtYW9MM0qWr4I?=
 =?us-ascii?Q?vn9yWs2TLBh9W6nhlaaRT4znrqbF5tq+bXPTSgn6Y6R//Dv05BJNQO5Q/ayW?=
 =?us-ascii?Q?ybt4HeaY7hN9AMGOUD/b3Hk+z+0C+o7SVsRrMsOwQ+HrIwJtuYDpacsnyE5a?=
 =?us-ascii?Q?PFz9QrjkzLF6++Ayh1UPEppQuarj1n/E6anhzl7qgFtLruTk8R/hRZlOM9rr?=
 =?us-ascii?Q?+kLgXoyfIw6iXphfUtc8Hv0/O9A2Mcg3xa5mnWwIvvhMenPXXpns2aPLcFeZ?=
 =?us-ascii?Q?DGnVW2P/c816evU28deuGnHkFEuo7i+IKCFDuX/Cs9d5nfgz0rTc3+HCAY9q?=
 =?us-ascii?Q?JAHtp6FMcbB3BguqJIAOm3JNDb1O4XHXflnfudgOcQ3oFmBsn/N+5r4rqdjT?=
 =?us-ascii?Q?FOUIDcFDyMIxBgrY5jIH+qRvnhuqnxS3mRTmRCE0DGi++53UD8X+7bu+P3G2?=
 =?us-ascii?Q?60QjaEEJqLdnWAS+YkyVC/tsEvvrgSzYVN/7J+UpKgWaIILtJsoSndOO8Yq3?=
 =?us-ascii?Q?83qWuUC5dzViGWOQzXWFzD5LEE1iuMZscMYpnOCLQi/4/o6a7DuSFKwiJNCz?=
 =?us-ascii?Q?F9T12WXT6LwaL2GBBZ3kBXf9WroMZl2vvos4yXDLZYHwWRoqOnY2gbtNHdA+?=
 =?us-ascii?Q?ADrKJTLYgdmE7legfZp4d39FzWDrLvIxEFVeGzVbs+GJ+tOkVCAUsmavZyN+?=
 =?us-ascii?Q?9LvPYD4MPZZYun1lyZonZomiHhJtq3UJMoYo8Zatwba0cl2D1hAZt8e1caXI?=
 =?us-ascii?Q?I/WWHM+RtGfrH37Lc9ZIq9fKpXCigr0TH+js7QuXtg8JMgEFa3aA0owmdcDG?=
 =?us-ascii?Q?S7yW0x8Ct8f+q0jRhNOlUw1xkH1p73Tpmnld4jSLAEe2V31ZK+AdEzeYot3H?=
 =?us-ascii?Q?skIL2aGo4iOwZMfzJ/sdIwOjUALC7DX9EJqk4Vhx/KPFsxhHb+24O5j2F3EM?=
 =?us-ascii?Q?DKfwDeCrQg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 483fee25-36b4-45b6-27da-08df5c5e5f90
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:54:11.1924
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 10i7b1mTkm24hS/S2+C8fGBDw0VbuO+Jes/dM/LkpLtET/c6BSOoKaG/4iDTyaOa1DfPJJxiqpQwAdCXWI1jEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4243

Moving a task between BPF schedulers (sub-sched enable, rehome and punt)
doesn't change its sched_class, so switching_to() doesn't run and can't
keep a scheduler that doesn't admit blocked donors from inheriting one.
scx_prepare_task_sched_change() works around this by blocking a retained
donor before every ownership change, even when both schedulers admit
blocked donors.

Instead, let the root scheduler decide donor admission for the whole
hierarchy. If the root sets SCX_OPS_ENQ_BLOCKED, a sub-scheduler must
set it too or it fails to load. If the root doesn't, a sub-scheduler's
SCX_OPS_ENQ_BLOCKED is ignored: on a sub-scheduler, the flag only
declares that it supports blocked donors.
Ownership changes then can't affect donor admission: if the root
doesn't admit blocked donors, no EXT task is a retained donor; if it
does, the incoming scheduler accepts the donor just like on class entry.

Since admission no longer depends on which scheduler owns a task, turn
scx_allow_proxy_exec() into a static key set at root enable, and use it
in place of the per-scheduler SCX_OPS_ENQ_BLOCKED checks.

Drop scx_prepare_task_sched_change() and the DEQUEUE_NOCLOCK it required
from the sub-sched paths. With that, sched_ext never blocks a donor that
it still owns, so scx_block_proxy_donor() and the SCX_RQ_PROXY_BLOCKING
special case in put_prev_task_scx() go away too.

Update the scx_qmap -X help text.

Suggested-by: Peter Zijlstra <peterz@infradead.org>
Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 kernel/sched/ext/ext.c      | 72 ++++++++++++-------------------------
 kernel/sched/ext/ext.h      |  8 +++--
 kernel/sched/ext/internal.h |  5 ++-
 kernel/sched/ext/sub.c      | 12 ++-----
 kernel/sched/sched.h        |  1 -
 tools/sched_ext/scx_qmap.c  |  2 +-
 6 files changed, 36 insertions(+), 64 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 568e02fde4cd8..bd6600c263d2c 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -24,43 +24,6 @@
 
 DEFINE_RAW_SPINLOCK(scx_sched_lock);
 
-/*
- * Block a retained proxy donor, telling put_prev_task_scx() that the donor is
- * about to be dequeued and must not be reenqueued.
- */
-static void scx_block_proxy_donor(struct rq *rq, struct task_struct *p)
-{
-	rq->scx.flags |= SCX_RQ_PROXY_BLOCKING;
-	sched_proxy_block_task(rq, p);
-	rq->scx.flags &= ~SCX_RQ_PROXY_BLOCKING;
-}
-
-bool __scx_allow_proxy_exec(const struct task_struct *p)
-{
-	struct scx_sched *sch;
-
-	if (p->sched_class != &ext_sched_class)
-		return true;
-
-	sch = scx_task_sched(p);
-	return !sch || (sch->ops.flags & SCX_OPS_ENQ_BLOCKED);
-}
-
-/*
- * End retained proxy execution before changing @p's BPF scheduler ownership.
- * Called with @p's pi and rq locks held immediately before
- * sched_change_begin(). The caller must pass DEQUEUE_NOCLOCK so the rq clock
- * is updated only once.
- */
-void scx_prepare_task_sched_change(struct task_struct *p)
-{
-	lockdep_assert_held(&p->pi_lock);
-	lockdep_assert_rq_held(task_rq(p));
-
-	update_rq_clock(task_rq(p));
-	scx_block_proxy_donor(task_rq(p), p);
-}
-
 /*
  * NOTE: sched_ext is in the process of growing multiple scheduler support and
  * scx_root usage is in a transitional state. Naked dereferences are safe if the
@@ -138,6 +101,7 @@ static bool scx_task_switch_enabled;
 static bool scx_switching_all;
 DEFINE_STATIC_KEY_FALSE(__scx_switched_all);
 static DEFINE_STATIC_KEY_FALSE(__scx_tid_to_task_enabled);
+DEFINE_STATIC_KEY_FALSE(__scx_enq_blocked);
 
 /*
  * Gates cgroup ops delivery. Set at the end of the cgroup init phase of root
@@ -2336,7 +2300,7 @@ void scx_do_enqueue_task(struct rq *rq, struct task_struct *p, u64 enq_flags,
 	 * A full wakeup enqueue happens before is_blocked is cleared. Don't
 	 * report it as another blocked-donor admission.
 	 */
-	if ((sch->ops.flags & SCX_OPS_ENQ_BLOCKED) && p->is_blocked &&
+	if (static_branch_unlikely(&__scx_enq_blocked) && p->is_blocked &&
 	    !(enq_flags & SCX_ENQ_WAKEUP)) {
 		enq_flags |= SCX_ENQ_BLOCKED;
 	} else {
@@ -2702,12 +2666,8 @@ static void wakeup_preempt_scx(struct rq *rq, struct task_struct *p, int wake_fl
 	 */
 	if (p->sched_class == &ext_sched_class) {
 		if (sched_proxy_exec() && (wake_flags & WF_TTWU_RQ) &&
-		    p->is_blocked) {
-			struct scx_sched *sch = scx_task_sched(p);
-
-			if (sch && (sch->ops.flags & SCX_OPS_ENQ_BLOCKED))
-				resched_curr(rq);
-		}
+		    p->is_blocked && static_branch_unlikely(&__scx_enq_blocked))
+			resched_curr(rq);
 		return;
 	}
 
@@ -3774,7 +3734,6 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 	struct scx_sched *sch = scx_task_sched(p);
 	bool proxy_put = p->is_blocked && next == rq->idle &&
 			 (rq->scx.flags & SCX_RQ_PROXY_PENDING);
-	bool proxy_block = rq->scx.flags & SCX_RQ_PROXY_BLOCKING;
 	bool rescue_keep = false;
 	bool going_idle = !proxy_put && next &&
 			  sched_class_above(&ext_sched_class, next->sched_class);
@@ -3793,7 +3752,7 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 	if (next != p && (p->scx.flags & SCX_TASK_QUEUED) &&
 	    (p->scx.flags & SCX_TASK_RUN_TRACKED)) {
 		if (SCX_HAS_OP(sch, stopping))
-			SCX_CALL_OP_TASK(sch, stopping, rq, p, !proxy_block);
+			SCX_CALL_OP_TASK(sch, stopping, rq, p, true);
 
 		p->scx.flags &= ~SCX_TASK_RUN_TRACKED;
 	}
@@ -3815,9 +3774,6 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 	}
 
 	if (p->scx.flags & SCX_TASK_QUEUED) {
-		if (proxy_block)
-			goto switch_class;
-
 		set_task_runnable(rq, p);
 
 		/*
@@ -7738,6 +7694,7 @@ static void scx_root_disable(struct scx_sched *sch)
 
 	/* no task is on scx, turn off all the switches and flush in-progress calls */
 	static_branch_disable(&__scx_enabled);
+	static_branch_disable(&__scx_enq_blocked);
 	static_branch_disable(&__scx_is_cid_type);
 	if (sch->ops.flags & SCX_OPS_TID_TO_TASK)
 		static_branch_disable(&__scx_tid_to_task_enabled);
@@ -8688,6 +8645,21 @@ int scx_validate_ops(struct scx_sched *sch, const struct sched_ext_ops *ops)
 		return -EINVAL;
 	}
 
+	/*
+	 * The root scheduler decides proxy donor admission for the whole
+	 * hierarchy, so that moving a task between schedulers never changes
+	 * whether a retained donor is admitted. If the root admits blocked
+	 * donors, every sub-sched must handle them. If it doesn't, no EXT task
+	 * is ever a retained donor and a sub-sched's SCX_OPS_ENQ_BLOCKED has
+	 * no effect.
+	 */
+	if (scx_parent(sch) &&
+	    (sch->ancestors[0]->ops.flags & SCX_OPS_ENQ_BLOCKED) &&
+	    !(ops->flags & SCX_OPS_ENQ_BLOCKED)) {
+		scx_error(sch, "SCX_OPS_ENQ_BLOCKED is required when the root scheduler sets it");
+		return -EINVAL;
+	}
+
 	/*
 	 * SCX_OPS_TID_TO_TASK is enabled by the root scheduler. A sub-sched
 	 * may set it to declare a dependency; reject if the root hasn't
@@ -9062,6 +9034,8 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	 * opening task_should_scx() and switching eligible tasks.
 	 */
 	WARN_ON_ONCE(scx_task_switch_enabled);
+	if (ops->flags & SCX_OPS_ENQ_BLOCKED)
+		static_branch_enable(&__scx_enq_blocked);
 	static_branch_enable(&__scx_enabled);
 	WRITE_ONCE(scx_switching_all, !(ops->flags & SCX_OPS_SWITCH_PARTIAL));
 	/* pairs with smp_load_acquire() in task_should_scx() */
diff --git a/kernel/sched/ext/ext.h b/kernel/sched/ext/ext.h
index f2b98b870f083..fedde385a4d1c 100644
--- a/kernel/sched/ext/ext.h
+++ b/kernel/sched/ext/ext.h
@@ -8,6 +8,9 @@
  */
 #ifdef CONFIG_SCHED_CLASS_EXT
 
+/* The root scheduler admits blocked proxy donors, see %SCX_OPS_ENQ_BLOCKED */
+DECLARE_STATIC_KEY_FALSE(__scx_enq_blocked);
+
 void scx_tick(struct rq *rq);
 void init_scx_entity(struct sched_ext_entity *scx);
 void scx_pre_fork(struct task_struct *p);
@@ -20,7 +23,6 @@ void scx_rq_deactivate(struct rq *rq);
 int scx_check_setscheduler(struct task_struct *p, int policy);
 bool task_should_scx(int policy);
 bool scx_allow_ttwu_queue(const struct task_struct *p);
-bool __scx_allow_proxy_exec(const struct task_struct *p);
 void scx_proxy_donor_start(struct rq *rq);
 void scx_proxy_reenqueue_retry(struct rq *rq, struct task_struct *next);
 void init_sched_ext_class(void);
@@ -28,8 +30,8 @@ void __scx_update_idle(struct rq *rq, bool idle, bool do_notify);
 
 static inline bool scx_allow_proxy_exec(const struct task_struct *p)
 {
-	if (scx_enabled())
-		return __scx_allow_proxy_exec(p);
+	if (scx_enabled() && !static_branch_unlikely(&__scx_enq_blocked))
+		return p->sched_class != &ext_sched_class;
 
 	return true;
 }
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index d819060244b5d..c09d6a3497a3a 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -243,6 +243,10 @@ enum scx_ops_flags {
 	 *
 	 * For blocked donors, this flag takes precedence over
 	 * %SCX_OPS_ENQ_EXITING and %SCX_OPS_ENQ_MIGRATION_DISABLED.
+	 *
+	 * The root scheduler decides for the whole hierarchy. If the root sets
+	 * it, a sub-scheduler must set it too or it fails to load. If the root
+	 * doesn't, a sub-scheduler's setting has no effect on donor admission.
 	 */
 	SCX_OPS_ENQ_BLOCKED		= 1LLU << 10,
 
@@ -2308,7 +2312,6 @@ struct task_struct *scx_task_iter_next_locked(struct scx_task_iter *iter);
 bool scx_set_task_slice(struct task_struct *p, u64 slice);
 void scx_task_slice_ended(struct rq *rq, struct task_struct *p);
 void scx_task_unlink_from_dsq(struct task_struct *p, struct scx_dispatch_q *dsq);
-void scx_prepare_task_sched_change(struct task_struct *p);
 void scx_dispatch_dequeue(struct rq *rq, struct task_struct *p);
 void scx_do_enqueue_task(struct rq *rq, struct task_struct *p, u64 enq_flags,
 			 int sticky_cpu);
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index ac4743e5f6109..df3363ce23dfa 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1659,9 +1659,7 @@ static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 	/* the exit and re-init below overwrite it, read it first */
 	state = scx_get_task_state(p);
 
-	scx_prepare_task_sched_change(p);
-	scoped_guard (sched_change, p,
-		      DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK) {
+	scoped_guard (sched_change, p, DEQUEUE_SAVE | DEQUEUE_MOVE) {
 		scx_disable_and_exit_task(scx_task_sched(p), p);
 		scx_set_task_state(p, SCX_TASK_INIT_BEGIN);
 		scx_set_task_state(p, SCX_TASK_INIT);
@@ -1694,9 +1692,7 @@ static void scx_punt_task(struct scx_sched *to, struct task_struct *p)
 	lockdep_assert_rq_held(task_rq(p));
 	WARN_ON_ONCE(!READ_ONCE(to->bypass_depth));
 
-	scx_prepare_task_sched_change(p);
-	scoped_guard (sched_change, p,
-		      DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK) {
+	scoped_guard (sched_change, p, DEQUEUE_SAVE | DEQUEUE_MOVE) {
 		scx_disable_and_exit_task(scx_task_sched(p), p);
 		scx_set_task_sched(p, to);
 	}
@@ -2492,9 +2488,7 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 		if (!(p->scx.flags & SCX_TASK_SUB_INIT))
 			continue;
 
-		scx_prepare_task_sched_change(p);
-		scoped_guard (sched_change, p,
-			      DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK) {
+		scoped_guard (sched_change, p, DEQUEUE_SAVE | DEQUEUE_MOVE) {
 			/*
 			 * $p must be either READY or ENABLED. If ENABLED,
 			 * __scx_disabled_and_exit_task() first disables and
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index dd12aa7b1b889..1947d90b492c3 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -823,7 +823,6 @@ enum scx_rq_flags {
 	SCX_RQ_PROXY_RETRY	= 1 << 9, /* proxy-rejected tasks need retry */
 	SCX_RQ_PROXY_TICK	= 1 << 10, /* proxy execution requires the tick */
 	SCX_RQ_PROXY_PENDING	= 1 << 11, /* blocked donor awaits proxy resolution */
-	SCX_RQ_PROXY_BLOCKING	= 1 << 12, /* donor is being removed for sched change */
 
 	SCX_RQ_IN_WAKEUP	= 1 << 16,
 	SCX_RQ_IN_DISPATCH	= 1 << 17,
diff --git a/tools/sched_ext/scx_qmap.c b/tools/sched_ext/scx_qmap.c
index 17cf584a2a3dc..65f9657ed1ce2 100644
--- a/tools/sched_ext/scx_qmap.c
+++ b/tools/sched_ext/scx_qmap.c
@@ -65,7 +65,7 @@ const char help_fmt[] =
 "  -S            Suppress qmap-specific debug dump\n"
 "  -p            Switch only tasks on SCHED_EXT policy instead of all\n"
 "  -I            Turn on SCX_OPS_ALWAYS_ENQ_IMMED\n"
-"  -X            Turn on SCX_OPS_ENQ_BLOCKED\n"
+"  -X            Turn on SCX_OPS_ENQ_BLOCKED, required for sub-schedulers if the root sets it\n"
 "  -F COUNT      IMMED stress: force every COUNT'th enqueue to a busy local DSQ (use with -I)\n"
 "  -C MODE       cid-override test (shuffle|bad-dup|bad-range|bad-mono)\n"
 "  -i SEC        Stats interval, seconds (default 5)\n"
-- 
2.56.1

