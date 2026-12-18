Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9A9606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 13:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J4lPZQbd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A99C10E684;
	Fri, 18 Dec 2026 13:14:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7751A10E64C
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 13:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797599637; x=1829135637;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=38fqa94uiY7FZsF6lLhsCue6Qe6vNzWZgLQ4zet+6wU=;
 b=J4lPZQbdmlXqBnypXDlmuam8YPCwoMW/EvpzBLOCfvn3YdgJflBbguya
 Ph7IlFZv2+P2KGX1aT8wtwnaZSj9n0nS3Eo1lvPbSSTEsgg5YjbNxObSK
 KunzCvZXXWn8eVxWp+oba5y5UlI5mqyyG1/xZxwx1IifN9B3GyUyIH6L4
 TbyXvpbgjM/7c3o4LNGdNTBk4FmfIM9GxvmR7khnpIUYjFyYsoPyfunK3
 2ZSKtKCWn4AoprcYQRlAbwunYmi2wdLyRfnqOpc8uNENSqzfGTE0tKqVJ
 hox2FnvgkLNkfglq6gOCGXjh1I9JlfncC1YobLGq8DWgQUJBM7Gw1f0gQ w==;
X-CSE-ConnectionGUID: tDu7hg02SpO8Hw7YiPlkrg==
X-CSE-MsgGUID: LKyE22pPSoWGBAEon+ogMg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6775439"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6775439"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:13:57 -0800
X-CSE-ConnectionGUID: fD44xUUpToqGgvQGaxJykA==
X-CSE-MsgGUID: i5yvcJ1WRnKD1/K0ekRSrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17739179"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:13:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:13:56 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 05:13:56 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.63) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:13:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SWSvmYfZZadJTtJwieEV9hNIZ93OG1IPXDJeaIFxc3CxKjX4Ce5JJhaHAVM7J0ogI73bQu2tvYTYmAnZDyd0Eph3l9xSRZpqANDZRMnv2Hq26c+B8Ju2PDsjyb6NeR98/4bUCbcpTmdh/xVO/Bw1ahAf1L1nik2TRjVSjpJmDlOooIl4pw6kjuRGxelU+lKIYZimO0T3IsgjipxtHZY0U7It9oVS2F2WM648vZvo3Qx0Ka8pnzTZQFc0njm8Y5jtlC4z5W1gFhh6N0fAnwWVgA9K0IKs8Bi6SOwATYvf8feQj6+BMTgFwC004F/6mxTt73GKlKFMkFMdIO0g9A4Dqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=38fqa94uiY7FZsF6lLhsCue6Qe6vNzWZgLQ4zet+6wU=;
 b=Lu9cGB+DgFL8y9sOgLx9YONKxz33tAYib9PHU4y2jj1c38NopvKca6ku1EngAJqqCYGcjbprRL4T8QY3OANtg4pXSU9j2Cl6oa/UX+gp2aGIqIxSQ6I32+POh7IsbchiLUuG78jXv1e5am9tSzJeMLW9xzzStlc/MXQ5WffWDE5oSMBewMNELHryKmJ8qAiDZpXo2bC2qLWzOgd7vNgkgboiWPHsze5fgXGUGRnsadhoYE6/4M+dX/TfxjhPEYwuEfBNMdy6yrVecCfxbsctoqMZBosfwTlaVDFo859KAQ55uN7kzwQ6QAmSqpR+4i+Kqk0sBNBK5wh2QnNJsz/Z0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH3PR11MB8343.namprd11.prod.outlook.com (2603:10b6:610:180::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 13:13:51 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 13:13:51 +0000
Date: Fri, 18 Dec 2026 14:13:46 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 5/9] drm/xe/guc: Add PF2VF_OFFLINE_PAGE relay action
 definitions
