Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797463285;
	b=ga0BWIgo2esulWIZ1Yhc0rLVqHsRQG9yfpwWRJ+h2h40fO/Sq/TWf/PrHGnLg+FeHHF3
	 gEm8DT//Dz0yBRFQLQoY4uziALBf6G7VceButfj1RLXjJpIJuqZ2Ol4yWZbMK6eg4NkS3
	 zwsiQAr+eEa4W3hyRe9d3aZAPxvHwJcqubzHsNkTuilXeB/jACXjVbCFHQUlX06TW2GUh
	 Q6tcz7JW1R8RxQIXLifJ0it+II5sCnXiWB4joeMlp0gky5d/j+tyalYLphNeMD0QJKpsX
	 L9/LPc/O94DIT6gV9zYrc4DCq4vgH1N3XDKPKZX57T0bDsM8veNiVCyg25iYDjqVt6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463285;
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
	bh=rLwJb4x4IEVwDSVK6LgX/InlNgUVS05ZrgAAQg4Nmn8=;
	b=5PffXrgUKiditC7AoAOzzLFf5T1h/DspBmGDtWRaE5jxOKY7fuR2l46pUdgSoyNNvA2C
	 O+0ycDhawdNUKsATc9hrDo7QAwf9HfMtoIF8HRBL4pgWYMtXxiOlIqzdAN2O+KMEjDWWv
	 xI/akHwl8mxnC0KJnBd3Zlq57Tc/fC59JujMw5tZSgVpM8lDAm4fkQZ/7gcLjvItAuHQK
	 4N+FHwQlfimDTvd5VXpDJ2HeP3Zmj5Fxx/AbXAbiVPIPzMQ7wlossBnj11Kcud5t6xs6c
	 acYgaph1hQ9j4egGsktHPeWrt79FC1C9st+QAPz8Nn/CT3ZIQnlDKb/CanhH7RZzkuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lIKp5Mk1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.60
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013060.outbound.protection.outlook.com [40.93.201.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD27606A31D
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 23:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lIKp5Mk1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wlXEqFwfqARYCMg3xDhbBXXiVzXZjVxbqpvi5KjJuYL3Uo/5vFIIgi/INJWtFZgnHR32mMCNbnWeCrcP0EhspgpK+jEZ1C2tFS6M1SK+o/8scYYe2TMyDm/l0gqHQb3wAwGeoTAy4NDh5mEVYwDUHoFIo6PvAO3qqbBFiU2YcASAUXi6UGF+wntyk1mx7qR5GSWgQRsdhExONDHOgnxk3V573oVscEGiKHIi/NV3QP8xMYWLc7Sx0NMOWlfLr1CmyeIJD+Lea22ClU8T1CtDzfS3lmuBbaNQq4WjnoMywtqafL6jU1nSpkllaW40FYQX+GrkpZcROTyBtRl9BqTAjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rLwJb4x4IEVwDSVK6LgX/InlNgUVS05ZrgAAQg4Nmn8=;
 b=KQC5yNU8u+oA5i4cRPjJ7UBppErk7YaUWouO2xaw/YN1zet8RZT2TtpYihbsd0ocG7TzDT/vSOQzr9apCGh9RCH86lNnWdwA+2WxJA38FmZBae9/83YpLFbce+FHezKIgJsExhhk54ks0HauCpN9mZFHQf9l1s+6NvcKNwXB1t2qj/kjdcGzsv3O0UnQZg69BbzfkCDCBsmqyxlYrT0lB+xA0lAhMw1CYjW9JmnQr1LLGCDei6awf986BSPvqSK20er0uHLf0+jqtZkZ96ojTPQ8EDORYYF151YpdLlRC/SMYiEaf/flMPLBEq8y9ADZZSEul7rNbg6uXl78omE+Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rLwJb4x4IEVwDSVK6LgX/InlNgUVS05ZrgAAQg4Nmn8=;
 b=lIKp5Mk1bjn/G3Afhkwgpcd0CchwrsUZY6jOGxfuAqWsjdsLCSUUgfAkrGLxwiYIKzPqNLiE9jbLqpRnbqkGUAxcVn2cPsYuug4ukZa4Yi9BOtlmtqp2Eokm2u3gOn/CD3rEumkbdGJNp5CUfEFDpLylZFBIxsuTISU+gtdk4HHYdiZBa5xc0uxzomSPHNxGU2MMem2tZF8gsPubHH42UfA8sUqZBuvIyYPt702nS8hHDVNJPVTONKcw71bYyNqw7hTCjnzg+8rEJH0nWuU0YcKbkaWXAKesul4pbA7MFecLp85FM/6uN5lu6LocCVMrf75H0P5xhnF0CPZqgI4BWA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by BL4PR12MB9508.namprd12.prod.outlook.com (2603:10b6:208:58e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 23:21:19 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 23:21:18 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 sched_ext/for-7.4-fixes] sched_ext: Keep the PM bypass balanced across root replacement
Date: Thu, 17 Dec 2026 00:21:09 +0100
Message-ID: <20261216232109.2625703-1-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI3PEPF00008C01.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::46c) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|BL4PR12MB9508:EE_
X-MS-Office365-Filtering-Correlation-Id: e60dddac-4122-4236-77c9-08df5bcb499a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|56012099006|6133799003|261009223027099003|3023799007|18002099003|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	K/eZyje7jlgnOEk6P4puBL5Y47ECnkoOkO2+EUeo3WI9AKLqicltAXW5pXF587qnOH+6LVCV734gRAyw7Fx/ZHg94drGyAR6ZYlLTSDphRmcoQHAXpkIoFPYh69CDUcOdHzjoLUFSVb1myfsTwP713u8KiIYFVCOy993toV+pUHQGubnstb+iRA3WxYd5wbrUvkT4srMIX+bfe8JadIxHYybEoD4j6wmVaBqcuJ81WhYhU57JAj1z6FW78Mu4dFQofwG0zqlH7nOwiDX8AihW1IngGfg/iCWK/T5+koxkdmKmfuoVPeBFaXEisNiiPzWas0uZ/RWR3Dcb7+JHYcgH5UOwW5FMqf0OZ/hX+3F3UaSqCvG7tpFWpCFzt7OTHRsYY/g3q9S2PXUgPGdrthBThKk6/nqZLbtDQfNS84szu207eL0GY3mRplfk/BLK6mV/K5eDYi9TwJ6Dfp6ashs4me9PP1khiKictdp+BjyDltuPhPHr9O9EqqNt1e7FC8Ib6LvfTNw7t8FCcopDdTJ3WS5cfK+j+Lo4uw++YIv/7SFMk20OJ/mlROD+kESLZaNlUAMkxwzIOM2ug0k92Yp12i+6sUuCAViPHKRlKdMO0zMtkE6EY3c/OfT5/ORuRLg/MstgoYzZPvPlIBmjsj+AC1kA/SsmCRAUKKT9SrpLKA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(6133799003)(261009223027099003)(3023799007)(18002099003)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GJ6yQlL7at7y7eB4Z0K+d1wgW/Sh+IrOEGIpS27StsouBGRx/8qx8Ufj1mbz?=
 =?us-ascii?Q?jx+k2hXSuKiO9dJqnqBNZDYo8D8y26O005tNbdUKLKC3HZxqZbOKQJXX1eY/?=
 =?us-ascii?Q?B59rqAvWdB8g2PhLEYMeF5Tx9vXxvC96sK0cXB7LEEbxMy6gZNRsvFsIEUru?=
 =?us-ascii?Q?k5Da88ddjMIcl3gXt3xE3diJzZWMhenAPW+o/Op4m63/iMBniKoobzC+W+S6?=
 =?us-ascii?Q?zl17urnLDlOrUqmcajFsfj24EXb9mK/cUn/8DCB2dZ6BpwHuho9iHaK4X9qE?=
 =?us-ascii?Q?2YdvhAleXiq5DCJ7gsFIx6h7nOHoPLs2mIcn0C9oKFojPs2yCVWpyObSKBnA?=
 =?us-ascii?Q?CS2gukxxFLOaGm6MvDhjrd6X6sK5EC6UNZfpXTundlJemUkg7CaJtzrKdfrY?=
 =?us-ascii?Q?v5nK3Nlfi6RWZM6vPXQNprphJoAr7hTXHn9HDA4HbTwYtV49PYauuAsdKMDv?=
 =?us-ascii?Q?K1lwqU1eO9FpMzupwTIF0EOOjo3WpramA1jqzii9bGYQP1pQgr/2MfnfbcLC?=
 =?us-ascii?Q?+bsdyZ+CHxNzIBr+f1LI1PNoQDRsj6jrK2XGwehXcFJA1U0L3IhephNj0l8G?=
 =?us-ascii?Q?CxDFbhQhuCRQN4BPbGZHyaOYhBQl6LE5nGEi6+A95ApS6UVv9Z6ou1ZTWZav?=
 =?us-ascii?Q?UZEtmMNBPYhaRxkJ929pCKHpLf9QJkBD2jkXN4x/3hxVln702ZR+r5PlV85g?=
 =?us-ascii?Q?if3u/I3bm5j3CmP3RNoR1HJxLjTZVTFi4DFh/bege2QlPpXPm98oBLvNl+fi?=
 =?us-ascii?Q?twpnq6G8a4fsMlOP2CaZB/wrOstSDYrPLNrgxvl9TNZuzDXsKq+oalXy1qc3?=
 =?us-ascii?Q?1mOwMPBFnrl27Xuj3dsT0VYbiWg0x2dPQVXuZRHzWXgFyLTcxVuv0yvBORoi?=
 =?us-ascii?Q?NeGXeRDFDu41vssMKLI8h4NSBgliVWYaoONC/fupwwNUA/kCLskqDimdK9oI?=
 =?us-ascii?Q?thee1FRp1Ydfm98+rGyiXRwofswWEV4mtJ4bUv574DXjlUvAQwHdeo21thUR?=
 =?us-ascii?Q?+QC2Y3qR7eXE6mT7BCc0zSGXwcv3sGKsD6P6nGo9jzx1TL3c8lDjF3vUkAGo?=
 =?us-ascii?Q?oSsMOa6U4VOQ/IAKkC7ZNm9T18+iygQqdd1jLYFkdjYXhn1XbZTyG/otqZcM?=
 =?us-ascii?Q?0vQWyvYs35jZN5ZRJ05bALgDkfZVF/fRQ8y01eSnFKivR3m89HJUaMOcPuoo?=
 =?us-ascii?Q?YNwJM5L2ikYU2cibCXdYQPcsFNczX/SGT87VxFYvbTM6u9Mrnr2jcgi78Xuu?=
 =?us-ascii?Q?Hp7vauwUD7sFo2CWHN/9MsDtpNhH+rZtpx7nSUKnQiSW0Mo4+fjMMIZqdqZY?=
 =?us-ascii?Q?lSGgRkRYUbfW+odlB267PZIkg/t8YHiQ1bz6zUZmfoBBnj8XLwsQiJxOoU7Y?=
 =?us-ascii?Q?nb00p9J6g9LpR8QqWk7l3kTiQwxclzfMnXsBD3dmN5x0Ze8kCTXgOdi4tzVL?=
 =?us-ascii?Q?G8YvRsFOVlzlEnHhZoRJW0DZI/5RMQEielJtQPbKfZoPx5Nru6kIfcvTT3My?=
 =?us-ascii?Q?e7WNz9xfeWSXcYLFMSpyv9M7F93sa0S5aNP4rMbmq6MPA84Shcz+o+gAQCGb?=
 =?us-ascii?Q?Ai6kEcNIHhxfrEmvWNqFGeLMtbA4x6HPNjNSGVjq7mtgIxKJf4RhuLOsGxYe?=
 =?us-ascii?Q?XoawSJw8Mh15tlSFB79YXe4tmUP2YSdSMwigTriB+izrKtm4pKlXYobcDjSf?=
 =?us-ascii?Q?EjP58owTbzDnD84H1zjZFqCFOfmILDI9PbfeLSgwu3gMRZdIzu6OQ+owEqlh?=
 =?us-ascii?Q?tlPF2cBL9w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e60dddac-4122-4236-77c9-08df5bcb499a
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:21:18.5386
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9qDSVw3gjyrGjWpwIw3oh47VhoX18Ylb9inX2S7kKytJLETPF3RnYeWTz4eETkUN+8CWrQ7NuwlIqQARNVdfmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9508

