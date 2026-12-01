Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84224606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 04:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pw9Xuy1I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4330810E113;
	Tue,  1 Dec 2026 04:55:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16E0210E113
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 04:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796100924; x=1827636924;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=t1luuISanS2zQoGA21iQdiQNC+n+S9B79TOadgeqX1E=;
 b=Pw9Xuy1IyPvW2vjy+tZpFrKRJXER9wb9UIteEcb99CZLTLN9Zf6qBUDX
 9VE/L5OhvUnsV6Yxyd7/3AF7t++JLu5wUqotYRLKj90LLZXTORB+wjQqb
 c0sNuTZWT6j0bZ/fxnfhya7Uc56a0DalY+uQjW4s1Ua9RsY1pPHym0cHT
 H+9UWeCBr+lpAo2wUY1oIfLVYP1XmV5vuNpPgkJhBxzr9MJW9M+J+1Tn0
 8CUbFdcBiQgzPuOyw+kbB9Bllnmn6R2KALDZeWAOKEjeVEtC9eSPfHrvQ
 SS6P4gEpvlmo0EQoMWaZ0dbZkgjU9UyyxFh61EKD7018USBGVIaumbv/+ w==;
X-CSE-ConnectionGUID: ZtiQTmlbTD2FNwftlysHuQ==
X-CSE-MsgGUID: hHjuYZNBS0aHdX9LXwutWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4922290"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4922290"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 20:55:23 -0800
X-CSE-ConnectionGUID: Pqa6jKRXQE2/lIMdLHMk8g==
X-CSE-MsgGUID: NGOQo4njTTCBn3zOH/RwAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13529915"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 20:55:23 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 20:55:22 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 20:55:22 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.57)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 20:55:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D047nQviwcWMT3N0E+764mGdv4vDH2TqcIAXcWFCQqOIJYvoGc3DODwQZDUle7pZJmM6JPWzTs4gXN9KiVyGDzNw6dhvdctj8ZAYcv+0/V8aku9fCugZw7nlnreafU0yioy/GB7u/4Bde5mxo3eMGODI+zDABz7S4XqRNpL1BmQdsWuikZfGFY82FTVSdrSYWWW5cRGwPyCJYpcb3A0dEYVc/bh5GK++Eqv92/oOJXX+rMAyhANmw64GHTKmujKYyg4kZSZSgVDyaTbw74mcNXmIvAmXNIvZ91O7KTLerpMratSe2XRQkz0EqsH7BrxCZn8sEohpt1OAtH4WKYsD9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t1luuISanS2zQoGA21iQdiQNC+n+S9B79TOadgeqX1E=;
 b=nD4hS7a2eXc7FiF8202lu394+YnaR2kXTqbT/k7t9wSlrulp9wnmn8WELtXJg1a/5e7QlDMq/ezzrQnF9NqojBZ4N5ASwUIIWH7UAhrU3XyyytSXZNFgxH2SrKYgBi6ZAK0f+x+9QykRz6j0+F3pajte8Uyt55PvWBRaZ/2qK528vhlRHeDCRhyuOmPdLiwaSd/gDGwnzRtPWgQfSUOg9V7ZqesmSxm/M6Trfzq0FZgO0Y3NKAP3uZHFrAefwlcy3PT+KCKULRW288gZYwTB2ZjNsAdI+ocjNDi/OCJrpPYCyWHgHSwHwqPSSay4V+fVC9IXhGXE+GwTN3JaM1leYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by IA0PR11MB7404.namprd11.prod.outlook.com (2603:10b6:208:430::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 04:55:18 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 04:55:18 +0000
Message-ID: <b589c608-d29d-47f7-8523-554643a6a4a5@intel.com>
Date: Tue, 1 Dec 2026 10:25:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/10] drm/xe/hwmon: Restore fan user tables after
 resume
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <riana.tauro@intel.com>, <sk.anirban@intel.com>,
 <mallesh.koujalagi@intel.com>, <soham.purkait@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-8-karthik.poosa@intel.com>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <20261130185050.36979-8-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0182.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a9::8) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|IA0PR11MB7404:EE_
