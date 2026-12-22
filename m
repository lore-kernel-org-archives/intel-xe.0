Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C98B606A336
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m9Ok+shU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D18D010E3B8;
	Tue, 22 Dec 2026 11:04:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA96910E3B8
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 11:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797937482; x=1829473482;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=nDuwZfURfLXAAMJTHQeG4I9X/a0HX0At2Vow1l+ag00=;
 b=m9Ok+shUm+z4+GpXjRSEUySxUTbr9nj6NLim/8sf1IfXZ6OxD1KDqj2a
 jJss179hIvhWFwJVroeXwDGin/wJjYPiUIBoJNw02WANSkHgqaMPksRWT
 yow0j9xYTXxsAwgI4B8oFL0KCaFmjowxgWrZ1jkjdbdOip8GXDx6A5YVT
 WwUlsMF4fFFRCeiQlNWzXFnul2fsMGOpbsINON3PgDNR+itXCzTBlNkAy
 Nvwf2HH9dJMRlVvaPTvcRkf2IOkK8su2vUwF6g7ejzg6TEU3tQSOsjOpv
 O7Y9+33N+7PkfgD7LBmN4CY8gx0lTcPKJihNG58XZGOQH2H8hXm8qzL3T g==;
X-CSE-ConnectionGUID: w2bFfS0aS46T/sbA6jM+fA==
X-CSE-MsgGUID: is9VoJcWQMGK77oRib0J1w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="228593"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="228593"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:04:41 -0800
X-CSE-ConnectionGUID: phvn4vl+SYC3bF2LdRSfUA==
X-CSE-MsgGUID: SgEdi6LWS+aNQ/z/UYYRTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20969335"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:04:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:04:40 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 03:04:40 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.64) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:04:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NBsfn9rKkl31PZkD3u9gKllY1qnjrhlnP2Rncy7MJCpboTS9L7JyEVMLiSRPdSjzfjfLgqzjNvsJQJvvhps87TireAAWvp7T2dMdrkHHBgh6xgAGvdoi+ilq7SD+f7CFiuv9EDt/L86mC6UkOJmOsStd5vtK1KEG3Gs9ykJjbqj4woBRrWMvGduTImwx0ZceVm/5tqR4AQjVefeZm6GXe3dn+7crkn+Pt9SufUsqBct/hcOPWnJ+kP+tFt/dmF2tbkJADKaOFs/lq5kHQ3XnpOd7G4zvOvt8ybqyCpV4vyHSSz6eZVxprhKmuPUjfKUE0+UWi+pdLLMKVNo7i6CGug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zKdTVCtqZAcgQPp7x9ypiuMTiB1muD4rqMvlzabRINM=;
 b=Y2GBVGP7hQBZC+dRG3twG5y2d/ypvKkxnLCIWFhq4Fvdl/61A3SQEnaK8TKe95ZlyzvTR9K0UpBkfd9PcmNZ6ka37S1LvV1sqwfevgP9Ox1QYk5P8Xm37symRe+km/uX3S9/CFfxNzmL8iEmwliWZivC9KGaHxq/JP7S63kSIufQXCX9TUgxywLTU/aBbGNx5SYM2Y0/5sXL+gq4mvjlF2b+YBeyEO//KO+KfRvqhhlDrxxKY/d5BIwHmzu4HPpMP9p/IfmB1gKKtWP8omt3QOjLeJQyd0m/2QiCGnI4pN/2icObWQ91gpId5K+VeRHbzak+1YO7WaTpR02J2hVRzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB7004.namprd11.prod.outlook.com (2603:10b6:510:20b::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 11:04:34 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 11:04:34 +0000
Date: Tue, 22 Dec 2026 12:04:31 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <himal.prasad.ghimiray@intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, Matthew Brost
 <matthew.brost@intel.com>
Subject: Re: [PATCH 2/6] drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action
Message-ID: <20261222110431.bzn5niu556lpvnvt@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
 <20261221100005.980988-10-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221100005.980988-10-tejas.upadhyay@intel.com>
