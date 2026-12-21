Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E79606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 03:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GmktJhw+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 256E910E20D;
	Mon, 21 Dec 2026 03:11:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F310010E20D
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 03:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797822682; x=1829358682;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=fbT0kZMLm/jm/dpIlj+CkHVzcj5y8ngRoYOQEsoYIS8=;
 b=GmktJhw+O88+/mJzoOs/Q03c5h7v9HvBHasssgPhFvpTabEIcsUWoRFH
 84lJrU3+9ViXPeX3gEsHoX34SvgijghrrjHUbYZwwiT1G+XXWJ8FoIXuO
 KmIzavHaDfdmagpGxeRSEJnLiRvze7KaY55AAr+Q24aNgFSfAdZMcpS14
 +Yi5qeO0ecmm0fJWItQAnxpnOzeDI0DS92TrETscV98we8SThrYzE8ozo
 5pcE3K/C99bRKHHVDrB7bDpRV3whTU2NvvHPm6EU9g6cbNy9R8KdrHhmI
 6qz64JFP/N+TpSd13Zp4NsBtDpTv20XIZYqyfXmAAOi2nZsUeRc/MuJn0 w==;
X-CSE-ConnectionGUID: rbGJPU+QTsaOaOla4TcdNw==
X-CSE-MsgGUID: IuXmLiX3Td63v9saFSc6Jg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6916511"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6916511"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 19:11:20 -0800
X-CSE-ConnectionGUID: sBuMLFFwTmq4igUcidfWMw==
X-CSE-MsgGUID: aeNCRQ20TQuRH0p+SgsSzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; d="scan'208";a="19107614"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 19:11:20 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 19:11:20 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 19:11:20 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.34) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 19:11:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U30cu803Z/qRN9gNMquljT8o/L2iRzdISacshuS5O8wuB1CBbJhceC//c9q0GT0THBAikLnc3FHHCyPsFBeXbiR/4zHSBrw5EadmsWc6RmmDA1lZiOO0ROs8lNJw2WRyaSnMETAceY6FRMsR2nzUHpK8wu30VpSbDidTmZgTtfIs87U76I1WzDbIzipPs4gm8lWwpw6FC1g6s3AjrZW8j681FfCUcmRw/npysF5Q0HI/5q8LSdEhh9WyusQCZFjm2K+bq/GS7azgVNOlFzwv5W/cbCOiwmPDcVy9EdtXHPmbHZjR6ivPU85Ja6sev+hwyNg+826fwkD8Ct4iv3q97w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fbT0kZMLm/jm/dpIlj+CkHVzcj5y8ngRoYOQEsoYIS8=;
 b=ZvDALb3mkpwjuZC46K9mvNHgNZRGsHY5t7m4Lz3Cc010LQvfi+lz1I1q4WW7jz7zLacisDsiPr8NHRWTSvAEEaynJnAbu+vHvRtuskOSy9aObBszpwGwOrIjc24AoTD+gwwRHfymfLnF+xcqbbs4NbTUtb4ChEUIx1wS9mmrmBjY7zIyKNTwcHoBMfuoJ9xPRDI7WVT25M8rUl42QZdF8Jul+LpUjh959dd3y4US+CSMlSdILK9IDXmwEPTJ7Bxl1qE+YrcWGhc81iNmtYoYIwkvESpx3+D/HI3jJNmN00VXdrOd/bM8ivdCYcF8Mz5CgUsN0aqpIB19Jt4OnzNwgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7821.namprd11.prod.outlook.com (2603:10b6:208:3f0::22)
 by DS0PR11MB6495.namprd11.prod.outlook.com (2603:10b6:8:c1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 03:11:14 +0000
Received: from IA1PR11MB7821.namprd11.prod.outlook.com
 ([fe80::6518:db96:947d:6203]) by IA1PR11MB7821.namprd11.prod.outlook.com
 ([fe80::6518:db96:947d:6203%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:11:14 +0000
Message-ID: <8b4aeb70-4df0-48b3-ad0a-02cefdc1bcb2@intel.com>
Date: Sun, 20 Dec 2026 19:11:11 -0800
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?B?UmU6IOKckyBYZS5DSS5CQVQ6IHN1Y2Nlc3MgZm9yIGRybS94ZS9ndWM6?=
 =?UTF-8?Q?_Test_GuC_v70=2E86=2E0_for_BMG=2C_NVL-P=2C_CRI_=28rev2=29?=
To: <intel-xe@lists.freedesktop.org>
References: <20261217033026.3889931-2-julia.filipchuk@intel.com>
 <179764355526.35704.12004506965725687763@4e37c511c3a2>
Content-Language: en-US
From: Julia Filipchuk <julia.filipchuk@intel.com>
Organization: Intel
In-Reply-To: <179764355526.35704.12004506965725687763@4e37c511c3a2>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR05CA0054.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::29) To IA1PR11MB7821.namprd11.prod.outlook.com
 (2603:10b6:208:3f0::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7821:EE_|DS0PR11MB6495:EE_
X-MS-Office365-Filtering-Correlation-Id: 208a8a89-f1d9-4907-624e-08df5f10126f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261009223027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 4Ej4N8h1tJQ+/Lcsn0Pp72uOkZCOFcQE/e8nca4Fr9kY7acwc6zWAu/7qxaBs9uxU9onFr39Uo5/sbllFHXk1FnZzIgaYW3/HL1/uTWo8/+HFCqWo0azOo4Cm5xK2mFQKpfkMtCEa1vZNmwxMtQu1Rfub3Za8p1WDq32bJptgAVuYWv9n9WsYkNpYmaNlyrsKFS5CKqiU4PAdU+a/p0H0VZIt2O/8yWC87nQ966QtyS03t+r3hyAcN3cAdlF8FUmh303ME2Vi5TRXSDuJmXddacQD+fmAn6iCqi09iIRf9EJb7G9ozO/v7b4jY++rNhMi0diHwKZwWlxf8A9ApTBfn1jBJu4+2Zv017kzWvijYTeMfYLPbv8UYCAeKKDa1HZAsmTvUGxBdk8G+9OwDvPXg/DD31lWVPRYFGn2iEUOO76nc6ckHiZDqjgjK9Gp23H4Vq9DKm87dDWQOWr3a3ZGLGoL4hpC2TH74hmQq3ShnX0zIGHSV0Qv+IjGTH+/X11RNaxatIOPXmlV+ukEGu6EThMOnppsub8WTQs1Zn0x+WO4yM4c0F/+djk7f5WIRni7fdIImwSgWyi5fG5/nUUogUtOhczbpnpbVyuCDjmOuoHk1badZZcZ4g0FPKFaegvuYYZVgSb84w/2a3Eb+wTgzxPi8g41B0V/7g/eXTKF/c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB7821.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SHZqcUJUYVlGL1Zkd2d2dTU2WktIZmc0UEsyVkRPWnV4M0Nqa01jNmFUd01q?=
 =?utf-8?B?Rkp4ZEVtSWVNVCtKaFlCK2RrU1F0K0EzTmRQTUFvclBQcG91cFR4YmxnMWhF?=
 =?utf-8?B?WFRaR28vMVhZSFhEOVdXdWlYWWVwVWI0bDc0clYwNGVUL3FQRDRndTN0RStH?=
 =?utf-8?B?NmpjcnNYdm5FOVZJaU1LWlVmK3dWcUI5ZkR2cGVmeE5vL1p3bko1UnF0RWZW?=
 =?utf-8?B?d0trcHdtVm9PNkNVbG5YenNXSmNTUitFZ254UFgrVWRUMVdkMFpqai9RYkZQ?=
 =?utf-8?B?YmVMNzJ6VDduQ2xBcWdjSll0RVpBaVVoaSt6a3A1c2poL2tuekkvbjI1OXoy?=
 =?utf-8?B?L2llZVdtTEErd3pQL0RMNjk3RUxYWStKWDJYdDROVHdrbjJ5d0xFNWtVQVg3?=
 =?utf-8?B?c2NIN1ZDVUljRkxhZmo5VmNxNVZLc0E1MkFZQVBjOGwxaDBydmhnMENoQm9P?=
 =?utf-8?B?WWltL1hKWjU1dzlWd1Q0M2wxdmwxZzZONTk4eVJNQk9YYkFOUGFBRFNLNU5v?=
 =?utf-8?B?ajJQSUZ1VkpGM3dRaXNaUzBtb0xUVFVzdktRNTFWN3E4YXRYRWJDcXNVSlY2?=
 =?utf-8?B?RHNtR0l3U0QvSjU0NnVJd1V3MnU1STA5TW9SS0tVUURYaDVrQ25HMkV2VFcw?=
 =?utf-8?B?NW43ZFNhblBmSzY2QnV5VGNWQWFBREFNa1FFUFhQSFBQdEd4em5oaWVNdURh?=
 =?utf-8?B?cXFLL2FJS3pwTTNkVUlGZFNqWkRCbUN6T1R6WEdLa1NrUG5ZMTl6eExqSlk2?=
 =?utf-8?B?RFUwU2RLWDVYWUR2aTgzWlJRQ2FaeVRYUDNJTytNTnNsYlZUZ2F5UjVxVVlK?=
 =?utf-8?B?bnRYMWU2SGJvc0RPMFR5aUF3dFoxSC85YkpnejJtcjEzdEhrdFRZNmhFMDRV?=
 =?utf-8?B?ZnNOajRkdUhEeTBMdUdUWERrbm9QT2d1dVFpNDVuUG5GdEVCeklFT2NtKy9t?=
 =?utf-8?B?emJiK1pJRHkxMkNSY1J1Y1JhT2w0bTdEZmpPVzQ1VzYzUUlRVTdzQmFhMGg1?=
 =?utf-8?B?a1ppV3NsVU5FK3F4THZ0T3RVTmphME9SQUlNNnN0YkJZVmxFWFI0SFFMbjhV?=
 =?utf-8?B?YVQyN3g0MXV2dHROdGNLTTVvbHU1RXNrWjN2Z2VvS0pOV3hxZVZBeStHc2xS?=
 =?utf-8?B?WW9ObFB5aUhtV0owTFkySGRRUE5GZTNqbnhySWpDS1dpQ0N1Wm1OSU4veGpK?=
 =?utf-8?B?ZVBsaVV5VnFvQVErT2lMeVdtL1dYTENvRWZackExc1ErZWh1K2dGZXN5SmRy?=
 =?utf-8?B?RkFDbGltZy9NNVloa2o0SHVmaU9WcStRK09wT2VMblhNd29NdzkxVk5YbTR5?=
 =?utf-8?B?NTI0MkJQbkxlWDVzdktyem9EWlg3QlpnTjBlUmlTMlBBMzZENi9HMUhzZFV4?=
 =?utf-8?B?ekREZmpYMXRuUnNBQmtnQml2UHFoYStxRnAyZjEyMXJOd3Z0b3BWcnBHOXlC?=
 =?utf-8?B?SnN5SFgrcHBmQUcrMWVsOVlkYmFPU0FoNTJIWkVJNzZnY0w1VHcwR2QvOVc2?=
 =?utf-8?B?aU83Tk1kL2JkNEZwRTFMdGUvVnc2TlZkd0o0ck4vUEExdzhBWEtpaitPd0Yy?=
 =?utf-8?B?VTk3WEpmS1hnUHdYVzZMQjQ5VWk2czV3Nmp1d0tOakpVTC9oRmpZbFFyczNh?=
 =?utf-8?B?TXFtajNudFVlSWxzZkl2UkEvVDFzNlFDWG4yS1U1WUI0OUtFWUZid3Y2d1Vs?=
 =?utf-8?B?OVpKbUo4OTQxbkVYUDhSS1dZbXJLcDlqY1ZML1Mzbm1BbU5CZStHYkpwdzNk?=
 =?utf-8?B?WG5nTklCWnVqQlRiMVUvbjRja0NvczdSaHlDVGZGSS9laXlZWEoyNEN1cGwx?=
 =?utf-8?B?WFhTNGh3aGRraVlXdkp4Y0hXcHpaQkZXUTg3Q20vS3lVemNxRkQzTm1WNFlB?=
 =?utf-8?B?cDdHcGk2c0RsRTViWmJNWmJ6ZlpFZ01qbnNMWnlpU01rM3UrVGw5akFJSDcx?=
 =?utf-8?B?S29uckdOMkJFbmowZ001NWNYSmo2VmtqYjBpclRVNWFIMDUvc0lnTE5FSVla?=
 =?utf-8?B?d3BYbkNRbThuRkZsWXgzeXpNRHRpa2RHKy9VUnZuc2R2aEJ0YjdpczQ5dUxO?=
 =?utf-8?B?N1pBV2dBYk9aeXBBa3JLcU1sQlI2Wk5hL0d6NXBINXZKbEQvREFjcCtvVGxU?=
 =?utf-8?B?WkJER1FJMmxMUTdSYk9qOCtKYmRvYlR2Ymt6NUkxSGRnalNtZWZ2a3NQWkFo?=
 =?utf-8?B?QTJCRzlHZUttOEFDMnM0SkowY0dWVWppMnpnOXJNSVZJUE5VRzlGckt2S3Jn?=
 =?utf-8?B?azBieVgyZG80aWFFa1lOckoxTlA5T1ROY2t3Tk1Pdmp4UXVTbFdlY2NoRHlL?=
 =?utf-8?B?TW1TMXMrVWxPV2hXZ3RGdUw5UlRRa0gwcWlaMkU4R1B1NHVIa29pa3JjTmlI?=
 =?utf-8?Q?iK+aaevB0K4FL7gs=3D?=
X-Exchange-RoutingPolicyChecked: YHYFFS/JpkFQ62fT+S+UyZsHgLcWlwAQpc3rjiSN8LjGgsgNfm1N4BUodNPBs1Grz3uvmNI8ySBSLzC6hZ4WDNm8U6sAOB4RY1T93hKm7/Hmc7sUHGYBFzTNOxNwdjBrvrKnCakePtYKk7pXdRtwNgsdRwFZeTwADh7ZcWw7B6yuJJnLzfj3t1SvPHtdLW/yrSdnd2bLWiZpRJr0j/3MFmIuGyq6OwBHu+xXCwH4ezkMyGLzKqYDwqjx7gHOYnTpuGEsuEgHFbq4gL7eHY1/ZcZXAfczt7Ih/2ljU3QiddVO9FW1D7UHDRChltLE6k8Dvzj04YclJawXHEluRc6eFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 208a8a89-f1d9-4907-624e-08df5f10126f
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7821.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:11:14.6057 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V8tpRKCVKPWusS9ExaO8ECivOyfPIhYJGjwiWqQuKsOgFE8GvoX1dapKLAVFSUl+QTXlJ3ta9Bg8v8rF4wEcE9/JtrTS7GDhSaNAzaJhdPI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6495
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Results good.

> Participating hosts (15 -> 14)
> ------------------------------
> 
>   Missing    (1): bat-bmg-1 

Missing platform covered by bat-bmg-3.

