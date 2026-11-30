Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA3D606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 09:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eXG9lvys
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E76E010EDE7;
	Mon, 30 Nov 2026 09:25:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4AF310EDE7
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 09:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030746; x=1827566746;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=UbJXXgaVguoxJ6nJs0KoUKVpCtYUKYsq8wOAhQ4GhwE=;
 b=eXG9lvys+A2refHksbxXJNwlUsGilclEZBs9x3mfS20C9H+ertkNOLkI
 /LhLoyYre2KkJwMeLlZS1WkVB7uPbHSZIQnxlmiM/BUJ6zjvo5u/nusvK
 bmP37UNoGiuKEvyIpmaXQuecWQ5ut9A4zwQ27f0fRonCf0Q6wS3qh6i0I
 ME2O1Qz6TAxDEvvTMT7N+M5LGXvEs7Nh3djOQksKK3b7uGtppScQqPsOm
 2aklf6vbZJjn7OygYAIoKYNIsmFsTF/mwDB6OTfyTdSivkJpxoS59XT1g
 cC17CDjB1Wj35+MNa45VWoscLDNLSfBYgzh7GEkV+y5yjf5vF1OfTlDue A==;
X-CSE-ConnectionGUID: P5HiMBOVTYKre+8VBTkrrw==
X-CSE-MsgGUID: sL9M3xkNRJemBdvLkgm9ZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4861146"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4861146"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:25:45 -0800
X-CSE-ConnectionGUID: j8Eh0B6VRx6RQgQ2M7UtSA==
X-CSE-MsgGUID: Z1gq/qdbSNW7V6M4zixvmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12769299"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:25:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:25:44 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:25:44 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.37) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:25:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sLUFIlLCS/oEoaVeMvUtqIhJw1Yu3xmhwt+KFPR4kiC65hozWB9CaC9XLUQ3GTeaSvxuQaBPTNGO9T3OxqzHzKecSg6uU68oJhJD26laJ6ANDJwE4OLXm3Lo57dNT2qVAJ4M2vkBd2mm73/MoQ9PmdGxk6cG8yyiZLT89qhBlTCak121jWu19NCQPaN8oFETeujD1U545mTmj003L2cR2eFSZ8CriP/p63teFJkMsPdE3MmNks5vXzfYuhecIVTNCzNljCEKJjaHlPsUO4eCYZZXUi1IHymRQiR6DPo8+BASKR3oLIo72EWhtEH6IjZlkn+ADrfibM2RoFMU3BIuxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UbJXXgaVguoxJ6nJs0KoUKVpCtYUKYsq8wOAhQ4GhwE=;
 b=o64qermuM7piEm5TFPFPvgHeh6ww7vav+DlFBoUraGaIPVf3wdIa/ZQoy3mMBHR7pq7ECpMIgN7iWrCaxEagRt8ntayLtIKiOsSBJAQp09CESmb45YSD4wawFTX+iiZ+NsnRTK/SNF9xZ2OyRzvLFxq1XYTmBf/SmL6Iw0PhDZPieXDLqAq18T5PV0+Xc/HYI2w0AT2fU13Gbta5mWZ4f4qaNyu4bmKcK4toYfmRJkyeCi5vn0OLfXeqfnmKurFTXJ7thrIIejWLuXrirrF0UIO4nNOxlRKRwledxakyFENmPGNIsaGkFovYSn2LaM1l63Z4gmJCZr/igAv9X3cdWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN0PR11MB5709.namprd11.prod.outlook.com (2603:10b6:408:148::6)
 by SJ5PPF8AFAE74CF.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::841) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:25:42 +0000
Received: from BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c]) by BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 09:25:42 +0000
Message-ID: <118f5aef-1438-45a0-8d3f-2a4951e3689c@intel.com>
Date: Mon, 30 Nov 2026 14:55:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V3 2/3] drm/xe/vram: don't let firmware-confirmed
 permanent bad pages decay back in
To: Tejas Upadhyay <tejas.upadhyay@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <himal.prasad.ghimiray@intel.com>, <matthew.brost@intel.com>
References: <20261126104552.3890797-5-tejas.upadhyay@intel.com>
 <20261126104552.3890797-7-tejas.upadhyay@intel.com>