X-MS-Office365-Filtering-Correlation-Id: bddf6c0d-130f-4db6-7281-08df4f674bdc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|4143699003|18002099003|22082099003|3023799007|11063799006|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: OAWl6noOP0tMKugFttqCi4zHmVShxk+PzeuOn9E8xqdq9+H2SeRoLDa9uRRyr/I4hhHkGT/NYlxiz23aB8YZ4RxsrSvhtpj7OcC9JCjWNBq1W92EJDAc/N9yvQa3J2rEe4skWMZEUSZvcLGLoEQEhYVHRKxPIT5Mz6gCKEvWN//NW1CpeWeSJF1VabCCINZe82xuy4oqRuaMWD0g5Hyqyfc6/eKIZBeBOTtYumGhWDtZfwAWChzDKRnPfx1ZIdvpdMxpunsGVKhp1/TIPu3j9q2isyghkNBL79//+p8lmkeUJbyX32/d3OvBO2wo6dNZim1XEXbSXhgTpR+0bN4++JTqxOFnhuwaV+p+j+BshE1dGecDazk1DZkSg+EeeQsz86flcF5x8V1idZetHKJzVRceQmlww1ABe9HE75bs4/9rKqwP4WJWwPteOqlAOu93AL9bKoR4vS0qTqULHC9+saNcK7TdQ1XLL/7n3dD0Z6kxnJYjb0l77+toOVN5aEzkEBM8H1OtXsqDBh/nYM/vIw9FnLoSjRIhzco9Tbt3ytv0LyDzmS++mOcBSOlSms84Be+ElS6RXxnpPt5G46w+Yrzga8vrlG5YWtnFnAVi9xxfT0TbODrNMYqCacB32pTay5prHdtnZzhm0WwezXtClLIQ60qf7Quz8XGYyDZxre0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(3023799007)(11063799006)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0xZK0ptMmh1NzJlTGhwMFlEeHdVbDdoUGcyeVVsa3RmREdZMFArQUpuS3BR?=
 =?utf-8?B?UzVzV0VldmdjeE02SkxVRDhQWlBNU0cxeUhQdDdua0YxdVQyL1V4bjVPWVJo?=
 =?utf-8?B?ZW5YQ1FHbDltaC9ocGhHRHUrcGlKcTZaNVZsL3FvaXo5Zjh6WlliYTJHSVZG?=
 =?utf-8?B?RUFzUkNUNXFEOXRPTWJvMjducVVJTWdoY3VpdTN6SHhYTFI4M3RMTXVkeHFw?=
 =?utf-8?B?cWoxOU5nazg3Y0FIWE16bmVqQzRiTGh0V2xEaVVNQnFLcldkdjFrLy90a0hQ?=
 =?utf-8?B?aW5WeUdwdGZlOUtJTTNLMUlqQXdqaS91U0JmVUYrTGw1QTVsTGo3dEhPWllo?=
 =?utf-8?B?QzdwamUvY3pRQXVRTUErNndCVXN6bjVENEF2aGVVZ01DOU1OZGVSOXY4bW9k?=
 =?utf-8?B?M1pTQ2E5ZXlJUGdCeDJsNTdmZ0dYVy9vNG5zS3JvWDdoNUF2MzAxYVFENEw5?=
 =?utf-8?B?bG1pYWhYVzVDTUhBZG0wejM2MmsrWk1rZ2lCdHU0QWQ2TDdvT0hLRCtGeHZl?=
 =?utf-8?B?djlOKzgzcExGNFBJYUxaR1B1VnFSWWQwMGdTTUY0dlU1SVJ5Skt3K3JnVkhI?=
 =?utf-8?B?MjdYMzJxbHlHR3NxZ0pGOVVtTWd3MlpTN1k5NWhXK2NjYllQcW9zeS9hTHZL?=
 =?utf-8?B?ZVVMam9pdFRWZC9EOHJKY044eW0vUG56MGF0VHBkMlJpUVBiczZvU21XcitU?=
 =?utf-8?B?dlpZclB5QloxK1lnR3VqbEowRGxjeFZ1dlB0OU0yWW83UnlNWTkzdUFkUEt0?=
 =?utf-8?B?RzFvN29wTDEyVE02TVE5dXdHWkFYSG9GUkNTN1RtY1NndkpRYW1hdGM0S1NH?=
 =?utf-8?B?bWx4eSt2UkFGZFg1TXhLQ0wrVzh3QlVLb1lxMnNkMktkN0xQbm1oVnRlZ0RC?=
 =?utf-8?B?bWtVdHBIUUFOQ3ZZWVVlUDNteFc1amxFUHgrbjRweHcxSWxpcHFWMUVQR3Bs?=
 =?utf-8?B?eDcyeUt1dkRTa1pBdkVqcWN3U2p4ZFBTMDdJYTZ0Z01YNUNlckhTM08raTdM?=
 =?utf-8?B?SS9DbzRzSytrRTlmQU5DRjcvOWxMZHA5S2pndGY4MDkrUEVUMmhFYzNtVUh4?=
 =?utf-8?B?UnloMkVzRGRiQk5yMmJGazFVQlNCTUoyVVNSTWdhMDlPMnEzZDBCOWUzVlJy?=
 =?utf-8?B?Y2VhS0ZVVzV1WjFXblhna3l2QXV2U2ZLdEliSjVWQWhoN2M2dDVmTE5XcUtP?=
 =?utf-8?B?T2J6QzJqeXc1RnQ0SWFTRmVMMEpyWEhhalNWZEFMcmZiMjdZS1hQcnM2RmU2?=
 =?utf-8?B?RTRDNTlHZ01Ma0lLQlNUaEE3Qlg4LzJXWGxHK2d3S3lyVURqdE9qYzVoQVl3?=
 =?utf-8?B?ei82d1VRTHBtOTJLTFQrOXIzdk9yVGQwZ0Q1c1BGZ3BHZWNoRis5ajkxZ2JQ?=
 =?utf-8?B?aUNPM1ZNUG45bTdHY04xQlpjYUc4QTJqUWFsQVdpU2lHNUFaZE96eHlJQUpt?=
 =?utf-8?B?dG5USVBCZjFwVnBYWmcyUWxjdEE5NHVKR3pMa05ydUQvdmdPK0lCa0hIQVBs?=
 =?utf-8?B?cTlrV29CMzc3M2oza0ZvODZZaldpREl0S0huVFRBU3NhRml4Y1VwQVZuWXdU?=
 =?utf-8?B?N2N0NzRQaE1HcUhlaGFkanR2SVVtOEE2L1hHTy9EdWVRN0tZaXlTbFBRWGN6?=
 =?utf-8?B?RUdkSTBqRmRGYkpVak9MSkdFTFVKNGZRNGREbGhwR2sxLzVvYy9iL1B2SW5r?=
 =?utf-8?B?OWRoeHVjd1ZaaVlKczVUZzR4aUUwaFRhY2ZwRzc5cXhiZmNXQTFZNDNoc2lQ?=
 =?utf-8?B?TFl2U09LVXF6UmhRc1lNSTc1aS9YYVpHZVlXLzVKbUpGdGRjR3JQcjROR2VU?=
 =?utf-8?B?VUVTRHQ1L0I2MVJYdHZxWFJQQVNadCtJYTdtK1NtSms0VXh1MEo2V05hSkxH?=
 =?utf-8?B?a3Y0OVlJenJZeUwrK1lXa2dKcDVRTFBXWlNQQjVjMU9wbTFFejZqQXBnT0J0?=
 =?utf-8?B?Q2djYUZaeDI3VzlVUDB6NHU1MHd5YVU4RmpjWnFkRFlrcmNUMG1DZGdrSGhl?=
 =?utf-8?B?OWlNcmN0V25tTXI5cFpveEk5bHJvNXM2S2NXLzVXb0gzcU5ncWYrRVpsWnJO?=
 =?utf-8?B?amhDd2dNQmNWWlJURHJDU2R3YTZ5QzF5RU1xTmttbGVqOUErazJHYW1qdWFq?=
 =?utf-8?B?VFM5d25Wa0VMaytMUFdBUEJSV0kwYlZ3cXNndTNvYjlOUnM3YnlkbWd4VnAz?=
 =?utf-8?B?aEZkVVVkN1d2ME50Y014T01SdDNhd2ovNGlhc3FFNEdUVGl3b2xPajRBejIz?=
 =?utf-8?B?eXlDZUxicGJUR2Y0N3Iwenh3ZGhtdzNKQlg4UllQYnNaZHRxYlNSSk9BRWVK?=
 =?utf-8?B?OTZWVU9QN3J6Tzd5a1k5QUloTFpLcktTYXRXK3I2T1BORWQ2KytiUT09?=
