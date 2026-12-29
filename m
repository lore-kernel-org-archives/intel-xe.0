Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4229606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8t1sWkw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8174110E6DF;
	Tue, 29 Dec 2026 06:34:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38C6310E6DF;
 Tue, 29 Dec 2026 06:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798526072; x=1830062072;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=lT1TjAyjBpba6CXhSh4oMCyY/e4ywmv6h6+jgTGfl0w=;
 b=L8t1sWkwfmQc9DDytLk5jN2Hx2rsGO0ceCWBmW9/MFr4g2QxSWtzgf9E
 +zh9lAChUb1/gJvh7xpg5BDfIo8FtbUBpgdG2qj6ZS0uf6kir+WSh1w3/
 Xe+wx2v7dh0iNaDi+jwkbi44Zds9H7pMvZR00bAIH1OvOWlaoNMqbGVr5
 GLIjH+Zbl+dEKczz6XwJ99REmwN+MQJ5fExSibrVM7dDo8B9SB3G6lAfG
 DdGWmRFnjZETLVtUAygORIsNK2nXbkZGLBE83IfsnKlpq2MomW1HfJYxy
 w4BMoMdhGm+f2qsRy94KhZVShJmUoe9kcKPXtb/AbnX5/lCwQ1lj4nRhw w==;
