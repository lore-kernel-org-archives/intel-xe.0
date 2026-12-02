Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2086606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 09:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZNo7W+xG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63DF510E494;
	Wed,  2 Dec 2026 09:38:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9693E10E494
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 09:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796204296; x=1827740296;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=JXGVDitfzjjDGXfNQgQuMzEBzQFyS8n49RjrsygQEDs=;
 b=ZNo7W+xGYTVVus7w8zaWpLstH8B4ybJn4/0mKcAJChgrhhHaC80sLCza
 Da3FQQ7aSbVF+G/MSYg8ptxB4nfccBo2CPCXeHPpdIW91Y5tyw4t2Xw8Q
 s+UypF0UJuobjvbICA/A7ZvynvQIa0f6QalHVwHHqHRkg9QIV3d0m1hHg
 Tuswwduhppaz+gTMZMIjJsmrI3olyfQYO98/p87RCL0/5EUg1xhIzZUwb
 aHt6wiD/jchd/iefjT5RLXXh+Gbqk3aZZWCayXet1NL/Ofs4VDJITOAjg
 h4/Bf0k/oT7bUccUPKY8kwqxzc/DcZG35MOqg8F7nrQO5ec41tah/HcUj w==;
X-CSE-ConnectionGUID: y71rhSPlSVuk7beRTchPXQ==
X-CSE-MsgGUID: S+zWS88ESu653DNCIAcTrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4975697"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4975697"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:37:28 -0800
X-CSE-ConnectionGUID: bm48SOcGT2ykcQjQePfPpQ==
X-CSE-MsgGUID: Uf7BZ3juSgm+TFQWEokRCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15454310"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:37:27 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:37:27 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 01:37:27 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.52) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:37:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MZs728uV6QcbLrwrT5SQUihZ0+FB7HatwzccS+Z0+kBzwG4s+DL0KTJx6o/kZv/w0UPIdXjTJ9QKmriy+olmx7wCUgloaKrdVbyl7UFVCqIfuPkGKAL2J109uXy0NxPqW7IVDATzSwilX9HkxbCKs6YkO24c6RJGczqEYuQGWHlEWWd7HdbN3KNktLIAe4exbVmwzQoDNQ6j1aCeME+xj6mvG2KKiBBpA0y8tESXzFUtW0AU616SmheU2UVilv55bkyU/TCwLAB0d7HXhMCB1uPkgZpqmZNMbRzfAfJ7004gMxM+Yu6ueBqPoTy7c2eilCwL+MybUYsclhnxVXeHJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JXGVDitfzjjDGXfNQgQuMzEBzQFyS8n49RjrsygQEDs=;
 b=i98nfQnYsIFrySoRARls6zAY0wK2Hqvlu45iaaGUl05CETkICL9V1mQras0BfsoAs7i2W7xin6hsfPj4XI2v1FMFqSO35NUeWitcM7uQ7YQYWsmnJocYgsjP/2x1gEg0HmTBHcK0jtrD2BybMix1fOcpbLx3MOQQb+kNpM3i4XP3E5OCnEFRJujed34+nHBvalB337ji2NTG8EgmGv6yGwgcGqoz+PWhwIc2KoCrsO1It7Cnv4M0d9oMToWysjGi9+EK7dScRvgbWsF18F1S1IFTjmMrv6ybystj2eMlor73DADKz1OYT8kYJ8I3Hg0i+vdLbtyJrzmZtkJM2f4sQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA4PR11MB9441.namprd11.prod.outlook.com (2603:10b6:208:569::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:37:20 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:37:20 +0000
Date: Wed, 2 Dec 2026 10:37:16 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <satyanarayana.k.v.p@intel.com>,
 <tomasz.lis@intel.com>, <raag.jadav@intel.com>
Subject: Re: [PATCH 1/5] drm/xe/pf: Add helper to rewrite VF LMTT page table
 tree
Message-ID: <20261202093716.l4qhb2z6mqt467zd@intel.com>
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
 <20261130150315.1954064-2-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130150315.1954064-2-lukasz.laguna@intel.com>
X-ClientProxiedBy: WA2PEPF0000089A.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::651) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA4PR11MB9441:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e579a33-0d28-4c3d-3cfd-08df5057dc54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|4143699003|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info: h2azbXNy0Pxr7jEr0L9QMddZi3c45j7DkhKJGlq/RC90skKA8g7uze2o10K/f4C2MgO92ngIDoXD5mhmNeIxViVCCXmyhI4wL9fPoat1opwstHuuJPG1oGteyRKCbJvGfVRDo3GXT0Cr8hUip0lZ2FDtZSfLxd9EL7lW2eqg6ow8ZId4y0Wk3rg9nRfbKyNLChbgoWyU4JC/NDNyVxuN0Vc/StZDbmIDTC8CRgKfoJl0IzELO13CQf/0JDRX7IJS5K2AUlBD5BTHXQIGCy9utFBhqwAFsCom31L+FDWit4tK1bW3Ax/yxMItQLkUJNbIPFgAsZq2+Xp3lLWleasrhofolIWe9js0qgD76MDx+rZORPUPpgMb6s95PgvqoE4oEYYqOL6ojKkUixDTcjx3UORJ0VPyIWWXQROZxVwTMAxlYFjxt9QY5cD+N7a0BnRjMDlb8t7Z8z1vBV5GU6peXF0w+W8x+p/o8D+6lPLOTrqgr6dEizIfxFF6sL1nmN2R2n2a1IpR17lEdgS37R8xfnr/+rtUeyIR2P9fi1rZew04eW8BGFuDHHvXXWs5eocLN/i8yFvinRKxCPoAkwjey8ObFmchsPFdKG475UJ2urDq51tPp4hsYCNP9eUGM5wGhCzKEy6yyEiopCpDYwmpEomsWdlYOHgfwEcweqqEDAs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2R0Y0pHaWl2QXBqY09oRzlGWC8ycWZDNWNRWGpJaWZPYzVPQ2VUVWpYZm9U?=
 =?utf-8?B?Qi93dE95TVZBMFBOdVgrdEFKYWtydUtCNUJFQ0NlajN5blc2bDd5SjV0QTQ4?=
 =?utf-8?B?ak1wdWVOcm9nVFRqemdiUSt0eVQ5UDg1dHByQXhWOWpGZGdPcE1VRFhoMWlQ?=
 =?utf-8?B?YmoyZmZIeHMya2kzNnArYStBTmFOOFo1TGNJYmE0Y3BDdGpWY05KRWc5V0Y2?=
 =?utf-8?B?TUJ0MUJHOUhHNnBIVkZKOUdSbldyTjdrZlFIUUFSTUpKVnUxb2haUk1ZZGc2?=
 =?utf-8?B?YkNsSFE0S0QxWTNNRG5TZWxsYmE0RWt5Q0E4WWFvcHFiLzFsbWVBNGJWNUtK?=
 =?utf-8?B?VjJ1RUdSOFNaa2V1dHBjNVFqd0crVUppSis4UDlYQzBlbG5IZ3dCN050UmJz?=
 =?utf-8?B?Tm8zdHQveWd4bTlxUVpkRnJneXZMbk51YmxVUFhzQU5GL05uY1ZJS1M4MjZl?=
 =?utf-8?B?aDEwdE5RaVpLOUEvMGJ5TEV6emxDK1Zac004MExLTWdTWTRCdzdOcmRkUWVY?=
 =?utf-8?B?VkM4MHcycjhmdjhOcm9wbTdjbzVhVXUwazQ5R3Nnb1EyWkM0WkorU2htYUJM?=
 =?utf-8?B?Vk11bXczRjNydXBYZWZYdmhVK0tnZlp5N05IQ2NTZ2NHK0JuOTYvcGphV2JR?=
 =?utf-8?B?MGQwSFNBc1VGV0pXUWgwZVhLN2VIcmpZRktZNG1RUEZLVlFyM2pKSTBTU2VI?=
 =?utf-8?B?NUd5TVZsOUxlcFZ6L0Q3ZzRCZDliaWZCSStNNGtWY2h6eE9FS2tZelYyV3FD?=
 =?utf-8?B?MzRnWlF2MU9mWW1NWW44c1RnVFcrUWJlcjlyWkVqQzhxTnJOYW9oWk5Rb2FO?=
 =?utf-8?B?OEc3dzU4ODBKcFQvNEg3NFJUNnF2VnA1UDRHSXUzTzdiYndKcGxMeVFFS2hL?=
 =?utf-8?B?NG5qMFNOK0UzbXNLYXBQQ20xakJ2c0ZRUXpaNWY4MmdrN1dXS1FHQytibVdX?=
 =?utf-8?B?Z0JoTWFUUnZ6MjArSmlFSGdIWkZrbmZKc3dWZXc1TmlTMXl4NDFmVEZWMXlx?=
 =?utf-8?B?WS9iSDI0dndlNWJiakpBSmRmTElHbU1zOGFybDhwc1FnenlUWk5zb1JnZnU1?=
 =?utf-8?B?NnV4ZEtxK3E3U0htazJqL01TMU5qNGpHZE9pNGNhOXZnL0xjNWJ4MnIvWGs0?=
 =?utf-8?B?L3pRS1VrZzJrc3RlVHcxT1hmU21xUWFkdXdwSzAzbXRHc3dLTWQ3dmwwdFdX?=
 =?utf-8?B?bDVNWkRLK3Q3dHkzMDh2VGgrczNlRUhBUDRvb2laR3FmN0VjYW9Bc1pneTQv?=
 =?utf-8?B?VXluRmJqQ2xWU2c2cTIvaFl2Zk40MHVyQjhjNE0vL1FYQWVScDZrbWszSjgv?=
 =?utf-8?B?amxEbTFSNk4wNmd3enU5Zkt1WUR4ZHlGNEtjYkFRak5yanhUbWdDY084LzE4?=
 =?utf-8?B?Zm82d0pVMnFCY1p1L2d0SlpabFJLcnd1QlNHNW9KcEluS0xMWjFLRDJXVXZk?=
 =?utf-8?B?eUdRTVJVakgva0h0NHk2Ykd6WEs2eUVkTVh4azhuNG0xZTFoZVU2UEZXTmJP?=
 =?utf-8?B?MzFSRUsvQkRTci9XWG9UUENhUy9hRXhkUktQZkpsQzBnQjU4OUxKMitxTit0?=
 =?utf-8?B?Y2wzb01qRUFCaUZFeEVKV3YvdTBHeHRrTGtVaXNyQkFEUzZRc0VJL0RFb0l1?=
 =?utf-8?B?WHpFWGRPY1diVjN0eFFXZmJiWE9wTjlSc2xVSHFJbkE4NUVMR3FwdmVpMzNH?=
 =?utf-8?B?L2ttTG0rRnU0dWhIdXo3NDdVaWFOU1VZT1BJREFPc3V1TGxvWVBrRDdRTk00?=
 =?utf-8?B?b01YcjQ5dEtacE1HUStKeWo3cDR5S29NcWlJdWRUSlNKeFo2by9iWDJWZjRs?=
 =?utf-8?B?M0Q4Vysrb3dFd3RvZVpiNlBuSU94dTVTSWtGRTNhVm9UaE1HbmNmNmJ2c3kz?=
 =?utf-8?B?a0ZWT2RSb0UzcURsa28vUW9hMkEySy9NTEJFRlI0eG9rdFgyRHlWUFJZRnA5?=
 =?utf-8?B?VDlKT0NRZzV1aFA2c3NiRVF1TDIzaWxJR25ueS9RTlQ1U0FKVW9ibDBleW5p?=
 =?utf-8?B?OWEvZzJ2dHVCMkJTNjNTSzFJMHZPSFc0ZUQ0U09tZzlacVFSMDdmNW43aVpy?=
 =?utf-8?B?bm44eEdhUU5EM1pXU3BMR2EyY2I0WVNYVWhjVmZqUHNRNGxKSmNwOFlEKzI1?=
 =?utf-8?B?VWNwL3JWVmF3MDV0RDNQTzc0RnVxZm4xK1hWUVlCWkp1SDk4eFRZSVB0VXli?=
 =?utf-8?B?UU1ZNGpRU0pFZk1lNUZma3I1ZjFNeU9XOFlPWjlKclgySmpYdnhjbzBjSVEy?=
 =?utf-8?B?OXVCY0h5anAvREp1a25lOWFXTG50TUJkUXdiU1Blek1tQUNVVGh6eTVxaG0v?=
 =?utf-8?B?Y0x5c29Gck9iclU2bVQ2cVZ6cHR0UFRpSnJIenlRTmFwMG5hYWcvdHEzTVdC?=
 =?utf-8?Q?t964qLf4FevHYKFo=3D?=
