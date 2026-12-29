Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3685D606A68B
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oxg0qJcE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDE6610E6D9;
	Tue, 29 Dec 2026 06:33:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8127E10E4A0;
 Tue, 29 Dec 2026 06:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798526007; x=1830062007;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=KhjK2u9uhRFfV1yboBGBm4hTbeQxV5jZhDgwAPaRdTE=;
 b=Oxg0qJcEurRUnDCM6oqh4AKgM+Vc3rMRL1I2g7WtXTt9pdJruQ8kdU1X
 mSxjs99V/pCdFfYX+msBCucpybhMb+P/6QznsjITIEH+D4RosNvYb9jRl
 gZIQy/+las71QRFu8lwwBIPdUNS0oNSwV0xM35dd342Gn7CRdZT3MPLbq
 CX6BuxIAq1eEm3+EBKanBiiRcxMgyQApDzVKjPkAfzGjxHAJ/RChv1f8/
 L/a05AEmjzjSA4EkTy7jtvy6TAX/Bkl9NgkgtYjXv35VaLT3/QAKLGtED
 xKQHonwG4Z7P4Qrd9JfROOcNVBbB053pkcK3T0pFMd2nbwWC98sVwj7lu w==;
X-CSE-ConnectionGUID: tacu2OriTiyDpNl1AV130A==
X-CSE-MsgGUID: LPuRf752R3W0/tP9Ho1B+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="370457"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="370457"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:33:27 -0800
X-CSE-ConnectionGUID: xwHDZQNUTEqEeBHbBEpf3g==
X-CSE-MsgGUID: np++ikXBRACCndldlEfcNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17212628"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:33:27 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:33:26 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:33:26 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.53) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:33:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kDf7euauVRokl4f9RKJBei1JrUWFjCLWTgOJm1z0zAT7/RrRcAqyqsS4Zq9r98ftgDxABYhgoNI28pP1lIuCiezb+FQcX+YSFla2hp5aZEBDtDl3L4noUkTr9Kgs9J0WiwhuaGFbUOTVv0Usy8Qamb3cGSd+z/OBU4jF+VVb2mrMJGmx6Dkza2JLxr1asVJ4zC1KopruPDz4jUFJ6dxpFhsYMRcDXJzjVNIgM5pNWjAjkIonloS+nRucNIxmCy8hOQyDjUccnmCcPZs7gzj6Tp61S2N0O2gYfcAxIMTQ91Z3MEMAqZbhyNSPubeD8O3Ob3hybsgynvAH+7pc869jZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gWopO7BqFBC2xHpLX1AH4M82tr5BQl0YU7Af+YOfzSQ=;
 b=tJyXN47TYX7wqZSiOvIc7W1xxrsJP1zMkZTxxmlgCUFJsC1CDIeeN9IE6pQFjbEGmiYY36tvLibLQAZ7cP8KZdvbmwYmAZMCEtFk24JXYYi7kDkwYhB8qjMtgRN/lP/5n1KdJZwAbGFZMQccGVmEpNCwz7Cn4U44cAJoY+6a0W6koCd03PbycLzZvuBEcWt2VJTD7d4vL0WWiKeeJzFUMwSK0j8KXshoZIpXyca7FzxzVHc5voAKDx3hHxcQVbfPYtmukIByScGPUKpWEGHk4lCgD6PXWWezfBF4A0jEFp0iKwAO45yenj5k3ErWUNT806rpEhO6SkMvNOruSjsRfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH8PR11MB6925.namprd11.prod.outlook.com
 (2603:10b6:510:227::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Tue, 29 Dec
 2026 06:33:23 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:33:23 +0000
Message-ID: <54289c68-79e4-4c93-ac5d-0b62191b0d1b@intel.com>
Date: Tue, 29 Dec 2026 12:03:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/16] drm/i915/dp: Move intel_dp_mode_valid_format()
 and intel_dp_mode_valid() down
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-13-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-13-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0281.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::15) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH8PR11MB6925:EE_
X-MS-Office365-Filtering-Correlation-Id: cfe798b5-f4b2-4709-2c11-08df6575a336
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|261223233116899003|376014|18002099003|22082099003|10067099003|261021121427099003|261028144727099003|261021123027099003|261022105027099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261102123227099003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Rc+JWbxiIMWppWHZD2aBZiuvvGRM5ak5Uhu5nug8EgpWvBKh71EX5ngpQjfzQj2wLJlAr1okc5sKpckqJ/V6Y1TE/yrkisoj2I009MrQJAqS+aMARJy4W+h4zd9t7uBDSjGmxChpGNioncxpTa/4xnBftQscxx74sWupuMTEoQ/iFeExaXsvo0XwSCQfLP7c7llG0sWd7QK8cZSscvnH4Bpzev3N916lmuzGDGIFqMvpM8wdahQl8A09C8ZHygKrSjaTs81vxnUYW8Gc39x2CMFtfHyCqomBO63ZtGJPuUvPMDHzkumQQV7XdqX2TusJkdcD9LUHxoih3xX+p/oWZjIsmEPt74yB7Ab2XEmmRixadJOrNk17yvpIfWpzV/VP1fMoXFxeXfsWRWd+HTFQj59r3PJ6bQ569kwXBwXtDzdd4Sdz6bgqxViU0n6Kn1tTwaWEqUqRbYnW++rMsbz+PJTkgqywfL0vVg+qs5WvJWeLu7EWa/TlM1RSfO/Nxyj/glx3zWosb/1HkS5BmwZrGKYCybMhb6x9kMyPUoZUGUrHE/4q+YZ5hqc9OhMbP9n42kmNfBYnJg0sXkRaZx6r3wr+NhqrL47/onLQcq0nqb+EDIt9yb0LZmuS1rob0LH+P3LBdS4vNYZ/UeQCqjJWaEIlPfpkf4j7pR/+QxXfS/s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(261223233116899003)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261102123227099003)(56012099006)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0h3UE4zVzJIZE9KWlgrL1U3KzEva21QNGZSQ01sNWpuR28yZkYwV2QzTmdk?=
 =?utf-8?B?ZG5ya1lOTEVXdHBlc0wyZFdJR01wOXZjUmNlWTZnRVpSSGwwUVNyMWJMUUVt?=
 =?utf-8?B?NmF2QWhqVnJZY0RaeGlCZTVFYzZJZ2V3UndMUEw4aU9zdk5jaW9oR1hMTnJ4?=
 =?utf-8?B?SjlUa0pGVHgrM1dWQTR4L29pekJKTzVGYTc1a2RtZ3VhR1Vac3pScFErQmxw?=
 =?utf-8?B?WjN1QThoUEtNelVWYVNVamROQTVwMjBvYWJha3ZlMUpnclFhaEUrUHBvRU5x?=
 =?utf-8?B?MWRvdHhvTWdwTW4yUlFWY1RjajFJZkFNeW84K3hlV2c3MjYrOElWakd0eS9W?=
 =?utf-8?B?YWtNeHVCY3FwcC9uYlg2Y2VYeVVDd1U4ak5RNHJvazdYWW1Fa20vTWRqVlFu?=
 =?utf-8?B?bzFIbWlrcllVdWJZYmNYM0tyb05QY2NUaGhpMnZiYmVRTkxIbTFsSzhtcDBS?=
 =?utf-8?B?Rmpxd0lCOHFSS2xNbzVtTVp1Q1BRQUJvRXJUa0JRUTBEd3RGd0I1Qkx0bVhX?=
 =?utf-8?B?QVhuaUhqb2pXQ25WN3pwQXpjY1ArR1RHRVlYQU5Ub2theThNVWNsa1A3OEF2?=
 =?utf-8?B?NzFVYmFnZ0NSUGkvMzVYT3R3aWp0L3JGZ0JyVnZ3c3kzTzMzd0g3U0xFMnZQ?=
 =?utf-8?B?R0VVRGR2NUJGKzJsZFhCQ1RWU2tSSFlCOGVOekpndEtlWDkrSHR2cFBURzJU?=
 =?utf-8?B?OE44YXYrSDcvYkIzZW5OcGVSUjJjbTJDZmwwdjZTWDhRTy9NbDlwMCsrRzZZ?=
 =?utf-8?B?OEJYTGl2OXl0MytQMlZQMVdicFVTZjNITE1EaTBKdmZpcjZueUhGUUN2bFFW?=
 =?utf-8?B?cFBxRlEzL1Fha0RIUElGNm1CYUxndVlyemU2WVJkbnhxTm1Hd1FwWWZ5aEpT?=
 =?utf-8?B?cGxtQ1gxVE1iSGcyOUdCb296NGpPbnhIUWZIZm1CYXBPWk1hc2grdnE2RXJ0?=
 =?utf-8?B?NXhGNElIMFVMVFdadWVGYjl0dnJ4VnRkSWZ0cHdWcHhod3dLL3NNZTFnRG8y?=
 =?utf-8?B?N2hOamx2NW5COU05d3prTnREMSt3RGgwOEJWak5HditycUxLd0F4S2RsVStx?=
 =?utf-8?B?WjBNMWRQMXRaQUlBVHlFSEw1alMvRHB4Y1VYZkt5RUQvRzVJb24xYUFTaXFI?=
 =?utf-8?B?SlVQL2Zab1JvbCtTdStxSy9tM0ZEL0IwY1N2NGI0Vk5lOU9IR3lNeklCakQz?=
 =?utf-8?B?N0F5SjM4RFNmNHJDSWhFM1dIalN6MDIwY01iTmw3TEpicHJ3d1hxQVI1Qitv?=
 =?utf-8?B?dVhFNm1BUUVOcS9lUnJCYi9samVsN2ZSSGVmZnRRTFVPeHJLTUxnTGIyeWJH?=
 =?utf-8?B?MmgxNjZSZTZHVk1Jai9xQzhKWWtoOS9RcWpuYlZibTk5WkNlZ284emVON3B4?=
 =?utf-8?B?NlliZm4vSzNwSHhXaHdrL1F0WmdibEdKRmdnM0dEU1Nva3RDOWppQ3p5Szky?=
 =?utf-8?B?ZW1FV08zQm5xd1lZRy9VV3ROTU1oeUV0SzVjT0JSRVZoQjBKaGZRRitTTHB1?=
 =?utf-8?B?VHJKbGVRQW9aeE1sWlU3Q0g2Q3AvL1hpNm8wcGhqTGVUeVJxbVl1SS92Y0d2?=
 =?utf-8?B?Rm9VVkVGU1gwaDNEVUo4QWttTDJTN2lIMzJlNU5BUzlVZTFJMitOU0UrR3Fw?=
 =?utf-8?B?RDd3R2h6d2tFc1Zwc0JzZU5KS240M1VIRldRU3U2WUEzellaNXMxLzlCUWhH?=
 =?utf-8?B?VDVSam9Eamx6dG90aEhPckN2VVg0bFJScS9hSTVRSW9PSFZHQnVodEVZSUxh?=
 =?utf-8?B?cEFGLzBTMHlKcDRHVVdmTmNsNGNEN0xPV2MxZVBPdHdQdnVjaTd2ZGpldHR0?=
 =?utf-8?B?ZHk1bkN6ZmVkcm1xWitST1ZWa01IaC9jc2R5dGxkUW5pbHAzbHorUG5maWNs?=
 =?utf-8?B?MVk5R0I1SGd2QmMzMjBrUmx6ODMyblVtS1ZpUkh0UnZ5WkRSaEdiUy9wOVdC?=
 =?utf-8?B?emFsNGdNeThnVkpUbWhrRk95L3dJTnNPNEVSbkdtVzF6RDBCUlArVTVNbENk?=
 =?utf-8?B?RVpsVzZrM2thRGpwRWl3NTI2UUhDdlgwVlpLWUhCejM2WmQwMHJ2NmhJY0lm?=
 =?utf-8?B?VkpwMmNiamoxQ1FMSGhiSE15RkVLbE1YcWdUZnBGRUppTEhlSHVOTnRiZ2R2?=
 =?utf-8?B?MEhuR3FWQnNGMW1sTkpIRGg3aWRaVEpucXVwZTdtVEQwNTBIQnc1WUFtWDRp?=
 =?utf-8?B?MUdnVFZkVmhrVFZqSFdWMHZkbVFpK2RaMmlJdmh3b3B3WEtEamZrclBWQlZu?=
 =?utf-8?B?a1hXU2JSNStpUjBVMU1zR0RDNnlyNzNqazlpSTBOWW1wQ0NwbTdKMS94Rm1I?=
 =?utf-8?B?dHkvV1Vlei9mNFZ5SlVmaENqMStJRmpmU1AzV0puZUFYclZ6dXR0OWYweVg0?=
 =?utf-8?Q?giCCst++s/hywN6k=3D?=
