Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30053606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 00:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FGiSlhfH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3E6010F135;
	Fri, 18 Dec 2026 00:30:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E13A10EA50
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 00:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797553850; x=1829089850;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=yr6Z3/AtGfaZDm1cxPlX1gDwRqbc/G/Yc9ojmCu+4rk=;
 b=FGiSlhfH4x3ZyuofZ951rdTyeiq4DlWA6oessKoUTijn2ipDSP9hZpUg
 Ha17sZnYrwWGvSpih7q2VZKYSlx8x2D9mdFm5SnhgipaJOgtOsBvZdCu0
 P6a9BIVh5/ohSJFIjx/pHsqrgQz9Su/Dcv8tjC4z2NbKKaUw1LBvFZul/
 mwZXIxG4IjJHT3NNemPIsgUsPXSDy+/r3+9N3nKNvmrEp9W+JU2b2tkiA
 PJb9wziHWIe90x1wZVl6JlU7kzLmT3X06bWsnVWCIvf64kiDSYiPgNtJG
 qBGVIZzApLLCtPMYpNdCPzKiJ6iR0D7xkTzJJf1YeyuJx2SgedNUeNO3Y g==;
X-CSE-ConnectionGUID: VQXvcpbATHqkinKozJNhpQ==
X-CSE-MsgGUID: Ium5lj5VTyq0M4LlJBcdOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6619561"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6619561"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:30:50 -0800
X-CSE-ConnectionGUID: Z2BiyvSpRS6z+dvYPVUnXw==
X-CSE-MsgGUID: EqKR1UYnQwaxHL/Pr2TMjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18357854"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:30:50 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:30:49 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 16:30:49 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.28) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:30:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rseB4GSh3hWOGjefCf1uaBRhyOkvVLnACKaRy3gs653VhbSMYvDFIT3Ruouayg6eYbsJf3v1xcGSnBqp2kjnzWl+zy4DhatccVPHhBwt6JQyedhxj1TFXdQ/KzKS/YhL42zBZMzPo1XfAdev3EFjlgBV4r2zFufRDevxkt/Pw3NDerpAB/5gNrFcSog1d+YiC7qwNFh1OVPC53vbFpsXfyrSM46k0zwDXzzRdCawBSfQ6+6OliNV+7hrfHhe6S3BFkKVZZAlplsDrYK0WjmN5+j+BGf7HAg22ASIGVe+bLZiLkdI34lUXUpA1MjRIf3YQPMJaHFXCyTXwjV7H4rMzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yr6Z3/AtGfaZDm1cxPlX1gDwRqbc/G/Yc9ojmCu+4rk=;
 b=psHIAFUVZuqCKQuda7v+ChBYIgy/N4k/nxzIKfrfEMJ2QdoZg0qrM8OYqhnJRD0uBbYxYzFmdmIMbUu33F9wsSX+1wArNU/aKTHTabFNGC1f6XxZFwIc9skEUBAjHKVp5QOGh5+xhemSPDR8hlss9PdYcHNiBACDRYSfImPhys6SxuqOSvNLqdz2q1Ow/Z+b8PYnWGbAWSt+8B6/Q8aBH59A2BETikQKS4BKiF6GG/oo+6RGOWAvH8v0fa0UplIFRnCYMlr8BrfOYj8FKUgeaSTBIzN7y/zGiJInkLjjHorYUgW5UFtae7I2nF53jE3ar3tsNzoFIBunS44shWWTZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by IA3PR11MB9423.namprd11.prod.outlook.com (2603:10b6:208:582::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 00:30:44 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 00:30:44 +0000
Message-ID: <9f05e740-b6a2-44d8-9377-3e285175882b@intel.com>
Date: Thu, 17 Dec 2026 16:30:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 14/15] drm/xe/guc: Allow VF to process error state from
 captured list
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-31-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216133426.526063-31-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY1P220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::7) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|IA3PR11MB9423:EE_
X-MS-Office365-Filtering-Correlation-Id: 87464db7-a5eb-44cc-1164-08df5c9e2721
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|10067099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: Sa86fuEysO/Xc8xJsIb3ulBC56+OtnKV8IFkJ6TpZWLa6mDRLySQ2rNkgaJgfFRZf/qFkASXHNwfKd5ilstrPPDhHuc+i6U5fSx9EskCJxwYTua/sOFLnC+1U57kP3UbWu+pyIPYWnBUEf4KGGlnt5glQcKOQayVL/aDNh35+EehQZcoC1cNktUsLIiv7u2sYvy6vncQt0bR8xnQkm5s+eEO6ti1BsRxdxsXakgvaY9xxFTHBcABM7lXqKa0MnIZoq++NhOgAj4QVNvYhKkhYq7GRyMDwPWvvZxiE8Gj+k+nuxgqkol82Qt9Vb9KbQFUmb/1ZD0HxmJAYi+d5ymfyVpLnCkT9T5126DMJouVdjIInpNJLERiHrYgrSUdePQO9yHPTjZFW5/2G2vmtg0zD/kmbKFFrb+D7ZXjhNawJYOHSRYvRhDQYIQ3Kk8STw+mlOSYjCHR3wG44hazPvYYL228q/s0E7yNEECHLxZYCA/lgPfLxY4pWFXUjIuLkmvU3T+LZoVvYf6oe0Z96qvILYI27dUIdBZ1zYmm+ZFBBRVlnrV8URlZD9uWiov3tBNIg2Oyc/RhZjM8PKOXp2OghyBoT8+xrHq/iNzto0R6vTluaWKEK1GfbIJ2pMf5Bq4Sh3DLBGkC7eyyTchzbRa5knxIEKkdg6ULkSw9TbHRmd4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dzRGTlJpV0grN0YyNUFsZGVvd1YvYkN2azNodVJsbEg1MnBXSkVyYXlVS3Vz?=
 =?utf-8?B?MFlENEFmMnNjN01WYStTT251dzBjd1ZMRVNwVkVKbVJOWkpvdzIydWo4aUM5?=
 =?utf-8?B?a1JVZk9OWXJtSWNYVFU3ZjQyajVrdlZuZ3ZXeGZSRmFBL2o5R1hNbjdaVlRq?=
 =?utf-8?B?VHZOY016L0VuM3I1Q0x1TmVwWXlZM1VJeW1qaWFLU3hNa3lnb1VBa1hHWWlR?=
 =?utf-8?B?WC9lS3dMc2lLbmxhc0dxUG5uWFROK2x3T0tYd1BUSnM2b285YjRicE56aUIv?=
 =?utf-8?B?LzdSN09KdDM4aXhSc2pPdlVkWCtNWVd4TERNZGQ5Y0xESWFxN21mS2RBKzd6?=
 =?utf-8?B?M3N5dGpranNqUG1WcitUOGRxUXFkVHRFaHFzMkpGSC9YVXJCOUJuQnZOSWln?=
 =?utf-8?B?UFl1eFY2blpHcStObVN1K0w5dFRoV0llem9nUlVRS1FIcUZ6ZmVzVkNLcVJz?=
 =?utf-8?B?Tlg3SlA0QmxYbllNNWxBcnNiZU5IcWpJZWV1dCs2QmZSclpQRUxsMFlMM1NL?=
 =?utf-8?B?Z3hDeCthT2s0c0hkaWQySUEzcVliYkVJMHVveDNPWXZqeDU5ZndQd2VGREls?=
 =?utf-8?B?WXgyRWtqT01EanEvZVRkd3A5WGh2bktYL3U4dE56WUlrMGxnNFBkdzc3VnE0?=
 =?utf-8?B?YXVySy91K0VCSzQyRUp3NFVqRyt2eWkvc1B2SWE2MGtjWkNEUU1JNTNRNjNn?=
 =?utf-8?B?QmErWGxYTXlGMTRWcHVGOW9wajBjVERuTVlteWdtcWRBaGlHMDNZbUlJQkp5?=
 =?utf-8?B?Mm5ZOUlWYmVJQjlVRDliZTM1cFJVY1E4M2oxd0RtbWhIUkROazU4YithZ0Rv?=
 =?utf-8?B?Q2UrclMxRk03ckp6UHBBb08wUEcrNHY5K3V4OVNKVWJZZ2Z1c3F2N2dJUUZD?=
 =?utf-8?B?V2ZGQUwrSTBnNU15VHZSdVVHQTIrSWZYSWhJUXN5UDR0VnE4TERkZWI3Y2wx?=
 =?utf-8?B?SXErbVliTzBVVnBFNTVFMERBUkxlNjVrVmVUcWFNYXg1ck1VNU8rck5ua3Vq?=
 =?utf-8?B?Y2l1c2gwYTNmVWwzallMZ1l5RDJVN0trNjVQMjVBL3hFaGd5WnRVVzZWVGRD?=
 =?utf-8?B?c1FqUE9Ia0V0Y1QrMU8vWG1oOUhzY2RhcGVtTTZiVWQwWVFNY3BZOTJQSEh2?=
 =?utf-8?B?NzQ5Z3Q2d0prWmRsdnpDRFljRTZzU3QxalJkKzAzcy9tTDVVelpqeitCd1kx?=
 =?utf-8?B?U3RpRkF5c3hpTU5aYjREeGpwOHJQZFk3Q1BTWnBGWnkvS25xUXYyVUw0SG1M?=
 =?utf-8?B?QWZsbkwveHpiblpGOXdoNGREUUZrTWljbkN1LzluT2dhU0FuNFBmdnlobU0r?=
 =?utf-8?B?WEFXbEVSSENLaSt3WGZ4UzBsdWVqdzlrRTd0WW96L3VUUVcrZERLVm5hYWFo?=
 =?utf-8?B?aTlnRjlTdWhiMGF3Uks0ckx2YXN4QWwxWjhMc05MSWhuZmMvZ0FxWEYxbGZH?=
 =?utf-8?B?bEVnK0lWRm9wcVkvSWVnQUxBN1JRNUdUVEhiWmg1TUhSMlpzOGZlbTljRWVX?=
 =?utf-8?B?SU9SR054Lzltak9EbVdWaDdKQUUvQVJGbFkxZm1IdGNBNXhZVFlOc1NueFB4?=
 =?utf-8?B?UUFqMnZRRTQ1NWl0dXVSeWdjeGlZa0dUb3BFVHhCS21xaXlKTUVFSG9wYzls?=
 =?utf-8?B?dHZpRW5rMUtWYWxuQ3g3anI1cWgyeEl1ZzA1SkcrN2s5UTBkazZsTVgrYUdB?=
 =?utf-8?B?L0oydkxsU3daYWhmSEdmQXBvSy9JVnhaMlJjMExzcTBlbnI4NWYzN1NVU1pv?=
 =?utf-8?B?aDZvbFU5MkdMMXlHaTJNRS9ZME00L24yUXM4S2M2YXUwY1dmVFJzSzRianZS?=
 =?utf-8?B?NjB1Q3lMditMeVVRQXFxWHJuME40V0pGQjZWOVltcDhNclY2bTJTc3YyOCtq?=
 =?utf-8?B?ODN3cUord3dVdzJoVXZNSkRWRFNQakJvemFlN1BSN1BWMzEyQUNCYXZvY3ph?=
 =?utf-8?B?NXdsUStFNW54ZnNyRUlwdGZVZW9CK05USGJ2NFZvRlVoZUE0aDdHcVAwd1BV?=
 =?utf-8?B?dXNLTmFyTE1qaGliSklhTnRtYkVsbmh4aDVtaFBwbC9ObzFjREZlbDcvWXlF?=
 =?utf-8?B?RnRxSTQwMTc5QzVIRWlJYW9ibE1EYmY1QUtETnZpM3B6TnRRdHhZRFlTWUsx?=
 =?utf-8?B?V2pUZ2FhUmhjcm9zeUpnUElzUnZCb052YlBIMm9GNVZtTXhPNCtGWjU1bFBt?=
 =?utf-8?B?bnlXOUVJR0pHWklZMGh6QU9tWVRHUnhqOWhicGxBL0kwcWNhZFBwdUlDUlpE?=
 =?utf-8?B?SzV4N3ZMTlpLbUcxYXlMU3c1dWdUOStHMHBoVFExMHVKclcrcDYrb09oeVdq?=
 =?utf-8?B?UDBRQTJRbHZRM0M2R0NiTHRCekJ2RmM1WVUvaDdvbHBnZ05WWmFtWjJmamlI?=
 =?utf-8?Q?U9P+js8UO7/W4r6Q=3D?=
