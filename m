Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405406;
	b=v59RFnqoEKR6KuEVZ4SN5h0uSViCeHeaybO+JW2GYudvBEFQfVMgsPI9xscIoAnvMf2S
	 76lK3Fiv789+8yCBgwBjWvNst0Rqmxmlv0BnQ9xKeNaJFx08N+tiQkhHTTgPw8iFm4+iB
	 4Hyk6I37QjKqsGf8x8Ye1xfoWuwmIDD16DJ7OqBKkv3TrpHDEIkKF8Y6HD90+biEQE82G
	 dBeTW2hDOvxS56rf1Cc84fg+S6FzYUZPqlFYbomaw+X1XMvxFHxlgEjouEXLqkW0iV0Dj
	 SCutQIm29Rv4PDSoeh+T1QPH8/v3Vd+9w0Y4w4drWP9mXkdLSnb6UQ66IqaUKhuJkgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405406;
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
	bh=ua92wKlo+Ah1SCerQM1uvwbdWft/T8z7jXed5Hj0VxE=;
	b=s/Cy71ikg1qXm2VTWrHzohGcdvvNB2x+WUr0/IncF3SmeUpIPud+1lT3q414cNX/NU5O
	 IQ2SWV11EbryUrUnGGpwA278OydUl1Q7Ywudu6PJt8YjbjqkyyK0N/GY99StYWIBxfGh5
	 BD5eLvOY3y1b6aHoIHT86+tOcPj7gOpXJzqxQjc7XEWEZdT/csYMP4baboHlcSCQ3R9yw
	 3QOh26zWanQTWiiDxTlWzCagO8JpO150cRgdl+liOtPpEz6hOomKDTMTVeM64m64iyi2r
	 UIzeyEiWuPbqbCfIbpzSw1l57VnNAVOW8w+us5m8VuhpqulJGpzrynp2L3zWI5hiR1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jQzfKTf3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013066.outbound.protection.outlook.com [40.107.201.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24696606A333
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 17:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24696606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jQzfKTf3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DtVVKw0JlDBIt0Jw3CZXzUgJ57Q9XWjYwKp0S9MJQvpeeGgoFIodsQF1NOby/JIDrKF/V8YPXASi1m2o7f88Im0JUlRvo2yyUGg+sDCrlsZYU+9OISOvVLeMxcmtHy93o0tnvSaqjJQ8GnSoaPZ0cYbxrEnmrlb11UT18WXyvun3z56HznVTE+oHRd+eOvTNwke3IQePDUaYdfiwcA1atLWWKB53qGJcR1OAPv4OKz/pIwDG6Vb8Phe1GcnlDbJCfySwY+5T7R4+EibOiTmoIwuO2K0vlyQE94oEDDx5AMxHNoUGdDrW8wfU5sry0V4hMWKusr1oHZU859Km+I6pwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ua92wKlo+Ah1SCerQM1uvwbdWft/T8z7jXed5Hj0VxE=;
 b=VZfFO/NtUY6xPrmMqz2eH4sG54jhEOkPfMO0DGmDGJcD88n1j3V8gs79CnoyBDA/uLVjf+ug5+Af1hyDQWShI5hj91D1Z1UZqtpYIEYi/cq7LFFNVmPmBo514givxkkEonLeSpUoDM+A0hhsKmUJ5NOjA0al75meR3rn44vi/5tH40LF6P4IxoSuI71ZwbPaMCLU3ED9iocNhzbG3mXl5FW0CF/WsEWYRXcCjm8IfRpYzI4shYmpXyDK2OUJ6AYD5cDZjVVHEP8GoWtYEdcGeQUwerZLbILzDA30Ji2Iqd8haqW9ZJ2o+kV0ze9VCuuWeWu3mF0xKXLXLFXEv8JL5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ua92wKlo+Ah1SCerQM1uvwbdWft/T8z7jXed5Hj0VxE=;
 b=jQzfKTf3ehIAINJ0kiSRky/jMMLbnrslqL4n083YmD2oCF8eZwR2Jr5NQ9m39f+718UuDXQv2C3lKvebz/t579S5ZMohD7ba9mJTmHp2XAdD6Iloqbiw7LrEF38oSvnxK+Wp2+he1GvZj4AK7t8E7agMZy2aKmsDcr04m2Np1X5wc0EWQEo8NsoUzJiBP/X2niuVgFok+NsrXtFmWQ1vocpyYGuhwpfWIAz61dJ0lD7xb0lW11PYF9Kl9EhEW0ighd6Ro0fMZ8JQX79Ah1Fyil1qK3kxrSg6eOGDEaOhvU4z5btAt3Hk4pSukKne54/dqKjZAPrY/FnlQDsDDwqYqw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by PH7PR12MB7356.namprd12.prod.outlook.com (2603:10b6:510:20f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 17:29:57 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 17:29:56 +0000
Date: Fri, 4 Dec 2026 18:29:49 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>, Zicheng Qu <quzicheng@huawei.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
Message-ID: <axL4je0Q5iOzgKOx@gpd4>
References: <20261204093507.424049cf@gandalf.local.home>
 <axLe54vTUeRzDJdk@gpd4>
 <20261204105914.51a4c499@gandalf.local.home>
 <axLrTuS-7A1nfa3_@gpd4>
 <20261204115331.01dcd127@gandalf.local.home>
 <axLyrpPnFLGgBREH@gpd4>
 <20261204121618.2f8f71ad@gandalf.local.home>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204121618.2f8f71ad@gandalf.local.home>
X-ClientProxiedBy: FR4P281CA0412.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::20) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|PH7PR12MB7356:EE_
X-MS-Office365-Filtering-Correlation-Id: e09868ec-13ac-4fe6-2fc8-08df522c371f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	dpuoZJsOzyqzvpyehhY+ACTlo9E+gA3dJawGJXArjd/CZ7Ttd3mj0BjGE5GDHj07YzDg/w4u2rwaC2jyRJaED8ys6B/irTcuJP15e0opdI9BLM2Jv5a8aCKGrWkuOri4f5JRDj3NMMU3PDPefjJ/F82gA3RlQYK0ZwUHwXC/pz6QHpPNDms6RifAeutKg4f6FLSUetsD4/eDbEN/WEaRCy6G5rUlmW+GCLR7CyBHw2Ca8vFMf1VKC7HU6AJZ79kDvF/NCrd+kKM83S7i+VZaaQ5O1lutm4i4OyyVvaowBxHUWTEYv9NGrUUib/fflrUmlSjvPDI5ZzABTpeNs5/VEVaI6v+XgGcMGZJJ+exVsonzs2huFaoWL2h09kmQOFulduqQiO2VJZ/177k/2ufa7M8z9M4wY5wJO1wSNEhCJ1U9+ZRfeYtNoMfoycsgsZYLIfmFqwSBSV1UWMk5Hr3MUNiOzm+VxXpejz+PhhWc/t4PC089uc881/RTNsySXajBiup3Be2PfsXqP/doPXu78MPjG+BQp3sT9y8OGBl20HGbkFHj6o3FxUp3/POBJL+aSe6APV8w/HzUpx59rDrDDn4z6Yw2QuGDuraLBiyF+/RMysAM7W995p1mDK7fypIw0Z5w/CxsDJGEId+cJN/+xCfZgHcxRje8PoWXUDbiSeU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hsnc19NG1s4koZC9t2Fzn8zUZJx1RchMrwErBVHxkLFD8MMqLGuyh+GN4/6r?=
 =?us-ascii?Q?71ZIKe0+sedNrbrYQ27C/YUzjuGFsR/Y+Jxe2Vrv+Mu65h+UZdP/HmLUM7pL?=
 =?us-ascii?Q?kDYiaOJsoTxy9z/KsxCI89g5rbkTNwgsqyVc7Kx8Mppqr1rVq0WHxKlC0WJC?=
 =?us-ascii?Q?M8zON4a03JXwHS2uwGtyaOiAycPnLjihFayqShFU1DtCmH+6NuEgrml9nwez?=
 =?us-ascii?Q?r+aaqrQTpV0g1MpTktTeThGXbE696e0i4sx8ALQsCu8GRNB1VYIyCrwmcrxc?=
 =?us-ascii?Q?YrYwd9Y8vBXXp/VyYNZ44TlK29UlJQjIyan/7DGxEal0DuKi9amFRCUQ1Id6?=
 =?us-ascii?Q?A4J663CR4RAZMc4aWltIKd2obXr15fQ/9Os99t+V8MdnUzNBsmCWhuTA/MTm?=
 =?us-ascii?Q?N9splnt4HG2bHwW3batB/g88+gPjod8UgtxbbJiNrbczDU+N0Sgt8WBOumYc?=
 =?us-ascii?Q?vUimLnxpkEmNyV0jD0p+t4+YJx4ulvqB0R/4hR9Tq8LxbqjVSmAvpwTVb7EC?=
 =?us-ascii?Q?8n4Wt2PgFbdFQN6HLkGjDDMdKF5EN5CvcAM3GidJ8ZHsumY3o53bvfJzvGli?=
 =?us-ascii?Q?ZgO/Qgt7WSKejwnovYv6WvdA0E2roadRlm35suXUCSt3E1/i7C9rsIKVdwH9?=
 =?us-ascii?Q?B7FqQpof7cTCMaerAOC8mcKm6F4A+1ebNS45vIG9dUfVGececRL2j3+vQOvG?=
 =?us-ascii?Q?n3ETwmaoKCKxR5RQZJLq3EOxga5+6sJjkyXqkmG17iknCAfhTLttQs/W3Vp9?=
 =?us-ascii?Q?BlyjMUgdzh8P8vI65SuRFP0AggLq7MO1z/Yh9l1VsEElyYRgMr6sDLZTC+9c?=
 =?us-ascii?Q?wVB7hslEC6dP0d9nnc3hkK3O2KOXRuLfwYHCVPGW+9tmKcY6KmiYq6wOo2GW?=
 =?us-ascii?Q?LThmS/5SeEgNrimKlsvaNyCYFoJrIqcKZC9gJrW1rT3DsMYLLDjp827a2GUl?=
 =?us-ascii?Q?xhk8MOAlVe1xeMODeRgq6H1bYUxbB+aqD/aovgWWgvY2r7p+oMvvwgZFGnRy?=
 =?us-ascii?Q?jKfH+Z8beraE+OrXULxbUES11YniTU+GA8R/UAP2dTd08sGT8cVshMs2qugU?=
 =?us-ascii?Q?YlYEgZisiqAlFK3iUof4FG9U/bav79KtQiSGl1s/z4inyGqRffpxy6dMjE6S?=
 =?us-ascii?Q?q3d+2F7yiBoe6Md43gYY2QZvLG0Wf0/sUgP0Mqvx+EMglqCld5eBwgkRexNW?=
 =?us-ascii?Q?fQJDSvp8OTdY81PGDbFsqbk9h3dipe85cmoaWVZZboWx4Lk0Dov4iWmAXonL?=
 =?us-ascii?Q?Ux3FFCNPTaGa4FSmN8VTohA0Ve7sr3/1fILR/JeOz9VzFiXpLsVV9MiS0PSL?=
 =?us-ascii?Q?HgcmEbFQ1JyBA/qVtRoNxE+xDWd2D/dR0dzbRG4kdwxl/vjLn2EEf+Nb7smf?=
 =?us-ascii?Q?PHEJj6Z3BnHw/l6rdKy2aOhwgyBTzvtr0aVWBj7cuRrxslDDhsBNGQSJ3Iyk?=
 =?us-ascii?Q?QXc8ALcN/7W5AhiylDALUs3AxCz0jwCBnfljNUn9suslzgANlY8+wEwxJHac?=
 =?us-ascii?Q?QHdt61Mc8fVudb3kaqx4lesOs+MgJryyAOAIAfUmZ6IeS/w7Fi6r3tGbB2JS?=
 =?us-ascii?Q?8jeDg7MaFieJVcKLXANqQQdGjJ2DA1SSbR1XO9GZ+/Qe/1MTh2ULet8ja9iQ?=
 =?us-ascii?Q?OCI6bRbViKGh9/1KNowapug2LGvmRmCWIz0mnyrBJHfZ9Sz5CfJrr0yltbGl?=
 =?us-ascii?Q?EEIfIcHlNvUH5Vi/MoaNAjFZoeZwXVGmIHkMmDMELDWFQFQb6g83Fp2FtuLa?=
 =?us-ascii?Q?3Z/MNP7+aQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e09868ec-13ac-4fe6-2fc8-08df522c371f
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:29:56.7945
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s6qhhsezu75+PDU4yY0oKHaiJ9nLHwbHUepfY2O+0/HDUDK7ot0oWFyCQ6YtW49n4lXc5sDAF3luD+WJq+nWXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7356

On Fri, Dec 04, 2026 at 12:16:18PM -0500, Steven Rostedt wrote:
> On Fri, 4 Dec 2026 18:04:46 +0100
> Andrea Righi <arighi@nvidia.com> wrote:
> 
> > On Fri, Dec 04, 2026 at 11:53:36AM -0500, Steven Rostedt wrote:
> > > On Fri, 4 Dec 2026 17:33:18 +0100
> > > Andrea Righi <arighi@nvidia.com> wrote:
> > >   
> > > > Hehe, tell your junior AI engineer to check on the list for similar
> > > > fixes. That should work. :)  
> > > 
> > > It can't because lore blocks bots :-p  
> > 
> > Try the following skill.
> 
> Thanks, I added that, but that still requires me to pass it a message id,
> as I don't believe it can browse the list.

If you have lei installed, the agent should be smart enough to use that
for the search/browse part. If not, just mention lei in the skill.

-Andrea
