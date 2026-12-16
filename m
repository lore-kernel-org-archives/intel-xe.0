Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A38606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 09:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dov4weK1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C860211264E;
	Wed, 16 Dec 2026 09:36:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17FEC11261D;
 Wed, 16 Dec 2026 09:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797413758; x=1828949758;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=7R6pE9kjuGiyrDMryl6b6rEJFzFRkoS/Et1scn6Mvfs=;
 b=Dov4weK1yQjDIgidlNp51JGezxxV2PjZGBE3PjVT268fsKt6RT6hq7nb
 cudMdXoDgcQHwZoTVU7Z1D1Cj0E+WLRU+xbooYroYsWlbgtEs/47Y/Ime
 +VVUJ4DFKS1jevV9knaJlum3pruMt110P1i7z3hjLnfU0JJwGKFzpbia1
 FkWeL2uUEJCphiQWzUSfsQ5If31Nu7TjWb/kbtVjaWA3E8EZzU6I4ddsV
 AyaTsXgUBHjpRVALwJ84vwQi3PxUNOnjXsmGbKke32ZQIxyubpTxjmjM/
 HGM8tc80hIcpBuArVnRyhrcIkvAN9B+IieKtSsIbzPL18Z7Oms4dWiRb5 A==;
X-CSE-ConnectionGUID: ONRp+gN7Rhi00ZfqY27YUQ==
X-CSE-MsgGUID: 4UCVmcvmTDyz4Sl7dSPYMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1256120"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="1256120"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:35:58 -0800
X-CSE-ConnectionGUID: 4RwkLuxzQjO0dvJNhg+s2g==
X-CSE-MsgGUID: RVi58CuVTIK32xa187Jm2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17197404"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:35:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:35:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 01:35:57 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:35:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bGFpd3m21gizLYuHUaGxfanZjJKjsUoakdc/+ElRBvMlzqJ1IvlSTUV5P8oSdH0GC75o7cdRPCya1mjqM9g0B1YiCoG3AeBc1ku2gwTtBMRmqi9uNhBIYumAWkMKQ2qYv4NkQs5N/U2TAFUEot5GyerHO4pYxy2jywz5YGdzvEBQERWjqn1qLRMV4E/P83FYUGiv5WYN+jHn5NwWvHxJeME1w+JLEUQGKNg0ObkpdA2YsxE9Yo/NVk+Zw3FifSzRb5NjpHIQivaV/CPLUJVbzRudG6djQaA3vWXRWa9cY5L5MXXw9cMmXUSvIKFenhqAmz2oELH+lE8M9P1pZ1AqUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+nHN3uxxDlhCVOCaI48H/gPh4Oi0xw0+EA1dgM0Q6Ks=;
 b=DfCNVsNQQ2EF0UD65JIQsJ49eb7zFKsq4PXvJ9e21BPccNmCDk2rYMbEsnjIGINAP68DJRwA6m1gLsmB95JGANWp+iDtPwxGD7xhgEB59ZVXBd9ldGOZwhpK2A8zmS3T+gitZUN0oMIGBYZ6QTQGnFsipoESreiP5unVzfm9fj+ahwaY7Aq8Y4Ff5FhHSego08KpJNYUbb5EYk2YmImxGm52a/Pr2o43SYF4FNxIVoCrNDcqz0LwcmKbgPn6xMklXflmn0LcWw275Tuj7iQM8gJwlYTZE7V+8uTdRur5n9aehOX6QTGtR4b8tNyE1XumzeS6DlkMbCs+KID3Tw4uDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by LV3PR11MB8768.namprd11.prod.outlook.com
 (2603:10b6:408:211::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 09:35:46 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 09:35:46 +0000
Message-ID: <cbbdddde-6f5f-4e49-b7a4-ae5f52d7aeee@intel.com>
Date: Wed, 16 Dec 2026 15:05:38 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/16] drm/i915/dp: Add the MSA placement Data M/N WA
 computation
