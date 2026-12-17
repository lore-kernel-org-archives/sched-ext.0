Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797526449;
	b=G57Wyz/3MdW/iPS4TvMFL/TLgTR6V/s42xK6d7mErf4FGL0aYNguoulW9ZeKlEsZ7n6m
	 p9X/s45nQp2SSpkzweCNv5jl5AvGFBAnSbaAq3gVx9+o9JHAlETk++A3z5NQ+gWh1LwF3
	 jX2DzP7wDlr4uTlC221nkj7ZbIQqXjfIbFh5OM/S/GeCAp+Wp+7Vq3PknJN/2oHWQAbqG
	 2q8zAQDMd5OImKvJENAbhd47Vou4xkkNSXEQr4R+AY/Jyx7tn3CtPhmVhykmvDYM9HiNf
	 znx25E4ccRGTjRGHeiDj/Spo5rOtCh17fnshVw/u0eNXrG3Zf8zs6fKTvwGPs57Wrwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526449;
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
	bh=QCQf3igKxi16cAknB3OIGe6kglojCjBVtORULn2zPO4=;
	b=wi7WY6TzpgIn9NWs3HsWzw8Xf/n0DQNZyI5L5dkyHaeIyTzPwi7487eAij+4Yz+VFy7h
	 fT1AIcInDywwIoZG+VcAhlapJ6tWSLkADCR4G0mbFUt1Qxyd8umpudidDVVbTkA1eLDrK
	 i0xsYAZMHlZJIvpVsye8FOi7xPZv3LcjajYaH4tzaToFtQs2wwHcvr9/UQyNfcteLm+Ju
	 baEeJiCevqsVDl+qdMEg9o7lVPpRJ87L6FUBd2JjoCtA/xqZA0jc2LW6Y/XUiyEQqYksP
	 zM9nH/EB4JQLRwefDr/FBxfmEUD2xNNjkgmAbtIAj30rIwUpr882sA/6If4MgJJPwxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KZ8LPNpQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.26
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011026.outbound.protection.outlook.com [40.107.208.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FDC606A32C
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FDC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KZ8LPNpQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gZLwPVFtuUtJSmcYNL1j6Yfcn9iYO94yddf1ZEGtVXlYjmP2wEhSYCgf1mvD5OjN5riAb+Z/d4fcG47YexRGicqZ0glAw1NcVQ7WSZHs60sVo43GCVNG42yChEWBJvzSXMV7Ab+X2EhRAUZ3Wixy+EUM3n/iR11GZDKexmnc21FXKlZ/OaPbIwY+37FVcR9wb0jhjI3D5RiYsdXcD9T5enFBElDOYxAel7Zq+rhNWe3/UXeTxj3AofOK7cYmrvv5VeLd6CBuUFzV7iBzbke3HE+gncSy3B5BHXWkj+fu0rAM1xOIKvubTp35nOvSvy/dJ1CZ55E4/wWUsUTtNE1jrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QCQf3igKxi16cAknB3OIGe6kglojCjBVtORULn2zPO4=;
 b=l3xrFpyHH08bYYQr6vdxRicQvQdoIW2fGoEYRSQbYEA1f139jJfTgQSFPFbHgRdGYIuVUne2FR8IFinH1VXpp9zHxvyUfzCP+zwXkcZrkGsUwFHu9vc7ohO2K6sA5yu7BLqlskd7ABPIpDJJof3sOr4ctfNQ5nRbAeWU/Gql31MEoYCNDNZUgL0NT8iJNfdIwJIExERBry6gkFVEeoj5MGig1GU7yLIa/2VE+K7a0Yp2JJvWAHofw7PkLJTa39YWab47ZcQsCD3dZ7zNWxRaAoeaVquMksbS1u+Xp3ydskKpZgf2Bs8f9NCzls6+dMMrunK10NnPYPMDgJidxMU8DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QCQf3igKxi16cAknB3OIGe6kglojCjBVtORULn2zPO4=;
 b=KZ8LPNpQyV03ntg40vaHqtv2BkD1MQyit+XyZbsVVKMDrHchQTCEk4bUrfrIljKTLBNb4dUTcgxEsiNvvICj+6w5q876BF1gav26NkOpG//dFggUDKd/BJRloVo69zTA5KXYRR1n9i2zggXeKMhZnydV35BWEg9FtS4UWE+o00xzDgmuWGgzCIqW/Rd3z6CpelLQbcUopmfkVr9doGXFrv0FcijsjGlrRJFE/my5DCOBfyAdNDP2XKB05uWNgq1eS/Do2aiTabjPf1rUIp8wj0kh2HbK6iK7atN3stALYrk6G9j8m/XbCfYl/i0IY4NlMmTTwztpP9OYpSoI+yBRfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by BY5PR12MB4243.namprd12.prod.outlook.com (2603:10b6:a03:20f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 16:54:04 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 16:54:02 +0000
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
Subject: [PATCH 1/4] sched: Let switching_to() decide whether to keep a retained proxy donor
Date: Thu, 17 Dec 2026 17:52:34 +0100
Message-ID: <20261217165341.2976299-2-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165341.2976299-1-arighi@nvidia.com>
References: <20261217165341.2976299-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0253.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::7) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f8160340-dada-46f1-d841-08df5c5e5a7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|261022075727099003|18002099003|22082099003|261028144727099003|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|6133799003|5023799004|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	oe/DziInm5ulJiO/7OqykUbrdik6KHoEz0x9gUPwgTkLoZ65pLZ0VmLaADF/xqcPTnnFRd8U0xMg9k+sPjHhag/+uioYA2quHkzeLxDoZVpCVAq/TnETDTpmqCUgDp9CU1UTu+0Iqj9Oi/ri0pWJl/RFSKPUdU3ay7VtnmkIEBofhmDlu7SGaTr3MaJCqOQUTXSuHjyPMG7FFrtIKWvXoU8pFdsEtaAApknxTsBs1WZcdY0ZV+fmkFwHUbEkdiPEbx2T9eylccSArq9i9bz5UlI/66jhVX468nYQMajY3ivDXfnxBqgJbyOnkMX0IBN6k1qUPJqu4eEwAefbxdwus322UmldarSsG8JrdqWwljOcB7TNa0JK+c0HOf5nfDXUPDURWap3SXX0OJN760izqLm5wXnBlw3pjY2D/Q2lwUtODRehWbr4iYbQbQjKl2K1sh3qm1dhFSn56O28xwzLxe6sPGec2YVi9R4bWSXx7VRCM1kBWkXuBAhhnK16DMlW6KXCaQ9dPT0yYjeH8MspYrUE/Y6nyJeLQmU+kZ7Vd3VvQDAghRSfVgge04nZNXL/AfIHVMikSc980urpBXPHiPewfDYbZsfdigJPZjntuypqvXOEr7gxBf2OPYfgdGbOc+aoiNUzaG+oOUHf/kHQPoCQf/I8oj8qAcrtPXpRTo4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(261022075727099003)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(6133799003)(5023799004)(11063799006)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?o9OxxO/G/fGKcsXfgf08vQ4bdW4XccBxDm88/AI9EAN8LH15A/uCog6xzLVs?=
 =?us-ascii?Q?83nulboCKbz6/qZVJ1mGmfivB555p8YcyANXdeLbIxRZG1Sju9HO3uCYJg1v?=
 =?us-ascii?Q?it+x/Pq4xybieILvTRai3ocdx3bktHakqioO6TmNbr1JwX5SCo3HoncbC/dn?=
 =?us-ascii?Q?hVsLVAOWabfHPWkPWMJRBRRM6DjYRSBcDyCSiuzOLsXYWw/YOL7gyhiZ4T/E?=
 =?us-ascii?Q?lkRkYWgaxIGgI4TnY70QkG3+sJqAWUgTi8uNZOOD0dwHgnqJiRPMTnZ7I9cn?=
 =?us-ascii?Q?SArMnZqyln3bikCqMWvDa3Q3v4vB23DvD3x8Jn/k3e8yhbLs4ZY4gTHcxGo9?=
 =?us-ascii?Q?3Jd7hz7p+Zbos1ijr5MPX/5yOLdJapH5Th2GcHdtxZ9BNBK0ETg/IR6aQGKU?=
 =?us-ascii?Q?0VeAHTkv5KuQvs4Hw+3AHT7qxeP1f4qNR+fKnuPEEVYUPNy9fFi+GjrpGZza?=
 =?us-ascii?Q?jHI//ONh1GYzqf707peV8ah9EGnNwgvQMKdEjebZgVkQrRB4qiNrLC5BXJbO?=
 =?us-ascii?Q?kFVieYTVjNL4C7yzYJ0NK/fumXh9K0xTpHPdtnFA3CouYkf7kr6Xu1/BgyP0?=
 =?us-ascii?Q?/5Etzj31glQ4Xpyu7SD05Ll8R7aLNhtJVP5b6e8x52GGeCX2qWwUQ4n3k4Vz?=
 =?us-ascii?Q?dmalL5stdBsVQYCXAVxBC4ek371ZSr/zdb/xqvUWGoeflcN5azV/7Y5ustrA?=
 =?us-ascii?Q?65tgZJBl/xSIvAGpPWvGlTKFvrjBmucUHRq8384M12OJITCkYyn8dKeoQSUx?=
 =?us-ascii?Q?Rt0fBzaTYioP9Z71aOHXB0FRHTcH3eT6NX+RhyRiDBCAypn1AUo3FU19DblP?=
 =?us-ascii?Q?u8CgSqXRf/cFFRxgw7/6S9EkabTyDBk8Ld3spJ+l9qOS9OFU3VaUv/LvQrgb?=
 =?us-ascii?Q?gym95bBB7j23ut+YKPJCCzW2earEB+cKds7vz/ZbWb8dUMtR36ytJGgH646M?=
 =?us-ascii?Q?hRe9PWJ+xxeKHG0VvvZvx3fUJQcoAFr0nguoCJvcCGNNsZu+ySUJCsGPRqbU?=
 =?us-ascii?Q?InIroPnyxXRCLTBD0HmCQOKJYEd230GPY8ragypMYLM0LLDuKz6sz5mV7bck?=
 =?us-ascii?Q?XU5T+YG1H0zqWMlTdMAdaybOLdM4j4WKQeFvVYfWVcXxRQI1g/zm8y44VruC?=
 =?us-ascii?Q?JQK8cSIdycaz7fHm/rbnTIMFmbA1qJ6G56LbmH3LnXrB81J1xUfRFdxcD90A?=
 =?us-ascii?Q?rSdbqHyZ6MvKeX+mNkvQxkm5U3TMCp19V5tL/k0xUiU+HeK14JBMheqVjar3?=
 =?us-ascii?Q?rBF8cDoINw6tpqD7X1ZGSU4ECV4MvnEocuxHzI2ffP3zBLhrBaunEtmWzS3/?=
 =?us-ascii?Q?Drs/P+4bijh06r3uWWWxCM8YiVrUe9zflewAGxZKBo8lRgQoSPRJ63QkB+1n?=
 =?us-ascii?Q?soFrj1ogcENtaKHEjtFXGJZNbJ4/9iUrUUkcJLuXP/Fb5bZS/VVmmUW1srqx?=
 =?us-ascii?Q?R7iktQK2MINIsBgbMcb2A3keWcfuw3S/zyQu7fCv7lyzYslfGjwQmW0NvaC6?=
 =?us-ascii?Q?spe8o0gXA9TjSoHRxqbop0mZe+LHIYQzRJpLMzF2mVum86/5Pxp81xw87UXy?=
 =?us-ascii?Q?cx2EpWxbGlP2tm0iHtY99cAyrGswrtnbufZWvv3RPVqYQl5o5zrKGk5WV4Or?=
 =?us-ascii?Q?A6GRjRDjVL5OZbsr3Vq2pcQZkAFtwhQ8aZO0XbwjYEbFm8KKTJ1JPE89BDUE?=
 =?us-ascii?Q?D3Gk+snCVMVYFxbpSJr8lj3YotLysX3Wfu2JMQDY4bhTTUHsAsfuhXvGhRi7?=
 =?us-ascii?Q?0btDb9Z1pg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8160340-dada-46f1-d841-08df5c5e5a7d
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:54:02.7357
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GhrWZrPCMl2GNLsB+V1JGmmo1sEWSLkFGt4R88Q5APW09eve4JQg5GwHsuetrjlrXqSraJMl+s+P9a48vwQfdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4243

