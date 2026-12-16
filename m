Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460395;
	b=evoSngrPxIbhPYYNPhjK6h4A84wvc1pqVcQ4vlRdu1+rbCWPNAERBMcpGSNdYo3hw0OT
	 ojFxZ5ftNQfkszprHYcqFTf+q+gmv4yiWeY7Xs0IQ+CVWwVVvhykMZ9SKUqHXYCGDJTa/
	 8HU6gp/IddBPfS3qrFzP7UBjhNdNxK/n8VuCMz6qKnr9iNcqm+w8M21h/0Zpl6xG3uOnD
	 FSAtxaklUhW9IIJR/3MibaZl2cG8NsyDuT7vMbN9kwsO5I+7TKQgGMN+YFB7RGtJd5HAf
	 61VgnIUdfOsiwhZOZui61lx+f2ZfyBLzbTbnzQl9yY5aOys1hJY2gC41ViDbkwZ+vVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460395;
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
	bh=AtyszSGbv8phviZoYn7r4Ws3kjExoWe3PHVhiF+2utQ=;
	b=Clwn79XUP6nM9rVOlWk7GI9jNqbbympmbiWchWomP1lMIYNCMuo0gGg/BEO5utVhGKU9
	 RXi7R5BkyrzccwGh/mh/iFcD7rOWoRTlbQEZf1nQzN2sYhW4cVpT7Yxd9Rm98BId25Og/
	 jeymaU4+19kHminu6Bfri9sIyqQMusm15Fsc/yz56IGtnWWjv3QpRkb0TD/SMKGMbBMdi
	 PslV3avu948xRP1wPEUNNCgaEOpU2IOXhvO3G8wKWAA3C/A+LVASHRiroXg1HgTn2Dw9B
	 IW6YZv5La38uB03pq0nY4Z7CoUliWpqY504PR8ub4yj1lbe8Awb34+eonwexN6RupXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jBtctQ+y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.40
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010040.outbound.protection.outlook.com [52.101.46.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D996A606A321
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 22:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D996A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jBtctQ+y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W4DEwO9g7TLXBibg05guhMwETCQzdb4omWyTeIIbinYtcZUaXuFJHWLXVffQYkXr/x9LiAqR/wQe/64Ppp7korWKSRUBe5864/qwHF0gTE4VidiI+6mSqVzZEFWBhMnE4r4yHmfoBdcf4KA7lZ7IQzk7GHSfqxORr/6gkl8QuPtEZYCeipIMjhu6qqNJcRYXiAKUAmswDrg5hIT07qHK7JEQKyOevORB3hVggP9h/Bbvyik9DAUX90dFSlIcO6nGm361Dhxm8GFfeDcpASAlplP7juBswPEPsHOCCF05HLQMoAOhWWft+GHfEXf8VLZj03nCnQ5KOCjJvlDOMw/1kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AtyszSGbv8phviZoYn7r4Ws3kjExoWe3PHVhiF+2utQ=;
 b=F0iRv3noHE9FD8g0PQzVqqCLsNZA/KRpeGW0b8PVE4xP+dUYhl11Du8Fn7TzvniCwg9lahGJI6NNBFriRB9VSwfkgtIhW5O8oYjuZNiHvd0ZY7qcaBtpLSfc47P3Vz/r0nw1eItmR3z1I/jW42sAFz7w8QxNHEPaART19yKGq4utfNztNIOBB3Ta/vsv1WpRzdWC6k48qPfHJOvRTZQyJCzrtzGJfKYKxpn3IOz0Mj2N7Xhp1/sGSHFTG1Ys0LtMPhhfOv0pcr9arw42TI6Gl0zdfxRPJwT/6vSMZZ3ANUw84lQ6BwGswtsCZhCGWhw5smWys8//1jqzNuUgNnAtmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AtyszSGbv8phviZoYn7r4Ws3kjExoWe3PHVhiF+2utQ=;
 b=jBtctQ+yVtOTdcvSS8xPwZVn0ZZtRBz9krdeggkUIpuc6WyWOkOlE+40See6+5Ge3o9KdLs9NYyj04hjc7+MIfCp6eHZZeCrnsjU+91Ix0QZHocnksdrb+tFotYHRtK3Q8FXi1bs50A1MVv7JAfee4muKSM+IaDl9vnenDlW9JiSscWNBJ8/noH+vNnYSBNaDrW4NCsllUXevGxB+qggOAKa88rskTacNjA85f+HgXtNKK+Sq7JSnv9WnlK6epX3qKHrpbI9gHzQO8b8mPGUhWVN7mFVUyfb1W4Jikori+9TAVAAZN+lP2/9NYIVMkrQBFX9NPvhZIRBdlihW4v91Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by SA5PPF9BB0D8619.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8d8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 22:33:09 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 22:33:09 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes] sched_ext: Keep the PM bypass balanced across root replacement