X-Exchange-RoutingPolicyChecked: ep8NEVuPDQEYLN+yRSMIItsh8JIxm5UdkZ4QC5dR1WTW0OEZfcQBcUj+rCxI5g2qvnJTD/vga561vg7l6ZyCzHL1gn6/lA3FQIcU7sGunFDaML/ja8jwmo6TQ7p2+D41vIfS9NDALTLFlkWaG2uAthrlT0qEmu8G/Gfqv9ElOb44XaXg2QX/eKLVWr5qd6LhCh57/KkoprIHD6gJFO8eCI14UciFPgWwCamZrZ9jhXQPbI+zV4esKvEvmSEpl1itkbU+IUg4Sb9+kHE02ekSIX3M2eGupXFrB765JUw6YaEx+HOrlGI5aNDNH0Le5Bn5TGSpOM186j44wjnJlZiKiA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e579a33-0d28-4c3d-3cfd-08df5057dc54
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:37:19.9983 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4WxR5c8WmNI79M4dzBs7c1444ue93vx/9i0PNh1PSnvqn1YVBDVw+mgy9HADgL1DACAfn74q199dcLXuKHgdhpT9NTmpzRfbg+k8+8IUtnc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9441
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pon [2026-lis-30 16:03:11 +0100]:
> After PF FLR, VF LMTT state is lost and must be restored before VFs can
> use LMEM again.
> 
> Add a helper that rewrites the root and intermediate PDEs for all VFs,
> using the existing page table tree. Repopulation of leaf entries is left
> to the caller.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_lmtt.c | 60 ++++++++++++++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_lmtt.h |  1 +
>  2 files changed, 61 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_lmtt.c b/drivers/gpu/drm/xe/xe_lmtt.c
> index ea2a3eeefccd..329ef4adf911 100644
> --- a/drivers/gpu/drm/xe/xe_lmtt.c
> +++ b/drivers/gpu/drm/xe/xe_lmtt.c
> @@ -485,6 +485,66 @@ static int lmtt_alloc_range(struct xe_lmtt *lmtt, unsigned int vfid, u64 start,
>  	return err;
>  }
>  
> +static void lmtt_rewrite_tree(struct xe_lmtt *lmtt, struct xe_lmtt_pt *pd)
> +{
> +	unsigned int i, num_entries;
> +
> +	num_entries = lmtt->ops->lmtt_pte_num(pd->level);
> +
> +	for (i = 0; i < num_entries; i++) {
> +		struct xe_lmtt_pt *pt = pd->entries[i];
> +		u64 pt_addr, pde;
> +
> +		/* VF page tables are allocated contiguously from offset 0 */
> +		if (!pt)
> +			break;
> +
> +		pt_addr = xe_bo_main_addr(pt->bo, XE_PAGE_SIZE);
> +		pde = lmtt->ops->lmtt_pte_encode(pt_addr, pd->level);
> +
> +		lmtt_write_pte(lmtt, pd, pde, i);
> +
> +		if (pt->level != 0)
> +			lmtt_rewrite_tree(lmtt, pt);
> +	}
> +}
> +
> +/**
> + * xe_lmtt_reinit_pages() - Reinit LMTT page table tree.
> + * @lmtt: the &xe_lmtt to update
> + *
> + * This function rewrites existing LMTT page table tree for all VFs.
> + * Leaf entries are not populated, see xe_lmtt_populate_pages().

The lmtt_write_pte has the assert PT BO is reset to zero.
In case of init we explicitly reset it in the initialization.
Here, we expect that it is implicitly reset by the hardware.
Please add a comment about this in the doc


> + *
> + * Return: 0 on success or a negative error code on failure.

Maybe void to avoid dead error headling as function always return 0.

> + */
> +int xe_lmtt_reinit_pages(struct xe_lmtt *lmtt)
> +{
> +	struct xe_lmtt_pt *pd = lmtt->pd;
> +	unsigned int n, num_entries;
> +	struct xe_lmtt_pt *pt;
> +	u64 pt_addr, pde;
> +
> +	lmtt_assert(lmtt, pd);

I would add here IS_PF and has_lmtt assert.
I saw that you added this in a later patch in caller,
but in my opinion, this is the right place for it.

Thanks
Piotr
> +
> +	num_entries = lmtt->ops->lmtt_pte_num(pd->level);
> +
> +	for (n = 1; n < num_entries; n++) {
> +		pt = pd->entries[n];
> +		if (!pt)
> +			continue;
> +
> +		pt_addr = xe_bo_main_addr(pt->bo, XE_PAGE_SIZE);
> +		pde = lmtt->ops->lmtt_pte_encode(pt_addr, pd->level);
> +
> +		lmtt_write_pte(lmtt, pd, pde, n);
> +		if (pt->level != 0)
> +			lmtt_rewrite_tree(lmtt, pt);
> +	}
> +
> +	return 0;
> +}
> +
>  static struct xe_lmtt_pt *lmtt_leaf_pt(struct xe_lmtt *lmtt, unsigned int vfid, u64 addr)
>  {
>  	struct xe_lmtt_pt *pd = lmtt->pd;
> diff --git a/drivers/gpu/drm/xe/xe_lmtt.h b/drivers/gpu/drm/xe/xe_lmtt.h
> index 5ef065dd573c..c0567c5e5e94 100644
> --- a/drivers/gpu/drm/xe/xe_lmtt.h
> +++ b/drivers/gpu/drm/xe/xe_lmtt.h
> @@ -20,6 +20,7 @@ void xe_lmtt_invalidate_hw(struct xe_lmtt *lmtt);
>  int xe_lmtt_prepare_pages(struct xe_lmtt *lmtt, unsigned int vfid, u64 range);
>  int xe_lmtt_populate_pages(struct xe_lmtt *lmtt, unsigned int vfid, struct xe_bo *bo, u64 offset);
>  void xe_lmtt_drop_pages(struct xe_lmtt *lmtt, unsigned int vfid);
> +int xe_lmtt_reinit_pages(struct xe_lmtt *lmtt);
>  u64 xe_lmtt_estimate_pt_size(struct xe_lmtt *lmtt, u64 size);
>  u64 xe_lmtt_page_size(struct xe_lmtt *lmtt);
>  #else
> -- 
> 2.43.0
> 

-- 