Proxy execution retains mutex-blocked donors on the runqueue. A BPF
scheduler with SCX_OPS_ENQ_BLOCKED admits donors that block while it
owns them, but sched_ext is not currently designed to pass it donors
retained elsewhere, regardless of SCX_OPS_ENQ_BLOCKED. To enforce this,
explicit hooks in __sched_setscheduler() and in the root enable path
block a retained donor before sched_change_begin() records its queued
state.

These hooks don't cover every way into sched_ext. For example,
rt_mutex_setprio() has no such hook: an EXT task that is PI-boosted into
RT/DL and blocks on a second mutex while boosted is retained by RT/DL
and handed back to sched_ext as a queued blocked donor on deboost. The
__sched_setscheduler() hook also only triggers when the requested policy
is SCHED_EXT. When the BPF scheduler takes over all tasks (no
SCX_OPS_SWITCH_PARTIAL), switching an RT/DL task to SCHED_NORMAL, e.g.,
via sched_setscheduler(2) or sysrq-n, also moves it into EXT without
blocking the donor. In both cases, a BPF scheduler without
SCX_OPS_ENQ_BLOCKED receives a queued blocked donor it never admitted:
the donor is enqueued without SCX_ENQ_BLOCKED and, once picked, proxy
execution runs the mutex owner on its behalf, even though the BPF
scheduler opted out of it.