To: Jani Nikula <jani.nikula@linux.intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-2-chaitanya.kumar.borah@intel.com>
 <450beb5f2a0dca28dac3e709166de7a1048aebd3@intel.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <450beb5f2a0dca28dac3e709166de7a1048aebd3@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0317.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::8) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|LV3PR11MB8768:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ad766d9-010b-489a-5b42-08df5b57f642
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|260925021911599003|56012099006|260925021311599003|260925022911599003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261026121527099003|6133799003|261009221227099003|261026140227099003|261009223027099003|5023799004|4143699003|11063799006|261021121427099003|3023799007;
X-Microsoft-Antispam-Message-Info: ytvC2DApFgLhal4nKjrAzR5YPBhwgjZ/oKUDk+5KleJuybpMLnsBS7U/ZUU9X1wNd/997s0kmRaoVRUztIl9gmpn+LkhMeuLBFsBMYB4Rp5S66Xm/2ZC2tGF3cOGJSZzx+HMDFKyCX164Em3KtXo05ATtEpHUoPgCWAUk19EK/dh+NPXfy1sKDfw0DnmhT2nsqRrnO+rHJu4/bKDVPj91e0VbCVlrytQHxBUb/EJm9+IkNvCdq/Imhg8DUsyiZKjyk204j+q3DZCFE2snMAi94aj66C4oKC2XSIfq8FAf2B8fwbbKzAhlG0flBnifk/n1FOhxulb58zmTTok2ml80qtlN71JkIY1cJcgXeQ5TLpLSJlveK6LdTxooq06sYxuwkmJISiLcxu0gBlbPynHULEdKpXp42Pgvg5v/fH6Q/35SCmiGVM0LB1jliQSlIfoStQaCJOrFTSw1DPFiOSmyDT7B0ic1bFPA1BpzniXaDBhGUlhdA54G0AXZnKHPIn2tTPtKkfEDO2op8xG8rTC3FbJeDs73KaRURFTUR1W09X+LBWjAj65rg6LVW/YPb4C7D6aWvvxfmvUoBsC5S7iWgCXRDV47yLApwCM7wYiVm+U5VuyqUaJ0cyaH1ILyuV4F8mKptex8w4Xxmh1SUy+rl5UlZFYJOTvPBrY+DJLB8o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(260925021911599003)(56012099006)(260925021311599003)(260925022911599003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026121527099003)(6133799003)(261009221227099003)(261026140227099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(261021121427099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VlZNdVY1WXp2aFZ1SW1IQ0FRVUFTNFhUL2tLSFA2L25weGwrTjJ1VUFLc1NC?=
 =?utf-8?B?dG9uVVFhZTZsZmJCWVlQemxOK09pK2M0RTgxdVZLRXE4TWRKWDV3Ymx4b0Fn?=
 =?utf-8?B?MGtiVHhyMFBrVUcyZlpZMU0rL1ZFV29vM3N5RmNwS002Qy9YTVdSczVhOEJQ?=
 =?utf-8?B?UFhac05FbmxzRjRqVVZ4ZHhCQitxNXV6U1JPck92RXVsdFM4ZTRGWDAvT2tr?=
 =?utf-8?B?a1NXQlo0TFhlNmVjVVI0bktvanptb3Y0R0dZQTBhVjRWQ1FmcG15b29jMHo3?=
 =?utf-8?B?cXF0ZVByTzU0WHkxZUtiQmVuc1VCVjhIV1poN0xHU2doY0hGWkppbUtWYUF4?=
 =?utf-8?B?b2p0VG94ODNVSkswaFhwbGlBcmpvUWYyTDdIQ3g1NXlIaHdvU2FNQTRLMW5F?=
 =?utf-8?B?RTdzR0hXVlR4eHZseEp3Vjl0c29pWlYzcmRhekJSczhnVjNDRW9ybExWdXF5?=
 =?utf-8?B?MmlhTGtXbDRhNkh1Rlh2eGdJbzdqeUd0cTRjb3JHTDF2aExvME5zQlVObzlY?=
 =?utf-8?B?amVUWHhMaWtOOE9KNUY0R1pRRHVCa0FmOTZyL01YbEsxb05ETzd0OEtCR0c2?=
 =?utf-8?B?RkwxR3JtRnNrSE9XL29HdVE0eWpibndDM0gyd2V0NHZTSTdhaGdoTUZwc25n?=
 =?utf-8?B?T29RclBMdFU2YkpTSHZPcGR2eGc1TWwwc1lQWjVJT2Nid2RweldBVDJ6U0k0?=
 =?utf-8?B?MlV2QXZjdFdrK2JocmNMQmlIWWFSYUhwaC9kRmpKWlNqRzMrYXA1ZmhFU2Vh?=
 =?utf-8?B?a2ZaM3NlM1ZUVDNoTjBQRjYrcGFwN3lXK3Radm0yMEcybnhlRE1GeVBZaFI4?=
 =?utf-8?B?Q3RxOVowK3Q2RUc5Ymd5WURPYXY1VW9ydkVHdmUwaVFRSTBNQ1ZpZTBIOThD?=
 =?utf-8?B?L0t0MzF0NFMvY202bFBXTnpObW9hOTcyd29NVWhadi9qVUpqRzVTckJIOWY4?=
 =?utf-8?B?ZFpMZENiWkpFKytMQWZFWi9KWndOWmhHVFNuN2xXYVJsNDFDLzBVZXF6SXdo?=
 =?utf-8?B?amNnN084SE9IdlVGTWFUdjhDeWhNbDc1NURndDkvdGVLcjNOWnVmZFFiOFVX?=
 =?utf-8?B?cHk0V3FzNVY1S3l1OHNyUDZxQnlvK01qb25VT2drYkNSZEROYk4wSzhacS9U?=
 =?utf-8?B?elJOS2hkeXEwckZmYy9HekxMbGwxV2tyVHJEUjFlYTFBOXJ0WmxWY1lBa0RF?=
 =?utf-8?B?Yk9PTVYzTXJMNWxVR0Z3MmlQajZHc1RaUGRQYzVuQStXUUxCUzltWXhUL3NC?=
 =?utf-8?B?UHR1Y3RJUWNXcDEwZ0dPaXExaDBQc3ZQTzg5b1NNb3JSYmxmVXBIYWJLNXhI?=
 =?utf-8?B?SU5ja0JETmhUSno5UFdiMjVUMnorUHF5eDVVQ1lQZlNVU0t6WkpHeGRkeUZD?=
 =?utf-8?B?SGVSNTlBdVRhdi9Oc0x2K2NKTjBoN1kwWTY4QzhhQ3lRdHBKdEM1aHI3RnVL?=
 =?utf-8?B?QVl5dFo0NW5jQ3NubHBLVVpLSDJYdzY1R1FzY0hXOXVXcUFGdkw1WHNLcFZP?=
 =?utf-8?B?bjg4ZG5Pb1puR0Z1L1VmaCtrS3dLa2V5T0lrWUhGUUJEa3F3emRTeTV3MTJ1?=
 =?utf-8?B?aUFlSHNlQXcveEJOMUdQWUVHYlZWT1RFQ3RLNCs3allXTjJxd0trQ1lwK1hs?=
 =?utf-8?B?enNObTg4WUVIWVJZYTZYU3llSVZCUS9paUZweHgrNmZQNnVuZFBSZGhaVzdR?=
 =?utf-8?B?YWovTUF0b090R1ZSR3kybGNoQys5WlozOFNiOU9UUHFTZTFZSFpQVTNNOEMr?=
 =?utf-8?B?Zkx5Vjd0ZzRSSGRBbmNlMDRkM0o1R243eEZSaE1iaDFYeDhtYlBTamdJZkQw?=
 =?utf-8?B?T3Z3MEx0NWZqNEJzb2p2MTFucVN4WUxxQkFXM0pFS25iVXU3NVpKS2VQWWht?=
 =?utf-8?B?Z3lXdTN0cEl1Rm5BVEUyM2c5OEw0OHQ5d093dmhmUEdJR253RDFPbXNjMVRo?=
 =?utf-8?B?b0wyTHkzaDNMckpYOXpUVmFWR3J2Mm84V1lZZ3EwMHkzZFJ6SjNBa2xTQTlI?=
 =?utf-8?B?M1VqRnQvYmEzZ1llY0tQYVM1Q2xiZEptMXlOSFpmN2JwdjM1ejlmMVlWbEdk?=
 =?utf-8?B?NXEyYkhGclhCck1Hd0hGY252Yzg3Zm1GY1BQcHE2djh5cGlIaEQ3VlFWYXdY?=
 =?utf-8?B?Wk9tUXpQYW1TREM1ZDZ3OWxLNlFRaWZZeUhjN1FpWWJFa0srRU0reTJxVUdS?=
 =?utf-8?B?K0JSMWRabTArdWNvemZGNUFUQ1BlTkVSajBwY1JkSVY2OEZNdllKUkp3OWJM?=
 =?utf-8?B?WjcvTTZRb0VEbHRpajQrckNuVUZIOWxrQkxoUEJEK09RMmxOekhuWU1ORzU4?=
 =?utf-8?B?QWtNaU9VejllMktXZUsrbkx4UDAxMEpOUEZsanA5R2FVRlBzdytuV3lYSFQv?=
 =?utf-8?Q?BKVbaoQlTKGZb86o=3D?=
X-Exchange-RoutingPolicyChecked: TXC8vSbZg7STcArkL5bWTCnd/MJuUIDewQJqUX/+s2T2f4vRfuMj3I/jfk0sflL/BbQNrI4PRc8mSkRM4+MxhNC40SNOkJ8Mq9I28MGcUhlz/GvASAGJ2LumxqGADJAj0amZO9SzLRFQCUmIasW2ZQpMivG/gewIPgDyfcRTVYlLrWQKXAyM7xbEn/TNNUyaSE9dZrIy3NH4CywPeFYGiEe9cg0Y9V7YFHTISO36ZUXP8D+cCzTTJWtl5l8Y4/2PWIqdtyE+9YrVN0RbQjSgPLogjztqnqc9TZpJKpdxf4q8kohltC7ydbaX5QHxx3HhdSDqJZP7uAyKV6TCpGuGAw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ad766d9-010b-489a-5b42-08df5b57f642
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:35:46.4907 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rOK3ll6aIjpRyO2Mi6xkHLPRPshHysooR1/+3pZ+YfIDjPhYvnH0WGUqwy6d5+5DguOoU84XZzcoGRCIWiJ7jWP2zwHsP6Q0mFwkAPqixCU=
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/2026 10:47 PM, Jani Nikula wrote:
> On Mon, 14 Dec 2026, Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com> wrote:
>> Some legacy TCONs can't handle an Audio SDP followed immediately by the
>> MSA. With the pixel based timing generator the active data, paced by the
>> Data M/N, ends before the end of line of the timing generator, paced by
>> the Link M/N. This leaves a window in which an SDP can be inserted right
>> before the MSA.
>>
>> Bspec describes a workaround adjusting the Data M/N so that either there
>> is no such window, or there is a gap between the Audio SDP and the MSA:
>>
>> - Find the end of line of the timing and data DDAs in the last TU.
>> - Shift the data end of line right, towards the timing end of line or
>>    into the next TU, by lowering the Data M.
>> - If H. Blank can't support basic audio after that, shift the data end
>>    of line left instead, by raising the Data M. This requires the Data M/N
>>    ratio not to exceed 1.0, and the Audio Hblank Early programming to be
>>    adjusted, which needs an H. Active larger than 512 pixels.
>>
>> Add a helper computing the adjusted Data M/N for a given link
>> configuration, based on the bits transmitted per active line, and
>> tracking in the link M/N state whether the end of line was shifted left.
>> Unlike intel_link_compute_m_n(), which rounds the Data M down, round it
>> up in all cases, following the Bspec CEILING in the fixed N math and its
>> recommendation to round M up. The helper will be used by follow-up
>> changes.
>>
>> Bspec: 68922
>> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>> ---
>>   .../drm/i915/display/intel_crtc_state_dump.c  |   5 +-
>>   .../drm/i915/display/intel_display_types.h    |   5 +
>>   drivers/gpu/drm/i915/display/intel_dp.c       | 444 ++++++++++++++++++
> 
> intel_dp.c is already too big at nearly 8k lines. We've been consciously
> splitting out a lot of functionality out of there, and the direction is
> to reduce the size.
> 
> It's not great to add hundreds of lines for a workaround that's not
> really at all about the intel_dp.c core functionality, but rather some
> fringe case.
> 

Sorry, I did not realize it has become such a monstrosity.

I would not call it fringe, though, because the blast radius of this is 
quite significant. But I digress.

Do you think it deserves its own file, or should we go more in the 
direction of separating all the M/N calculations into a separate file 
(an idea I borrowed from Ankit)?

Regards

Chaitanya

> Maybe these should be elsewhere?
> 
> BR,
> Jani.
> 
> 
>>   drivers/gpu/drm/i915/display/intel_dp.h       |   4 +
>>   4 files changed, 456 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
>> index 57e64dda79c1..708b07075bcb 100644
>> --- a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
>> +++ b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
>> @@ -37,11 +37,12 @@ intel_dump_m_n_config(struct drm_printer *p,
>>   		      const struct intel_link_m_n *m_n)
>>   {
>>   	drm_printf(p,
>> -		   "%s: lanes: %i; data_m: %u, data_n: %u, link_m: %u, link_n: %u, tu: %u, bypass_m_n_ratio_limit: %s\n",
>> +		   "%s: lanes: %i; data_m: %u, data_n: %u, link_m: %u, link_n: %u, tu: %u, bypass_m_n_ratio_limit: %s, msa_wa_shift_left: %s\n",
>>   		   id, lane_count,
>>   		   m_n->data_m, m_n->data_n,
>>   		   m_n->link_m, m_n->link_n, m_n->tu,
>> -		   str_yes_no(m_n->bypass_m_n_ratio_limit));
>> +		   str_yes_no(m_n->bypass_m_n_ratio_limit),
>> +		   str_yes_no(m_n->msa_wa_shift_left));
>>   }
>>   
>>   static void
>> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
>> index 514ca067e139..d1d775314d6d 100644
>> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
>> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
>> @@ -977,6 +977,11 @@ struct intel_link_m_n {
>>   	u32 link_n;
>>   	/* Wa_14021768792 for linkm/n ratio > 10 */
>>   	bool bypass_m_n_ratio_limit;
>> +	/*
>> +	 * Wa_14027342164: Data end of line shifted left, requiring the
>> +	 * Audio Hblank Early adjustment. Computed only, not read out.
>> +	 */
>> +	bool msa_wa_shift_left;
>>   };
>>   
>>   struct intel_csc_matrix {
>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
>> index bc7d86d83cc9..e9ce38152455 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dp.c
>> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
>> @@ -30,6 +30,7 @@
>>   #include <linux/iopoll.h>
>>   #include <linux/log2.h>
>>   #include <linux/math.h>
>> +#include <linux/math64.h>
>>   #include <linux/notifier.h>
>>   #include <linux/seq_buf.h>
>>   #include <linux/slab.h>
>> @@ -1385,6 +1386,449 @@ void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
>>   		    m_n_ratio, max_m_n_ratio);
>>   }
>>   
>> +/*
>> + * Wa_14027342164: MSA placement Data M/N workaround
>> + *
>> + * Some legacy TCONs can't handle an Audio SDP followed immediately by the
>> + * MSA. With the pixel based timing generator the active data (Data M/N)
>> + * ends before the end of line of the timing generator (Link M/N), leaving
>> + * a window in which an SDP can be inserted right before the MSA. Adjust the
>> + * Data M/N so that there is either no such window, or there is a gap between
>> + * the Audio SDP and the MSA. See Bspec 68922 "Calculating Data M and Data N
>> + * to Avoid Back-to-Back SDP followed by MSA in SST". The first line of each
>> + * formula chain below is the Bspec's, the following lines are rearrangements.
>> + *
>> + * Notation:
>> + *   L     = 8 * lanes, the bits carried per link symbol clock on all lanes
>> + *           (bits_per_clk)
>> + *   M, N  = the Data M/N, N being MSA_WA_DATA_N
>> + *   Alloc = 64 * M / N, the number of data slots in each TU
>> + *   shift = the symbol clocks the data end of line is moved by
>> + *   _xN   = scaled by N, _q16 = scaled by 2^16, to stay in integer math
>> + *   guard band = 2 symbol clocks, added to the shift right, to Total_Clks_Reqd
>> + *           before the shift left (on top of the 2 it already includes for the gap
>> + *           after the Audio SDP), and to the shift left case 2
>> + *
>> + * Where the line ends
>> + *
>> + * A TU is 64 link symbol clocks. The first Alloc of them, the data region,
>> + * carry data and the rest, the idle part, don't. A line's bits fill whole TUs
>> + * and a last, partly filled one. In the last TU, T_DDA_eol is where the timing
>> + * generator ends the line, where the MSA goes out, and D_DDA_eol is where the
>> + * data ends, always before T_DDA_eol:
>> + *
>> + *   |dddddddddddddddddddddddddd........|    d: data slot, .: idle slot
>> + *            D       T
>> + *
>> + *   Total_TUs = active_bits / (Alloc * L)
>> + *             = active_bits * N / (64 * L * M)          substitute Alloc, multiply by N / N
>> + *             = tu_alloc_num_xN / tu_alloc_den_xN       tu_alloc_num_xN = active_bits * N,
>> + *                                                       tu_alloc_den_xN = 64 * L * M
>> + *
>> + *   tu_alloc_num_xN = full_tus * tu_alloc_den_xN + rem_xN
>> + *                                                       integer division: the whole TUs and the
>> + *                                                       line's bits in the last TU
>> + *   Total_TUs = full_tus + rem_xN / tu_alloc_den_xN     divide by tu_alloc_den_xN
>> + *
>> + *   Last_Partial_TU = Total_TUs - FLOOR(Total_TUs)
>> + *                   = rem_xN / tu_alloc_den_xN          FLOOR(Total_TUs) = full_tus
>> + *
>> + * E.g. Total_TUs = 40.5: full_tus = 40, Last_Partial_TU = 0.5. If rem_xN is 0 the
>> + * last TU is full: Last_Partial_TU = 1, so rem_xN = tu_alloc_den_xN.
>> + *
>> + *   T_DDA_eol = Last_Partial_TU * 64
>> + *             = rem_xN / (L * M)                        substitute Last_Partial_TU,
>> + *                                                       tu_alloc_den_xN
>> + *   D_DDA_eol = T_DDA_eol * M / N
>> + *             = rem_xN / (L * N)                        substitute T_DDA_eol
>> + *   Alloc     = 64 * M / N
>> + *             = tu_alloc_den_xN / (L * N)               64 * M = tu_alloc_den_xN / L
>> + *
>> + * Shift right (WA_Delay_Right)
>> + *
>> + * Move the data end of line later, so that no SDP can precede the MSA. It has to
>> + * land on a data slot at or after T_DDA_eol, plus a guard band of 2 clocks.
>> + *
>> + * Case 1: T_DDA_eol < Alloc                             T_DDA_eol in the data region: move the
>> + *                                                       data end up to it
>> + *   rem_xN * N < tu_alloc_den_xN * M                    substitute, cross-multiply
>> + *     shift = T_DDA_eol - D_DDA_eol
>> + *           = rem_xN * (N - M) / (L * M * N)            substitute, common denominator
>> + *
>> + * Case 2: otherwise                                     T_DDA_eol in the idle part: move the data
>> + *                                                       end to the end of the data region
>> + *     shift = Alloc - D_DDA_eol
>> + *           = (tu_alloc_den_xN - rem_xN) / (L * N)      substitute
>> + *
>> + * The shift is rounded up, then shift += 2. In case 2 the guard band carries the
>> + * data end from the end of the data region into the next TU. The shift is applied
>> + * on the line's bits, new_bits = active_bits - shift * L (WA_Adjusted_BPP): a
>> + * smaller Data M spreads the same bits over a bit more link time, moving the data
>> + * end later.
>> + *
>> + * Audio check
>> + *
>> + * The shifted data end uses up H. Blank past T_DDA_eol. The new Data M, for the
>> + * shifted bits, gives the new end of line for the original active_bits, with
>> + * New_D_DDA_eol = new_rem_xN / (L * N) in the new last TU. Original_Clks_in_HBLNK
>> + * are the clocks in H. Blank.
>> + *
>> + * Total_Clks_Reqd, the clocks H. Blank has to hold, is for basic audio (48 kHz, up to 2
>> + * samples), the BS symbols and the FEC symbols (with FEC), plus a 2 clock gap after the
>> + * Audio SDP. Higher audio rates are not accounted for.
>> + *
>> + *   Total_Clks_Reqd = Basic_Audio + BS_Symbols + FEC + 2
>> + *
>> + * The lost clocks:
>> + *
>> + * Case 1: new_full_tus == full_tus                      the data end stayed in the last TU: the
>> + *                                                       clocks lost are its distance past
>> + *                                                       T_DDA_eol
>> + *     Clks_Lost_in_HBLNK = New_D_DDA_eol - T_DDA_eol
>> + *
>> + * Case 2: new_full_tus == full_tus + 1                  the data end moved to the next TU: the
>> + *                                                       clocks lost are the rest of the TU after
>> + *                                                       T_DDA_eol plus its distance into the next
>> + *                                                       TU
>> + *     Clks_Lost_in_HBLNK = (64 - T_DDA_eol) + New_D_DDA_eol
>> + *
>> + * Clks_Remaining_in_HBLNK > Total_Clks_Reqd             what is left of H. Blank exceeds the
>> + *                                                       audio's needs: the shift right is enough
>> + *   Original_Clks_in_HBLNK - Clks_Lost_in_HBLNK > Total_Clks_Reqd
>> + *                                                       substitute Clks_Remaining_in_HBLNK
>> + *   hblank_clks_q16 > lost_q16 + (clks_reqd << 16)      move Clks_Lost_in_HBLNK, in Q16
>> + *
>> + * Shift left (WA_Delay_Left)
>> + *
>> + * If the audio does not fit, move the data end of line earlier instead, and
>> + * adjust the Audio Hblank Early programming accordingly.
>> + * Total_Clks_Reqd is first increased by 2, to keep a gap between the SDP and the
>> + * MSA. No data can end in a TU's idle part and it carries no data, so it doesn't
>> + * count in the shift.
>> + *
>> + * Case 1: Total_Clks_Reqd < D_DDA_eol                   stays in the last TU: move the data end
>> + *                                                       left by the required clocks
>> + *   Total_Clks_Reqd * L * N < rem_xN                    substitute D_DDA_eol, multiply by L * N
>> + *     shift = Total_Clks_Reqd
>> + *
>> + * Case 2: Total_Clks_Reqd - D_DDA_eol < 64 - Alloc      reaches the previous idle part: move the
>> + *                                                       data end to the end of the previous data
>> + *                                                       region, plus the guard band
>> + *   Total_Clks_Reqd * L * N < rem_xN + 64 * (L * N - L * M)
>> + *                                                       substitute D_DDA_eol, Alloc,
>> + *                                                       tu_alloc_den_xN, multiply by L * N
>> + *     shift = D_DDA_eol + 2
>> + *           = rem_xN / (L * N) + 2                      substitute D_DDA_eol
>> + *
>> + * Case 3: otherwise                                     reaches the previous data region: move the
>> + *                                                       data end there
>> + *     shift = Total_Clks_Reqd - (64 - Alloc)
>> + *           = (Total_Clks_Reqd * N - 64 * N + 64 * M) / N
>> + *                                                       substitute Alloc, common denominator
>> + *
>> + * The shift is rounded up. It is applied on the line's bits, new_bits =
>> + * active_bits + shift * L, which gives a larger Data M, moving the data end
>> + * earlier.
>> + */
>> +#define MSA_WA_TU_SIZE		64ULL
>> +#define MSA_WA_DATA_N		0x800000ULL
>> +#define MSA_WA_FRAC_SHIFT	16
>> +/* Bspec Ovrhd_Symbol, the overhead symbols of a DSC line, in bits */
>> +#define MSA_WA_DSC_OVRHD_BITS	(4 * 8)
>> +
>> +/* Where the line ends for a Data M, see msa_wa_end_of_line() */
>> +struct intel_dp_msa_wa_eol {
>> +	u64 m;		/* the Data M */
>> +	u64 full_tus;	/* the number of whole TUs of the line */
>> +	u64 rem_xN;	/* the line's bits in the last TU, scaled by N */
>> +};
>> +
>> +/*
>> + * Data M for a fixed Data N (Bspec fixed N math, without the SSC term), rounded
>> + * up, also when recomputing it for the WA shifts.
>> + *
>> + * TODO: Account for the Bspec SSC efficiency. It is taken as 1 here, as in the
>> + * regular 8b/10b SST Data M/N computation, i.e. the link is assumed to be
>> + * spread-free.
>> + */
>> +static u64 msa_wa_data_m(u64 hactive, u64 pixel_clock, int link_rate,
>> +			 u64 lane_count, bool fec_enable, u64 active_bits)
>> +{
>> +	/* 8b/10b FEC overhead 2.4% */
>> +	u64 efficiency_x1000 = fec_enable ? 976 : 1000;
>> +
>> +	return mul_u64_u64_div_u64_roundup(pixel_clock * active_bits * 1000,
>> +					   MSA_WA_DATA_N,
>> +					   hactive * intel_dp_link_symbol_clock(link_rate) *
>> +					   lane_count * 8 * efficiency_x1000);
>> +}
>> +
>> +/*
>> + * Link symbol clocks required in H. Blank for basic audio, BS and FEC symbols,
>> + * plus a gap after the Audio SDP (the Bspec Total_Clks_Reqd).
>> + */
>> +static int msa_wa_hblank_clks_reqd(int htotal, int pixel_clock,
>> +				   int lane_count, bool fec_enable)
>> +{
>> +	int samples, packets, clks;
>> +
>> +	/* 48000 / (Vtotal * Refresh_Rate) = 48 * htotal / pixel_clock, pixel clock in kHz */
>> +	samples = DIV_ROUND_UP(48 * htotal, pixel_clock);
>> +	packets = DIV_ROUND_UP(samples + 1, 2);
>> +
>> +	clks = (packets * 20 + 16) / lane_count;	/* basic audio */
>> +	clks += 4 + 3 * (4 / lane_count);		/* BS symbols */
>> +	if (fec_enable)
>> +		clks += lane_count == 1 ? 13 : 7;	/* FEC symbols */
>> +
>> +	/* ensure there will be a gap after the Audio SDP */
>> +	return clks + 2;
>> +}
>> +
>> +/*
>> + * Bits transmitted per active line, the Bspec "Hactive * bpp_with_Hblank_Increment"
>> + * term for an 8b/10b SST stream: accounts for the H. Active padding without DSC
>> + * and for the chunk padding, EOC and overhead symbols with DSC.
>> + */
>> +static int intel_dp_msa_wa_active_bits(int hactive, int bpp_x16, int lane_count,
>> +				       int dsc_slice_count)
>> +{
>> +	int bits_per_clk = 8 * lane_count;
>> +	int padded_hactive = ALIGN(hactive, 4);
>> +	int symbol_cycles;
>> +
>> +	if (!dsc_slice_count)
>> +		return fxp_q4_to_int_roundup(padded_hactive * bpp_x16);
>> +
>> +	symbol_cycles = drm_dp_link_symbol_cycles(lane_count, hactive, dsc_slice_count,
>> +						  bpp_x16, 8, false);
>> +
>> +	return symbol_cycles * bits_per_clk + MSA_WA_DSC_OVRHD_BITS;
>> +}
>> +
>> +static u64 msa_wa_tu_alloc_bits_xN(u64 m, u64 bits_per_clk)
>> +{
>> +	return MSA_WA_TU_SIZE * bits_per_clk * m;
>> +}
>> +
>> +/*
>> + * Where the line ends for the given Data M: fills @eol with the Data M, the
>> + * number of whole TUs of the line and the line's bits in the last TU, scaled
>> + * by N.
>> + */
>> +static void msa_wa_end_of_line(struct intel_dp_msa_wa_eol *eol,
>> +			       u64 active_bits, u64 m, u64 bits_per_clk)
>> +{
>> +	u64 tu_alloc_den_xN = msa_wa_tu_alloc_bits_xN(m, bits_per_clk);
>> +	u64 rem_xN;
>> +
>> +	eol->m = m;
>> +	eol->full_tus = div64_u64_rem(active_bits * MSA_WA_DATA_N, tu_alloc_den_xN, &rem_xN);
>> +
>> +	/* The last TU is full */
>> +	if (!rem_xN)
>> +		rem_xN = tu_alloc_den_xN;
>> +
>> +	eol->rem_xN = rem_xN;
>> +}
>> +
>> +/* Shift right: the symbol clocks to move the data end of line later by */
>> +static u64 msa_wa_shift_right(const struct intel_dp_msa_wa_eol *eol, u64 bits_per_clk)
>> +{
>> +	const u64 n = MSA_WA_DATA_N;
>> +	const u64 m = eol->m, rem_xN = eol->rem_xN;
>> +	u64 bits_per_clk_xN = bits_per_clk * n;
>> +	u64 tu_alloc_den_xN = msa_wa_tu_alloc_bits_xN(m, bits_per_clk);
>> +	u64 shift;
>> +
>> +	if (rem_xN * n < m * tu_alloc_den_xN) {
>> +		/* Shift right: Case 1 */
>> +		shift = DIV64_U64_ROUND_UP(rem_xN * (n - m), bits_per_clk_xN * m);
>> +	} else {
>> +		/* Shift right: Case 2 */
>> +		shift = DIV64_U64_ROUND_UP(tu_alloc_den_xN - rem_xN, bits_per_clk_xN);
>> +	}
>> +
>> +	return shift + 2;
>> +}
>> +
>> +/* The symbol clocks of H. Blank used up by the shifted data end of line, in Q16 */
>> +static u64 msa_wa_hblank_clks_lost_q16(const struct intel_dp_msa_wa_eol *eol,
>> +				       const struct intel_dp_msa_wa_eol *new_eol,
>> +				       u64 bits_per_clk, u64 hblank_clks_q16)
>> +{
>> +	const u64 m = eol->m, full_tus = eol->full_tus, rem_xN = eol->rem_xN;
>> +	const u64 new_full_tus = new_eol->full_tus, new_rem_xN = new_eol->rem_xN;
>> +	/* Round conservatively: T_DDA_eol down, New_D_DDA_eol up */
>> +	u64 t_eol_q16 = div64_u64(rem_xN << MSA_WA_FRAC_SHIFT, bits_per_clk * m);
>> +	u64 new_d_eol_q16 = DIV64_U64_ROUND_UP(new_rem_xN << MSA_WA_FRAC_SHIFT,
>> +					       bits_per_clk * MSA_WA_DATA_N);
>> +
>> +	/* Audio check: Case 1 */
>> +	if (new_full_tus == full_tus) {
>> +		/*
>> +		 * A line ending exactly on a TU boundary has a full last TU, with
>> +		 * T_DDA_eol at its end (Last_Partial_TU = 1). The shifted data end
>> +		 * spills into a new TU, but new_full_tus doesn't count it, as the
>> +		 * Bspec TU counting counts the full TU both in full_tus and as the
>> +		 * partial TU. The data end, a few clocks into the new TU, then
>> +		 * looks like it is in the last TU before T_DDA_eol, which a shift
>> +		 * right can't do otherwise. The clocks lost can't be trusted then,
>> +		 * so force a shift left, by counting all of H. Blank as lost: it
>> +		 * doesn't depend on them and is the conservative choice.
>> +		 */
>> +		if (new_d_eol_q16 < t_eol_q16)
>> +			return hblank_clks_q16;
>> +
>> +		return new_d_eol_q16 - t_eol_q16;
>> +	}
>> +
>> +	/* Audio check: Case 2 */
>> +	if (new_full_tus == full_tus + 1)
>> +		return (MSA_WA_TU_SIZE << MSA_WA_FRAC_SHIFT) - t_eol_q16 + new_d_eol_q16;
>> +
>> +	/* Moved by more than a TU, not expected: all of H. Blank counts as lost */
>> +	return hblank_clks_q16;
>> +}
>> +
>> +/* The symbol clocks in H. Blank (Original_Clks_in_HBLNK), in Q16, rounded down */
>> +static u64 msa_wa_hblank_clks_q16(int hactive, int htotal, int pixel_clock, int link_rate)
>> +{
>> +	u64 hblank = htotal - hactive;
>> +
>> +	return div_u64(hblank * intel_dp_link_symbol_clock(link_rate) << MSA_WA_FRAC_SHIFT,
>> +		       pixel_clock);
>> +}
>> +
>> +/* Does H. Blank still hold the audio after the shift right? */
>> +static bool msa_wa_audio_fits(const struct intel_dp_msa_wa_eol *eol,
>> +			      const struct intel_dp_msa_wa_eol *new_eol,
>> +			      u64 bits_per_clk, u64 hblank_clks_q16, u64 clks_reqd)
>> +{
>> +	u64 lost_q16 = msa_wa_hblank_clks_lost_q16(eol, new_eol, bits_per_clk, hblank_clks_q16);
>> +
>> +	return hblank_clks_q16 > lost_q16 + (clks_reqd << MSA_WA_FRAC_SHIFT);
>> +}
>> +
>> +/*
>> + * Shift left: the symbol clocks to move the data end of line earlier by, if the
>> + * audio does not fit
>> + */
>> +static u64 msa_wa_shift_left(const struct intel_dp_msa_wa_eol *eol, u64 bits_per_clk, u64 clks_reqd)
>> +{
>> +	const u64 n = MSA_WA_DATA_N;
>> +	const u64 m = eol->m, rem_xN = eol->rem_xN;
>> +	u64 bits_per_clk_xN = bits_per_clk * n;
>> +
>> +	/* A guard band to ensure a gap between the SDP and the MSA */
>> +	clks_reqd += 2;
>> +
>> +	/* Shift left: Case 1 */
>> +	if (clks_reqd * bits_per_clk_xN < rem_xN)
>> +		return clks_reqd;
>> +
>> +	/* Shift left: Case 2 */
>> +	if (clks_reqd * bits_per_clk_xN <
>> +	    rem_xN + MSA_WA_TU_SIZE * (bits_per_clk_xN - bits_per_clk * m))
>> +		return DIV64_U64_ROUND_UP(rem_xN, bits_per_clk_xN) + 2;
>> +
>> +	/* Shift left: Case 3 */
>> +	return DIV64_U64_ROUND_UP(clks_reqd * n + MSA_WA_TU_SIZE * m -
>> +				  MSA_WA_TU_SIZE * n, n);
>> +}
>> +
>> +static int __intel_dp_msa_wa_compute_m_n(int hactive, int htotal, int pixel_clock,
>> +					 int link_rate, int lane_count, int active_bits,
>> +					 bool fec_enable, struct intel_link_m_n *m_n)
>> +{
>> +	const u64 n = MSA_WA_DATA_N;
>> +	u64 bits_per_clk = 8 * lane_count;
>> +	u64 active, m, new_m, hblank_clks_q16, clks_reqd, shift;
>> +	struct intel_dp_msa_wa_eol eol, new_eol;
>> +
>> +	if (!hactive || htotal <= hactive || !pixel_clock || !lane_count ||
>> +	    active_bits <= 0)
>> +		return -EINVAL;
>> +
>> +	active = active_bits;
>> +
>> +	m = msa_wa_data_m(hactive, pixel_clock, link_rate, lane_count, fec_enable, active);
>> +	if (!m || m > n)
>> +		return -ERANGE;
>> +
>> +	msa_wa_end_of_line(&eol, active, m, bits_per_clk);
>> +
>> +	/*
>> +	 * Shift right. The Bspec WA_Adjusted_BPP is applied on the bits: the new
>> +	 * Data M is computed for the line with the shifted bits removed.
>> +	 */
>> +	shift = msa_wa_shift_right(&eol, bits_per_clk);
>> +
>> +	/*
>> +	 * Not expected for any real mode: the shift is a few tens of clocks at
>> +	 * most. Don't let the unsigned subtraction below wrap for a line too
>> +	 * short to carry it.
>> +	 */
>> +	if (shift * bits_per_clk >= active)
>> +		return -EINVAL;
>> +
>> +	new_m = msa_wa_data_m(hactive, pixel_clock, link_rate, lane_count, fec_enable,
>> +			      active - shift * bits_per_clk);
>> +
>> +	/* Check that H. Blank can still support audio */
>> +	msa_wa_end_of_line(&new_eol, active, new_m, bits_per_clk);
>> +	hblank_clks_q16 = msa_wa_hblank_clks_q16(hactive, htotal, pixel_clock, link_rate);
>> +	clks_reqd = msa_wa_hblank_clks_reqd(htotal, pixel_clock, lane_count, fec_enable);
>> +
>> +	if (msa_wa_audio_fits(&eol, &new_eol, bits_per_clk, hblank_clks_q16, clks_reqd)) {
>> +		m_n->msa_wa_shift_left = false;
>> +		goto out;
>> +	}
>> +
>> +	/* Shift left, the shifted bits are added to the line instead */
>> +	shift = msa_wa_shift_left(&eol, bits_per_clk, clks_reqd);
>> +	new_m = msa_wa_data_m(hactive, pixel_clock, link_rate, lane_count, fec_enable,
>> +			      active + shift * bits_per_clk);
>> +
>> +	/* The shift left might make the Data M/N ratio exceed 1.0, reject */
>> +	if (new_m > n)
>> +		return -ERANGE;
>> +
>> +	/* The 128 pixel x4 Audio Hblank Early must be within H. Active, reject if not */
>> +	if (hactive <= 128 * 4)
>> +		return -ERANGE;
>> +
>> +	m_n->msa_wa_shift_left = true;
>> +out:
>> +	m_n->data_m = new_m;
>> +	m_n->data_n = n;
>> +
>> +	return 0;
>> +}
>> +
>> +/*
>> + * Compute the MSA placement WA Data M/N for the given link configuration and
>> + * link bpp, updating also msa_wa_shift_left in @m_n on success. Returns
>> + * -ERANGE if the adjusted Data M/N ratio exceeds 1.0 or the WA's Audio Hblank
>> + * Early programming isn't possible, -EINVAL for invalid parameters.
>> + */
>> +int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
>> +				int link_rate, int lane_count, int link_bpp_x16,
>> +				bool dsc, struct intel_link_m_n *m_n)
>> +{
>> +	const struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
>> +	int dsc_slice_count = dsc ? intel_dsc_line_slice_count(&crtc_state->dsc.slice_config) : 0;
>> +	int active_bits = intel_dp_msa_wa_active_bits(adjusted_mode->crtc_hdisplay,
>> +						      link_bpp_x16, lane_count,
>> +						      dsc_slice_count);
>> +
>> +	return __intel_dp_msa_wa_compute_m_n(adjusted_mode->crtc_hdisplay,
>> +					     adjusted_mode->crtc_htotal,
>> +					     adjusted_mode->crtc_clock,
>> +					     link_rate, lane_count, active_bits,
>> +					     crtc_state->fec_enable, m_n);
>> +}
>> +
>>   static int intel_dp_mso_pixel_clock(struct intel_dp *intel_dp, int pixel_clock)
>>   {
>>   	if (!intel_dp->mso_link_count)
>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
>> index 92794612c0bc..3265d8424b30 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dp.h
>> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
>> @@ -252,4 +252,8 @@ void intel_dp_link_cleanup(struct intel_dp *intel_dp);
>>   void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
>>   			      struct intel_link_m_n *m_n);
>>   
>> +int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
>> +				int link_rate, int lane_count, int link_bpp_x16,
>> +				bool dsc, struct intel_link_m_n *m_n);
>> +
>>   #endif /* __INTEL_DP_H__ */
> 

