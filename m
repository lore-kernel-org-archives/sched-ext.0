Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797618819;
	b=pxvCf98IN2kQLxNEXchDkpqxb+YhmIUOdRk9pB/HtWlhUb0za2FCaBtDwitDlpT06ArM
	 4XgZWsmWe7GjL8HxWC28Y4CVTtYQ8ZM0NnH+mBoOkOShxn7RFX1SC8J1YuvpLaaOCKBcU
	 lcIPdfjC8sqCRx/EnfHlFNJTzOjrdKRef1kYu+MEFYwEfefNxNH1ZnVFr/fntQmDDF6yV
	 /I9pf2ZnRiIuKjBtme05HMaf1ZP3r9SfN6ancRSTIboHxEY/4p07CNlnefXcs3jzd+/+f
	 tgQuat/JUNfpGt1L3IJOwjxN6kwYpEnFRf2UO/2mWAt7VtWw2aIYe94PXUR7sRqV1iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618819;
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
	bh=EJGVDJS5GwdKAQmdDOQJzTHm0S+72k7SqOOUoSuDL/A=;
	b=ekaTRbM+qmR/r56q86d3xPite9mCPTQzVZYcSEhAyq/SqZPGUdTz9Psl06O4PQCV+TrM
	 hfzNXB4LdBEdeAvlHOG9gC+iy6E3l6wU29UJot9wKsW2koCEAUTgibj3T/8g4kChVU3a7
	 Nc/WOWaPAlYloF+QWt0c2IztoTWJZ/BHTL+7Pqg4PlsefAhJ+MrP56CBfYOHgk0rdqh16
	 CKGwi3Bc2bgDhEFScw4kVKEbRuF5lzifErkzpZzcG0WEMD9NjMWP+VsPpM1k93303Kt0g
	 0qBCH8CnbNbusjKsgiRAwIER0Q1RKJlR6SlDj0unLjTZIiRWXJ2pwCppREZ9ua0BwbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tCZ2T0G8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.17
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010017.outbound.protection.outlook.com [52.101.61.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB337606A32E
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 18:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB337606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tCZ2T0G8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PVtTczN/0szG4fe9JLOuE5rTKaZwQGn5m9AMkU2Eq3tOp2p3zvOyJxxyncKYaYH4RFNvKN85Y0bwhVytsTp1xpJsFEHwpFQ2wB03Rexh0jLCA5v6dlEyp3yEICWsrl55YXCW0ZO2R3YSoTRvmoLaCCjvcny/UXw1b44BrBxoG+1rgOUjk+APdJv1oHHMiDoCOaVYKfDfcUInK6LUIi1vciAEVKGMe4ZlGfSQCLrdqni0V6M4gtRKCciunTc+j06CpgfhAfXx054zdS4akUfCfC5hvhHcfSeHZh60s3QwYgJ0G6n1w6RGJRX4nea/ulv/mzoZrPvEaED2xubWMthXgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EJGVDJS5GwdKAQmdDOQJzTHm0S+72k7SqOOUoSuDL/A=;
 b=A9ZIuyeePxEKde34dJbJLxb73KdstMeYfl2/UDCtP5YcT6aTP5I/sbb4oPPlooX4clOvhzUc8tgXXEU7dK/ha6dpHuMVkwoasRgyvGUagJEQnlbrhfTPysPk122woFBCBxwQeYGjqLOm0ylDg7ExV+f+BQPmfT77Z90qPD3AXqUENvNtub/O7mV9PyTDnt6Qw+R/+Tk8aOREGoe4+C0tyaGdLKCEfyDzzBT/fmzXS/boF7Qn776R3MlSfc4FjOH7z9wPzjiVqHLiEFXMuw/nfzmeWBPMvtSUmmQz0aMGLJ2TzLrYZzP2RNbgJK3mBYXaQXMff6jLVU4qAH7bkaXMiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EJGVDJS5GwdKAQmdDOQJzTHm0S+72k7SqOOUoSuDL/A=;
 b=tCZ2T0G8PLuS78tZu6YlLNWTDKFVDwzTdy05IIeyI8FUHO/HMeLYQIigR5FXG/tf7rVQq1vgSNKfYb4hjsC4QCxPjzL8DZojZt0uCiRywiZN2R44wQ+d6KuajkmdrZxy83h5kIfamKK8gjoxk6+1iKZ/xWsx7u4dGNyAPYpqT4if8oUhiZPxUysCWeNFHdXdimw/ONZS3znlTxHZUirYWW57pC1555KXSURg4FVd6rNDHqNZfCPl33VPs47ZCJifTEHeLGgTZdWuclKNodFRcED6A1p7DTzBriPyONf/kucGlGLMAzMay2+g5vFYGOL70fhzFRGD69yJZhGzVkFBVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by IA4PR12MB681454.namprd12.prod.outlook.com (2603:10b6:207:12a::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 18:33:35 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 18:33:34 +0000
Date: Fri, 18 Dec 2026 19:33:20 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>,
	Kuba Piecuch <jpiecuch@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND sched_ext/for-7.5] sched_ext: Expose
 WF_CURRENT_CPU as SCX_WAKE_CURRENT_CPU
Message-ID: <ayV8cJjkQoii-fnt@gpd4>
References: <20261218174055.1964442-1-tj@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218174055.1964442-1-tj@kernel.org>
X-ClientProxiedBy: MI3PEPF00004E9C.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::458) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|IA4PR12MB681454:EE_
X-MS-Office365-Filtering-Correlation-Id: c6466558-3f8c-4ac8-d689-08df5d356c53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|56012099006|6133799003|22082099003|18002099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9bFMRWv6hyTEntufU90/6IR2+q8BLf6+NuE1H6pJSvUxyENT2iDYNGKzzIp1hSIcpY9LFMzHKjf83nEiFZDMoqH2jQPZQ9aRE3UNcWDre+x7vHTqWDEQJFj4A5gs4UPi/KFytGJaU0vVir7isGKs9+VFaMOih7PF7UmeBR5psdJ+2n/G0FalvI5zMQfZzRlgFT2LRLAucqwk6wS8ncyrceWMzQwYmM50pqKP2W1wcJPo3POGqHJmaFTnJ5cRUabIZIRB32f7Xez94SaS2SgK9KVgOcmAbSKrfZKeadUKiecVOehcldYo+56D0MhLdN+Se2XMZIttluUMjlQg8Qpvaw4nsBY6ZeVbZi5NwP+IDik8RZrZUKrhwJCdMY5GpRg+yM2mrUen1M7MvTUBImRJPhzl/82ixuh37Z2a854iKIRzEUmwzJrtJ/JjNHLoCFT1n2fWKd7jMdPjm8lZ3eCyMXPFIzMqKdPpOS65jJCeo+wNbpQn6F7Xhd3/cgyDrsHMfog7xC4tDNxzRSTKxZnstCxyABP99FLfJS82p96tZzhOoZU28Bsi47hmIa+dkd6gu1AQWO4UWpmBDSKBQ8Qt7vVQ9qRz8wZtxs20JcpGgGm4VUO9l9LdRRpVJJHEWupqLzTWtEq6C/LgdxbzoGwSGNH16lkUYNplP4AXqc9KtTE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7K9sDTqv65yEyG14EewHLTU0RpCHMZEH/CD0thFZi//o/kUtJKMgKr8SFiBm?=
 =?us-ascii?Q?CyIcBOJCcVTX+/eZJNZnskQs9Psxs9hCKdS08bmViRfm2ZxrAjQ7aLzjiFpx?=
 =?us-ascii?Q?l43Qy9vES/vT6YRERr6UQx3Yo7sTq8Xi8AzEqoW7tx/ufjSECjr6oNzCE69R?=
 =?us-ascii?Q?ff7d9745Ze8a5dseL/1Dt6ffOjK6FTE4mVSHAdQCFcXe4jvoV151djrDTaCk?=
 =?us-ascii?Q?1ppxUudycpnqECugA5JKT3edMwSSSmZRyRdOk9zuRwmRII2jUyEsgeMG+OND?=
 =?us-ascii?Q?PAQk5kghgNdBlP8UKy8r3RgZDpliJWcsE9xV5m8fX2VugB89tKjo8mnrXtHz?=
 =?us-ascii?Q?tbwd8Ok7NCT932Tf3b8fGpR+vJ/kJzSs7oZ0AEKq0RAz5yLhSyo1/GfjJSzQ?=
 =?us-ascii?Q?SKM9n0EpFJ8KLzBAiex8J4ZFu0roIt8+OT1mkopYJ5mGTbRC6GBmikKgv6RY?=
 =?us-ascii?Q?rIz/rVRsZLKp+3drKPjSaLTC5rlkUG5zkpfvsgc2f5Wmtkt0TG75HcWkgeQe?=
 =?us-ascii?Q?G3VBa5FPMsmxHvIC1+IzuTiz3sr66a88gxu6UVM468MQtOUOUFYMR1xAQ4AM?=
 =?us-ascii?Q?xokMk6ybytLaeu3Foe/OhSl9TnRo/8+9i3J1AZ/a8vOx9bQoxGGbkxgSGKui?=
 =?us-ascii?Q?xnzaRWqww6whNRIEJkPKUr1u4ag69/4DZKi4wzu4QtTABw+xjzVZOHENq5bB?=
 =?us-ascii?Q?JVJJ+55VoDXvfLLnl51ASqiQ6d++U/CH+HWcsO5h9bBD3mGwQ0hzOW6n+aYX?=
 =?us-ascii?Q?HOOKyu5JHeSxvRRd9vzwbLIR5xv0+h993MfUdBFhFD+lAS9Q43LF/9cAp4hX?=
 =?us-ascii?Q?iKOcp9f8qqpePEPje7rTjnlc+eS+cPcj+lPMJd+8V+Msg4vhGHXLFDnzJWnv?=
 =?us-ascii?Q?60HT98GjAAVK7h1hLhO1I+UnenUvYeoUZsIK6rfyy7FzzgELwjCR5Lvz89q4?=
 =?us-ascii?Q?uc0NaPVMW2ZzHzzB6Tu/+c/Pz5fiv30pv0gPiDbTMwIiNz72QU1VxFb5am65?=
 =?us-ascii?Q?M5fbh5Sy+rLWJuyPQ/IFbQu+fF4esmkHK8z0Z1wjijspwT1xnXiZf+HM8CUH?=
 =?us-ascii?Q?0EDGb+4SVc5eQIFT33s8hHBm+9GNSOn0mvMPXGoWSejX+CMDVEQVz78FCC0O?=
 =?us-ascii?Q?obrRIPIxMZCQ3NVhrq/E+B4YHSlUAujRDGxleORtW2ELweBnHyE5PYWtb5xl?=
 =?us-ascii?Q?j3cE3hWHLGjae4DKZf7dc1CvbwVyOUvQPLxec1j+2errrLLSq2XwTmy/Hkuv?=
 =?us-ascii?Q?GPxqVEbPLALUKGaB2AUVt79WDdpJXJe1jniThX43w56YKgKmLqAkzJhx+H6r?=
 =?us-ascii?Q?dZFQF4QJi2DotUZPAvc5/ut8ymqaAE6eP0lXFA5/G9uFypmESkXF8lLh9gJR?=
 =?us-ascii?Q?NT1djSITgkSPuvZ/E3m3hVw44Y6REXx0Gyo/SoCs8jFoTaji9OFJQsZ1oC6S?=
 =?us-ascii?Q?dClwORxpgomhpWOTT+gZ1dbWsxd19GxnguU+Zrif8b5sCvglvSeRxUmoh2Pp?=
 =?us-ascii?Q?rwyp+FtxF9Q1O2K3AZUHoHVLN0J92F3wMq9VWRe0ukkMSJShSbba8Nc7iHh3?=
 =?us-ascii?Q?l/IjoCffd9Sfqq/tCbI1qNiAnMsjuTu8Ya7XNkQt9KuUAoMqkURpui8e6MdI?=
 =?us-ascii?Q?C6m+4EpFq0pko2N76Bl2cHyRsEQ8n2UgqaPDUqHxtGgQG2YQEIXjd06YaeeX?=
 =?us-ascii?Q?/vNUvvGs+YNbUbybvLmljU9Pn2Ahnf+7EGfjezIn4z6f2Yu0nVWVVWfptYe0?=
 =?us-ascii?Q?cc0T4RVqlA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6466558-3f8c-4ac8-d689-08df5d356c53
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:33:34.7538
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uPrAOq+9zeX3HXhr3j4r9RJWBUkvfmpJuJfH8kLDDQZX3jUz6mfpmeHTNWd1Svzj5L9wxGVgpQLWFjyu8Rpqqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB681454