Rather than adding more hooks, let the incoming class decide: make
switching_to() return whether the class accepts a retained proxy donor.
When it doesn't, sched_change_end() blocks the task instead of
enqueueing it; sched_change_begin() already dequeued the task from its
old class, so finish the block without dequeueing it again: hand the
donor role back to rq->curr if needed, account the sleep and clear
p->on_rq. The callers hold p->pi_lock, so the task cannot be woken and
migrated underneath.

On the sched_ext side, switching_to_scx() refuses retained donors unless
the BPF scheduler admits them, which covers every class transition into
sched_ext, so the explicit hooks can go. The root enable path also drops
DEQUEUE_NOCLOCK, since the hook was the one updating the rq clock.

A BPF scheduler with SCX_OPS_ENQ_BLOCKED now inherits retained donors on
class entry instead of having them blocked. A queued donor is passed to
ops.enqueue() with SCX_ENQ_BLOCKED as soon as the scheduler isn't
bypassing. The current donor, like any running task entering sched_ext,
keeps running without going through ops.enqueue(), and gets
SCX_ENQ_BLOCKED the next time it does.

Update the enq_blocked selftest, which checked the donor state after
root enable, accordingly.

Fixes: be8be8acb268 ("sched_ext: Block proxy donors before taking control")
Reported-by: Tao Cui <cuitao@kylinos.cn>
Closes: https://lore.kernel.org/r/20261112144935.583937-3-cui.tao@linux.dev
Reported-by: Peng Huang <penghuang@google.com>
Closes: https://lore.kernel.org/r/20261122042605.2996910-1-penghuang@google.com
Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 kernel/sched/core.c                           | 160 +++++++++++++++---
 kernel/sched/ext/ext.c                        |  34 ++--
 kernel/sched/ext/ext.h                        |   2 -
 kernel/sched/idle.c                           |   2 +-
 kernel/sched/sched.h                          |   9 +-
 kernel/sched/stop_task.c                      |   2 +-
 kernel/sched/syscalls.c                       |   2 -
 .../testing/selftests/sched_ext/enq_blocked.c |   7 +-
 8 files changed, 168 insertions(+), 50 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 6dbe73c127117..b84fda75c86a9 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -325,6 +325,19 @@ void sched_core_enqueue(struct rq *rq, struct task_struct *p)
 	rb_add(&p->core_node, &rq->core_tree, rb_sched_core_less);
 }
 