scx_pm_handler() bypasses scx_root on PM_*_PREPARE and unbypasses it on
PM_POST_*, looking up scx_root each time. Since bypass_depth became
per-scx_sched, the two calls are no longer guaranteed to hit the same
instance: userspace runs between PREPARE and the freeze and between the
thaw and POST, so a scheduler service can unload the root and load a new
one in the middle of a PM cycle.

The new root starts with bypass_depth == 0, so POST drives it to -1 and
triggers the WARN in dec_bypass_depth():

  WARNING: kernel/sched/ext/ext.c:7123 at dec_bypass_depth+0x8b/0xa0, CPU#2: bash/113
  CPU: 2 UID: 0 PID: 113 Comm: bash Not tainted 7.4.0-rc7-virtme #1 PREEMPT(full)
  Sched_ext: cosmos_1.1.8_x86_64_unknown_linux_gnu (enabled+all), task: runnable_at=-8ms
  RIP: 0010:dec_bypass_depth+0x8b/0xa0
  Call Trace:
   <TASK>
   scx_bypass+0x4d/0x740
   scx_pm_handler+0x114/0x180
   notifier_call_chain+0x7a/0x130
   blocking_notifier_call_chain+0x45/0x70
   snapshot_release+0x74/0x90
   __fput+0x10e/0x290
   __x64_sys_close+0x3d/0x80
   do_syscall_64+0x156/0x4e0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

