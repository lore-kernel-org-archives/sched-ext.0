Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798621378;
	b=P9BhewJ5dGp5E0y+O2ULmbYpt7JEqNmdff8u+qRcGvTCSdskknrZ/UqSK6doGP3xoL89
	 N1T3Bubudr96Zp1+oQI2fA4XIZjTwWOLHwXUUSbD8aULqzuv4odvgB7UOKR865uqLb+Sz
	 vage97cCmOcnYoAbS3EqnRp2qbHfo4oodzWhdZRJ0h3oReOFGw98iW4Id1pvY0HtEaTAD
	 32vqLHC9Qvm7EuiA3wfrw1GB4IGUQmyvUhm/uBlw6syqcDWXdPZMbjyCEtnrSVNNhOI04
	 eypJumvrBfgRrGix9GYnZlihVSsCjtmbWK+9LbRI9Aot2J8uS8fkwGxOVOjYlDoyR9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621378;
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
	bh=gpRgm79nM+PWrFTmdNRRhm3FEi+P/Tkiyzgd0C3nNQw=;
	b=Xm4+NaDIGI3Ii9aTQ7bR8sAWA/9Lw49QGeRfJOZSJ1XF2+6B7J8UgmYjGbHwXn8bM+ZX
	 Qxgge7LXdh78ror42/Cv1FHzK5yNiWEFmG0AAXsOuXhCjTaQVJG+eXEyHIztSXpzT5CNg
	 k/ohUzs7I1qfgYPrA9T/DWUuNCY6qi2o1y/y3VVAn/so/L/zkUarMe8wALnk55kMYiIpg
	 A61UWrz/ZSHTcs3QnZZ2UTG1ajRDu5SPR3sdOrCxuq8yBuU3AaXg9WDBqYNGQ4FcBtqYh
	 Il05t3JGunVcETapIdR70iZMjuIqUg83Tq20F4ykh+N+i3bMc43qMEx7kOLbXzGhnMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CISF7a3E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.44
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012044.outbound.protection.outlook.com [52.101.53.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9FD606A31F
	for <sched-ext@lists.linux.dev>; Wed, 30 Dec 2026 09:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CISF7a3E
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O7NM+o/YJF8TtZxDTlm5PctmeXDv4A93m7dQNmCbnD0u4NVK652N4gHhZDllel7nzWlRT1aicpReA+Utz+vRGWlxWNcleHsNmJsfkHZp5UzpTgdZeesIu+qWcQ6k3YnPD6KZe+6AFZ8ULuY8xrrh0A80OQjlspP1Tm42dnLAeAoY+61xumdg77RedKqRtcSxI1flqu7Mf6RpDbiQALmLRJy8f4K0v/EES0Mh8zqKkqMWCU0GJ54QY40txaiJaGUdPVj+KkV6TQjkqXwS7+1NIjL+ObYfC/R1jSekwByKKZhFI+sYdr5Dn2Alj6QWaPluQ9zujaPoGL2dn/oOzeUe4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gpRgm79nM+PWrFTmdNRRhm3FEi+P/Tkiyzgd0C3nNQw=;
 b=S6dLWbhUWG/xdi07DP02ZLtypHGlDQfwcT5HHYGsY8T6LLVEsYHzh8c0mLU/kw2JLps/o/7p97J17E7nFyVYirz6r/89TLmybgKdkbkUX5gG1QsQmT8qThk3pRrkjb0A0cdQKBG7zNm19bEks3FBJiRG/+C9naitoavM274Gdhe9RDKhz9GjmiBjYgEgP1JW9SK0mosfC87XXYPCLawd7FSEs987Aa6jt+ulfsgnT9I83OuDfpC79AqXtvNbpEI7KemaLKLGYZ2UKcWC3/ZVf4/bfUjDsvTptcW6Thao5AgE4NfZN6FZj9LQZFxoIkjPtFA27jKlOIgFOz9Hm9Xdxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gpRgm79nM+PWrFTmdNRRhm3FEi+P/Tkiyzgd0C3nNQw=;
 b=CISF7a3Egf+nrCPHICAct9pBbO/7v8XBPqD5pBJJ7QYtU+mae5gHrCH8vwV9hjb9gf46rnuE1qW1KTN981FrQKyvv7tibH4QLqNmJtJLyZ9T7i7fImWqJ5yOihwv6jsm6vtvqetZ2fJS3cIvP+OP0+iEkCB/7n+6pM5KawafoDK7l7yALo+gMsCunyPLVKNQ0Xc7vMrV88AXcR2v4gDsFWImHU7Ht777SXMQy+Tl3+GiE90dui5o3f0TVLzDU/TCbRYDTD5ocXum/nkEpAiPnJMxHgQff0Bh48qMpdKxqy5JtcsyGe6RX6DnKgt2u2/0p4LohWb1O3xRg4LwFYao7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CH2PR12MB4118.namprd12.prod.outlook.com (2603:10b6:610:a4::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 09:02:51 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 09:02:51 +0000
Date: Wed, 30 Dec 2026 10:02:41 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Changwoo Min <changwoo@igalia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 1/2] sched_ext: Check the owner of p->scx.bpf_priv in
 scx_bpf_task_priv()
Message-ID: <azTIsWuKF_7trgd1@gpd4>
References: <20261230003149.1272512-1-changwoo@igalia.com>
 <20261230003149.1272512-2-changwoo@igalia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230003149.1272512-2-changwoo@igalia.com>
X-ClientProxiedBy: FRYP281CA0004.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::14)
 To BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CH2PR12MB4118:EE_