+/*
+ * Called when the last task leaves @rq, while @rq still counts @nr_running
+ * tasks. If the cpu is in forced idle state, reschedule to create an
+ * accounting edge for forced idle, and re-examine whether the core is still
+ * in forced idle state.
+ */
+static void sched_core_forceidle_resched(struct rq *rq, unsigned int nr_running)
+{
+	if (rq->nr_running == nr_running && rq->core->core_forceidle_count &&
+	    rq->curr == rq->idle)
+		resched_curr(rq);
+}
+
 void sched_core_dequeue(struct rq *rq, struct task_struct *p, int flags)
 {
 	if (p->se.sched_delayed)
@@ -346,14 +359,9 @@ void sched_core_dequeue(struct rq *rq, struct task_struct *p, int flags)
 		rq->core_dl_server = NULL;
 	}
 
-	/*
-	 * Migrating the last task off the cpu, with the cpu in forced idle
-	 * state. Reschedule to create an accounting edge for forced idle,
-	 * and re-examine whether the core is still in forced idle state.
-	 */
-	if (!(flags & DEQUEUE_SAVE) && rq->nr_running == 1 &&
-	    rq->core->core_forceidle_count && rq->curr == rq->idle)
-		resched_curr(rq);
+	/* Migrating the last task off the cpu. */
+	if (!(flags & DEQUEUE_SAVE))
+		sched_core_forceidle_resched(rq, 1);
 }
 
 /*
@@ -568,6 +576,8 @@ void sched_core_put(void)
 static inline void sched_core_enqueue(struct rq *rq, struct task_struct *p) { }
 static inline void
 sched_core_dequeue(struct rq *rq, struct task_struct *p, int flags) { }
+static inline void
+sched_core_forceidle_resched(struct rq *rq, unsigned int nr_running) { }
 static inline bool sched_core_idle_needs_pick(struct rq *rq) { return false; }
 
 #endif /* !CONFIG_SCHED_CORE */
