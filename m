Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA397606A320
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 09:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iVgsoaCk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B5D010EDE7;
	Mon, 30 Nov 2026 09:25:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0054E10EDE7
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 09:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030696; x=1827566696;
 h=message-id:date:subject:from:to:cc:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=jkiTfGws8qCIXR24aKh7/MEUjSKQ2TOFDFzSNp0na3g=;
 b=iVgsoaCkUVZUrCHYhVZOqvGhUl43twUNM6exQKJlAnJEaL7hW1cnAAhs
 0FnWb+YXiPrx/tvcahAYXLf01doIjX9iz0iI7acMtiyAvBnb+LqLTH0hw
 3bV6lhXqDtl/AKUpaV6/b6JQlvwQ+1CY9gQMNbjq3wN8sjtMKTfdLoUWG
 XX4rZGqIIaHzyEIi+HzmoeSK5eeyKa8ravvOAzkNiHG/3dOPqAcQsdtfD
 xEPzT2fSlQ2zJcndWzbHB7merSvyIIlnNQFJoj1ozc56ngZ5TuQhnrtgP
 D13aBF/XS5jturMDRAkZXUWDs92kYUxb//+6iX0515h7XuLbnE3o3Xoj5 g==;
X-CSE-ConnectionGUID: FQjrBpU/TDizX1NUQG3pzA==
X-CSE-MsgGUID: tO+t4Sp5RACZC79OoF1Y7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4914657"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4914657"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:24:55 -0800
X-CSE-ConnectionGUID: 5I9tnGvATxSZbFRV8xs6KA==
X-CSE-MsgGUID: e2ilKEUvQfOXrFa4zR+SRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12876367"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:24:53 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:24:52 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:24:52 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.65) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:24:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uqotl+icO9kjJXNidBj4oBPb/NCxJWyOsTGkkI51CTa0LodpfNt/iLdOjz8d7Pq/WPPdL4KPp83vS0x8ycSYEhYv2BCjonzYFwldgedBrR+pHSUHB+A0692Rhwt8dODZMZ/FV/rfqkohHIQloqORfiJEsiAj+wj6JGS57X4D0XZmhCicPdJHO6Ra42rcxqPzzyiheA4AAuvSNBW9WaMecX7RN++VWpabORKpg08rp92zZ9TGm9DWTDcLzlWX1A6wMMcLEysBKTsbPQgZd6E1NnV/Olq1jby06qA6JxoSzmCygHe9Z+pmn94Rx/ygGKaLnLpkhvg/ZgqioGlpkl1hNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jkiTfGws8qCIXR24aKh7/MEUjSKQ2TOFDFzSNp0na3g=;
 b=uvTArk9WJ1lDH8oWkJRTPuVnhaWceEQfklnrEDpxD3h17n8OcgDShaS0RgQHRn35KEA2iI2tY5Xi9sOLxBrO4U3lpdP29dYME+9VHGzfp1rVXhfmQK1ZGSDKX1moT1XW9a439xaYDBha60hWVYLgCDlzpw2wq+tetF2WI3CzXSyVW10ZVBtk3UgmHFv04AJYkyP3SJA4U08V60jsZ/4TOMQKBEpBB2+p5nF+WV4aMOrxU6SuM1owYSnDloZsGKzHkh15aAfkkg39dMKLXfraKK5I6yiJRVlfEfc2Ndx+ZNp8q4TsKVnt92Py7T5U8ff1yR+OFuUMkFOoxNWkn+1dxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN0PR11MB5709.namprd11.prod.outlook.com (2603:10b6:408:148::6)
 by SJ5PPF8AFAE74CF.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::841) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:24:50 +0000
Received: from BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c]) by BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 09:24:49 +0000
Message-ID: <764028c2-d0f3-4d56-9a85-a2ee440f5b7a@intel.com>
Date: Mon, 30 Nov 2026 14:54:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V3 1/3] drm/xe/vram: add decay-based reinstatement of
 soft-offlined VRAM pages