and the next PREPARE triggers the WARN in inc_bypass_depth():

  WARNING: kernel/sched/ext/ext.c:7108 at inc_bypass_depth+0x94/0xb0, CPU#0: bash/113
  CPU: 0 UID: 0 PID: 113 Comm: bash Tainted: G        W           7.4.0-rc7-virtme #1 PREEMPT(full)
  Sched_ext: cosmos_1.1.8_x86_64_unknown_linux_gnu (enabled+all), task: runnable_at=-10ms
  RIP: 0010:inc_bypass_depth+0x94/0xb0
  Call Trace:
   <TASK>
   scx_bypass+0x37/0x740
   scx_pm_handler+0x114/0x180
   notifier_call_chain+0x7a/0x130
   blocking_notifier_call_chain_robust+0x66/0xc0
   pm_notifier_call_chain_robust+0x20/0x40
   snapshot_open+0x10e/0x160
   misc_open+0x12f/0x160
   chrdev_open+0xc3/0x250
   do_dentry_open+0x13a/0x3f0
   vfs_open_consume+0x3b/0xf0
   path_openat+0x53e/0x680
   do_file_open+0xd7/0x190
   do_sys_openat2+0x7a/0xf0
   __x64_sys_openat+0x80/0xa0
   do_syscall_64+0x156/0x4e0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

