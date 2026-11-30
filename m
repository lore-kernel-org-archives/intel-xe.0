Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA820606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 21:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VJJ0J7DH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9719310E48E;
	Mon, 30 Nov 2026 21:44:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2CF910F4F2
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 21:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796075090; x=1827611090;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=rsV0uPu9Vo2qF7wtjNnd2xyuDcQJ3KreJSITQrFU7Mo=;
 b=VJJ0J7DHPUd7Jt//MS86PoRe0F8sjaE/y0vMGzj5SJYL87ABrXIjA02W
 8M8n+xCrR/kl/AYBL+/2F1y4ZGsvGkcpThbtRIOfki0odoNBtxvyjQRcT
 TkYLERYoNcD6qBOgyZ1DloN8E/LXjbymLo7Vt14kO9FomSe4Wj7hIWD7g
 MakMvH/BVpCHJiy4zZC2B5sFDi/IG5wu24RGENJTHloMtorZtxrjcdESe
 VzgJw2zKXw18N93TzRVSnmmHzN/sdd5OuNNQkxOFCxE6Dq8c2Li0EnrLq
 etXlp4qqoWD1tuuosVWos0UbizJggByh3FM6dLExNSjuWloZLWsmr7cB6 Q==;
X-CSE-ConnectionGUID: b/EMQQ+LQ3qOL1zlaGOUHQ==
X-CSE-MsgGUID: 1WGnw6BxQzuQpPZQiwOmRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4833560"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4833560"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 13:44:49 -0800
X-CSE-ConnectionGUID: nGbf1Rs8RxeTv5GfDQijKg==
X-CSE-MsgGUID: ZkHXtaQuQ1CgtQ1r0/5BTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13287000"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 13:44:49 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:44:48 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 13:44:48 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.8) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:44:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=npYJahCx8W/32UmFX0webPDn10sYQLvj7rXrBm3Y48DZjApcZVFdqmunq30tdhEXtAW79g6Kgt2R+70peFbcwxeIL9W6Z3qRbyszczKngvI5buk17NQVrdvJgmTo119bUZb9Z4BhI7przu/hgUyvV56Avpl6/c6guLwiaTKHa6PRDCr5hy8jCjBfu2hpTr3jlD1d01J4DRKqJtJmTeC746t1Vuy0F2ZwsTibUfFWeD5kIDBGB/niQQtAWjieaAlvaCoUXEGI0cRGCx0EH3WSBw4pHOZF6I007iJbd8f70yA8GGj4DM7AFeCgFt6qV8gx/Zwmq8KhpPuSI7tV0YIdvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IWRFt479LE6OGkJ7BlaoS01hCQqMLj0Ee9Np6UUoQ2Y=;
 b=CgzSPKyyVYgbbOz9gMXHt9a8HfIPJ7KGK1WMiNVCpttfS/U3m/dn40UeUmKh3dfDtu5zzaBYU8H/bcYWdIh0ZQLqO4yipr0gek7ZT58dRsOZ1Smlbir5wr9eHx7rF2z9FQ2Zt5HXt4hQN4nqkdSgMXfW4dIge5OET6p66G2D1XQxHVCDGp8U0U5o7Sgzv5JSVjCEOqkonm7oRdaolKumZv7++fE9T4zALwhtr+6xrB4zw0xk3bm2VoI6vJGzbIEj5+/F2f3vqT8hBh19K6HtIIcCtficH4KIEkKyeBJHBFazDFJUaYPTDt04mCSf4iHR5VWZQ5fTJ2IrIw2t6GJ9dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 MW4PR11MB6812.namprd11.prod.outlook.com (2603:10b6:303:1ee::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.4; Mon, 30 Nov 2026 21:44:39 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 21:44:33 +0000
Date: Mon, 30 Nov 2026 16:44:30 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Summers, Stuart" <stuart.summers@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: Xe.CI.FULL: failure for Set up for debug configfs group
Message-ID: <aw3uPi8vDq8dBxLI@intel.com>
References: <20261112213508.457213-10-stuart.summers@intel.com>
 <179456666824.19426.5790965030738236310@9ac1b63fe3ea>
 <57fdadb0ee23502791c76080f9a54fe8ea3ca8e9.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <57fdadb0ee23502791c76080f9a54fe8ea3ca8e9.camel@intel.com>
X-ClientProxiedBy: SJ0PR03CA0203.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|MW4PR11MB6812:EE_
X-MS-Office365-Filtering-Correlation-Id: d60442a2-c030-4a12-0ebe-08df4f2b1ed7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|6133799003|18002099003|4143699003|261009220027099003|261009221227099003|261009221727099003|261009223327099003|261009223027099003|5023799004|261022113327099003|261021135927099003|10067099003|11063799006|261022075727099003|261102123227099003|261021130227099003|261026135527099003|261021121427099003|261026130827099003|261026121527099003|261021123027099003|261022105027099003|261022115727099003|261021133027099003|261026140227099003|56012099006|261028144727099003;
X-Microsoft-Antispam-Message-Info: iQvWf5qJF40QgK3JZ0LKIT8MbMworn6MSiyU2v2xb1ZrPJGf/ixPGEgRF4FRQ5g15evbajJGSljXWzd0athFkYmh8t+LgZNzmMAC/gSvlYfOKSVsSqXzrzlLl48aQYerX/KrndXZVfkLQIfeSTHK8k/ymZW7+Hj0hBllXOEUYdH6Ap7YPBTZ8XlLQq3NQ7gFKHtuGOPB8KLTqQ7nNS7ENES2h4oNHkaNwJ3ezb5IrLKFC8sn8CmLEJK5/65CixED0q11WNt54Fah7qo2w6jSioUxKx2/33EEma19WmgOgu+xd/tdV62G1K4+ALk0rZfaBeFj3nesrY7koRxGodv/ipF75rl20UfGgL6UuJmrVU+c3hyxWQPyLWybXDitSyajyqSYEwowL+rjqJlbMhoAvEtZk+IUV/mQICh1vO35tQuFMW/KsM4+2RVOT6f7aNAn0SzGFibxf+5ZF/qT7v3P79a4MPEi2h0SHdpv9VogaC93+DuYmXgfHASk1EACBRoseur1YpdQaVcA/oq0BYhHf8o9f5DNKZ9cLm3LURmLW/fNdVjpU39NK4rqEGd+gQ4gNvDJIqyBhein3E5D5kEuxllRRK3Q50tJmnTlC8DLlLY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(6133799003)(18002099003)(4143699003)(261009220027099003)(261009221227099003)(261009221727099003)(261009223327099003)(261009223027099003)(5023799004)(261022113327099003)(261021135927099003)(10067099003)(11063799006)(261022075727099003)(261102123227099003)(261021130227099003)(261026135527099003)(261021121427099003)(261026130827099003)(261026121527099003)(261021123027099003)(261022105027099003)(261022115727099003)(261021133027099003)(261026140227099003)(56012099006)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?gNbkT1SSKxeOPVEh1uPlmcqV5JZW4W+vCAfXFyuWW1IkNui1uEmAz1xnph?=
 =?iso-8859-1?Q?TQMiBdrcGvCZQT8LKvfNIvXk4OaoRy0GEr3O2xJO0aBroCe24KPdkrgkHy?=
 =?iso-8859-1?Q?I42/ctr9aega+ky1IAMExpagNOcqN3yiTIrc+bMrp7ZSYIZ93QP1jn0C7J?=
 =?iso-8859-1?Q?tgx3YtoeVLi8UpqLdRK3V7Ql0r026TA38vhNQ+bfwbdn5Aj0h2TQP7y+NA?=
 =?iso-8859-1?Q?iBf50qsp8LchlkAl7NQTY16OIdINlnZUa+UH6PxoXFBq/A88RDl4rdqqKd?=
 =?iso-8859-1?Q?KzTUTRZPZyE0T1Qd1owwBo/1vs64DPtoqJB2VcppIPIAknbBEnjDSM95Gm?=
 =?iso-8859-1?Q?zqaFZwyLwx9sdACaDE+oUYUmKE+IhihWBIdWuVIngKRIRSmqgX/eXHunni?=
 =?iso-8859-1?Q?LyFh+cp5TWn0yl4d2A8AW41I/KD3Q8UqqGkui8yWu1hsnPV/7ibOfLboom?=
 =?iso-8859-1?Q?02saKXkoDJmEmZhW64kF5AjEke8I83A8qCfeI88OA+O0D8vqy2sO3u+4e8?=
 =?iso-8859-1?Q?IY5bQO6vRKjYlggH7nb5pyDBvnhh3rnp01CGHdiQkq/lazCg6p52PLFcSn?=
 =?iso-8859-1?Q?n4idhWvTWLyGI5DyVfWliDjMQKQJlsaLOL5GOzB9vuhaWQXlR3LLoytTx7?=
 =?iso-8859-1?Q?+zUSh5NNG08XBxwXVOmurvmwYxw9BQ5WAPqttVB2FOhPgKA4pek8JupA06?=
 =?iso-8859-1?Q?/csLRf1ll5U1ASLBcaQj0OmaVIRCdhOzecp7RH/yCJB45YIvzv8XnrkLXL?=
 =?iso-8859-1?Q?LCLuz3PvEv7Lx85RvbjvhwXlzsfilvUz387jW0ETMJRvTGxDIgbHqsWJPk?=
 =?iso-8859-1?Q?tBtqwmBr9lQ7cxtWXnrvXQy/RqJyqm9xJQq6CUd0YoJW2MtG8+jbgPTHTf?=
 =?iso-8859-1?Q?4N+iyi3iMFXkJLbYthQGdvumc7prCHLeJtP6D5AJtvm40OdxSIp7RiPYrG?=
 =?iso-8859-1?Q?BiW/hugXdjo5WoP3wKfC5sS/bVLVgNvDtKpztQ1kqyH0uiIIDqaSwVCycT?=
 =?iso-8859-1?Q?E8Hi4B3v8LzFDdZ3+OdLBSHxHMzAVMKrx0ThcybMzM9x/sDMIVAg0NifEi?=
 =?iso-8859-1?Q?3nIptt7m5lILOm0jju0mgB8RB5WhgkZCIvgRgejUzEiGfjtHuoX4XwbSkB?=
 =?iso-8859-1?Q?YQDwMM5eykfJIVJhZlc+l18Qbj0M+U2+yymrgqm1OrgbpScsQYTpA+7j1b?=
 =?iso-8859-1?Q?xVX4O3eHdXDDg+XqswuLXTEBwFdENeoCmitZUGLVSvT2XpO8xOnl0dxr9o?=
 =?iso-8859-1?Q?zoYmtlPu10UALZrqrb7AHCY60oAim/TZevOjltDfCnEMyoFp4Oew2xSqeP?=
 =?iso-8859-1?Q?k+HOhBeRnoXDw/wkblWrb5IOBAVaXOEtki3/Sdac6qtaO9nrqInLMQ3qc8?=
 =?iso-8859-1?Q?jOkh4uGITW49O8j5YZhRfNyEVu/DTue5JGwKU1WYgFql0fv68rlbYN69+W?=
 =?iso-8859-1?Q?yfH4jEeod8AoKokZolqxLTvJTQlLPgXH0VAwC/C/G1U0GkXhm+rQeXwoRC?=
 =?iso-8859-1?Q?B/AjmoNE3F1g8L2yT5bkUs2vcHW5zwh3F+7h3q7gh3Xhp4kxfVsyiUsDhM?=
 =?iso-8859-1?Q?TPcRrE2omc/ffqKbDx2T7m+XLsGZio0G21UCy0ceB+7hk5SUW+gm/+EXdX?=
 =?iso-8859-1?Q?PgGzACuWV53lu9ULvqpgQP8miKj9GIHRGk4wTgiNQF7HxTm6zUYRM49Uaz?=
 =?iso-8859-1?Q?frPS/Tma3uiOqbd/nI4aS7wF1MF2cqMAyH4ltGNFS/xPZQkFuiMxVml+Xh?=
 =?iso-8859-1?Q?W7RJBoZgigikNz66vekHFOWrgUzjLxwWnE5D+ilDz12JvEewBcXObhuFv0?=
 =?iso-8859-1?Q?3Sl/g0//Mw=3D=3D?=
X-Exchange-RoutingPolicyChecked: W95z/soAZHOz6nssMIKwMk31wbtgEO2gz/l6kynE1mPDV0SkHee+TEUIpQNQsbJ6cLdk9f3VvnRTN57zRW38/YjMNJy8eTcVllcfD2uNvTFXSJw2rMGVnkmad4W9tDpuTY6cM4S2wTkojO6+2LoHoPmyEfYSKX8wJ3frQ0F6JIM+HlUJZRrfCPW2aNn8HU97CX0palR+/y9n7qX8cS09o5OlJ+SAU60k5II0TiIXybyOrbnT7Tz4dIii3AZY5w2h2kJ0d1zsV6tXWT1Clmd/QmIjeqSDo1NZ2qEzHctCUyPiFrRMb6TtF2q1GZfF+KNMkhUYpODB7BxBTWH0kvRttw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d60442a2-c030-4a12-0ebe-08df4f2b1ed7
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:44:33.2098 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y0JG/HgHka1JC8hpWL5jh0g3WtyNF6fPv3qxA2Rgdo7fR7tl7j8vvyg5ZedUEtitULpMwRjEyxV33mhwo87Baw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6812
X-OriginatorOrg: intel.com
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 09:11:31PM +0000, Summers, Stuart wrote:
> On Fri, 2026-11-13 at 10:44 +0000, Patchwork wrote:
> > Patch Details
> > Series: Set up for debug configfs group URL:
> > https://patchwork.freedesktop.org/series/178440/ State: failure
> > Details:
> > https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-178440v1/index.html 
> > CI Bug Log - changes from xe-6129-
> > ff450c62bc560177d72d0520f53ed445bbf704f6_FULL -> xe-pw-
> > 178440v1_FULLSummaryFAILURE
> > Serious unknown changes coming with xe-pw-178440v1_FULL absolutely
> > need to be
> >  verified manually.
> > If you think the reported changes have nothing to do with the changes
> >  introduced in xe-pw-178440v1_FULL, please notify your bug team
> > (I915-ci-infra@lists.freedesktop.org) to allow them
> >  to document this new failure mode, which will reduce false positives
> > in CI.
> > Participating hosts (3 -> 3)No changes in participating hosts
> > Possible new issuesHere are the unknown changes that may have been
> > introduced in xe-pw-178440v1_FULL:
> > IGT changesPossible regressions *
> > igt@xe_fault_injection@exec-queue-create-fail-xe_exec_queue_create:sh
> > ard-bmg: PASS -> ABORT
> 
> I looked here and it seems like we have an unrelated memory corruption
> on teardown right now :(
> 
> Here's another one with a kind of similar signature on the fault
> injection test (this one is known per CI-buglog...)
> https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-178440v1/shard-bmg-4/dmesg11.txt
> 
> I don't think this should block here. I see a new series here we'll
> probably want: https://patchwork.freedesktop.org/series/176848/
> 
> But otherwise IMO we should be ok to merge these.

I agree, but sorry for the delay... it now conflicts.
Could you please rebase and resend it?

> 
> Thanks,
> Stuart
> 
> > Known issuesHere are the changes found in xe-pw-178440v1_FULL that
> > come from known issues:
> > IGT changesIssues hit * igt@kms_big_fb@linear-64bpp-rotate-270:shard-
> > bmg: NOTRUN -> SKIP (Intel XE#2327)
> >  * igt@kms_big_fb@x-tiled-8bpp-rotate-90:shard-lnl: NOTRUN -> SKIP
> > (Intel XE#1407)
> >  *
> > igt@kms_big_fb@x-tiled-max-hw-stride-32bpp-rotate-0-async-flip:shard-
> > lnl: PASS -> FAIL (Intel XE#1231)
> >  * igt@kms_big_fb@y-tiled-16bpp-rotate-90:shard-lnl: NOTRUN -> SKIP
> > (Intel XE#1124) +2 other tests skip
> >  * igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip:shard-
> > bmg: NOTRUN -> SKIP (Intel XE#1124)
> >  *
> > igt@kms_bw@connected-linear-tiling-2-displays-target-2160x1440p:shard
> > -lnl: NOTRUN -> SKIP (Intel XE#7679)
> >  * igt@kms_bw@linear-tiling-3-displays-target-3840x2160p:shard-bmg:
> > NOTRUN -> SKIP (Intel XE#367)
> >  * igt@kms_bw@linear-tiling-4-displays-target-3840x2160p:shard-lnl:
> > NOTRUN -> SKIP (Intel XE#8365)
> >  * igt@kms_ccs@bad-pixel-format-4-tiled-mtl-mc-ccs:shard-bmg: NOTRUN
> > -> SKIP (Intel XE#2887)
> >  * igt@kms_ccs@bad-rotation-90-y-tiled-gen12-mc-ccs:shard-lnl: NOTRUN
> > -> SKIP (Intel XE#2887) +3 other tests skip
> >  * igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs:shard-bmg: NOTRUN
> > -> INCOMPLETE (Intel XE#7084 / Intel XE#8150) +1 other test
> > incomplete
> >  * igt@kms_chamelium_color_pipeline@plane-ctm3x4:shard-lnl: NOTRUN ->
> > SKIP (Intel XE#7358)
> >  * igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4:shard-bmg:
> > NOTRUN -> SKIP (Intel XE#7358)
> >  * igt@kms_chamelium_hpd@hdmi-hpd-for-each-pipe:shard-lnl: NOTRUN ->
> > SKIP (Intel XE#373) +2 other tests skip
> >  * igt@kms_color_pipeline@plane-ctm3x4@pipe-a-plane-3:shard-lnl:
> > NOTRUN -> SKIP (Intel XE#6969) +5 other tests skip
> >  * igt@kms_content_protection@atomic-hdcp14:shard-lnl: NOTRUN -> SKIP
> > (Intel XE#7642)
> >  * igt@kms_content_protection@lic-type-0@pipe-a-dp-1:shard-bmg:
> > NOTRUN -> FAIL (Intel XE#3304 / Intel XE#7374)
> >  * igt@kms_content_protection@srm@pipe-a-dp-1:shard-bmg: NOTRUN ->
> > FAIL (Intel XE#3304)
> >  * igt@kms_content_protection@suspend-resume@pipe-a-dp-2:shard-bmg:
> > NOTRUN -> FAIL (Intel XE#1178 / Intel XE#3304 / Intel XE#7374)
> >  * igt@kms_cursor_crc@cursor-offscreen-512x170:shard-lnl: NOTRUN ->
> > SKIP (Intel XE#2321 / Intel XE#7355)
> >  * igt@kms_cursor_crc@cursor-rapid-movement-128x42:shard-lnl: NOTRUN
> > -> SKIP (Intel XE#1424)
> >  * igt@kms_cursor_crc@cursor-rapid-movement-32x10:shard-bmg: NOTRUN -
> > > SKIP (Intel XE#2320)
> >  * igt@kms_cursor_legacy@short-busy-flip-before-cursor-toggle:shard-
> > lnl: NOTRUN -> SKIP (Intel XE#323 / Intel XE#6035)
> >  * igt@kms_dirtyfb@fbc-dirtyfb-ioctl:shard-bmg: NOTRUN -> SKIP (Intel
> > XE#4210 / Intel XE#7467)
> >  * igt@kms_dsc@dsc-with-formats-bigjoiner:shard-lnl: NOTRUN -> SKIP
> > (Intel XE#8265) +1 other test skip
> >  * igt@kms_flip@2x-flip-vs-dpms-on-nop-interruptible:shard-lnl:
> > NOTRUN -> SKIP (Intel XE#1421) +3 other tests skip
> >  * igt@kms_flip@flip-vs-expired-vblank@a-edp1:shard-lnl: PASS -> FAIL
> > (Intel XE#301) +1 other test fail
> >  *
> > igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling
> > :shard-lnl: NOTRUN -> SKIP (Intel XE#7178 / Intel XE#7351)
> >  *
> > igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-upscaling:s
> > hard-bmg: NOTRUN -> SKIP (Intel XE#7178 / Intel XE#7351) +1 other
> > test skip
> >  *
> > igt@kms_frontbuffer_tracking@drrs-1p-primscrn-cur-indfb-draw-render:s
> > hard-lnl: NOTRUN -> SKIP (Intel XE#6312 / Intel XE#651) +3 other
> > tests skip
> >  * igt@kms_frontbuffer_tracking@drrs-modesetfrombusy:shard-bmg:
> > NOTRUN -> SKIP (Intel XE#2311) +4 other tests skip
> >  *
> > igt@kms_frontbuffer_tracking@drrshdr-2p-primscrn-cur-indfb-move:shard
> > -lnl: NOTRUN -> SKIP (Intel XE#7905) +9 other tests skip
> >  *
> > igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-shrfb-plflip-blt:shard-
> > lnl: NOTRUN -> SKIP (Intel XE#656 / Intel XE#7905) +6 other tests
> > skip
> >  * igt@kms_frontbuffer_tracking@fbc-rgb565-draw-mmap-wc:shard-bmg:
> > NOTRUN -> SKIP (Intel XE#4141) +1 other test skip
> >  * igt@kms_frontbuffer_tracking@fbc-tiling-y:shard-lnl: NOTRUN ->
> > SKIP (Intel XE#1469 / Intel XE#7399)
> >  * igt@kms_frontbuffer_tracking@fbcdrrs-abgr161616f-draw-blt:shard-
> > lnl: NOTRUN -> SKIP (Intel XE#7061 / Intel XE#7356) +1 other test
> > skip
> >  *
> > igt@kms_frontbuffer_tracking@fbcdrrshdr-1p-primscrn-spr-indfb-draw-blt
> > :shard-lnl: NOTRUN -> SKIP (Intel XE#6312) +4 other tests skip
> >  *
> > igt@kms_frontbuffer_tracking@fbcdrrshdr-abgr161616f-draw-mmap-wc:shar
> > d-lnl: NOTRUN -> SKIP (Intel XE#7061) +2 other tests skip
> >  *
> > igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-spr-indfb-fullscreen:
> > shard-bmg: NOTRUN -> SKIP (Intel XE#2313) +6 other tests skip
> >  * igt@kms_frontbuffer_tracking@fbcpsrhdr-rgb565-draw-blt:shard-lnl:
> > NOTRUN -> SKIP (Intel XE#7865) +4 other tests skip
> >  *
> > igt@kms_plane@pixel-format-4-tiled-mtl-mc-ccs-modifier-source-clamping
> > :shard-lnl: NOTRUN -> SKIP (Intel XE#7283)
> >  * igt@kms_pm_dc@dc5-retention-flops:shard-lnl: NOTRUN -> SKIP (Intel
> > XE#3309 / Intel XE#7368)
> >  * igt@kms_psr2_sf@fbc-pr-overlay-primary-update-sf-dmg-area:shard-
> > lnl: NOTRUN -> SKIP (Intel XE#2893 / Intel XE#7304)
> >  * igt@kms_psr2_sf@fbc-psr2-overlay-primary-update-sf-dmg-area:shard-
> > lnl: NOTRUN -> SKIP (Intel XE#2893 / Intel XE#4608 / Intel XE#7304)
> >  * igt@kms_psr2_sf@fbc-psr2-overlay-primary-update-sf-dmg-area@pipe-
> > a-edp-1:shard-lnl: NOTRUN -> SKIP (Intel XE#4608)
> >  * igt@kms_psr2_sf@fbc-psr2-overlay-primary-update-sf-dmg-area@pipe-
> > b-edp-1:shard-lnl: NOTRUN -> SKIP (Intel XE#4608 / Intel XE#7304)
> >  *
> > igt@kms_psr2_sf@pr-overlay-plane-move-continuous-exceed-fully-sf:shar
> > d-bmg: NOTRUN -> SKIP (Intel XE#1489)
> >  * igt@kms_psr@pr-dpms:shard-lnl: NOTRUN -> SKIP (Intel XE#1406)
> >  * igt@kms_psr@psr2-primary-page-flip:shard-bmg: NOTRUN -> SKIP
> > (Intel XE#2234 / Intel XE#2850) +3 other tests skip
> >  * igt@kms_rotation_crc@bad-tiling:shard-lnl: NOTRUN -> SKIP (Intel
> > XE#3904 / Intel XE#7342)
> >  * igt@kms_vrr@seamless-rr-switch-vrr:shard-bmg: NOTRUN -> SKIP
> > (Intel XE#1499 / Intel XE#9271)
> >  * igt@xe_evict@evict-beng-cm-threads-small:shard-lnl: NOTRUN -> SKIP
> > (Intel XE#6540 / Intel XE#688) +2 other tests skip
> >  * igt@xe_exec_balancer@once-virtual-rebind:shard-lnl: NOTRUN -> SKIP
> > (Intel XE#7482) +4 other tests skip
> >  *
> > igt@xe_exec_basic@multigpu-no-exec-bindexecqueue-userptr-invalidate:s
> > hard-lnl: NOTRUN -> SKIP (Intel XE#1392)
> >  * igt@xe_exec_fault_mode@many-execqueues-multi-queue-prefetch:shard-
> > lnl: NOTRUN -> SKIP (Intel XE#8374) +1 other test skip
> >  *
> > igt@xe_exec_multi_queue@one-queue-preempt-mode-fault-priority-smem:sh
> > ard-lnl: NOTRUN -> SKIP (Intel XE#8364) +6 other tests skip
> >  *
> > igt@xe_exec_multi_queue@two-queues-preempt-mode-fault-close-fd-smem:s
> > hard-bmg: NOTRUN -> SKIP (Intel XE#8364) +4 other tests skip
> >  *
> > igt@xe_exec_threads@threads-multi-queue-mixed-shared-vm-userptr-rebind
> > :shard-bmg: NOTRUN -> SKIP (Intel XE#8378) +1 other test skip
> >  * igt@xe_exec_threads@threads-multi-queue-rebind:shard-lnl: NOTRUN -
> > > SKIP (Intel XE#8378) +1 other test skip
> >  * igt@xe_fault_injection@probe-fail-guc-xe_guc_ct_send_recv:shard-
> > bmg: PASS -> ABORT (Intel XE#9463)
> >  * igt@xe_gpgpu_fill@offset-4x4:shard-lnl: NOTRUN -> SKIP (Intel
> > XE#7954)
> >  * igt@xe_mmap@small-bar:shard-lnl: NOTRUN -> SKIP (Intel XE#512 /
> > Intel XE#7323 / Intel XE#7384)
> >  * igt@xe_multigpu_svm@mgpu-latency-copy-prefetch:shard-bmg: NOTRUN -
> > > SKIP (Intel XE#6964)
> >  * igt@xe_page_reclaim@boundary-split:shard-lnl: NOTRUN -> SKIP
> > (Intel XE#7793)
> >  * igt@xe_pat@pat-sw-hw-suspend:shard-bmg: NOTRUN -> FAIL (Intel
> > XE#7695)
> >  * igt@xe_pm@d3cold-mocs:shard-lnl: NOTRUN -> SKIP (Intel XE#2284 /
> > Intel XE#7370)
> >  * igt@xe_pm@s2idle-basic:shard-lnl: PASS -> ABORT (Intel XE#9362) +1
> > other test abort
> >  * igt@xe_pm@s3-vm-bind-prefetch:shard-lnl: NOTRUN -> SKIP (Intel
> > XE#584 / Intel XE#7369)
> >  * igt@xe_query@multigpu-query-mem-usage:shard-lnl: NOTRUN -> SKIP
> > (Intel XE#944)
> >  * igt@xe_sriov_admin@exec-quantum-write-readback-vfs-disabled:shard-
> > lnl: NOTRUN -> SKIP (Intel XE#7174)
> >  * igt@xe_sriov_scheduling@equal-throughput-normal-priority:shard-
> > lnl: NOTRUN -> SKIP (Intel XE#8339)
> >  * igt@xe_wedged@wedged-at-any-timeout:shard-lnl: NOTRUN -> DMESG-
> > WARN (Intel XE#8963)
> > Possible fixes * igt@kms_rotation_crc@multiplane-rotation:shard-bmg:
> > DMESG-WARN (Intel XE#7774) -> PASS
> >  * igt@kms_vrr@flip-suspend@pipe-a-edp-1:shard-ptl: FAIL (Intel
> > XE#4227 / Intel XE#7397) -> PASS +1 other test pass
> >  * igt@xe_exec_fault_mode@atomic-many:shard-bmg: FAIL (Intel XE#8578)
> > -> PASS
> >  * igt@xe_fault_injection@vm-bind-fail-xe_vma_ops_alloc:shard-bmg:
> > ABORT (Intel XE#9463) -> PASS
> >  * igt@xe_pm@s4-mocs:shard-lnl: DMESG-WARN (Intel XE#7727) -> PASS
> >  * igt@xe_pm@s4-multiple-execs:shard-ptl: DMESG-WARN (Intel XE#9391)
> > -> PASS
> > Warnings * igt@kms_hdr@brightness-with-hdr:shard-bmg: SKIP (Intel
> > XE#3544) -> SKIP (Intel XE#3374 / Intel XE#3544)
> >  * igt@kms_tiled_display@basic-test-pattern-with-chamelium:shard-bmg:
> > SKIP (Intel XE#2509 / Intel XE#7437) -> SKIP (Intel XE#2426 / Intel
> > XE#5848)
> >  * igt@xe_survivability@runtime-survivability:shard-bmg: DMESG-WARN
> > (Intel XE#9365) -> DMESG-WARN (Intel XE#9762)
> >  * igt@xe_wedged@basic-wedged:shard-bmg: ABORT (Intel XE#8963 / Intel
> > XE#9463) -> DMESG-WARN (Intel XE#8963)
> >  * igt@xe_wedged@cold-reset-wedged:shard-bmg: SKIP (Intel XE#9747) ->
> > ABORT (Intel XE#9463)
> > Build changes * Linux: xe-6129-
> > ff450c62bc560177d72d0520f53ed445bbf704f6 -> xe-pw-178440v1
> > IGT_9189: 9189
> >  xe-6129-ff450c62bc560177d72d0520f53ed445bbf704f6:
> > ff450c62bc560177d72d0520f53ed445bbf704f6
> >  xe-pw-178440v1: 178440v1
> 