@@ -2283,15 +2293,19 @@ void deactivate_task(struct rq *rq, struct task_struct *p, int flags)
 	dequeue_task(rq, p, flags);
 }
 
+static inline bool task_state_contributes_to_load(unsigned long task_state)
+{
+	return (task_state & TASK_UNINTERRUPTIBLE) &&
+	       !(task_state & TASK_NOLOAD) &&
+	       !(task_state & TASK_FROZEN);
+}
+
 static bool dequeue_block_task(struct rq *rq, struct task_struct *p,
 			       unsigned long task_state)
 {
 	int flags = DEQUEUE_NOCLOCK;
 
-	p->sched_contributes_to_load =
-		(task_state & TASK_UNINTERRUPTIBLE) &&
-		!(task_state & TASK_NOLOAD) &&
-		!(task_state & TASK_FROZEN);
+	p->sched_contributes_to_load = task_state_contributes_to_load(task_state);
 
 	if (unlikely(is_special_task_state(task_state)))
 		flags |= DEQUEUE_SPECIAL;
@@ -3841,14 +3855,12 @@ void update_rq_avg_idle(struct rq *rq)
 	rq->idle_stamp = 0;
 }
 
-#ifdef CONFIG_SCHED_PROXY_EXEC
-static void zap_balance_callbacks(struct rq *rq);
-
-static inline void proxy_reset_donor(struct rq *rq)
+/*
+ * Make the execution context the donor again once the old donor has been put
+ * and rq->curr has been set as the next task.
+ */
+static inline void proxy_set_curr_donor(struct rq *rq)
 {
-	WARN_ON_ONCE(rq->donor == rq->curr);
-
-	put_prev_set_next_task(rq, rq->donor, rq->curr);
 	/*
 	 * A pick that dropped the rq lock checks next_class after relocking to
 	 * catch a higher class wakeup, see rq_modified_above(). Don't lower it.
@@ -3856,10 +3868,21 @@ static inline void proxy_reset_donor(struct rq *rq)
 	if (sched_class_above(rq->curr->sched_class, rq->next_class))
 		rq->next_class = rq->curr->sched_class;
 	rq_set_donor(rq, rq->curr);
-	zap_balance_callbacks(rq);
 	resched_curr(rq);
 }
 
+#ifdef CONFIG_SCHED_PROXY_EXEC
+static void zap_balance_callbacks(struct rq *rq);
+
+static inline void proxy_reset_donor(struct rq *rq)
+{
+	WARN_ON_ONCE(rq->donor == rq->curr);
+
+	put_prev_set_next_task(rq, rq->donor, rq->curr);
+	proxy_set_curr_donor(rq);
+	zap_balance_callbacks(rq);
+}
+
 /*
  * Checks to see if task p has been proxy-migrated to another rq
  * and needs to be returned. If so, we deactivate the task here
@@ -11408,6 +11431,92 @@ struct sched_change_ctx *sched_change_begin(struct task_struct *p, unsigned int
 	return ctx;
 }
 
+/*
+ * Drop the balance callbacks queued in front of @head. queue_balance_callback()
+ * adds to the head of the list and doesn't queue an entry twice, so these are
+ * the ones queued since rq->balance_callback was @head.
+ */
+static void zap_balance_callbacks_since(struct rq *rq,
+					struct balance_callback *head)
+{
+	struct balance_callback *cb = rq->balance_callback, *next;
+
+	lockdep_assert_rq_held(rq);
+
+	while (cb && cb != head) {
+		next = cb->next;
+		cb->next = NULL;
+		cb = next;
+	}
+	rq->balance_callback = cb;
+}
+
+/*
+ * Block a mutex-blocked task retained on the rq for proxy execution, because
+ * the class it is switching to does not accept blocked tasks.
+ *
+ * sched_change_begin() already dequeued @p from its old class and put it if
+ * it was the donor, so finish the job a sleeping dequeue would have done
+ * without going through a class again.
+ *
+ * The caller holds p->pi_lock, so @p cannot wake and migrate once
+ * __block_task() clears p->on_rq.
+ */
+static void sched_change_block_task(struct rq *rq, struct sched_change_ctx *ctx)
+{
+	struct task_struct *p = ctx->p;
+	unsigned long state = READ_ONCE(p->__state);
+
+	lockdep_assert_held(&p->pi_lock);
+
+	/* sched_info_dequeue() and psi_dequeue() below rely on DEQUEUE_SAVE. */
+	WARN_ON_ONCE(!(ctx->flags & DEQUEUE_SAVE));
+
+	if (WARN_ON_ONCE(state == TASK_RUNNING))
+		return;
+
+	/*
+	 * Hand the donor role back to the execution context before clearing
+	 * p->on_rq. This is proxy_reset_donor() without put_prev_task(), which
+	 * sched_change_begin() already did.
+	 *
+	 * Like proxy_reset_donor(), drop the balance callbacks that this
+	 * set_next_task() queued for a pick: the caller may run them with
+	 * other locks held, e.g., rt_mutex_setprio() under p->pi_lock, and
+	 * the resched_curr() in proxy_set_curr_donor() makes the next pick
+	 * queue them again. Keep the ones queued before, such as the pull
+	 * that switched_from_rt() or switched_from_dl() may have queued.
+	 *
+	 * If @p is rq->curr, __schedule() retained it and dropped the rq lock
+	 * while picking. Block it like any prev that blocks in __schedule():
+	 * keep it set, and let the pending pick put it.
+	 */
+	if (ctx->running && rq->curr != p) {
+		struct balance_callback *head = rq->balance_callback;
+		struct task_struct *curr = rq->curr;
+
+		__put_prev_set_next_dl_server(rq, p, curr);
+		curr->sched_class->set_next_task(rq, curr, SNT_PICK);
+		zap_balance_callbacks_since(rq, head);
+		proxy_set_curr_donor(rq);
+		ctx->running = false;
+	}
+
+	p->sched_contributes_to_load = task_state_contributes_to_load(state);
+
+	/* The DEQUEUE_SAVE in sched_change_begin() skipped these. */
+	sched_info_dequeue(rq, p);
+	psi_dequeue(p, DEQUEUE_SLEEP);
+
+	__block_task(rq, p);
+
+	/* sched_core_dequeue() skipped this for the DEQUEUE_SAVE dequeue. */
+	if (sched_core_enabled(rq))
+		sched_core_forceidle_resched(rq, 0);
+
+	ctx->queued = false;
+}
+
 void sched_change_end(struct sched_change_ctx *ctx)
 {
 	struct task_struct *p = ctx->p;
@@ -11420,8 +11529,15 @@ void sched_change_end(struct sched_change_ctx *ctx)
 	 */
 	WARN_ON_ONCE(p->sched_class != ctx->class && !(ctx->flags & ENQUEUE_CLASS));
 
-	if ((ctx->flags & ENQUEUE_CLASS) && p->sched_class->switching_to)
-		p->sched_class->switching_to(rq, p);
+	if ((ctx->flags & ENQUEUE_CLASS) && p->sched_class->switching_to) {
+		/*
+		 * A class that refuses retained proxy donors gets @p blocked
+		 * instead of enqueued, see struct sched_class::switching_to.
+		 */
+		if (!p->sched_class->switching_to(rq, p) &&
+		    ctx->queued && p->is_blocked)
+			sched_change_block_task(rq, ctx);
+	}
 
 	if (ctx->queued)
 		enqueue_task(rq, p, ctx->flags);
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 4052bec3fc728..568e02fde4cd8 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -5109,12 +5109,12 @@ static void prio_changed_scx(struct rq *rq, struct task_struct *p, u64 oldprio)
 {
 }
 
-static void switching_to_scx(struct rq *rq, struct task_struct *p)
+static bool switching_to_scx(struct rq *rq, struct task_struct *p)
 {
 	struct scx_sched *sch = scx_task_sched(p);
 
 	if (task_dead_and_done(p))
-		return;
+		return true;
 
 	/*
 	 * A task being forked is %INIT until scx_post_fork(), which enables it
@@ -5133,6 +5133,18 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 	 */
 	if (!scx_is_cid_type() && SCX_HAS_OP(sch, set_cpumask))
 		scx_call_op_set_cpumask(sch, rq, p, (struct cpumask *)p->cpus_ptr);
+
+	/*
+	 * Don't carry a donor retained by another class into sched_ext unless
+	 * the BPF scheduler admits blocked donors.
+	 *
+	 * If it does and @p is the current donor, @p keeps its running session:
+	 * like any running task entering sched_ext, the ENQUEUE_RESTORE in
+	 * sched_change_end() puts it straight into the local DSQ without
+	 * ops.enqueue(). It only carries %SCX_ENQ_BLOCKED once it goes through
+	 * ops.enqueue() while still blocked, e.g., when its slice runs out.
+	 */
+	return scx_allow_proxy_exec(p);
 }
 
 static void switched_from_scx(struct rq *rq, struct task_struct *p)
@@ -5184,20 +5196,6 @@ int scx_check_setscheduler(struct task_struct *p, int policy)
 	return 0;
 }
 
-/*
- * Don't carry a donor retained by another class into sched_ext. The caller
- * has updated the rq clock and invokes this immediately before
- * sched_change_begin() records the task's queued state.
- */
-void scx_prepare_setscheduler(struct task_struct *p, int policy)
-{
-	lockdep_assert_held(&p->pi_lock);
-	lockdep_assert_rq_held(task_rq(p));
-
-	if (scx_enabled() && p->policy != policy && policy == SCHED_EXT)
-		scx_block_proxy_donor(task_rq(p), p);
-}
-
 static void process_ddsp_deferred_locals(struct rq *rq)
 {
 	struct task_struct *p;
@@ -9086,10 +9084,6 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 
 		if (old_class != new_class)
 			queue_flags |= DEQUEUE_CLASS;
-		if (new_class == &ext_sched_class) {
-			scx_prepare_task_sched_change(p);
-			queue_flags |= DEQUEUE_NOCLOCK;
-		}
 
 		scoped_guard (sched_change, p, queue_flags) {
 			scx_set_task_slice(p, READ_ONCE(sch->slice_dfl));
diff --git a/kernel/sched/ext/ext.h b/kernel/sched/ext/ext.h
index d32bc01071b01..f2b98b870f083 100644
--- a/kernel/sched/ext/ext.h
+++ b/kernel/sched/ext/ext.h
@@ -18,7 +18,6 @@ bool scx_can_stop_tick(struct rq *rq);
 void scx_rq_activate(struct rq *rq);
 void scx_rq_deactivate(struct rq *rq);
 int scx_check_setscheduler(struct task_struct *p, int policy);
-void scx_prepare_setscheduler(struct task_struct *p, int policy);
 bool task_should_scx(int policy);
 bool scx_allow_ttwu_queue(const struct task_struct *p);
 bool __scx_allow_proxy_exec(const struct task_struct *p);
@@ -71,7 +70,6 @@ static inline bool scx_can_stop_tick(struct rq *rq) { return true; }
 static inline void scx_rq_activate(struct rq *rq) {}
 static inline void scx_rq_deactivate(struct rq *rq) {}
 static inline int scx_check_setscheduler(struct task_struct *p, int policy) { return 0; }
-static inline void scx_prepare_setscheduler(struct task_struct *p, int policy) {}
 static inline bool task_on_scx(const struct task_struct *p) { return false; }
 static inline bool scx_allow_ttwu_queue(const struct task_struct *p) { return true; }
 static inline bool scx_allow_proxy_exec(const struct task_struct *p) { return true; }
diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
index fb41bbedb9cc4..e10c4d0f984f3 100644
--- a/kernel/sched/idle.c
+++ b/kernel/sched/idle.c
@@ -556,7 +556,7 @@ static void task_tick_idle(struct rq *rq, struct task_struct *curr, int hrtick)
 	update_curr_idle(rq);
 }
 
-static void switching_to_idle(struct rq *rq, struct task_struct *p)
+static bool switching_to_idle(struct rq *rq, struct task_struct *p)
 {
 	BUG();
 }
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d7..dd12aa7b1b889 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2836,10 +2836,17 @@ struct sched_class {
 
 	/*
 	 * sched_change
+	 *
+	 * switching_to() is called with the rq lock held when @task enters
+	 * this class, before it is enqueued. It returns whether the class
+	 * accepts @task as a retained proxy donor, i.e., a mutex-blocked task
+	 * that is still on the runqueue. If it returns false and @task is such
+	 * a donor, sched_change_end() blocks @task instead of enqueueing it.
+	 * Classes without switching_to() accept retained donors.
 	 */
 	void (*switching_from)(struct rq *this_rq, struct task_struct *task);
 	void (*switched_from) (struct rq *this_rq, struct task_struct *task);
-	void (*switching_to)  (struct rq *this_rq, struct task_struct *task);
+	bool (*switching_to)  (struct rq *this_rq, struct task_struct *task);
 	void (*switched_to)   (struct rq *this_rq, struct task_struct *task);
 	u64  (*get_prio)     (struct rq *this_rq, struct task_struct *task);
 	void (*prio_changed) (struct rq *this_rq, struct task_struct *task,
diff --git a/kernel/sched/stop_task.c b/kernel/sched/stop_task.c
index 1e0109ec36b3f..b7541bb7b5933 100644
--- a/kernel/sched/stop_task.c
+++ b/kernel/sched/stop_task.c
@@ -78,7 +78,7 @@ static void task_tick_stop(struct rq *rq, struct task_struct *curr, int queued)
 {
 }
 
-static void switching_to_stop(struct rq *rq, struct task_struct *p)
+static bool switching_to_stop(struct rq *rq, struct task_struct *p)
 {
 	BUG(); /* its impossible to change to this class */
 }
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index ebf21f80d7073..c09412bba802f 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -769,8 +769,6 @@ int __sched_setscheduler(struct task_struct *p,
 
 	p->sched_reset_on_fork = reset_on_fork;
 
-	scx_prepare_setscheduler(p, policy);
-
 	scoped_guard (sched_change, p, queue_flags) {
 
 		if (!(attr->sched_flags & SCHED_FLAG_KEEP_PARAMS)) {
diff --git a/tools/testing/selftests/sched_ext/enq_blocked.c b/tools/testing/selftests/sched_ext/enq_blocked.c
index 1d5e090b54bc5..54ee5633c5720 100644
--- a/tools/testing/selftests/sched_ext/enq_blocked.c
+++ b/tools/testing/selftests/sched_ext/enq_blocked.c
@@ -624,8 +624,13 @@ static enum scx_test_status run_one(bool enq_blocked, bool cross_cpu,
 		goto out;
 	}
 
-	/* Scheduler ownership changes start from a fully blocked donor. */
+	/*
+	 * A scheduler that admits blocked donors inherits the retained donor,
+	 * otherwise it must have been fully blocked on the way in.
+	 */
 	donor_state = ENQ_BLOCKED_DONOR_SLEEPING;
+	if (enq_blocked)
+		donor_state |= ENQ_BLOCKED_DONOR_ON_RQ;
 	err = wait_for_donor_state(&thread_ctx, donor_state);
 	if (err < 0) {
 		SCX_ERR("Unexpected donor state after scheduler attachment (%d)",
-- 
2.56.1