X-ClientProxiedBy: DU2P250CA0005.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:231::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB7004:EE_
X-MS-Office365-Filtering-Correlation-Id: 97d457ec-510f-49a1-7133-08df601b5caa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261022113327099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: GUmS5PU6vtNB2mA8wNkeqygJc6jc/6mZ5hiuMJjbM7ogv3nLV2y0Rzjf/K7SpWP4KywI22Z2F/kP2iFSLLstPnPr/C2xk0aJQYbMjueJ8hyIwaD0NyZsT4s84Kmb4B+1wX/G9tWIyzHjtI8GpwrA/BrxYEPxxTSygMWEn9PbyW1e6nBXodOIJhHscmsUwne9fspVtsBqKIcI8yEjtjoA8csjd3h2lhG89LQDVeDi8C5qgZUmW5DmtKie4HFKyPQni9a4DS5Mc5ZpDU+/+qZA9ABLc2fiwTNziObIN3lbxbSwk28ESMXMKZeRvV/2lraIdlGL33JjoID+oXzKLuTzh1hyEtcWZ3DFfN9pdS2d/E+SPrRi8s1dZViP85D1s48MBljYTQJOYyNvM/rIUOudqA6eZNQKK6yqrRZlkSS8iIVKaWo9qed2sp9/rKaHr9gg2WQV2lm3jlmZQPjkUN2jOktN83O498MZb+S6h7GrNa30KfnkvEiINvoNc1HWaxuZT8pq+ksCH/IYE3TDcA7gHltW9Ei9VSH/+JPz37gYOnLB2j/vh1gVeZEhUjFHQPBDjOgYUbeUDVMB+CVO+LgL6Brqfwl/r5TxdF1/+TDd1fSBudh/DNnkjbxfizOJa99XDFeSSwotPlvjqFrF0irF0OzaPDHZH1wXS9RqkqkhJ2M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022113327099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OHpEcGpjaHB3MEw1SGNUcFI0aktuU05uMGVSNnNiTTVuS3dLWWhhUUVRdUNM?=
 =?utf-8?B?V2NlQnA2RXNHR1BJTlFJZmcvTE1CU2hURTM2WElFM0FnVUN0dkcxeXZ4emlx?=
 =?utf-8?B?VDVlQzJJNThvZXNmbCtHeDBHZFhIaXBNREFTVlNUVzA2bnpFTHdBWUlGQm1o?=
 =?utf-8?B?T01MYUtRaDZpMFVDOHpQMlVBRkdZdklBSUJYRm5McGdLam1pWTQ3ZjRsT1dX?=
 =?utf-8?B?cVBxdU9YSVZGb0pYeGhON2tTeCtvK1ZONFRPdUdRd2cyUnJveXB2NmlkemxX?=
 =?utf-8?B?YVFEc1hRSjFOMXRETU9jc1A2bTAyc2RIR3ZlcmdjWlB2MTJLaUluSWNmc01Y?=
 =?utf-8?B?KzNJdVljQWgzTGNWYWs2ZFFkM3BmZzdrRXUxa0tvenVXUThVYTdVRnEvUWVy?=
 =?utf-8?B?NFYzRGthTy90Z2lUd0lHSll4WVlOMk5KaXF5MEFpVEJvYmZNLy9ySTlSbzdj?=
 =?utf-8?B?ZGVFVk9vb1BsUHlWcHBINkkyT1lHRGgzWEZUN0pWWGhGYTErYWtGMmNleFhN?=
 =?utf-8?B?M0RyejZmSVB4R1g5b2s0REd4anllRWI3bmNIMFFQb3IwLytkc2NUWmJKc2xS?=
 =?utf-8?B?enl1VlkwRmpVVFBEdUdzSktDa1VzUmhIQ0hMN0NJL2Q5c2t3a09hNSs3YlRo?=
 =?utf-8?B?Z3pFUFpFekI2eG5kdDRiUW8rUkFEVndEVXBidkphaGh4YlB3d0hQN2FNeU9Q?=
 =?utf-8?B?N0pXbUVaNFBsbGpheVlwVkYzdGJxNnBWQ3UwU1FlR05NeC91T0F4RjBCemN6?=
 =?utf-8?B?NFVsY3JUOE4yRFkzbGxkY0pBUThMZWlmTzVLUmNXU1doZVQrT01ZaHZMMGF0?=
 =?utf-8?B?VjVLejRCeXkwRGNYaG8xUVhRRTZmQVdodEovdnQwOXdQV3h3Y21hK2lFRXVn?=
 =?utf-8?B?eW14cjd0V0ZHRUZFa0xQUWNTTEs0RC9BRUlINzJ1NHdqR2J6anYwQXg0TDFS?=
 =?utf-8?B?SlhudXYyT0IyZmxoRGxCVVl5ejR1VTJFTExWcWRZb1ViYVY1eEVEaWVsK1ZX?=
 =?utf-8?B?WldnVVB1eXkydWxnVU0zNWdRMzhWOS9IMEp1clVmSk51MG8wM1ZrV1U1NE82?=
 =?utf-8?B?SFR6RCtWTk9lZHZydjBaYk5WdHVRalVwYlhGVlRsS3pRUHg1eG4yWmtWU2tJ?=
 =?utf-8?B?NzhmTUhvUTgzbHpOaGwxUEdZZWNPSHFiZ1UxV1NTL3k4ZDdKUkV3ZEFKZDN1?=
 =?utf-8?B?TWY2L09uVEZpZTVnQXM3WW00QWpwWnhrQ25oMFU2bjVLVjVDTDh5ME5lVzVR?=
 =?utf-8?B?MjZ1bUU5Tk5tZVdDMlkvbXBoeURWOGkzSkczZmVicElzUUxJakpjNmtvYTM5?=
 =?utf-8?B?SVVnTERZTWxIK1ZjbUY1ZUxEQUM2SkQzZklVN2tGNTJaRFdtY0NnOHoxbUpx?=
 =?utf-8?B?UnBYdStvcWNLYmZraHRxWjlha3FuL1lMQXlWNkE2UEhFWlcvNkVId2JZRXlj?=
 =?utf-8?B?WHVLWUpjOUIvZXIrWnp6NVdZUlFJY3FuaXo5aHZrUE12ZEtkVGFEeTNJb0x1?=
 =?utf-8?B?UnpuNWV2OE1GMmU4OHlnMjBCOUFZMzdZN3FNem9KM1NhY3hGQlBnM0R6aEJw?=
 =?utf-8?B?MkRLc3FFd0ZUS2w1R2tSTDlnYi9KOWVHUzlkbHk3Rm1BSk1rcjJvN3NFdWxW?=
 =?utf-8?B?VFc1NmhIQ253QysyT29BZVFlRVhXZUJGY2t2QXhiODlZTktzQVBBNmxHODdQ?=
 =?utf-8?B?bVhZdEpOU0tGbzRwSFY3MjZvV2YyVk1VQi8zcURyU2NoRTVZZXBYVW91OXM1?=
 =?utf-8?B?dWQ1R0hUN25rejRUbG42NVdETE5JTmFvcWk4eXIvMDlIRDJmMEd2M1dUN3JK?=
 =?utf-8?B?Y3JxNHpreEt1ZVVCZ2pIVXlpcUJlcmsxSGxQL3U4eU40ekVRdGRaZk1kMkpG?=
 =?utf-8?B?cTV5cE9TUThsbVpwMlNTMGZwdXdkRHVGN25tbmtUZGFKaFk4RTh6Sm1CZXpw?=
 =?utf-8?B?NzNSV0F4TkhPVkdjanNraHh5UjdKN3IvNDUrZHhlNlhPMUtiTk9ZdDhYOGxC?=
 =?utf-8?B?R2dUaXNNNzR3TjBlbzhCdW1nWE51bUp1c2h5QzlGdlRvRHpsaC9Mb2xpQnl5?=
 =?utf-8?B?TkkySWtLV1pmYUQ2RE5FZlVQT0c3aklnZE1XZDhrNXhSRkFybjR3VjZucnRQ?=
 =?utf-8?B?MzMyU0diUllUd1VHSG9oL2dWV3JmWU1XdTlVQ1FTN2U5REpuaTdXSEtoRy8x?=
 =?utf-8?B?RUFKRzVXVFV1UGo2ODhhdGQweDFUNlRTTG9lRkdBUjJZQ2dKeW1XRDZYSmhm?=
 =?utf-8?B?UjJnUjEwQ3crUEl2VzlmeUZDWHVYdTlFSEZHbTVqYjhrUGZrTzczWnBsMzVV?=
 =?utf-8?B?S1llOEtZRVkxZ0NWa3lqeDUrQ2NxQ3RPUGY5Zlo5Tks0Z3R6bUNkOHpzNjY1?=
 =?utf-8?Q?5kDxfEDGocLejFkE=3D?=
