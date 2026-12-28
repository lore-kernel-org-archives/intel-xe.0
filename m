Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEBD606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 19:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mrFqzM6n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9334610E064;
	Mon, 28 Dec 2026 19:54:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C59E10E064
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 19:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798487642; x=1830023642;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=UwBm6Xj+pcHk8OLZeFD3kw/fUoMz3Ak170gH+d+VgfM=;
 b=mrFqzM6nd0CvqAgtWDQXMkI3Rv3uWSn8e3Wrg8nVzjp36aQ2J9Fur6UM
 HGzmvzdeho8sttS2rGry9UEJbyyAKXmdo2i/kS4JyyApQ5kVF3I1/jEKe
 qFC0NfiURZZ4prWlzVtZB7ZTYiNd8MXkZVCKGYnn5R9Nw6W2T7wsnVlVY
 NevzVOCsL0V52OJpFgEIs7TBd2cT6zQ6qAVHKhSabBu8AluZWM/0hzu2t
 Hf8f1mPttpuNCfCf65+laEt9du43zHhoqw8KUefr/7RYa/2QBXah+rWgH
 XFQfxrgQTm5ft/z7NnxC5xOtZR1JnRDJ3QZaoo+hxZN50dGdppTRGrDZ1 w==;
X-CSE-ConnectionGUID: dS70mt/5SrSAS/JLFeBr/g==
X-CSE-MsgGUID: R9ZzwP1EQt+tyhthXJscMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1148473"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="1148473"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 11:54:02 -0800
X-CSE-ConnectionGUID: YBSjf7iIRX+DP0PMVqMiJg==
X-CSE-MsgGUID: bHQopxIRRhO4G+mu8nDsZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="22252655"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 11:54:02 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 11:54:01 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 11:54:01 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.13)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 11:54:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fka0le+78i7LNZxnRgnieS/qGjGaCF/KGJtCetZ0LlFTpKEqioEydNr5A/xLCrT1Knqr0yfnp82yzeJ6/3zIfPbOkais+334rLFLAe4T042wOPCzEJdfS+2002C22cD/UKJCgFaa8su4mpzp8kuG+Y9zRul/TNFcMb98F5NL5iou/EVp+ROnQAMhp6rH00PQ1zRBIVXm3VX9ysiPHwM3Olh9N42D9WG5JNLKQm4e222ZDXy7HFEYU/lOY/7mI7quHyj51h4BT59AflCkcIpUfmzPvN5mVoUN9BfOENJElstslYcN2JpNI5nd58JVLhTD3an3VUgPM/yazJMJloYRRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mCOLhulUriSFf65VZhTZy4UblAqtMukPtXO5y/N6vVE=;
 b=OLB0yofF4ydilRojViKRFW1iOnDsipzYjyntMmOhUrssOvu9lhVyEwm3THX6AkOhyBIFbi8zQWkINYEW+PGWRKDeuxHHAhNDGjacMjX4YshNQm831dOADn5xrt843QAPuDl2qavAaMYFioHUxM50rbzXc8QfXS78hgA6hbHiVVwECOvkmAzdxbAYv4hOanjbYBqQR6ASTBao0xN9uHMddB3DOAcKYaBTm6ktuZ2pUl0k37Q7jFR8eq89HOf/DU6nlkVVRMCElnZ+SaU83sGnBSyOcP42lg4XVOOOvbkdLDdibpPO1FjQLL6XPQbTEVllhFindaB9Z2FnuP7fpBn7OA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CYYPR11MB8406.namprd11.prod.outlook.com (2603:10b6:930:ba::13)
 by PH7PR11MB6030.namprd11.prod.outlook.com (2603:10b6:510:1d1::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 19:53:53 +0000
Received: from CYYPR11MB8406.namprd11.prod.outlook.com
 ([fe80::f294:e510:f043:a245]) by CYYPR11MB8406.namprd11.prod.outlook.com
 ([fe80::f294:e510:f043:a245%5]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 19:53:53 +0000
Date: Mon, 28 Dec 2026 11:53:50 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Don't escalate stalled jobs of low priority exec
 queues
Message-ID: <azK+ToORZnZJ8HiS@gsse-cloud1.jf.intel.com>
References: <20261228100123.34103-2-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228100123.34103-2-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: MW4PR03CA0244.namprd03.prod.outlook.com
 (2603:10b6:303:b4::9) To CYYPR11MB8406.namprd11.prod.outlook.com
 (2603:10b6:930:ba::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CYYPR11MB8406:EE_|PH7PR11MB6030:EE_
X-MS-Office365-Filtering-Correlation-Id: 40db3529-51a4-4c67-7ef4-08df651c4c88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 7XHxQqXWl8bTBZmu1F+SQQ/CDU3c5xa53zznbweKFVyljRwyptQ8u1tipoLIHU6v3LRsbkqA5snC+k/9ssbt/aW4AJksilHHK8PGhJUe9iZoPuBXfYm77gER7RZUsl7mq11Fp7y2FpTap2prH5EuX1aTzUmxkhGiG0nGq1cHMBtUDKhtphKBV1CLv6ubDE98G6nPjyLegaEt0vAV3o7SYI9j93ly+9mb3Oa614bdYM6VRwx4MRWCjjtSoJyRHUyLoJ08RfxicAr0zZyFOOWrvWOgdMp4nk5wlUAid2q7gdQ+Xnu3+r6NKFTRlp7XvCo8yJLxQ+Bu6RyIQFRGH5BQxwi0FUgx3zJ9JNRfet0kN8I8ja8/tdEQeEV/qp9Cbsaq/hdVdS8o/QO0W5UARHQinciki6MYx0GzVCd49Shgj5OYGt3VEgUeiKUQqGtie6b1I00KRLmyn8lRwJezsyQx6XsBCDUHAF2qLWdaj9BaownwucHVoJnoKfm9dq4GqiWroawa5zIk58DFlHzNhSXfi5TEaNZ1BxTw8S6g+WryfDecudrC7CP2uNGqn+M6Da6wUacCAp22G9CHIBdjbsTM5nAXWvSs5RHDGL3yBkB5dFch1HDzWG8D0VPO9bkmwnXw7U7ZJ9kjWMqEo8aAiNS0IVMQmI91bF5Ws9m3xqFJ97I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CYYPR11MB8406.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hBn2fJOAtd8AAXhT97BxqiTByrLe/tkwAY5f7/BPmJW1w4rlzpui7BVsUZsi?=
 =?us-ascii?Q?IKPaWti1e6yfq6QtGlgO0/lBOmC5eD2HptdeFlS4sdLuVpHicUDIITu/yDsX?=
 =?us-ascii?Q?gfQa4+iLYmv5LXHA61kVzQi7B/P43EgTZI8P+AvgI0MyKF6TKCnikPySuG9r?=
 =?us-ascii?Q?pvr1bMjU5Qx0+ctodnqz3kD+ILyIThUKvGW60m4IHB+3ywMMj7ZIDPvGnxO6?=
 =?us-ascii?Q?L8q0FgT1y73XMDj7lsBuFIefqjHos/HLivGNaJQnxz6dcqV/8vXcXLbVunX6?=
 =?us-ascii?Q?IJ4hkmsslUB7jrmvSdsp3SVgcBs6/UKX04933QAsHmvWdy9fBd8A8Edk/zDH?=
 =?us-ascii?Q?4lL4ZBUFCE4HaIZPDHAmPk2F3oDSyX6WpP/A2b4o7IueDAZP8Fcyd7AUzpAf?=
 =?us-ascii?Q?h/2k59kyKNmt5IvN/suprdLs0MQuMuiGyq9JLV8I38cJJgcWVwnLJAaUxv0K?=
 =?us-ascii?Q?EF//133Gt4kePfIlElL2ooBKH+xM681fuOX24QNl00/7uFbz7P7jlsmqwwb7?=
 =?us-ascii?Q?6JSuqucZ8hKzdt4XYsVnrqiXPscjkaunmN2MHOjm4HfljnGDF0Ms4+h67Eza?=
 =?us-ascii?Q?Qxs88OQy+5n2ejs/nPabJe5Yht9iLMtdb8qfE+lgZV/yZq+TYpxIh70tGPH1?=
 =?us-ascii?Q?jqcYdepVu0JCf2TTTTeDdMfMQwiIWmo48VFNS42MA9HZJGZcVVpgq58P6ovN?=
 =?us-ascii?Q?Qe+m7kWRm2pUaPUkf0mEixghBp7etF7zQEgFpuNBXM7xY5C5AI+NtGUN1fGh?=
 =?us-ascii?Q?9ovGhnW9Hx6TayWJh0boHd8ip2GCeDaN19K4/bhHLhQOwYW04pF0QtN8ovOl?=
 =?us-ascii?Q?vjmM7u3Qp+sMeNlZ5a8zBCqku+G/6YND7ZHGwttqsQopU6w9peceIE0MTbwz?=
 =?us-ascii?Q?UGBvypHZa2XBg9OCiCsKI6sA7wthj+3+zXn6wMpJpXJXWX36yqZE5t/6xdpb?=
 =?us-ascii?Q?fwGcrsBesXoq94RwpxcboLMncSiBcma1SRykWIPaM/WS1BcZynesMFlSXtTA?=
 =?us-ascii?Q?nYqDA7tAeDkTHVXb0fII3Pc9DXpJYJ/W6LGGFBuX6r9g1tlSfbohNaNXlchm?=
 =?us-ascii?Q?wY7AKFJX2arB4/z8h/zLqDGRpE/ZYnvSCABTw9Xur+1Y/oEuMDlTeXgkvt+L?=
 =?us-ascii?Q?fdqoMLj71xFqWuxbhU4ZKcc/nrFBv8LNrzEQl27i+KDkPKDIjFpUBJK3zZUY?=
 =?us-ascii?Q?hdq8nkZDGEx7lx2sFi94mdI9122MgB5BnPb7Z6uJ1SKZiHR5CJVYR7amkQmA?=
 =?us-ascii?Q?0TfKnKdxtEicTrx/TEYtMpVbXoQTqYb3qdfkx/N5qpdFwzvnrMSJPCNaNICZ?=
 =?us-ascii?Q?XIrNHU1bhoTALQGg9p+t05/YdTwk11XZtNauiGmEkBNIl3nsYNEAQPNz8vsq?=
 =?us-ascii?Q?NsiApxZi6PI9NVwdpGtqu3jc4Z2FWSssCT4nEDr5cyzEdvdP40h0Hx8YTwCf?=
 =?us-ascii?Q?v4pnLSdXA/vYvUOzgFOnMYdR93vjzva7Gg2QCxEEwOWKeW5Z2jTXe+BEGlsy?=
 =?us-ascii?Q?xK/tKylRoAWLn89MXEx4/R95EpQmqQ6qXfXfVl67X5p76kJPcyk1e88d9Mfw?=
 =?us-ascii?Q?Mkd5AGvFccJfFbSU2kAfHLHltCvECdV60ZAqsugg1aFQHtnfiWSc1yf9o+Ui?=
 =?us-ascii?Q?PhZcsvNHRgdZ9nhitm3+Y3yRPvO2YUGp3H58tpCDTnc/2oNLwDJB1U8ZBuon?=
 =?us-ascii?Q?VDYuupYbRhU754NemRmQa0vB/LI6Q+zAb+/sUgz468x6zcoFrif/vzicDyD1?=
 =?us-ascii?Q?+nF06pH8mg=3D=3D?=
X-Exchange-RoutingPolicyChecked: YvXQv2qGV6T9sy3tmLmQC6pZESxdG5EnnKr95MMdGpKMWO2oiWmYjNzBL4kTviwgv+CnddRcdHbwKyw1OuxGHZ9YOHT/9M9OIW0xb5/cLy34Jhc+QtCXdP8JOned6zns/OVBlNrEVGod/VbuZs9mlvXY5awS7pWpQtp+/UA8ibteHb8CvYJPlMVvhlx0bZCQEnq1BxdlepFsl5xtA/KAdW/aU7+wFhz7D11vIbm7bJGSeqCt6jNEcftogO8q8JgbgJ6BNUahQKPaibOPuLkx4/7ij2sfN6GhlZs92goA3L0euERCdX2wz3mXKY9nUfD1iLAGoAAaFzrzpVpLQOVa1g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 40db3529-51a4-4c67-7ef4-08df651c4c88
X-MS-Exchange-CrossTenant-AuthSource: CYYPR11MB8406.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 19:53:52.9706 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1W2Zg2C/V3OMyiXW5Z/inegFIs9V23FdEmfxyjmnkK7EwbEZJ61jyclGDdSI553lTPOJx9QlMYbeA+sj7+BLDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6030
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:31:24PM +0530, Himal Prasad Ghimiray wrote:
> XE_EXEC_QUEUE_PRIORITY_LOW maps to GUC_CLIENT_PRIORITY_NORMAL, below the
> KMD_NORMAL priority of default exec queues. GuC schedules by strict
> priority, so normal or high priority queues, e.g. compositors, fully
> using the engines may legitimately keep a low priority job off the
> engine for an unbounded time, well past the preempt timeout based
> hold-off bound. Its TDR then sees the job as not started or its
> timestamp stuck and escalates to a GT reset, killing healthy queues.
> 
> As an interim workaround, keep rearming the TDR of a low priority queue
> while its job makes no progress. A job that runs is still bounded by the
> job timeout, and a dead GuC is still caught by the TDR of other queues
> and the H2G/G2H response timeouts.
> 
> A robust replacement requires GuC to report whether a waiting context is
> legitimately blocked, tracked separately.
> 

I thought of a another interim W/A that makes all of this work better.

It can built on top your other series and we can drop this one.

- Anytime job hasn't start or timestamp is wedged at a value, toggle the
  scheduling on the context via a H2G.

I think it responds (i.e., we a G2H), we can infer that GuC scheduling
is healthy and we allow the job to keep on running without escalating to
a GT reset.

What do you think?

Matt

> Suggested-by: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_guc_submit.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> index 2d4134a2c4e0..13edad9ff28d 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -1489,12 +1489,17 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
>  static bool job_held_off_by_preemption(struct xe_exec_queue *q,
>  				       struct xe_sched_job *job, u32 timeout_ms)
>  {
> +	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
>  	ktime_t now = ktime_get();
>  
>  	/* A zero job timeout would rearm the TDR back to back */
>  	if (!timeout_ms)
>  		return false;
>  
> +	/* FIXME: Higher priority queues may starve a low priority one indefinitely */
> +	if (READ_ONCE(primary->sched_props.priority) == XE_EXEC_QUEUE_PRIORITY_LOW)
> +		return true;
> +
>  	/* The job had already waited timeout_ms when its TDR first fired */
>  	if (!job->held_off_since)
>  		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
> -- 
> 2.43.0
> 