From then on the root is off by one. The next PREPARE only brings it
back to 0, so that PM cycle runs without bypass, and when the root is
eventually disabled, scx_root_disable() runs without the forward progress
guarantee it relies on.

This was first hit on a laptop doing suspend/resume cycles with
scx_cosmos run by a systemd service that restarted it during the
suspend. It can be reproduced deterministically in virtme-ng with
CONFIG_HIBERNATION_SNAPSHOT_DEV=y: opening /dev/snapshot read-only sends
PM_HIBERNATION_PREPARE and closing it sends PM_POST_HIBERNATION, while
userspace keeps running in between. Inside the guest, as root:

  scx_cosmos 3<&- &                    # root A
  exec 3</dev/snapshot                 # PREPARE: bypass A
  kill -INT %1; wait                   # unload A
  scx_cosmos 3<&- &                    # root B, not bypassed
  exec 3<&-                            # POST: unbypass B, WARN
  exec 3</dev/snapshot                 # PREPARE: B -1 -> 0, WARN

The scheduler must not inherit the snapshot fd, or closing it in the
shell won't release the file and send POST.

Count the open PM cycles with scx_pm_depth and mark the root holding the
PM bypass with sch->pm_bypassed, both protected by scx_pm_mutex. The
cycles can nest, as a suspend can run while /dev/snapshot holds a
hibernation cycle open, so the root takes the PM bypass when the first
cycle opens and releases it when the last one closes, and only if it
holds it. A root enabled during a PM cycle takes the PM bypass while it
is being enabled, before any task is switched to it, unless
scx_pm_handler() already did after it was published. A root loaded
mid-cycle thus stays bypassed until the last POST, as intended by PREPARE.