X-CSE-ConnectionGUID: WDmi/ZI5TWSBBEOfWPPExA==
X-CSE-MsgGUID: ywvUjALKQ5Ok2Cjz68TFDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="370516"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="370516"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:34:32 -0800
X-CSE-ConnectionGUID: 7BH08T7RQOmDcGFb9rpp6A==
X-CSE-MsgGUID: w9j5tvVRQ1iMoeb0VtzqDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17212800"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:34:32 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:34:31 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:34:31 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.30) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:34:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WTc0Kr/nFLZH3MKxD1w7K3cv6N87Unzr9FhX2a58Ta6uvENhdme5WTcqLkvAu8VAPs12Rsx7JzVr+GcTJr43VH1Ut0h3xrXsqaB704AZjRCVUHMzqFdeANBXO4odPxAWTSqNIVhXLa/ZzvG+Ikv7VNDPSLN4R0pIqzqTqKY7nei0Y+1DsoIuKuLSUtK6LfITWaHPgmyQ+ePVgMFk7yipk1999p0aPjETbfV103q6e0wuiBpX80Wr4cPpOgi5WsSaC4PHGbDFiBKVPXeVigDqnd1p6SEmLDttF3pNmRzxesXNnEidDuTIE820ofVkk1pFHOcBDaHjmn2n33A6yGs+MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4giyBF4g/qM/cFRAYDGt+vI0sVWwGrxKql8ldAsdRtk=;
 b=UgcwGgPy+vDCakQ6ei0DGPXqUxM94DgHQcV8wAianPQYYntafJM9/vSdubQGMZ/ULv80Ayj1Gohmb8d6BVMWx92ijgh10oqgoUBeMi6GpN7Wxj5jFdFbE14CHSW0E4jRA9I3JJot/B/riDgCt0C/T/Va7yc7TTCLTRzIAadHR6SagNCuyHYevziXIfw7haPER2UikMOTBD6HHiP65+K0H5skRWi6ykIncHKIsR6FZXtM35XW1mTstR+e7DO7/n/NSltZ2NsQJAhkhZFgYWju5J2rURGjfhX3PuXXBw7zD3JZfU7fYGTTvGrvr8d60Vp0zRyE4uhLXijL6tbvlZ78qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by CY8PR11MB6892.namprd11.prod.outlook.com
 (2603:10b6:930:5b::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:34:28 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:34:28 +0000
Message-ID: <3419ae0e-5e59-4412-be60-69c8e9db90a3@intel.com>
Date: Tue, 29 Dec 2026 12:04:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 14/16] drm/i915/dp: Apply the MSA WA to the Data M/N
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-15-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-15-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0105.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::7) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|CY8PR11MB6892:EE_
X-MS-Office365-Filtering-Correlation-Id: bf656790-c386-4197-84aa-08df6575ca0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|261026121527099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: WICw/66tHDgEUKC5cMsrgrB+CEFiApoS21J1z+t/iSQ8sRZhMGy9zaGajRTDb4azIFaUkup/wa5XrcTiq7wDSTVwRogQ6nFWlm/6JFZ2d2sJoqYFVTS0GxHT08ZZu8bdPuXkUVKwgHDihjQ1K22irWkHuoaX3JmYE7CW3kQp+OqcJE6NYoG6KQUy+WAwPD55j42+Ex03RJErOPrNS/rnnWTpj2DcAHjr0jpozue4mCVaeslp2eYWqlna1itBOc8kSSz08JZCM6JfkwSqvBRw4bUoW2HUBtCZjG1tJJti+hrTrR9+lJf2vcI1Q/Q1YcKbzsvfWbMpk3gbgxVciS1kBWgdcUTBaaMM7AR8vl4SvAvqDRUlbgysEq476vsFTOojbLvZtjK7vp7Znm9Z9ZPRIbc6XUakM7k7Y2b3jwD805uV+DiFuC+Qm5nWnXAM8yEdoiMs7G+9USONYhtrb3FmLxvBiJ28s55k/UxUWqZieDQuu4ymJop6Cxik6l7MpBTVz5oS+8LecUoGIBcnPmAaHVNnOIouw8aMhGr1qQJJ5ZuQUA1KRocC4ZhZgiuEHacMM7l9RcZnKnLUZl8OVRlaf5RXCj45uh8tZgo5WogeSP1WnwCvCr816sSXi0q1iWEiItFFLIGqUDVvnZZJ0X9dPr84WtIBUnyD+a781S3oY64=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RUpKS3JQRUd0Q1Izd3RTWmRrUU5VTXFxNWtOenE2NVhiYUMwUWNqREt2b0Rt?=
 =?utf-8?B?S0xuZzNsdXZ3NVZTL1Nxd2piY3M3YU1raHJHYmVvVzIrNkttbzZBeEFBMlh5?=
 =?utf-8?B?Sk5MNG5QbHdCS0FMS3lrVlRNRE9CZzI2dE9mbWlhVzAvMkQ3N01DZUlHQ3hM?=
 =?utf-8?B?SUczaGU3T1I1NGJyRXpLUy9SWm9sNEpKSWIrSWp3Nm43M2dZTzNWc2NlZVZF?=
 =?utf-8?B?dXdHbnVkTHkxVXQzRDNpQnZ6dzNTSkJqVmNrS1AyNTg1NW1iaE5meVJPdzlB?=
 =?utf-8?B?ajdXQjhVdGNuSTVTcnNTdFF3M1JweVFFcG5rR1JYKzB2MHY2c2dkbGZSbGs1?=
 =?utf-8?B?di9rdXlnTEx4SFR2U1NiZ2Jtc1dQV3NaRVE1SE5GNkI1S1ppVmlmVVNVUXYz?=
 =?utf-8?B?amZ6L3RzMXRWMFhZNVVaeFp3TEc0cGFkWTZEb08yVGFTdHdaZzY4ekJmVUwy?=
 =?utf-8?B?aW9XanFiSjRHbjd3OFdVS2UvUENqZTVnV2JYcnQ4dGZQYzZ1cktHaEduODdu?=
 =?utf-8?B?ZnRzVzkyeCtRTmRJNTNBZFFuaXIvYWpIY0wxQW45eEFMclVkNGdCM0lvT2Zy?=
 =?utf-8?B?WlUzckdIRldmYkhEaGZqYjNHSnVIaXNjWWFVVk4xZytOYTJOMEIxUVdJOTY4?=
 =?utf-8?B?eDE0MmdhVUZXR0FtNDJsSzdWQXpYd1lBV3ZLbmdtK2pTVjlhRlRsdUl0S1U3?=
 =?utf-8?B?dE1ZbEZQamFFVW1CdkV5M1BwaVFLbnl3Q0t5YjFwTS85ZHJTQ285VXo1Y2U2?=
 =?utf-8?B?SXJNaE50Tm03eFhjK1Jic3pQZ2NHcDNzRlZ3TUNBZnN6MnM3RmJVNUtqVklE?=
 =?utf-8?B?ZFF2ckVGZ1ZNa0ZER250S3BSbGNwRzEyemx6QjM5MUpkam5PTWJ4UDFreW9l?=
 =?utf-8?B?Tys1cWNBNlI4TzF0K3ZPWkFwMUYwVmNhcWZpUHZHVHhsbXUxTVl6TmJ4TUpP?=
 =?utf-8?B?VkRpeTVVbkhaRFRaR3AxcjhKbmp4c3hlV3V3bUdINE1QRjMxZ1JBOW5CM2Ft?=
 =?utf-8?B?bUR5M2tEUzVFeGpaWmJoOEdZUEtDR2pHT09VaktSbWF4UENjOTYzbTBPa0ZD?=
 =?utf-8?B?Zy8xYVE2MkkrYnJ6NVZrNTBrTVhNaTRtY2lFQjNwalA2Tm91T1hFak1ubWxK?=
 =?utf-8?B?alFyT1R3aTZFVGNYdVNVK2lQQWdyeitzeXJXbFplNDFOZDQ4MTd5emhnWDRp?=
 =?utf-8?B?OU5TQ0tHTWNxYTFXVkhVUXRQWUFsMzF0bk12UU1ZaCszbm44WlFlVTRPMlhG?=
 =?utf-8?B?YWJsc2ViTGVUcmJycEtaRDQrQkw0VEJrcVUxUkdFWXJPUzNNSVZ1dUllK2ta?=
 =?utf-8?B?S0YyR2VyY2VFSThqang4dEhwQzdyZWpvNUlLOXY1SUt0TzJQZFFURjdUcVFu?=
 =?utf-8?B?UnNMc0tPSkExU1JKWEwwNjd3d0RIV0Q0NW1NblVLZ09lK2JRWWo4OXB1M0ZR?=
 =?utf-8?B?b0ZxaEZCcFU4Y2tEbzArZFpKWldaZlpadjdLR2R3UGh5VDNwWGJ6K1Iza3l2?=
 =?utf-8?B?aVhVSEV3dVRxeHBxVVc1dnlYdllOZW40M0MwUzVHbkZPSTFLMWgwVWpic1hy?=
 =?utf-8?B?ZUR5clNGeWpScStFQ28zMG81d1dKR3VwQnpSdFlyQllXeXpUYThaNUQzWWYr?=
 =?utf-8?B?UWNaYkJJTEkzV0ZxR2JjZmx5Y1g2Z3g5b2ZqSW53L2hmUXBoaHNjcnNYRlR5?=
 =?utf-8?B?NEJrMVpDdDF5TkREbzVKQ3NLYTRyRzFpeGkxZDZjM21xTTBxVVJWNGZJRkV4?=
 =?utf-8?B?OHFjQitKc25SdjRHek1SNHFVWXFvZUE3VEhLNWZWbHA3MlhGR1M0dHV3R05t?=
 =?utf-8?B?SytBMlRDMUV5dnNPZnlnQi9ocHNTOHBtREJ3Z09EMXUzcXRjSEFDQzRxeXVr?=
 =?utf-8?B?c2g2MXRmZSs1aUFOQnFUT2ZvRFh4ZjBHTUNENnpsRXcveDRscEFGUmxuZHVs?=
 =?utf-8?B?VWw2OUp5UXBkZXdrcS9ET0RXSlE1TDgrcVUrQ04vSWQ1VkJkSk53Nm0yN0JV?=
 =?utf-8?B?cHJBa1B0b0sxcGRqVmxValBYU2IxS0FrYkJoejMzQzJLWFBuVGRXa0xzdnZ1?=
 =?utf-8?B?ampaNXBOZUhML0FSS2hSdEJHN0R0SVNtSEFZWkdqdjA2d2E1ZG1NL1RTRFpu?=
 =?utf-8?B?ajY5MGdoeDFGWjlQYnRGYThnVmpVSHdIeDhKbnBNMU53T1hYcFpjcmx4SFM5?=
 =?utf-8?B?dHJTYVJKdk1menlIRlpvRXpOWlZQOC9YV1QrTlp0RHJDUWd6YmNsKzI0R2ty?=
 =?utf-8?B?cVJ5VHoxUEpXeGZBSWQvSnY5WUVpalRsWEJkZWJkM0QyaE1RWEtsdlp1Mmtl?=
 =?utf-8?B?M0FpRDhMUnlRMTBXL2ptUGcwQm5xWjZIUElnMzJoempXOGhSM05QdmFHaHVa?=
 =?utf-8?Q?mY8LYjMdesh+32yw=3D?=
