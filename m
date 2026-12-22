Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B905606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 09:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q4+63JDj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA06E10E950;
	Tue, 22 Dec 2026 09:18:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71AC710E950
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 09:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797931080; x=1829467080;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=mhmoqI02mRYh+lZ8rbGmDFsh5l387RnOCyUeLvbv8oc=;
 b=Q4+63JDjhmNsTDQke9AJTM+vbq/NKryIdUKs6IdkFyO+J57VhFNufihh
 p/2H48vAYHCTpcUauwcUcCz0wjU5K1m1CAANrynxUqkLJEtqqzUij8JL+
 N8yAIEqFc4L/iq7bd3p992iviTGgXHQP5VUuHG1RPEDoWM647l5mV2axw
 SaQJ2Jt7ka5ODRGsfo4230uc3vzQNRy/i3/aAcr2f6moeb8aXUemVlh2+
 9ZF6Xa2/qwNixc7r66fab6BOiuWwnRcnSOditOl0xfCKTdsAa0muK4XGj
 kmqWRw5B9pVshlrWtg4vuzBmBr8CBo4tchSRD/otq+WdM/HqII+Nz7YTq w==;
X-CSE-ConnectionGUID: 8sSbs9uXQza2QDWKbds+vg==
X-CSE-MsgGUID: VloMx/d9QPuGlg4cT8SI9g==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7028298"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7028298"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:17:58 -0800
X-CSE-ConnectionGUID: gL3KPvFcTKKWy2sMTdAwdQ==
X-CSE-MsgGUID: C0G0uI6sTkeoB0fpTBVufQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19714939"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:17:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:17:57 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 01:17:57 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.38) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:17:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zf3Ty4gLuB0UXX80eVSI11KAnzSxjt45bAn+X4t/gX0i3vt8AEtje/pn+zBDjv6Spjv7BkXapJ4v8XvWWyKbM7i+yrXkVq9zVneEaY12NceKmgRAd4mTDiCGl5dt4iw4fibtvHXF6+cPrcSYR8dahZpYwgL1tcUKx3XlFZnTh1cnHUaeKvzBF8U9BIS+I0/MqDPq5CE1kX+kCjPmtYyxp9HTdpyp81YdvvUy3IoWguUj+19waWJugwPPQQjESLm0A2RMDLcznYYj/z6ROlyLbKGtKvqIpekbfNlSMK3vl3RJscbFKF+MGK5nDhA0K1oeHLdndzP4ETaPziQa/E7uXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mhmoqI02mRYh+lZ8rbGmDFsh5l387RnOCyUeLvbv8oc=;
 b=b2fjsG5hxZx6W4jwHbxH8Jy2xi8fl+z7KVWiB3FKwDFsytXFdp2XGDx7Q+D5fOiL0laNEyLrn/ndtwX11D/u20rV3QX6LHvRthtB8TK0z+IwRRWCAI2M8pppUslkLLJCr+GhGCjMt/gRfS5v6gcNu3OajNUPvOn20kHTH3SGJz9X54g6OoT4vr6VnWAEqS228h2mWKGEaYUnZChg7uyJjlyMUjL7hCVQ2qu9tvAzYt3lfkK3S6EGwUIANzsJ/nTf5KV+FMGDx82njOGI4iC+sBy+oHfWtAwhVCKV4OtyxYYoGbC5j0m+AzzcN+o8j00+nxdF2j3Nv4D2hSv9WQmg4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by DS4PR11MB263615.namprd11.prod.outlook.com
 (2603:10b6:8:509::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:17:42 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:17:42 +0000
Message-ID: <6e7e9e18-b8d6-4979-b2fd-172bae4dc6e0@intel.com>
Date: Tue, 22 Dec 2026 14:47:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/svm: Skip teardown on xe_pagemap_create() failure
To: Matthew Brost <matthew.brost@intel.com>, Varun Gupta
 <varun.gupta@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?UTF-8?Q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>
References: <20261218065703.2032822-2-varun.gupta@intel.com>
 <aym0RpZtuKUpVPzS@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <aym0RpZtuKUpVPzS@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0081.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ad::10) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|DS4PR11MB263615:EE_
