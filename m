Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8AC606A329
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 14:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aZP9IlAS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 245F010E6EC;
	Mon, 14 Dec 2026 14:27:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 629FF10E6EC;
 Mon, 14 Dec 2026 14:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797258420; x=1828794420;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=6J6b8T9iwONVUtpGfa9/zcm3+9yBz+e6rrezcQrMfTM=;
 b=aZP9IlASnsu2OpGxRXqOJ4meR1JXbeEUoIc6r8jN4FdwshABJe6QwS2w
 8vu/9Zy5i2pNlUeeVDFtT68zWVUHwrVF4ikmGqpTJXgY8jRJNBZmkFtBJ
 LKitJMzrqW2ICj2j+TFzJWm4zi5VkDh6mSRly1ifx9PJzWFMEDOei/9wL
 dGPWyLAV6y3CFgRRdus9g9yBDqY7n9w0l/p2c0kfj1yh81QSx4y4LbaL7
 ddaWNmoF/oSwB1opHeRSKUQEVlKNZGPwLNZqSLBfny67fjHeKI2wVH5Cv
 nmACgCRAsCODjE99TzvhaXgI4kWoY/Png6dZkJBYwUDiCug4bReDssKej w==;
X-CSE-ConnectionGUID: jIFt4ojdRhuAHRzOPq2JMQ==
X-CSE-MsgGUID: HP+ZAsczQGaJmNx3hXV5AA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6162951"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6162951"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:27:00 -0800
X-CSE-ConnectionGUID: VwNgiyjsTFyxZeAd2S4KWQ==
X-CSE-MsgGUID: Z99v7pQIQJSFJ2n6O6CpOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16684555"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:26:59 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:26:58 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:26:58 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.6) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:26:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uH2vp2XRnv0f/bRvM2sBVR0N6tkWqfrkFUbOQuVY2AtJkV43lZa15QtMC9ZYErpb7Go8eq6ECMso22fcdRxCcPUgAc3VUdRAbWYGr7Cj31LpAMHESr7aIP4qnWdaW6m2nIPFFtOyEZt7uXNlP7yQDJBYLRYQbBlbcQBjRmOngVJ84cbsSwEle35X6lkQZAiDNZ2e7Kgu/hEa/E2IJrE/SGFnpQzME2OrkyhDjwwxo9MUtYp82xn1b3G9f+acNB15qmLDVPhLkVfaIerC7kTwVEvy5c3Y5X9Bj+eooEbfLjnErpC5ko5pkjW77QDT4q/bCHz3xAJMsLvm5dXPdoN6Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6J6b8T9iwONVUtpGfa9/zcm3+9yBz+e6rrezcQrMfTM=;
 b=CvnT3R5pw+m2Ut57NNIeQRtkYSkysI5FdxDlMA0tlLNBt23vb5UGhJRMvzuAsD2KutpA8DfhYvdUml2BvZufJaFaavWvfN0FLVP3Dy2Kt/eSvN+QSuSrJGqQHm3n5OQVvT1plmYKD3jp4cRApo5CspcwW0qTKUVNCVYVElWug/zguoV3WeCxJZ6P6l+7xRCGby9FyTlinqNh3h3CEgrv6uHl+38qrd5uCgYmhX63yxtnOcKone89zaeNFD6tq77uLsGDN58Inlqn0dpb5CUJ5Vpc2QfzfCjEFsDAjXYBjT1HNMODIZk7D7d3gDCbVn4cWuDfm5EXQbEzOf/ndcl/uA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by CH4PR11MB508343.namprd11.prod.outlook.com
 (2603:10b6:610:523::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:26:51 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:26:51 +0000
Message-ID: <70bb6ac7-5bf3-4910-a46f-165f166d9bea@intel.com>
Date: Mon, 14 Dec 2026 19:56:42 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/8] drm/i915/color: Clear plane_color_changed on crtc
 state duplication
To: Gil Dekel <gildekel@google.com>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>
CC: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma
 <swati2.sharma@intel.com>, Vidya Srinivas <vidya.srinivas@intel.com>, "Khaled
 Almahallawy" <khaled.almahallawy@intel.com>, Sasha McIntosh
 <sashamcintosh@google.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-2-chaitanya.kumar.borah@intel.com>
 <20261210204942.1270368-1-gildekel@google.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210204942.1270368-1-gildekel@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0190.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b2::10) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|CH4PR11MB508343:EE_
