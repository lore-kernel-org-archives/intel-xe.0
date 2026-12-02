Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F92606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 17:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O1XUHZ3Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0626C10E099;
	Wed,  2 Dec 2026 17:58:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53B0310E099
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 17:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796234294; x=1827770294;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=489onz6qaurX4bTriI1eT9OO3Qmy/X6RnDLhfkomVrY=;
 b=O1XUHZ3Q+U5Irw0cGAtfmeneKqyzIYllLrnQjp9ilwQKjWJLrA7Ix689
 3pTQSBnutAVpXha1DxRaAxijZeG+4TyzV4pRUGYxP7M1KMVAwqM2RZtPh
 F6OR44M3bYIl4Uxnupwjh2b8UEOmK6Xq/NS7tvasvNp6Kkzw/fkun7Xa/
 LEhBruvhKjMfE37fhIOxnvJmpw9kuJK8xCkF21zsgsoDn9Vy2RI35NT6r
 C9R/eNndkj4x9wjyHUY0WV9IW5NGvCk2kl7FcUA2Noxmu6RpntFHvi4f9
 d0lSwPDg/8ziXXTCK+H5WoPXBuOou0qai8NiHkVbme8UE1AbB6UfR3H9s Q==;
X-CSE-ConnectionGUID: V5ielULIQbGRJVfdksDotg==
X-CSE-MsgGUID: 16HaAaaoSGavhuvC70YSug==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5104596"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5104596"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:58:01 -0800
X-CSE-ConnectionGUID: qr8gZWQKQtunEYgFy0VsXw==
X-CSE-MsgGUID: eHF5GIKHRGqgMwoZlQAjpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13377976"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:58:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:58:00 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 09:58:00 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.12) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:58:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DghSoG/QXSUqDjT4gq+2UVF7Xume4JLiBKe+TToPQ81BlllBopWscpFBceXn7r5FBR1klC8cQfnEgGUKyBbt/9gXBFhiYo5JRlBvNUk5B4FXx4+R23h/kelkf8dA6h55zbpWZFX+/Jg+Ee8etXenMlUOQy3JRHVnn/ueJ2chp/MqlRuuOnlROGcTQ7AqDO/ZIeFtxH7nufUtPaFiQxSCTZvHH1lQFtNY2gTK4Smbf6GNKMA+hNXn0p0/ViJCc1tJoI10h3vhgMDZivUhMry1WepWFlnkAefwHecKbPAxMZXJGobkNG8yvwNtAkqQ4pqgDTfwyvRXDvg4p0sFDJnSsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=489onz6qaurX4bTriI1eT9OO3Qmy/X6RnDLhfkomVrY=;
 b=KLBkyeHGw6T/6U85nWeNw6Aq7AvltLBR59T156WxdI9MOo6QzJHNoy6xHIcSBVov0k5/KJlwgYnhVcQE79SdRBUIUSuRw+fENyEYxGZ5MLLIVV375d3Za9W5cUaxNbXRl086auSCKtHgH382ximyeThlqe+SrMgvQREpBMrZdK7c97kvUUvISNQIsrlnIAuI5sznbwTkOUB+xIZsueBjCoazSLQtHPHOGNBMNhAl6BSCgy4ZEwB8wGEJtTKiIEdfuh2/qO1ckh0t+x9n4Q/xNNX01nth7M5JjGhL78ePi+CqA5svf761zGCAtzdZHkj6HEIi7E1OlDCJUif47Ys10w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by DS4PR11MB423842.namprd11.prod.outlook.com (2603:10b6:8:50b::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:57:58 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:57:58 +0000
Message-ID: <98b2017c-00e1-44f2-9432-5b63d71a933e@intel.com>
Date: Wed, 2 Dec 2026 09:57:57 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] drm/xe/guc: Enable the KLV for Wa_14028597154
To: Varun Gupta <varun.gupta@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <matthew.d.roper@intel.com>, <gustavo.sousa@intel.com>,
 <tilak.tirumalesh.tangudu@intel.com>, <tejas.upadhyay@intel.com>,
 <piotr.piorkowski@intel.com>
References: <20261202064544.15267-4-varun.gupta@intel.com>
 <20261202064544.15267-6-varun.gupta@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261202064544.15267-6-varun.gupta@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0097.namprd05.prod.outlook.com
 (2603:10b6:a03:334::12) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|DS4PR11MB423842:EE_