X-Exchange-RoutingPolicyChecked: DzccziLGTw8rFMZ8W1tO059LZ4drx84GMiQuiyeqOqJ/1n15VfEtjKv64q+59pYjJfW4Q+vvexYYuXrjRL5n3mz3sKfg4++THUtkc6obfWlwQ/f+PUJoIRx9STuzhvNz/p7nwi17ti+8AGO+MhEE9DDlR4DygYcCpTDdTgHLri4lmJ7pdpIoBqcR1B4DYKq80g+CojQPrSbIKkpgr6Aeo+apcbE12/sb2HH+1p05BBYcOLzj0oPsOH6qNC8FgmG/WKxpE+no+q0pApFNVlYu201W4irlR9C5ali+HDD1TuWDhnETIjSLLk9kVOkucaRHELxop9z9ZlJz/AD389ClRg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 97d457ec-510f-49a1-7133-08df601b5caa
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:04:34.5979 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vbBBrWBmDZFpzF3kPZxd21TVhpKDJrc47QfMngHG1493OPz6xHnqANyHxt5h2z91eiLZ5Rr/Lu7Wk5EA5fLakwYilzDB5Lf6rP4yGA+onhU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7004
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tejas Upadhyay <tejas.upadhyay@intel.com> wrote on pon [2026-gru-21 15:30:07 +0530]:
> A VF retires the bad pages of its LMEM in its own VRAM manager, but only
> the PF knows which pages are bad.
> 
> Handle VF2PF_QUERY_BAD_PAGES by returning the recorded VF PFNs for the
> tile whose primary GuC relayed the request, in batches limited by the VF
> and the relay message size, along with the number of entries left for
> the next request. Requests relayed by any other GuC are rejected.
> 
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c | 51 +++++++++++++++++++++
>  1 file changed, 51 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> index fba2d5e1e94c..f9e9ffd3e7b5 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> @@ -11,8 +11,10 @@
>  #include "regs/xe_guc_regs.h"
>  
>  #include "xe_assert.h"
> +#include "xe_gt.h"
>  #include "xe_mmio.h"
>  #include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_pf_config.h"
>  #include "xe_gt_sriov_pf_service.h"
>  #include "xe_gt_sriov_pf_service_types.h"
>  #include "xe_guc_ct.h"
> @@ -356,6 +358,52 @@ static int pf_process_runtime_query_msg(struct xe_gt *gt, u32 origin,
>  	return VF2PF_QUERY_RUNTIME_RESPONSE_MSG_MIN_LEN + ret * hxg_sizeof(struct reg_data);
>  }
>  
> +/* Return: length of the response message or a negative error code on failure. */
> +static int pf_process_bad_pages_query_msg(struct xe_gt *gt, u32 origin,
> +					  const u32 *msg, u32 msg_len, u32 *response, u32 resp_size)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 limit, start, max_count;
> +	u32 remaining = 0;
> +	int ret = 0;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_pf_service_is_negotiated(xe, origin, 1, 1))
> +		return -EACCES;
> +
> +	if (unlikely(msg_len > VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN))
> +		return -EMSGSIZE;
> +	if (unlikely(msg_len < VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN))
> +		return -EPROTO;
> +	if (unlikely(resp_size < VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN))
> +		return -EINVAL;
> +
> +	/* the query shall be relayed by the primary GuC of the tile */
> +	if (unlikely(!xe_gt_is_main_type(gt)))
> +		return -EPROTO;
> +
> +	limit = FIELD_GET(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, msg[0]);
> +	start = FIELD_GET(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, msg[1]);
> +
> +	resp_size = min_t(u32, resp_size, VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MAX_LEN);
> +	max_count = resp_size - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	limit = limit == VF2PF_QUERY_BAD_PAGES_NO_LIMIT ? max_count : min_t(u32, max_count, limit);
> +
> +	if (IS_DGFX(xe))
> +		ret = xe_gt_sriov_pf_config_query_lmem_bad_pages(gt, origin, start, limit,
> +								 pfns, &remaining);


