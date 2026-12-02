Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0A9606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 05:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OAIpUFFW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D09B10E1D9;
	Wed,  2 Dec 2026 05:26:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C0C610E1D9
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 05:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796189171; x=1827725171;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=DhM6QCU8uwHYPUWvt7ll/zrhcuKLhfF5tNix5nPu2qU=;
 b=OAIpUFFW5kNo+QRKS9DJupWnBG6/ecP3A8EHDUiUAP+Cfn56mwIzKYWp
 wa+aY/Qu3khwcNYYrYsFjem/1hvR1qR9E+Oy+A7dyDqDZTlOCbAq+fhuy
 c8S6tNc1Ef5MQI4zoScm34WcR/mg0S3kcfpIvUg2uGjaCEaT1b59THpq7
 8V1TEjXhyA2i3lgAcatFOsKdivgD24B/h5DR5gx1CTXeERWL1Wrffqcpe
 9wYUiPBK/VWO9anntTrhradOCl6WCUDXy6Hdw8XeN2+1Ec7yv9Shc7Hi2
 a92m9ikzMepm0XQ4k7G5aVm6Zt3ohku3pIOsVp24vo33tbC6mVEguxbI1 g==;
X-CSE-ConnectionGUID: 6kboAH+aTuuCXFGzF6PSxg==
X-CSE-MsgGUID: F5b9fAYCQlS25pES359tUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5165824"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5165824"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 21:26:10 -0800
X-CSE-ConnectionGUID: IDaD6ZoeRzWHlTgy5MJVvA==
X-CSE-MsgGUID: y+PY6smrQU6aoN2G5r9uGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13720603"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 21:26:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:26:08 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:26:08 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.20) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:26:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mLguD/pHaPNfYqTEHK7wWFk/BEAeAhWLWuvLdJ9XYj+NfetCh09tk5kOClMtceSSiE6GG/E4hizjaqsPuvSNsalcOw83AlduFn1VZwWGOdqDkTsDuXw7/3G7I23VxrPvQzuMJYdPSNiMK6B96nume/ccyqi5RH3JSjn1sF3YnRpUArN8ccXaUOzcENSMQAXiYEDMHXlpkctrajR4vxocphjU9QDLzWjSGkWEYF+VNvqkHC19OX65kw9DLmi99UK7kNvF9Y73fFFXaDgLWIO47PDRbMpCq0AhrauGhi8otGarBp3RGYoIRVOO6TyrA0DGir1WWOJpoJSq88wZuFQhYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DhM6QCU8uwHYPUWvt7ll/zrhcuKLhfF5tNix5nPu2qU=;
 b=O00yAbPQiM66YneItUCMLqE/sUNlGWNf37ba9Y253UAIT67VnFYjUr0FQMuwD12K5cTORNtcHvvyrda8zIg38OuGoIgEx2ZzbPIzmmL063QPEKvFl5VS/XNjVBUWgP0QeIYdnpdhwp0DwFmcWO2Qn1/2EZcrc4qWFQJUchThtDaHuT4xoLrUI3xSP1NunmK50abHs4fdOVW7SGA+RsnjOwpFdYPMqfZxMPPdWiIbT1LL9g8iRua7HV321HePon79tl8uvdDQg/dzIjzEbZ/w/4rkf4YODIpAbu0y/a7I9S/hKt4tNU1gsxw5GDtSTkF8CeSRtdvP0bZuoPVxrfXN3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by DM4PR11MB6478.namprd11.prod.outlook.com (2603:10b6:8:89::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:26:05 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:26:05 +0000
Message-ID: <36eb7319-7e86-4690-b92f-c7e1083dbb17@intel.com>
Date: Wed, 2 Dec 2026 10:55:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/4] drm/xe/ras: Fail probe if the device is wedged
To: Riana Tauro <riana.tauro@intel.com>
CC: <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <raag.jadav@intel.com>, <badal.nilawar@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>, <soham.purkait@intel.com>,
 <tejas.upadhyay@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
