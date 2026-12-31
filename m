Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5A9606A31F
	for <intel-xe@archiver.kernel.org>; Thu, 31 Dec 2026 18:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZmNiG88V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BDB810E623;
	Thu, 31 Dec 2026 18:52:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55A2E10E623
 for <intel-xe@lists.freedesktop.org>; Thu, 31 Dec 2026 18:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798743124; x=1830279124;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=xZMVW9BdYE8OG5a3vxPZIsT5AsNqdmkNjQn9hJDE5pc=;
 b=ZmNiG88VdL+SIT5ELxYLroc7L3Xu1TjcOPnNUosb4vsERI0msLKd9gKJ
 kI7Gt+V4GdjEDh1EKkiUDTAs/ji0EdoETy3kwTcXRNl4y5gpnGhe2VXmY
 rVy18gsgewdnDVYNU7mMDi1B9KoWxtYTpQq0rjnbkxB5ucItO/PJaP/fv
 ciqR7piWcVLdVFB4mZ3RGk3wCCxA+IPzyYA2YdzUEmHL8DA5+RlHizCyK
 iAT8vx+W2bf49PcwRzxbFiyOjpREm8M5rZp7o+BhuIs7/oW3439+GYKTP
 hMMle7o1e32ouJilF5j04npGUeP6YpvUzlhA/hd1jOtHN41EZYZfL1DFQ g==;
X-CSE-ConnectionGUID: nGyq+S/3RHWdFjE2/h7UBQ==
X-CSE-MsgGUID: JLKcSIreQ1qrxkZeAtEBFw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7557354"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7557354"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 10:52:03 -0800
X-CSE-ConnectionGUID: 6q+sfe3aSoqrHkZcH64DyA==
X-CSE-MsgGUID: g2l7xYBMRFuxnU6ieX1xlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="20866247"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 10:52:02 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 10:52:01 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 10:52:01 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.42) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 10:52:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=roO3HOAGp6z+bJ8aQSDwCxKKN/sqX/v3mXsN2JMbtq52Npvo4yy71ASesd9jPxLxfy/EdL/k3Wn2sNrcw7tdMihYpP87JhPosuyznYQaaLK1SD0sTA8eRPb0DI+WgDaY7QvA42fCBVRn4irbdmbpQ8VopyZYq2rmDf9yntYzl3PY1OXpMJg0ISVBtNXcnmSvHGYT7qG1LXuz9tb/kG0Z5DZgw+GU/C33C3AI0GHfB2LJr8qMoTI5decWsDniEERWVIyTsDS3wvp4YTgFEwRdqsD5tnHesj5rLswgqV72oqEbUeEvLLdNoyU5NnFTRZn9eL8C6p29qPQFQpCgpC0Y5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xZMVW9BdYE8OG5a3vxPZIsT5AsNqdmkNjQn9hJDE5pc=;
 b=x34VoAaNPnoq3Q6zQlKi8lQzPopOp0o2EcDPwnx3gFD615lI7UQC05nlrEuWEesj5SnZxCoTHy0HcIBLm7LcVObaa3+bXAo9eA3hcms5l+eJocjulhUUTI1Ob4c8B8Bo52cKmtJpAwB1lQF1chO5+yCd7xhIeMBlV5A23nuNQreZ5UMurDKxPMYrqiVXuTz0xULPaXoeliEEDCTQdU9XUTg8jp/7vw3/8MoHgAgfQqpNVOQzIdzSmblATzbewrSxaw64hT5jI6bd/oaXslnCXqVpzwnAKrkEYRKFSrDPn77Gdjsrpvoo4KEP2mHLMsMomYXpqB0D0YSvbC0cEv8QDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by IA0PR11MB7282.namprd11.prod.outlook.com (2603:10b6:208:43a::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 18:51:50 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 18:51:50 +0000
Message-ID: <2ffd94b7-b4a0-4e26-8e2c-cd157eb2daea@intel.com>
Date: Thu, 31 Dec 2026 10:51:49 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3 04/11] drm/xe/vf: Query and register VF GuC log buffer
To: "K V P, Satyanarayana" <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-17-satyanarayana.k.v.p@intel.com>
 <c02a5dfb-c5ee-4c1f-935d-b84d641e733b@intel.com>
 <c855ff30-7083-4b61-93d3-de8de44ea4bc@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <c855ff30-7083-4b61-93d3-de8de44ea4bc@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0111.namprd13.prod.outlook.com
 (2603:10b6:a03:2c5::26) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|IA0PR11MB7282:EE_