X-MS-Office365-Filtering-Correlation-Id: 19ff1494-2a04-48d8-d95a-08df509dcc79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|4143699003|18002099003|22082099003|11063799006|10067099003|260925021911599003|260925022911599003|260925021311599003|56012099006|261022075727099003|261028144727099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: HLY+VH935g1gbAl2dq9eb13KCcLSAMWoIVooiJXK+5yUoqopA8Dl4w47ahrPLSB/4D7HoIaQwH0ZZlrhe9hdEL5MD6Fr+JaJXtVSdyeu5rVChyRuE9IYCJhbP7LcP+RvjvE8HHQZVPeM1ZsdjFRbDZYto27WITASyCteEm/TmVQeRutjwnKJiH87KdtJ9skRbPDI4jiYPnS34jv96+vFol0K7gfZ9D6iF0Q/JLUJgbkwMsfIR65RF8x1WtVmyRESBPIwZyN2CsA/LCm0HO5QyqMgf7yXz1P6WLWpa5IQvkLQyAEwa00dFRAmk+Ud6/AMzCxHnP2EXQpVmIzrT3nJOC3ErwG5aXKJHQzYrFWnogpV1o+E7QIAo7H9O7fNhK6NnGFegoxZ3PZn8OTMGTAQhQwbKI1iG8wdi/wVQr+y1OvHysx3FZYDCOquaZdih8Q3bjVMcPWw5cpqFf5LKu5MesON3UVQSisVL6XHNyJN5b3FpvZR3muLIQNhw4P2r4tb7fuS94mLwldnXVOL2vP0Jn6WMFNlGhrl5o/GENO6+yD1LJb88vJzLoOgjV1voo3yeQpXdtTTv4OKh3PLr0ajP3NQIfhfUiW7ff/htaJ2rQxme0wqnozIcTsOUVkVZGeU8rc48WM1Tcnc3T1gtrM6cPoM1DaTyVjRAzuqQ6eCMFA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(18002099003)(22082099003)(11063799006)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(56012099006)(261022075727099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dC9WN1ZoQ0d1K1k4QVVVaDdVbHdjNUpSL1Rua01hUFBGOVhZMEN2cnRwbFdz?=
 =?utf-8?B?UFFBRjJYWjQzUTMzMGFTOTU2Yi90aUl5VnowQUlhOTBlb2k5eldtdkM4YWVR?=
 =?utf-8?B?b1BlVE5SQVpOVzZNbU16TTNJTFliV2ZOMmk2MG55NEcralNMODhac04yaEY4?=
 =?utf-8?B?ZTN1VmNXako2TDBpVU5BL1NEUWsvMmwrbFBRRlZwdkNvem5WVHNaWFAvWTZB?=
 =?utf-8?B?NGFCNFNhNEtDcU9TVDg1eUk2d3h1RFdrUVhBejZvSXlOK3o5YStDZFJIaHVH?=
 =?utf-8?B?d0VPN1UxWDA2SGlhYm9FdFYyZStRYVFoT2VvZXBMcW9od2Y4K3h5NThYTFJM?=
 =?utf-8?B?VDd5Y1FCMnRROEVidEdVRDhKajVOSW5xNDg1U0hDRllONlIyZWREbGlRVkFT?=
 =?utf-8?B?TkxIUnJkd1E4NjFiZkpoSkt2aHM0NnBYVUd0WkVUVThOTXE1Z2ZwZlFJbVhk?=
 =?utf-8?B?S2VzOTV4VldGd3NMd05VZUs0R2M1elYyOUY4M1BKZWJJUnZRQXdxcHdLVTBX?=
 =?utf-8?B?MldUSHc2djM2ZGdvMW9oSEpQRmZ5NFRiT2FwaTk2aXpSbU9ITW5aRkxLNGh1?=
 =?utf-8?B?cVQrYW1tWnpsUms1YkRyWXVUYVV4L3k0aGZiZjQ5b3pOdFZwblFUNlFRanJr?=
 =?utf-8?B?RWpPaDB2eVZRQU5lZEE4aThYVUhVTlNFL1VOamp0Q2pzZjFQdWhpazgzaVAx?=
 =?utf-8?B?OG9EM3NrbU9kZ1E2SkxaUjRVVWFEZXFITGEvWk1DdjVRWEpobWZhN3FHT1Vy?=
 =?utf-8?B?NjdhaXJpS1pVNFJJVzJhM3BzZ3JrSm5BRTMxbXlvZWhmM1JPUmlLYnBHOVds?=
 =?utf-8?B?dE14V2NJaFFVTlNJdXc5M2trcHE1WkZIVVJmTnZsS1dtbFhXYjR1emxJb09T?=
 =?utf-8?B?UkJIUHM3VHRCU1BQOThUWGUyNmxBMHgwQzk5NnZPYklBWWlOdDRDY1BGUmVi?=
 =?utf-8?B?MGRNd3Z0RC8rZ1k2YWZZalgrZmRQM0o2Y3hXOWNnZzZHZWI0UEN4WTcwaEZX?=
 =?utf-8?B?QVpENXllY24zQ2JrRXdxZXRaYUFWZzh0Q3Vsb0VCOFc3U2wzSEIvaDd2TzlM?=
 =?utf-8?B?RnNEdnRaUmNyc3J2NlJoa015cHVoanN6Rmt5clFlTk5YNzN6alBHWm9rbnAw?=
 =?utf-8?B?VlpqeDkyM3dEYlZmUUNBSFhqU2cvWms3SXBUZ0VLYlZYcFI3UW1jSjgvOWlB?=
 =?utf-8?B?c2FvSkk0dDAvRDdtUXN2MmZzdC9aQUFaMnZ3MjU3N056N0NBandGSVkwMTMy?=
 =?utf-8?B?bFhnT3drcW9QOFBJQ0NTWU9LR2QzMVRmMmVTVTREck5JWHVSZHVld2dWUWVQ?=
 =?utf-8?B?SHY2Y2lydEJmYjc2SG9CTk82cE42UnFuRHFMeGtwSGdSUFdrVWFseitiY2Yz?=
 =?utf-8?B?bDlNWWRlZ2NiaFZ0QkM5eEtRai9xS2ErN2d5c0VEMm9IOHJQMjFraHNaUFpG?=
 =?utf-8?B?dGk5dWJoWDdBbnNBWVpQRjRsMnJDRzZwQm42elJMd0htRWhBRVgzSWxWcnRO?=
 =?utf-8?B?Ti93aVRZSzVJeUUweGV3V3EvSnR4WkRpNFlQYWJ6ZnZ1WHVyOGdJdnFvdmcw?=
 =?utf-8?B?WTV4aXJzUDlPenR1c0FkOHo2VTdCclF3bTlXUndTQlVxbEkxTmZiU3ZkR21L?=
 =?utf-8?B?NEM3US9NbzNJd0hQV1B3YTcybnB1SE5BNFd2UmR1ZGNTY3lYOUZYRU9ZREwz?=
 =?utf-8?B?YXd1Y3l6VG55UjZSb1pyVXFBQ3pOYU9ZTE9KUW0vR0RPZGFGclFSMkswbVZW?=
 =?utf-8?B?ZEhtQ0JNeldRNjVIdldmT2I5VFBOdjFFU3crdnJ2YVBRMDd5Z1BZaDRNYk5T?=
 =?utf-8?B?WmVuRFpzVStkSTYzRlVpcE9vUHZCYlRaUk1ZbDhBSWtuRHV5cW9KM2ROb1Jr?=
 =?utf-8?B?QVBpbm5DQ3Nic1RMaWRQNjVERUVmMHg5ViswNy90Y20vaDZGUUhWVEQ1Rm1k?=
 =?utf-8?B?ZUdRclByYWxmVWtHMzdQanlyN0RGNWpLak00VlgzVXdadHo1RVI4LzJNWlVW?=
 =?utf-8?B?bEdScmtKOHA2dGh6K0ZWeWU4cm13T0NRMWJYSnNKRkhvL2J3V3NYL1R0cUVt?=
 =?utf-8?B?OTkyMStwenVQd1BvYjlsaFRtcE4vc1A3QVZqdTVrM3M2WkFmalpQVGg4bXlE?=
 =?utf-8?B?S0l3aC9LbGoyRGJrakhoZTd1UFRLbTlic3FIZzZ3eVY4R0pQdThoNE13c09K?=
 =?utf-8?B?RTM3dmdNVjU5c2xsaWVvRElVdEMrVFpDTnlpSWV4cEJVcDBWOEw2NVVaSHFR?=
 =?utf-8?B?NnhGYThlZUdMRFh3YnpPU3lIWVJvYnQwOFdjZGxicS9nckxDUTJBS2VPRW5L?=
 =?utf-8?B?b2h2TE96a0tHOGRzbktISzZ2ZkIrTXNSS3FRUmpwbDVzSkgvTW80cU5aRDcr?=
 =?utf-8?Q?tsSz3vfyZp7N0abs=3D?=
X-Exchange-RoutingPolicyChecked: MJu4KTPDu4qaeCyysVZtf+JXHdkQcyXy9nkvyU8ewNFKr2G9XCSIb6Af8HqpLp1IFyAMBnOs8lmcU/im3RfBByMdDUzNmznO3oxi0Tjd7OVPOSa7OC/WQDYeWaRO9JG6WJi3+9UmyxU+WfQ3LOMGmdFNbGrGFPGM5/cdx9cQhYdmFgDg2zlSlXaUbKAu+DvJ+hHbdOZ7plSIbnXy1F4iCHGYNEqmj9siHPwv1tu5Gim2gUs2VQiW4U3UZhlqmRqF6aJTShPFomWhd6MMIyDPCR/iF3FabLbPro27EvEjGlBgFtadjQ6oIDDP4pqt74bdjtN1xhJL1MffKO/BX+PH9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 19ff1494-2a04-48d8-d95a-08df509dcc79
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:57:58.2286 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qloPf07lo0klEaCObkM/cmMigowFFE3KOkQdqwUtDoCKJlX7vM2M6XaUlVN0ocqWx86dsltmVkU2+uA3meNCgSk3IM/EXeu0pbgI6jgnTbM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB423842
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



On 12/1/2026 10:45 PM, Varun Gupta wrote:
> From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
>
> Wa_14028597154 requires enabling the dedicated GuC workaround KLV
> (GUC_WA_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64) when
> multi-queue is enabled.
>
> Add the KLV definition and enable it in the GuC ADS workaround list on
> GuC 70.81 or newer.
>
> Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> Signed-off-by: Varun Gupta <varun.gupta@intel.com>
> ---
>   drivers/gpu/drm/xe/abi/guc_klvs_abi.h |  1 +
>   drivers/gpu/drm/xe/xe_guc_ads.c       | 12 ++++++++++++
>   2 files changed, 13 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> index 4103de0b1c97..37ae08849ccb 100644
> --- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> @@ -513,6 +513,7 @@ enum  {
>    */
>   enum xe_guc_klv_ids {
>   	GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE						= 0x5001,
> +	GUC_WA_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64			= 0x5002,

This is weirdly marked as a feature KLV in GuC and not a WA KLV (which 
is why it starts with 0x5 instead of 0x9), so the define should start 
with GUC_FEATURE_* to match the GuC specs.
With that:

Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Daniele

>   	GUC_WORKAROUND_KLV_BLOCK_INTERRUPTS_WHEN_MGSR_BLOCKED				= 0x9002,
>   	GUC_WORKAROUND_KLV_DISABLE_PSMI_INTERRUPTS_AT_C6_ENTRY_RESTORE_AT_EXIT		= 0x9004,
>   	GUC_WORKAROUND_KLV_ID_GAM_PFQ_SHADOW_TAIL_POLLING				= 0x9005,
> diff --git a/drivers/gpu/drm/xe/xe_guc_ads.c b/drivers/gpu/drm/xe/xe_guc_ads.c
> index f333480f94e5..4948281219f3 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ads.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ads.c
> @@ -413,6 +413,18 @@ static void guc_waklv_init(struct xe_guc_ads *ads)
>   				 GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE);
>   	}
>   
> +	/* Wa_14028597154: implemented by the GuC, only needed if multi-queue can be used */
> +	if (XE_GT_WA(gt, 14028597154) && xe_gt_has_multi_queue(gt)) {
> +		if (GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 81)) {
> +			u32 data = 1;
> +
> +			guc_waklv_enable(ads, &data, 1, &offset, &remain,
> +					 GUC_WA_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64);
> +		} else {
> +			xe_gt_info(gt, "Wa_14028597154 needs GuC 70.81 or greater\n");
> +		}
> +	}
> +
>   	size = guc_ads_waklv_size(ads) - remain;
>   	if (!size)
>   		return;