Date: Wed, 16 Dec 2026 23:32:59 +0100
Message-ID: <20261216223259.2578255-1-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1PEPF000015C2.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::64d) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|SA5PPF9BB0D8619:EE_
X-MS-Office365-Filtering-Correlation-Id: a7f56246-a1a0-4bae-3214-08df5bc48fb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|56012099006|6133799003|3023799007|261009223027099003|18002099003|261102123227099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6iRw6UU/XwWlB9OxTJxem2RvT4EhD9QdUl8hXAPJVqQkZaaJ1AHMkDRLt7NvNQyXbGRSrpGH3mLC2FFeseSSwo1e+7DHoDAHU+UYNBXMYR1qweF7yTfC6V1ZBrF4i5yB+KTcijf/SbnCwSYtIEYt9f7uK3Ck1VTOgmW0TnfV+jL6jlFCdRQRNxvu+5dBD8AcztIjWp1E1vxqU0DWzx7kJMyYUH+UsuEt0qbKsYaRbgOlXFIUzBrhUyMlegLiVV/slhrpE5Kpkxeo/TVVm1MjCe5nYkfFGvvlQ1niY0owkEVD+gU5BuZkfpOsYJGbRPcwyMHRGi+yNMWhPntO97eDI//kiBURKNSygWv/LzemWMhcTXA63HSzuv3xkd/Ip95iitxxuPQdYKspBGKok0+Mjbe/ZsywDDkZICmqgzRikoE015X7P8yMIdVO+MXoxVmH4o3sPWHUv50YElHGE9as1GcwlqgSaCjMpINTwEb/AvrTYGf3LEJvJcU42GwzM+TLGBVoVoNco1hP91ahXY/lUk+wBtBYDQcyt7gV3csGDsaGLz+SmNK6H2kij5QZi4faanW7zqkpX57Cz6toQEa1tW6x7XmqYkEyO61vNbgf/hWvyZ0L7gtZi6KGv0QWHl4hbloKPELEhjChHMbiJgPmyrEw7ycxrSgj23KU1/fL5SY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(56012099006)(6133799003)(3023799007)(261009223027099003)(18002099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pmCAhNIsq3JXl1xA7Z2QkpBU9xMBmvfPiA4bI+LeQgxwD0VYo+yQs8me8Ot9?=
 =?us-ascii?Q?KxVg+3QYz2F5VbsoReh8DyejOiC436H4uFjGkNpRsW3mUJmTpUp5TP06c/Kv?=
 =?us-ascii?Q?HBoYhCCyvnuEuQHeGvI03pMCxnmGFSqh3VnlaBa6ZfJP2h0EIeF79fAMBK1Z?=
 =?us-ascii?Q?Wgcbwx2qGXsLxZKG0WrIYAGh9eJvTHG6kHxilTQFzSORGHe0jbXFDNpBnNYV?=
 =?us-ascii?Q?/vj2EqG9zxquaxXqgSGJjlPhDlEIm1BO70S4KSb08uhQhgaoq8jh+Do0itVU?=
 =?us-ascii?Q?OFCMcX0eAmrKJu0L+/VwhahJgitBsXzuaw/Iyk6et6LzJB7/wewM/1toswuF?=
 =?us-ascii?Q?qgXovGm/2tVKlNmHl9EY4QlhWlXw/0s/g4W3pa2oxdTi+wcfazh8R/JBdIxh?=
 =?us-ascii?Q?kU068de3+u/VVpme7EpjnvnzHy63Y14fzme5X9a4bpDYUFeygGefrmTyt5zg?=
 =?us-ascii?Q?Zg0bno91sYokHexXDp+EfImII/KLuYd1Nu2WHpxCHmORC5dZTJCemGqn6A1e?=
 =?us-ascii?Q?6wj4Mc1W61/xiy5eVfO/m33XpQLGk5MxWuTylEZDdh+BEE16LZmlUSm2ErK9?=
 =?us-ascii?Q?sxvoRNJHO6CmjT0B78rFHb3PRD1nD7378yD/ou8HoRSVKvlOHX8Q6nWWKQHM?=
 =?us-ascii?Q?q8yJDTMYqKNXtgnIPgO8UXeaZdq0Jan2bFspG9y2uvF5NUQvpV2Z9iywZQvP?=
 =?us-ascii?Q?agh/dVvCNvU1OkPnXLIp3sPzZy4SHxJDstcOI1qmzPwP2/3GXjoYu3s26J6T?=
 =?us-ascii?Q?uizoEovdKY1Keya2a8uFkSQ8Y4Auhor/gEY47ETNcIsNEgoyFUMS/EmZMgL4?=
 =?us-ascii?Q?lCrcG6llslxOMeSrWr7FZPNmF/+w7jybTiQf/cPc/E0EVuCixIeGTN26RDgj?=
 =?us-ascii?Q?Z0Z3LK0DBCZpsRhOoCobMFrRk3jtAQN0eRI762DccD5Iqb1v3Mk8ahaIvAmK?=
 =?us-ascii?Q?KTodU9e0XUSv+0arr5VpiF5QkyX5RvvXOxAAG2e+uNQWv1vLDNwqEsE180k1?=
 =?us-ascii?Q?zH6eJluWqMT2qCdoYiT0KJGB5N1kzGTFrWkjohcCFc33YkJCdkiUoyN+0v7W?=
 =?us-ascii?Q?yd1cPt2NtiQ0tkouTAeiZEvdzgAXpbSczMij37za6pV8KUy9TPs8TeSoeDrT?=
 =?us-ascii?Q?ryiiE9SlSqNBGq54osBGRU37INJovxh3yQofzitWWzzsarF+ZWxNarSlQ/Ct?=
 =?us-ascii?Q?wnMkGz9eRBaDA7kZEwlvrXuBOguwiq8wxm19J4AulHLL7qJuI66ezMbdchyV?=
 =?us-ascii?Q?6Tykdhm9PRWISUNHaGhdZC9+Z0bUi2OD/XhOX6uMTzIPxYMuL175K3OLp8Ui?=
 =?us-ascii?Q?yZRAxzO/4pxte10MIQIqY3AK/pYkQVO2FcPAgI2Qa7Rq+QgItg/4KqvucFcW?=
 =?us-ascii?Q?qqye2lj+VFz8JH88j6yFahCBEX4LDuojPTwWaLOtiPXTdKRe+6510E9LrQIr?=
 =?us-ascii?Q?O9FWWGGcO42fYluxY5NFUUNnZyJlG9//Hwb4L/Re7WPBTx9pzO2+Ba09M3Bm?=
 =?us-ascii?Q?yznFM0yh0lEimhpXV0HMLp5wFmPUnK0sm/fYi9jo1ik/AbR3dZKj6ur6O99u?=
 =?us-ascii?Q?hslPGosMpiwg1RCPPpVIModJBEV9tqTHrXGae33jzduOI9Pv7jRATlq6+Az+?=
 =?us-ascii?Q?u4yDeanHPZi4Ed9dWfw9xa5DM53RWvXiiUD8qoAWsLVHxPvWNDGXfHBEY4uA?=
 =?us-ascii?Q?USrXKXtanr1kE377EXbLTwb9I41u6afVSoijsBjELmSTmj+UvcP8ow7EJBkb?=
 =?us-ascii?Q?KfuMWqNEjg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7f56246-a1a0-4bae-3214-08df5bc48fb1
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:33:09.3996
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CcFwCHlHGyeyTRQ1nIyaEVVD7alAoy4E1nPQsI1EG9NVpm2ADF5qpt63SYxkb46r7OzbDBDqP0eDLbEGPNwHcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF9BB0D8619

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