I might be missing something, but how would this behave with the status
tracking from patch 3/6 if a VF gets reset or reloaded without
reprovisioning its LMEM?

Suppose a VF failed to reserve a bad page at runtime, so PF recorded its
status as FAILED. If the VF later goes through FLR / reboot and queries
bad pages again at init, it seems that if the reservation succeeds this
time, the VF won't send VF2PF_PAGE_OFFLINE_DONE (since at init it only
reports failures). Wouldn't PF then keep reporting the old FAILED status
forever?

Maybe when returning pages here (or during VF FLR reset) PF could reset
their status back to RETIRED and mark them as notified, so we also avoid
sending a duplicate PF2VF_OFFLINE_PAGE if the notify worker hasn't run
yet?

Also, on Lukasz's series I suggested adding a
xe_device_has_vram_page_offline() helper instead of only checking
IS_DGFX() / platform in different places. Maybe it would make sense to
use it here too and return -EOPNOTSUPP (or at least assert) if it is not
supported on the device? Probably worth syncing with Lukasz on who adds
that helper so both series stay aligned.


> +	if (ret < 0)
> +		return ret;
> +
> +	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_RESPONSE_SUCCESS) |
> +		      FIELD_PREP(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT, ret);
> +	response[1] = FIELD_PREP(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING, remaining);
> +
> +	return VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + ret;
> +}
> +
>  /**
>   * xe_gt_sriov_pf_service_process_request - Service GT level SR-IOV request message from the VF.
>   * @gt: the &xe_gt that provides the service
> @@ -391,6 +439,9 @@ int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
>  	case GUC_RELAY_ACTION_VF2PF_QUERY_RUNTIME:
>  		ret = pf_process_runtime_query_msg(gt, origin, msg, msg_len, response, resp_size);
>  		break;
> +	case GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES:
> +		ret = pf_process_bad_pages_query_msg(gt, origin, msg, msg_len, response, resp_size);
> +		break;
>  	default:
>  		ret = -EOPNOTSUPP;
>  		break;
> -- 

No needed line remove...

Thanks,
Piotr
> 2.52.0
> 

-- 