A root disabled during a PM cycle is no longer visible to POST, so
scx_root_disable() releases the PM bypass it holds. Otherwise the root
would stay bypassed, with its bypass load balancing timer running, until
it is freed. This also covers the root bypassed at PREPARE, which used to
be left with an elevated bypass_depth when disabled mid-cycle.

Fixes: 5c8d98a1b4de ("sched_ext: Move bypass state into scx_sched")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
Changes in v2:
 - Count the open PM cycles with scx_pm_depth instead of a bool, so that a
   suspend nested in a hibernation cycle held open by /dev/snapshot
   doesn't drop the PM bypass early (Sashiko)
 - Release the PM bypass in scx_root_disable(), so that a root disabled
   during a PM cycle doesn't stay bypassed with its bypass load balancing
   timer running until it's freed
 - Link to v1: https://lore.kernel.org/r/20261216223259.2578255-1-arighi@nvidia.com

 kernel/sched/ext/ext.c      | 65 ++++++++++++++++++++++++++++++++-----
 kernel/sched/ext/internal.h |  1 +
 2 files changed, 58 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928ed..ff8d247951078 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -133,6 +133,17 @@ DEFINE_STATIC_KEY_FALSE(__scx_enabled);
 DEFINE_PERCPU_RWSEM(scx_fork_rwsem);
 static atomic_t scx_enable_state_var = ATOMIC_INIT(SCX_DISABLED);
 static DEFINE_RAW_SPINLOCK(scx_bypass_lock);
+
+/*
+ * PM bypass state. scx_pm_depth counts the PM cycles between their PREPARE and
+ * POST notifications, which can nest: a suspend can run while /dev/snapshot
+ * holds a hibernation cycle open. The root that holds the PM bypass has
+ * ->pm_bypassed set, so that the last POST only drops a bypass that was taken,
+ * even if the root got replaced in the middle of the cycle.
+ */
+static DEFINE_MUTEX(scx_pm_mutex);
+static int scx_pm_depth;
+
 static bool scx_init_task_enabled;
 static bool scx_task_switch_enabled;
 static bool scx_switching_all;
@@ -7792,6 +7803,18 @@ static void scx_root_disable(struct scx_sched *sch)
 
 	WARN_ON_ONCE(scx_set_enable_state(SCX_DISABLED) != SCX_DISABLING);
 done:
