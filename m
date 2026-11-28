Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795895170;
	b=jzj3Pn+Gkd6rXtuDyRQ7HQUSuQFRNEST3ClZvAQ4z39kzpda6c353ewQi/L1YtIXGeXc
	 oQ60SiO4RPFiNPcWkwLOKuNRVLOV7RAfUmDfX4KyGqEHhgPnkQ+pNFbuW5vpXpXPcNLkH
	 z1cCd0SCJsEin8bOOfGUy15ZPbwsC+oF+HZNzOlCrhThae1N+93XO4Mruw0qeQ91cujby
	 g0Afa0T6ciHG7n89Q15bfKQqaO0+c3xVOCQ0MJpm4rE2P9bxFqX50imPT6uTpwS0yaiSg
	 Vu67qMKeTXLF4NjV0tL6IKS7LsuljIefvA3MgKZS0WW5WFvZetq9rBsyNjZ5zIxxe3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795895170;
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
	bh=W6kVslVoj8dc8uBOqYR1qxlSL/aJJsoVhSLh+/Atg/4=;
	b=PwcOXu60fvXvN87mJxi2VY+lW2mAWFGXsz6/ypfjULllt4eo1CnnR9zmov6+7abHamdS
	 TAp/ji2rZ+8jWQoSbzGNnuByitZUM5BHhAHeHfYQUpD3udOfZlmg5ZmtpQ/X+09rJJ+6X
	 5o1gLiPXAai86QUQiv6M5oB+0KZYSRgS1zMI+9Uc8I+ccYcXIi4dSn+IUBpuH+SCPbI4v
	 4oi8iOJ9JGZR1SVRkZBCh+gRCchsz49HoJ9hQfO7n5cpFR35va+EqecWAKuqYrBSKJJns
	 /2JbyOAyJdVQKribUwPTRDk2k33FSBmISouP5ow4JqG8fKANw9zgE2sRiNjc9X9WJNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O4y5dxJG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.14
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012014.outbound.protection.outlook.com [52.101.53.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DC0606A321
	for <sched-ext@lists.linux.dev>; Sat, 28 Nov 2026 19:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DC0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O4y5dxJG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N82JEJ24g/HHzbLZxdaaqSVYK//Au50zEsw4MjYp6xvr3n7r5BWkVeQ6REwkxgRdyYb8LuW527qpb3azLRZEgKsBOHvMvdFCIIGWh06QKCeYnuhVNZLuDZpoKgxfdQrucolJuujoqsL+yV/yZW8KSzeewoVIAVM5VV4PXdT+U1nsJwlOudHs0jGM4xjbEqh2ScSaSjR2teosATEagpX2NRcrZMqBxtYps3AFjgpdLlERZSZ7fxU1EFPfuP5HjANzhQiPk2RNBT/3TmNILTT7SnVMPr4INzQ+nqUpiE0fn/ERiZM1bOLsyX0uMsd6kKpa49nRutZoxlERO5cN2mWlTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W6kVslVoj8dc8uBOqYR1qxlSL/aJJsoVhSLh+/Atg/4=;
 b=CeL76xbKvL2X655KAkvB9We7lH3pQtck8In001b6KAOQleSuKFYk7n2KpCYvUDdc7QyrXddORgCOP9iMLs1hixG+cssCmi3Met8i6B9d9zbJaMMHVufc96KDeE7FwBuwv1i71NHO/3wqV0ydlS7LTzK3YSgBe45L7UAaYyLrGVC3o5nIc7MZ8iNC23VaNcJqYQun2ESKuxd+BaeczZG9mW2EjX1/9PsDwaCGtveLi1WaPNpu3i4XClTjY/KpCuDLHnTb6dpn4mHT8rSXoIxgf5stB4QM5EqrzyNWZ65/pQfdtdDbVYf1hyIPFKZqXAiVuMw+nxQb2l90BGimZF4H5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W6kVslVoj8dc8uBOqYR1qxlSL/aJJsoVhSLh+/Atg/4=;
 b=O4y5dxJGt7c4UWhCoIxYxb0wHZutCN3s76Aa5owyB3rdGvktMeS9FBHjoBfEj5KIXIILY+/hVz8SopIOaGQgMhfQKQRjy2J2LfON6Ql9tqeCQqAcGZWJrG8IrLtzFKRzxbxsM9OrRWIbCorcfQE9+4pcQJV4trh9LG1ptvSwWpQ73hoX+2sWGPq8ZAjLp9IwVXHZRVCr9+HWxgNblMiSXC6TMpJH3Yf/v1LzNP2iCZIrKqvDeouCusF8d1fKAlvR2uZ2AEUZil7NXVVONxkzHDEDCbFy1kA1SWiKUaq2Q3221E3WFmdRmXkszVG64sFlHgchECKygViDOlf5H0OxMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by SN7PR12MB8817.namprd12.prod.outlook.com (2603:10b6:806:347::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sat, 28 Nov
 2026 19:46:03 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 19:46:03 +0000
Date: Sat, 28 Nov 2026 20:45:54 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	David Dai <david.dai@linux.dev>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCHSET sched_ext/for-7.5] sched_ext: Start ext_server from
 the tick
Message-ID: <awsvcv8karmimVyB@gpd4>
References: <20261125103420.2785659-1-tj@kernel.org>
 <20261125135723.GD2668804@noisy.programming.kicks-ass.net>
 <c3516afe34fa11bb42976188b7546233@kernel.org>
 <awmlUc3KmK8uSQoz@slm.duckdns.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awmlUc3KmK8uSQoz@slm.duckdns.org>
X-ClientProxiedBy: MI2PEPF0000169C.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4ef) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|SN7PR12MB8817:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e0ef40f-953d-4684-599d-08df4d883c44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|261102123227099003|11063799006|4143699003|56012099006|261022075727099003|261021121427099003|10067099003|261026121527099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	DCpWB6iEDRImeJqcJHK3eJ0/hBNsjrB7ar1a8cau8shIo62a1H9P6PhQcUzoZ71SrNpjSMKHjgg7rPsaMhMdMomVlsY3+jTRb+hn7b+N7NkftZhqQwiZp42o1XwUITgT6cDUCkCkAvtk32PIgvHwfg89bcBWfjFoqs47SLOC/Vbt2K+mAdlLARLp4mq0Pi4MwvqX6kTRTll+dA6Ue/e7ZDDLniM7D2pq6JO6gypYNamkzfoCSk3Va0SUlpLEJHjw7+ogfnWRZsMgd0mO2LveW+ldzCItzN8eMA3LuV8oLXN9zbRgVVF0xaESSR/M1JN47jF0MttAllXZYEZ/EbjtTjNXbhl2iifyWrbfS0GYD3+hQ4WrgOqsRr04mYk0E0SMau/8ZhCZvfOeN8ibxDJUj341ou2cU39Mp1cRVxIjKBwyBHZea1doPgM2AccRXs+LzWVV1bmFyqk7NWilgXb+z1TAwdMhcv3bbBAKVL1faWqnGy5dYVKmLqK6MxAUAT+GisfJzTpxydS3/6P9EBEx0e41DRXlBmOVT2+kmmoAqGXlCS/VoanAUWfE2+kEFQ3J0cOFnD6fQsu+UfaJ75q6hW1tJTJNxlLCDFupSrTC7dU6afKCM38Vbej7XWYPGyKwv4WpKGUozE7p3U+p4+QoBtB//CBvvQ1rIU5Z+CKhmao=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(261102123227099003)(11063799006)(4143699003)(56012099006)(261022075727099003)(261021121427099003)(10067099003)(261026121527099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HLIviQYWHbKMmdG3hzB/cVNULVVrpGlLVSzr4zDCWfy9fxUZd+oscA2aTtMi?=
 =?us-ascii?Q?N+eN3PP2+1ScN7LIK/zzKcUfl83FQ0Zi0zIR3LyLBPyypROKzb07UGZDDAlz?=
 =?us-ascii?Q?81EpQ2h2BcYK/g2mzoQ3yabWSVrTPtc5p++QbERXumRJsvHDxOKOAalrtcS4?=
 =?us-ascii?Q?O4nURCB0rNVbSkTgSQwCQPQwXNwsCyko8EMftqYFuyTMGFM2OpeXI8CynAvy?=
 =?us-ascii?Q?aDaTsEogC9Z8zIu/HKuu6HlVxD+FzBaVfF+v5PVMWy2xr2QSHS0K0Zvp++Nd?=
 =?us-ascii?Q?23GcDHvLEls+tKgdmjmU7xdUo1yVkL710MxU3FxJx52SG+U/haxl5X1caliL?=
 =?us-ascii?Q?0zaTLr9i47r3W1kwgu85LA0ncNqmgYDqAgxqhXJK5BrHUtkBGObSVI13M4jo?=
 =?us-ascii?Q?82lK+G4cHOIj3pwTR8NcRg+3Pn3my27Z9c66XgBmoEAZhxwfArMGEXV2YSc3?=
 =?us-ascii?Q?bkIQ0OpvYDfhG28hnmjIB6I6/27SQo3TWX6NiMbOMEmC1RQC1L3XX+Vsug2U?=
 =?us-ascii?Q?GrE18fASfBBqjpY5c2xPZFf+J1+VbrJdZDsDclUB8D7O/4JqHGJ8/mqc861I?=
 =?us-ascii?Q?dX4meZ59kfwWTpwIfeMoNZr5oKiVhaafm8aoNjG6oMqNX61NBB7Z4qYPfT6P?=
 =?us-ascii?Q?Gs/aR99f5IPbTsf7oO68cIMnhleYicWUcP13jmO7kM98bESvBMTle5pxDJn4?=
 =?us-ascii?Q?+fR76zn/bxjTyV1YGxHYX/fOa4fmw86Ju77qVPOB7DocP2ZRsc2OhDt88dSc?=
 =?us-ascii?Q?PrilZaJ56eqcqtGqtTCFSlxREAk4ZkN8HKT9h7JkH98uyDSjivmVrnELyaf8?=
 =?us-ascii?Q?aqbepxWRfWFDn4gVv/BS5R3HWYKPhdcjk8MNC7Rbldta7WibqXLwIXaKG5m9?=
 =?us-ascii?Q?HNz5+RVce+6+3DEpGQMQ0jzpGU+DnIw7uqoZKY/dqAkC8Uc4iDWxqxwxqyQR?=
 =?us-ascii?Q?yPfFgyYi277IqJZeizYlLbGOUt1yFbB+NIEKpfQUkIrvhGLmcfa8M/Dc246A?=
 =?us-ascii?Q?ocxYYTssbUpIjSeYs06iQ/te9MUhtV4eVMKvth8LLn/E8olFIXn9R0mBibaS?=
 =?us-ascii?Q?sP4KqR1RxQ+omnzA4DKDrJGqQTzNrN6Q5JCTgc4r9egW/kWw8QhzrCB0Uyir?=
 =?us-ascii?Q?sP3w/rHLbvVvT4qPr1FkOGGVUYP5N0q3j2nF5TJpn2Eim6NvvLZM/LGolO6e?=
 =?us-ascii?Q?tEmpKrjBhOlyW+LIRejTRLmLnT+cPIqsuu8hxBFDpAx6J03N7sJluE2EW+hJ?=
 =?us-ascii?Q?oAsbPvAp6jGfgZwXS6ZizObFUG3zRB5wHvyVl5rpm+BLUUXbJ+XPPpswetjV?=
 =?us-ascii?Q?+wYR3BvkB6RJMshsAA+esrY9tsk6J5fX59+mexWHRjBBskxDmhGrmHcaMCUi?=
 =?us-ascii?Q?D0JzqAfSxjh95SEIM0uudts4WB2CRaqCcX0HINordrJVBb+pPN5sEbQsrGA6?=
 =?us-ascii?Q?ms5Z3f563ki2X+fkmSx40Zeq7tdpBrbYPmpJ0GwzYNRdzHvs770diR3aQN8T?=
 =?us-ascii?Q?zQrYc/7H877ZFuAd3ABTlqQoUkPzlml/TyLrQxittne7yWU03yyyP2LN3mPJ?=
 =?us-ascii?Q?GP41bojCBwbbraWfHJIGALZXUtTv+UipllSRaOz1dw6Q2RwCQKwc3sP2/VwL?=
 =?us-ascii?Q?THzEp+QzxbyI5ZlwkjQpD0yMEG9n+l3Q2XCH+JSBDB42iCy2XZtoe6qv7bni?=
 =?us-ascii?Q?lNKtnkIbIXcxtvlWyPH3r/LaF/hcNAhKZZ2HT8RcbIYKV36tQRRF3wRer9jp?=
 =?us-ascii?Q?nF4DuPgG4A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e0ef40f-953d-4684-599d-08df4d883c44
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 19:46:03.3600
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7lD6cBhXBX2XSJXE0NvOYrmV9uzC3u6VhRWDjINP/fbj2LNwGPJJAR0sKbJqjC4FoUu8e2o1Vqb4UMCnoQaW/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8817