X-MS-Office365-Filtering-Correlation-Id: 295c29f9-54df-428d-ba15-08df59ee4b54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: R/3ZKtI5Ar3YfKxRMtj7RC/RAnEZoyzcIYbTqlIESaHcWMSyd286zmm65wZIg7RRWp9rcUWjNg/RPis2tgAexwGBh7g9Mz9TjvGdEiqq+WDe8RjWLB+Hz+NBQwM1FpDeRfX4YPf7qUvoXjLqsooAC/l/in7bgyN/GxMiNGbMFxW23Q5ULxZU27WkOkATXCBUxYf6piMQO+dAmfaSMv76faOLbV3+uCIdwJZU4LB8KOvSWUTAufW/YFlPNBZSCl9eHjDnoGerWoARcx+08hJcFHMzUJNG2pT3ER8inlJwE+ccd6vTTRjyCYpVZgx+P7lfZz1y/Uu8n0kxLpVs3qTZazWz7pDW9JV+H5HRfQGgbhwSolxjCqbxWnM6+zpMRxGqQ36+SvHE1Q/iFbxrp8HfhWur9m7fU1gmzc7/rg+RBzaEe7vCWHExPyrXJPYf+2HZp4N6kjn0iZDd82EpthItu3HmXMul9Dwf+zTiBLHY5ZDF7HRnEwQ8Ua2eSoPiRY+QFY+plafG6FH2WDB5yH2DvqBs+g+BT0ojf5pK6V/9t2TP2m1BpKkL8/tC17oNmGKeS/CrEKVImItGYPuipqkmFQQDFAzD+RHxG3qdI44rtqm+507rdoymyC1Q5jJpOwdca11uEmytbBD3z6FmfV/1K0S/KjHwyQAnvttZxprqGZk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QnNscVRkT05QZkMrVVJkdVl1OHlxSTA3czlBL1grdVVnczViU09EYnlmdjY4?=
 =?utf-8?B?TUZiN0NYVitZQXdheWhkUWdUdkZlYnNVaW4ra3hSRnFJQWY0VWtnNEZDZDNX?=
 =?utf-8?B?VlpENG9YSU1XeDhldm1xdWtLYXovbHFEeUMyVXE3VDkyT2ZVQ3FTODllUlI5?=
 =?utf-8?B?Tzk2STZzYmhvcHlhc0YzRGhVRHlNbjNJQXdQUVJ0V00zZmZnMkM0cWU2QnB3?=
 =?utf-8?B?YzBaMG5kajk0OVlPaEhqcU5DNGxZZUsyall2ZSt1bStRakxzblo4NHY0ZmJ3?=
 =?utf-8?B?UUVxN29FQ1V1UWpELzZua0Vmdm5LZGtKWFRKbzdRRUR0T1Z5Qko5YjVxcGly?=
 =?utf-8?B?a0dzWnkrUjFHakoySjZDZzh2Zk9Lb2xuZ2NBdFE0cmFnbjVRYllmUWpRK05j?=
 =?utf-8?B?b041V3FWTHRyRmVudWRINEhFU2lWKys1YlJvYUV0ZGFoZUlwZ0Q2VHJnTFBY?=
 =?utf-8?B?SmJHdHNKZ1Vac3l2L1RNdElRQThsZVk2dFFUYzVTMjVCNUJDMnQrYlFoTkph?=
 =?utf-8?B?WndBUWRJUjdYNy9zZ2FJakRMNlVwa292MXNvK29aeCtLcEk4bmNQdHhOQkdH?=
 =?utf-8?B?dGtZUG5uYk5Ta2dET0U0U1BVUGk4bHRydE54TkR1Wk1ZcC9hUE0rRmJGU2Ra?=
 =?utf-8?B?MlloZ08vdTk0MC9rK2ZTQ1dmeEhjVjVDcUpFbjlZdUprNmx4TXgxa21Zbmdq?=
 =?utf-8?B?OWhVYzlndUxyQWJkVEdmekZid3BKTzlGWU8wcWQ0cFZ4dSs0VDZmdTN4RVNQ?=
 =?utf-8?B?bkp3dDB1S1VueVFHZlR0LzZ5cFFqYUpYOU9RMXBKbkpjYmVhbWYvZ096N25L?=
 =?utf-8?B?ZmJWeGM0RnRKRENBZ0VqWmJxZFJpL3JoQ0JSUXZTckZJQ0drVFM2TmVaSm5h?=
 =?utf-8?B?OU9rM3ZLM2xLTWs4ODBtdXJ2eUhpRXhLNjNiZjgvMThxSzFYUkgyNnBFWDNi?=
 =?utf-8?B?ZS81bDFqZU12NzVMM1FNaUVuK1V6ZnRncTE4cE1INngxNHFkT05CS0VSUGtm?=
 =?utf-8?B?dHRaTGJmTFhzNUl2c1JuZnlwRzRGOEpGeEJpN3AwZjI4cXdUbVBTTFRITklm?=
 =?utf-8?B?QlZmRnFNOFM4WHNiNTFmRDdqVWwvaXpoa2x2TDhoTG1NQ2I5citCMDY1Wmhn?=
 =?utf-8?B?YTFGRjJYYlNKZnVoekxwclU5ZXl4cDZQeGVsNzBnZXJYMU94OS9sdUFYYzBn?=
 =?utf-8?B?U3BuaUhNd0tSandkWHk4VGF3MzlJcVB0Rmh0VGtPU0dJdzZNSE1VT0kvMThV?=
 =?utf-8?B?K0NmcklvQUxFcHRWZzV4clZjckJ4UFptNkROdERLL0FlRkZUSkpYZmN3eHFm?=
 =?utf-8?B?WXQvWXlTV3lyL2Y0c2xZeGxneDJ6eDdwZWVDbXhwZnpPcE5WWVJJdVVDNWZJ?=
 =?utf-8?B?Nmp0MmNsd3hRbmdHNTZnRi9SbVBQd3JGRUN4TURjRlRXN0FRTXdkZHkyaDZ2?=
 =?utf-8?B?VzdkVmxZeXVubTdQZStLc0RmQ1NieVBqYmZ5T1U1RlQyK1FsQUM4OXd5Umdu?=
 =?utf-8?B?a2V2UXZPSWFSU2dRcnN6UVRpNHlWdVRBRGExYXVZWXVtZHpvWmRVMytiYjRO?=
 =?utf-8?B?NHVGSzVUUUtnVzVQU0tvQnBMQ2plV0tCK3NQWXRDbHpyNzc2cnFVYmswdlFN?=
 =?utf-8?B?eGNRYWJHcGxPcEZGS2s0TWlWMTl2M0VPcEtqQnQ0VzFlWmI1b2Uxb1Jza0h2?=
 =?utf-8?B?VFBMZ1RDQkJMb1lzejlUTUNqeFdza2huRm1FNHp1c0p2TFlwNmY0ck5PdDlx?=
 =?utf-8?B?WW9MZkk0dlBldXZ0YVlSeTU3WGhVZ0xYcE9IZitzWmZ6T2hna3RTVGt4dnBw?=
 =?utf-8?B?Z1daaGxaNVZGQk16NFZwdXNIOFVncHdMekJMc0tGOFpkWStNRFdpTlltcWE2?=
 =?utf-8?B?MGxqU3BPZlh1M2EyRFR3TXlPRUNxcVRoZ0dLTjZTM0NlbDFyVnhkK3g4NUJ6?=
 =?utf-8?B?RTBIMTFJM21lTEtpRngwejNabXYyQk8yZHBhcWlsM0hFYk5YT0M2RGVSa3ha?=
 =?utf-8?B?S25SMUdEV2JYM05OenkyNlZ4UXMrS2R3TFdTaXozVmYyRWhSOG9Pdkp1QzZn?=
 =?utf-8?B?NnVEcFB4ZnFacXpRd1ZCUXQvU21seXFPblowajhjdGd1UEJHMUZMM3d5RGNr?=
 =?utf-8?B?aEd1VjVSMFNFR1JodlNiMXk4Z3c2blZzQm1tS1BkYmM5bXVOeitkS2xEV2tZ?=
 =?utf-8?B?dmZ0WTlYU3lwblU1b3dlN3UwNG92UG5MVTVRWU9aaklDd3llV0dTaEs4ZU1u?=
 =?utf-8?B?VDNjNk44WHlVcnJZNlBJR3dJSWdNM0oyNU14YUR4Y0RPQjZsTFNsc25PVit0?=
 =?utf-8?B?MDBXVXhiU0NORThFNGN3dWRVNTFzeGI5Z25aM24vQytuNjdiYTBJaThCOEt5?=
 =?utf-8?Q?w4CG8ZoQyyxmKuDk=3D?=