+	/*
+	 * @sch is no longer visible to scx_pm_handler(), so a POST can't release
+	 * the PM bypass @sch holds. Release it here, or @sch would stay bypassed
+	 * with its bypass LB timer running until it's freed.
+	 */
+	scoped_guard (mutex, &scx_pm_mutex) {
+		if (sch->pm_bypassed) {
+			sch->pm_bypassed = false;
+			scx_bypass(sch, false);
+		}
+	}
+
 	scx_bypass(sch, false);
 }
 
@@ -8951,6 +8974,18 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	 */
 	scx_bypass(sch, true);
 
+	/*
+	 * If a PM cycle is in progress, the PREPARE bypass was taken on the
+	 * previous root, if any. Take it on @sch unless scx_pm_handler() did
+	 * already after @sch was published, so that POST stays balanced.
+	 */
+	scoped_guard (mutex, &scx_pm_mutex) {
+		if (scx_pm_depth && !sch->pm_bypassed) {
+			scx_bypass(sch, true);
+			sch->pm_bypassed = true;
+		}
+	}
+
 	for (i = SCX_OPI_NORMAL_BEGIN; i < SCX_OPI_NORMAL_END; i++)
 		if (((void (**)(void))ops)[i])
 			set_bit(i, sch->has_op);
@@ -9941,6 +9976,7 @@ void print_scx_info(const char *log_lvl, struct task_struct *p)
 static int scx_pm_handler(struct notifier_block *nb, unsigned long event, void *ptr)
 {
 	struct scx_sched *sch;
+	bool bypass;
 
 	/* track the PM cycle whether or not a root is loaded */
 	switch (event) {
@@ -9956,31 +9992,44 @@ static int scx_pm_handler(struct notifier_block *nb, unsigned long event, void *
 		break;
 	}
 
-	guard(rcu)();
-
-	sch = rcu_dereference(scx_root);
-	if (!sch)
-		return NOTIFY_OK;
-
 	/*
 	 * SCX schedulers often have userspace components which are sometimes
 	 * involved in critial scheduling paths. PM operations involve freezing
 	 * userspace which can lead to scheduling misbehaviors including stalls.
 	 * Let's bypass while PM operations are in progress.
+	 *
+	 * The root can be replaced during the PM cycle. A root enabled while
+	 * scx_pm_depth is non-zero takes the PM bypass in
+	 * scx_root_enable_workfn(), and the last POST only releases it from a
+	 * root that holds it.
 	 */
+	guard(mutex)(&scx_pm_mutex);
+
 	switch (event) {
 	case PM_HIBERNATION_PREPARE:
 	case PM_SUSPEND_PREPARE:
 	case PM_RESTORE_PREPARE:
-		scx_bypass(sch, true);
+		scx_pm_depth++;
 		break;
 	case PM_POST_HIBERNATION:
 	case PM_POST_SUSPEND:
 	case PM_POST_RESTORE:
-		scx_bypass(sch, false);
+		scx_pm_depth--;
 		break;
+	default:
+		return NOTIFY_OK;
 	}
 
+	guard(rcu)();
+
+	bypass = scx_pm_depth > 0;
+	sch = rcu_dereference(scx_root);
+	if (!sch || sch->pm_bypassed == bypass)
+		return NOTIFY_OK;
+
+	sch->pm_bypassed = bypass;
+	scx_bypass(sch, bypass);
+
 	return NOTIFY_OK;
 }
 
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index 9fa3bc0913beb..226075280004f 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -1763,6 +1763,7 @@ struct scx_sched {
 	u64			slice_dfl;
 	u64			bypass_timestamp;
 	s32			bypass_depth;
+	bool			pm_bypassed;	/* protected by scx_pm_mutex */
 
 	/* bypass dispatch path enable state, see scx_bypass_dsp_enabled() */
 	unsigned long		bypass_dsp_claim;
-- 
2.56.1