X-MS-Office365-Filtering-Correlation-Id: 351f4d51-124a-4f90-c404-08df676f2137
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261028144727099003|261102123227099003|261021123027099003|261009223027099003|261022115727099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Jy1gMIysaGW5CkI31X3qHzvYw9SLZsG6i184Xehr36YHojCT4I6VqaWBGLnE0r3DrZplQgS4O3WsNNSMwz+UyRirCwkd/xa7dFVSUjzkxVcEAxaw6um4JcHFLmZBAt5gUrREaRFeyDQtANDUNkS5i5W5+5Gz7LrzXYRAczzAf+RD9D7JBjheI0qwnr8uITpOibf7z4WcIKCw2kwn0xkZUOqJywJ0hXCdh5upYzMwiDtA2qNQe/bqBd2lF7NqppzKKHquEEGuaOmonUAMkFOS0qRf88jyXqO/b4Qjm0LNzF31Tv+eAkdoot0XsGvcKsN6RFtPI1f5m6YhhyKG14pn9gLafL+3bWF0x6hNk+meWPCB+k034xqDDxv7AQDGP+57ND40CvYKStIlSBUfsoswgqs+E+3sRYMAP38Z0HuS0Enmqm//yxlKK+zcuRp03YzOuvoVVAMNiKaJhvNj1DGSrcHShrmPU0wFG+lM06ksL2/KToOSC0//QRaQ9bIQGI2RdrBvTR2Jr4NZhASiGOuctowOFZsg7HjO6H/gx3Qt3nam/sK7PQznX5wpqlW1tnlmG3LuAEQpd+zfmrGo6m+NCvFoJjKlreSh9mSkFwh8fXzfZ0zjsXG46SNjS50zAZoH4SlEp9CaF2/Hf5H3fZV+D5aA3n8QCraUvP3+3t82mqQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261021123027099003)(261009223027099003)(261022115727099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TEFTT1l4ZlRhZUMrMTZDVHM0dHU0cWh2K1FTUVVCVklxbzRVTXhEazMrTWM5?=
 =?utf-8?B?eWNuUElXTXNHQ1VTMWN5dGVJUGg4MmlUcU1QTnNnVVpxa3B6MGxFRG8relMz?=
 =?utf-8?B?NWMzOGdpKzMyT3plZmQxZzZUOVFvR3JIaXRGOGR5U1IwcVBoQ1ZTTG1TR3pK?=
 =?utf-8?B?ODRwSm5TdktEMTRjRGlXeW9HMGcvZFIzakNIYUQ0eXkva3IwN0NEU3lsc3d2?=
 =?utf-8?B?SWtGaDFCLy9nOTk0dXpxeUNMa0g0OEo0MmtPZE80SHNOU2QzKzRrd3V1N3Rx?=
 =?utf-8?B?SnNmOEN2QUlJQTBybnpVMTZWOWFUeGtUcWtTcnlzdW1yNTlHaVBzNXV3b0da?=
 =?utf-8?B?Tkp0MDNObFlaTkVDcEt0RkR1VHZabEZteE5KVmtzN3hYWGcrenNVYWp4UE5Y?=
 =?utf-8?B?UzljR2tNc0U1a3FCd0sxWk95alVZeTFHcVZBaEtDYkx0aXFhT2s5TWM2YWY4?=
 =?utf-8?B?dzBDV0FHaVJBTEtaZlhuY2paMlB0UFZ1MzV6ZUFUbUFjSE8zSElHZWt2T3Jw?=
 =?utf-8?B?eDFIT2kwOWxoam1MS0t5YVlzcnpCeDZ4aW5tdmdNb2kvWWlJY2czNk5DRDZw?=
 =?utf-8?B?SFdmeHl4YXRDTFNZT1REQzczblpxL2FLcUczbFBZaCtrRWhpZXU3YnF0UERU?=
 =?utf-8?B?TElqeDYwa1A0UWdvS3J1R1pLNkZxSG9mQmtveitIa1g3MUo4V04zTWwxOXg1?=
 =?utf-8?B?eWtmOG03S1dXTnVIc256dnRqVFZUUGZvazMrY3RXWTBObnRZcmwzdzBEQkFX?=
 =?utf-8?B?SGVZWTBJdk9xcVM4c2lLcUxLazRualA3Z0FSTStpZkxKT1daQ3I3UUoyWVhD?=
 =?utf-8?B?NXA3OHNNbVRLZG9hclA0L04zNGxYTkw4U2ZqeWk5ZS9sTUF3Yyt2N2Z5bGZn?=
 =?utf-8?B?WStRajE4ZW9WeDlWbHV6dEdQZjhyakdBNG1iTDcvczdOVEFLWEYyTWFKV1o0?=
 =?utf-8?B?TWtNNUNlZUM2WlVxTVVlbDJTRTdkbnE4Zk5tMnBVV01vRFFKNFRkeGhOSlQz?=
 =?utf-8?B?T1lwQnBya1hCUkZ0aWVVZUVCaWEyek4xajl5OU41MUs4Sy95U3B4SWFScTRK?=
 =?utf-8?B?b3RGTDRjcGJnTDdja2U5aENmempPM2RNRDQ1RzBLRHdGS01mUlVUUlhOR3FB?=
 =?utf-8?B?WW1Wd1EyZG9Ea2lnc2d6eFNuTXZ0bEhsMFZZa2FPLy9hSzhwVWl5UnUwQWpU?=
 =?utf-8?B?Vkw3NFpOZzJJdGl5UmN1U2J4SFVTcTRUaTMyQkVuZEVFTE9FRmk4eDFiOGZV?=
 =?utf-8?B?b2pkckxvSzYyWGV4V1dlcUhWcVZhS0tCSHFQM3ZVRnIwNXVYdWs0OXhTZURF?=
 =?utf-8?B?T1VzT3gydVFQZTJDYTlRUkVobnZXU2pGT2ZETGgvZGVMTHRLLzI3dGZUelht?=
 =?utf-8?B?SE1Vbzd3NWdWUCtVYWxyWjh6eWlabHNRRWpqTmY4OG1VV1Y1eHQrRXdZb0Jt?=
 =?utf-8?B?ZGFIVWNlUUdNcFVMUktHcHcxWW4vait4NUcycDB2cHZVU1E0OW1yNmNLY0Y5?=
 =?utf-8?B?L1VZNkkvWkNDbzQzdkR6NEkxVGlZRWVIajh3OG80dmY3M1J4d2VpMmRlenVG?=
 =?utf-8?B?aXJva2E3aHZjd1NuRldyWUd2R1lYU3VKTHlEVDdTelRINGtodEI4dkxrM1NP?=
 =?utf-8?B?VlVpbUJYclJ6aHA3OW05UC9pdFhOUEtxTEhVYmVKRjBXQlZYb0l2b0dVN1hG?=
 =?utf-8?B?T1FRWmZHcmZBL0p0ZEZlVTdabVM0MlNpYWRoR2ZKN3h4NEVjdHkwL0dMQ0dU?=
 =?utf-8?B?Qk12SDZaOCtJOU5xTktOWkRnbnYxdTRaQnFXOUsrRkU0c3lyQjRReWlXbHNO?=
 =?utf-8?B?dmc3a1paZ21QK3Vuc3lieERHNWlYQlRGN2ZmaWIzZ1JrS2xRZzdmOGM4bDVi?=
 =?utf-8?B?bHIzSUZBQXJjKzNGQ3ZpT1NNa3RHaUdITS92WmJYM0pmRnpMUjRiWmM5d3lL?=
 =?utf-8?B?U3dQazlQNzlWV3BqK1BYQXlEdDFWNHlGVGp2MDlSZXlFdUZiTTc5Um02UnRt?=
 =?utf-8?B?amtnM3pjend3TFlNSXhVMUtibGZxdEk2UFRzUzF5YU1wOGFyYkgrM1JSR2l2?=
 =?utf-8?B?ZXVXVzlVaXNzTjNOanJXVWVOaHhINXI3NFN6SjY2a0ZxbUJjcmNBb0p4a09u?=
 =?utf-8?B?YnZXb3pyYmxWT1B6Yyt0NFJEZ1JFSVpWNmo5YWdRbGI1a3dnZjM5c0JiQklz?=
 =?utf-8?B?L20vN1QzdmdnTHduTG1RZjVEdzA3cXlIam1ncnNlVXZLQkxxNXlmODRGTW5v?=
 =?utf-8?B?SVV4NXNmZ3pRZkZBanNMU25JQ2xxY25TQzYzY0Rpa0s2VXlESkt5cXB6MFYz?=
 =?utf-8?B?NWVNY3IwdVVOeTNKaTdUVTJUcnFJY1pkL2lWTFppbDcyZVcxQXhOTWxrMGNn?=
 =?utf-8?Q?sHQxUuH6hkoeR+VY=3D?=
