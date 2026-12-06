Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554458;
	b=E2/iYvRmlSXktO+V8IHMdqGSvcbMriUt+VWOXVtKfaHnjU3DSTsGzO6ECgr7MAQjEbmW
	 niKFrWxQ5IFKmZMXDAGI6AtieHBgtMBSyZHnUxLSBRVWjW0eQew8+uVJYaPQIWxDszPBa
	 UkVmoFBeOJ5R2/3sIGeYX8Kb+zCWxo77QAjMM+xXlija32gK7OUuDHE1z/znhyMVgEV4y
	 plwo9SHW6zSvtrdGjKq42gEgk8KO/lwXnglpsxX18qA0eG4G1u6azA3qwvxZd5NGWqNnY
	 ywZpDepuG9eglCFA5J7rgelHRrGhGAa5IF9B8ausqKciUr622cU6wtAtZhx/QH1Wu2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554458;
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
	bh=7PhlSKbN0dueOuVSTiQNoHR2vA7VcYFEa5qxHnwgrJk=;
	b=PEB+RbTCsg1mJS5nDdX1OtpRvNH6pM5Zp6qnTcEFPzqvX5E7SAkFzAFa4/ngTZT8NvBs
	 W6sKbzihJJjDQN8gr18H91gcux0Sa2tW58gop91tRaAEypGQd+//TQ4YksWJyGMG5gFgz
	 N8dgD5aD93o1J2uex2Lq3MFkDw/PJ8vnvP7DVwC07sdeb2/UpNWGiGcxt353hURS9iKRP
	 ALC7yZ9tSt2K+c5Hnu/6KE89DogwMh51Mf1ttZI3S02gxE+evfcZHwvdQ37QLyBfcOxHv
	 gBfP+qiJAeZEgp6b3/LAZPCBFoNTOsw84E+qAPUX/oEMnRMRZ/a3acx7tZPSWY97ZMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hKjc6Cqq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.22
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011022.outbound.protection.outlook.com [40.93.194.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFCD606A321
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 10:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFCD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hKjc6Cqq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fXPflp3lgwNUHeGZuCokNDPx1P3V05a9Y3t/C0QBC3tWJApYxLF0FD1cXySmDUIzM3Blxgnk1bWiexqLi5/BDsyA1OBhydOAWsQ43Hk8VMyUvL0BjpMfiZd4XEkHYvfzvXMJR0XNw3m89yq0ZUx+WRNNp9ibd8k9l7UjwOiYF0WH0njyyYrMpY2a85p4Qth+1Ww6POtBV4OT0uoQqMiwkeDaYbSnJvliqo+PZ5xHqjfodbxCLr8tZ7jhrXuq6greccFc8oazyO5DWlXhJmR9mhM39cQHxX94l6l9Nfy+HETd5W/CY6dxjcU6Z3oqBhCySA/8IBfXv9gWWWeWaPd95Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7PhlSKbN0dueOuVSTiQNoHR2vA7VcYFEa5qxHnwgrJk=;
 b=WwgQZMB7uldw6feFR/jTwlW4UsOSo8GKjpZuty6ukV+XJZc+7+Hz/6VATt8Di9WiE6DPcEV/i3wK2+hmgMBYH8LJAH+80WCuGbOREHFUAzfpIcsiy6n/RV4nqWpsjpHz8YY8JhOjewRu+VgwOnL0tHLcbGWRiYQmJCNT1c6qPgvs4lAzAhFNr8fEMqViq95S+Gg5KlCYO+c/l8t2NGjtacC56RQrq5k51f0NHzVv16HZAybTCJYtEvuSKGTdFVQC7avgZLK/dZIybkXTvBLfB3auoJQV/N44OZZZYdbW46a4E//DbJYniKAVlysWDdA8tkW+6d3zLPVmJ26NwEG/BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7PhlSKbN0dueOuVSTiQNoHR2vA7VcYFEa5qxHnwgrJk=;
 b=hKjc6Cqqw7ZfwcPuItp+F5M3KtwWuGmuEdDf9+vWO/QmxhyG47Dn/IJH0CrFtPNGaJjkxdSblKxjK3Zew86zzgMg7nhaP2MLCl0RhNPmi3RJisIF2XH0VaqIkCuqU7KC8FLilu6NC6nfEARfAWwAlPnQkKaqgqSn0Rtr7CZTvy2eHXgO+r4TfOsaodxIItw97uApf9zy5Y35718IPCFdnm5885h1dKSeEDfvSSWXoLcTZLFZx/sX/dcSgCWWrPJiB7B4Rgr4PctoQtGMuESps27Y7/rxSOAQ6IPTbPRpWnuRFFBP9h/GE3bPZxOTWo4qtXzsjqhciTKitb41FC5/8A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by PH8PR12MB7255.namprd12.prod.outlook.com (2603:10b6:510:224::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 10:54:12 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 10:54:11 +0000
Date: Sun, 6 Dec 2026 11:54:00 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Changwoo Min <changwoo@igalia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/6] sched_ext: Add scx_bpf_sched_id() and
 scx_task_sched_id()
Message-ID: <axU-yNX826E2RNzX@gpd4>
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-2-changwoo@igalia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206053728.2026272-2-changwoo@igalia.com>
X-ClientProxiedBy: MI3PEPF00007537.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4c9) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|PH8PR12MB7255:EE_
X-MS-Office365-Filtering-Correlation-Id: e18a4479-80df-49b9-7f0a-08df5387422b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|4143699003|5023799004|261009223027099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	9A6nbsHVKkIlQWksyW5i5ksDwBhlaFSBgTWhySFu+ZNE79FQh273ntbt/Tv/A0Kjq2lJL26fh2EMj6xGEqfBhDUZZE+NiMeJn2Q75bJgyZpIzjejH0R3xN4G/c3CMYV1gQRNBh4wa8ATCL+bdmq5YSjvLdMAGYsnTaEf6I4kfmzupJx55Sx7a8uFs9adas/74wQdgx+1CxWV/nCS2viI5NKePx/oDjPvyUjBecyS1FO+Lps91rVhLRcWAzaFfvek9R3Swpk/X2HrZxjQkJJ+LBTBct5TKF5g0FShsPrAJUjtG9vAP1E14UmTzWHGnYzxc1kOPBiXkHp3FhxX9Uof9PvlIaNovs+BfR5fvrmWLL/RtUdifRYTFPt5vUzNDcFGsTrp9weVPzER803qegH3kLS8YvzpQ0RTT87tryPzTk5VNbYzsUhPAGFOxGVz3N4u7P9U5rFBm9+fgYGRMzBjRUe99PZgQYXEyvknFlHC5Jiub3YLrMi84vett4kMxSBenVLNsZmM9/VgWIkCI8qh/8HaIixUpO6kfhsBaBA+CtDDnYl/71xNHSL3t+CPSd0ryNGoWMXRYtbLuPYtMqDh5JVZ5YW/9ymfLr5BdrDuXoWAz1CsI3Xm+80+2vzeErfYeT14qKjxiJ6f7ek1Ef2gxv5riRz59+5P9yAfE5FgL9s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(5023799004)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?48caeet1LY+zLIZsKdXr2ZYonmuIYNMpraObT/aGafw4AmYdSI0JjuKDEKAc?=
 =?us-ascii?Q?EgCoBs9K90oJXBPcAxz8Qzt+E6AsvJXgt+LmE0xS04IMfMt7xeJu58CfZ7KU?=
 =?us-ascii?Q?d4KrJgN1+2dVUj9wqaRjByAIPw/d6yfAndnnuEMbk2a0E/4IB1U+WEpcSW2l?=
 =?us-ascii?Q?m4f8Fq5ziAQlcqP91DD/BDy7nEOJ2v3K3we+sEjw3Mj0B+rhSRdTJUXyNcAm?=
 =?us-ascii?Q?t4BhLUa1cKe6f3cOHvdl2q7080ML1uL7SJRRCu22O1ZqqnZcsZnZugT0OhFV?=
 =?us-ascii?Q?7gW2zn3qdfP/TFZ/mCm192t6XdrpExNkoT7REOgLLXU5bVRr7JwvM6eXMWP2?=
 =?us-ascii?Q?8tI2UUaI3TclYxW5tzH/gj8r3dOFGCT85uuEfDXse4npm6Ti+vQmBZG7DAzt?=
 =?us-ascii?Q?Am6IYlFiCJE+3MrtIRtA/4hv/ncbu+W0xngX32D6wyoOHf4zgiyuxpmyPjD9?=
 =?us-ascii?Q?RsQgy0tuGueZ4uCgYAaWdNl/qa0csugInbXgK3NJLd0VZCYD2qUKzWBcUptz?=
 =?us-ascii?Q?qMsLaQGGehG2e9YbNUXKbUHCVbnBrn51EE06onXy2QCxjEpclMgnHbpHAy+9?=
 =?us-ascii?Q?kYzKWEwr23uAAjCZ9lUMqxHyTXKAU0zHmiAoAQYpmyD3r/cO9FhlYRHs+dVN?=
 =?us-ascii?Q?HwmA8sNNP2kg7cyJgtvX0Kb0QJDFTLPnfL7xXSmih3toL+4WRFz+w2i/v3+t?=
 =?us-ascii?Q?T6hFcTlqUqKLnOJhZeGThdKuv1XJbo5ZVVx3y3Sytft9nbfUm/6cyRkMRyY5?=
 =?us-ascii?Q?QJREoguiYHFebfRIw8oAPfJ2dztaVj36HvLuC0flz01qLHDS8wHWXiVRmgC1?=
 =?us-ascii?Q?iNxtdbVCadw1gllT2kR+6mDREGCATr9PjTxQ5Im6B1n4zg670ScyuNwazd+7?=
 =?us-ascii?Q?oYgT0bEYEG+hkzzbQt2gQUs/nPZLRDqTju1qwphte0iWn9I8wDnO15OTOdPn?=
 =?us-ascii?Q?i4nLI1c4kumAgdpNNxIZ46kXj19IgdYWNabU6xXN6b7QRITK9eBWhSt/6Q1D?=
 =?us-ascii?Q?uQY6rrf9JKi4h9nYDTlUTDhslZOCIgJSff42YsTvnQEjGDuxjqcjyn46yjaM?=
 =?us-ascii?Q?TQS9g5Pq/DDXe8dCNPzbCL0O87+NYmZNE/Q6YegpGU5mc802+PBv5eaWsnvz?=
 =?us-ascii?Q?3FpStl26k1m237oUhI2r+ivOnJdZwj100QPyVDxGYF/2f5UJ2JcRwUFzXCff?=
 =?us-ascii?Q?ljKrWDH+IiW80XsAeDDTGvQFv7PymwWDMLwH/12pfQEhETUwPKhj7+0UK/x4?=
 =?us-ascii?Q?EILVnD30lzZnqdGMVVHZHsKhRB+pr47YQBzvgpoxvX/4IjPZ6uIzMDT4OhoP?=
 =?us-ascii?Q?a20ebyT1tWx/ZtfwCTGqhXsnhOgOZ/nTszjICqeweju8kI68/lvnH3Vh+GCF?=
 =?us-ascii?Q?sprfr8ext0I61E/s1/MdVfHkXZkjoVZHgWGCLxSecE8TNnFZG1Qz1zSGZCYX?=
 =?us-ascii?Q?cMMmFeuGnKTv8LLaYzGoI4lezDXUDEH4U6nzEVqeVmQ5Kfwpahj/WyP+9jEk?=
 =?us-ascii?Q?AEXBCZDlUDMnNyRXAZE+bBKCvS9J0vrIxRM7Icfnz55I/Iw+kuinWoWzV5ZH?=
 =?us-ascii?Q?kijfDK9iVpTNiR6yg7Ke/o3VEZsstXV9ebKGsRXQPn68HMYzd1tP1eN6hkgQ?=
 =?us-ascii?Q?07A8uuy8tqOXC9LAeTCH7a1GAz+oKwhusbYSgBwnARS3ERWa2vZjgQicPlTF?=
 =?us-ascii?Q?HaI9Eu98rORCDrLglnfTb3CBJ6sBaP9sl4rPz5FJpA2NaXcwy2B9+ZAFgjod?=
 =?us-ascii?Q?JWdBxf7gqg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e18a4479-80df-49b9-7f0a-08df5387422b
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 10:54:11.0622
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MyKOX7LvGCXv2hxYAAD8sATo/AJFVJM0jOXqJhSGqudSbO6pLDGXL/YChq1k+zKYwl/s3RAgIuMVBsAX0nSihA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7255