Hi Tejun,

On Fri, Nov 27, 2026 at 05:44:17AM -1000, Tejun Heo wrote:
> On Wed, Nov 25, 2026 at 06:56:14AM -1000, Tejun Heo wrote:
> > Hello, Peter.
> > 
> > On Wed, Nov 25, 2026 at 02:57:23PM +0100, Peter Zijlstra wrote:
> > > Could you perhaps punt the responsibility to the DSQ? Each DSQ has both:
> > >
> > >  - a count of how many tasks it has
> > >  - a sense of what CPUs it targets
> > >
> > > Right? So can it make sure nr_tasks CPUs of its destination are running
> > > ext_server?
> > 
> > The problem is that runnable tasks may not be on any DSQ. The BPF scheduler
> > can hold tasks in its own data structures between ops.enqueue() and
> > ops.dispatch(), and the newer schedulers do. Also, only local DSQs have
> > target CPUs. Any CPU's ops.dispatch() can consume from a user DSQ. So, all
> > the kernel can tell is that something is runnable, and only ops.dispatch()
> > knows which CPU it is for.
> 
> Any thoughts on this?

How about starting the ext_server on local DSQ insertion and when BPF
kicks a target CPU (including SCX_KICK_IDLE)?

For local DSQs, rq_owned_post_enq() already holds the destination rq
lock. For shared DSQs or BPF-held tasks, BPF can identify a consumer
by kicking it after publishing the work. Most scx schedulers already
request an SCX_KICK_IDLE after shared-DSQ insertion, so they would be
covered.

We would need to start the server rather than discard the kick when a
higher-class task is running, including in the idle-kick skip path. The
DL reservation would govern when SCX actually gets to dispatch.

This would avoid the global accounting and periodic probing of unrelated
CPUs and wouldn't depend on a running tick. Would that be an acceptable
tradeoff?

Thanks,
-Andrea