Track the PM cycle with scx_pm_bypassing and mark the root holding the
PM bypass with sch->pm_bypassed, both protected by scx_pm_mutex. POST
only releases the bypass from a root that holds it, and a root enabled
during a PM cycle takes the PM bypass right after it is published, unless
scx_pm_handler() already did. A root loaded mid-cycle thus stays bypassed
until POST, as intended by PREPARE.

Fixes: 5c8d98a1b4de ("sched_ext: Move bypass state into scx_sched")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 kernel/sched/ext/ext.c      | 49 +++++++++++++++++++++++++++++++------
 kernel/sched/ext/internal.h |  1 +
 2 files changed, 42 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928ed..9fd8ec511943d 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -133,6 +133,16 @@ DEFINE_STATIC_KEY_FALSE(__scx_enabled);
 DEFINE_PERCPU_RWSEM(scx_fork_rwsem);
 static atomic_t scx_enable_state_var = ATOMIC_INIT(SCX_DISABLED);
 static DEFINE_RAW_SPINLOCK(scx_bypass_lock);
+
+/*
+ * PM bypass state. scx_pm_bypassing is set between the PREPARE and POST
+ * notifications of a PM cycle. The root that holds the PM bypass has
+ * ->pm_bypassed set, so that POST only drops a bypass that was taken, even if
+ * the root got replaced in the middle of the cycle.
+ */
+static DEFINE_MUTEX(scx_pm_mutex);
+static bool scx_pm_bypassing;
+
 static bool scx_init_task_enabled;
 static bool scx_task_switch_enabled;
 static bool scx_switching_all;