Message-ID: <20261218131346.rw4kzr3jdgubou5v@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-6-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217164428.4126895-6-lukasz.laguna@intel.com>
X-ClientProxiedBy: TLZP290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH3PR11MB8343:EE_
X-MS-Office365-Filtering-Correlation-Id: 591358e3-8082-4637-6eb7-08df5d08c273
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|4143699003|6133799003|18002099003|22082099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: LYsvmc2pPtzoN69MsrBNLlGyUqsp9i7P+7yrsUWunXWb7MJd+D1pUzWJrI0YImKebqK/2lgGYKWOntMP7o4Ebn+KmWLRS5hSaOZYxdl9eHhMt+fD3WFnJ8CtwRVz9Zj60brr22KtCLQ0/nUiqy01gEknnwEV77pf/YY3BpG2w18AtQzXTUiZ7sNIHARObt8x2MLLJD/2BKZUguYF529XwDpq4ScJ63N3v8F68R6F5gkXE8Iyq4CoPMnhA3Z1sRnSFSQmhtbwrdCuA8qm2D5AR2oQ2AmzWDWPhtianfb5dooLUEBqp5BuAFuCC7m1BMWKO3pwRvTHbyuJSSIixLcywIkDE/wg21/PuzAa07f5Chfdb816T6etDMruc3Y+oaOTTHFwdbR5X4zKdsrWUhW4UsEqsq+vu1vijdtsv3ZlVcjfrO/OoUezPELbgq3diFUWiKxGp761frJHMQRI05c/iuQ8qSE2skqQuorpdv/iU7J6vUZxIgjRfdKo9UEwqvRVMGy26B/nvbPlq8XxC5QGd/NjqYLYbrgImhAqPO1zGjPbtOVnMxk8joWg8NR4J1MPw6vIGoEXM0v0Q5v4KD+XReSaq8OLthGoPPeWgGJdqa5ZJpb9S+2WYonaEJEsf6nA8s4xO3xJEzIA/SjPGovlDzQdzj/q1HIpAqk9YcEXOZQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WVBoWTJ1c0hvQWc1aElMMnU4L0c5RnF3QVh5NVkxSDlmN05SSVRsdTdORlNx?=
 =?utf-8?B?aXgvYmNGWm1hSnJaNFFjRS9QeXRHWEc5Z0xWN3M5bjVXRXhzUTlBQUg0bklk?=
 =?utf-8?B?dXR4Q05YbGF5ckFYb2NBWFJIVDJVV2N0WEk2dk8yRSthQUcreGNsQ3R3Y3lv?=
 =?utf-8?B?amxHK01vdkxZd0JQQitHeWVsZHN4RU8wcFM4QUo3bG9QRnVWVmRSbm0zaVhI?=
 =?utf-8?B?OW1DbFZVb0xTNFUzUnBlTzNyUWZpM1JUYVhIMEEwcnVlRmVHbHRQamNJRTcx?=
 =?utf-8?B?bnpQTUhBSHlZMzF2b0VHVmhsSDNHYWhlNlN5NDZuSi9aL0hVRHdNWnVJNjhF?=
 =?utf-8?B?aXNpWjFhMFpIbGs3ak1GNWtyOEpUdFlKUUxhTHJsblpMWjBUTFQvVVNsRVk0?=
 =?utf-8?B?Y1AxYW8yMHBIaThCaWlseHUvNVRWWHZSdDMxRURrZ09vT25yQkloK3ROQjJX?=
 =?utf-8?B?eGN3UEdNYWY2SW0wNWhuUzkxV1BaY0d0TTN2NTVheG8vdXFHTWw1QXdPQjJm?=
 =?utf-8?B?MWIyZWQ1TU5VMDlNWXFLYjd3Sk9oWFpNUERjNFFsN1BJNitaNE0rNFVYakFQ?=
 =?utf-8?B?RkxDakxOaWxpOE1QRjRrQTJ4WnJhU3N2Zkh6ZVZaVmNPTGNUeGx2dnJUR1ow?=
 =?utf-8?B?RC9kMVZTNlhLWkNoaVNzelNldDFGaGtoMCt6STJybGsyTFFuUU1vZktuNWtN?=
 =?utf-8?B?SVhsSzd4TitlL0lydUFORTV6UkVhb3hoVTNVM0E3Q1hUcU50bENpeHFoenRT?=
 =?utf-8?B?SmhXbEdLNFM0Yk13UkFKcXRaNVhXWlVIYThCWjBXTmlUYVFBT0w4Z3pMc2xY?=
 =?utf-8?B?UmxtcUlLV1lteVVDRlE5TGswZUJnZEw3dVpBMmRKcEJvdzFVVWQvN2hHUlM3?=
 =?utf-8?B?bFptNExhRm50RDVmTTRFQWlINGVqVG1NNzR5aDdEZ3p2TUdTR3VUbVNidkVp?=
 =?utf-8?B?RFEzR2hsNUhpYXNTSzgwUGxLTzFDZmwrZUhQV011d1lHUWZQSVk4VGMvQlpi?=
 =?utf-8?B?dFJEdEl0bFJ4bDJ1UXUrSmJZYjlxaXcrUHVuZ0VIRDZ5dE5MNGVWQXFYT1JG?=
 =?utf-8?B?TUt6azRiUVdMVVFic21QNDVyY1FSa004dG5UYkxoUTBuNXpLRnNSbWZFMVdy?=
 =?utf-8?B?Nkl4R0p4ZVJidUJ6UHlXTDFnZGRoSmZoWVE1ZXVIMTdlUTdBWndVY0U1TllU?=
 =?utf-8?B?MERZV0xjWGQ2azZSbXdJdjRrNnBOR3o2cEpoRjJ1TmZ1eFdDRmtnSzk5MUxW?=
 =?utf-8?B?bmFOekpiNnZvdUNpeEI4SllrcTRrek9tQzlMYWo0K2pqTmk4MzdLOGp0Y1dF?=
 =?utf-8?B?N0JPWHZmVTc2aUREcWZ4TFN0dTdtVmRldEtSUUFlMEMvVkJvS29OTjR4ZnZa?=
 =?utf-8?B?OGM4ZGttWHZBZUdqMWJ0aFhPZjRXVXNQT0lQSUlTWFY3cHFaRm01aG55SmFS?=
 =?utf-8?B?ZzBjUm92TmdHajZMYWlXdkRUUXE5Mkc5TEZqQ3JVMU1tYnU0ckRpTlhLUHJi?=
 =?utf-8?B?WGxPQ3BBVk9rWDVpaXpTQzBRZWRPdFdLSTRRc1VyclR2R2ZvNDZQTjZtbUZL?=
 =?utf-8?B?eWp0aVByRlF2QXUvK2YrSUFHUWkwdE9JaGVGK0k1MWlGUjJvTkxtWHlQdGlP?=
 =?utf-8?B?R1dhQ2FSNnJxYk1ZRlZDUUNpaEJJOHBrQkxNRmZMSFdjODBUNWYzWTcyZVJt?=
 =?utf-8?B?M0VOQ29CaWtZZUxGTkJhMFVyNFNOYVA5dWlISTJrMU9SaThVbGI4ZThDaDV6?=
 =?utf-8?B?WmJqa1MzTDMrUW0zOXp3Q0VxNklUL2trZmpXT3c1VGNldCtwVEdvOXVXZWlC?=
 =?utf-8?B?UllQcEIyYTRHWmlHYmJXOFNkbWQ1SHpvODRXRFdlaTJITExwUlE4WFB3eHMx?=
 =?utf-8?B?N21kSlowdWdCd2F2SDdnN3BYRWpORUFDMTBGc1JDTTJkOXBSY2E2WTBSVCtj?=
 =?utf-8?B?V25SQzRBOXRzZFBvdFZqdWpaSXRvTm1kYXozWlFQbWlSMlhVUWlSUVlkODAy?=
 =?utf-8?B?OXQveUovaGVOT0ZhcDJ6NzdRaG1SdVVtcUFzN0ZYanptSGp1VXdRclN0RW5C?=
 =?utf-8?B?Q0NLL3puTmJkdGkyOVdFbnkzNkFUL1E2WGVQdzJGVk40Vit5VmRNT3NFMVkz?=
 =?utf-8?B?NDdJem5jTkpSN0JBWm1FQVY5S1E1NE84TTlZYUErMzhXalBtNnlKRWFuS1VH?=
 =?utf-8?B?NE5PamV3Q3ZLNmF5RnVuUjk3WEpPWUhFUytkRVQ1SURjMk8vNmM1cHViR2J1?=
 =?utf-8?B?ZnErTkx2UmlaTTJiNG5iTEk1ZURya1IvNmhSZEh3cWJ6K3VMalNOYmM5RGF0?=
 =?utf-8?B?bkpPTEoxellKV0xvMmJudi83OEZpZ2taWnN2Q3Q4YjBJMXNaRkx6L0NsZXEy?=
 =?utf-8?Q?zKJXFUPnXoBEWfsI=3D?=