On Sun, Dec 06, 2026 at 02:37:23PM +0900, Changwoo Min wrote:
> A BPF scheduler can't tell which scheduler instance it is or which one
> owns a task. With sub-schedulers, a task it reaches as a waker, from a
> tracing program or by iteration may belong to another scheduler, and a
> value that scheduler stored in the task means nothing to it.
> 
> Every scx_sched already has an id that starts at 1, increases
> monotonically and is never reused. Add the scx_bpf_sched_id() kfunc,
> the calling scheduler's id, 0 for none. Only the kernel knows which
> scheduler a program belongs to, so it has to be a kfunc.
> 
> Add scx_task_sched_id() to compat.bpf.h, the id of the scheduler that
> owns a task, 0 for none. It reads p->scx.sched with CO-RE, but only in
> INIT, READY or ENABLED, as a scheduler owns a task only after
> ops.init_task(). Without CONFIG_EXT_SUB_SCHED, the kernel doesn't set
> p->scx.sched, so the helper returns scx_bpf_sched_id(), the root's id.
> 
> scx_set_task_state() now publishes the state bits in one store, as the
> helper reads them without a lock.
> 
> Suggested-by: Andrea Righi <arighi@nvidia.com>
> Signed-off-by: Changwoo Min <changwoo@igalia.com>
> ---
...
> +/*
> + * Id of the scheduler @p is on, see scx_bpf_sched_id(), 0 if @p is not on any.
> + * Unless @p's rq lock or pi_lock is held, @p may move to another scheduler
> + * right after.
> + */
> +static __always_inline u64 scx_task_sched_id(const struct task_struct *p)
> +{
> +	struct sched_ext_entity___task_id *scx = (void *)&p->scx;
> +	struct scx_sched___task_id *sch;
> +	u32 state;
> +	u64 id;
> +
> +	if (!bpf_ksym_exists(scx_bpf_sched_id___new))
> +		return 0;
> +
> +	/* A sched owns @p only after ops.init_task() */
> +	state = READ_ONCE(scx->flags) &
> +		bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_STATE_MASK);
> +	if (state == bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_NONE) ||
> +	    state == bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_INIT_BEGIN) ||
> +	    state == bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_DEAD))
> +		return 0;
> +
> +	/*
> +	 * Without CONFIG_EXT_SUB_SCHED, which @cgrp comes with, the kernel
> +	 * doesn't set p->scx.sched, and the root is the only scheduler.
> +	 */
> +	if (!bpf_core_field_exists(struct scx_sched___task_id, cgrp))
> +		return scx_bpf_sched_id();
> +
> +	/* Sleepable programs aren't in an RCU read section */
> +	bpf_rcu_read_lock();
> +	sch = scx->sched;
> +	id = sch ? sch->id : 0;
> +	bpf_rcu_read_unlock();
> +	return id;
> +}

About the sashiko report on this one, I think it's mostly irrelevant in
practice. The doc already says the result is only stable with @p's rq
lock or pi_lock held, and lockless users are supposed to tag their
values with scx_bpf_sched_id() anyway.

That said, the !CONFIG_EXT_SUB_SCHED case is easy to close: if we move
bpf_rcu_read_lock() up to cover the state check as well, the
synchronize_rcu() in the root disable path guarantees that a reader that
saw an active state can't see the next root.

Something like this:

	bpf_rcu_read_lock();
	state = READ_ONCE(scx->flags) & ...;
	if (state == NONE || state == INIT_BEGIN || state == DEAD) {
		id = 0;
	} else if (!bpf_core_field_exists(struct scx_sched___task_id, cgrp)) {
		id = scx_bpf_sched_id();
	} else {
		sch = scx->sched;
		id = sch ? sch->id : 0;
	}
	bpf_rcu_read_unlock();

	return id;

The scx_punt_task() case can't be fixed this way (no grace period
there), but it's harmless, only the punt target can be misled and it's
already bypassed and dying.

Thanks,
-Andrea