X-MS-Office365-Filtering-Correlation-Id: bf7521ee-50a8-48d8-e1c7-08df6653aeb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|261021135927099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|56012099006|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	QVMjLF7mO61Q+5XNip/mSuz6W6M895Mye6vmKRQPOPsgrvPwimqlnfUHM4VIFOsM+dyexk/hAjeLnGMRuI9FbauFC4VGw/dtmamIm+qfmECnlcNU/UZ4AV2hCDImwAipjDJ2lshBHpDVABr2P8AUD9qBLgkwd0CmSlSK/FtcyBTtlrEeoLkMoehdUd7bo3/zsaOew4J3zyoR1I7DpfzrY7sER8IDfd0JOOqdbs4NSnHu8wulaWFUoY+fxCILAbqNKUij0MaPOCDDvfp6YWz2+LMw0w1xSMGgLTLBwki31HGpcVQnupxTZYqxCdxi8KFcyDCh4D+XLLeRzWDxBb0xv8x7epgclX61COnY3vpnYX1TUACW/Z2RqMRYLgA/8zpE3fhMRZpCWCRGL5N17MyOk1yuDL6TppFusxQv3cVaCA2PuYLznRlk0SzGNQbe4SSU3PuZ39/v95smD8kZfmhhMKem3zpDsIQAA6VjC++Xjt94knvv8lTDuWNy7TAw1hutlc9UbCEn5s084DyGUBnWLNe6kDKMfap6RnLY1NxgBapGozh6JGBXp4iHWMubVJ+yvGImaXVB11ykGphO3A4oHtrva1c/0+lwzsI0wYkboGRfS8jdIRsIwlvnb8kpOspmVZjuf4JCqhpxf8bTjFusMRZDaRk9vQ3utpj4mLVtbAg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(56012099006)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?biK57jjxRrHXLj5qAdgtd53AkAxmEeEamzaQzFUXvWghIG/b/R7o6XWSUUt2?=
 =?us-ascii?Q?mAgXbiZkGe7qRnyk0QR7gTDgpml15Xvz7ikT2fnAugmz/qnjskVa52t1oDtl?=
 =?us-ascii?Q?0kddsYEzKYSqhTcTRCIqnM59VSMts2rpslEmuuAT/hWn+9TlJB+cuSoWk6EU?=
 =?us-ascii?Q?HSlz7kClW0lwOYNmdmh1VT8fTXK+TmDwO1+Wyfq1X7gEbpbEZk1WE/6mmotg?=
 =?us-ascii?Q?0EGnA0hNAut0QF3t6CkB1XdO7uv/9lDzI8RTWutSW4JQgufHC/wk1gtI/ko5?=
 =?us-ascii?Q?A0wEIreUZ+Ad+TCa750Foy0HpDqumD5Qwd+egb9k2OXQcAH/vUuD4HYoOqXu?=
 =?us-ascii?Q?H4mkBeysCv0QEFk8NWscHZ0kCssKrjG/p0QGkyMogQGx+5Z4U41/P3Gv3xSs?=
 =?us-ascii?Q?Tz+3e492VAeTJTX/lTyWUzEyyByq0IGoJLIpCbZKRUuegBLR/KXjU/yvP4bm?=
 =?us-ascii?Q?rwTHqSExisEcTICooiSDNyYfPXrq+MdmsXXBkcN6iQKyJLVvJNQD7mI2akjO?=
 =?us-ascii?Q?fynkC42IIlRl+T3LrXnNeEnVwiUjoimdnSy8lHOk3K9ZAxv7GG/nd49XCGEN?=
 =?us-ascii?Q?o4klA/6jJbpanFz7KSkUwYRybD8xVxAot/uv5mI2toUZjtB/kQ2P7bxUS3US?=
 =?us-ascii?Q?KGeVEXQuo1t7Wj7Pjj46suPZBDrlVCdGxrU+KzQScc5uwIPJGRnMoQhXxZ9F?=
 =?us-ascii?Q?0dM+7YiZsKpGtCjMAIF0kLosQ6VCicvfcWrCiDyE94wrERp+aff4Prm9WwuF?=
 =?us-ascii?Q?rvoRnqTVnPpc8mDNSToCaufzyXZVNPc/RCtM736xjcAbMeV97llL+iDEM9UC?=
 =?us-ascii?Q?2LBZUJfYQlIJJBok/gC+QwsABHeuK1k5SNZQ9Zmobbg06JPHg6VIxjBCTZ4W?=
 =?us-ascii?Q?fqXwU8K6TGSP1ouQWMx64bJ0c4VoSXiJmY88cMUp/Jf3nHOsZmAowJEKS1TV?=
 =?us-ascii?Q?RNFu6R+ohGy5tr0hfD9BO20KzKi3FKCsGN/DWOSyx3Mi6oBk5XTHLme7sIFD?=
 =?us-ascii?Q?650T31ioViEdfk5Xn32iUU2NyncDsOaklz7/R6y7iMafebXnAdpHxXIYpj1t?=
 =?us-ascii?Q?lx/r3GyCeW2wfe9HYZ6FeWzvGGJe4CiQR0RGMj2erDt/WkNXFsTg1R1v2O28?=
 =?us-ascii?Q?jKV6UGA4MSEu1/mInLgsRGOAxsJ8zVePjuHpoiVd5Np8DFqf/U7lu1hOx5re?=
 =?us-ascii?Q?iU6PL26TZ8T8sJq6T/WycZ+d3QYSl+HxkFBdokcZPwVVn1IBfyBqUthezj0k?=
 =?us-ascii?Q?P538T1mkfW8KvenVN0UGMTGBrGsQEqmlGzIrJrUAOLfSiPs8tZPCNusu/RPn?=
 =?us-ascii?Q?+wMFJOsNH9cllXBBbC8e0YLbfZYxjMg3VqkTBfhySUvvarXI7ab9XmqO4puw?=
 =?us-ascii?Q?tpTc1JQdV300DRfq6RzSczPNfdXB9/sJEvmE689iJU1LbGgMsU5vg71k4ldi?=
 =?us-ascii?Q?uL0FMY5sz8Va2INtltmzhKAQbqjB4U3wUOO2iNGLj3AT3jx9isLRvIO1mcpV?=
 =?us-ascii?Q?IRZJ91NEH9GbQQpndfj+GN1P30tCUQAVhZMXXb8yQgi2lFlNOqsp5Wy9Nfb7?=
 =?us-ascii?Q?88PnbnLUZNYYBHh7v0TC26LMpLp/lmkDiWm1iCzS+oxBXOKuE7rGOXxyVp8I?=
 =?us-ascii?Q?Cp5EKXKwin+os6hxLqVxTAVyZv2vy6LAyYHwTyHLYL6WakQT5QPCSCqETFjO?=
 =?us-ascii?Q?ngtTF2hLamsfWP72RMoLyS23OxBdTBdkAEeKfchnOMKpevWN/92cqqyOKFS8?=
 =?us-ascii?Q?CYnQHA4JXg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf7521ee-50a8-48d8-e1c7-08df6653aeb9
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:02:51.3663
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l2r6kcotwfr57xUMwBkFkUsg58R2mC7+Eem5ipLZT2IebPYCHSWV40ng/5TGc3PKbvo9VNWQ6NlOjMYIQq/9Hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4118