X-Exchange-RoutingPolicyChecked: L8YuJCy40AkLiOZl5IaMaGo/QgwXZyn5+SEygbgL2Ek0JyfwQOg+Qm8/Wm33DgFtQsLJNzINT/d+AptS0IBdqPxVW1j7MnizHiqcMB9Z/4sNA1qvgz0lHmjgYzM6QbkjgNLWHPSg1RktCBTmv6VuBSQdyqEc9fMdjDDmmppi/KM5/cjVOCJ1iWAuBofNWu8OI+L0abynAj9jlle0CSevbkJoOhsd3sS3E1PMAQOjVh5T95MENTYWx2ORj4ltRadEmqN/+QLNerwESh9wnxi3tBAuCJC8vcP85V1YV4wSZ/hBi/s0XtCHLDcfJzdSFwAxEdVPXXGqJHL9cmtSMDn8Tw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 591358e3-8082-4637-6eb7-08df5d08c273
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:13:51.4310 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kpdfh2fWoGlUijP8GRPe8cmamqR1GENPtoznZEh6vnamOdZMKGzFxdhu0Si/TZ64Rck/QwB6bAi8fvBa5YWutL8PJ1KLnwMtBvLoWkW0qJI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8343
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:08 +0100]:
> Add the PF2VF_OFFLINE_PAGE relay request, available from VF/PF ABI
> version 1.1, which allows the PF to notify the VF about a newly
> discovered bad page within its provisioned LMEM range. The VF replies
> with the page retirement status.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
>     Replace enum with macros (Piotr)
> ---
>  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 71 +++++++++++++++++++
>  1 file changed, 71 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> index 4519227e6d90..fad1c652b475 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> @@ -38,6 +38,7 @@
>   * The following actions are supported from VF/PF ABI version 1.1:
>   *
>   *  * `VF2PF_QUERY_BAD_PAGES`_
> + *  * `PF2VF_OFFLINE_PAGE`_
>   */
>  
>  /**
> @@ -258,6 +259,76 @@
>  #define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
>  #define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
>  
> +/**
> + * DOC: PF2VF_OFFLINE_PAGE
> + *
> + * This `Relay Message`_ is used by the PF to notify the VF about a newly
> + * discovered bad page within the LMEM range assigned to the VF.
> + *
> + * The PF driver shall use @VF_PFN field to indicate the bad page as a 0-based
> + * page offset within the LMEM range assigned to the VF on the tile associated
> + * with the GuC that relays this message. The @VF_PFN is always in 4K page units.
> + *
> + * The @FLAGS field is reserved for potential future use and shall be zero.
> + *
> + * In the response, the VF driver shall report the immediate @STATUS of the
> + * page retirement, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_.
> + *
> + * This message definition is supported from ABI version 1.1.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = **FLAGS** - reserved (MBZ)                           |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE` = 0x0201     |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 |  31:0 | DATA1 = **VF_PFN** - PFN of the bad page (0-based offset     |
> + *  |   |       | within the LMEM range assigned to the VF)                    |
> + *  +---+-------+--------------------------------------------------------------+
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = **STATUS** - page retirement status                  |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE		0x0201u
> +
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN		2u
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS		GUC_HXG_REQUEST_MSG_0_DATA0
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn
> +
> +#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
> +#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
> +
> +/**
> + * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
> + *
> + * The page retirement status, as reported by the VF driver in
> + * `PF2VF_OFFLINE_PAGE`_:
> + *
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
> + *     retirement will be retried later
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED` = 2 - page retirement failed
> + *
> + * The status is only used by the PF driver for RAS statistics. Since the VF
> + * is not trusted, the PF driver shall not use it to drive any recovery
> + * decisions.
> + */
> +#define GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED		0u
> +#define GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING		1u
> +#define GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED		2u
> +
>  /**
>   * DOC: GuC Relay Debug Actions
>   *

Please add info about primary GuC
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> -- 
> 2.43.0
> 

-- 