Hi Tejun,

On Fri, Dec 18, 2026 at 07:40:55AM -1000, Tejun Heo wrote:
> BPF schedulers that want to keep the wakee on the waking CPU for
> WF_CURRENT_CPU wakeups test the raw bit in the wake flags that
> ops.select_cpu() and ops.select_cid() receive, because enum scx_wake_flags
> doesn't expose it. 5d3b64b97096 ("sched/core: Renumber WF_MIGRATED and
> WF_RQ_SELECTED consecutively") moved the bit from 0x40 to 0x20, which
> silently turns those tests off.
> 
> Add SCX_WAKE_CURRENT_CPU to enum scx_wake_flags so that schedulers can read
> the value from BTF. On a kernel without the enumerator, the bit is 0x40.
> 
> Cc: Andrea Righi <arighi@nvidia.com>
> Signed-off-by: Tejun Heo <tj@kernel.org>

Looks good to me. Should we add:

Fixes: 5d3b64b97096 ("sched/core: Renumber WF_MIGRATED and WF_RQ_SELECTED consecutively")

That would help backports picking this up alongside the renumbering, so
schedulers can discover the new value through BTF. Otherwise, a kernel
could use 0x20 while still lacking the enumerator, making the suggested
0x40 fallback incorrect.

Other than that:

Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks,
-Andrea

> ---
>  kernel/sched/ext/internal.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
> index 9dde434e4365..01967c0edebd 100644
> --- a/kernel/sched/ext/internal.h
> +++ b/kernel/sched/ext/internal.h
> @@ -1875,6 +1875,7 @@ enum scx_wake_flags {
>  	SCX_WAKE_FORK		= WF_FORK,
>  	SCX_WAKE_TTWU		= WF_TTWU,
>  	SCX_WAKE_SYNC		= WF_SYNC,
> +	SCX_WAKE_CURRENT_CPU	= WF_CURRENT_CPU,
>  };
>  
>  enum scx_enq_flags {
> -- 
> 2.56.1
> 
