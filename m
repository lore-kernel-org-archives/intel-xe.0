Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC00606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 00:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lMx5CMZn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF09710E57C;
	Tue, 15 Dec 2026 00:32:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F02710E18A
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 00:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797294741; x=1828830741;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=r8DX07/yu72f6vo8OiN8kMLGhJbZNRGR39GybMvVJQk=;
 b=lMx5CMZnX4cZgOc2gbgidbcHO3tJdTJW2qGn+TrU7rIvQHlPMkUfHW72
 4PfvTj9uCqnF9L2Vnnp63G8Obq19gty8092acazhwgfBzzFYQmZYgOscY
 JAzxcuK0UGpxU/nLYeQGyH7KRtcgvV2d7w2SYSOq5iyeJOZ4Wc91ewlDp
 MJdjJYHWMHI1MEW+zfDwLVNjhrjaCDNlsH6LaJCyEv7bhPHh10zZ4qKim
 7Z5TM8yyRSc5YAXuHSjs7GkJnewzEqEtWbmfldalSXcz9dOUZDhk6SN4D
 dvi1fxCfdBPmJrdSUlLJfGhRYaRAIv8o7jtvhJyYpsxOG33Ta17YSvRt7 Q==;
X-CSE-ConnectionGUID: 8UOkRAzhS5OcOoHQY2hD6Q==
X-CSE-MsgGUID: 0SDoZ3wkTGCwO9a0up1g4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6212966"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6212966"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:32:21 -0800
X-CSE-ConnectionGUID: E8WT7SGVTlGZFmSM9HAlxA==
X-CSE-MsgGUID: Xk7ChzplSrObmplW3j9JgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="17008282"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:32:20 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 16:32:19 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 16:32:19 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.45) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 16:32:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wmwk+gcuUHmjeUzPxBRyuZp9kk2TBpraRsF7GMRCbyFDe5GF0qOtXuXeQLcCe0Hh8HrwzrPHxE/5Lwzs9OxqMUpdZ3rrkJ/T5QRFt46jB9Byqc3kthmEmxjVKWhFqWkPVa/2zhD2etOmmqrEGk44w4j5Av4N0+T6/ArGmmNW1d0hlT0nnwzZ29rgXOoznA4RUEO82RaSDFutv+O8WqOwDlKOlJMicnfCndFPxkXa84F1yJHy3p2+7gfy4ApwBfAgh100GTrtHRbiLudlvIrETRI8qbiC0pqkeaXpuNxi3TNreoBjl2ggvRnJno5pS9TXyevG3z7e3loouRGFHM6DtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r8DX07/yu72f6vo8OiN8kMLGhJbZNRGR39GybMvVJQk=;
 b=YpajV5L/GgoNwyJQD+WpRnLc3R1fXjCltXtUJeDJ1AnRQyIqnHME4HYlo96wJDIMzENweP553fCnYEATw/ENS+pZotJqo3AOLlFgXwAP5bOysFyv8rYQnaUNu54zUCiBEzyb58IzhnV0fUy1j3u9U77scCtHeeLXl/vgg933WTIE0EAWP5QM3zlWRFEPIsuMtDMNJnfojE2mwgFXERp1eCM8HgfcuiHCEi4w1nk2NVB7Gk+AA9rubjh3tjSaqAl2ESQ3qRudsHdF66B/AmdNJ9hJYpMGYxYr2UvBXR6X5ky1t0Wx5YE67fYTv+xVsFaxASUsG0Qs2lv47WDLv5vbKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA1PR11MB7754.namprd11.prod.outlook.com (2603:10b6:208:421::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:31:50 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 00:31:50 +0000
Date: Mon, 14 Dec 2026 16:31:48 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Shuicheng Lin <shuicheng.lin@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: Re: [PATCH v2 0/3] drm/xe/guc: Fix suspend wait racing a GT reset
Message-ID: <ayCKdL3OYEivi8gC@gsse-cloud1.jf.intel.com>
References: <cover.1797239233.git.shuicheng.lin@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797239233.git.shuicheng.lin@intel.com>
X-ClientProxiedBy: MW3PR05CA0008.namprd05.prod.outlook.com
 (2603:10b6:303:2b::13) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA1PR11MB7754:EE_
X-MS-Office365-Filtering-Correlation-Id: 562ce3db-538e-4fd6-878c-08df5a42cf2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|56012099006|261009223027099003|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1jqyGk5ly/efOC+fphYkuHEwPbHaqmKdV1n4P8lnq+Y4wo6fd1Cvl6yM7RZbEX7utmHoIcLS+kaHIc+HdLEKfuIWFFRpaW4BrU9bNb/JUWEq7ZOouT59M5SUhTN1yX3OkV0zkAbQmD8oODDHFI678to5Xy/wRSfcddCQEPwQskjm+5DATjHsR4cFwpUPNQquu1o5WCOMQmApkA6o2LZ7vzvItWXuc8l4NbiEoJNl/L66LFU4FfljtdjkxIfcAXIleP/6M7kFl7s8L0XttlaTuIybMNb7AFA9j03KX4AhXte8MXIcPV9ejm/QtlaALZX2dF43icfLt4cJFRnJsOxMthEe1WE48XeWvF1CFM+UytfJ+gaooShef899Pd5BefhQdB7MTcsB05/97l06kKgaw/vUcz0NTCIvz4jAgxNBSQhTrK+Bek6tV7R/W1edn7WMNSPR4dMVNfhPx9F8HS/T+oVmjpwdhpZBNaS7fT1nG6lJk7vpY/1johlKLBSfYf3apownoqyX3tkz/S3MHB9ZQhMXbjmocVy5abiI8LhjyTykQlq4Solk8dvQxQ95az6XCcSOhCKlrfl7jdThcCjya7gfGjgMV1fpYXcajLPWYvg+RpuWtnr2UD3In61psIXr
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yOeGIjCjb40Xvy1F7cBJZBIRwNL66HlF5uAlmrfLZH2aBtDpcze0+HMfWTlF?=
 =?us-ascii?Q?7JlBeVjYklEI8rfM35EWIbHwW+e8udpAE79pSUSV+davtQg46KPeMgMOBs+f?=
 =?us-ascii?Q?9OHpanQBkPzT3mqK0sihceDaWAzK8LzQvuUMmDCdvXzeoLwFPCIIz10TNy12?=
 =?us-ascii?Q?k21sCu0f2QyWST5UXVR6igGnpAeYlepS3m3ev0nEl6bxRyi4GbW+v0miVBQ8?=
 =?us-ascii?Q?TPSyzpbe4KSNnfYUDA357JR4kGipfdGO0qpb1Cec7quHIK4pvzuUTp+5h0DY?=
 =?us-ascii?Q?ar5fLPavIF/YtTMsAJzJbWMgRVDMumaXJLMOwuvonW3XzDnj5AHm9PoSWp2A?=
 =?us-ascii?Q?XfVErhY9lguORNvi00Fn9oO+7zISIMGu+z3nHHnxIPDefLNJrp+g9XcHncRT?=
 =?us-ascii?Q?xo39weiHRoqfGxT0M+fdCCp2FcwjjeRRPlY2jNdREAT+mvvrvHRctkpseoCv?=
 =?us-ascii?Q?UUKxVusi4a7kJuBRPkrZ7/NSrc/NDj1Sf2F1MrAvPKBEfa1oOf7KMBmQvG8V?=
 =?us-ascii?Q?lsDAfbGzqcA5swQDP2SP2sprDAfbPcx9cJwKUpkxCeYd++R+GdhsDU8XdeFn?=
 =?us-ascii?Q?kzWQPU11QX8Bxs8jol1jVYW6wLiXE92YtEoIr4n3DsquOoVs8l9Nr5IfbLVq?=
 =?us-ascii?Q?OCDkz6tCLkIp3fWG4HTCkqvDYnySGCF89ZC1WFff7QDfepgAQuy2azYB3z/b?=
 =?us-ascii?Q?ZZ6DUhWzsAvuNLQjBc2Opq82OrjIDSr51DcdRnt0/Ul/+i/QQF0+p7Fjb2vp?=
 =?us-ascii?Q?qqpIn61N4cVLhWU044Y5EG1Q5FHz82ttBQmGfhfqb1SFO544kp1x9Rwyycko?=
 =?us-ascii?Q?Sucnwe8jfcXq5rnJELrKZmraWyBVp26ubgWoIRxPaE+fBNMB1BrhkgztReLY?=
 =?us-ascii?Q?AVQt45sVy9dFlGEJm5fFNsaqNlwUt2cHGOkusG0xS0iFVdfbTNfxjNpehR+S?=
 =?us-ascii?Q?NjW8nh3cMcWQRsNej0e7OcDkxMZC0N0LMfze/hAXuwg9Hx9Cb8HU4atzEc9m?=
 =?us-ascii?Q?yNO5dwzxN3tCBS6k/SWMy13/4IdBcDv67ykcQXeixKDq31fjhsX7l5CKDaBJ?=
 =?us-ascii?Q?bS8WsC2MbzaCcoUqzxLEe8U4IKBPAYniMEdcWjwGbYi/EbOlKXSnrWIt6cC7?=
 =?us-ascii?Q?DkESLy38lfUVjAYgA88I3wcI6jIl6Yt8jMpabFfd+dpM4aNQnc66+4MZRzLr?=
 =?us-ascii?Q?kEZt5gLTYzIYJeHn2FIDP5GRw1Q8z88KoiepX96xoRXOeun4CnNU6eO40SZT?=
 =?us-ascii?Q?kzlFqasSgn+VtF1X4dF6Z0vOpYToCFKSaL7zJp1naEfHxZcRC6SYKAmVMacn?=
 =?us-ascii?Q?h8A1c71LmjrC/6WWALeF/CQUHfMGRZUqKoV0T1bW8BjDLCsNbHq4SBZl8Kdi?=
 =?us-ascii?Q?jA6IkzRk1tdR8QruomDNoIAaAyLpMA+Gyf+4iYp8MOAG7iKFIk8J77aq0aUi?=
 =?us-ascii?Q?8Ws/k8tzSDMrVY1MopDbtTseHxyByHhwdeQKJSDWvgDqDMP6vujw18B16oDJ?=
 =?us-ascii?Q?6KYzMWXOS3cdT0aiH7+U0sK5Qnvvq+eqEVO9PfbCjmHPUv1n9rAzf12qC8TZ?=
 =?us-ascii?Q?jI5mBfLlqJ4fgfdtpNp5K6wwSwf8cUuoMjc/iR5VTCzsYjE1292taOpAMz1L?=
 =?us-ascii?Q?fk1SF5J2KGRDzRqdBG1TG3xk2fGZqwJN/zMhgVluCjyhNFIu2trIhC31aGGL?=
 =?us-ascii?Q?Xo6WH1/2kBJqieGgZMM3NK3i2NgLwJ63bl+KAlwsEOHR/4ygAoM60IL1bMOo?=
 =?us-ascii?Q?P/4hw6z22pskuNqvtn+igDPpX9AHhBU=3D?=
X-Exchange-RoutingPolicyChecked: khvsJcaTNQxIuQKqc+p0jd8m68M77K7SnbRCk0B5bJKOCeDayNcrU6X3LgNOBpX40ogcTXd4u+lxOx43XelEVKFvdg2K8tzFKWnv3L6qNL6YDV6dvZnaP+SXrPbSCKT9ng/Tq3i6kcxyk7/D6DT3jti+YNy6slQoxspHM7fcE0E7KDs9dAeVRHeCLMJ5XCWGlO45JEU3f7TfjQy6pww/pDrZp3+MwrieITEfr5t/YI1CDepz70erZ8K6s55axm0lE7oE5S+b9P+/Xul10LmqixoBZGhsaa9EDRalTMPZGw1Qxm+umEbSGnv7DLbMyoczQtvQfoUszdkhzX3CNAbxZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 562ce3db-538e-4fd6-878c-08df5a42cf2e
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:31:50.2793 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4jVAPvZRSdSokqHk9/bN798uWRmLGFIlqblYy5c4/GvL38Xuy3Ar9O2p8ZhskzcvPC3VXMsCQ56jN2I7MupnqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7754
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:34:33AM -0800, Shuicheng Lin wrote:
> When a GT reset is queued, GuC submission is marked stopped before the
> reset worker walks the exec queues. guc_exec_queue_wait_suspend_done()
> treats "stopped" as "suspend done", so a suspend issued in that window,
> or after the walk, is reported complete while suspend_pending is still
> set. The hw engine group mode switch then resumes the queue and trips:
> 
>   Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)` failed!
> 
> CI has hit this on BMG (see the Link tags in patch 3). With that assert
> out of the way, a second one shows up, a stale SUSPEND message left
> queued by the reset walk:
> 
>   Assertion `added` failed!
> 
> Patch 1 fixes a VF busy-loop in the interruptible suspend wait when a
> signal is pending. It is independent, but patch 3 removes the "stopped"
> exit that currently ends that loop at a reset, so it goes first.
> 
> Patch 2 drops the stale SUSPEND (and any RESUME ahead of it) when the
> reset walk completes a suspend. It does not depend on patch 3, and goes
> before it so no commit in the series has patch 3 without it.
> 
> Patch 3 is the main fix. The wait no longer ends on "stopped". If a GT
> reset is in flight it waits on ct.wq for submission to restart, then
> restarts the suspend timeout, so a slow reset does not ban the queue.
> The time spent waiting for resets is bounded by one suspend timeout, so
> a stuck reset can't block the preempt fence worker or the hw engine
> group indefinitely. Waiters are also woken when a queue is wedged
> without a reset, and undoing a failed mode switch no longer waits again
> for a queue that is already reset or banned.
> 
> Changes in v2, all for Sashiko's review of v1:
> - Patch 1: unchanged.
> - Patch 2: keep a RESUME if the queue has been resumed again since,
>   which can happen without patch 3.
> - Patch 3: only allow the extra timeout for a stopped GuC on a device
>   that is not wedged and with reset budget left; wake the waiters for
>   the reset once after the reset walk and wedging without a reset
>   rather than for each queue; fail the creation of a user exec queue
>   that raced with wedging.
> 
> v1: https://lore.kernel.org/intel-xe/cover.1797228394.git.shuicheng.lin@intel.com/
> 
> Testing, on BMG with fault-mode IGT tests looped with concurrent GT
> resets (debugfs force_reset and xe_exec_reset stress):
> - Native, this series: 30 minutes with 921 GT resets: 0 asserts, 0 queue
>   bans, no lockdep splats, hangs or wedges. Unpatched, the
>   suspend_pending assert reproduces within a minute.
> - Native, this series before the last change to the extra timeout (the
>   same code otherwise): a suspend/resume phase, another 30 minute run
>   with 937 GT resets, and runs with a 3s debug delay injected before and
>   after the reset walk to widen the window (220 GT resets): 0 asserts, 0
>   bans, no lockdep splats, hangs or wedges.
> - SR-IOV PF, on an earlier revision with the same reset handling: the
>   same stress plus VF enable/disable with LMEM provisioning.
>   Unpatched: 4 suspend_pending and 3 `added` asserts. Patched: none, and
>   no lockdep splats. This stress eventually hits an existing PF deadlock
>   (VF LMEM provisioning holding the PF master mutex vs. the GT reset
>   waiting for the PF restart worker), with or without this series; that
>   will be reported separately.
> - checkpatch --strict and W=1 build clean for each patch (except the
>   long quoted assert line).
> 
> An AI coding assistant was used for the root-cause analysis, drafting the
> code and commit messages, review iterations and running the tests on the
> DUTs. All changes were reviewed and tested by the author.
> 
> Shuicheng Lin (3):
>   drm/xe/guc: Don't spin in the VF suspend wait when a signal is pending

Bommu, Krishnaiah is also looking at this - he has series but patchworks
is down for me atm, so no link. I suggested the below which I believe
can replace the final two patches here...

Can you two coordinate together?

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 179e1657a0fe..a45230516e83 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2549,8 +2549,7 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
         * case and the queue is torn down asynchronously.
         */
#define WAIT_COND \
-       (!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
-        xe_guc_read_stopped(guc))
+       (!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))
 
retry:
        if (blocking) {
@@ -2745,6 +2744,7 @@ static const struct xe_exec_queue_ops guc_exec_queue_ops = {
static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
{
        struct xe_gpu_scheduler *sched = &q->guc->sched;
+       struct xe_sched_msg *msg = q->guc->static_msgs + STATIC_MSG_SUSPEND;
        bool do_destroy = false;
 
        /* Stop scheduling + flush any DRM scheduler operations */
@@ -2756,6 +2756,11 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
                        do_destroy = true;
        }
        xe_sched_msg_lock(sched);
+       if (!list_empty(&msg->link)) {
+               list_del_init(&msg->link);
+               if (msg->opcode & MSG_PM_REF)
+                       xe_pm_runtime_put(guc_to_xe(guc));
+       }
        if (q->guc->suspend_pending) {
                set_exec_queue_suspended(q);
                suspend_fence_signal(q);

>   drm/xe/guc: Drop a stale SUSPEND when the reset walk completes a
>     suspend
>   drm/xe/guc: Don't end a suspend wait while a GT reset is pending
> 
>  drivers/gpu/drm/xe/xe_exec_queue.c      |  14 ++
>  drivers/gpu/drm/xe/xe_gt.h              |  12 ++
>  drivers/gpu/drm/xe/xe_guc_submit.c      | 229 ++++++++++++++++++++++--
>  drivers/gpu/drm/xe/xe_hw_engine_group.c |  17 +-
>  4 files changed, 247 insertions(+), 25 deletions(-)
> 
> 
> base-commit: 9d9f429ed638b953f817678dda9d258e2283eab7
> -- 
> 2.43.0
> 