@@ -8951,6 +8961,18 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	 */
 	scx_bypass(sch, true);
 
+	/*
+	 * If a PM cycle is in progress, the PREPARE bypass was taken on the
+	 * previous root, if any. Take it on @sch unless scx_pm_handler() did
+	 * already after @sch was published, so that POST stays balanced.
+	 */
+	scoped_guard (mutex, &scx_pm_mutex) {
+		if (scx_pm_bypassing && !sch->pm_bypassed) {
+			scx_bypass(sch, true);
+			sch->pm_bypassed = true;
+		}
+	}
+
 	for (i = SCX_OPI_NORMAL_BEGIN; i < SCX_OPI_NORMAL_END; i++)
 		if (((void (**)(void))ops)[i])
 			set_bit(i, sch->has_op);
@@ -9956,31 +9978,42 @@ static int scx_pm_handler(struct notifier_block *nb, unsigned long event, void *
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
+	 * scx_pm_bypassing is set takes the PM bypass in scx_root_enable_workfn(),
+	 * and POST only releases it from a root that holds it.
 	 */
+	guard(mutex)(&scx_pm_mutex);
+
 	switch (event) {
 	case PM_HIBERNATION_PREPARE:
 	case PM_SUSPEND_PREPARE:
 	case PM_RESTORE_PREPARE:
-		scx_bypass(sch, true);
+		scx_pm_bypassing = true;
 		break;
 	case PM_POST_HIBERNATION:
 	case PM_POST_SUSPEND:
 	case PM_POST_RESTORE:
-		scx_bypass(sch, false);
+		scx_pm_bypassing = false;
 		break;
+	default:
+		return NOTIFY_OK;
 	}
 
+	guard(rcu)();
+
+	sch = rcu_dereference(scx_root);
+	if (!sch || sch->pm_bypassed == scx_pm_bypassing)
+		return NOTIFY_OK;
+
+	sch->pm_bypassed = scx_pm_bypassing;
+	scx_bypass(sch, scx_pm_bypassing);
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