X-Exchange-RoutingPolicyChecked: L1ajfhb9wjwt0/EIbRfwGyPWhL1Q4G1a+98Q+LrlZcdP/E3xaInIoK3/kiVOKBXSHb6r75Fxdz61ivZhtip2OxGq8/8GAMJQijIvA610RGCAKZ/lGKqoVhbeMwN1SNG6k1jg5RxGBdtwmpWUj7qHVfX/BgRf2yOP2yfEhsMCa2H2F5FSwHkCN/NabMdXZk58ox9seYp++p2Wgl4H5sLWdkncirFi73Z/IOO27SF22/3ts09RJbGpEddviCEBkckpAFppTwcDQMeqzK5zk64boxJ0/Z4RHingVjymoY15ABYdRJlaGLFAN48TbK9RsH5IvuOTHFAeeilFQsFpH/fDbA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 87464db7-a5eb-44cc-1164-08df5c9e2721
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 00:30:44.3131 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D89ubG2Mlood72Eg0CCyrZLeXU782zIDyt7fOKYtyMzSLM4nqwqIgHoTDQabuwD+QQbjiCaEzDPMIa7dvH7OEJbaK/aNMPGIOi9KBEx47vI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9423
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 5:34 AM, Satyanarayana K V P wrote:
> Starting with GuC 70.85.0 (VF compatibility version 1.48.0), a VF can
> be given access to its own debug state capture buffers. Allow VF to
> process the captured data and show MMIO data in the devcoredump.