References: <20261201094549.3158286-6-riana.tauro@intel.com>
 <20261201094549.3158286-7-riana.tauro@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <20261201094549.3158286-7-riana.tauro@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0187.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b6::9) To CH3PR11MB7844.namprd11.prod.outlook.com
 (2603:10b6:610:12a::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|DM4PR11MB6478:EE_
X-MS-Office365-Filtering-Correlation-Id: c2cd30c0-a23b-47a8-025e-08df5034c304
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|6133799003|4143699003|22082099003|18002099003|56012099006|261022105027099003|11063799006|10067099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Bi2A4y43n9sBfaynn5NLuuQQ5iFHFsgX56aHRPKCJWjUjZlZKY/QQPHd6t6Ja4yjqHjCOnp6GXe0HVvbAKzskJaQlTZiDbjjkgo9nHLEZ0rZ6S/gtWm4+2zgvcQjrZM7d94/lR3BiOSEpjBrQg2o17z+P7vqa3zKX21/H/lsPRSofG2I6leyB1DVvCLnrjtGUp3UWQHH2IwUegkJ9YYwirrsD7bTN0sXp0N2fz4VTnTQhQukQxM1t5fUX0jrlkKjDPkMsf1tpByuDHSU41DU5Z+62oePYpNCf+12jSmPL7QqX/k5xUlwkI9ZhEfXe3GRbg2H6226SmBVDaBEZuJ4vP+J8BbyxvtieVq6kYnqNllzHS1KdL/uj2wTxHvnDeBQKPmE4+DS77cguoUDS2EFCbDmnJX4sp34qG1tvQIMOdENedxJQuQeJ2xaSP25R2UsW4CxyVBD73ZobfUNqQXPSxH1b+zYnbhPHgNPU0Q0f9os9QhGJe2q7uurbotN0oodPYtuutzJaRM/zdWrEnUwdmGZEhs7HTEEOBS0IbyCM3AJ19H91XGbe3LisTcwaI+Jx8FLErFaHUF4qGAqBcFS8b5mg3AgvNMwy7D2+bf79pc+C3z35nGkMNckooIBp0WJh39eLmfREJO/GBXKgBeZONdpUSCEX2VlDq5ZyS7g81k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(6133799003)(4143699003)(22082099003)(18002099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZW1oRHhVOUVwODdlMDY0WXZ0ZEZreUJNZjBaTWorQlpEeWFBTjM0SFJwamRL?=
 =?utf-8?B?bHdYUG1kc2tackxtdXZ4cU1qR3hUZEpVLy93dTRmNXE3bmZROUFTRkZaOUR1?=
 =?utf-8?B?bHIvcW9XbkpEMHcyb3VjTWxZUVZxbXNhZWNRTERUekZ2dlZpRzgxd1JFVWRK?=
 =?utf-8?B?SHdRT2pkdFdvSXFNTkFJekx4RkZmd3YvYmhycXpMNk9SNzBzbXpLY3ZPSWM5?=
 =?utf-8?B?QXVYTWErUWNYa2p0TFpOUlh4QkNVV0dIMnI0SVF6bjFQbzRSSVJsaDUrNzlt?=
 =?utf-8?B?aVUvZTZiS011WHJ4VGduVjZTZnBZb0puQ1hFWjMzZm9rS012aFdKOUlDdHF2?=
 =?utf-8?B?VjdPYS9hRTIyb0xldkxGczJEblRzVjdrOXhPUklnU0NPaHJJOUtjOEZxclNk?=
 =?utf-8?B?UUhkMlJ1bkx5bk5jT3k0YWpiT0dOdVFZdU9ZU1B6VFFWUytaTEVjWmVkZkdh?=
 =?utf-8?B?RmtFQUZxaU5ROU5RT2czSURaa0JDOTdSU0h1eGhRejNsLzcvTEpFVzZ4cTRl?=
 =?utf-8?B?dG1qTmVzelFXSGZESjFDTlJaMXhXLzA2TE0zYmhONjFRRVBxcHlQczlNWEVz?=
 =?utf-8?B?TUNwcnZRc1ZPcUMxNzdzb1VqNjBETVliWG15RVdYalYrQ09XMXF2L216WGpF?=
 =?utf-8?B?UnZodjZEbndFUml0MU9EUUoxY2cwUHFmOEUwbjQzcDl3aUtVcjJUNGFuelB5?=
 =?utf-8?B?WTJjMnFIdmh3WHFsNENtNnBYVitXY1A1V2NYSzBDVjdxMnZiN2hadzE2WWE2?=
 =?utf-8?B?QTBKR2tqaSs1bWhaczM0R20waHJocTBEcTRyTWZUbDdseFdybExMSlRiVnBP?=
 =?utf-8?B?M3NQcWdhK2lKWDFia1ZaeFkrODdqUHJPVUhZSmRINjVFeWM3bGFrSkQ3OWds?=
 =?utf-8?B?ZnlicDYvd3JpSzFJcTFSbXZYNE55WUQ0Vk13dVVvcDRubDBYcjkvcmQvSzh0?=
 =?utf-8?B?dzhKM2MrS1l2ZDcvUnA0NzJXakdDMlBJUHpZV2RCQ1YwTzhBa1Nad3M0ckEx?=
 =?utf-8?B?Sm10a3V3OFhudHRVaFJ2QnFCUjJQdGZpVTI5MHRCajFZZmM1OUR4b1F4YWtZ?=
 =?utf-8?B?dDZmWDZ4R3MvQTJiK3kxZExqR09GZU1JaG1xWks4MUtRYkdPR05ienpxZGE3?=
 =?utf-8?B?MG9VWnJkazFPbFRDZ05jTnVIWGhDdTRWVmRiTVhMTEIvV2w0SzgxeVVJS3BE?=
 =?utf-8?B?Ym5RRmx5cVYrV2kxOVdxT05ZcTNnczBwNVRuUjdMQ2NmWndWWDhZWHAwSVhE?=
 =?utf-8?B?SURVMzg5ZTZhMmUxcjJVWEVhODFNc20vNXIybFMzSEMzUTJsRjlmOUZ5YTR2?=
 =?utf-8?B?Q2tVajRaS0lxd1Rod1RucllacDZ4UXh5RFVTSlZyRHo2VkdBQkhyNGNYMFE5?=
 =?utf-8?B?K2k2dlBMZnBSRHJDOFhmYmh3d1hkdjh5ZnNYTmJNZDJldVB5QW9SZkFJbEg5?=
 =?utf-8?B?anlSUGNoenUxcTN0K3BJdVE1aUlWQ0owdlFDaytKOWo4Ukt2ZWtIay9nUkZJ?=
 =?utf-8?B?dnhVbVhvRGtGRUkwT3Q4Y3JKM3pjOHpmMkEzRTZrQWQzRDNzZGQ4RzB6akkw?=
 =?utf-8?B?TG9qWDllZ2o1VXAzM0VqOC9vSmtIV2NPcFlmY3dGT2VSaGNveUdJWGlJMjVq?=
 =?utf-8?B?c1dOVmRnd08zQ0d5eEM3OHRtQk90VG1vK1J2WVZSVUJ3WGxnalhTZHhIN3Zr?=
 =?utf-8?B?NVl2R2RYcXpLRXJKalJ3WGdRN0tYMHhLT1BRa1ZDMkgrUmlhT2tYQmxHaHJI?=
 =?utf-8?B?NUE0azFkSVNEMlFrbzNrWDd5L3pTRFVnZ3EzdnZyUVB1cEh2dURoaFRkenVk?=
 =?utf-8?B?Zk5vRlBnZWYveTQ5QXpicVQ0ODdvVkhzTTN4dVRlZUl0eVBSWTZtMGVQVzBM?=
 =?utf-8?B?bmhtUGRjcFd0OVNLc0c5SnN1Uk5BeHdpUGZGRGowL2NaOWFSa2tPeUo4d1hk?=
 =?utf-8?B?YWVZNk9ManpHZ2NYa21ESVp4K05RUGVyR004c1FqaS9NTGliQm55K1VMSjUr?=
 =?utf-8?B?NGtQd0ZlMndBSmhXYVJHeDNHWEgxMElpVFFzQThEVDc5cmF2b0VMU293T3ZS?=
 =?utf-8?B?MmJBaGlSSkVQK1Z2WEdEREdtRHVJSWNrTXF5LzlhM0UwcmJScGcvaFkrNUlG?=
 =?utf-8?B?VThKZmFEcnozWWdqaTVwcHQ3QStkU05lclVDekNiVFJhVEN4LyttWFo3TXRn?=
 =?utf-8?B?VDRIRUVxOEJsZXBMdnNrY0w2Rk1ianJKTWtCRWVDTXB5V2NEL2FaMWNWdnZ6?=
 =?utf-8?B?YmZMRk0yZWpxdllRVFgwWVFxcDdrd3ZscHIrRzFhbWIzTDhEb0RjU2o3TnpC?=
 =?utf-8?B?eDJ4ZDdieU9Cbms2QjBLRXBLaXFVUURmTmhmWFE0cEdZM0FIMy9CcDV0azlK?=
 =?utf-8?Q?YJRZffFyd7xAT2M0=3D?=
X-Exchange-RoutingPolicyChecked: QvpHKN+huFT9ruDXcc3Ko/Q9HOUtHXIiHRGVVa2j5xyf9ruNSnrUwpnGjtIN7wfQVJy5uzwsvEuUCmL6HPRZa1+NYfcUV+aJZG/FgrH39JUbf48k5WvDz0PpU4+078rOVa1+NENQgH0p/VAztqdBiHxsx61NwgioV5X+fv/N7cKu2IVcExR/cfXsm4yxcCQ47naNtjDnbVwwDg5AhsU5aDUCj5+HQmfclFfDHdfhuvigMjdF1avlB0NKSqaazEiNYniOouiLP+8G+13BKP86KZlkgYSbLdYoJ3Wu7h4CcFqgs13fYKewy1nMzmdCQxMdH2qwaVkhvB1CovtSHAOQVg==
X-MS-Exchange-CrossTenant-Network-Message-Id: c2cd30c0-a23b-47a8-025e-08df5034c304
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB7844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:26:05.7134 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RpE963yX7aLj8axgBcaNY6m/IsNPMnAlSBJT42VKboXyYXL9JFEX1rBwGKLEapoW60Uvg6zCYN3JUeJOe4UeNftBM0YCqPWwp07AguDfDnk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6478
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


On 01-12-2026 03:15 pm, Riana Tauro wrote:
> RAS error processing during probe may wedge the device when errors like
> Punit, CSC and Memory errors are reported.
> Stop initialization and fail probe for such errors.
>
> Fixes: 573f9e7ed1a9 ("drm/xe/xe_ras: Handle uncorrectable SoC Internal errors")
> Signed-off-by: Riana Tauro <riana.tauro@intel.com>
LGTM,
Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 4 ++++
>   1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index d14ee40d0440..b75294401af8 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -1526,6 +1526,10 @@ int xe_ras_init(struct xe_device *xe)
>   	 */
>   	xe_ras_process_errors(xe);
>   
> +	/* Fail probe if the device is already wedged due to errors */
> +	if (xe_wedged(xe))
> +		return -ENOTRECOVERABLE;
> +
>   	ret = devm_device_add_group(xe->drm.dev, &gpu_health_group);
>   	if (ret)
>   		return ret;
