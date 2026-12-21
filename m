Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE5B606A335
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nAfRG+aN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2DE210E586;
	Mon, 21 Dec 2026 08:34:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C6D310E586
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797842094; x=1829378094;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=AUcr565zV8TyD9TxluWs4Y3cWQTTtH7tld291AEQEz4=;
 b=nAfRG+aNGqoNDPmfFR3m2BKQVUCHHhS6r/T9echrrcxF/qkDHYFqNDrk
 TOowS6S7aIOjGwfFUjrbD7Z/u7jnELs0kZ1DKLaFECDv2ZYL27ztw8KcU
 7O30t0NrlGk6bt13qwrPyQBgg+YONkKWTnBRz4zl2Q4sPJSz1Ampy4r2B
 rZP2tsJxDmV+ziKrzxnzjpYt0ueTFl6b1sExhhYRgH3H5n3IVftA32vvH
 zvZ7kTvqGVl9/PbNx+5mwKEw1UCp9JeoJmx10CuXBWcoR4eQi+48GU5iQ
 84H9OPUDABID2jTzyggGfV6ci2to9sxrKUNBjFUAiNdtpE/OW35Eg6MKN A==;
X-CSE-ConnectionGUID: i4K+ElMrR3CL/5cs2H+nNw==
X-CSE-MsgGUID: K21yf3hzTJC0mgimhhbzTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6943861"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6943861"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:34:54 -0800
X-CSE-ConnectionGUID: gBVC6E7CTTaxcHHu4dzz1w==
X-CSE-MsgGUID: y+JcXjDiRwCb7tJV1i15Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18737287"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:34:53 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:34:52 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 00:34:52 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:34:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vO6cQ73HUSo0YDDljFMS7Lee/fjSwa1MtCGOvAc0JtF9+w3IUxZ1DknbP/7oK75874OFPaGnrPp9b+Da1WMJ7Wvb6Pw3J4vO2kROu/MwnmpKxrY+ytCmjyFIIln4N2m70NHYj6PbdwAJmxPYit6lAXeiuaUSy1kvp4pNcBeFUuPmaA4YnhqWJRzng/YUCZSMy+ErhFH2dqquz4JCtzmM3tlu9N43BH9jKU9sYDP32g0QwHmMYuf2RfA0Jh/9WF19xMqetPWAXK821ocE+h0WVrp7txJSmyM7SmjOMW2jESyGlOXbkohEYRq1WrS730hwlyHvkB0wzmqtQxK8dSG/ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AUcr565zV8TyD9TxluWs4Y3cWQTTtH7tld291AEQEz4=;
 b=gtqmKYvour2Bo1Go+xS16IkECn46QIHWJEtdxlXCwCAht0nEXAmC/qwqWnYMIlFDDww3YUIPXov19PnTun1Y4Kh26oRbDQWZwHVeuNB96dwS6zGLgZq/vn034gGkLsOiMjvQzQF1CtazCVeRzZEMQZVVs1Bjep+uMet5sP9q1LP7qPCBAxZmuta9A+87fIvjpbiP9QZ/WGImhGBDcakBxQdZIKM8GB87fIM46fGgRGLrjz303tsfbheQItXEftbn8ZFTJJKa1BSURB+WdcGpED/j8uLV69oSm9Gz7t52fZXAB8Y2BjZYNwlraqyMeBLXQf7XtWWPTPi19EkPzmsr+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by CH3PR11MB7819.namprd11.prod.outlook.com (2603:10b6:610:125::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Mon, 21 Dec
 2026 08:34:50 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 08:34:50 +0000
Message-ID: <c86fc99d-d48d-4f63-bc63-45cd7d04eeab@intel.com>
Date: Mon, 21 Dec 2026 14:04:41 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/vram: Use drm_info for VRAM information
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
 <ed489538-15f9-41df-8d81-a194c9423681@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <ed489538-15f9-41df-8d81-a194c9423681@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0208.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::13) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|CH3PR11MB7819:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e51a53c-8aa5-4a46-0f18-08df5f3d471b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261026121527099003|261026140227099003|261022105027099003|261022113327099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: F7WGn2NAgIpkBVHhjmVurVBptE2DxM1HFaRBV82MJ8EKc4rO6tTwaudkVAmDNNfti26013QIGUGhDh7XzaZBhCHlO4PNSVPz+SRstXcjFvHIqmTlalSvP2FitVbS4QMalGckotGDEFrSIjjkPpLK6j6mnOqYeWjofojxKffgAgzQn/4KWHkYD6OjPQePbHSJOcUodOx6vkCvcB/sXblz4Q2PU7oCj4Z++suZFB1ymcHrmTN2rokPtjiy1/RvtRaiYTzyiOPzAAfHhSZzNPC8LMNsA78K283F2KAZGJEb8p2aoXlGq+el21zwNI25N4Ae88VdRlMdc3NA6w0UHDypcByNWURGRLDn3xyZy8rgy4KHZXEQexBNmMSvgiQZ0Ia0nvBohjslxJvzj27wKlEt0DT8enbZkymZNmSfpCy5G3vhAznM2FoNxbzN7qLq1N7B7ZCoWbfMJO/8S95fBf+w8Soh+zol8bGKcWsbM7vppBnCi62KWLawoxe8qswLrofafoW5qyWQtIwsmosrL0SKcANbV6mgTWUY9cVZpNl99MCJwGd3xr8IXxMA6XKzTJeQOifVvsaxb3n63x+qJlaYQS4pHjyQvmPFDxEX8wHb2/BEL117cixy2otvW9omv2a98WDmxYlPglRA8ZMJ3rAgj3dBvav8GDtFH0Zzm+sr79Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022113327099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2p6QjljVnI4UUM1RzRkdXlZd1lJWENLUWpQcVNQemdMMzM5eG5CSUgzRUJV?=
 =?utf-8?B?cVl5SmpXc2xaMVIrQ0g2ejQ5b2RhRDRaL2EzU1VTdE1KM3I1OE0wUmdXeU5i?=
 =?utf-8?B?c21HSS96UzJURzJzMTRuUEJ4b0ExRXlRM1NtR0tnTmlJU0Q4NkxPcHloRHdO?=
 =?utf-8?B?Q09SeFhxdUxhTlhCQnZ0ZFdaYWpNQXdISjlPUVR5c21RQXhCT0FJVzdXSnBQ?=
 =?utf-8?B?NWZSdHBaRVlaallvb1JZTmpnSVMra3pZRmJmOWw0bXJ2My93aDdERGE4bFFv?=
 =?utf-8?B?SjhLSW5KdjR4UVRkUFdQcGYyMzIwVEJaSjFrQWdqQ2J3QUNWOGowNFNSVkxW?=
 =?utf-8?B?SkhiS1BveGRPelBCS1lmUjZyS3Z1MXBYM0puby9Ha0R0RzlzTW51RmxwT1ZO?=
 =?utf-8?B?eDJiblBDK0o0ZnQvNHRWQUlMaE5YdUtwY3crT3dIRDZMdG5SYWw0NnJDUnA5?=
 =?utf-8?B?WFBibUM1V0FITTBoejd5MjVlRE5QMHBIZUU3NlhiNVYwU1pLbjI5a3dYL2cw?=
 =?utf-8?B?VWNGUVRsSGhMTU5DMHkwQjRacFVqWEtjZHQxdWlwT2h5cFdzVHAyYzhnemNw?=
 =?utf-8?B?dDRUTGcwVEExckhyMUtVdGgvT1JQNldlWXBZNzM2WmJWeG5Odk0rWlVaK2pM?=
 =?utf-8?B?Vk5JaVZGT0daSXhmUXNOWk81NEhiaThUSzgwaXJRVENFeEQyR0Rpd3B2TmJG?=
 =?utf-8?B?TGF3NERLekM1N1djSzZsaTNZUXlDRWNtc2I1QkpLbWNPSFBOYTZ4blRmekpt?=
 =?utf-8?B?THJNeUtBc2RieFR6RkZPbzFtUjBYY25NNTlQZmhxekxSSHlDb1ljeWY0VVA5?=
 =?utf-8?B?cXNyV0NHL1J4aUQweWF3dTlQb0VWZWtWNzM0V2R3ajFEWWlEM0wxQ0t3UFha?=
 =?utf-8?B?cDloYnZZSFpsYVFpTFV4VWdoeGd3ZTRlaiszd1BrbDNnYmd1c3dHYlZCOEVi?=
 =?utf-8?B?SktRMFhYbncxcWlWeGovVlpMY2tCRy8wRGUvVy9scSsrS3VZaUpNYkozdWJI?=
 =?utf-8?B?Sm9sZ3VXbUNMNnc5TjdaQkRYeFVORFRYNHVVdW5ySjZlOStKMG1mY3FMNGVT?=
 =?utf-8?B?UGRNUHptNXkzSjcvUG5xVXZ0Z3NmTzZFa3c4TnRINEZqM0VuVkxWdEN1Z01u?=
 =?utf-8?B?WmJFT2QyWnZRTElrWlNGWWlpUUtsUUNGakZvd0Q5RUZKRnFkQ3RKbDVhT2FV?=
 =?utf-8?B?Rjl6aStjMkRjYXFoR3NFZUtTd1JkLzA3YU9CRG1rSFhpRStvcGVJbG1GNEkz?=
 =?utf-8?B?UU5kNW03bWI5eGRyNjl5WWRyT2ttZ1NWUDR4OGZvenVIbS95UVlDQlUyMjZK?=
 =?utf-8?B?dCtxWUQ4N2xDVmQzcEhGQkRVbEZGWk1KdWRvREJZbjlKblNJeTM4d1FEb3dq?=
 =?utf-8?B?U2V2bFNEdWZmTHppZmRzQ29ESEFKYzczVUJaZEtuRWFIa3lnbHgyTFJNTkU1?=
 =?utf-8?B?T3k2WWtFY0lmREN5T09OV3lSVnArMHBZZFBrekdkSmsxK3FFdk1zejV4ZStG?=
 =?utf-8?B?L3B2UEZ6VWJ2azVBSlJVdkYrcDMvclptUjRaQ0E5bUZSdU1obzVvVEpuRkNJ?=
 =?utf-8?B?UlZCQW5DRFJIbjRaUWV4bUR0VUxuSWNreTZNVFRSQTQ1NEtlaFhPTWdiTVBO?=
 =?utf-8?B?cXdxQzFMYkRlRjJxTUFXYTY5OXB0TzNSN0RqL1RrVXZocGJwZ2ZMai9LbEFh?=
 =?utf-8?B?UUVQem5sUnZoMlVZTGRJcXpncFo2Y0dRcEJUc2Zvanl3aDdvNlFLalU5UWxG?=
 =?utf-8?B?eGNueUhHUERTaWZpV3dJNm9YRzZSN1FlNkg3cldvc3JvRDhlYXQ5VDZSV1Q4?=
 =?utf-8?B?UGpwMTkvK0dIRUx5Z0F6UkNCcXY1bzdxcUFoUDllclJJSWI5OWd2L2xKUjI5?=
 =?utf-8?B?eHhNT2xRRndyRDBscGx1ZGxiakFwcmlNeVJCQ0pNMnU3YUl2MGZOVUw4SS83?=
 =?utf-8?B?aUdXQlNxc2t2NklzT0R3NHVpalErZE0xUXVFNDdUN21RRVpUZStSdjQrWFFj?=
 =?utf-8?B?UlgrSnc1Z3lITU1LcWRPSENBWU44UmtiVUFZRVZRMG03TzdjQmpJWHkrcGxK?=
 =?utf-8?B?eitZNjlMajYzbTBuWTFtZUtFYzNRUW91QXRHQUxQZGFrM250b1BnSEF4MHJJ?=
 =?utf-8?B?alVqMjEzUXFsNG43a1BWR2ppZHFtVVRFcFZiY0Z0SVI4VzBMY3cxQStZc0pM?=
 =?utf-8?B?bzdoQzdxYzY5ajFRQ2wvYzFuRkJYZFg5cng0Y0VoZGdaNGdMeTY5bk51engw?=
 =?utf-8?B?ditnZ2lyT3hML25oYjh4cFU5N1RJWVcwTVFnN2lZa2ZDYzRKdmNpMFdhY3FR?=
 =?utf-8?B?N0xpeTlyT2FpM2NBaFF1Z2ExOTJrRWt3Rm5DN29QNGN4ZnUwdS9DQjQvWGNY?=
 =?utf-8?Q?WpPhAD/wYs/n1ndE=3D?=