X-MS-Office365-Filtering-Correlation-Id: efc98c9a-c4c1-401d-9dc2-08df600c6eb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|4143699003|11063799006|5023799004|56012099006|18002099003|22082099003|6133799003|10067099003|261022105027099003|261009223027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 1wwUCHs1GhtiIDnEuCIDrKO/rCihnuXb6H0qb4V3co8TKW32/wDuR0bBw5P1LBirAvVJ67mzkWQIkatyxPpLqE5o2+DfFBJI5VkXBeEg+kz/IEEGzpFJLNqS7ljDloEqTd8NOyuZQcIECBp4P5Uqpi3bg5o4MwXjeZy+yz3EqenhACaorAbSg/x+5db77WGENxyaX6szMV8kCFBvjj6pZmnHAzv/s+fztiQjwo719ls2As6CizBuKtXHJ9h8xtje3knZ2a2QyVBZIAv7CMvRUoEJy0TzVlErcBQ9ZVshzlRX23Z7AaGXXGQVMVkTEA1c5zos1K3kuQAUrXPThqe3cakZbeAh7oXONUyV8HcIKZMAeQTRo2jPqcTxi7Vzknim35uumrC+JEeLYLU8GcUyspChvR18hU1I00Y3Hyqd87owZNxdiNKNWJaoqHjiWjniaLizlfL0K9NkZulDKGF8e/W486SmNtnbWrKShN0QlQTInSEun45B60NPmqvAnEUB+cPO2dkWFKC97a8WyEs9jiswcBlfG67VaHid0gSf3rPe8G0hInTb1Kfr3F13ly4ie8fOUKu97h7liZhoIkC6grw2dxJkG73jcXsdQT559oVQJbwbcN6oF5GQ5sehAAKar/oK8rbWPBm/1ISqUbdgSx6eyrDmvTXc6Q08QOfs0e8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(11063799006)(5023799004)(56012099006)(18002099003)(22082099003)(6133799003)(10067099003)(261022105027099003)(261009223027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eHJsaUtSNnZqaytFMTQzWnFYQVo0VWNWKzI5VGJ0aCtuNW5wNFF3L05uRGdK?=
 =?utf-8?B?b1ZlVjBSYnhWbnpSV2M0dFJTTjdUTkZWQkphK1VHd3ByeEVZYnYyK2R5ejV5?=
 =?utf-8?B?bGhxWm5CZml6SmZOQ2xDSW1HR3k3SXR0UEdHM2hzdzlCWjdaRXc5R2dpU3VN?=
 =?utf-8?B?ZUNYME1jQ1EvQ3p6TjZPdXNCME5rM3BFRWFWSldlQ0dkU1RncElyUkZLdDJO?=
 =?utf-8?B?d3VLN3dabkJPbDRmL0FFYTlPeFdJTmFvM1NKdUFwcmQwQWNqTHZXeWhJdm9L?=
 =?utf-8?B?dHRVQnhJcW1aRmgwa2xvNy9Jam9xaGh2aXFhWWhqbitzZEtSVVFpSkp1V2g0?=
 =?utf-8?B?cHkrNENyZW12NEcySnE4TnU1TzZzak1xa0ZrTWJEajZOOGVVWEhMVVpHVXM2?=
 =?utf-8?B?SE9vUkdsV3VjMTFqdWR1aVp0ZlpIUmJ3c1VpS1dFbXo4a3Y1M1ZhUFZIYk9w?=
 =?utf-8?B?Zm1xalI2cWkvS2IvTHE2b1ArYjBnQmluVDUyRVJCNHh5eEsyU2NSN0pacnpK?=
 =?utf-8?B?ZnF1K1Q0VmJUYTRnTXZvbFdHNzduTWpnOVlrTjZpemtiQ2F6WVIvczVMTVI4?=
 =?utf-8?B?MHZnTmR6MnpMcDNUUHllVVZ6cXcxQ3lsZW1GYnl6NWFTZFZ1bXJORyt4eTRw?=
 =?utf-8?B?MDZ3d1VDUEtGcTdWOHJDaUoxZkYyTmpXdmxadW11V29HWFpWMlpUaTY0M2FE?=
 =?utf-8?B?KzNTaVZsZW1wV2RKaGp1ZlkxT2NqL1B5VXFCRGVydHkvUkNyZFpzN1IxM3Bo?=
 =?utf-8?B?YUJZYXIyeG1WVHpGRUFmLzBRUUlYMzVyUDlQNnZFSThvSGs1c09jS2EwSmtw?=
 =?utf-8?B?aVNVb1JSY0RZK3ROSkh6VnNLcHBYWVVLVkRFOEE4NVA2eGhSbmNpV0Z3NWh6?=
 =?utf-8?B?clRsNTVnM0FIUVNhSVNQN0RlWjNmNld3alIzT29RZlhYVFN1U3hmaTdFNUdW?=
 =?utf-8?B?MTdpakRMUkw4Kzl6M3N5S3hMY1BOU3h3VE9kQS8wU0FueHFXV2gxd0o5Y0dI?=
 =?utf-8?B?a3hrbFIvcFY0bXpWZGl5Z2liUjJ4WG8xWmlwVzBRNXZONS9SbEdMUHZabTA3?=
 =?utf-8?B?TTQ1YjRBdDFHM0tRZWtPenRWUW8rNEhvc1lEd1dyT3dIOFJ1Z2IvTVI4MVVL?=
 =?utf-8?B?amxhTU8wSG43aVpuWklMYmFnbUFpOUswbTl2Y1FVOUFtRWlJejdpMHRzQUcx?=
 =?utf-8?B?ZnJkbWR6S1hNLzBJUFJZRU94SytjVVFiZXpSLzVYUjhSR1RxWnRwTm9xNE9U?=
 =?utf-8?B?OW40MzJBTlJOeDBTQTN0d2NWdmowZU5YWTAvQzdaTjAvWU1VYzlOcktrYTNP?=
 =?utf-8?B?eHdMdCtFdDQyVWVuZy96RkNIS0VYbmcxcDl6VUVkWFl3ZnhSZFZ0N3NuWWRv?=
 =?utf-8?B?emhManlsRWhGbEJVWkVNTGJPWkMrajAzakJCU1ZFTW95ajRnZ3lWd1JKbVNR?=
 =?utf-8?B?L0FLLzR3Mmdpa2xQZzBVZ0taTHR6VDdGRlV0eThiNjl5U3V4VEplMGtmSEtG?=
 =?utf-8?B?VVgxSnVzdGpkKzZleUFJOWN0dDBldXRKTmFsWHhJUnRwc2luOUNKcUZISmcz?=
 =?utf-8?B?em9FOXFiR0hHZU5BaDNvcFRQZkZNdDNYMHVuM3YxczVEU0F1aDE5dTBudWF4?=
 =?utf-8?B?K2NRczVZVmF0azYydldBNHF1dEM2SzNMT21aek9tZUx3ZEE1NmhUdnBNN3JV?=
 =?utf-8?B?cGV4cGxZQ2xIRDRIMllMOHE1anRwck13K0xFaUMxZUdPdTNRUFA1OEVyWVlN?=
 =?utf-8?B?aVJ6KzQ4UFhFMkV3WHdlZ3picjNldXhIbVZjdXNsYlFQZE9UcG1pTVZHbnJ2?=
 =?utf-8?B?Wkx4RUtwUWhVcEU4cGtmQW9URkFVREhPK1FFOXZkU3d6LzNsY1pqUHpHNmhu?=
 =?utf-8?B?ZmY5VHdvaDQ4ZGR2YXhuakFWY1kvNDZLMVpqdG5PVS9HakRnc1lqTEhGMm9G?=
 =?utf-8?B?M0pxNVREQkNzRmpRdkNPTEtGc1RoNTRoM1ZkNko2SmRmbGhwSXZrOGlZODZi?=
 =?utf-8?B?WkRIaWFlNGUrdlpIekNlSzJmSW5RVVEwRTlwQmdoVXV1RU9HOFJPWTJXTFBV?=
 =?utf-8?B?UVY3Y0lXbnBmRUNZREhQUHRUemlqWkkxS1FjOE5rajhOdGpLY0NTS3pRc0lz?=
 =?utf-8?B?TnNGQ00zSXVhTFF1MXRTWGNCaXY4a0JKT1hqcUt6QTUyR1gxK0ptaitjeXZT?=
 =?utf-8?B?ejZiRkwyeWsycysyMDZoNHdBd20vSnpSSyttcXg3TjNqSXRYM1NCSmYzQ0tr?=
 =?utf-8?B?OFhySjNtaG9PeTVESWEvUVZvY2dFZ09qYnY0UWJBRnNOZU1RS0hrenkzcU5a?=
 =?utf-8?B?enZQVHR0WXdJbEZ2MU9KblBqdExKbWlyQk1LbmVkdkdwc0lBVldmS2QzekFQ?=
 =?utf-8?Q?TZPEA639UpJ16GHU=3D?=
X-Exchange-RoutingPolicyChecked: o07czCNiMqZo9pWniEmK3b0y4Bm/ZetFM5DfNHKynVAJur4y2IOh4VBIih9VYc+aTlUo+oAl0C6ZKSd7Oic+/rqFs1+js2f5anwiju0LSQo6vJvXtxKilFX52aUKgLyvI2pQ9rpwowE4ho72HdwXgNjHLmOlnI0Omhjhxn2jcV5h0hb36eX0MrhPDRXiBtqWBlYaAvl89+gbKbZ9BXn2CCXhXDZnJKPbi9reMcGErNEyk7f8V/mYiv+BatZbdwLb/eMoP7y+pX/tmdDHQcva+z2pibbl02FyVSb+Ox5XYIQpELkhqM1RiLl9T8xDPCdarRcxhr7H2gQTN8OdAeH3mQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: efc98c9a-c4c1-401d-9dc2-08df600c6eb6
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:17:42.6673 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EDdlP48E6Mg4LTZebYnTOj+s+M7LczYQyeQMjYjZJ5b1MZ+1VZn93fn8RHscOhnxZgvxsf5FfC4HRSCVfCU7gJIdMopwQUSRyzv+Mx5dnPw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB263615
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 22-12-2026 04:50, Matthew Brost wrote:
> On Fri, Dec 18, 2026 at 12:27:03PM +0530, Varun Gupta wrote:
>> When xe_pagemap_create() fails after drm_pagemap_init(), drm_pagemap_put()
>> invokes xe_pagemap_destroy_work() and attempts to unmap pages, release
>> the memory region, and release the owner even though they were already
>> cleaned up or never acquired, triggering devres warnings.
>>
>> Return early after kfree(xpagemap) when xpagemap->hpa_base is unset.
>>
>> Fixes: 8a52f4d9b1ef ("drm/xe: Use the drm_pagemap cache and shrinker")
>> Cc: <stable@vger.kernel.org>
>> Signed-off-by: Varun Gupta <varun.gupta@intel.com>
>> ---
>>  drivers/gpu/drm/xe/xe_svm.c | 6 ++++++
>>  1 file changed, 6 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
>> index bc6902b5bf57..bd4a55f40780 100644
>> --- a/drivers/gpu/drm/xe/xe_svm.c
>> +++ b/drivers/gpu/drm/xe/xe_svm.c
>> @@ -1896,6 +1896,12 @@ static void xe_pagemap_destroy_work(struct work_struct *work)
>>  	struct drm_device *drm = xpagemap->dpagemap.drm;
>>  	int idx;
>>  
>> +	/* Skip teardown if xe_pagemap_create() failed before setting hpa_base */
>> +	if (!xpagemap->hpa_base) {
>> +		kfree(xpagemap);
>> +		return;
>> +	}
>> +
> I don't particularly like the special casing here but I can't think of a
> better way to do this.


Matt, how about moving drm_pagemap_init() to the end of
xe_pagemap_create(), after devm_memremap_pages()? Then the error path
can unwind with a plain goto ladder + kfree() and never call
drm_pagemap_put(), so xe_pagemap_destroy_work() only ever sees fully
constructed objects and needs no special casing.

One catch: xe_peer_to_dev() derefs dpagemap.drm, which is still NULL
during drm_pagemap_acquire_owner(), so it would need to use
xpagemap->vr->xe->drm.dev instead.

Does that look reasonable?

Varun, if Matt agrees, could you rework it this way and send a v2?

Thanks,
Himal

>
> So...
> Reviewed-by: Matthew Brost <matthew.brost@intel.com> 
>
>>  	/*
>>  	 * Only unmap / release if devm_ release hasn't run yet.
>>  	 * Otherwise the devm_ callbacks have already released, or
>> -- 
>> 2.43.0
>>