X-Exchange-RoutingPolicyChecked: ev3ECn3jNF0pWRWxTV4TzCSnEK4o60Ja/L5YgWRdOXEMzRdRNdpKXaZC6eVFLV+rlOT3opBa+amHz+34h7/Eb/VdtIGfcDRVsYgxgVXvO/B6Nj5ELOWtr6bhNhHP6Cg2loPi5hvFyIbRqJ/D6Zh8wuP7ykeukN+Cv1G5tAglBImp4zGuRbkeToS/mevE6Paw37p9N6EMaZtE0KRAjcSjgJnpxG1QbULRs7LyI+h3eCR//gp8uQ3JxtLiAN3O2QzEfEiDgx+Tru0/s+ZV44xruRclLBTsI95NhzUPwynW6jrMoRVKedqDTtOSsrIqgK9dtOiFVnAAGsJXB9TwprOBKQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: bf656790-c386-4197-84aa-08df6575ca0e
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:34:28.8267 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lpC/H6RuT0fyQeMD/mAkJgEFcucwy4/QqJYY3v0M8CWZxlhc6IpyhF3rd4wgq8yTfPozVaN++HoCLmu5SoUYYn6Jsmq8ozEssnqwoS8Tq4o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6892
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> Adjust the Data M/N for the MSA placement WA after computing the link
> M/N values, tracking whether the end of line got shifted left, which
> requires the Audio Hblank Early adjustment.
>
> The link configuration selection skips the configurations failing the
> WA, so it is expected to pass here. The WA also requires that the Audio
> SDPs are not split, which is the case as SDP splitting is enabled only
> for 128b/132b, not affected by the WA.
>
> No functional changes, since the MSA placement WA isn't enabled yet.
>
> Bspec: 68922
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 44 +++++++++++++++++++++++++
>   1 file changed, 44 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index add53745ac10..639420569927 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1889,6 +1889,46 @@ static bool intel_dp_msa_wa_link_config_valid(struct intel_dp *intel_dp,
>   					   link_bpp_x16, dsc, &m_n) == 0;
>   }
>   
> +static int intel_dp_msa_wa_compute_config(struct intel_dp *intel_dp,
> +					  struct intel_crtc_state *crtc_state,
> +					  int link_bpp_x16)
> +{
> +	struct intel_display *display = to_intel_display(intel_dp);
> +	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
> +	struct intel_link_m_n *m_n = &crtc_state->dp_m_n;
> +	u32 data_m = m_n->data_m, data_n = m_n->data_n;
> +	int ret;
> +
> +	if (!intel_dp_msa_wa_needed(intel_dp,
> +				    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
> +				    crtc_state->port_clock) ||
> +	    !crtc_state->has_audio)
> +		return 0;
> +
> +	/*
> +	 * The WA requires the Audio SDPs not to be split, as the HW always
> +	 * finishes a split SDP right before transmitting the MSA. SDP
> +	 * splitting is enabled only with 128b/132b, which the WA doesn't
> +	 * apply to.
> +	 */
> +	drm_WARN_ON(display->drm, crtc_state->sdp_split_enable);
> +
> +	ret = intel_dp_msa_wa_compute_m_n(crtc_state, crtc_state->port_clock,
> +					  crtc_state->lane_count, link_bpp_x16,
> +					  crtc_state->dsc.compression_enable, m_n);
> +	/* The link configuration selection must have rejected such a config. */
> +	if (drm_WARN_ON(display->drm, ret))
> +		return ret;
> +
> +	drm_dbg_kms(display->drm,
> +		    "[ENCODER:%d:%s] MSA placement WA: Data M/N %u/%u -> %u/%u, end of line shifted %s\n",
> +		    encoder->base.base.id, encoder->base.name,
> +		    data_m, data_n, m_n->data_m, m_n->data_n,
> +		    m_n->msa_wa_shift_left ? "left" : "right");
> +
> +	return 0;
> +}
> +
>   /* Without an atomic state use the sink's audio capability */
>   static bool intel_dp_msa_wa_mode_needed(struct intel_dp *intel_dp,
>   					const struct intel_connector *connector,
> @@ -4485,6 +4525,10 @@ intel_dp_compute_config(struct intel_atomic_state *state,
>   				       &pipe_config->dp_m_n);
>   
>   		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
> +
> +		ret = intel_dp_msa_wa_compute_config(intel_dp, pipe_config, link_bpp_x16);
> +		if (ret)
> +			return ret;
>   	}
>   
>   	ret = intel_dp_compute_min_hblank(pipe_config, conn_state);