X-Exchange-RoutingPolicyChecked: lboE+dvPnoa9hPLk/t8gkCcnQdrI+0eh6pBNntvekjoxPzd6nVUFVGwZc1hYBtYtIq+AC7vFnpphRtMtac1t7Rtgqk67dqtKq9ax3WqQjlCDFqbr0enyji9QvQz5zfNmFW64+skqDKpT3gXAb1WIbrSb3Jaox1N9zr5ImnK7u40RCW+xEjSxP1sToGPGYwy7kw6gn+E5tbnSpbcxyELPaW4OtkeNOpNFNyGyqPS4u91JEvAEs5KrLwwDtVXWldtT5rpawxfVV+0Ikc7H/5Y1Dgw3ndBk6vss8ioIagfSeLN34r9bp2/2BcA/PVKb31ZdRTSgwwUd77IYnjKp5GTieg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 295c29f9-54df-428d-ba15-08df59ee4b54
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:26:51.4059 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cfbr+m7TPKUjh3vq6iBksOQywpKbHB5mXUwaFhL/d2t8RXnQ41eW4WtBln4ZsnkKkSjGPHpJhG9nKcOZe6vS7/kvKqnMR1Jg5J5PqttYLvw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR11MB508343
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Gil,

Thank you for the review.

On 12/11/2026 2:19 AM, Gil Dekel wrote:
> Hi Chaitanya,
> 
>> Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
>> Cc: stable@vger.kernel.org # v6.19+
> 
> Please drop Cc: stable here (and fold this patch into or after 8/8).
> In a stable tree carrying 1/8 + 2/8 without 8/8,
> intel_plane_clear_hw_state() clears hw before rebuilding the blobs, so
> drm_property_replace_blob() returns true on every flip of a color plane
> anyway. That means 1/8 gives no flip-path benefit in stable while
> introducing the DSB overflow hazard below.
> 

