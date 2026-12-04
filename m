Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402011;
	b=KL3rRQsH85avpWC9ESXYOcQvRJz5wnGCs0As0kz8JN5Qo6Yv1VPsAtLufNrUwJufOHUc
	 sJgyerKL+Mu9MJTmcdVASzB5W3p3zn9oFbok2AWhCq8V0uYZWi7+5TMcMMZaJtJvicMFT
	 r+Tfl8J3YE6tlB9WZrJL21eYx7ODEbTNbBMzAsPvop61FaXk4lAGUxIjXlC1Cr9JhC55Q
	 lM5JcQ8HgaR2hk6heXymP7RPbn5cU0yvi7hj4YSapqrzSMkS7MZWTZzjBDA0OoA65lG55
	 DRQpUlO9OOjWEZcTiEL3THSwGIllWBH5Rdp1RQxa60pf/R9N3VPuCjkaLpMmr+Cw3vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402011;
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
	bh=QgmH4RTKTkX6q0L2U2cF4yYsaJqnrjsJpWcHltYObLU=;
	b=o+3hxB15lWFuDtWVsDLdbIw2PrUuvZerFy6/RKEC3O563yyX6ZMD0J2h9BWW7aWxOuYF
	 jGMO4RIkiuN1AeGckQJHiPLiZfIxNkdS1NNGSxh6JORomGRUOefMhBh3GnY1Zo4C/40r+
	 lnEb4nmxFZW26XrmYEDGYtbMfSA8Fprl7wmi9ExluFM91fWEydt+31+/ehhcciHkGeb4Q
	 KHexCTh6HnJ99F8+SjULoVnYmT0HOmsj6kD8r5YnIXD4fpCmV5ILnj3U3Ys0nGaiiZGAN
	 gwXVnvQ2WN0DszAnZdXkH8NHUW1XaJskr84SIb7XRyFqkXXXqujXXrz1Y0SMofQy2Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C5XzOLQi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.8
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010008.outbound.protection.outlook.com [52.101.56.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AB7606A333
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 16:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40AB7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C5XzOLQi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X+R1twbaMehxWL2J5qNKtEBpCGNOrFMoqdcd7OzUk47kSROza3KAhWGBEEztFpVQ+tYCzFMGinEQjkxUptsqLzQJCzMChO6cyCjEjGupGfc9BwtLMWdFZc1EoL+jjYeVwv5qGG4TWMruvF2JvQhWtuYHozCZmtU2zSDIU3NqKbwB+pn5D/xYAiNOqi2tvENKTuAvBQGLmBnM/Z57bmEfOQkSpzK1SGqJVNSi/qpAlunDoUQZ0LhET95cAH+KtUwqMOwOpIc5+2rx+ylC+m5vBuWQgLvjQcRDDVWbfHH1663+1BUxzTPit0BT9xY3u43V6abbsa+8KdTB3gPAT5aMUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QgmH4RTKTkX6q0L2U2cF4yYsaJqnrjsJpWcHltYObLU=;
 b=mj93ggJI0qbOZnkeNKaEm8YzrBUyxVyST7Ap3YEDUHK/Tr9GjZ+Wv2DwlH6LT3AfzhBy5/zr5fOl8KVnjk7/WUkWTK4KTxAnCeb7wX/9/Uy71Su0p/b8jyA3C8zai9jQJ+tHgOslokXTKEIPPKobq5MuRO78akTQkYlKxW7NOVCQ5EjA2x++zK17/QdPXuA6iNR35qhHaUEo9hWZwsU9GkCmt9ByUXZBbgpEYMh8duZ3cLwt8hfKTjgvZiPF3jzySDm7X/1yTBU06TuLUsxkJgJeF9RDRYCN1SS/s/t1oYpkRV9pj9Rs+o+vGAGM+siiBnpQqgMmm3bFWCMzjSCc8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QgmH4RTKTkX6q0L2U2cF4yYsaJqnrjsJpWcHltYObLU=;
 b=C5XzOLQivHvgCqjR15RX+3744CaXnWOmqYkK5oEPHK5bj4XY0QyJYFKnJtv8ZgcL2U+lGqS3y9e+lrTTwhGzDiJV8+YoQ/n/B/8N4m4uodn3f63az0A9YfIWNpc/PRkSItowb6P+QAM0dknBffyJrWqpz9A56RSO1iY44PA1hHqNBRZmkbL9K3F+ECqX3ijbqwNEb+NfY+hoN9Vd4BsNN0WqPLL/63QZfhRh1NbIi9WEG9FV8e/oq4CSpbh0oI67+FJpxunbOTfSWw9kU7RBCDoH3SHiyN7Lop0R1SjLO1708qCVIuOUWFAX85h99eWKQYuPdcHXOvThN5g5lpoukw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS5PR12MB238689.namprd12.prod.outlook.com (2603:10b6:8:47e::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 16:33:27 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 16:33:27 +0000
Date: Fri, 4 Dec 2026 17:33:18 +0100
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
Message-ID: <axLrTuS-7A1nfa3_@gpd4>
References: <20261204093507.424049cf@gandalf.local.home>
 <axLe54vTUeRzDJdk@gpd4>
 <20261204105914.51a4c499@gandalf.local.home>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204105914.51a4c499@gandalf.local.home>
X-ClientProxiedBy: MI3PEPF00004EA7.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::44b) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS5PR12MB238689:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a99c2b8-35de-4a5b-1292-08df522452a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261022113327099003|261102123227099003|261022115727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261021130227099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	bgIURaYpE442UlmflxBGBHwxnVyGK4oTTEXX/8NZZTecj0MhZgnnm0zd45NM7n12VSrQJkPhImAT7klqMp1WVAwFvCR0OkhL6ywdgaTLRQi2dyTXRVkU9soKO8FzwUS6RbpoTAChIcrilqcA6MmAby/utqQiCdWDSjTLKrPdkKDiqpB6wLtQUZdjnlpClxgf1o6lA7l7rVCKzU953uDWbeWpvYKWlyx3VWl6WHC54vdLZxpb0xgheI3b3V+bEuDyI2hj+Aa5IxX1Rf6Uf4DFyyU7veNQLlki/DhOSo2PsU6O4+o+1lHcpVwoucFVu2bN9cJxMQLygdGMVmqIyEo4HVFxCoGy8PnWo/Xm4y/DHz/pbpZTm9IWKV1PpNuGG9wkn24EG/0oeTlK49Yxk6xZ3Ao81gR/hv7fUB4l5r8oqz794dgyMRgxpvqG1hxWt6xg5MVdngkHp1aDIfD1N7fQTpJ47RQWOuklOrB4FGwuueLnWB2kjd1xzfljdIyjYGLMB48eZy69XEh5Xy8DGTMnnSAWlhoHMU1+Dw9d69hLzcr3/4pX+e/QgQhAIUtg2+dGAKUKSGowwTK5UVFkmw7RXPKHOY9mCBhEhFLGSGo0kccV9bFBO0MBCLorgmvnTqnnPzcps9T2FQPvzT3m7oAqancvc4qicuaTeTpnqYqkTBM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022113327099003)(261102123227099003)(261022115727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261021130227099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?u/wmq8Maqbpk5CkBOrylMQy3tIi85VPNiho8s8CMXZt8XO2ql4n5PszAU8LP?=
 =?us-ascii?Q?EEFyjYA754uA0okYw38C+Hp7ix1zfuLKYQKtlL9uOsDgOpEKfBfpwMhEKTDn?=
 =?us-ascii?Q?bvR9ee0Qnchr/NV6VBT0cNAgR4xo51/5ud9m9FsHnrorCJtmlIb8JSlrqEFL?=
 =?us-ascii?Q?jfqDKDCmBH5nKedoXe+rkicET1+5SYNAKWXGnV8WC+JWACK8S76VrIgMdRD6?=
 =?us-ascii?Q?IauiG52gCBHdp+oAuLM0VZaZJ/4J5Tafwo3OG8xSCO2SMblUhFvM9UVopv9Q?=
 =?us-ascii?Q?+gAN0EfuW628Llh8Z2hPmEchLy8ByDfO+4N4FhWcPTIGHqMuCTcEOL+3Ci1k?=
 =?us-ascii?Q?goDkhaBD/pWbAdPgcxgMp/qRFQARbxD43NdHA8gEfI1K5tE1ZDBsXOTyLWv+?=
 =?us-ascii?Q?8Wpx+bv6JayTT32Ay4MntoA3G8wMIBLnsjsBHCTxtHzW8Yl4O9hf41Lsqmc1?=
 =?us-ascii?Q?w904+ZfFCArNM6pWX4P6aN8NysSZXyxZTkqpyX4qf4PuKqDmXd0XVi+WH6dF?=
 =?us-ascii?Q?urQdqlyBS9STVAa/vx4/BXZfaW4eM6LdEyQh3dtQl81c0eza3Vw+qTc9PnxE?=
 =?us-ascii?Q?zuw0w1s4FmzzaI2g8pPAwF4/M3IwG7z5ejZpzHuWEdkC0Uyq46uvO3AHtnu5?=
 =?us-ascii?Q?XMdAJHVBf47Ul0op0r33l8ozg6l8s4kPH0iYDHXT0wcvgDumrEkgr4jh8xGX?=
 =?us-ascii?Q?818y8ayHJjnic/ml08c+ILeuILykNXDEnB2fzV7/hvFABCFBDuSoH/qFjIl7?=
 =?us-ascii?Q?jvnnomFC0mfNMcH0vq6e4E5l6D0CrLW9FTG4AJTgx9Tj8qPDNGXxAsbh1nSB?=
 =?us-ascii?Q?dL/RmcT0OJk1aew49FKGrYp/6SC1VA2garIG+z/ITkuWge2yKCGgK6cTF/uT?=
 =?us-ascii?Q?UxpoZ3CuXBHKnBK5yU9ssivskhh8PXTq/dIb/IHBa0UIyUFHdwyQXhRV+ISN?=
 =?us-ascii?Q?zNGxQXBb1Fotx0YhoPdXfGWz7toxoNFhQGiYeq1YBi3OjlmRNMsXUetDemyH?=
 =?us-ascii?Q?CJN/HG1HClZkQzg5UWBRbZ5OOtGQM5f3bOZR96BjLNHWCpfXAmLg5l99psxK?=
 =?us-ascii?Q?vv5tFX3+lQ3j9jloIbvaj5mj6wV4qAj44w36ckriB0HD9FRUH7FLbXHZ3Sgw?=
 =?us-ascii?Q?fDHPWqVY/eSBjfe2xGH5XdlGpsZjPvtnSQVbsV/pRZnerEmwGtDbC6xJiWqv?=
 =?us-ascii?Q?wnUvYJDlLItMoew63fKZGaz1EHWMNU56HvHCB4o3NYw5Kc7O7a0FIjrlpZzR?=
 =?us-ascii?Q?EEPRIlGIuTs6p1Y+uhraf6sW38MeLROVtp2KXA21Sc3THby8GhysA1ZNfyFP?=
 =?us-ascii?Q?McbltPdHwa7CP1j8OvAnNpkq1Ev4q2AxemrbSNijUMfmnkGhqVCYqfixTBfm?=
 =?us-ascii?Q?ckjpFOLP7CP3M92lSIiUZhOhHpOKmrd8zRcwcD5R0SyR+VZcMxiD6mqeobdv?=
 =?us-ascii?Q?Vj9PXvbkR6qnBHtX08Yr+eCMjyWfSW/lfWBAKAl6My3PMdiB7BlW/Nt/2n3l?=
 =?us-ascii?Q?WhhT60Iu9X5nDhDEHoX9qJWh0K72oaDyRC4wXl2KYx0vgZ/jQYj2PCuT8ZE6?=
 =?us-ascii?Q?d3Wc5UXyPcEpamJcbJ59QFjTQmhkurCMJ5VTkecmijQxu+ukb0pcSxIbXRqt?=
 =?us-ascii?Q?/tELI2afoKvz9Iq6jknRqNDPXzvayXOmLJhnHFf3q4BDwqltWni9J79Vnn+s?=
 =?us-ascii?Q?4GN8BJC2o5iaePze0W22FzFOMW29J5G+r3UaJGY512RMbLUi/HQLjXSFyysb?=
 =?us-ascii?Q?Pk1XbIxN1Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a99c2b8-35de-4a5b-1292-08df522452a9
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:33:27.0254
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Oa+gBhH1JBHO8fKzgTes+SkYeXAGlp8UD5PIccsuM/02RsWboK9mEQ2c2OpXD6nqh70pHDY1Cpczw0Ns5e5/Og==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB238689

On Fri, Dec 04, 2026 at 10:59:14AM -0500, Steven Rostedt wrote:
> On Fri, 4 Dec 2026 16:40:23 +0100
> Andrea Righi <arighi@nvidia.com> wrote:
> 
> > We already discussed this with Zicheng and Peter [1]. The approach we
> > settled on was to rebuild the load weight in switching_to_fair(), so
> > fair prepares its own state before enqueue, rather than having sched_ext
> > maintain fair's inactive state.
> 
> Thanks for the update. I'll go back and tell my junior AI agent that its
> patch is not going to be accepted, and let it cry over its wasted tokens ;-)

Hehe, tell your junior AI engineer to check on the list for similar
fixes. That should work. :)

-Andrea