X-Exchange-RoutingPolicyChecked: Aff0XkNyHypiZdkN0Y6bObzQXThTxL7v4f5VYSdhjzK+PAO1Avaimn43MO0RCgpWn5ib6JLMLRf0KMggNnnOWfe0pMYZuYlJBDsZPfgMfW3wJj1ao6D/MF/zJUeeiBL/xdTNQntxGGWkZS0TRvfc5w0l11hw2THErwAlbUFSaZg+Xcf0WJMWT2eAsSatiYTwNrFr+GiLgLlDLTyncycO6JdVzNPVWbubgvLxZ5RW3w6aq/3ahCFSQjUb9K6hSCbgFiB5FGDQKNlcY6SEuqgtuLm7hJe0JgXUbO+0etGwJfhjJoEyHI3s3JfB69DHDrMnkp5M2lXsHzwFihldv65QfA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 351f4d51-124a-4f90-c404-08df676f2137
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 18:51:50.7802 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LCaK+mHIHqEEclO0KI0LG8COlM15iqClXTaZgjnE/zsseazxX2VQnLmwmD2qaiXovCipBt+BYT67Dt3fzi3wauLT4LJQPEOCAOF+ZtQXkNk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7282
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/2026 9:55 PM, K V P, Satyanarayana wrote:
>
> On 30-Dec-26 6:21 AM, Ceraolo Spurio, Daniele wrote:
>>
>>
>> On 12/29/2026 3:27 AM, Satyanarayana K V P wrote:
>>> Query size of VF Guc log buffer to be allocated from GuC during VF
>>> initialization and allocate buffer for the same. A zero size
>>> indicates that the PF did not enable the feature and so skip
>>> allocation. Register the BO with GuC if allocated.
>>>
>>> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
>>> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
>>> Cc: Michał Winiarski <michal.winiarski@intel.com>
>>> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>>> ---
>>> V2 -> V3:
>>> - Made the debug print as xe_gt_dbg (Daniele).
>>> - Squash "Enable VF debug logging only on supported GUC versions" into
>>> this commit (Daniele).
>>> - Updated xe_guc_log_vf_enabled() function (Sashiko).
>>> - Registered guc log buffer after VF migration (Sashiko).
>>>
>>> V1 -> V2:
>>> - Merge Query and register of VF GuC log into one commit, separating
>>> debug capture log registration.
>>> ---
>>>   drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 79 
>>> +++++++++++++++++++++++++++++
>>>   drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  4 ++
>>>   drivers/gpu/drm/xe/xe_guc.c         | 25 +++++++--
>>>   drivers/gpu/drm/xe/xe_guc_log.c     | 67 +++++++++++++++++++++++-
>>>   drivers/gpu/drm/xe/xe_guc_log.h     |  4 ++
>>>   drivers/gpu/drm/xe/xe_uc.c          |  5 ++
>>>   6 files changed, 179 insertions(+), 5 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c 
>>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
>>> index f28af714e784..8a202845441e 100644
>>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
>>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
>>> @@ -19,6 +19,7 @@
>>>   #include "regs/xe_gt_regs.h"
>>>     #include "xe_assert.h"
>>> +#include "xe_bo.h"
>>>   #include "xe_device.h"
>>>   #include "xe_ggtt.h"
>>>   #include "xe_gt.h"
>>> @@ -27,6 +28,7 @@
>>>   #include "xe_gt_sriov_vf_types.h"
>>>   #include "xe_guc.h"
>>>   #include "xe_guc_ct.h"
>>> +#include "xe_guc_log.h"
>>>   #include "xe_guc_hxg_helpers.h"
>>>   #include "xe_guc_relay.h"
>>>   #include "xe_guc_submit.h"
>>> @@ -1412,6 +1414,29 @@ static int vf_post_migration_fixups(struct 
>>> xe_gt *gt)
>>>       return 0;
>>>   }
>>>   +static int vf_post_migration_debug_logs(struct xe_gt *gt)
>>> +{
>>> +    struct xe_guc_log *log = &gt->uc.guc.log;
>>> +    int err;
>>> +
>>> +    if (!log->bo)
>>> +        return 0;
>>> +
>>> +    /*
>>> +     * We do not need to worry about xe_guc_log_size(log) == 0 or
>>> +     * xe_guc_log_size(log) != xe_bo_size(log->bo), as this is a 
>>> mismatch
>>> +     * of GuC configuration and GuC fails with 
>>> INCOMPATIBLE_VF_IMAGE_CONFIG
>>> +     * error during migration.
>>> +     * So, we can just proceed with BO registration at this step.
>>> +     */
>>> +
>>> +    err = xe_guc_log_vf_register(log);
>>> +    if (err)
>>> +        xe_gt_err(gt, "Failed to register VF GuC log buffer\n");
>>> +
>>> +    return err;
>>> +}
>>> +
>>>   static void vf_post_migration_rearm(struct xe_gt *gt)
>>>   {
>>>       VF_MIGRATION_INJECT_WAIT(gt, RESTART_JOBS);
>>> @@ -1527,6 +1552,7 @@ static void vf_post_migration_recovery(struct 
>>> xe_gt *gt)
>>>       }
>>>         vf_post_migration_kickstart(gt);
>>> +    vf_post_migration_debug_logs(gt);
>>>         xe_gt_sriov_notice(gt, "migration recovery ended\n");
>>>       return;
>>> @@ -1694,3 +1720,56 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct 
>>> xe_gt *gt)
>>>         return 
>>> atomic_read(&gt->sriov.vf.migration.fixups_complete_count);
>>>   }
>>> +
>>> +/**
>>> + * xe_gt_sriov_vf_debug_log_supported - Check if debug logging is 
>>> supported for VF
>>> + * @gt: the &xe_gt instance to check
>>> + *
>>> + * VF debug log support is available starting from GuC compatible 
>>> version 1.48.0.
>>> + *
>>> + * Return: true if debug logging is supported, false otherwise.
>>> + */
>>> +bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt)
>>> +{
>>> +    struct xe_uc_fw_version guc_version;
>>> +
>>> +    xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>>> +
>>> +    xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
>>> +    return MAKE_GUC_VER_STRUCT(guc_version) >= MAKE_GUC_VER(1, 48, 0);
>>> +}
>>> +
>>> +/**
>>> + * xe_gt_sriov_vf_guc_log_buff_size() - Get the size of the GuC log 
>>> buffer.
>>> + * @gt: the &xe_gt
>>> + * @size: the &size of the GuC log buffer
>>
>> @size is actually a return variable, so maybe reword this to "pointer 
>> to a variable to store the size of the GuC log buffer" or something 
>> like that. Sorry for missing this in the previous rev.
> Will do in the next revision.
>>
>>> + *
>>> + * With size is zero means either it is not supported or not 
>>> enabled by PF.
>>> + *
>>> + * Return: 0 on success, or a negative error code on failure.
>>> + */
>>> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size)
>>> +{
>>> +    int key = GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY;
>>> +
>>> +    if (!xe_gt_sriov_vf_debug_log_supported(gt)) {
>>> +        *size = 0;
>>> +        return 0;
>>> +    }
>>> +
>>> +    return guc_action_query_single_klv32(&gt->uc.guc, key, size);
>>> +}
>>> +
>>> +/**
>>> + * xe_gt_sriov_vf_register_guc_log_buff() - Register GuC log buffer 
>>> for VF
>>> + * @gt: the &xe_gt
>>> + * @addr: the address of the GuC log buffer
>>> + *
>>> + * Return: 0 on success, or a negative error code on failure.
>>> + */
>>> +int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr)
>>> +{
>>> +    return xe_guc_self_cfg64(&gt->uc.guc,
>>> +                 GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY,
>>> +                 addr);
>>> +}
>>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h 
>>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
>>> index 89226420884a..f055f6d3d953 100644
>>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
>>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
>>> @@ -44,4 +44,8 @@ int xe_gt_sriov_vf_print_version(struct xe_gt *gt, 
>>> struct drm_printer *p);
>>>   int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
>>>   int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
>>>   +bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
>>> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
>>> +int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
>>> +
>>>   #endif
>>> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
>>> index 0c90b5b8a985..83a3c761eaff 100644
>>> --- a/drivers/gpu/drm/xe/xe_guc.c
>>> +++ b/drivers/gpu/drm/xe/xe_guc.c
>>> @@ -797,6 +797,26 @@ int xe_guc_init_noalloc(struct xe_guc *guc)
>>>       return ret;
>>>   }
>>>   +static int xe_guc_init_vf(struct xe_guc *guc)
>>> +{
>>> +    struct xe_device *xe = guc_to_xe(guc);
>>> +    int ret;
>>> +
>>> +    xe_gt_assert(guc_to_gt(guc), IS_SRIOV_VF(xe));
>>> +
>>> +    ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
>>> +    if (ret)
>>> +        goto out;
>>> +
>>> +    ret = xe_guc_ct_init(&guc->ct);
>>> +    if (ret)
>>> +        goto out;
>>> +
>>> +    ret = xe_guc_log_init(&guc->log);
>>
>> You haven't replied to my comment in the previous rev about having 
>> the call to xe_guc_log_init be in the common section of xe_guc_init() 
>> (because guc_action_query_single_klv32 goes through mmio and 
>> therefore shouldn't require the CT to be enabled), right before the 
>> IS_SRIOV_VF check. Any issue with going that way?
>>
>> Daniele
>
> We are creating BOs for guc log and error capture. While freeing these 
> BOs, GGTT invalidate happens. So, we need to make sure that session 
> with GuC is alive for invalidation to happen.
>
> The vf_guc_fini_hw() function sends soft reset to Guc and I want to 
> make sure that this happens at the end while releasing driver.

If we're shutting down the driver, it should be safe to skip the 
invalidations because no one should be touching that GGTT address 
anymore after the soft reset. Anyway not a blocker, we can clean it up 
later if needed.

Daniele

>
> I need to add two if conditions to do this (one 
> for devm_add_action_or_reset() and another one for 
> xe_guc_ct_init(&guc->ct) and return from there. So, I have moved 
> necessary items to a helper function which is a clean solution.
>
>>> +out:
>>> +    return ret;
>>> +}
>>> +
>>>   int xe_guc_init(struct xe_guc *guc)
>>>   {
>>>       struct xe_device *xe = guc_to_xe(guc);
>>> @@ -828,13 +848,10 @@ int xe_guc_init(struct xe_guc *guc)
>>>       }
>>>         if (IS_SRIOV_VF(xe)) {
>>> -        ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, 
>>> guc);
>>> +        ret = xe_guc_init_vf(guc);
>>>           if (ret)
>>>               goto out;
>>>   -        ret = xe_guc_ct_init(&guc->ct);
>>> -        if (ret)
>>> -            goto out;
>>>           return 0;
>>>       }
>>>   diff --git a/drivers/gpu/drm/xe/xe_guc_log.c 
>>> b/drivers/gpu/drm/xe/xe_guc_log.c
>>> index 2e384befcc62..8bff2db9380e 100644
>>> --- a/drivers/gpu/drm/xe/xe_guc_log.c
>>> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
>>> @@ -21,6 +21,7 @@
>>>   #include "xe_devcoredump.h"
>>>   #include "xe_force_wake.h"
>>>   #include "xe_gt_printk.h"
>>> +#include "xe_gt_sriov_printk.h"
>>>   #include "xe_gt_types.h"
>>>   #include "xe_guc.h"
>>>   #include "xe_map.h"
>>> @@ -828,14 +829,59 @@ void xe_guc_log_print_lfd(struct xe_guc_log 
>>> *log, struct drm_printer *p)
>>>       xe_guc_log_snapshot_free(snapshot);
>>>   }
>>>   +/**
>>> + * xe_guc_log_vf_enabled() - Check if VF GuC log is enabled
>>> + * @log: &log
>>> + *
>>> + * Returns: true if VF GuC log is enabled, false otherwise.
>>> + */
>>> +bool xe_guc_log_vf_enabled(struct xe_guc_log *log)
>>> +{
>>> +    struct xe_gt *gt = log_to_gt(log);
>>> +
>>> +    return IS_SRIOV_VF(gt_to_xe(gt)) && log->bo;
>>
>> Do we expect this function to be called for non-VF? because otherwise 
>> we could make the IS_SRIOV_VF check into an assert.
>
> Will make changes in the next revision.
>
> -Satya.
>
>>
>>> +}
>>> +
>>> +size_t xe_guc_log_size(struct xe_guc_log *log)
>>> +{
>>> +    struct xe_gt *gt = log_to_gt(log);
>>> +    u32 size = GUC_LOG_SIZE;
>>> +    char size_str[10];
>>> +    int err;
>>> +
>>> +    if (!IS_SRIOV_VF(gt_to_xe(gt)))
>>> +        return size;
>>> +
>>> +    err = xe_gt_sriov_vf_guc_log_buff_size(gt, &size);
>>> +    if (err) {
>>> +        xe_gt_err(gt, "Failed to query Guc log size!\n");
>>> +        size = 0;
>>> +        goto out;
>>> +    }
>>> +
>>> +    if (!size) {
>>> +        xe_gt_dbg(gt, "VF GuC log not enabled by PF\n");
>>> +        goto out;
>>> +    }
>>> +
>>> +    string_get_size(size, 1, STRING_UNITS_2, size_str, 
>>> sizeof(size_str));
>>> +    xe_gt_sriov_info(gt, "VF Guc log size is %s\n", size_str);
>>> +out:
>>> +    return PAGE_ALIGN(size);
>>> +}
>>> +
>>>   int xe_guc_log_init(struct xe_guc_log *log)
>>>   {
>>>       struct xe_device *xe = log_to_xe(log);
>>>       struct xe_gt *gt = log_to_gt(log);
>>>       struct xe_tile *tile = gt_to_tile(gt);
>>> +    size_t size = xe_guc_log_size(log);
>>>       struct xe_bo *bo;
>>>   -    bo = xe_managed_bo_create_pin_map(xe, tile, GUC_LOG_SIZE,
>>> +    if (!size)
>>> +        return 0;
>>> +
>>> +    bo = xe_managed_bo_create_pin_map(xe, tile, size,
>>>                         XE_BO_FLAG_SYSTEM |
>>>                         XE_BO_FLAG_GGTT |
>>>                         XE_BO_FLAG_GGTT_INVALIDATE |
>>> @@ -888,6 +934,25 @@ bool xe_guc_check_log_buf_overflow(struct 
>>> xe_guc_log *log, enum guc_log_type typ
>>>       return overflow;
>>>   }
>>>   +/**
>>> + * xe_guc_log_vf_register() - Register GuC log buffer of the VF.
>>> + * @log: The log object.
>>> + *
>>> + * Return: 0 on success, or a negative error code on failure.
>>> + */
>>> +int xe_guc_log_vf_register(struct xe_guc_log *log)
>>> +{
>>> +    struct xe_gt *gt = log_to_gt(log);
>>> +    struct xe_bo *bo = log->bo;
>>> +
>>> +    xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>>> +
>>> +    if (!xe_guc_log_vf_enabled(log))
>>> +        return 0;
>>> +
>>> +    return xe_gt_sriov_vf_register_guc_log_buff(gt, 
>>> xe_bo_ggtt_addr(bo));
>>> +}
>>> +
>>>   #if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
>>>   #include "tests/xe_guc_log_kunit.c"
>>>   #endif
>>> diff --git a/drivers/gpu/drm/xe/xe_guc_log.h 
>>> b/drivers/gpu/drm/xe/xe_guc_log.h
>>> index bb6415271e5f..8d3d924b3429 100644
>>> --- a/drivers/gpu/drm/xe/xe_guc_log.h
>>> +++ b/drivers/gpu/drm/xe/xe_guc_log.h
>>> @@ -81,4 +81,8 @@ bool xe_guc_check_log_buf_overflow(struct 
>>> xe_guc_log *log,
>>>                      enum guc_log_type type,
>>>                      unsigned int full_cnt);
>>>   +bool xe_guc_log_vf_enabled(struct xe_guc_log *log);
>>> +int xe_guc_log_vf_register(struct xe_guc_log *log);
>>> +size_t xe_guc_log_size(struct xe_guc_log *log);
>>> +
>>>   #endif
>>> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
>>> index ff13f6e6ccb6..9c2c5e5b5252 100644
>>> --- a/drivers/gpu/drm/xe/xe_uc.c
>>> +++ b/drivers/gpu/drm/xe/xe_uc.c
>>> @@ -15,6 +15,7 @@
>>>   #include "xe_gt_sriov_vf.h"
>>>   #include "xe_guc.h"
>>>   #include "xe_guc_ct.h"
>>> +#include "xe_guc_log.h"
>>>   #include "xe_guc_pc.h"
>>>   #include "xe_guc_rc.h"
>>>   #include "xe_guc_engine_activity.h"
>>> @@ -298,6 +299,10 @@ static int vf_uc_load_hw(struct xe_uc *uc)
>>>       if (err)
>>>           return err;
>>>   +    err = xe_guc_log_vf_register(&uc->guc.log);
>>> +    if (err)
>>> +        return err;
>>> +
>>>       return 0;
>>>   }
>>