Content-Language: en-US
From: "Yadav, Arvind" <arvind.yadav@intel.com>
In-Reply-To: <20261126104552.3890797-7-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0222.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f3::15) To BN0PR11MB5709.namprd11.prod.outlook.com
 (2603:10b6:408:148::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR11MB5709:EE_|SJ5PPF8AFAE74CF:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bcb2e10-7319-4fa3-1cb7-08df4ec3e782
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|6133799003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|22082099003|18002099003|10067099003|56012099006|11063799006|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: nR9+khvNFK4VVw6Giudrt2wpvTHl3m4hqi42qgLdn2PoMX6c1xGrDSHNZNbQW8d99WqoaSkPxMuv9sRiS2dVCukptNU7RLCX6DKaf2QHOF72p6gKpqXRxn5n5WMbY46ah+7jTONLQB3VVzPtPyq121uqhROsLAUYA8WJoiy3MwMqhIuW284ozvMUJvUm3BdsLcuHmReuhS5lUqJQTaD+qHlaJvCwGuznlCl8nahq870sgLm9inPwPCoiAfWHH1tbRILNNvQGsbvtCne8PBwdoSeBHPEWPuqjyl/dCG7Pc2hcTRiYLVPY/s0AnAvL2THEAMLhG/c07El4Jtj0XNd1QjKAtHUAqUW0+J+g2Fxbz2jnZKFhI8MziSO0/kkwmti2SiC4Iu8LBrK5OtGuxzdIPQjRhDV9n2vn5cBr60I2X/nOi5pa5HTt1Mj1R9850Xuy7TFAOlF5cBkRbBRImkl8wVhf8l6D0ipCQcL9m45BGQGCwz5+JcQMAgUqB5Vmjq9jTq9b4vcCLsAtIvKPq5ea6U+wZr0D2Ebnm/rNFMA67WQJIsZO6Ezh8u5uhhYgFK02LRLsVicYRSk7Xc7zkwYyIvhRXnUJ4G7OX3rtif9GXQFRwhUdw8SEQrWR0cv/rIe8s/SR5E0q4KTbWVj8b9aQA6XVjIi9gSPJuNjkPXsQbYw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR11MB5709.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(6133799003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TFlFWjdRbTlaU1JBR2x2TUFySFNGd0ZDUjN1MVgzVTRQdE1iTm1aWldXWCtv?=
 =?utf-8?B?byt0SjA5QlVhdnFoTVp4VkNsV1FFRkJQVHVVYUdENkpBOWdWbzROeTltNnhh?=
 =?utf-8?B?eGw1cU4xVkJJMmFPQnZzNE91VnVtZ0kxSWZDN05JL3I2QXdVbnp4YUg0cVJF?=
 =?utf-8?B?eG5IbEswOEFPZm5zODhNclJLTzU5S3FpVUd5aS9JaitTUjkwbTUyTXNTb3pH?=
 =?utf-8?B?bS9OTElqVEw5dStNeGpoTlRxZ3lpY3RGaXNMN28xNXlORUxrWkZyVTc4UGVT?=
 =?utf-8?B?TjE5YWVoeU04QjJJTGZxZzk5R0xNSS9XeCtpMEpreklnUkR6OXRDT2lrYmd2?=
 =?utf-8?B?bTlxQzdzL1VlbXk1NGlsZ2xTMU5XSHZKR3hnTjNYRFdWbk5OUGFRKzBTVHpp?=
 =?utf-8?B?MWU5bWhud3pKZkE5ekhwUkNuTlVPbnlDQnhSZ3E0S2ZKUlBocW5iVjdjMklj?=
 =?utf-8?B?UjF1ZFA0VEpXU3VkQ0lWYURMb3ZJd09WTVBkQ3VGTUllK3FKM0R1OFpQZ1hx?=
 =?utf-8?B?bFFqV2czTFNHOXdQV3hwL0NHc05vaXBqQUhLT09PSmNoNGpsR21hRE1ORFpY?=
 =?utf-8?B?ZXpMZ0Mwd0NkcGNxZUdxSUhxQklCMi9PTjIzS21KY2N1L1ZoZmVVRm9jWmVF?=
 =?utf-8?B?VE5sNldGNWsvVjNlcVNKbVdVRkNxV2JWZ1MvT1BDL29rNlU4aU1BcVZKWWUr?=
 =?utf-8?B?ZnFPTktLVWJJVUpkQWVhOXJTaTBGL1RtY0R6RFlERFVmWFk3dkhCdGFWS1pE?=
 =?utf-8?B?dktySFBOZTduVm9tMlcyWmNDK2JObGZhNUFLWGVVc3ExTjAyS3BadUtXdFR5?=
 =?utf-8?B?NXdhSEp0ZWNTS1IzTVlFL05pMXF3THNLOXVsTVhYMGw5aXYwbkY3TE1BQTBk?=
 =?utf-8?B?bktLZVZvZ3lIL0krcG5OSS9DamlZR3VmcTRsTUlXNGcwbFlpaUZqSm13MTNM?=
 =?utf-8?B?blpkTFQ0ZDhNaUxNQzgvY3N4Qy93UHJydlN6ZDdOY3JXdUVOajdZcVlMYUdi?=
 =?utf-8?B?dyszRlRTL25ZTHljekNTZERxWjA2SmlZTmdLVlM4NGZWSzNOVDRqVSt6Z0dI?=
 =?utf-8?B?OUMwa3FKSThtWnBpVk0xVHYyTnQ1TlNoS0w2Vk54M1dXZ1NxeGdWdlkwbkZr?=
 =?utf-8?B?aDRIaUNqckhXdmFIRHZJdGxOYk8weGUxeVNPR0wwNU1oTTdvOEF2YWplSzVq?=
 =?utf-8?B?dml6NFF5Tkk4YjJYSmQ1SG83bk1kdmU4T2NlVHFDN0tTT05TaFB5OGxjY1pq?=
 =?utf-8?B?NmtybXhGN1NteGtsdXRLcklBSCtIOHRlSzByMHgvSHBCa2dVa2RHVG9nVTN5?=
 =?utf-8?B?OHJzeWRwUDNWM0VreGl3TlVXYVdxaXJ5bjBIdVljek5mVVJwZFB5YS9hZnln?=
 =?utf-8?B?OWlRZU5hdTNidEdNTEI0c1UzMXlhS2dvUWFqUXdwQ2VGTDE2ZWxFdWd0bkNp?=
 =?utf-8?B?d1U5aXg5d1Y5WnNRUEVWbnVNQm5jTzAzUkdrWnhwYjRGUUdpMjhCU0J4a0Qz?=
 =?utf-8?B?MU5IeXBqMFZ5ODI0MTFYWjFVY1dacWZYREFvQlNWMGJmY1dWUjZmeE9CcnFJ?=
 =?utf-8?B?ckRhcmhtT1QyYVJFWHlOSk9IQnFPUHFjaTl2YVZqYkZGNmsvUFZWMC9nY2F1?=
 =?utf-8?B?Qk43VTZUVFFYUUZhWTRndnFBb2c1WHVIcE5XdFZyMWdiZDlXS014MzI2d29L?=
 =?utf-8?B?Z0pOREhxcHZUZm0wMG9mSm9VU05yZTlZVmlzSkVvRkVlVXNJVTNwYmM4OTdJ?=
 =?utf-8?B?NjlSS3ZqN2NaLzBZa0pLbmFlNjEwMkdIdzdFeERvbkZOVURTRmd0UXhtK0tP?=
 =?utf-8?B?MzNyMFd1YzdHdUJ6YnE2K1BMR0syVjUwU0xRc0RzTTVrdllvMWVHR25kS2pX?=
 =?utf-8?B?M0h4YWNsSkZhS01LNGFHQWxmaW1mM2YrR3BDN1piQTFJUkNEN3hoOWVLUTBv?=
 =?utf-8?B?dWplbjNtVGw4R0JlM2NNZitPQURQNlM4Qm0yRGZteW9Oc3ZNakZTSHRNTThr?=
 =?utf-8?B?cjdURXFXaXdUOEpUVG5uNERpSlNpeWNLRkpjMCtJbkFydksxb0FpYjJRQVdo?=
 =?utf-8?B?Tms3M0tUZXNTWGZmZEFxenQ4QVJQRnF3QzdCbURhb3VZQXZabmt1MnBMc1FH?=
 =?utf-8?B?Mmc5clhrMGxmS0lhdnBvMnNEVUZqY29NenZwWDJHdTNPNEdTL1RqbjBNc0wr?=
 =?utf-8?B?ZmZWV3I2RUV1ZWg5NGw0c1E3MVpqWXQ3b2Z5S1B4VDl6cWVReW5BVHdUZGRI?=
 =?utf-8?B?NGFERUFiTUkydXZzZnpsSjBDZGNqOXlBcVdCN1cxSFArbmZXUWc4c281aUxI?=
 =?utf-8?B?TWY5QjZFdkx2MUFHYWJsQmtwbnp3ZzFzQjhaVElBU1gvSUNwbWd2dz09?=
X-Exchange-RoutingPolicyChecked: ml0lu2hKH0secMBBVkC769RBVGRfzxohWBcD8MoAho8DGMGCgdSaWJqIs09zdzfASE2NXv1qqefxe5S9C+1T0uWydHpDAkTWQHgdvWDOtQttjWTeQiQnzu2Qz0QiS7xi5C74PsXfqQwFScpMnd+CThLpKXNnRws+m0zEsXU2tiIRl9J9Hg+K6YCc6pI3K38GjcH/l3myzRtfqDGJ0rNonziehbraiXn4Z2KmRbEWn5kdUPcYAZv94MuGsrVWZaQ/qZt6fmG9h3vk6K5u3eBL1qbagr2UoVDpx3XejaaggW+xTTm+1ZYFZwQVgDLF505kDGgaCHTpjUUslArOwa81Og==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bcb2e10-7319-4fa3-1cb7-08df4ec3e782
X-MS-Exchange-CrossTenant-AuthSource: BN0PR11MB5709.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:25:42.2915 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: agDsf2RAR0vhckOwEb1+3W+ZhSkzHNo63nhj7MP81BMAapP7YqxEvG1tlBU6pX3QHLBcgt7d+VRIiG3EguK6yw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8AFAE74CF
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 26-11-2026 16:15, Tejas Upadhyay wrote:
> get_offline_list() reloads pages from firmware's non-volatile permanent
> storage at probe time -- these are pages already confirmed bad across a
> prior boot, not a fresh first-time report. The reservation path always
> marked new entries XE_PAGE_OFFLINE_SOFT regardless of origin, making
> these permanently-bad pages eligible for the SOFT-offline decay timer
> and silently reinstating known-bad memory back into the allocator once
> the decay window elapsed.
>
> Thread a 'permanent' flag from handle_page_offline() (derived from the
> existing notify_fw distinction: get_offline_list() calls with
> notify_fw=false, live/queued HW reports call with notify_fw=true) down
> through xe_ttm_vram_handle_addr_fault() to the reservation path, so
> these entries are created directly as XE_PAGE_OFFLINE_HARD and are
> never eligible for decay.
>
> The two debug/test fault-injection call sites (xe_ttm_vram_inject_fault(),
> xe_debugfs.c's inject_mempage_offline_trigger()) pass permanent=false,
> preserving existing first-time-report test behavior.
>
> v3:
> - Add missing @permanent kernel-doc parameter description on
>    xe_ttm_vram_handle_addr_fault() (review comment).


LGTM.
Reviewed-by: Arvind Yadav <arvind.yadav@intel.com>

> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_debugfs.c      |  2 +-
>   drivers/gpu/drm/xe/xe_ras.c          |  7 ++++++-
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 20 ++++++++++++++------
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +-
>   4 files changed, 22 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
> index bc62d1054d29..d4e7fd0b1101 100644
> --- a/drivers/gpu/drm/xe/xe_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> @@ -121,7 +121,7 @@ static ssize_t inject_mempage_offline_trigger(struct file *f,
>   		return xe_ttm_vram_inject_fault(xe) ?: size;
>   
>   	/* User provided PFN - convert to DPA and inject */
> -	return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT) ?: size;
> +		return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
>   }
>   
>   static const struct file_operations inject_mempage_offline_fops = {
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 9b04be3405ca..09e8e1d3a26a 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -330,7 +330,12 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>   
>   	addr = ALIGN_DOWN(page_address, PAGE_SIZE);
>   
> -	ret = xe_ttm_vram_handle_addr_fault(xe, addr);
> +	/*
> +	 * Pages sourced from firmware's permanent (non-volatile) list are
> +	 * already confirmed bad from a prior boot (notify_fw == false); mark
> +	 * them HARD so they're never eligible for decay-based reinstatement.
> +	 */
> +	ret = xe_ttm_vram_handle_addr_fault(xe, addr, !notify_fw);
>   
>   	/*
>   	 * Handle return code from address fault handling function:
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 30c3fe00c0f3..5aee3e135143 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -851,7 +851,8 @@ static struct xe_bo *xe_ttm_vram_block_owner_get(struct xe_device *xe,
>   }
>   
>   static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
> -					    struct xe_ttm_vram_mgr *vram_mgr, struct gpu_buddy *mm)
> +					    struct xe_ttm_vram_mgr *vram_mgr, struct gpu_buddy *mm,
> +					    bool permanent)
>   {
>   	struct xe_ttm_vram_offline_resource *nentry;
>   	struct xe_bo *pbo_to_put = NULL;
> @@ -873,7 +874,11 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>   		INIT_LIST_HEAD(&nentry->blocks);
>   		nentry->status = XE_PAGE_RESERVE_PENDING;
>   		nentry->addr = addr;
> -		nentry->mode = XE_PAGE_OFFLINE_SOFT;
> +		/*
> +		 * Pages reloaded from firmware's non-volatile permanent list are
> +		 * already confirmed bad by a prior boot; never let them decay back in.
> +		 */
> +		nentry->mode = permanent ? XE_PAGE_OFFLINE_HARD : XE_PAGE_OFFLINE_SOFT;
>   		nentry->last_seen = jiffies;
>   
>   		if (block) {
> @@ -914,7 +919,7 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>   			}
>   			++vram_mgr->n_offlined_pages;
>   			list_add(&nentry->offlined_link, &vram_mgr->offlined_pages);
> -			if (vram_mgr->decay_interval_jiffies &&
> +			if (!permanent && vram_mgr->decay_interval_jiffies &&
>   			    !delayed_work_pending(&vram_mgr->decay_gc_work)) {
>   				schedule_delayed_work(&vram_mgr->decay_gc_work,
>   						      xe_ttm_vram_decay_gc_period(vram_mgr));
> @@ -986,6 +991,9 @@ static struct xe_vram_region *xe_ttm_vram_addr_to_region(struct xe_device *xe, u
>    * xe_ttm_vram_handle_addr_fault - Handle vram physical address error flagged
>    * @xe: pointer to parent device
>    * @addr: physical faulty address
> + * @permanent: true if the address is already confirmed bad from a prior boot
> + * (e.g. sourced from firmware's non-volatile list) and must never be eligible
> + * for decay-based reinstatement
>    *
>    * Handle the physical faulty address error on specific tile.
>    *
> @@ -1000,7 +1008,7 @@ static struct xe_vram_region *xe_ttm_vram_addr_to_region(struct xe_device *xe, u
>    * pending if the blocks backing it could not be freed immediately; the
>    * reservation is then completed from xe_ttm_vram_mgr_del().
>    */
> -int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr)
> +int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent)
>   {
>   	struct xe_ttm_vram_mgr *vram_mgr;
>   	struct xe_vram_region *vr;
> @@ -1037,7 +1045,7 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr)
>   	}
>   
>   	/* Reserve page at address */
> -	return xe_ttm_vram_reserve_page_at_addr(xe, addr - vr->dpa_base, vram_mgr, mm);
> +	return xe_ttm_vram_reserve_page_at_addr(xe, addr - vr->dpa_base, vram_mgr, mm, permanent);
>   }
>   EXPORT_SYMBOL(xe_ttm_vram_handle_addr_fault);
>   
> @@ -1088,7 +1096,7 @@ int xe_ttm_vram_inject_fault(struct xe_device *xe)
>   		 * test-only path.
>   		 */
>   		if (found)
> -			return xe_ttm_vram_handle_addr_fault(xe, addr + vr->dpa_base);
> +			return xe_ttm_vram_handle_addr_fault(xe, addr + vr->dpa_base, false);
>   
>   		cond_resched();
>   		if (addr == 0)
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> index d77f067d197b..3c1f1f8b8061 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> @@ -31,7 +31,7 @@ u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man);
>   u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man);
>   void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
>   			  u64 *used, u64 *used_visible);
> -int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr);
> +int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent);
>   int xe_ttm_vram_inject_fault(struct xe_device *xe);
>   
>   static inline struct xe_ttm_vram_mgr_resource *