note that the driver falls back to xe_engine_manual_capture if a GuC 
capture is not found. That function correctly returns early if on VF, 
but we still print "Proceeding with manual engine snapshot", which might 
be confusing when no capture is actually taken.

Daniele

>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
>
> ---
> V1 -> V2:
> - New commit.
> ---
>   drivers/gpu/drm/xe/xe_guc_capture.c | 6 ------
>   1 file changed, 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
> index ea47aa3ee35c..80c3cb3ef482 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -2073,9 +2073,6 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
>   	if (!xe_device_uc_enabled(xe))
>   		return NULL;
>   
> -	if (IS_SRIOV_VF(xe))
> -		return NULL;
> -
>   	ss = &xe->devcoredump.snapshot;
>   	if (ss->matched_node && ss->matched_node->source == XE_ENGINE_CAPTURE_SOURCE_GUC)
>   		return ss->matched_node;
> @@ -2128,9 +2125,6 @@ xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q)
>   	enum xe_hw_engine_id id;
>   	u32 adj_logical_mask = q->logical_mask;
>   
> -	if (IS_SRIOV_VF(xe))
> -		return;
> -
>   	for_each_hw_engine(hwe, q->gt, id) {
>   		if (hwe->class != q->hwe->class ||
>   		    !(BIT(hwe->logical_instance) & adj_logical_mask)) {

