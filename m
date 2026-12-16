Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EAA606A327
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 09:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJT0dgL/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52D6210E77E;
	Wed, 16 Dec 2026 09:30:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09F8A10E77E;
 Wed, 16 Dec 2026 09:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797413404; x=1828949404;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Zbzudx8DoBL1Nk/zNTbVtgqUVp1+9ysB4Q6MGJdGHAU=;
 b=PJT0dgL//lgaelBrFvnJkNRbPKQjNOW/HruDBrFYobsxOHb7VMts7hpd
 OFORdFyfPTr+oVdU1TpzLedFkz4tHoL1IfKVp6Un0vPqGBqWCD9FNwmp+
 XT2dANUulHIBNGYzWqJtj6hmdzcDdfs6EXNXtffBPVlTdaBacynqYPeV9
 mOiXqzgQ03tNhFWIvp7xEUnKa1CZ4bvmJO5Vw5O3kYLwVjgWNs+ealK8X
 PC8yK7WUYy+KnqfPFOP9ePsRu0JkOU/5Un8XsZIUpS8SGnJvMpBfF5ayk
 7mQ7ir6emEBT87TGo79zoTSY+q0m26mMCJ3MgB3Ug6zxXcyN5xV1lcSw5 w==;
X-CSE-ConnectionGUID: 8WtbkoZKToyVOBAiC994mA==
X-CSE-MsgGUID: tkTJbbsBQYGyQpiy61oACg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6516177"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6516177"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:30:03 -0800
X-CSE-ConnectionGUID: wcJ2IHgZSrWTwDjjCJxrSQ==
X-CSE-MsgGUID: wVSMkPc+T0eINVH+EKScIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17052789"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:30:04 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:30:03 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 01:30:03 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.70) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:30:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NYrlHCW2ySg/yh0O4km6C9JZfAeyVUFTBIAsrZcjUnlPdUixMDz+f0Z6RLS3HRLfZ//A3k191i3tqHj0HziBYRcqZRQ/aQ16Q3FAANfNNbzb85scsGYdwX9aNWV9aLC0USQox/+IAdsbFIC4iSLkLRbBa8JqQKzh2DVGRsAvCnx8zjheY3P0knltggQuxrqRfCGHHGyaTbAc+wA7HRoqhlNYyINfcz9VU8P99QCeoxU29F9FxpVjpVBwkIDDSR4uzRVyKAJrGwWiySyS8YkOij724iJ73Gez4jIdTy3dLKgDO7yqHXOJWkZmWCZ+XXKyaeaBm6SFwUu/jF23JbS84w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zbzudx8DoBL1Nk/zNTbVtgqUVp1+9ysB4Q6MGJdGHAU=;
 b=kpPeIdZ4ATuUnEXBriO4x36O7r2zg+p5NlUOP64dG5kyN6PwZqXY4mJWS5DYg9UQ7mxKKQuY3QeIJU4WhwWk7Oqm9A8cbl3/xIwYxBoF2QdiMquSydgMHwNcRkUuNeJzRrgqPjZIOCUaDCsIkOVkA2ZY/omZUXY78uBb65cwwy7XvgTO55CkuJqZz8sj5WFrcQqwyrGbn4HvwPylZlgLTHHqUibLo5q9RqUastjh8n+x1boL3fp0MyD7a3xIkct8Ula8gbT7nVHE+ydadj6FVqk/ZMThDabmvxKyiH2jD9xFT1pzl1iX/4KLHtcD7dKzvEGDseh9zX7ZHdx/LqZBTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by LV3PR11MB8768.namprd11.prod.outlook.com
 (2603:10b6:408:211::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 09:30:00 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 09:30:00 +0000
Message-ID: <605b3bdd-21d5-488c-8258-083fecbc010c@intel.com>
Date: Wed, 16 Dec 2026 14:59:52 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/16] drm/i915/kunit: Export the MSA placement WA Data
 M/N helper for testing