X-Exchange-RoutingPolicyChecked: TBS+Zi3urUxlzPUS9pcNjnUZHyDWZp0bagXUp3sw+20+YgH7QtAyEp17npsfAxXGbOpDEiF3I+UBs03PzYKhv9jjdQThPZjHWAoqW4kp5N7OeDaHwFRdJpKOiHKiZ+9G0x5j/9ZRvgEpHFXrNqpbShA+9RZxRWhRgLEPlCgsSoCy+cfXH2yloRodg1vgFBsF1xXtxqkxfC/iFM1YeXz+29rjTa7Uf6Xx+75d19iNfYCjDYPBW8URY3WHathvNUrWKZ9lOCaK4kTQr2JEWhfcHJLzWRu7w5HQ0FDzwm+8U08yEYjXnNZBa0ULJv4tTMmzf0OBC0Phc1hphXXrpoNJOw==
X-MS-Exchange-CrossTenant-Network-Message-Id: bddf6c0d-130f-4db6-7281-08df4f674bdc
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 04:55:18.3949 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xshWnKdgbJSQtyMMqq+dp4aGlo8JWrXUsnZKaulPce34VFXhEKfUvcKTAzTzEqt8xZ/BCnSbgrX4qnGFSSQpuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7404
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


On 01-12-2026 00:20, Karthik Poosa wrote:
> Preserve active manual and full-speed fan tables across system suspend,
> runtime D3cold, and FLR.
>
> On resume, restore the cached table without waiting for the late-bound
> fan-control firmware, which reloads asynchronously. Waiting for it from
> the resume path can deadlock against the resume of the MEI device that
> loads it. If restoration fails, fall back to stock fan control.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>
> v2: Use xe_pcode_read() instead of xe_pcode_read_timeout().
>
> v3:
>   - Use u32 for the point index. (Soham)
>   - Say "user table point" in suspend warnings. (Soham)
>   - Sort the xe_hwmon.h include. (Soham)
>   - Call the system PM hooks from xe_device_suspend() and
>     xe_device_resume() after the upstream refactor, so FLR also
>     restores the table.
>   - Check d3cold.allowed only for runtime PM; system suspend always
>     loses the table.
>   - Pass hwmon to IS_FAN_ENABLED().
>
> v4:
>   - Avoid fan-table reads during suspend.
>   - Fall back to the stock fan table on user-table restore failure.
>
> v5:
>   - Do not flush the late-binding work from xe_late_bind_pm_resume();
>     it can deadlock against the MEI device resume. (sashiko)
>   - Drop the duplicate stock fallback in xe_hwmon_resume(). (sashiko)
>
>   drivers/gpu/drm/xe/xe_device.c |   3 +
>   drivers/gpu/drm/xe/xe_hwmon.c  | 101 +++++++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_hwmon.h  |   4 ++
>   drivers/gpu/drm/xe/xe_pm.c     |  11 +++-
>   4 files changed, 116 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index fccb0eff54ee..066949bee1ac 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1428,6 +1428,8 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
>   
>   	xe_late_bind_pm_suspend(&xe->late_bind);
>   
> +	xe_hwmon_suspend(xe, false);
> +
>   	for_each_gt(gt, xe, id)
>   		xe_gt_suspend_prepare(gt);
>   
> @@ -1558,6 +1560,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
>   	xe_pxp_pm_resume(xe->pxp);
>   
>   	xe_late_bind_pm_resume(&xe->late_bind);
> +	xe_hwmon_resume(xe, false);
>   
>   	return 0;
>   }
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 857c9d293f09..ea342f12a756 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -217,6 +217,8 @@ struct xe_hwmon_fan_info {
>   	u32 max_rps;
>   	/** @pwm_enable_mode: current xe_fan_pwm_enable_mode */
>   	u8 pwm_enable_mode;
> +	/** @restore_user_table: restore user fan table on next resume */
> +	bool restore_user_table;
>   };
>   
>   /**
> @@ -2920,4 +2922,103 @@ void xe_hwmon_unregister(struct xe_device *xe)
>   	hwmon_device_unregister(xe->hwmon->hwmon_dev);
>   	xe->hwmon = NULL;
>   }
> +
> +/**
> + * xe_hwmon_suspend - Save hwmon state before suspend
> + * @xe: xe device instance
> + * @runtime: true for runtime suspend, false for system suspend or FLR prepare
> + *
> + * Save any hwmon runtime state that must survive PM suspend transitions.
> + */
> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
> +{
> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
> +	int fan;
> +
> +	if (!hwmon || !xe->info.has_fan_control)
> +		return;
> +
> +	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
> +	if (runtime && !xe->d3cold.allowed) {
> +		xe_dbg(xe, "d3cold not allowed, skipping fan user-table snapshot\n");
> +		return;
> +	}
> +
> +	mutex_lock(&hwmon->hwmon_lock);
Perhaps use guard(mutex)(&hwmon->hwmon_lock) here instead of explicit 
lock/unlock.
> +
> +	for (fan = 0; fan < FAN_MAX; fan++) {
> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +		u32 point_count = fi->fan_table[USER_FAN_TABLE].point_count;
> +
> +		if (!IS_FAN_ENABLED(hwmon, fan))
> +			continue;
> +
> +		fi->restore_user_table = false;
> +		if (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
> +		    fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED)
> +			continue;
> +
> +		if (point_count < MIN_FAN_CONTROL_POINTS ||
> +		    point_count > MAX_FAN_CONTROL_POINTS)
> +			continue;
> +		fi->restore_user_table = true;
> +		xe_dbg(hwmon->xe,
> +		       "fan %d cached user table marked for restore, point_count=%u\n", fan,
> +		       point_count);
> +	}
> +
> +	mutex_unlock(&hwmon->hwmon_lock);
> +}
> +
> +/**
> + * xe_hwmon_resume - Restore hwmon state after resume
> + * @xe: xe device instance
> + * @runtime: true for runtime resume, false for system resume or FLR done
> + *
> + * Restore any hwmon runtime state that was saved across suspend.
> + */
> +void xe_hwmon_resume(struct xe_device *xe, bool runtime)
> +{
> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
> +	int fan;
> +
> +	if (!hwmon || !xe->info.has_fan_control)
> +		return;
> +
> +	if (runtime && !xe->d3cold.allowed) {
> +		xe_dbg(xe, "d3cold not allowed, skipping fan user-table restore\n");
> +		return;
> +	}
> +
> +	mutex_lock(&hwmon->hwmon_lock);
> +
> +	for (fan = 0; fan < FAN_MAX; fan++) {
> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +		int ret;
> +
> +		if (!IS_FAN_ENABLED(hwmon, fan))
> +			continue;
> +
> +		if (!fi->restore_user_table) {
> +			xe_dbg(xe, "fan %d user table restore not required\n", fan);
> +			continue;
> +		}
> +
> +		/* Re-program cached user-table settings for fans active before suspend. */
> +		ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
> +						       fi->pwm_enable_mode == XE_FAN_PWM_FULL_SPEED,
> +						       USER_FAN_TABLE);
> +		fi->restore_user_table = false;
> +		if (ret) {
> +			xe_warn(xe, "failed to restore fan %d user table after resume, ret=%d\n",
> +				fan, ret);
> +			continue;
> +		}
> +
> +		xe_dbg(xe, "fan %d user table restored\n", fan);
> +	}
> +
> +	mutex_unlock(&hwmon->hwmon_lock);
> +}
> +
>   MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
> index e67e0134f02a..50874b6b6527 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.h
> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
> @@ -13,9 +13,13 @@ struct xe_device;
>   #if IS_REACHABLE(CONFIG_HWMON)
>   int xe_hwmon_register(struct xe_device *xe);
>   void xe_hwmon_unregister(struct xe_device *xe);
> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
> +void xe_hwmon_resume(struct xe_device *xe, bool runtime);
>   #else
>   static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
> +static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
> +static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
>   #endif
>   
>   #endif /* _XE_HWMON_H_ */
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index f73f68bd449b..4d4b398cbeda 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -20,6 +20,7 @@
>   #include "xe_ggtt.h"
>   #include "xe_gt.h"
>   #include "xe_gt_idle.h"
> +#include "xe_hwmon.h"
>   #include "xe_i2c.h"
>   #include "xe_irq.h"
>   #include "xe_late_bind_fw.h"
> @@ -567,6 +568,8 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
>   	if (err)
>   		goto out;
>   
> +	xe_hwmon_suspend(xe, true);
> +
>   	/*
>   	 * Applying lock for entire list op as xe_ttm_bo_destroy and xe_bo_move_notify
>   	 * also checks and deletes bo entry from user fault list.
> @@ -683,12 +686,14 @@ int xe_pm_runtime_resume(struct xe_device *xe)
>   
>   	xe_pxp_pm_resume(xe->pxp);
>   
> -	if (IS_VF_CCS_READY(xe))
> -		xe_sriov_vf_ccs_register_context(xe);
> -
>   	if (xe->d3cold.allowed)
>   		xe_late_bind_pm_resume(&xe->late_bind);
>   
> +	xe_hwmon_resume(xe, true);

Could fan-control late binding override the user provided fan tables? If 
so, we should disable late binding once the user tables are active.

Thanks,
Badal

> +
> +	if (IS_VF_CCS_READY(xe))
> +		xe_sriov_vf_ccs_register_context(xe);
> +
>   out:
>   	xe_rpm_lockmap_release(xe);
>   	xe_pm_write_callback_task(xe, NULL);
