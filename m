Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CA7606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 20:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SZ3KK7Mk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A579310E5EF;
	Thu, 17 Dec 2026 20:06:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D79010E5EF
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 20:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797537983; x=1829073983;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=qoIayc+UqWHBNLSJjyL6h3cXnmMmk5J38YKLt+l0n6k=;
 b=SZ3KK7MkxVc2FeYfbGgBxJIm1Ic4MReoRnK+11UuBL7Vn9kS+cdcKdGc
 5yn/3nboXpsWKyyG2pkLz8ikZ0v6SH/vCvz2RtatUMvFSyM533WgxO7Oe
 GB4NisLTKhlw+Lzz9voJkxZ9od5/i+Nft1pmVwGx2yu7DoBO3DxEhRvBd
 Cx1veLaZD8CkQmVGWnGfBGSxpo9PwisQqRbWdKjslbr3aL2eDaTBe30nX
 uuQpRDsGy5PrcfZTmz2wMOEdjBarymT4H8PfIkNkwsso1faj7VRZGyH6l
 CLLvXKhgzjgW8fBxqsVFnRJhiAQIDAt2OZLm/SPrJtbjkV9GUsRH+2Loh g==;
X-CSE-ConnectionGUID: sZ6iPQ5MR9aNflk9xaH3CQ==
X-CSE-MsgGUID: hGCYm72fSsa4FK8aEMPinQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="176315"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="176315"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 12:06:23 -0800
X-CSE-ConnectionGUID: tW425ss2SsuIBW2pCt/NoQ==
X-CSE-MsgGUID: PfjKUXfcTZ2y2MC5PeOtxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17514859"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 12:06:23 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 12:06:22 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 12:06:22 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.43)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 12:06:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cMaaT50eBkKWeyqoBAqXDB0inFrK+8oFLQR1oSmbkawhc2tz+1sRV2PHyjteaKwHr7+vPweB/3kx9esM7/BWMgBpnZhXAMNE/GANcZsskMfnPWHGL9bm9tVyRtTJeRi0eE/6fik4Jpvq0bkVwmXO06YhdcqnT5iJWWvPJjnIAkrCRZbjPeHO1MLPSg4Fo4w6HmxblaNh3H2+lILiQOnC/zjCcYKABVr+LXSC3M94kfYVl1Jw9acVeJfjS0aeUzRgy1mCziuDnhRZnFY5jS2ggrmSfdfJbGaPOByeTwPIM6gIoYoYRPkxmzL+R4WD/vWD7gPZuuPI3jCx6mqEpB2REQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xXH9f0HlihQnMMpuEV+HBEPywHGek9Zk2Z9rXKsuvWY=;
 b=fAcSS+ZGI54ki5DlDuhGLa0RRSGR6ZS55LPUXKppmbk2jjStL5p+rSesGFRp1EH6X3heuC4egvPBWtVKHd1m905bfFGdjkN9azOXpDHILrdIRz7ZHYzCXzP6JHXcCFUEbGyp/s0l9rcAdMWSlBHqYxJxkeo5oFtFq3BFz6rkfh+1tZILHylFqI05rgUJDwR9+GLBIcEmlFU41M5Bhn7vKK5qiIb8g5pqzb5rMBba4Q3XeYtxV+4k7PKyfOgQw0XPuFH8eM9b4BknE8S+SedDAM+ycRCkRgX9TFgYZpVxkyZ6E3EaaCWtvhlYaxycTi0KFweUgSMWDNA7JBe4ZoSQjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by DM3PPFF3DEC9799.namprd11.prod.outlook.com (2603:10b6:f:fc00::f61) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:06:12 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:06:11 +0000
Date: Thu, 17 Dec 2026 12:06:05 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <matthew.d.roper@intel.com>,
 <rodrigo.vivi@intel.com>
Subject: Re: [PATCH 1/1] drm/xe/wa: Implement Wa_15019958655
Message-ID: <ayRArZ2BQFFDSsPg@soc-5CG1426VCC.clients.intel.com>
References: <6aaf2269718eaba767179a39ffaa01b9af554309.1797518333.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <6aaf2269718eaba767179a39ffaa01b9af554309.1797518333.git.harish.chegondi@intel.com>
X-ClientProxiedBy: MW4PR04CA0153.namprd04.prod.outlook.com
 (2603:10b6:303:85::8) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|DM3PPFF3DEC9799:EE_