X-Exchange-RoutingPolicyChecked: ijKmcNDsZU/yRCopUzh72GYY2IphxiaZB880Kivw4vQ0Qohdbi9Y2E4IG/ZMSfc1nmhF1LWgXKNiJcaXqH8wGQXVO3SFoz5Uix9wSAnyW3CRPcadW+NDxFaa4xXa3p4H0kLtrd0hDJj3WrZMO8djRgnRXyq5gZE6/WfC2jn1QxurpL+WvHY2Ft8s0QxtL427NfCLo2+mKB3IB3FxyBO06zHM1lzZ24s0lD/yGN4fti1uAuPSLR0HC1xdIzBKNJDO4MDMQ6s8MOAKPGFjo9PC/xwLc5McolUnN7XldnJTlglwdDCyhWRUMGBUHUjITkhQOMelUEjeOAfWRoXsXfWXAA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e51a53c-8aa5-4a46-0f18-08df5f3d471b
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:34:50.2056 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yhBu0YiGaahS1LnOsUlq7PEH4sOz324KCEMo4mxu9S5Jxc3ttoKIgZXu9cJkRFZvm25JTUcP6GG6O+77GNzI6iMAZ2nP9aQJjg/8PKPfp+M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7819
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 21-12-2026 12:26 pm, Tauro, Riana wrote:
>
> On 21-12-2026 11:44, Mallesh Koujalagi wrote:
>> VRAM size and range messages describe the device configuration,
>> not errors. Use drm_info() to avoid reporting them with a SIGID.
>>
>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Badal Nilawar <badal.nilawar@intel.com>
>> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>
> Please add the fixes tag. It is reverting the changes done in
> 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe_log 
> API")
>
Fix tag is not required here, since we not fixing any VRAM failure bug.
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_vram.c | 22 ++++++++++++----------
>>   1 file changed, 12 insertions(+), 10 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
>> index 946970236208..dfaec2d15a50 100644
>> --- a/drivers/gpu/drm/xe/xe_vram.c
>> +++ b/drivers/gpu/drm/xe/xe_vram.c
>> @@ -229,15 +229,17 @@ struct xe_vram_region 
>> *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>>     static void print_vram_region_info(struct xe_device *xe, struct 
>> xe_vram_region *vram)
>>   {
>> +    struct drm_device *drm = &xe->drm;
>> +
>>       if (vram->io_size < vram->usable_size)
>> -        xe_log_info(xe, VRAM, "Small BAR device\n");
>> -
>> -    xe_log_info(xe, VRAM,
>> -            "[%u]: Actual physical size %pa, usable size exclude 
>> stolen %pa, CPU accessible size %pa\n",
>> -            vram->id, &vram->actual_physical_size, 
>> &vram->usable_size, &vram->io_size);
>> -    xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: 
>> [%pa-%llx]\n",
>> -            vram->id, &vram->dpa_base, vram->dpa_base + 
>> (u64)vram->actual_physical_size,
>> -            &vram->io_start, vram->io_start + (u64)vram->io_size);
>> +        drm_info(drm, "Small BAR device\n");
>> +
>> +    drm_info(drm,
>> +         "[%u]: Actual physical size %pa, usable size exclude stolen 
>> %pa, CPU accessible size %pa\n",
>> +         vram->id, &vram->actual_physical_size, &vram->usable_size, 
>> &vram->io_size);
>> +    drm_info(drm, "[%u]: DPA range: [%pa-%llx], io range: 
>> [%pa-%llx]\n",
>> +         vram->id, &vram->dpa_base, vram->dpa_base + 
>> (u64)vram->actual_physical_size,
>> +         &vram->io_start, vram->io_start + (u64)vram->io_size);
>>   }
>>     static int vram_region_init(struct xe_device *xe, struct 
>> xe_vram_region *vram,
>> @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
>>       err = determine_lmem_bar_size(xe, &lmem_bar);
>>       if (err)
>>           return err;
>> -    xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
>> -            &lmem_bar.io_start, (u64)lmem_bar.io_size);
>> +    drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
>> +         &lmem_bar.io_start, (u64)lmem_bar.io_size);
>
> How about?
>
>               if (total_size > lmem_bar.io_size) {
>                         xe_log_info(xe, VRAM,
>                                     "Total size %#llx is larger than 
> resource %#llx\n",
>                                     total_size, (u64)lmem_bar.io_size);
>                 }
>
Sure!, will change to next revision!


Thanks,

-/Mallesh

> Riana
>
>>         remain_io_size = lmem_bar.io_size;