Hi Changwoo,

On Wed, Dec 30, 2026 at 09:31:48AM +0900, Changwoo Min wrote:
> Commit b07817f20c61 ("sched_ext: Add p->scx.bpf_priv for O(1) task
> context lookup") leaves it to the scheduler to check that the value is
> its own. With sub-schedulers, a task can move to another scheduler
> whenever its rq lock isn't held, even in the middle of an op that drops
> the lock. This is too easy to get wrong.
> 
> Record the owner's id and a sequence count next to the value, updated
> under the task's rq lock as with a seqcount. scx_bpf_task_priv() returns
> the value only if the count is even and stable and the id is the
> caller's. The count catches a task that moves away and back. Like
> p->scx.slice_oob, keep only the low 32 bits of the id, so the three
> fields are compact and, where the layout allows, are read from a single
> cacheline.
> 
> Mark scx_bpf_sched_id() KF_SPINLOCK_SAFE. The reader calls it, and
> without the flag the verifier rejects a lookup inside a BPF spin lock.
> The kfunc only reads the id under RCU.
> 
> The reader orders its loads with read barriers. The verifier rejects
> load_acquire on a task pointer that is trusted on one path and RCU on
> another, as in a subprogram called with both.
> 
> The reader caches the caller's id in a global, read on every lookup. Add
> __scx_read_mostly, which puts such a global in a section of its own, so
> that a write to another global doesn't bounce its cacheline.
> 
> Suggested-by: Tejun Heo <tj@kernel.org>
> Signed-off-by: Changwoo Min <changwoo@igalia.com>
> ---

...

> +/*
> + * p->scx.bpf_priv if it belongs to the calling scheduler, 0 otherwise or on
> + * kernels without it. The kernel updates the value, the low 32 bits of its
> + * owner's id and a sequence count together. Read them all with the count even
> + * and unchanged.
> + *
> + * The caller's id is cached in a static shared by all programs in the BPF
> + * object, so the object must not attach more than one scheduler at a time.
> + * Like scx_bpf_sched_id(), only programs that can call scx kfuncs may use it.
> + */
>  static __always_inline u64 scx_bpf_task_priv(const struct task_struct *p)
>  {
>  	struct sched_ext_entity___bpf_priv *scx = (void *)&p->scx;
> +	static u64 own_id __scx_read_mostly;
> +	u32 seq, id;
> +	u64 priv;
>  
> -	if (bpf_core_field_exists(scx->bpf_priv))
> -		return READ_ONCE(scx->bpf_priv);
> -	return 0;
> +	if (!bpf_core_field_exists(scx->bpf_priv_seq) ||
> +	    !bpf_ksym_exists(scx_bpf_sched_id___new))
> +		return 0;
> +
> +	seq = READ_ONCE(scx->bpf_priv_seq);
> +	if (seq & 1)
> +		return 0;
> +	__scx_smp_rmb();
> +	id = READ_ONCE(scx->bpf_priv_sched_id);
> +	if (unlikely(id != (u32)own_id)) {
> +		u64 cur;
> +
> +		if (!id)
> +			return 0;
> +		/*
> +		 * Unset on first use, stale if this object is detached and
> +		 * attached again
> +		 */
> +		cur = scx_bpf_sched_id___new();
> +		if (cur != own_id)
> +			own_id = cur;
> +		if (id != (u32)cur)
> +			return 0;
> +	}
> +	priv = READ_ONCE(scx->bpf_priv);
> +	__scx_smp_rmb();
> +	if (READ_ONCE(scx->bpf_priv_seq) != seq)
> +		return 0;
> +	return priv;
>  }

The logic looks correct to me, but I find this code a bit hard to
follow, because the ownership check and the refresh of the cached id are
mixed with the seqcount read.

How about moving the check + cache to a separate helper? Something like
this (only compile-tested):

/*
 * Is @id, the low 32 bits of a scheduler's id, the calling scheduler's?
 *
 * The caller's id is cached per BPF object, so an object that defines
 * multiple sched_ext_ops must not have more than one attached at a
 * time.
 */
static __always_inline bool __scx_is_own_sched_id(u32 id)
{
	static u32 own_id __scx_read_mostly;
	u32 cur;

	if (!id)
		return false;
	if (likely(id == own_id))
		return true;

	/*
	 * Either @id is another scheduler's, or the cache is unset or,
	 * if this object was detached and attached again, stale. Ask
	 * the kernel, and write only on a change.
	 */
	cur = scx_bpf_sched_id___new();
	if (cur && cur != own_id)
		own_id = cur;

	return id == cur;
}

static __always_inline u64 scx_bpf_task_priv(const struct task_struct *p)
{
	struct sched_ext_entity___bpf_priv *scx = (void *)&p->scx;
	u32 seq, id;
	u64 priv;

	if (!bpf_core_field_exists(scx->bpf_priv_seq) ||
	    !bpf_ksym_exists(scx_bpf_sched_id___new))
		return 0;

	seq = READ_ONCE(scx->bpf_priv_seq);
	if (seq & 1)
		return 0;
	__scx_smp_rmb();

	id = READ_ONCE(scx->bpf_priv_sched_id);
	priv = READ_ONCE(scx->bpf_priv);

	__scx_smp_rmb();
	if (READ_ONCE(scx->bpf_priv_seq) != seq)
		return 0;

	return __scx_is_own_sched_id(id) ? priv : 0;
}

This also changes a few small things:

 - own_id becomes a u32, like the stored id, so the casts go away.

 - !id is checked first, so an owner whose id has the low 32 bits all
   zero can't match an unset cache. This would take 2^32 scheduler
   loads, so it's very unlikely to happen in practice, but it only costs
   one extra check.

 - A 0 from scx_bpf_sched_id(), e.g. in a program that isn't associated
   with a scheduler, doesn't overwrite a valid cached id.

 - The ownership check is done after the seqcount read, so we don't call
   the kfunc between the two reads of the sequence count. The number of
   barriers is the same for the scheduler's own tasks. Only a lookup of
   another scheduler's task does an extra barrier, but that should be
   rare and it already needs the kfunc call.

Overall, this is mostly about readability, so not a blocker for me. What
do you think?

Also, the current selftests (task_bpf_priv and sub_handoff) only read
the raw p->scx.bpf_priv field, so nothing really covers
scx_bpf_task_priv(). It'd be nice to test the helper as well (also not a
blocker).

Thanks,
-Andrea