X-MS-Office365-Filtering-Correlation-Id: c43e61a6-dccc-4512-0f6e-08df5c793237
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|11063799006|22082099003|18002099003|260925021311599003|260925022911599003|261021121427099003|261102123227099003|261026121527099003|261102130727099003|261009223027099003|260925021911599003|10067099003;
X-Microsoft-Antispam-Message-Info: Ukh3OueLw79i7oaTqWiiyjekgYvvV31su5cghW8moHO30m5Fea5Rba4WlB925a1V6CfNC8SnjZmA8cDK5RahV1OhYKPtC44RBnN2JejvQgru55XbTwuX5LzIQY5wEH5c2xKkc5YAVBA/pAq/Q5usXNWuZP0MPp5fKM2NdKCwf7mnVzbVxsi0SlMON6aHUndN47Usv1ngE978n+rnpMmy0JSpPU/oE3GUvXB+QKv90Mw2tiMAthQhpOv4m7jV+BzjGZ0mKsKPCN+hheWKOxwRoH3pcu0bBvx2axu7YZ/YAbyB+QRfoY6875o+VAgpvubYFwuHTmfhLsl/xXH2vSLhbNbVZ5RSCPDZ09DombyqnGtc3Opd2m/efiY2zjA8Lj9oZ5CzLZIpiIzpnsw9ej/LprrQze8babkUbA1QRcXdnHp3nZ+tRsW6Hh6+xEJG8/gXE3Kgv+PGw1U4uUOT4zId4xgRDmyFiB4oYf5Nq+pp8jMrpJVfTQFpQDMiaX55ublgxIp5e2Sj4uAWwHN/MC8NyQKj3wmv45TzBMy5XtFvyc7d8eD+IgBHFyiyiX2nItfux2u68YfnAs+K/g2YKeVC1yic5MY9PBcoJ01QGemjtcfwyUi+6C3u/gqv/pDZeNkFcw3UWVPdEgZsoj6efVWkiU9t7xxAaITHS+3onwR1yts=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(261021121427099003)(261102123227099003)(261026121527099003)(261102130727099003)(261009223027099003)(260925021911599003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bU82RHRmMDRvQVdCdEIwNnplcmxlcFVhOWRkTHVpUWVaNkp5b2kxUk90aWN5?=
 =?utf-8?B?OXVldTVlbmNGZUNDRU5NaVBTZ040YkZJcWRsOHNwWW8zQW9SaDhlZk4zamdQ?=
 =?utf-8?B?VGREYU0xOUc1QzlXY1pERFpQdkNHSGNVcnVZS0J1Tk1FTGdJS3ppZE9IY0Z3?=
 =?utf-8?B?YUNKOWJURzQycHkwMEFYajVmbkxEVUhuMmR5T2tLOHBFdUtFUkFlM2NHVHY0?=
 =?utf-8?B?eDZUWFBzNW11Tmlyd0pBcDRBdmlkVzNaUXVhZWhTT2lYbWtJK1FCS2FITmRQ?=
 =?utf-8?B?aFlQbGFrV20wVFdFMUwwMUtWL0o1Tm1rSkNIMnl6dWNZMDZNSzd2QVBaVndX?=
 =?utf-8?B?YXFDeWRiOXZpQ3dFQTZqVWVtbzNEZnI3Ni9MRDBoaFpVNmp5TWtuYW8xYVRZ?=
 =?utf-8?B?MHI1Q0h6NFoyRk53bUJHWm9jTGxaNzJ6a05PMFp0YUZ0VHc1R3BDUDhxYklH?=
 =?utf-8?B?S0Y3M3hhWEt3QStENS9jWU5jYkw0Ni8yUWowaGZOempKSWNXQ3ByUU52Q3pt?=
 =?utf-8?B?VFgvRnB1YWJ1UnQ3ZnczUXN1SUk4cytIQ3ZjaTFQY0Q1WDI3WVozNGE2cDRy?=
 =?utf-8?B?czJNajdLVUU1OGR0Rkx3anFFU1dXZ0R4WFg3bXF5YUV0R0g2ZVVGbG5YQlox?=
 =?utf-8?B?TVliMFNKbjhLQUViZjFTdDgxQURaUC9YTE1nbmJCU2ZYdmJSaU5jU094ZWIr?=
 =?utf-8?B?VXJ0alo0czZWS2pXR1hXWE1XVVZrZjdMSHNSOGRtQld0Ny9RUEt4WnMvOUd2?=
 =?utf-8?B?OFRPUWZXOUowU0NIYlNtbmlBNVV2V1JRVEVwcDdiTzV2NmoxR3FRUTZmcEVt?=
 =?utf-8?B?UUdHSExZaFdJeHBNSWE3YWFlUm9hVWlGbVJHMXZVNEdyVWN5eEJUTFpWdjVJ?=
 =?utf-8?B?bHdxWGptcXpFTEg5LzB5a2hlWittRXBaRnN6VVgraVJmYm9FWWtKK2dqT1N2?=
 =?utf-8?B?RE5rUFN4YkI2cDNGWEV6eS9wQjJKclkwMXp0bzBwQ0xta3NFWnRqZFNRVWlJ?=
 =?utf-8?B?VEZyUGE5YkdXYVRmKzNoUXIxT25RaHZ5a3plWmVuYmlDOG5iRUEzTWlKV20v?=
 =?utf-8?B?dWxtbS9Qa1c5azUrNzhlK09ZN2FwcVpGdjNPZjBwU25TYm9UVWd6Z1BtZGxs?=
 =?utf-8?B?cEhWOTNSeFprQVNTMTNHYVE2amM4eEh4NUhoRW10cU9iNkNXQ1ZneXlBRXFQ?=
 =?utf-8?B?ZjFrVjBkYVBaRktlZ2t5WTJLQzFIY2g0M0ZXS0JPTys5OUtzVGxkL01oclBk?=
 =?utf-8?B?ZittUTdUa0NxbGFPcmxMTGxod2dSUy9BT3cvbWhIMG1xZVp0NmU0Z2ZJWDlG?=
 =?utf-8?B?WVZCQWFIc1lwSU9VNWV6NkhvMHJEaUpHTHFZd3NQVzJLZm5lOEpGblJHcmpx?=
 =?utf-8?B?MW1zMWs2MWFwc1RWMHgrQXRxL1o4Wi9tUmhTcXBhVkkwNFYwZ1ZJT3lCWnMv?=
 =?utf-8?B?SHpPQU83Y3AxcDRENEx6SUdwOGhXRTltYkFVMWNrUEpIVlE5RWxxRk9Qd2JM?=
 =?utf-8?B?Z0MrNmQ5QlBtZXdUTVd5bFF2a29qU3RZM3JYMlZ6WDg2aUMrWWNCbi9aTVhF?=
 =?utf-8?B?elFBTVN1WEV0Y2Ztb0pSS1J3azZsdXFoZ1dhWTR5bUhnUzNjWFdyT2s2NnZF?=
 =?utf-8?B?RzlSVlk2bmxFR0VwTGc4alN1VzNrRTd5ekVzSWd2aTlHbG9rQ0d6eVBPMWd1?=
 =?utf-8?B?T2xaekdTRmx1NEo2UjNtSEFtWlRPbHhha1JEd2JBQ1hmUFJybm9jdTdxMFdp?=
 =?utf-8?B?THQrTWlJL1BQSVJHVGRqdEpnWkNCM2JvNTI2c001dTZZcUVlZWp3M0FBZ0RL?=
 =?utf-8?B?bzgzbTNlemlLbUlleW1FMTJIZ3JmS1NVMUFXZTlCN0s1dHl0aml2d0p1bmhO?=
 =?utf-8?B?SWNza0dTMUcxRndhanNoa3hVVmxOVmNLZ09PMmFLZjZxcjdFV25oRUR6MTJK?=
 =?utf-8?B?TzUvWExoTVQwcjZRY2dleWRPLytqUHZHcW9lNHIwWjJvYklVdlZnaEx5Q1Vh?=
 =?utf-8?B?Q0VjaElaRjVKakJCMXFESUFsbk85bGlLRWh1NnE4c2pQZXc5Y013YlRlcE04?=
 =?utf-8?B?L20vSms5VC9iWlFzREZWcitJdkR0b2QxeTdLdkM5cHNxYkRSd0VUNnZUNWF1?=
 =?utf-8?B?TFFhV1J1bktWSlNkWnE3ZzZteDFYNlhVU1ZKY3NNTjdJamJ4MXZ1WDg5c2RZ?=
 =?utf-8?B?SUw2UFQ0aEVzdFBOOFk4SlBRV1NKRzZGRnYrV3dKeE9XaUhRM09nb05ZdlhI?=
 =?utf-8?B?ZUs2SStTVWFiWU1mcTUrbnBqUFkxTHA0a1BKRGZkR1NPVG01b0pmRXJKSHVN?=
 =?utf-8?B?Z2hIV2g5YWNOV1lLNG1XUmxNa3hiM3ZBb29MNkh0MGN1bThhSGJSQzJiNjJ3?=
 =?utf-8?Q?uv7SRzNWGLoGgHmE=3D?=
X-Exchange-RoutingPolicyChecked: EYAM4ctKTHHgFP2d0VMt4NkiHTQ33/z5ouyHXqi7k2ijhx98CHf7dqOJL93jv5WPq+5urOjKGMaMNQXFGSmFkn90VcqgC+SFR680KcwSf42Yo79YJG5ZYSU6GqTqByHjptEUpruIBygEdwdnc0uwm51Bmm/Tk1y1ZtOfItzdOSxyCLUEC6H1GTCz8b03SPVqg6g4cXfsFRFY/n6G+zQSx5D9VQonSgnWy8w6lBcIZz2uyUe2GpqXOKyAAkAMXgeHQpbQKT0PIVtQdI1c5IqZz5A90IXec7kRWTb7zC0HJxQEJE6qNWqab8HZ0w7Hvpuj5OQSvweGyc+ZkvaNlFzaQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c43e61a6-dccc-4512-0f6e-08df5c793237
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:06:11.5473 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zuAXo/ItIiCU35M5m2vhPAV9dyUjqlfOKYEtpt+DiSz5fK91DA8i3IWYFFNGHdru0AQLv6uADfU5AhahS8TIlMDjaI+HyT4/r4Viimc20Oo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFF3DEC9799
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 06:44:44AM -0800, Harish Chegondi wrote:
>Implement Wa_15019958655 by disabling TDL clock gating for IP 35.11

Can you please add a bit more info about why this WA is needed.

Rest LGTM,

Thanks,
Umesh
>
>Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>---
> drivers/gpu/drm/xe/regs/xe_gt_regs.h | 1 +
> drivers/gpu/drm/xe/xe_wa.c           | 7 +++++++
> 2 files changed, 8 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/regs/xe_gt_regs.h b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
>index 06d45b1f2218..973901feb09c 100644
>--- a/drivers/gpu/drm/xe/regs/xe_gt_regs.h
>+++ b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
>@@ -378,6 +378,7 @@
>
> #define SUBSLICE_UNIT_LEVEL_CLKGATE2		XE_REG_MCR(0x9528)
> #define   CPSSUNIT_CLKGATE_DIS			REG_BIT(9)
>+#define   TDLUNIT_CLKGATE_DIS			REG_BIT(0)
>
> #define SSMCGCTL9530				XE_REG_MCR(0x9530)
> #define   RTFUNIT_CLKGATE_DIS			REG_BIT(18)
>diff --git a/drivers/gpu/drm/xe/xe_wa.c b/drivers/gpu/drm/xe/xe_wa.c
>index 32e7e2ba5a64..4c5766ca278d 100644
>--- a/drivers/gpu/drm/xe/xe_wa.c
>+++ b/drivers/gpu/drm/xe/xe_wa.c
>@@ -307,6 +307,13 @@ VISIBLE_IF_KUNIT const struct xe_rtp_table_sr gt_was = XE_RTP_TABLE_SR(
> 	  XE_RTP_RULES(GRAPHICS_VERSION(3510), GRAPHICS_STEP(A0, B0)),
> 	  XE_RTP_ACTIONS(SET(GUC_INTR_CHICKEN, DISABLE_SIGNALING_ENGINES))
> 	},
>+
>+	/* Xe3p_XPC */
>+
>+	{ XE_RTP_NAME("15019958655"),
>+	  XE_RTP_RULES(GRAPHICS_VERSION(3511)),
>+	  XE_RTP_ACTIONS(SET(SUBSLICE_UNIT_LEVEL_CLKGATE2, TDLUNIT_CLKGATE_DIS))
>+	},
> );
> EXPORT_SYMBOL_IF_KUNIT(gt_was);
>
>-- 
>2.43.0
>