To: Jani Nikula <jani.nikula@linux.intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-3-chaitanya.kumar.borah@intel.com>
 <d46b0d4d3815c127afc93c03326ebc7cf23fb830@intel.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <d46b0d4d3815c127afc93c03326ebc7cf23fb830@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0315.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::16) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|LV3PR11MB8768:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b7b5ff1-f238-441e-3771-08df5b572838
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|6133799003|261009221227099003|261026140227099003|261009223027099003|4143699003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: KMgjqTfJTQzy5lLQcfjsWsOxj2QTh7P4RT/4mYil/6zXcgf79tyfioEL1cm+zvJpyySVxl0opiha4xq1GInmI3ST/awmOKxx9iopqAjamTUjPH0k8QIYVAl0kGREsckgT11NqQ7e2YYGGaSlfCpmFSQbnKd/WCp2+gpmw3Yll3bKURntjQrVIt7NW7CzgLwgQik2wDwuR8Wci6kIrEIk0Xc3pPVqTHJiM7r3MKqtWnpoHGQcQgTRZvNcxXRn41QE6Qwti8itTT46uTZtMJVTbHrdWfub8eeFR0RBkBk4bH+jKtw1sr8239sNqK1hMto8d2QMckNL1VIXJ46ZPddKfipeFgkhorvqeOvFmrc9o9+TCnvx6WyqUU3vjOtqmagMbUoL1J/uOWrhpF2GE+YNcdPDaipKPJ+FJnUFIyTxDmGZ+lAxaBJI4Y0yIae0i4IdEwI3+hNN9+XLqhwpwAv1njvFqTmnNUiovQBxGruJVyYbb7pH3kLf2tR6JEloNh5ZiDDFU1nuq4VuJCsZ6BXeddeRJ0bY7avGfM5Q8y1Q0CW+9NL5mSyXdjPjNGmf73oDevFFjO7Oy/V4c5L+prQIPZ+xHT/ix+9qKUs2sr/OYIl+TBQxKgaeI0h2D0IMJ4BWBUQJB3rxUzxanhAYh4j9s5ireQAgFHkx/C1+6bC9J3s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(6133799003)(261009221227099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NUNvNEZHcUlnOGZuVlhBaWlTM1JUcmVuUTJwcUxPUmZ0aDRDZUJ0b0Nad08r?=
 =?utf-8?B?cTdZTDBNWHB1eDZWcUFZK2J5TzRIVWNnb0NRemd5cDErNU9hTjRMMW1aaDBM?=
 =?utf-8?B?SmZpdXF5Y2YvM0dqTitMYUJDK3gvZGt2dnp0bkIrMlFpVDc2M21iWVBUb1NH?=
 =?utf-8?B?OE1yYVllZHhKWFZRWFlycHFVbEo0NzlQcTVXS1hodk9ZakF4MU5wRkRtOXZ0?=
 =?utf-8?B?cWNhdUl5R1B3ekU1MEVOSm92WWcvYkZqekx1Q3JQOHR4NFcycWs2UjZTV0R1?=
 =?utf-8?B?VEpnaWErcTcxSkxRZGxmZDBqTUVMWnFHWndDR25tVUJBTHRab3g3UWZ3L0hN?=
 =?utf-8?B?V1p6dTN2dmYycnVsNWlpdXE0cG0zUWJHbXhPeFg0aUFOdldtN0RBSDJhZHJk?=
 =?utf-8?B?SUkxZ0Izc255QXJ0UDVDa3dKdmtnUExUbGdYbWlkWmd1Sy9mTDVuaS9KdFJ2?=
 =?utf-8?B?dHJ4SkZWMnlBK3hWbjZkS2c2SlVOWGZ6QjVwdGswY2JaTjFYN0txbmZTVk9Q?=
 =?utf-8?B?Q2paVTgwMTB1OThYQ0hqeUVwQnE2aCtwYyticHRYNXAxVzF1c3pzUm9YVndW?=
 =?utf-8?B?SUdPQytwWVAzSDk0a3F1bldGbjg4aERGWEdUbVpxOGxxOEV1K3lyajZhMklo?=
 =?utf-8?B?Skp0SGNxVEY3c29ZYVJnL242R3RzY0g0N2txTmNKNURvelJlWDllR0haUC90?=
 =?utf-8?B?c3pnNE01TStzay9mNk1obnhyN3VEU0JDVG0zUGNPMWxQS1BJMHR0c3N1cXEr?=
 =?utf-8?B?U0FmaDE1VTFhWm1NRHhVNEh5cjlGbVRnTlFHUTBmYU1UbmtDS3pMOGZLdjdm?=
 =?utf-8?B?REFvWXRzV1lQUXF3bnB3ZFh4NCtJY2RpVzJtNVE3QzhEVW96WVBpdWMvaHo1?=
 =?utf-8?B?SytYYXBQRWpJYVB4WjBadWZaNVFVRThPcitBNVQ0ZkZ4d0pxb3RBTHZsMytn?=
 =?utf-8?B?NTBQRkFJak4xMmN4cmM3QW5SalpFOTNUM21EYTM0eTh2aC9WYkF5cEhsZjds?=
 =?utf-8?B?REc4Z1MvdnB3RHZtYi9HU3laNnFRVlVKZjhyTm9SM05PYjhYRHROYjhuaFZQ?=
 =?utf-8?B?MHQ3YUZKNEVIUlFLWUVkK0JKR0pXZmJQdHdXV2orOG9tS3JiZGk1TVBWTGRo?=
 =?utf-8?B?ZDJ6OHUxMTkrOE42MjZ6SW53RzRlbHhaVWt2d1V1R09tSWxqdjZMRFFOSi9H?=
 =?utf-8?B?YkZ3Q2pEd0xkSGRZOWRLTDFNNFV0S0xuMmxRZDZ4MCtiQ08vdUdjRmJlK1JD?=
 =?utf-8?B?WHVZSnc3ZnVDdDNxOVBsLzk1TURzUUdsTDBjWTViT3EvNjJnWmY0RGsrSmQw?=
 =?utf-8?B?K0dJbTZwVHptemg1L3orbVQ4WTBXbW0yK25rN0RxZkM1M1hrNys3SmxFV25C?=
 =?utf-8?B?bXdyRlBCSktPMlh4NDhsYzB3eGhVY1owNGIzN2VPNEVjbEgzOWRTYkNMakt0?=
 =?utf-8?B?eDlSeFhPOHNDRTRETlYyeDQrL3FuVTc4cE9NTFFydHUwNkxXY2o5b1VaL2xr?=
 =?utf-8?B?QXh1N1pITVBDME9KTzNlc2RTZ0VpcEJjbkxFNlQ1RDlJTkdWTkJtY0J2Y0dG?=
 =?utf-8?B?RGkwRE9ENDMwOXNHS2NvOXg2Vk5CRGtyMk12andlbzZSdEdRemg3VGFmRHZs?=
 =?utf-8?B?bGZneE1qREF6bzY3dlJkeWc2bUlRbTUvM3krVU5YUU9kTzV4L1FlUjRPZWNW?=
 =?utf-8?B?QXJVK3ZtdmxzRGlIWkJ0WXA1QzRuNHU5aXMzTmM4Nk9tSndGUmxjSm1kdngx?=
 =?utf-8?B?bjBkUzFRaUNDVW5JQWFrY2JmNFIzUEhUR01rNjYxZ1J5ZXJ5dkpUNjlWb2NZ?=
 =?utf-8?B?am9STnM0L0JEMWJzSVJuUWd0a2NtQk4vZ1R4emE3RDJYaUJRTEpJbVhiNml6?=
 =?utf-8?B?THNZaGJpUDlyd29veWNJeWJMcld0QWxYdkR2UThSUkdrOGRnQ0lKamlmWGRi?=
 =?utf-8?B?TmRqdHVsNTdqWUFRVm14aEh5aHdsb0lKWkRVSGFheHFyNG9MYTBUcS8yNDUw?=
 =?utf-8?B?L1F3Mlc1OWVTemJxRlI3L21YS2F5aDY2S2FmS3lkcDFYS3R3cFdGc3p0Z3dN?=
 =?utf-8?B?dm9kcFdoaFZENFlmRFBDbG54UjBRVFMwWHg1OXoxRGVITkJxZ3dJQytGYUtL?=
 =?utf-8?B?WTVramZ6bElGNjVPTUdUTkMxdURZSDR3MU5rTXY3a0hveE0wTWNpcjljTWpj?=
 =?utf-8?B?d3NhWnJicXRvbGVVcDcrNExjdDhzUlJ4ckhFK1VpMDVzRldQc3Yvb1NsYmNs?=
 =?utf-8?B?cVpSd2NNN1Z0aU51UWxFQnJadG5QY2pvZXJoQVR0SFF1K0U5MmExMFo4dG8z?=
 =?utf-8?B?emMxYXBsS09XS2tuVi9YQk5hT3Q3TUg2cDhRanBNaUFqejlhQXRLUXZIaitu?=
 =?utf-8?Q?qI71jzBRgMLN0pD8=3D?=
X-Exchange-RoutingPolicyChecked: gvk2G9NrEcF7xhVAqcLoqELD21RV84+2xa4DM9dIVWWRWG7V6T8GjdHeYLPAfdFTWv4cFMg7QCXW13ZxBuuGZCyI/+dhqnJbL8MNBYhCIXMbTsu4qscDDFK98zJFlfB3ZengB6QfFajqzaxRHdf9bibwBmnK43wMfDbyojMTt7+X1pXdeTwVGL+ZOyP6IObkiFasLzZXDdvgiP+8OJTcwionFMIFs5DGjCWfQrpv7DvDZIWVx15WG7hkCGPLHTnXV9iBJZXot1Wjm5r9cKKh/03VRHTnYbiWTE6ZBPdQDvkxNdED37W/bXfZjEtU5jZVuqxBdVAwPVIKmdfLp0mbZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b7b5ff1-f238-441e-3771-08df5b572838
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:30:00.8166 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: McvimMQTJnU75aRDyXi5Uop+OJkoEfcsVzmnoCkVMBzAguefnBhATZlzqma6EwSawHVLB0Zgh0YPgurKL1E744YabXXPqDKagPwnPQKSHQc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8768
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/2026 10:50 PM, Jani Nikula wrote:
> On Mon, 14 Dec 2026, Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com> wrote:
>> The KUnit tests added by a follow-up change need to call
>> intel_dp_msa_wa_compute_m_n(), which is otherwise used only within
>> intel_dp.c.
>>
>> Export it through a test ops table instead of exporting the helper
>> directly, as done for the link caps and link training helpers. The
>> shared display code is built into both i915 and xe, so a single exported
>> symbol name would collide.
>>
>> Name the table intel_dp_msa_wa_test_ops, not intel_dp_test_ops, as the
>> latter could be mistaken for part of the DP compliance test code in
>> intel_dp_test.c. The members are generated from a single list, so
>> exporting more intel_dp.c functions later is a matter of adding to it,
>> generalizing the name if they are unrelated to the MSA WA.
> 
> At this point, I'd straight up reject any and all new code that a) uses
> #ifdef I915, or b) adds different or duplicate behaviour for i915 and
> xe.
> 
> The goal is to get to the new display module ASAP. Anything like this
> ends up directly in a TODO list and patch series of stuff to clean
> up. This is counterproductive.
> 

I had a bad feeling about it when I was taking "inspiration" from 
2eb9982ff179 ("drm/i915/kunit: Export link training and caps funcs for 
testing").

I will check on my side what we can do to keep it future proof. If you 
have already thought about how xe and i915 will share kunit tests, do 
let me know.

Regards

Chaitanya

> BR,
> Jani.
> 
>>
>> No functional changes.
>>
>> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>> ---
>>   drivers/gpu/drm/i915/display/intel_dp.c | 31 +++++++++++++++++++++++++
>>   drivers/gpu/drm/i915/display/intel_dp.h | 26 +++++++++++++++++++++
>>   2 files changed, 57 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
>> index e9ce38152455..9fb284c7d5d4 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dp.c
>> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
>> @@ -39,6 +39,8 @@
>>   #include <linux/types.h>
>>   #include <asm/byteorder.h>
>>   
>> +#include <kunit/visibility.h>
>> +
>>   #include <drm/display/drm_dp_helper.h>
>>   #include <drm/display/drm_dp_tunnel.h>
>>   #include <drm/display/drm_dsc_helper.h>
>> @@ -8262,3 +8264,32 @@ void intel_dp_link_cleanup(struct intel_dp *intel_dp)
>>   	intel_dp_link_caps_cleanup(intel_dp->link.caps);
>>   	intel_dp_link_training_cleanup(intel_dp->link.training);
>>   }
>> +
>> +#if IS_ENABLED(CONFIG_KUNIT)
>> +
>> +#define __INIT_MEMBER(__name, __fn) \
>> +	.__name = __fn,
>> +
>> +#define INTEL_DP_MSA_WA_TEST_OPS_INIT \
>> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__INIT_MEMBER)
>> +
>> +#ifdef I915
>> +
>> +const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops = {
>> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
>> +};
>> +EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_msa_wa_test_ops);
>> +
>> +#else
>> +
>> +const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops = {
>> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
>> +};
>> +EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_msa_wa_test_ops);
>> +
>> +#endif	/* I915 */
>> +
>> +#undef INTEL_DP_MSA_WA_TEST_OPS_INIT
>> +#undef __INIT_MEMBER
>> +
>> +#endif	/* CONFIG_KUNIT */
>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
>> index 3265d8424b30..873f717e8eb6 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dp.h
>> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
>> @@ -256,4 +256,30 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
>>   				int link_rate, int lane_count, int link_bpp_x16,
>>   				bool dsc, struct intel_link_m_n *m_n);
>>   
>> +#if IS_ENABLED(CONFIG_KUNIT)
>> +
>> +#define INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__X) \
>> +	__X(msa_wa_compute_m_n,	intel_dp_msa_wa_compute_m_n)
>> +
>> +#define __DECLARE_MEMBER(__name, __fn) \
>> +	typeof(__fn) *__name;
>> +
>> +#define INTEL_DP_MSA_WA_TEST_OPS_DECLARE \
>> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__DECLARE_MEMBER)
>> +
>> +struct intel_dp_msa_wa_test_ops {
>> +	INTEL_DP_MSA_WA_TEST_OPS_DECLARE
>> +};
>> +
>> +#undef INTEL_DP_MSA_WA_TEST_OPS_DECLARE
>> +#undef __DECLARE_MEMBER
>> +
>> +#ifdef I915
>> +extern const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops;
>> +#else
>> +extern const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops;
>> +#endif	/* I915 */
>> +
>> +#endif	/* CONFIG_KUNIT */
>> +
>>   #endif /* __INTEL_DP_H__ */
> 

