Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCE2606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 13:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V5zGlRd0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46DBB10E3A2;
	Tue,  1 Dec 2026 13:04:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98C1C10E3A2
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 13:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796130281; x=1827666281;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Ggbc5HMkBhrD82daEwX2oqJSTH7DP6OyeUYxi0T2CeM=;
 b=V5zGlRd0GIDkWDMnS3/Ccu+U0ZuES2f4agzEWAQ5+8uQTSFELNjKaBWt
 KHmKVH+PlceTlzxQpKQZcNAHxJMpv+BEsiu0hdj41FwG/BOk/3fEsLzdg
 hZ3/DXNLe0h3kkrQTTKONPxD2fOhNoIbnDs+Z0aOG1pH/GzYuF3iCTIi0
 byfFis5pCvTOgQ1zC3N1rHShhTLPM84QwnHYxXfGIicH3UHOed83iPXfu
 Hu4LP5vf+C4sqe0qBnOEcGA0dVx8Hb6chGlw1rltK6c3FBh+J1SkSI4G8
 jezBuBcS4RuHOSK+9CR4urzG6+WZSuvtofjm4a1h703niSQdVQKwrAMPf A==;
X-CSE-ConnectionGUID: CDt0RAYvQ1q9pTfnh2Qalw==
X-CSE-MsgGUID: DnBsn9h4QeOBRMwB8arJmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4970136"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4970136"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:04:41 -0800
X-CSE-ConnectionGUID: q6OsQ2xoRM67qd0Tj8M2bA==
X-CSE-MsgGUID: OEz8/lvpSFO8awINcRKkcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13021985"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:04:41 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:04:40 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 05:04:40 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:04:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=utFGzY0Vx5VPwt9qbqZC6W8YdYEeeuM+wntezkMdmKInZFhewxWlTBOsvahj+uZVAc5ncoTR9BEenR+5OLblJgIdzLbew/bsYRUlM4wo+DsQttgH5A2h0sT91DF48YXzfeoqdXdLvuJj/+cSM2DkcMQlsggjkXCc2d5CFaizu+QW6GOHUDgonEVuF5AwciD29C2C0mgC8tRqG2kGaHHXkbqJJPgTphNi2/IPsv03ru0mu+Yfn28unWvBYYQKVeMEUIbjCUXftAYJmC8for+0YbZkUQ2OWG9HUzn032BDuxPX21vKbCF92XdBwHK5LrFXq58TsYgNZvrh785mp+R8FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ggbc5HMkBhrD82daEwX2oqJSTH7DP6OyeUYxi0T2CeM=;
 b=GTwdNRSt6/ncbjV5vOEE00cer46BjOZ+rq4xchNFEgAuPg55OueY4PFZvHjJp45MSQJWB1hoQtFMAqjgqGSnHZKxpM1gNYrzv7uC66lS9vddLU2t37q3OtK8sErICK1EyvAO+ecEH4OvgVoG1gjpYnHsYutAIPa28apB2wyDbOGzbWFOeh0EDT8fymOVjM4/IAPSco+xVRC4NN2FIw5oqunXUMyf1ec3ybQUAQ6UKHPeFq5E9IXYG7H/JJFriOBKgTwBkmXcPt/0rNSraCDJKir9FLP8mGHOgGNBml3Qc5v/WopXY81tqT1ev9apdj4IWTyrCS0XbTHleDkyMqYmzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6) by MN6PR11MB8195.namprd11.prod.outlook.com
 (2603:10b6:208:47f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 13:04:38 +0000
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263]) by LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 13:04:38 +0000
Message-ID: <77752b0b-2865-4390-bd75-daac05a2a682@intel.com>
Date: Tue, 1 Dec 2026 18:34:07 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 04/10] drm/xe/hwmon: Expose pwm[1-3]
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-5-karthik.poosa@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261130185050.36979-5-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0091.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ae::14) To CH3PR11MB291940.namprd11.prod.outlook.com
 (2603:10b6:610:366::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB155101:EE_|MN6PR11MB8195:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c2b0297-05fd-4b0d-277c-08df4faba73e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261026121527099003|261028144727099003|261022075727099003|261022115727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 8aTCh1WV+/U9lPEyP56zEQj+IyH6mhNXiaBTk9dgCHztjO4rb8B1eNuhA2LePOKjrQQv757xxAsTG+HS2ewHpCFbrb17c4hF/VWH3QExXiwF1W7z4xIx/eSx8oVhmjleEXuvzZfaEbvwVOxn6tuLxKz3kRCiYsG+Ddm/PLv6AwCKCFp6nPzLO8UbCXOYIJn/lrPmFOu1sQQnD0EntLbajW+tuE2NJJ0dLcaOSWlEBQboTAeXkZ78bxKcG1FbMI+/+K0pkYodNE3REh6IxV+HfYAUKitkO3U9J5u0JxRxeJHE2o/HOZtO6oSz08caYbBu1XkPrTxB+UfzW/jDN8fqrQVPsAUtvuAH7WDHuSPkg7DLJPwo2v16ag0rHDzjaqPr6DwaXXtt+CeXo/u2gq6DvUOh6WJtAVfYLMHT1ZzR8lC7bwx7qwQGVFWOa9GGllaaW2MaFwqeAaJhAntZDSRIkXo1qypCjIDlvJMoN+ItqjCg+rAppYR/LXVhlUhrP3oF9Y9KO24+UbGg3HX0JCQZ6YHH5H8AYUzZU/K8hfwaknEfGOR0unGHDVeQjRu1spcg8uNRV31hB9Q+fFBlsXVnIyYTbXEjch/awLI1E7SJfZjmzkTfpdrArByQBXvthCFiKdPgmpOki/sC6/8QQhL7l18xAyiPonlRzXDIrwgycCw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB155101.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022115727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Tzk5RlVhYkxFZUFVVndzNktZa0xrdmNXangvT091SGVQSVdGZGVPSktYRXhU?=
 =?utf-8?B?aUNCQm1MRUFFZ1libDA4RlFqWStucmE3TzJmT2xOc2s3QUU3dmVkQ01POTY3?=
 =?utf-8?B?TFptZzlDaVg3TE5OdnRkaW5DSjJPaDArQVFWelFocGtSNmh4UlFRUW5yL0g0?=
 =?utf-8?B?ZURnZHhWUWQybzBjUEdlcVQ1d2hGMGFkbWpyWUYyZGhWSnBndFBuSEcwb0x6?=
 =?utf-8?B?L1NFM3lyNzZOUm9LRW05YjZEelA0WHR1WHZNR00rQ3ozdUNMVFRVcXhPT28y?=
 =?utf-8?B?STVPNXpTWlp6M2IwM1NwVjkwQ0VHdHVzenZxcnhBa2lZU2VnUUZpSVNROVBn?=
 =?utf-8?B?RWMwVWZqR3NscHdRSlVFajcvZXFlNEhNMFNuOGNtVU9rWktua3NHYmwyTmFY?=
 =?utf-8?B?bngzMW8ycFBmNU9hejJVS1JGVm43MHZsZjVHN0FVazBPanQ3RG9FVU1lSkhL?=
 =?utf-8?B?NElLNElHNmkwci9aQXp6QlJsRFlKTmFrVXk2UGorN0hkU2pUMSt1R3A0UStK?=
 =?utf-8?B?c3FVMHZRTGFDb0wyejJuZElCSTYvS01TTGdJc2MvVXhhWFhFZHhJcllxWlFs?=
 =?utf-8?B?TktIMHFrR0wxMUJtL0pxM0lrTE9mSXZiTUs0WStHSzhaOFVqUUhmZllLdFlN?=
 =?utf-8?B?a09OT05vV1dWbWlGbndtKzJrb1B1bnZHdHNUVnFsaHFlYzdmbSt5RG51S205?=
 =?utf-8?B?UDBuRWZQWDhpbkxxT2MxL2xjQ3ZpMlkrQ3N4UVQrTG1EWEJEV0dlRVI4WnRK?=
 =?utf-8?B?MzdtY2phU1h3RVVFdHMwMmEvQmVvQis3SzFQdDF3eWlTVHhJUFZaZDNIYlpj?=
 =?utf-8?B?M0E2QTZrUkNxRGI1OWNQckZYWmY5TmFpUEZMdnY5ZVpGQkZ4TEpmcllIbUZS?=
 =?utf-8?B?MEdXZjl0Q1RvNCtGNlBvWUtsRGt1eURXMFhTc0Z3cHNrUGcyOHFBYmR1ZERp?=
 =?utf-8?B?NEhHVmFEUVJLc2h4bGQ3MDY4amk2SEQzK0lpeWJ0ZmtndC94MEZxNytBOERj?=
 =?utf-8?B?M3lHRWJCUkpMSzJ5TDhNRVFmVUMzNWJHQlNIWk4ydUhqdk9Yc3ZTODlFbk1r?=
 =?utf-8?B?aGZaUkRTanpFbkRhUjJQU3VXakp0dUQ0alREMmlwNEkxSmFFaC91RWwzMnp5?=
 =?utf-8?B?MnhkM3NRQ3NvVHlRRFJETFA1RGptTEF4VW1KYmVhNFo5ZlBrV3FZRXgwU292?=
 =?utf-8?B?NzdReG40ZzNlTXB5cE5SNUFwalBHZFFNNTFqR1F6cFI1NUdQVTZhdDFreGFw?=
 =?utf-8?B?K2pFSEkwc0JxU3hmUmpOZ2x0R0lJa0p6ZnRYMWxFSVI0NTZRc1dGb1lVQTU1?=
 =?utf-8?B?ejFOV0MzRGdXTFluSFFtQTR2N2Fmbk5BYUI2bUkwcWNrRDJJcE5LYkZqaEZQ?=
 =?utf-8?B?bjZuZC8wd3NucTYzT05KYmFUN0k4cXpzNlJPMExNM3ZIM1gwSU1LS3JjQlM3?=
 =?utf-8?B?VE5kWlRsNzhnbU16TCtZYmhqOG1pbU9UQTFSNEkzcDlJdXFtalNGYzBZb1By?=
 =?utf-8?B?YWIvQTVkNjZ1WTg5TzFvandVM1diaTBBa0FDNDAzS3c0YVM2bUV6R051UzRk?=
 =?utf-8?B?aktqbmlkV0N0cXBqWmhIcWJ6NEtwMjVoNmNIM25tL1A3b2Q4alpFMkF1ay9i?=
 =?utf-8?B?SGxmSVhFK2V4VUJWQ04weGozbUk2Y1MxaHVhZEpaK05SWU4xT2JWZzkzTVBn?=
 =?utf-8?B?Z2ZwRCtuWkhPT1grcHdzc2k2alRDT1h6OGlheXkyVkpGbjlKN2VHN2lwZEZo?=
 =?utf-8?B?YWw1bzljZTlnb3pxVGpORXl3eDZWd0gxTmRObC9aSURZMEU5Q1Jsb0dNWjBn?=
 =?utf-8?B?eWZ4Yk9xZldmdnRTYzF5SURjVWJkU0xrVXpGZkFGalhuSTlrLzFEdlI0RXdO?=
 =?utf-8?B?dmZuNURwUk5MOXU1OUpZdmNuZU4yTjd6cEdYYVNqaEkyckVLM3VtVGJTWlJN?=
 =?utf-8?B?Ym9Tb0puTW1DYldZaVN5LzdLYTdHY2huTE9QRjdRUkNNSmVzYVBaT0cyRHdZ?=
 =?utf-8?B?ZmtOYzBSZkk2djBhNVZrY3QwdkZXNVZCY3kzTkR6Z1A2UGFUUnhEQnZtb3Fk?=
 =?utf-8?B?NERTcWUyK2F2dzhMUXhUbmhrYWNKd2hDcXp5UGlMTWNTWFF5dDhUa29YQjYz?=
 =?utf-8?B?RUVBVjRIU3ptSjdkYTRYU1ZqSnY2ajh2TEpZL1NoY1VmcW1xWXBMTWlVQXVG?=
 =?utf-8?B?SXhhNjAzM0llTVFaRUgwWUFjWmgyNlhER1dYaTZrZGVNNEt6Rk9EK3dDMDYw?=
 =?utf-8?B?VkMrMTZXTERkVFdPMWVpSnc3RUo4T08zMlllby80UWFDUDVnNnVvdm1reFdW?=
 =?utf-8?B?SnpOa3JFd29pSGVpVUhPMVZpT0VzR2R3dnh1WWczMDRwcXppUmRPeDVVNmJX?=
 =?utf-8?Q?/UCXSoj0OzVeqPqc=3D?=
X-Exchange-RoutingPolicyChecked: oyg+YRqv5f66pr1VgaKvDHgNxYnLa7t7PneZWaHNu9QEZ6dcpaMxFZig9ehKu1Cq5DErJEHpSV3ptRr9BQ7QtdsujGIZIvrUM3GZOd58wLK0q0syQbIfmXTi3hyRx2LA/gJP25Cl7zKkNMVBaLtiU7/uIamPgJvtxN91GKfkMIm48aUacZhyY0XmD0+YdRqQqqnFLpA191A3n/qkxkP/Fzmk7eTB8YfKff58ctTF8diFHV7NBF+NUWFU+7n1YMa7GxeC7kq87IKCbuO8Wu6TamPVtRWow33KXUbv/q+z8SgBcGAuhu4w16H+KuTQU0VplsqkTyn/kCLo1ewAy3SI1w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c2b0297-05fd-4b0d-277c-08df4faba73e
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB291940.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:04:38.3972 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vp2wEPPjnv4g/57UA8+35XkcHImyXeywaVCQMbEjXDUoGX5vK1KX7e2BfRydpWuIHvx5l/tlDQESv1/ga/z17w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR11MB8195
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
> Expose pwm[1-3] hwmon attributes for each available fan. Userspace can
> read PWM values in the range 0..255 and set a manual fan speed
> independently of the fan curve. Switching back to the stock curve is
> added by a later patch.
>
> Read active PWM from PMT on BMG. On other platforms, derive PWM from the
> stock curve when no user table is active.
>
> After writing the user table, read back its point count to verify
> firmware accepted it. If verification fails, restore stock fan control.
>
> Document pwm[1-3] in the Xe hwmon ABI.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
> v2:
>   - Use xe helpers for dmesg logs.
>   - Avoid using hwmon->num_fans to get fan count in
>     xe_hwmon_pwm_is_visible().
>
> v3:
>   - Set PWM directly through the user table; avoid initializing it from the
>     stock table. (Soham)
>   - Move the unused xe_hwmon_activate_user_fan_table() to the subsequent
>     patch.
>   - Fail pwmN reads when no value has been written, rather than activating
>     the user table from the stock table.
>   - Define MIN_FAN_CONTROL_POINTS as 2.
>   - Use MIN_FAN_CONTROL_POINTS for PWM configuration. (Soham)
>   - Use batched writes for configuring fan control points when setting pwmN.
>   - Add and rephrase couple debug logs.
>   - Update the hwmon documentation.
>
> v4:
>   - Use tab indentation in ABI doc and MIN_FAN_CONTROL_POINTS. (Soham)
>   - Drop unused linux/delay.h include. (Soham)
>   - Clamp min PWM to 100% since fan table speed is in percent. (Soham)
>   - Log both the requested pwm and the applied percentage. (Soham)
>   - Fail the pwm write if pcode reports a user point count other than
>     MIN_FAN_CONTROL_POINTS after the write. (Soham)
>   - Drop redundant channel range checks in pwm read/write. (Soham)
>   - Fix misleading comments and debug log alignment. (Soham)
>   - Note that the 0..255 to percent round trip is lossy. (Soham)
>   - Update ABI Date and KernelVersion to November 2026 and 7.5.
>   - Document that pwm values below the fan minimum are raised to it.
>   - Return -ENODATA and log at debug level when pwm has not been set.
>   - Invalidate the cached user table when the pwm write or verify fails.
>   - Clear point count on pcode read failure.
>   - Drop unneeded parentheses in MIN_FAN_CONTROL_POINTS and FIXED_PWM_TEMP.
>   - Document pcode user table write ordering.
>
> v5:
>   - Expose pwm[1-3] node only if stock table is valid.
>   - Read current pwm from PMT for BMG and from stock table for other
>     platforms when user table is not active.
>   - Read back the user point count after every PWM table write and fall
>     back to stock table when the count is not accepted.
>
> v6:
>   - Add couple of warnings. (Soham)
>
>   .../ABI/testing/sysfs-driver-intel-xe-hwmon   |   9 +
>   drivers/gpu/drm/xe/regs/xe_pmt.h              |   5 +
>   drivers/gpu/drm/xe/xe_hwmon.c                 | 317 ++++++++++++++++++
>   drivers/gpu/drm/xe/xe_pcode_api.h             |   3 +
>   4 files changed, 334 insertions(+)
>
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> index ac9ccfd47eab..34c50f13f0b4 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> @@ -346,3 +346,12 @@ Description:	RW. Package burst power limit interval (Tau in PL2/Tau) in
>   		milliseconds over which sustained power is averaged.
>   
>   		Only supported for particular Intel Xe graphics platforms.
> +
> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/pwm[1-3]
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:	RW. Target fan PWM duty value in the range 0..255, where 255
> +		is 100% fan speed.
> +
> +		Only supported for particular Intel Xe graphics platforms.
> diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
> index fb5b5a8648ba..4fec057b2dd6 100644
> --- a/drivers/gpu/drm/xe/regs/xe_pmt.h
> +++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
> @@ -15,6 +15,11 @@
>   #define	ENERGY_PKG			REG_GENMASK64(31, 0)
>   #define	ENERGY_CARD			REG_GENMASK64(63, 32)
>   
> +#define BMG_FAN_PWM_PMT_OFFSET		(0x58)
> +#define BMG_FAN1_PWM			REG_GENMASK64(15, 0)
> +#define BMG_FAN2_PWM			REG_GENMASK64(31, 16)
> +#define BMG_FAN3_PWM			REG_GENMASK64(47, 32)
> +
>   #define PUNIT_VERSION_OFFSET		0xA0
>   
>   #define XE_PMT_BASE_OFFSET		0xE0000
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 4822a1c81cd7..9932003e12b6 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -157,6 +157,9 @@ enum fan_table_type {
>   /* Maximum number of fan control points supported by each fan. */
>   #define MAX_FAN_CONTROL_POINTS	10
>   
> +/* Minimum number of points required for a user fan table. */
> +#define MIN_FAN_CONTROL_POINTS	2
> +
>   /* Fan control point index: bit31 selects fan table type; bits30:0 control point index. */
>   #define FCP_INDEX(table_type, point_num) (((u32)(table_type) << 31) | \
>   						((u32)(point_num) & GENMASK(30, 0)))
> @@ -923,6 +926,7 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
>   	HWMON_CHANNEL_INFO(energy, HWMON_E_INPUT | HWMON_E_LABEL, HWMON_E_INPUT | HWMON_E_LABEL),
>   	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_MAX, HWMON_F_INPUT | HWMON_F_MAX,
>   			   HWMON_F_INPUT | HWMON_F_MAX),
> +	HWMON_CHANNEL_INFO(pwm, HWMON_PWM_INPUT, HWMON_PWM_INPUT, HWMON_PWM_INPUT),
>   	NULL
>   };
>   
> @@ -1166,6 +1170,118 @@ static int xe_hwmon_get_fan_enable_mask(struct xe_hwmon *hwmon)
>   	return 0;
>   }
>   
> +static int xe_hwmon_get_fan_point_count(struct xe_hwmon *hwmon, u8 fan, u32 *point_count,
> +					enum fan_table_type table_type)
> +{
> +	int ret;
> +
> +	ret = xe_hwmon_pcode_read_fan_control(hwmon,
> +					      (table_type == USER_FAN_TABLE) ?
> +					      FSC_READ_USER_FAN_CONTROL_POINTS :
> +					      FSC_READ_STOCK_FAN_CONTROL_POINTS,
> +					      fan, point_count);
> +	if (ret) {
> +		*point_count = 0;
> +		xe_err(hwmon->xe, "failed to read fan %d %s point count, ret=%d\n", fan,
> +		       (table_type == USER_FAN_TABLE) ? "user" : "stock", ret);
> +		return ret;
> +	}
> +
> +	if (*point_count > MAX_FAN_CONTROL_POINTS) {
> +		xe_err(hwmon->xe, "fan %d %s point count %u exceeds max %u\n", fan,
> +		       (table_type == USER_FAN_TABLE) ? "user" : "stock", *point_count,
> +		       MAX_FAN_CONTROL_POINTS);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Set the fan to automatic mode by clearing the user fan table.
> + * This will make the firmware run the stock fan table.
> + */
> +static int xe_hwmon_fan_set_auto(struct xe_hwmon *hwmon, u8 fan)
> +{
> +	struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +	int ret;
> +
> +	ret = xe_pcode_write(xe_device_get_root_tile(hwmon->xe),
> +			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_WRITE_NUM_FAN_CONTROL_POINTS, fan),
> +			     0);
> +	if (ret)
> +		return ret;
> +
> +	fi->fan_table[USER_FAN_TABLE].point_count = 0;
> +
> +	return 0;
> +}
> +
> +/* Temperature to set when setting the fan PWM with pwm[1-3]. */
> +#define FIXED_PWM_TEMP	1
> +
> +static int xe_hwmon_set_user_fan_pwm(struct xe_hwmon *hwmon, u8 fan, u8 pwm)
> +{
> +	struct xe_pcode_write writes[MIN_FAN_CONTROL_POINTS + 1];
> +	struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +	int ret, write_ret, verify_ret, i;
> +	u32 point_count = 0;
> +	u8 speed;
> +
> +	/* Fan table speed are in percent. */
> +	speed = DIV_ROUND_CLOSEST(pwm * 100, U8_MAX);
> +	speed = min_t(u32, speed, 100);
> +
> +	/* Fan control needs at least two points; program them all at the same speed. */
> +	for (i = 0; i < MIN_FAN_CONTROL_POINTS; i++) {
> +		writes[i].mbox = PCODE_MBOX(FAN_SPEED_CONTROL, FSC_WRITE_FAN_TABLE, fan);
> +		writes[i].data = FIELD_PREP(FAN_CONTROL_POINT_TEMP_MASK, FIXED_PWM_TEMP + i) |
> +				 FIELD_PREP(FAN_CONTROL_POINT_SPEED_MASK, speed);
> +		xe_dbg(hwmon->xe, "prepared fan control point %d with temp=%d, speed=%u%%\n", i,
> +		       FIXED_PWM_TEMP + i, speed);
> +	}
> +
> +	/* pcode fills the user table from point 0 in write order; the count write commits it. */
> +	writes[i].mbox = PCODE_MBOX(FAN_SPEED_CONTROL, FSC_WRITE_NUM_FAN_CONTROL_POINTS, fan);
> +	writes[i].data = MIN_FAN_CONTROL_POINTS;
> +	write_ret = xe_pcode_write_batch(xe_device_get_root_tile(hwmon->xe), writes,
> +					 ARRAY_SIZE(writes));
> +	if (write_ret)
> +		xe_err(hwmon->xe, "failed to write pwm %u (%u%%) for fan %d, ret=%d\n",
> +		       pwm, speed, fan, write_ret);
> +	else
> +		xe_dbg(hwmon->xe, "applied pwm %u (%u%%) for fan %d\n", pwm, speed, fan);
> +
> +	verify_ret = xe_hwmon_get_fan_point_count(hwmon, fan, &point_count, USER_FAN_TABLE);
> +	if (write_ret || verify_ret || point_count != MIN_FAN_CONTROL_POINTS) {
> +		int failure_ret = write_ret ?: verify_ret ?: -EIO;
> +
> +		/* Firmware may have accepted only part of the user table. */
> +		fi->fan_table[USER_FAN_TABLE].point_count = 0;
> +		if (verify_ret || point_count != MIN_FAN_CONTROL_POINTS)
> +			xe_err(hwmon->xe,
> +			       "fan %d PWM table count verification failed: ret=%d, count=%u\n",
> +			       fan, verify_ret, point_count);
> +		ret = xe_hwmon_fan_set_auto(hwmon, fan);
> +		if (ret)
> +			xe_err(hwmon->xe, "failed to restore fan %d to auto mode  ret=%d\n",
> +			       fan, ret);
> +		return failure_ret;
> +	}
> +
> +	/* Update the user fan table cache. */
> +	for (i = 0; i < MIN_FAN_CONTROL_POINTS; i++) {
> +		fi->fan_table[USER_FAN_TABLE].fcp[i].temp = FIXED_PWM_TEMP + i;
> +		fi->fan_table[USER_FAN_TABLE].fcp[i].speed = speed;
> +		xe_dbg(hwmon->xe, "fan %d user table cache point %d with temp=%d, speed=%u%%\n",
> +		       fan, i, fi->fan_table[USER_FAN_TABLE].fcp[i].temp,
> +		       fi->fan_table[USER_FAN_TABLE].fcp[i].speed);
> +	}
> +	fi->fan_table[USER_FAN_TABLE].point_count = MIN_FAN_CONTROL_POINTS;
> +
> +	return 0;
> +}
> +
>   static int xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
>   {
>   	int point;
> @@ -1787,6 +1903,21 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>   	}
>   }
>   
> +static umode_t
> +xe_hwmon_pwm_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
> +{
> +	if (!hwmon->xe->info.has_fan_control || !IS_FAN_ENABLED(hwmon, channel) ||
> +	    !hwmon->fi[channel].fan_table[STOCK_FAN_TABLE].point_count)
> +		return 0;
> +
> +	switch (attr) {
> +	case hwmon_pwm_input:
> +		return 0644;
> +	default:
> +		return 0;
> +	}
> +}
> +
>   static int
>   xe_hwmon_fan_input_read(struct xe_hwmon *hwmon, int channel, long *val)
>   {
> @@ -1840,6 +1971,185 @@ xe_hwmon_fan_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>   	}
>   }
>   
> +/**
> + * xe_hwmon_get_stock_table_pwm - Calculate PWM from the stock fan curve
> + * @hwmon: hwmon instance, with hwmon_lock held and runtime PM active
> + * @channel: fan channel
> + * @val: calculated PWM percentage
> + *
> + * Read package temperature and linearly interpolate the stock table. Temperatures
> + * outside the table range use the speed at the nearest endpoint.
> + *
> + * Return: 0 on success, or a negative error code.
> + */
> +static int xe_hwmon_get_stock_table_pwm(struct xe_hwmon *hwmon, int channel, long *val)
> +{
> +	const struct fan_table *table = &hwmon->fi[channel].fan_table[STOCK_FAN_TABLE];
> +	long temperature, pwm;
> +	int point, ret;
> +
> +	lockdep_assert_held(&hwmon->hwmon_lock);
> +
> +	if (!table->point_count)
> +		return -ENODATA;
> +
> +	ret = xe_hwmon_temp_read(hwmon, hwmon_temp_input, CHANNEL_PKG, &temperature);
> +	if (ret)
> +		return ret;
> +
> +	pwm = table->fcp[0].speed;
> +	for (point = 1; point < table->point_count; point++) {
> +		const struct fan_control_point *lower = &table->fcp[point - 1];
> +		const struct fan_control_point *upper = &table->fcp[point];
> +		long lower_temp = lower->temp * MILLIDEGREE_PER_DEGREE;
> +		long upper_temp = upper->temp * MILLIDEGREE_PER_DEGREE;
> +		long pwm_delta = upper->speed - lower->speed;
> +
> +		/* Find the bracketing points; temperatures outside the curve use endpoints. */
> +		if (temperature <= lower_temp)
> +			break;
> +		if (temperature < upper_temp) {
> +			pwm += DIV_ROUND_CLOSEST(pwm_delta * (temperature - lower_temp),
> +						upper_temp - lower_temp);
> +			break;
> +		}
> +		pwm = upper->speed;
> +	}
> +
> +	*val = pwm;
> +	xe_dbg(hwmon->xe, "fan %d stock table active PWM value: %ld\n", channel, pwm);
> +	return 0;
> +}
> +
> +/**
> + * xe_hwmon_get_pwm_from_pmt - Read active fan PWM from PMT telemetry
> + * @hwmon: hwmon instance, with hwmon_lock held and runtime PM active
> + * @channel: fan channel
> + * @val: raw PWM percentage returned by PMT
> + *
> + * Return: 0 on success, or a negative error code.
> + */
> +static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
> +{
> +	u64 pmt_val;
> +	u32 guid, pwm;
> +	int ret;
> +
> +	lockdep_assert_held(&hwmon->hwmon_lock);
> +
> +	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
> +		return -EOPNOTSUPP;
> +
> +	ret = xe_vsec_get_guid(hwmon->xe, &guid);
> +	if (ret) {
> +		xe_warn(hwmon->xe, "failed to read pwm, PMT unavailable: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
> +				BMG_FAN_PWM_PMT_OFFSET, sizeof(pmt_val));
> +	if (ret != sizeof(pmt_val)) {
> +		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
> +		return ret < 0 ? ret : -EIO;
> +	}
> +
> +	switch (channel) {
> +	case FAN_1:
> +		pwm = REG_FIELD_GET64(BMG_FAN1_PWM, pmt_val);
> +		break;
> +	case FAN_2:
> +		pwm = REG_FIELD_GET64(BMG_FAN2_PWM, pmt_val);
> +		break;
> +	case FAN_3:
> +		pwm = REG_FIELD_GET64(BMG_FAN3_PWM, pmt_val);
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	xe_dbg(hwmon->xe, "fan %d PMT active PWM value: %u\n", channel, pwm);
> +
> +	*val = pwm;
> +	return 0;
> +}
> +
> +static int
> +xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
> +{
> +	struct xe_hwmon_fan_info *fi;
> +	long pwm;
> +	int ret = 0;
> +
> +	mutex_lock(&hwmon->hwmon_lock);
> +
> +	fi = &hwmon->fi[channel];
> +
> +	switch (attr) {
> +	case hwmon_pwm_input:
> +		/* If the user fan table is not populated, get active stock pwm */
> +		if (!fi->fan_table[USER_FAN_TABLE].point_count) {
> +			xe_dbg(hwmon->xe, "user fan table not active for fan %d\n", channel);
> +			switch (hwmon->xe->info.platform) {
> +			case XE_BATTLEMAGE:
> +				ret = xe_hwmon_get_pwm_from_pmt(hwmon, channel, &pwm);
> +				break;
> +			default:
> +				ret = xe_hwmon_get_stock_table_pwm(hwmon, channel, &pwm);
> +				break;
> +			}
> +			if (ret)
> +				goto unlock;
> +		} else {
> +			/*
> +			 * pwmN writes set every user-table point to the same speed,
> +			 * so the first point gives the cached manual PWM percentage.
> +			 */
> +			pwm = fi->fan_table[USER_FAN_TABLE].fcp[0].speed;
> +		}
> +		if (pwm < 0 || pwm > 100) {
> +			xe_err(hwmon->xe, "invalid PWM value %ld read for fan %d\n", pwm, channel);
> +			ret = -ERANGE;
> +			goto unlock;
> +		}
> +		/* Speed is cached in percent, so the 0..255 round trip may be off by a step. */
> +		*val = DIV_ROUND_CLOSEST(pwm * U8_MAX, 100);
> +		xe_dbg(hwmon->xe, "pwm read for fan %d: %ld\n", channel, *val);
> +		break;
> +	default:
> +		ret = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +unlock:
> +	mutex_unlock(&hwmon->hwmon_lock);
> +	return ret;
> +}
> +
> +static int
> +xe_hwmon_pwm_write(struct xe_hwmon *hwmon, u32 attr, int channel, long val)
> +{
> +	int ret = 0;
> +
> +	mutex_lock(&hwmon->hwmon_lock);
> +
> +	switch (attr) {
> +	case hwmon_pwm_input:
> +		if (val < 0 || val > U8_MAX) {
> +			xe_dbg(hwmon->xe, "pwm %ld out of range for fan %d\n", val, channel);
> +			ret = -EINVAL;
> +			break;
> +		}
> +		ret = xe_hwmon_set_user_fan_pwm(hwmon, channel, (u8)val);
> +		break;
> +	default:
> +		ret = -EOPNOTSUPP;
> +		break;
> +	}
> +	mutex_unlock(&hwmon->hwmon_lock);
> +
> +	return ret;
> +}
> +
>   static umode_t
>   xe_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_types type,
>   		    u32 attr, int channel)
> @@ -1866,6 +2176,9 @@ xe_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_types type,
>   	case hwmon_fan:
>   		ret = xe_hwmon_fan_is_visible(hwmon, attr, channel);
>   		break;
> +	case hwmon_pwm:
> +		ret = xe_hwmon_pwm_is_visible(hwmon, attr, channel);
> +		break;
>   	default:
>   		ret = 0;
>   		break;
> @@ -1895,6 +2208,8 @@ xe_hwmon_read(struct device *dev, enum hwmon_sensor_types type, u32 attr,
>   		return xe_hwmon_energy_read(hwmon, attr, channel, val);
>   	case hwmon_fan:
>   		return xe_hwmon_fan_read(hwmon, attr, channel, val);
> +	case hwmon_pwm:
> +		return xe_hwmon_pwm_read(hwmon, attr, channel, val);
>   	default:
>   		return -EOPNOTSUPP;
>   	}
> @@ -1913,6 +2228,8 @@ xe_hwmon_write(struct device *dev, enum hwmon_sensor_types type, u32 attr,
>   		return xe_hwmon_power_write(hwmon, attr, channel, val);
>   	case hwmon_curr:
>   		return xe_hwmon_curr_write(hwmon, attr, channel, val);
> +	case hwmon_pwm:
> +		return xe_hwmon_pwm_write(hwmon, attr, channel, val);
>   	default:
>   		return -EOPNOTSUPP;
>   	}
> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
> index 2308e5464082..bf321ed19251 100644
> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
> @@ -86,9 +86,12 @@
>   #define     MEMORY_CONFIG_SUBCOMMAND_READ_MAX_FREQUENCY 0x1
>   
>   #define   FAN_SPEED_CONTROL			0x7D
> +#define     FSC_WRITE_NUM_FAN_CONTROL_POINTS	0x0
> +#define     FSC_WRITE_FAN_TABLE			0x1
>   #define     FSC_READ_MAX_FAN_RPS		0x3
>   #define     FSC_READ_NUM_FANS			0x4
>   #define     FSC_READ_STOCK_FAN_CONTROL_POINTS	0x5
> +#define     FSC_READ_USER_FAN_CONTROL_POINTS	0x6
>   #define     FSC_READ_FAN_TABLE			0x7
>   #define     FAN_CONTROL_POINT_TEMP_MASK		REG_GENMASK(7, 0)
>   #define     FAN_CONTROL_POINT_SPEED_MASK	REG_GENMASK(15, 8)
LGTM.

Reviewed-by: Soham Purkait <soham.purkait@intel.com>