Ack. I will drop the CC stable in the next version.

>> diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
>> index 8badcd4c04ae..0f810461d3fd 100644
>> --- a/drivers/gpu/drm/i915/display/intel_atomic.c
>> +++ b/drivers/gpu/drm/i915/display/intel_atomic.c
>> @@ -269,6 +269,7 @@ intel_crtc_duplicate_state(struct drm_crtc *crtc)
>>   	crtc_state->update_wm_post = false;
>>   	crtc_state->fifo_changed = false;
>>   	crtc_state->preload_luts = false;
>> +	crtc_state->plane_color_changed = false;
> 
> Seconding the DSB overflow catch here: between patches 1/8 and 7/8, if
> a plane with an active 3D LUT is not in the atomic commit and
> skl_ddb_add_affected_planes() pulls it into update_planes after
> intel_plane_atomic_check() (for example when enabling or disabling a
> second output reallocates dbuf slices), plane_color_changed stays false
> -> commit_dsb_max_cmds() allocates 1024 cmds (2048 dwords), while
> icl_plane_update_noarm() still emits the 4915 plain 2-dword 3D LUT
> writes (9830 dwords). assert_dsb_has_room() then drops trailing
> instructions including intel_dsb_interrupt(), causing flip_done
> timeouts.
> 

Ack.

> Because 8/8 depends on patches 2-7, moving 8/8 before 1/8 isn't
> possible; folding this into (or right after) 8/8 keeps bisection and
> stable trees safe.

I will move it past patch 8.

> Alternatively, sizing the commit DSB at commit time
> in intel_atomic_dsb_finish() from the same predicate
> icl_plane_update_noarm() uses would guarantee check-time and
> commit-time can't diverge.
> 

I would avoid this for now since intel_atomic_dsb_finish() would need a 
second pass over the plane states, with a filter that has to stay in 
sync with intel_crtc_planes_update_noarm().

Longer term I would like finer-grained sizing. Today any plane
LUT/CSC blob update sizes the DSB for the 3D LUT as well, even when
no 3D LUT is written. Computing the size at commit time from the same
predicate the gate uses is a natural way to get there, so I will look
at it as a follow-up.

Regards

Chaitanya

> Assisted-by: Gemini, Claude