From: "Yadav, Arvind" <arvind.yadav@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <himal.prasad.ghimiray@intel.com>, <matthew.brost@intel.com>
References: <20261126104552.3890797-5-tejas.upadhyay@intel.com>
 <20261126104552.3890797-6-tejas.upadhyay@intel.com>
 <158dae12-29ea-4b74-be54-48bbe4d35aff@intel.com>
Content-Language: en-US
In-Reply-To: <158dae12-29ea-4b74-be54-48bbe4d35aff@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0034.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:17a::11) To BN0PR11MB5709.namprd11.prod.outlook.com
 (2603:10b6:408:148::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR11MB5709:EE_|SJ5PPF8AFAE74CF:EE_
X-MS-Office365-Filtering-Correlation-Id: 645fa1b8-5106-4dcf-3789-08df4ec3c7fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|6133799003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|22082099003|18002099003|10067099003|56012099006|11063799006|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: xp18KRSl3ncNrtpaRl9udU4oJRn+bU3JKMxIwWS7ja/rP2b89ftZ5LcEHKGB3UgoHdMRGtp6N0br6O0BFB2hTAiQQgzJQM/omiMH2HnRiGLUtE44o8Pe3K2dzd8SntNGjhso0rEsgokATGowjXwtAufsUBn5qqnlItB/WpxAxyr+ImJFA5encZtBCKgF+Xm9JIYb0VyCrCN9PAwTZVAmcgTzLVb+TKPKi5t80HApo6nWrklbFTaWDP5QJvGvm0E2ffaBvJ7VCPpYe+f6MT7PYtw+ZayICNcYuiZSm0xEA/YJ8ln2iU5CYD0vAckmSJl9R7VZI8X7g6EiqIWPBNT5PwetnIVmGd0T3+DCRCO1YB6X7Uy5Kh7+IGuUiNbBRvDT2JbC0bViBIhuXNMLD1kF+lf3R92d3B5cx0Xe0L2dvlHs+Kjko1J2dxBfTm+gPvigdXueWjPrCWjyXoE9sqHCGKWG/qnklCRokgVMk/gkxhKbdQw3JEW0s/0BxLPetv4XCmGSBwLGIaf9FMIQ/qs0objbhTLsCq/XIo8jhQizkTLXUoGBLpVdH3VtX42tTPu9OG63xynWKvMBQnwhckyqxIgfrvHRAWJyhExdLrpHPS5GxEKUBj2KFFffYl4l5pVU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR11MB5709.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(6133799003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QlRONVhsZ25Zc1pOV1lqT3FLTkNJc1lEU3RQdWZaUUVJSW14Zm1HLzdBTmpi?=
 =?utf-8?B?V2hIM0pRcGMwLzBFMTh2QVh0VStVUlJEeFArdmo4NTI2K1lYZk50dnViS1JH?=
 =?utf-8?B?NFB5T0RpRytlS0ZvRzNlNndVWDJkN1NGMEhYZ0lxNldiQXNYN24xVTNDQTk0?=
 =?utf-8?B?UVNkQ2svd2VZdEhlbklaRStyMTlPZXA5amF4Q29adkI3MzlFOEhMd2twS01t?=
 =?utf-8?B?VEFSWTQ3dE83bFpuRFY1Rm5vbGE1OEFyenBUVis2anZhdWxLZ1JOL1RTOEQ5?=
 =?utf-8?B?dkErMTVOc2hGM0dCYVZGcXBTek40T3NxWXg4b2hlMnYwdUZTazcrekljTzR6?=
 =?utf-8?B?bkZDSFhCaHh2YVd0MXpaVlZvWXZSYUhEbk5ndDFjRk9EczFUWmc2ZFdXNGVN?=
 =?utf-8?B?U2dMTlFwUG1iTVM1VXN4cldDcFRwUmdVUXBITEIwejNiQTFGeHRIdGt0UmxJ?=
 =?utf-8?B?WGFKM2MvMWsyemh2UExVQUtHVVl4K0lMWlFWclFxaXFFUmNQS2w4QWFBVHNZ?=
 =?utf-8?B?Zm8vVWFXcFJTWGtvSkhLNTNkeUlrWW9sVVMrdFFNN2tUMm9yZkNSRWlEZDQy?=
 =?utf-8?B?TEptZWxtU25CK1VDb3NvUFcrdXVidlVaRk12TCtvbyt2cXhXYmo5QS9Mek1R?=
 =?utf-8?B?bzNEaUt0anppRnhyTVNhblpra1gxa1Z6bUNOUTRWbWJ5VEdmR3Z1eHN5OFYv?=
 =?utf-8?B?ZWpISU4wSW45SEE4MHY2aTFpOVNFTm5ydDgzZFR0S3oyR0ovQWZMZFRoVkZ0?=
 =?utf-8?B?VWduVkFhRmdzdHh3ek5TTXR0U09iWjBkTVNvSFRjWFpJRDRxRGVlMUp6VGdL?=
 =?utf-8?B?MnJmd01iSldabzRjVGlpOXdXYmhRVkxkWW4xb3hqRFFzUlUrQnA2V3MyRXlV?=
 =?utf-8?B?bzl1Rk8xdkJSYUIrTVdWd2VDK0t2UGhibXVENFUxc0o1UTByQVRKNUN1UVlJ?=
 =?utf-8?B?Z0YrTFRyQ1Myd1lhL09UclRnUWd1RlBYRnZQOGtCVXFEV0tSZW1UbVRrZ0Vw?=
 =?utf-8?B?bGhKY2ZLYTV4MkVoOW5hT3NXR2FaUDNZQlZPMTJ2aFByQStaRnN4NU83NlRZ?=
 =?utf-8?B?RDFqRXZCOTdwbnozbmtTZFJkVVQ4WEtEa2hIanMvNE5FcTI4RldhM1dpNnF0?=
 =?utf-8?B?dHpCaHpwSGZkT3pzb3hHeHRoSkVNeFd1dkpGbi9FVGdGbkZHcmdaSGc5aWl5?=
 =?utf-8?B?Tk9Pa2hscFo0T25JOXhBZ0EvbEIvencxU0xvQXJhQk9KNDRKcGFWeFhnRjNB?=
 =?utf-8?B?eThrNVlWV1FHbE5hMUxaemxTRUxURGJoclhEV1BGVUhwcUY2VWs2VnRlaVd0?=
 =?utf-8?B?QkhtOGg1c1dRODRKMTNXdzhFc0N3aTM4RjhXNDBtZnNhUkttaWllZmd6cjRn?=
 =?utf-8?B?cDZXY3NsZTNSNERpYlAybGhob2trUWtFTmFkWXU5dXdYaW9xcTJWS2pCOGRH?=
 =?utf-8?B?V1JueGpoYUhwTmJOWTJodHREY1Arc3h1U0ZrMGVlRmRMbGJ0ZzdpR0N3Wlha?=
 =?utf-8?B?REhQMFMyVk5tT24yZEd1RS9lREh3Z3NzWHpjZVZhaXlGbGpwaHE5OGl6M29F?=
 =?utf-8?B?YVZudTVvVHpyazRxMEppZmdMa25FM3JxVXVQL1ZnZzN5eGEwOHhDUzJKQlMr?=
 =?utf-8?B?QU9EbkhxN1VHQlJjbUU2SzhmRUpYTWZiWjkvaWU3aHhtaUFKc1dCck9HRVJ4?=
 =?utf-8?B?RmVHWjk5Q0IrSHVRVkRnTUtLVVMwWTJXY2huakRVZjVZNzRmaEtJVzJJdUtX?=
 =?utf-8?B?YkhVTUc5ZjRhVFF6Z3dCWGtqQ2JvcjIwV1k2UnZHYW94VmxsMVRucnNzZHpC?=
 =?utf-8?B?a2hseGQ5Z3ROOUcvMERYZ2drTWh1eG5iYU5ZNzJrZmdVNVpaRmlGSGV1M1Ur?=
 =?utf-8?B?Mko5MTVDbk9wUWJqRnBSRm5JWFNXMnJSaDVVTmNQSTk4eDJJNU1qUkRxcGVo?=
 =?utf-8?B?YWFjOXlRZUVzWW9KWi96czhrWU5LZjlYVjBXU3NNZFBjWm1meFBEZ1U4OWM1?=
 =?utf-8?B?aFYwQlV5V3JEbkxUWDRNcFZtcW5uYjI1djNjMlJDdWVnNUxkSzZiclBQSHVE?=
 =?utf-8?B?UU1XeDVINHlRVjJtVWMxc0N1TWxEN25sVGY2SEpGb2tqeHNuS29SS0V3Qzdl?=
 =?utf-8?B?RFpmdXhsbkRRa2s4ZEszWkNvalZOajNuRG1ieFk1OVAyU1FoZ1hacDBuWUNX?=
 =?utf-8?B?YzFiZnJvcm85dWhDNlJISFhVRGhQZmJRQXN6ek5UWk9JdC9SRlUvS3g4dVpD?=
 =?utf-8?B?OWtldFNkcGF1Y1RFK1lTbHdyY2w2MFloZ3dnTXJWTmIzWDRPOHZDTC9KWEVB?=
 =?utf-8?B?eFJmOWs4Y3FBNXZUVy9RNmp4Z1laZVVvUmZ4aUVPL0JwT1lRcnJJZz09?=
X-Exchange-RoutingPolicyChecked: QI9fqaq94dkrm0oCfdtgBVApbM36ERuje24yP02ZVjEDH8JjSYvdLqH+RJDxRDaajr3+6PlkgNUoBtegcw6vUY7rrm9ugiihact6qpPERvv6VKx7ulQaIj/Zur6F2MAS3ODQDR/TjWn+hIjHqyzA/GJ7VUkNSif/GIfH9k5e4Eoa01M0mBf9Qx8nV6lMbYkydin66xDsNi/58okjxUZg+lWfhCTmg3lV2jJqUWkZGDaEDfhZXTU9qT5k6x+FYIRGuJHhNAFA47LqRn+Cq1kglupn7XMQ3mS/0idWRxRH06Zy7uQEESKKWBc1UOGyplvGqIq32tJJi2AFZd2N7XwZtQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 645fa1b8-5106-4dcf-3789-08df4ec3c7fb
X-MS-Exchange-CrossTenant-AuthSource: BN0PR11MB5709.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:24:49.5186 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UrMG2ZrPfS7bLgP6lrGecwXzQrfxTGid+htTNesvzp65E6FruJZr4JQydjCo8SCDknBbgZNWRSsNg9CvP0TEyQ==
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


On 30-11-2026 14:44, Yadav, Arvind wrote:
>
> On 26-11-2026 16:15, Tejas Upadhyay wrote:
>> The existing bad-page flow soft-offlines a VRAM page on the first HW
>> report and promotes it to a permanent (hard) retirement on the second
>> report at the same address. Once soft-offlined a page stays offline
>> forever, which over-punishes transient DBE errors: a single hit caused
>> by a one-off environmental disturbance keeps the page reserved until
>> the next reboot / probe.
>>
>> This change adds a per VRAM-manager decay timer so that a SOFT-offlined
>> page is automatically reinstated after the configured decay window
>> (default 24 hours) of no further reports at that address. HARD-offlined
>> pages continue to be permanent.
>>
>> Also adds the xe_page_offline_mode enum (SOFT/HARD) and per-entry mode
>> tracking with SOFT->HARD promotion on second hit at the same address.
>>
>> Configuration via configfs bad_page_decay_secs (default 86400, 0 
>> disables).
>>
>> IGT coverage:
>> https://patchwork.freedesktop.org/patch/765064/
>>
>> v3:
>> - Arm decay_gc_work when a queued (previously busy) page is promoted
>>    to offlined in xe_ttm_vram_retry_queued_pages(), not just on the
>>    immediate-offline path (review comment).
>> - Also promote queued_pages entries SOFT->HARD on a repeat fault,
>>    mirroring the offlined_pages promotion (review comment).
>> - Fix xe_ttm_vram_decay_gc_period() so the 60s floor clamp can never
>>    push the poll period above the configured decay interval itself
>>    (review comment).
>
>
> LGTM.
> Reviewed-by: Arvind Yadav <arvind.yadav@intel.com>
>
>>
>> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_configfs.c           | 55 +++++++++++++++
>>   drivers/gpu/drm/xe/xe_configfs.h           |  1 +
>>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.c       | 80 +++++++++++++++++++++-
>>   drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h | 16 +++++
>>   4 files changed, 150 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_configfs.c 
>> b/drivers/gpu/drm/xe/xe_configfs.c
>> index 801b22fe3c36..7133e69d790e 100644
>> --- a/drivers/gpu/drm/xe/xe_configfs.c
>> +++ b/drivers/gpu/drm/xe/xe_configfs.c
>> @@ -313,6 +313,7 @@ struct xe_config_group_device {
>>           bool enable_psmi;
>>           bool enable_multi_queue;
>>           bool disable_vram_page_offline;
>> +        u32 bad_page_decay_secs;
>>           struct {
>>               unsigned int max_vfs;
>>               bool admin_only_pf;
>> @@ -336,6 +337,7 @@ static const struct xe_config_device 
>> device_defaults = {
>>       .enable_psmi = false,
>>       .enable_multi_queue = true,
>>       .disable_vram_page_offline = false,
>> +    .bad_page_decay_secs = 24 * 60 * 60,
>>       .sriov = {
>>           .max_vfs = XE_DEFAULT_MAX_VFS,
>>           .admin_only_pf = XE_DEFAULT_ADMIN_ONLY_PF,
>> @@ -737,6 +739,36 @@ static ssize_t 
>> disable_vram_page_offline_store(struct config_item *item,
>>       return len;
>>   }
>>   +static ssize_t bad_page_decay_secs_show(struct config_item *item, 
>> char *page)
>> +{
>> +    struct xe_config_group_device *dev = 
>> to_xe_config_group_device(item);
>> +
>> +    return sprintf(page, "%u\n", dev->config.bad_page_decay_secs);
>> +}
>> +
>> +static ssize_t bad_page_decay_secs_store(struct config_item *item,
>> +                     const char *page, size_t len)
>> +{
>> +    struct xe_config_group_device *dev = 
>> to_xe_config_group_device(item);
>> +    u32 val;
>> +    int ret;
>> +
>> +    ret = kstrtou32(page, 0, &val);
>> +    if (ret)
>> +        return ret;
>> +
>> +    if (val > jiffies_to_msecs(MAX_JIFFY_OFFSET) / 1000)


val is already in seconds. Can we compare it directly with 
MAX_JIFFY_OFFSET / HZ?  Converting the limit to milliseconds first can 
make it too small and it could reject valid timeouts. When converting 
val to jiffies, We can use (unsigned long)val * HZ to avoid 32-bit overflow.

Thanks,
Arvind.

>> +        return -EINVAL;
>> +
>> +    guard(mutex)(&dev->lock);
>> +    if (is_bound(dev))
>> +        return -EBUSY;
>> +
>> +    dev->config.bad_page_decay_secs = val;
>> +
>> +    return len;
>> +}
>> +
>>   static bool wa_bb_read_advance(bool dereference, char **p,
>>                      const char *append, size_t len,
>>                      size_t *max_size)
>> @@ -978,6 +1010,7 @@ CONFIGFS_ATTR(, enable_multi_queue);
>>   CONFIGFS_ATTR(, migrate_ulls_period_ms);
>>   CONFIGFS_ATTR(, enable_psmi);
>>   CONFIGFS_ATTR(, disable_vram_page_offline);
>> +CONFIGFS_ATTR(, bad_page_decay_secs);
>>   CONFIGFS_ATTR(, engines_allowed);
>>   CONFIGFS_ATTR(, gt_types_allowed);
>>   CONFIGFS_ATTR(, survivability_mode);
>> @@ -990,6 +1023,7 @@ static struct configfs_attribute 
>> *xe_config_device_attrs[] = {
>>       &attr_migrate_ulls_period_ms,
>>       &attr_enable_psmi,
>>       &attr_disable_vram_page_offline,
>> +    &attr_bad_page_decay_secs,
>>       &attr_engines_allowed,
>>       &attr_gt_types_allowed,
>>       &attr_survivability_mode,
>> @@ -1279,6 +1313,7 @@ static void dump_custom_dev_config(struct 
>> pci_dev *pdev,
>>       PRI_CUSTOM_ATTR("%d", enable_multi_queue);
>>       PRI_CUSTOM_ATTR("%d", enable_psmi);
>>       PRI_CUSTOM_ATTR("%d", disable_vram_page_offline);
>> +    PRI_CUSTOM_ATTR("%u", bad_page_decay_secs);
>>       PRI_CUSTOM_ATTR("%d", survivability_mode);
>>       PRI_CUSTOM_ATTR("%d", force_ocode_load);
>>       PRI_CUSTOM_ATTR("%u", sriov.admin_only_pf);
>> @@ -1485,6 +1520,26 @@ bool 
>> xe_configfs_get_disable_vram_page_offline(struct pci_dev *pdev)
>>       return ret;
>>   }
>>   +/**
>> + * xe_configfs_get_bad_page_decay_secs - get configfs 
>> bad_page_decay_secs setting
>> + * @pdev: pci device
>> + *
>> + * Return: bad_page_decay_secs setting in configfs
>> + */
>> +u32 xe_configfs_get_bad_page_decay_secs(struct pci_dev *pdev)
>> +{
>> +    struct xe_config_group_device *dev = 
>> find_xe_config_group_device(pdev);
>> +    u32 ret;
>> +
>> +    if (!dev)
>> +        return device_defaults.bad_page_decay_secs;
>> +
>> +    ret = dev->config.bad_page_decay_secs;
>> +    config_group_put(&dev->group);
>> +
>> +    return ret;
>> +}
>> +
>>   /**
>>    * xe_configfs_get_ctx_restore_mid_bb - get configfs 
>> ctx_restore_mid_bb setting
>>    * @pdev: pci device
>> diff --git a/drivers/gpu/drm/xe/xe_configfs.h 
>> b/drivers/gpu/drm/xe/xe_configfs.h
>> index 3f0d68bfb9c9..5dd0d1d71fd6 100644
>> --- a/drivers/gpu/drm/xe/xe_configfs.h
>> +++ b/drivers/gpu/drm/xe/xe_configfs.h
>> @@ -26,6 +26,7 @@ bool xe_configfs_get_psmi_enabled(struct pci_dev 
>> *pdev);
>>   bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev);
>>   u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev);
>>   bool xe_configfs_get_disable_vram_page_offline(struct pci_dev *pdev);
>> +u32 xe_configfs_get_bad_page_decay_secs(struct pci_dev *pdev);
>>   u32 xe_configfs_get_ctx_restore_mid_bb(struct pci_dev *pdev,
>>                          enum xe_engine_class class,
>>                          const u32 **cs);
>> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c 
>> b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
>> index 36d47de8b11b..30c3fe00c0f3 100644
>> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
>> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
>> @@ -229,6 +229,8 @@ static void xe_ttm_vram_buddy_free(struct 
>> xe_ttm_vram_mgr *mgr,
>>    *
>>    * Called with @mgr->lock held.
>>    */
>> +static unsigned long xe_ttm_vram_decay_gc_period(struct 
>> xe_ttm_vram_mgr *mgr);
>> +
>>   static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr 
>> *mgr)
>>   {
>>       struct xe_ttm_vram_offline_resource *pos, *n;
>> @@ -247,6 +249,11 @@ static void 
>> xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
>>           list_del(&pos->queued_link);
>>           ++mgr->n_offlined_pages;
>>           list_add(&pos->offlined_link, &mgr->offlined_pages);
>> +
>> +        if (pos->mode == XE_PAGE_OFFLINE_SOFT && 
>> mgr->decay_interval_jiffies &&
>> +            !delayed_work_pending(&mgr->decay_gc_work))
>> +            schedule_delayed_work(&mgr->decay_gc_work,
>> +                          xe_ttm_vram_decay_gc_period(mgr));
>>       }
>>   }
>>   @@ -355,6 +362,54 @@ static const struct ttm_resource_manager_func 
>> xe_ttm_vram_mgr_func = {
>>       .debug    = xe_ttm_vram_mgr_debug
>>   };
>>   +static unsigned long xe_ttm_vram_decay_gc_period(struct 
>> xe_ttm_vram_mgr *mgr)
>> +{
>> +    unsigned long decay = mgr->decay_interval_jiffies;
>> +    unsigned long period = decay / 8;
>> +    unsigned long floor = msecs_to_jiffies(60 * 1000);
>> +
>> +    /* Never poll less often than the configured decay itself. */
>> +    if (period < floor)
>> +        period = min(floor, decay);
>> +    return period;
>> +}
>> +
>> +static void xe_ttm_vram_decay_gc_worker(struct work_struct *work)
>> +{
>> +    struct xe_ttm_vram_mgr *mgr = container_of(to_delayed_work(work),
>> +                           struct xe_ttm_vram_mgr,
>> +                           decay_gc_work);
>> +    struct xe_ttm_vram_offline_resource *pos, *n;
>> +    struct xe_device *xe = ttm_to_xe_device(mgr->manager.bdev);
>> +    unsigned long now = jiffies;
>> +    unsigned long decay;
>> +
>> +    mutex_lock(&mgr->lock);
>> +    decay = mgr->decay_interval_jiffies;
>> +    if (!decay)
>> +        goto reschedule;
>> +
>> +    list_for_each_entry_safe(pos, n, &mgr->offlined_pages, 
>> offlined_link) {
>> +        if (pos->mode != XE_PAGE_OFFLINE_SOFT)
>> +            continue;
>> +        if (!time_after(now, pos->last_seen + decay))
>> +            continue;
>> +
>> +        list_del(&pos->offlined_link);
>> +        xe_ttm_vram_buddy_free(mgr, &pos->blocks, 
>> pos->used_visible_size);
>> +        --mgr->n_offlined_pages;
>> +        drm_info(&xe->drm,
>> +             "decay: reinstated soft-offlined page 0x%llx\n",
>> +             pos->addr);
>> +        kfree(pos);
>> +    }
>> +
>> +reschedule:
>> +    schedule_delayed_work(&mgr->decay_gc_work,
>> +                  xe_ttm_vram_decay_gc_period(mgr));
>> +    mutex_unlock(&mgr->lock);
>> +}
>> +
>>   static const struct dmem_cgroup_ops xe_ttm_vram_mgr_dmem_ops;
>>     static int xe_ttm_vram_mgr_dmem_reclaim(struct 
>> dmem_cgroup_pool_state *pool,
>> @@ -415,6 +470,8 @@ static void xe_ttm_vram_mgr_fini(struct 
>> drm_device *dev, void *arg)
>>       struct xe_ttm_vram_mgr *mgr = arg;
>>       struct ttm_resource_manager *man = &mgr->manager;
>>   +    cancel_delayed_work_sync(&mgr->decay_gc_work);
>> +
>>       mutex_lock(&mgr->lock);
>>       xe_ttm_vram_free_bad_pages(mgr);
>>       mutex_unlock(&mgr->lock);
>> @@ -438,6 +495,7 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, 
>> struct xe_ttm_vram_mgr *mgr,
>>       struct ttm_resource_manager *man = &mgr->manager;
>>       struct dmem_cgroup_region *cg;
>>       const char *name;
>> +    u32 decay_secs;
>>       int err;
>>         man->func = &xe_ttm_vram_mgr_func;
>> @@ -447,6 +505,9 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, 
>> struct xe_ttm_vram_mgr *mgr,
>>           return err;
>>       INIT_LIST_HEAD(&mgr->offlined_pages);
>>       INIT_LIST_HEAD(&mgr->queued_pages);
>> +    INIT_DELAYED_WORK(&mgr->decay_gc_work, 
>> xe_ttm_vram_decay_gc_worker);
>> +    decay_secs = 
>> xe_configfs_get_bad_page_decay_secs(to_pci_dev(xe->drm.dev));
>> +    mgr->decay_interval_jiffies = secs_to_jiffies(decay_secs);
>>       mgr->default_page_size = default_page_size;
>>       mgr->visible_size = io_size;
>>       mgr->visible_avail = io_size;
>> @@ -725,13 +786,21 @@ static bool 
>> xe_ttm_vram_page_already_processed(struct xe_ttm_vram_mgr *mgr,
>>       lockdep_assert_held(&mgr->lock);
>>         list_for_each_entry(pos, &mgr->offlined_pages, offlined_link) {
>> -        if (pos->addr == addr)
>> +        if (pos->addr == addr) {
>> +            if (pos->mode == XE_PAGE_OFFLINE_SOFT)
>> +                pos->mode = XE_PAGE_OFFLINE_HARD;
>> +            pos->last_seen = jiffies;
>>               return true;
>> +        }
>>       }
>>         list_for_each_entry(pos, &mgr->queued_pages, queued_link) {
>> -        if (pos->addr == addr)
>> +        if (pos->addr == addr) {
>> +            if (pos->mode == XE_PAGE_OFFLINE_SOFT)
>> +                pos->mode = XE_PAGE_OFFLINE_HARD;
>> +            pos->last_seen = jiffies;
>>               return true;
>> +        }
>>       }
>>         return false;
>> @@ -804,6 +873,8 @@ static int 
>> xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>>           INIT_LIST_HEAD(&nentry->blocks);
>>           nentry->status = XE_PAGE_RESERVE_PENDING;
>>           nentry->addr = addr;
>> +        nentry->mode = XE_PAGE_OFFLINE_SOFT;
>> +        nentry->last_seen = jiffies;
>>             if (block) {
>>               pbo = xe_ttm_vram_block_owner_get(xe, block);
>> @@ -843,6 +914,11 @@ static int 
>> xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>>               }
>>               ++vram_mgr->n_offlined_pages;
>>               list_add(&nentry->offlined_link, 
>> &vram_mgr->offlined_pages);
>> +            if (vram_mgr->decay_interval_jiffies &&
>> + !delayed_work_pending(&vram_mgr->decay_gc_work)) {
>> + schedule_delayed_work(&vram_mgr->decay_gc_work,
>> + xe_ttm_vram_decay_gc_period(vram_mgr));
>> +            }
>>               return ret;
>>           }
>>       }
>> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h 
>> b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
>> index 4a2cd27a5b61..0a6d8f8c2aa8 100644
>> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
>> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
>> @@ -7,8 +7,16 @@
>>   #define _XE_TTM_VRAM_MGR_TYPES_H_
>>     #include <linux/gpu_buddy.h>
>> +#include <linux/workqueue.h>
>>   #include <drm/ttm/ttm_device.h>
>>   +#define XE_BAD_PAGE_DECAY_SECS_DEFAULT    (24 * 60 * 60)
>> +
>> +enum xe_page_offline_mode {
>> +    XE_PAGE_OFFLINE_SOFT = 0,
>> +    XE_PAGE_OFFLINE_HARD,
>> +};
>> +
>>   /**
>>    * struct xe_ttm_vram_mgr - Xe TTM VRAM manager
>>    *
>> @@ -37,6 +45,10 @@ struct xe_ttm_vram_mgr {
>>       struct mutex lock;
>>       /** @mem_type: The TTM memory type */
>>       u32 mem_type;
>> +    /** @decay_gc_work: reinstates expired soft-offlined pages */
>> +    struct delayed_work decay_gc_work;
>> +    /** @decay_interval_jiffies: soft-offline decay interval */
>> +    unsigned long decay_interval_jiffies;
>>   };
>>     /**
>> @@ -79,6 +91,10 @@ struct xe_ttm_vram_offline_resource {
>>       u64 addr;
>>       /** @status: buddy reservation status */
>>       enum xe_page_reserve_status status;
>> +    /** @mode: soft or hard offline mode */
>> +    enum xe_page_offline_mode mode;
>> +    /** @last_seen: most recent hardware report time */
>> +    unsigned long last_seen;
>>   };
>>     #endif