X-Exchange-RoutingPolicyChecked: i8/67R+HK0G0bWL+tJqEE5GX4FxSRIV8JOXXVaGB1FUfWMQgO93JBiL0ICcMaUWzgDlf8jsmYSN0o+MHMlnwkWVpo7Q+i6eGnEZQdc5xi/1gvufdDTQ/UryRmZ89XIOQtLblRLgEI5l57t3jYakFvsbgyc/UUgGw+iqDxS4w8lLTM5qdYljfuJROBvCAAUCcZdX9W9SGK8/j+JzF7xIx2l4ge6r0jHQXU6VIipmk7dlB72ETaiaKLzpoLFHT5geaYPgPHWSE4z0NzwgtkuXC0s9aOydpXEKsdJz/5UWd96qWzpGaRMLouDOetrUJujxKA7dSstelNpXDL+43IxAAiw==
X-MS-Exchange-CrossTenant-Network-Message-Id: cfe798b5-f4b2-4709-2c11-08df6575a336
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:33:23.4412 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tfbe0OwGJ59TRAiSAOeptIkoalyJfyzCrUmdCmqeYYGVXHhixunPvQafkgFxy9YVxYCtEKPi8dDpzOaSMCWakjLjMk7/JhlXLq9IIsFzCp8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6925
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> Move intel_dp_mode_valid_format() and intel_dp_mode_valid() after the
> DSC compressed bpp helpers, so that a follow-up change can validate the
> MSA placement WA for DSC modes using these helpers, without a forward
> declaration.
>
> No functional changes.
>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>


Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 398 ++++++++++++------------
>   1 file changed, 199 insertions(+), 199 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index f5b54ebb19f2..e785a1488c1b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -2017,205 +2017,6 @@ static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
>   	return found;
>   }
>   
> -static enum drm_mode_status
> -intel_dp_mode_valid_format(struct intel_connector *connector,
> -			   const struct drm_display_mode *mode,
> -			   int target_clock,
> -			   enum intel_output_format sink_format)
> -{
> -	struct intel_display *display = to_intel_display(connector);
> -	struct intel_dp *intel_dp = intel_attached_dp(connector);
> -	enum intel_output_format output_format;
> -	int max_rate, mode_rate, max_lanes, max_link_clock;
> -	struct intel_dp_link_config max_bw_config;
> -	u16 dsc_max_compressed_bpp = 0;
> -	enum drm_mode_status status;
> -	bool msa_wa_uncompressed_valid;
> -	bool msa_wa_needed;
> -	bool dsc = false;
> -	int num_joined_pipes;
> -	int link_bpp_x16;
> -
> -	status = intel_dp_sink_format_valid(connector, mode, sink_format);
> -	if (status != MODE_OK)
> -		return status;
> -
> -	output_format = intel_dp_output_format(connector, sink_format);
> -
> -	intel_dp_link_caps_get_max_bw_config(intel_dp->link.caps, &max_bw_config);
> -	max_link_clock = max_bw_config.rate;
> -	max_lanes = max_bw_config.lane_count;
> -
> -	max_rate = intel_dp_max_link_data_rate(intel_dp, max_link_clock, max_lanes);
> -
> -	link_bpp_x16 = intel_dp_mode_min_link_bpp_x16(connector, mode,
> -						      output_format);
> -	mode_rate = intel_dp_link_required(max_link_clock, max_lanes,
> -					   target_clock, mode->hdisplay,
> -					   link_bpp_x16, 0);
> -
> -	msa_wa_needed = intel_dp_msa_wa_mode_needed(intel_dp, connector, max_link_clock);
> -	msa_wa_uncompressed_valid = !msa_wa_needed ||
> -		intel_dp_msa_wa_mode_valid_uncompressed(intel_dp, connector, mode,
> -							output_format, target_clock,
> -							max_link_clock, max_lanes,
> -							max_rate);
> -
> -	/*
> -	 * We cannot determine the required pipe‑join count before knowing whether
> -	 * DSC is needed, nor can we determine DSC need without knowing the pipe
> -	 * count.
> -	 * Because of this dependency cycle, the only correct approach is to iterate
> -	 * over candidate pipe counts and evaluate each combination.
> -	 */
> -	status = MODE_CLOCK_HIGH;
> -	for_each_joiner_candidate(connector, mode, num_joined_pipes) {
> -		int dsc_slice_count = 0;
> -
> -		status = intel_pfit_mode_valid(display, mode, output_format, num_joined_pipes);
> -		if (status != MODE_OK)
> -			continue;
> -
> -		if (intel_dp_has_dsc(connector)) {
> -			int pipe_bpp;
> -
> -			dsc_slice_count = intel_dp_dsc_get_slice_count(connector,
> -								       target_clock,
> -								       mode->hdisplay,
> -								       num_joined_pipes);
> -
> -			/*
> -			 * TBD pass the connector BPC,
> -			 * for now U8_MAX so that max BPC on that platform would be picked
> -			 */
> -			pipe_bpp = intel_dp_dsc_compute_max_bpp(connector, U8_MAX);
> -
> -			/*
> -			 * Output bpp is stored in 6.4 format so right shift by 4 to get the
> -			 * integer value since we support only integer values of bpp.
> -			 */
> -			if (intel_dp_is_edp(intel_dp)) {
> -				dsc_max_compressed_bpp =
> -					drm_edp_dsc_sink_output_bpp(connector->dp.dsc_dpcd) >> 4;
> -
> -				dsc = dsc_max_compressed_bpp && dsc_slice_count;
> -			} else if (drm_dp_sink_supports_fec(connector->dp.fec_capability)) {
> -				unsigned long bw_overhead_flags = 0;
> -
> -				if (!drm_dp_is_uhbr_rate(max_link_clock))
> -					bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
> -
> -				dsc = intel_dp_mode_valid_with_dsc(connector,
> -								   max_link_clock, max_lanes,
> -								   target_clock, mode->hdisplay,
> -								   num_joined_pipes,
> -								   output_format, pipe_bpp,
> -								   bw_overhead_flags);
> -			}
> -		}
> -
> -		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
> -			status = MODE_CLOCK_HIGH;
> -			continue;
> -		}
> -
> -		if (mode_rate > max_rate && !dsc) {
> -			status = MODE_CLOCK_HIGH;
> -			continue;
> -		}
> -
> -		if (!dsc && !msa_wa_uncompressed_valid) {
> -			status = MODE_CLOCK_HIGH;
> -			continue;
> -		}
> -
> -		status = intel_mode_valid_max_plane_size(display, mode, num_joined_pipes);
> -		if (status != MODE_OK)
> -			continue;
> -
> -		if (!dsc)
> -			dsc_slice_count = 0;
> -
> -		if (!intel_dp_dotclk_valid(display,
> -					   target_clock,
> -					   mode->htotal,
> -					   dsc_slice_count,
> -					   num_joined_pipes)) {
> -			status = MODE_CLOCK_HIGH;
> -			continue;
> -		}
> -
> -		break;
> -	}
> -
> -	if (status != MODE_OK)
> -		return status;
> -
> -	return intel_dp_mode_valid_downstream(connector, mode,
> -					      target_clock, sink_format);
> -}
> -
> -static enum drm_mode_status
> -intel_dp_mode_valid(struct drm_connector *_connector,
> -		    const struct drm_display_mode *mode)
> -{
> -	struct intel_display *display = to_intel_display(_connector->dev);
> -	struct intel_connector *connector = to_intel_connector(_connector);
> -	const struct drm_display_info *info = &connector->base.display_info;
> -	struct intel_dp *intel_dp = intel_attached_dp(connector);
> -	int target_clock = mode->clock;
> -	enum drm_mode_status status;
> -
> -	status = intel_cpu_transcoder_mode_valid(display, mode);
> -	if (status != MODE_OK)
> -		return status;
> -
> -	if (mode->flags & DRM_MODE_FLAG_DBLCLK)
> -		return MODE_H_ILLEGAL;
> -
> -	if (mode->clock < 10000)
> -		return MODE_CLOCK_LOW;
> -
> -	if (intel_dp_hdisplay_bad(display, mode->hdisplay))
> -		return MODE_H_ILLEGAL;
> -
> -	if (intel_dp_is_edp(intel_dp)) {
> -		status = intel_panel_mode_valid(connector, mode, &target_clock);
> -		if (status != MODE_OK)
> -			return status;
> -	}
> -
> -	if (!intel_dp_mode_valid_m_n(intel_dp, target_clock))
> -		return MODE_CLOCK_HIGH;
> -
> -	/*
> -	 * TODO: Even when using a 4:2:0 sink_format intel_dp_output_format()
> -	 * will always choose a 4:4:4 output_format if the DFP can do the
> -	 * 4:4:4->4:2:0 conversion for us. Thus a mode may still be rejected
> -	 * if we only have enough DP link bandwidth for 4:2:0 but not for
> -	 * 4:4:4. Another attempt with an explicit 4:2:0 output_format might
> -	 * be needed here. intel_dp_compute_config() would need the same
> -	 * logic, or else the actual modeset would still fail.
> -	 *
> -	 * Also a lot of the checks only depend on output_format but not
> -	 * sink_format, so we are potentially doing redundant work by
> -	 * testing the same output_format for two different sink_formats.
> -	 */
> -	if (drm_mode_is_420_only(info, mode)) {
> -		status = intel_dp_mode_valid_format(connector, mode, target_clock,
> -						    INTEL_OUTPUT_FORMAT_YCBCR420);
> -	} else {
> -		status = intel_dp_mode_valid_format(connector, mode, target_clock,
> -						    INTEL_OUTPUT_FORMAT_RGB);
> -
> -		if (status != MODE_OK && drm_mode_is_420_also(info, mode))
> -			status = intel_dp_mode_valid_format(connector, mode, target_clock,
> -							    INTEL_OUTPUT_FORMAT_YCBCR420);
> -	}
> -
> -	return status;
> -}
> -
>   bool intel_dp_source_supports_tps3(struct intel_display *display)
>   {
>   	return DISPLAY_VER(display) >= 9 ||
> @@ -3300,6 +3101,205 @@ bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
>   					       bw_overhead_flags);
>   }
>   
> +static enum drm_mode_status
> +intel_dp_mode_valid_format(struct intel_connector *connector,
> +			   const struct drm_display_mode *mode,
> +			   int target_clock,
> +			   enum intel_output_format sink_format)
> +{
> +	struct intel_display *display = to_intel_display(connector);
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
> +	enum intel_output_format output_format;
> +	int max_rate, mode_rate, max_lanes, max_link_clock;
> +	struct intel_dp_link_config max_bw_config;
> +	u16 dsc_max_compressed_bpp = 0;
> +	enum drm_mode_status status;
> +	bool msa_wa_uncompressed_valid;
> +	bool msa_wa_needed;
> +	bool dsc = false;
> +	int num_joined_pipes;
> +	int link_bpp_x16;
> +
> +	status = intel_dp_sink_format_valid(connector, mode, sink_format);
> +	if (status != MODE_OK)
> +		return status;
> +
> +	output_format = intel_dp_output_format(connector, sink_format);
> +
> +	intel_dp_link_caps_get_max_bw_config(intel_dp->link.caps, &max_bw_config);
> +	max_link_clock = max_bw_config.rate;
> +	max_lanes = max_bw_config.lane_count;
> +
> +	max_rate = intel_dp_max_link_data_rate(intel_dp, max_link_clock, max_lanes);
> +
> +	link_bpp_x16 = intel_dp_mode_min_link_bpp_x16(connector, mode,
> +						      output_format);
> +	mode_rate = intel_dp_link_required(max_link_clock, max_lanes,
> +					   target_clock, mode->hdisplay,
> +					   link_bpp_x16, 0);
> +
> +	msa_wa_needed = intel_dp_msa_wa_mode_needed(intel_dp, connector, max_link_clock);
> +	msa_wa_uncompressed_valid = !msa_wa_needed ||
> +		intel_dp_msa_wa_mode_valid_uncompressed(intel_dp, connector, mode,
> +							output_format, target_clock,
> +							max_link_clock, max_lanes,
> +							max_rate);
> +
> +	/*
> +	 * We cannot determine the required pipe‑join count before knowing whether
> +	 * DSC is needed, nor can we determine DSC need without knowing the pipe
> +	 * count.
> +	 * Because of this dependency cycle, the only correct approach is to iterate
> +	 * over candidate pipe counts and evaluate each combination.
> +	 */
> +	status = MODE_CLOCK_HIGH;
> +	for_each_joiner_candidate(connector, mode, num_joined_pipes) {
> +		int dsc_slice_count = 0;
> +
> +		status = intel_pfit_mode_valid(display, mode, output_format, num_joined_pipes);
> +		if (status != MODE_OK)
> +			continue;
> +
> +		if (intel_dp_has_dsc(connector)) {
> +			int pipe_bpp;
> +
> +			dsc_slice_count = intel_dp_dsc_get_slice_count(connector,
> +								       target_clock,
> +								       mode->hdisplay,
> +								       num_joined_pipes);
> +
> +			/*
> +			 * TBD pass the connector BPC,
> +			 * for now U8_MAX so that max BPC on that platform would be picked
> +			 */
> +			pipe_bpp = intel_dp_dsc_compute_max_bpp(connector, U8_MAX);
> +
> +			/*
> +			 * Output bpp is stored in 6.4 format so right shift by 4 to get the
> +			 * integer value since we support only integer values of bpp.
> +			 */
> +			if (intel_dp_is_edp(intel_dp)) {
> +				dsc_max_compressed_bpp =
> +					drm_edp_dsc_sink_output_bpp(connector->dp.dsc_dpcd) >> 4;
> +
> +				dsc = dsc_max_compressed_bpp && dsc_slice_count;
> +			} else if (drm_dp_sink_supports_fec(connector->dp.fec_capability)) {
> +				unsigned long bw_overhead_flags = 0;
> +
> +				if (!drm_dp_is_uhbr_rate(max_link_clock))
> +					bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
> +
> +				dsc = intel_dp_mode_valid_with_dsc(connector,
> +								   max_link_clock, max_lanes,
> +								   target_clock, mode->hdisplay,
> +								   num_joined_pipes,
> +								   output_format, pipe_bpp,
> +								   bw_overhead_flags);
> +			}
> +		}
> +
> +		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
> +			status = MODE_CLOCK_HIGH;
> +			continue;
> +		}
> +
> +		if (mode_rate > max_rate && !dsc) {
> +			status = MODE_CLOCK_HIGH;
> +			continue;
> +		}
> +
> +		if (!dsc && !msa_wa_uncompressed_valid) {
> +			status = MODE_CLOCK_HIGH;
> +			continue;
> +		}
> +
> +		status = intel_mode_valid_max_plane_size(display, mode, num_joined_pipes);
> +		if (status != MODE_OK)
> +			continue;
> +
> +		if (!dsc)
> +			dsc_slice_count = 0;
> +
> +		if (!intel_dp_dotclk_valid(display,
> +					   target_clock,
> +					   mode->htotal,
> +					   dsc_slice_count,
> +					   num_joined_pipes)) {
> +			status = MODE_CLOCK_HIGH;
> +			continue;
> +		}
> +
> +		break;
> +	}
> +
> +	if (status != MODE_OK)
> +		return status;
> +
> +	return intel_dp_mode_valid_downstream(connector, mode,
> +					      target_clock, sink_format);
> +}
> +
> +static enum drm_mode_status
> +intel_dp_mode_valid(struct drm_connector *_connector,
> +		    const struct drm_display_mode *mode)
> +{
> +	struct intel_display *display = to_intel_display(_connector->dev);
> +	struct intel_connector *connector = to_intel_connector(_connector);
> +	const struct drm_display_info *info = &connector->base.display_info;
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
> +	int target_clock = mode->clock;
> +	enum drm_mode_status status;
> +
> +	status = intel_cpu_transcoder_mode_valid(display, mode);
> +	if (status != MODE_OK)
> +		return status;
> +
> +	if (mode->flags & DRM_MODE_FLAG_DBLCLK)
> +		return MODE_H_ILLEGAL;
> +
> +	if (mode->clock < 10000)
> +		return MODE_CLOCK_LOW;
> +
> +	if (intel_dp_hdisplay_bad(display, mode->hdisplay))
> +		return MODE_H_ILLEGAL;
> +
> +	if (intel_dp_is_edp(intel_dp)) {
> +		status = intel_panel_mode_valid(connector, mode, &target_clock);
> +		if (status != MODE_OK)
> +			return status;
> +	}
> +
> +	if (!intel_dp_mode_valid_m_n(intel_dp, target_clock))
> +		return MODE_CLOCK_HIGH;
> +
> +	/*
> +	 * TODO: Even when using a 4:2:0 sink_format intel_dp_output_format()
> +	 * will always choose a 4:4:4 output_format if the DFP can do the
> +	 * 4:4:4->4:2:0 conversion for us. Thus a mode may still be rejected
> +	 * if we only have enough DP link bandwidth for 4:2:0 but not for
> +	 * 4:4:4. Another attempt with an explicit 4:2:0 output_format might
> +	 * be needed here. intel_dp_compute_config() would need the same
> +	 * logic, or else the actual modeset would still fail.
> +	 *
> +	 * Also a lot of the checks only depend on output_format but not
> +	 * sink_format, so we are potentially doing redundant work by
> +	 * testing the same output_format for two different sink_formats.
> +	 */
> +	if (drm_mode_is_420_only(info, mode)) {
> +		status = intel_dp_mode_valid_format(connector, mode, target_clock,
> +						    INTEL_OUTPUT_FORMAT_YCBCR420);
> +	} else {
> +		status = intel_dp_mode_valid_format(connector, mode, target_clock,
> +						    INTEL_OUTPUT_FORMAT_RGB);
> +
> +		if (status != MODE_OK && drm_mode_is_420_also(info, mode))
> +			status = intel_dp_mode_valid_format(connector, mode, target_clock,
> +							    INTEL_OUTPUT_FORMAT_YCBCR420);
> +	}
> +
> +	return status;
> +}
> +
>   bool
>   intel_dp_get_connector_max_link_config(struct intel_connector *connector,
>   				       const struct link_config_limits *limits,
