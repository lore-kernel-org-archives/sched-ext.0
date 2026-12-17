Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797526464;
	b=IiI3VWXP7Od8ab0ur/6bCJ6XwZMWmfjY0F9XWjbHdVErffFAArEN8UJ4tP2+S2qojek/
	 j4GRAA/F+hQEqns+Nh7hqvv5xCd88vtVMmX/z9AVoT+miqagwqZCGM5dU94hM87QXLl3c
	 u1c/LZCVUwwGZ5QhYJdrbcbCwRbVJuOQWHdF7UZxSvyJDiL2+7EXF/syXju1Adookckii
	 2gOzxXdMgFPb69/wbL/HXgqyKk5g1wDN9v9L2ch0ELOBtzDcSWUUTQ7udGuzwxsc0D76U
	 uuOhiz0mMutte/REmi1JYzrLn87myAiBoBq5X6N68NJ6m390Z/fewy+Y6aXaTqVScNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526464;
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
	bh=B7qWIyehpUtapdEbTW3GstI0f1XA2RJNH4PwVESJCIw=;
	b=coCNn06ys7dnx1wDSSe32CPGILrMp8jpwEj/RfUT4++vwK+DbLHeXXrztFDJPRr9VMF+
	 2Wgf21FfMEuiipPc44GcPO7IXBNcunmjUToQ/aoi+A4/0wfVXrXIVOS6uBB/YX8IHYHrW
	 nyDdOYcWQoeP3Y8yzHtD/GDtDma/PNv6gkfWRf7qsmcMazb1GUmNL+36rAzntpvfc95sS
	 0W2ZXk+h7hQP7myCJEz250/UMkDnYEvJBTxMhEr/l5BRD7SZjK3XEIPdWv3EyuuyHH50+
	 Ai9AM1P5NOYCtL6NGHUgX4Dx4mOJvZDApZb/TX2FKbgOP97OklrV7uN+8pj3lV/pDxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RZUi1LBi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.54
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010054.outbound.protection.outlook.com [52.101.201.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CA2606A680
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CA2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RZUi1LBi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TwfPxChH2R40NTuEdrEh/NWnTQRp/4W+jav4Ej8F5bh8UEhbJ+bqLSLcodew1vCVH2oYG6NLH9O1N9P1yd8xB9JOsBmx5z+llAvodF0D15HDaaGfGg+3miuucKFjmGKEa61la5msirVuVnyF0iZtNR7irsVxzLDjfuOtjEeBEo1R2HbMvOUmyURuP8V+i5q3iQl6Rx9E+xfghZ5NQmMK9c3/Ne20HwNIeUF3X9AGlKontofVMHWyPTNxC20riRrrp4xGlYBeLXSYfTh/dlwAIojnItqw35ByFa3Vdlu+qd56838jUiliLUy2LkeuSPYQJXONQaCWmqjflNdrbhymtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B7qWIyehpUtapdEbTW3GstI0f1XA2RJNH4PwVESJCIw=;
 b=tMxU2yuer7TVNl7r+xi4txt0REnwvGcJOSnistEEjH0RBDbjA/MH11Qw4O9IzK0tpraE0tmJAd3ZOEBC2HPqtJ1gxxLfKYytycMX8gwpTgGdcFwvpItbEva1WbOjwr/1TcdQpXCT3MSAC/u3+WeEqIKSmJk8R7qVJpzhKIyb8vyDy0XDXGJbbfImWRtKc7LEIy2Z5zexBt8o8jav6w0Ejdbg6f05ZRKfFuj5U9LGCaiz2ZZJjLbiLl66ZIpOwXKEWi5AsePW0RCmm/VDGqRbGlwjTatVeBlArkxs9RuXWC5nZVbgPpDIQtrJkHeA5wKXPPX68ySwWqtg2KxSMY/Zlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B7qWIyehpUtapdEbTW3GstI0f1XA2RJNH4PwVESJCIw=;
 b=RZUi1LBicUduFRyxyrNqgjC073qCysJmm4esuQL90ImeH/OHh4z97toE/of7xVv+trpw/Xp3lMkhPMjbw43m9atMuiSJdHD+WEI8zzwymcwFs7JAPuTECmJlZw7XY7yoFpTOa9pyijzJpfivhqnYuX9uyx6lfXie1T3nRZ6b8yGR5VS0wEr2ztOMO311yZbLdeGK4IbG2YMDfBT9utgKaVRs2OBtGB41KMomYqD8tLbf4CZAQDCap0fj90tMC4h2vLdIR5LP66UjSFZB29OJ1chzS+Cs1RhbJVq/6j9GUCek0bQ1la1nIcw4EvQ0yLNCJsvzvYUPl4g8kTMPEjmsHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by IA0PR12MB8085.namprd12.prod.outlook.com (2603:10b6:208:400::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 16:54:17 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 16:54:16 +0000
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
Subject: [PATCH 3/4] sched: Remove sched_proxy_block_task()
Date: Thu, 17 Dec 2026 17:52:36 +0100
Message-ID: <20261217165341.2976299-4-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165341.2976299-1-arighi@nvidia.com>
References: <20261217165341.2976299-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR04CA0077.namprd04.prod.outlook.com
 (2603:10b6:303:6b::22) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|IA0PR12MB8085:EE_
X-MS-Office365-Filtering-Correlation-Id: bd0c357b-253a-48c8-5222-08df5c5e62ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|11063799006|56012099006|22082099003|18002099003|261026121527099003|261021121427099003|261102123227099003|261026140227099003|261022075727099003|261021123027099003|261009223027099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iAfpvJPLRGHrHk5BWrxKs3qd/lAhCb4+nsOmvmKt5pqnBRihR9BBqqRg+VD8gEcnpvs3r9msbbUeVxeCMOBPf0nokapPKIV6ltKiCiXxeN1JoQGg3yJtwUIAUcv6gmHN0kwOD9gGb/Rj3DW6llki8fAnfqp+2WMcDs0CdRbSlMpD9+KglCrNkimN8RQnmW8iZoTrsX973gMeiJn4HchDyOEdjGM06rtucQsL2mSyC4PH3VzbMWbK0PsDEq2E4YmwM87QZiaRPewVUKEh38DNK20Jmt21HHplMYpdBuOqnfcVAnpj9zGP8dLWsnSFvsf6CijB91aMk5+Y275ZQUmTTBUXEW547/c3DApH86OouAxomDLMbhj2ftIPj4TO8CfoR5VFkPYCPrZPREiyJEUtvgs3BbjlaSm6SThAS81w8DhJRyndDrDXlyvDPS4WLChvA5VVtrEuqsjPHXzwF+xZLECNqL32sWihXRELa6U9gjGc4Xo/Ie4l5X2Br+pnNg3yi+vfHxHc8RaBAEds/g/fQj4P0L5Sq1I2B/0IjySr7C9ohjhx1Wu3t8xQ3T0FhY2giP1k0FlqhdPFksy/U6pQbUF+qDCYjWzhIorj4qo4fc2IHnisfsI5yfiVGvZ1PFrtn1T71gBKovyM2IU1DTf/TBscJa2dq68IKYXwXuk5Cmc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021123027099003)(261009223027099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/D7DNigx4m2GpDxl1GpsDotiSA3ntQX3rmJ1/4A4E6cw5vJqvJHSkCRuSn6P?=
 =?us-ascii?Q?4/lluD4a4kOql86EMqm/UTfOESD6VRgCjQxwtZkVpAdd3FZKHfixqinwPzDf?=
 =?us-ascii?Q?2DOxWJt/rw57ueSClSttCyJqvE3ShonzFNLCmYQScna0hoZGRRL22aho0eti?=
 =?us-ascii?Q?O3er3ctP/Q9vRgiHw2HtPJlM4jSxVQc67kavaS2sDgxoviBXMo/4cU2E+AxT?=
 =?us-ascii?Q?Z0gCIbBzvASv0wmD5WXZZi1O4nZ2+6Wof2MNQpmp0okQme/dQ11j0lLEnY5t?=
 =?us-ascii?Q?5j8xyrH2Pip3iNBpdmnBPqmTX+x4wE8l94dhcCkjjss2BM6RJYMpaT+s9Cva?=
 =?us-ascii?Q?q8Ch9QrRN1MDtx99pTqx70pWnK1r4Y83AUI021Mg0AQYg4KCzL3YAYlbfP0g?=
 =?us-ascii?Q?0lQlTT8NiL4kdxrZXZCM8oehve3o62SFGbjvRh7CT22OrCyBqlzPVM06X2VC?=
 =?us-ascii?Q?x5TEuqhJwqbcxJ+1wvkCe8DSX9pv9SMzbZzNzend9UESRrx105Bz2sfL6Fac?=
 =?us-ascii?Q?ZJ9SioonZ2faPpD8/V5PpKQ7DSva3m81z+LHbuzIMe7y2XnmDf2rfYF3HZPR?=
 =?us-ascii?Q?pTAlJ9VBsdKtzNzOaFihIY9TzXfYsVt0YW/fpa/H7KDpQBQp977PnYttI6Pa?=
 =?us-ascii?Q?VOHq+atVj3KaIfwmOPV9xKPu+bJPB4scKjh3FskXNUd4qGCOfTTqbaBjRlGc?=
 =?us-ascii?Q?hRKSBomxYdkmCqrsUPtl5EVX/Kd3RvfxtId2kykOuZaVJKH+5yVic7h0X8E9?=
 =?us-ascii?Q?B5Ls1tZD99DgzCBIqkUvH6CBf9FZFZ5NdcIMk7NCIbS0zeq7x7T84JaxGcyJ?=
 =?us-ascii?Q?aHGcS6C9GHI3431gqYolm4I8RpIaGxPlY8aJcIwAT2trVIf8j+QTJ9thg24n?=
 =?us-ascii?Q?SE1k546nuwxg3/DAGtFASC6YP8FIg3GschFRKnkhajjqJ5mgh4GhcLmz8QIx?=
 =?us-ascii?Q?W2nBFZtAFNLEtXLWgH7pja1U+vX1mZAzTPLWvM28/I6sHfln1WQlI+aTNkpB?=
 =?us-ascii?Q?S0gL3++Vi+0bjczCwRCWGDYas/YJOZgErHmi1gkrSf2pfsIiwbL6Hr5liXwn?=
 =?us-ascii?Q?JC//aFVjzDVBP4zC3Ul8DiY9rlq70ycv//caXHKVjZGdWfAapqV12qrFWm4a?=
 =?us-ascii?Q?FuoFCL0w9/FXutzcDSN85rjQfKf8JUqjDJpFTOH03CNT+L2AnCHF7yaMR1bX?=
 =?us-ascii?Q?DyRYxk/8TKu52n6rThpaFCcv0DZ4jNQBSDYM4f/ipFZwscdjxqE8v6uF7a9z?=
 =?us-ascii?Q?SdUa3uruzwK/86JA6HdrfXLZHa2AdRghw9Qw9YOnsK1qPC9DITdDc7MgUt73?=
 =?us-ascii?Q?fw929ExJmRxzXH2g3Rt4yazwMkG6S8bzGPbuacCHXAH4HAF7lPo6tWXeZ7Fk?=
 =?us-ascii?Q?0+LiiNGIv9ZyMzkwZcUqh8O2AQ071L8RTf1i/bv22qQVv2xNHDuh850IEpon?=
 =?us-ascii?Q?QruE74w2f8GIm1WsM4aUAccbYAlxyJbwkowrMT7xgph37pm9EgS4UAsPvJ6p?=
 =?us-ascii?Q?EG/XY7dStzuugDs3sVS7E1yGuLXc7QqQ03ozv8+33bEe6fgXddKx91uPLXKj?=
 =?us-ascii?Q?Bvug0d6J1oR0qlejP+3wubPI2o86eKpbmyWwDaDmAIrWPpwcg3oUaKy2ibQZ?=
 =?us-ascii?Q?KijrWGCx+K99XOSOkVTGSC6cOpL1FAG1BtqBPqw0RR2kZpiaaP7yk5NjG3zJ?=
 =?us-ascii?Q?f/tUjY+0ak6R0rjmy3bAqlsTUhlZoq9U9T3hJ2i3uYlcGUTnU2LZdKlLD/1g?=
 =?us-ascii?Q?ddlyF0soOQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd0c357b-253a-48c8-5222-08df5c5e62ff
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:54:16.8635
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GQQaf7/3jF9GYLIDWQ3fKQuHSuqMMteq48zSewTeTN66gLrrZ7VfFKEbwx7LkJQhWaRDiXR1SlI/DfHxksg1uQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8085

sched_ext was the only user. Class entry now relies on switching_to()
refusing retained donors, and since the root scheduler decides donor
admission for the whole hierarchy, moving a task between sched_ext
schedulers no longer needs to block it.

Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 kernel/sched/core.c  | 28 ----------------------------
 kernel/sched/sched.h |  6 ------
 2 files changed, 34 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index b84fda75c86a9..3e602c7fbad46 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6990,34 +6990,6 @@ static void proxy_deactivate(struct rq *rq, struct task_struct *donor)
 	block_task(rq, donor, state);
 }
 
-/*
- * Remove a retained proxy donor before changing its scheduler ownership.
- * The caller holds p->pi_lock, so p cannot wake and migrate if block_task()
- * drops it from the runqueue. If DELAY_DEQUEUE keeps a blocked fair task
- * queued, switching_from_fair() completes the dequeue in the immediately
- * following sched_change_begin().
- */
-void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
-{
-	unsigned long state = READ_ONCE(p->__state);
-
-	lockdep_assert_held(&p->pi_lock);
-	lockdep_assert_rq_held(rq);
-
-	if (!p->is_blocked || !task_on_rq_queued(p))
-		return;
-	if (WARN_ON_ONCE(state == TASK_RUNNING))
-		return;
-
-	if (task_current_donor(rq, p))
-		proxy_reset_donor(rq);
-
-	if (!p->se.sched_delayed)
-		block_task(rq, p, state);
-
-	WARN_ON_ONCE(task_on_rq_queued(p) && !p->se.sched_delayed);
-}
-
 static inline void proxy_release_rq_lock(struct rq *rq, struct rq_flags *rf)
 	__releases(__rq_lockp(rq))
 {
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 1947d90b492c3..d7a3251f62641 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2595,12 +2595,6 @@ static inline bool task_is_blocked(struct task_struct *p)
 	return !!p->blocked_on;
 }
 
-#ifdef CONFIG_SCHED_PROXY_EXEC
-void sched_proxy_block_task(struct rq *rq, struct task_struct *p);
-#else
-static inline void sched_proxy_block_task(struct rq *rq, struct task_struct *p) {}
-#endif
-
 static inline int task_on_cpu(struct rq *rq, struct task_struct *p)
 {
 	return p->on_cpu;
-- 
2.56.1

