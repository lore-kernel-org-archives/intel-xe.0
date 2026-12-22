Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806A5606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 09:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kzynM0Rp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FDC110E46E;
	Tue, 22 Dec 2026 09:37:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6619E10E46E
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 09:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797932225; x=1829468225;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:mime-version;
 bh=kui6Mqv1nuiLH6zp/2wQJ5u4jmJ2Jti2++CDvOoaTB0=;
 b=kzynM0RpErN9STeuCC+fv1YHF2Pd3s6r04gNTkAj7NvE98l/tN3cl5u1
 0bGLYmVzo3BUT1BENYswAOTVcnw2D29nR2kPwSPq1SmJ/ICgNaXjyjWuP
 Qf63ooeD2107eLJOeR/43kiBuUUHxOF6u4EKqFXqbXkVkhNx5QAvUsWg5
 A1bCH//eNUIzn9z6w99UuanBmRoJ9/5H/EgHA8lULGBWG0tnQRbms7L4D
 o0boKEQElpn5lNuVelYBrmxaz2dv/QLObJanDX5mPzxex6eEl6lASQP9u
 FY+CSt6YZMtdxvb4cd7Wk196Yjh+q7FZSonb9aOv+egLgrRAwL3AlUUe9 g==;
X-CSE-ConnectionGUID: vNr6DsWCRcuVgreVKkMqLA==
X-CSE-MsgGUID: LeEHY+AzTiSvlt61J49qTg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7037098"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208,217";a="7037098"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:37:05 -0800
X-CSE-ConnectionGUID: HS+Si3S2QBycvsfJaHjxcA==
X-CSE-MsgGUID: p4/APYhuSpyto3FXIra9GA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208,217";a="20954692"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:37:05 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:37:04 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 01:37:04 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:37:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x3DFLT1Ew2/t4XNeL0GNZXixCPiOah47UkGeN5nD5H6A08OPll1zoX8MeE4ECUP5pYefnJhOSYdnOQDYop9BttN8SE5dN3TwIE7mEbADKtAxg0XVp5aU7aC99sknxBG7fTQxf7hD2z2eDJOgFf6Gh5G9wHwDoRhz/Guqzp4lK8eCIfemHgNvC0P2K88SxpcZ3YxTjUgDQUVwKooYONlzA3ojf99hxLnWLGCC3+RQRskxCoLW4yB/oXBb7Upn9GzhSjBv6vMrWys9zavauwkd8F3ID/HXTHi0MVjk3Zt0bwvsHsWadMtxmrxH8XW+JA+S+xF7hWaRusAbNKtDO+CwPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kui6Mqv1nuiLH6zp/2wQJ5u4jmJ2Jti2++CDvOoaTB0=;
 b=F0rTk1ERyU2V0+G3OZ4MMnbzaaoEX4xRRWsCdJXQH+ZCkmBVwG91A9N/wwXDzTCF9qQYSgn6yFh57jEupHYsaZNcH3R4GADl8EwhZCAT40oJy+b33JJw3cgwpiZ8hxeT+bP+hRiTvfUWwwpzYEQgCIIsE3PGWNB+nTWMRDtk018qi/ZMi8pH+wz1nPajGEvbMZhOzJBEmtnJeu1mtg/AUXA6gK6zaaPhP4eZU2c6nlE1GmsOlg9G7xo6YTBDcNpwkz1UEyYluDIUGZ9zOAUGwn5J6UPzlJ0ciKPul7AedclWvqOZOQOCJXzHZrxfCDIS95HS0c2Rq3b8dcgT0nmDPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by DM3PPFD7E67F036.namprd11.prod.outlook.com (2603:10b6:f:fc00::f54)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 09:37:02 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:37:01 +0000
Content-Type: multipart/alternative;
 boundary="------------AmMv8bQxXaaOHIkGm1Ehhg1a"
Message-ID: <d06cca33-6925-48e4-9f93-c624ffdb7740@intel.com>
Date: Tue, 22 Dec 2026 15:06:52 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/xe/vram: Use drm_info for VRAM information
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <aravind.iddamsetty@linux.intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
References: <20261222005110.2630921-2-mallesh.koujalagi@intel.com>
 <7880156c-ed5d-4077-bd36-57359a6bf5b3@intel.com>
 <ea1a13be-52ee-4942-963d-7f804c532dae@intel.com>
 <db862c3d-63c2-476e-a6c2-50dfb01edf65@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <db862c3d-63c2-476e-a6c2-50dfb01edf65@intel.com>
X-ClientProxiedBy: MA5PR01CA0058.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b8::12) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|DM3PPFD7E67F036:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c3f0a3a-5286-441b-5148-08df600f216d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|6133799003|10067099003|22082099003|18002099003|8096899003|261009223027099003|261026140227099003|261026121527099003|261022113327099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|11063799006|4143699003|56012099006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: wPRyg50vjExyvn4vZOvCqZtSiViBVf5H5/EE5owlnYw1vDM7vdIGVvvnC3dRD5kDJQADQveoNT2AWCIOl9clP363eCyVrgkyDFRqvjp07BBB/t/ZRMvYA+9f44JLKh9ZDwqsS9vJI8dA8navmheAAY7HYvYYPZlpJmVn451ncdUN/uCGd4KUNGgzShq5gQjcaPe7lfb4+TJqSVl3rwzXFuzv+mXnwrWvBPBCyQdyXDDpx/kKbUR+lcJW2UTUuijCMI4ndbb0xvD0yZ4mkeBiD2j7WLPDf53Lo6cg3a5SZAlhviXSMHI9vragLgtMqpxiOhYNcVXUUACZJIxGMsMVawHWUzTs2gQtY19UG0ssEYdvKlzd3+K/FT1YkkrRHuo3Ho4EsXf68XFaouhYnJQRM3BqcjeMilSwD7ACGTychLcsRry1N6nIKz+zrJvW1o9ShFXnjiRJPpdXHhjexuGfyZKyVd+YOemYVy1rGogOIle1pvUhE47XnHqTyljmm70WVC6GmtxYlLmRjVooidSiOHlFb+VFcEAjbHpkF9sVQnwNqyHEERr/AUnxfNWG/v2Ezn5Ne1RNucmkk2+u1tfT0WblxPd42K/qUSMNGUIQUUJhdMzKZq3i4dp4ZTXKtsdJkUcYoHnX9tr6G6dYo4SUj3wQB/uqH5H+Iz9E1WLh67w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(6133799003)(10067099003)(22082099003)(18002099003)(8096899003)(261009223027099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003)(56012099006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TTVtNnFoTmZhYWtrbVAxVXdybVBJbHdCd3E3MkFvREpKM0JPMHN3VnVHWmM4?=
 =?utf-8?B?dmpIT1g4bStqOUI0OVRWdERMdk4xR2NWYnNObGxkZlVqWXd5SUtZdnpvL0lR?=
 =?utf-8?B?U3BWdmI5Y1BOSWdNODNxSWFzZXpDRWZHdktMTklqRmJubDdxZGxuZjJIQ25r?=
 =?utf-8?B?a3E3ZE5hT1g4bSt2UVhFWjY2Nktjazc3UjhjUGE3aTVFWmVkOFFOeS9BWXNE?=
 =?utf-8?B?MmI1WjZXWUYxcEpoSW0wSWhnN1ZYUUIrNWZNK056b2J0MSt1czRtaVFiMXNI?=
 =?utf-8?B?QzB3Q01GOWNvOTRzNlp2ODhGUURCcUNYMHlEaVpxNXFma1FrWGI2T0tsUUxo?=
 =?utf-8?B?NnRwZ29TY1VCTUVMTzRaS2ZENVROVytEdWZPTEpGRmZpZVlsUDNFZ3RibDVl?=
 =?utf-8?B?bnNhNE55Q2xNMHF2cXVzTktKTG1mRGpLb2RmdThOMXYxcVBqYWJHbmY0d1hZ?=
 =?utf-8?B?OXlScW1qQzRrUi9PZXFiYVlDZTdMZVppVFdGKzlDcDVIV2xTeGlUaUYzeXNl?=
 =?utf-8?B?VjBjdDRJc24vdk0xVUw0ZHZoTVpZV2k5UEEvNHc2SjdzOXVVaVVBQ082Yzdp?=
 =?utf-8?B?Z0NOZ0FSQkRva2ZOaFl3ZEdFcVc3QXMzZFBiSlc4SGEyV3RlVzBobTREQWM0?=
 =?utf-8?B?aFBMUG96VFBNTXJDWlBvaFFwSTYwclZvZFJUM3FuOHhJT1Z3TjJHUWRlNDFv?=
 =?utf-8?B?NXJhaDRxdE1BV055bjVIb281NEovZUs5MlNtVWI2NHRLRms1TFBHeUlNZ3lS?=
 =?utf-8?B?Tmdzc2Q1c001b2U1R3JJbm9YYzgraXFSN1dPMWs3M0xIQi9mZjl0OTFYUFI3?=
 =?utf-8?B?QkRrYkRjbytlb09TRWZNWkhKVVVja3c1ZHVMTENmaXdxYjlKdDhEZEZFMDJH?=
 =?utf-8?B?YjRxWTZHb0xGMjFJOE1TUWl6WHU4blR4RjVqWGRrd1UzZ0hFV2RaK3ZYOFJP?=
 =?utf-8?B?REJtQnNZMkx2bDkrNGJKVGZ0Y0ZNOGM1TjNibzZEY2RCeS9MazM4aHFUSUhB?=
 =?utf-8?B?YkFHQlJFMzhmNlh4V3F2QmVnbjFwaWpOV1NrUVVaUVQxOTFOYjNlTDVHZjBQ?=
 =?utf-8?B?UDlINmIzN3JXNmk5MGlCQ28yajE3NXh3aVArZ0V3Z2o2UHBmRDFuSTRwbjVH?=
 =?utf-8?B?SmF4aG0rRTNUNHI2c3Ayc0w2MmNhcjRMMnlQdSttZHBKdVNGdWNlbTh6QVpq?=
 =?utf-8?B?WFZCVnJvWnZieUt0L2F0bDhqN3dvYUN0Rjh4TGZBeG9LMi9mKzNGNlFsaTVt?=
 =?utf-8?B?VGluQlhVMEE4VnVuakhGVXR3b1BpNmlVTW5MZmtaT0hvRkhEbTgxcFhjdGQr?=
 =?utf-8?B?NXhGUnMwL3lvY1QxSjQ4ZVpCc0R5bnNQV1Bsa3hWeTFqbTg0Ly9Zay9sclBj?=
 =?utf-8?B?ZEtzSFVxNFhMdDlqaHhmV3pMQ3JyMDdXUm4vV0lKZjN6a3JNb1BMRXBsRStM?=
 =?utf-8?B?YjV3TDdnTU5LNkZQTkpoSFhNN3BuSUxYQlM4V1RHTHpiZUpFdE8wTVdYVFNy?=
 =?utf-8?B?ZnN4eENKWlAvek8xOUc3WnB2VTdKTXVKbTlILzNxQW4zYlZjR0tYQTBUY0dV?=
 =?utf-8?B?Ri9maG04YlphQkZrOW9WZ0F1SFNvOGV0ZExydFhOTDFKTTRwUldUZ05hdDNF?=
 =?utf-8?B?ZE5QdnE5SW15ZkFCbG44dWhJa0QvL1BuS2kwWmdnYVRuTVFrU0taUzBsVEVt?=
 =?utf-8?B?YitMQ0tvNzk2M2JhQlgycWpqUWpGa2ZjTEg2d2tPQmkxR0RjY1NMYnNQcEdW?=
 =?utf-8?B?cGJaNWRvYkZrYytGS2pwejNIZll5Vk9LYW02VjIrdzNWVXpscEgxY25ISk9F?=
 =?utf-8?B?Wk55ZUdWYUszQXdxUEtuSGFSMng3OFN2d1lXZGJwMTlycXdKSm5IbTZITlp3?=
 =?utf-8?B?Q2s2OEFhbFR0QmVKVzdrS3BHN1dFTkxhNHhsYlFnNjljeVdJNzdSOWNRZ2FY?=
 =?utf-8?B?cG5wVW0xZFpITWxqSmtZaUVjMElxcVgxV3BYekx0SzluN1RUQkNDaGxFaVpx?=
 =?utf-8?B?a0J0L2ZpK1dEWmp3bzNYNktJMTZaZm15Z25MUzkvRGpadUV0WlJnRlN6eVZs?=
 =?utf-8?B?WXdxazc1OEw4NG1LZ1ZaOFNyM1BFeGc5cFpHTWF4bFBSaHlaNWdYZlNMajdT?=
 =?utf-8?B?RjB6cjg1VXZMNURLQlRGV0FmZ0tQMmhucTZZRTRraXpTQ3VLUTh5R3BrSlJj?=
 =?utf-8?B?TlhneW8vT1ZVNldhWXpWZ09wRzJiZXBnbUo2NHBRYWp2ckNLRDFxby96OGlI?=
 =?utf-8?B?dmpZSGhhVWd1NmYvV0s4MUtQSlNRdWQzL05PUmZYYnI2MG1Wa3Q5ZVNydVRS?=
 =?utf-8?B?ekFIVjNmRHUzNzVKcUZDTjBXRzFPeWduK3FnS0h1QlhFTnlLZEI4Q2FnOXEz?=
 =?utf-8?Q?vQcpnVpqkaeQZAXI=3D?=
X-Exchange-RoutingPolicyChecked: KDic9/0tzT0EF4zD550KZYGdcj45xgzd7tmyVLI1PFzy3a4nXyXLZ03TIIhB/32ko1KiB46HSo/k0t5fsDo/VdE4HPz+JGl2u/hu0Bal4gO2YaHifAZVhJWj6vAUA37jULD2uynleEoNvT5P6V2r2tpBPHRgmPz3LZcxeaSJSUiDbgGrNXDhePuM9PURUR8VkNzwgMLC8IlRXgVkkU1LGQIHdEkR8pv8FMDDtpiR8OUEikxE/XLUrJUH1yBtghIZobwtt6J3PfhcrSg1z5AkfJk+Oe7/7GM/fIYIRhReum75cgLZC/iVfXpECQ8V6NxLOtkKtuBZiCplYT+5SH88Ow==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c3f0a3a-5286-441b-5148-08df600f216d
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:37:01.5357 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W4mDIA87ncjlqduW7WQIvyqNM2aNVKvk6vZOIFJ4kHYl4TtqkE9Ds5HLYef4tKRDSfYp9RNkXG/ZI2MnOpXn9dUCJBOJxpmMg+3aP8j9PsY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFD7E67F036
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------AmMv8bQxXaaOHIkGm1Ehhg1a
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 22-12-2026 02:49 pm, Tauro, Riana wrote:
>
> On 22-12-2026 14:34, Mallesh, Koujalagi wrote:
>>
>> On 22-12-2026 12:05 pm, Tauro, Riana wrote:
>>>
>>> On 22-12-2026 06:21, Mallesh Koujalagi wrote:
>>>> VRAM size and range messages describe the device configuration,
>>>> not errors. Use drm_info() to avoid reporting them with a SIGID.
>>>>
>>>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>>>> Cc: Riana Tauro <riana.tauro@intel.com>
>>>> Cc: Badal Nilawar <badal.nilawar@intel.com>
>>>> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>>>> Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using 
>>>> structured xe_log API")
>>>> Reviewed-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>>>> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
>>>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>>>> ---
>>>> v2:
>>>> - Add fix tag. (Riana)
>>>>
>>>> v3:
>>>> - Use "VRAM:" prefix in format string. (Sashiko)
>>>> ---
>>>>   drivers/gpu/drm/xe/xe_vram.c | 27 ++++++++++++++-------------
>>>>   1 file changed, 14 insertions(+), 13 deletions(-)
>>>>
>>>> diff --git a/drivers/gpu/drm/xe/xe_vram.c 
>>>> b/drivers/gpu/drm/xe/xe_vram.c
>>>> index 946970236208..986bad58c5ae 100644
>>>> --- a/drivers/gpu/drm/xe/xe_vram.c
>>>> +++ b/drivers/gpu/drm/xe/xe_vram.c
>>>> @@ -229,15 +229,17 @@ struct xe_vram_region 
>>>> *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>>>>     static void print_vram_region_info(struct xe_device *xe, struct 
>>>> xe_vram_region *vram)
>>>>   {
>>>> +    struct drm_device *drm = &xe->drm;
>>>> +
>>>>       if (vram->io_size < vram->usable_size)
>>>> -        xe_log_info(xe, VRAM, "Small BAR device\n");
>>>> -
>>>> -    xe_log_info(xe, VRAM,
>>>> -            "[%u]: Actual physical size %pa, usable size exclude 
>>>> stolen %pa, CPU accessible size %pa\n",
>>>> -            vram->id, &vram->actual_physical_size, 
>>>> &vram->usable_size, &vram->io_size);
>>>> -    xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: 
>>>> [%pa-%llx]\n",
>>>> -            vram->id, &vram->dpa_base, vram->dpa_base + 
>>>> (u64)vram->actual_physical_size,
>>>> -            &vram->io_start, vram->io_start + (u64)vram->io_size);
>>>> +        drm_info(drm, "VRAM: Small BAR device\n");
>>>
>>> Not all Sashiko comments need to be fixed if they are not revelant
>> Agreed! however some of comments provided by Sashiko's are more 
>> relevant, based on how you look into right?
>
> Agreed, the exact prefix is up to the author, but please use one 
> format consistently.
> This patch currently uses VRAM:, VRAM:[id]: and VISIBLE VRAM:

Agreed, however now we can see in dmesg as VISIBLE VRAM:  and VRAM[%u] 
which is already exist in xe driver code before SIGID.

<6>[ 93.415047] xe 0000:03:00.0: [drm]VISIBLE VRAM: start 
0x0000004000000000, size 0x400000000

:

<6>[ 93.415099] xe 0000:03:00.0: [drm]VRAM[0]: Actual physical size 
0x0000000300000000, usable size exclude stolen 0x00000002fb800000, CPU 
accessible size 0x00000002fb800000

> Reviewing the patch, I realized the Sashiko comment was only about 
> adding a prefix to the index, as
> it was before commit 95ef64e67a23 (“drm/xe/vram: Report VRAM errors 
> using structured xe_log API”).
> If you intend to change the prefix format throughout the file, please 
> send that as a separate patch and keep the format consistent.
>
Agree with you, case by case we need to make it consistent and we need 
to create separate patch for that.
>
>>> Is the prefix necessary? Do all the info/debug logs follow the same 
>>> pattern in xe
>>
>> I'll remove VRAM: prefix tag, however I can see prefix tag in 
>> drm_info in xe driver as well, case by case:
>>
>> for example:
>>
>> 503:            drm_info(&xe->drm, "Tile %d: Running VRAM 
>> memtest...\n", id);
>> 647:            drm_info(&xe->drm, "Tile %d: VRAM memtest 
>> completed.\n", id);
>>
>> :
>>
>> 905:            drm_info(&xe->drm, "tile_count: %d, 
>> reduced_tile_count %d\n",
>>
>>>
>>>> +
>>>> +    drm_info(drm,
>>>> +         "VRAM: [%u]: Actual physical size %pa, usable size 
>>>> exclude stolen %pa, CPU accessible size %pa\n",
>>>> +         vram->id, &vram->actual_physical_size, 
>>>> &vram->usable_size, &vram->io_size);
>>>> +    drm_info(drm, "VRAM: [%u]: DPA range: [%pa-%llx], io range: 
>>>> [%pa-%llx]\n",
>>>> +         vram->id, &vram->dpa_base, vram->dpa_base + 
>>>> (u64)vram->actual_physical_size,
>>>> +         &vram->io_start, vram->io_start + (u64)vram->io_size);
>>>>   }
>>>
>>> Can you please restore it to the changes before this commit
>>>
>>> Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using 
>>> structured xe_log API")
>>
>> Hmm, Ok, however that fixes changes is having VRAM: prefix tag in 
>> drm_info, like
>>
>> 1. drm_info(&xe->drm, "VRAM: %pa is larger...
>>
>> 2. drm_info(&xe->drm, "VISIBLE VRAM: %pa ...
>>
>>>
>>>
>>> -       drm_info(drm,
>>> -                "VRAM[%u]: Actual physical size %pa, usable size 
>>> exclude stolen %pa, CPU accessible size %pa\n",
>>> -                vram->id, &vram->actual_physical_size, 
>>> &vram->usable_size, &vram->io_size);
>>> -       drm_info(drm, "VRAM[%u]: DPA range: [%pa-%llx], io range: 
>>> [%pa-%llx]\n",
>>> -                vram->id, &vram->dpa_base, vram->dpa_base + 
>>> (u64)vram->actual_physical_size,
>>>
>>> The previous logs had VRAM[id]: which was more accurate than VRAM: [1]:
>>
>> IMO, it's varies person to person, anyhow I will change to VRAM[id].
>>
>> +       drm_info(drm, "VRAM[%u]: DPA range: blabla..
>
> vram:[id] reads a bit awkward to me. But upto you.
Anyhow, I've changed it VRAM[%u] as suggested . Hope it doesn't look 
awkward anymore! :)
> As mentioned above, sashiko comment was regarding this
> Any broader log-format changes would be better handled in a separate 
> patch.
>
Agreed!
>>
>>>
>>>>     static int vram_region_init(struct xe_device *xe, struct 
>>>> xe_vram_region *vram,
>>>> @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
>>>>       err = determine_lmem_bar_size(xe, &lmem_bar);
>>>>       if (err)
>>>>           return err;
>>>> -    xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
>>>> -            &lmem_bar.io_start, (u64)lmem_bar.io_size);
>>>> +    drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
>>>> +         &lmem_bar.io_start, (u64)lmem_bar.io_size);
>>>
>>> not consistent with
>>> drm_info(drm, "VRAM: Small BAR device\n");
>>
>> hmm, will change it as:
>>
>> +               drm_info(drm, "Small BAR device\n");
>>
>>>
>>>>         remain_io_size = lmem_bar.io_size;
>>>>   @@ -347,9 +349,8 @@ int xe_vram_probe(struct xe_device *xe)
>>>>               return err;
>>>>             if (total_size > lmem_bar.io_size) {
>>>> -            xe_log_info(xe, VRAM,
>>>> -                    "Total size %#llx is larger than resource 
>>>> %#llx\n",
>>>> -                    total_size, (u64)lmem_bar.io_size);
>>>> +            drm_info(&xe->drm, "VRAM: Total size %#llx is larger 
>>>> than resource %#llx\n",
>>>> +                 total_size, (u64)lmem_bar.io_size);
>>>>           }
>>>>             remain_io_size -= min_t(u64, 
>>>> tile->mem.vram->actual_physical_size, remain_io_size);
--------------AmMv8bQxXaaOHIkGm1Ehhg1a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 22-12-2026 02:49 pm, Tauro, Riana
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:db862c3d-63c2-476e-a6c2-50dfb01edf65@intel.com">
      <br>
      On 22-12-2026 14:34, Mallesh, Koujalagi wrote:
      <br>
      <blockquote type="cite">
        <br>
        On 22-12-2026 12:05 pm, Tauro, Riana wrote:
        <br>
        <blockquote type="cite">
          <br>
          On 22-12-2026 06:21, Mallesh Koujalagi wrote:
          <br>
          <blockquote type="cite">VRAM size and range messages describe
            the device configuration,
            <br>
            not errors. Use drm_info() to avoid reporting them with a
            SIGID.
            <br>
            <br>
            Cc: Rodrigo Vivi <a class="moz-txt-link-rfc2396E" href="mailto:rodrigo.vivi@intel.com">&lt;rodrigo.vivi@intel.com&gt;</a>
            <br>
            Cc: Riana Tauro <a class="moz-txt-link-rfc2396E" href="mailto:riana.tauro@intel.com">&lt;riana.tauro@intel.com&gt;</a>
            <br>
            Cc: Badal Nilawar <a class="moz-txt-link-rfc2396E" href="mailto:badal.nilawar@intel.com">&lt;badal.nilawar@intel.com&gt;</a>
            <br>
            Cc: Aravind Iddamsetty
            <a class="moz-txt-link-rfc2396E" href="mailto:aravind.iddamsetty@linux.intel.com">&lt;aravind.iddamsetty@linux.intel.com&gt;</a>
            <br>
            Fixes: 95ef64e67a23 (&quot;drm/xe/vram: Report VRAM errors using
            structured xe_log API&quot;)
            <br>
            Reviewed-by: Aravind Iddamsetty
            <a class="moz-txt-link-rfc2396E" href="mailto:aravind.iddamsetty@linux.intel.com">&lt;aravind.iddamsetty@linux.intel.com&gt;</a>
            <br>
            Reviewed-by: Riana Tauro <a class="moz-txt-link-rfc2396E" href="mailto:riana.tauro@intel.com">&lt;riana.tauro@intel.com&gt;</a>
            <br>
            Signed-off-by: Mallesh Koujalagi
            <a class="moz-txt-link-rfc2396E" href="mailto:mallesh.koujalagi@intel.com">&lt;mallesh.koujalagi@intel.com&gt;</a>
            <br>
            ---
            <br>
            v2:
            <br>
            - Add fix tag. (Riana)
            <br>
            <br>
            v3:
            <br>
            - Use &quot;VRAM:&quot; prefix in format string. (Sashiko)
            <br>
            ---
            <br>
            &nbsp; drivers/gpu/drm/xe/xe_vram.c | 27
            ++++++++++++++-------------
            <br>
            &nbsp; 1 file changed, 14 insertions(+), 13 deletions(-)
            <br>
            <br>
            diff --git a/drivers/gpu/drm/xe/xe_vram.c
            b/drivers/gpu/drm/xe/xe_vram.c
            <br>
            index 946970236208..986bad58c5ae 100644
            <br>
            --- a/drivers/gpu/drm/xe/xe_vram.c
            <br>
            +++ b/drivers/gpu/drm/xe/xe_vram.c
            <br>
            @@ -229,15 +229,17 @@ struct xe_vram_region
            *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
            <br>
            &nbsp; &nbsp; static void print_vram_region_info(struct xe_device *xe,
            struct xe_vram_region *vram)
            <br>
            &nbsp; {
            <br>
            +&nbsp;&nbsp;&nbsp; struct drm_device *drm = &amp;xe-&gt;drm;
            <br>
            +
            <br>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (vram-&gt;io_size &lt; vram-&gt;usable_size)
            <br>
            -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; xe_log_info(xe, VRAM, &quot;Small BAR device\n&quot;);
            <br>
            -
            <br>
            -&nbsp;&nbsp;&nbsp; xe_log_info(xe, VRAM,
            <br>
            -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;[%u]: Actual physical size %pa, usable size
            exclude stolen %pa, CPU accessible size %pa\n&quot;,
            <br>
            -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vram-&gt;id,
            &amp;vram-&gt;actual_physical_size,
            &amp;vram-&gt;usable_size, &amp;vram-&gt;io_size);
            <br>
            -&nbsp;&nbsp;&nbsp; xe_log_info(xe, VRAM, &quot;[%u]: DPA range: [%pa-%llx], io
            range: [%pa-%llx]\n&quot;,
            <br>
            -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vram-&gt;id, &amp;vram-&gt;dpa_base,
            vram-&gt;dpa_base + (u64)vram-&gt;actual_physical_size,
            <br>
            -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &amp;vram-&gt;io_start, vram-&gt;io_start +
            (u64)vram-&gt;io_size);
            <br>
            +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; drm_info(drm, &quot;VRAM: Small BAR device\n&quot;);
            <br>
          </blockquote>
          <br>
          Not all Sashiko comments need to be fixed if they are not
          revelant
          <br>
        </blockquote>
        Agreed! however some of comments provided by Sashiko's are more
        relevant, based on how you look into right?
        <br>
      </blockquote>
      <br>
      Agreed, the exact prefix is up to the author, but please use one
      format consistently.
      <br>
      This patch currently uses VRAM:, VRAM:[id]: and VISIBLE VRAM:
      <br>
    </blockquote>
    <p>Agreed, however now we can see in dmesg as VISIBLE VRAM:&nbsp; and
      VRAM[%u] which is already exist in xe driver code before SIGID.</p>
    <p><span style="color: rgb(23, 43, 77); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Oxygen, Ubuntu, &quot;Fira Sans&quot;, &quot;Droid Sans&quot;, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">&lt;6&gt;[
        93.415047] xe 0000:03:00.0: </span><span class="error" style="color: rgb(23, 43, 77); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Oxygen, Ubuntu, &quot;Fira Sans&quot;, &quot;Droid Sans&quot;, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">[drm]</span><span style="color: rgb(23, 43, 77); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Oxygen, Ubuntu, &quot;Fira Sans&quot;, &quot;Droid Sans&quot;, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: no
 rmal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">
        VISIBLE VRAM: start 0x0000004000000000, size 0x400000000</span></p>
    <p><span style="color: rgb(23, 43, 77); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Oxygen, Ubuntu, &quot;Fira Sans&quot;, &quot;Droid Sans&quot;, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">:</span></p>
    <p><span style="color: rgb(23, 43, 77); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Oxygen, Ubuntu, &quot;Fira Sans&quot;, &quot;Droid Sans&quot;, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">&lt;6&gt;[
        93.415099] xe 0000:03:00.0: </span><span class="error" style="color: rgb(23, 43, 77); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Oxygen, Ubuntu, &quot;Fira Sans&quot;, &quot;Droid Sans&quot;, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">[drm]</span><span style="color: rgb(23, 43, 77); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Oxygen, Ubuntu, &quot;Fira Sans&quot;, &quot;Droid Sans&quot;, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: no
 rmal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">
        VRAM</span><span class="error" style="color: rgb(23, 43, 77); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Oxygen, Ubuntu, &quot;Fira Sans&quot;, &quot;Droid Sans&quot;, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">[0]</span><span style="color: rgb(23, 43, 77); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Oxygen, Ubuntu, &quot;Fira Sans&quot;, &quot;Droid Sans&quot;, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: n
 ormal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">:
        Actual physical size 0x0000000300000000, usable size exclude
        stolen 0x00000002fb800000, CPU accessible size
        0x00000002fb800000</span></p>
    <blockquote type="cite" cite="mid:db862c3d-63c2-476e-a6c2-50dfb01edf65@intel.com">Reviewing
      the patch, I realized the Sashiko comment was only about adding a
      prefix to the index, as
      <br>
      it was before commit 95ef64e67a23 (“drm/xe/vram: Report VRAM
      errors using structured xe_log API”).
      <br>
      If you intend to change the prefix format throughout the file,
      please send that as a separate patch and keep the format
      consistent.
      <br>
      <br>
    </blockquote>
    Agree with you, case by case we need to make it consistent and we
    need to create separate patch for that.
    <blockquote type="cite" cite="mid:db862c3d-63c2-476e-a6c2-50dfb01edf65@intel.com"><br>
      <blockquote type="cite">
        <blockquote type="cite">Is the prefix necessary? Do all the
          info/debug logs follow the same pattern in xe
          <br>
        </blockquote>
        <br>
        I'll remove VRAM: prefix tag, however I can see prefix tag in
        drm_info in xe driver as well, case by case:
        <br>
        <br>
        for example:
        <br>
        <br>
        503:&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; drm_info(&amp;xe-&gt;drm, &quot;Tile %d: Running VRAM
        memtest...\n&quot;, id);
        <br>
        647:&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; drm_info(&amp;xe-&gt;drm, &quot;Tile %d: VRAM memtest
        completed.\n&quot;, id);
        <br>
        <br>
        :
        <br>
        <br>
        905:&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; drm_info(&amp;xe-&gt;drm, &quot;tile_count: %d,
        reduced_tile_count %d\n&quot;,
        <br>
        <br>
        <blockquote type="cite">
          <br>
          <blockquote type="cite">+
            <br>
            +&nbsp;&nbsp;&nbsp; drm_info(drm,
            <br>
            +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;VRAM: [%u]: Actual physical size %pa, usable size
            exclude stolen %pa, CPU accessible size %pa\n&quot;,
            <br>
            +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vram-&gt;id, &amp;vram-&gt;actual_physical_size,
            &amp;vram-&gt;usable_size, &amp;vram-&gt;io_size);
            <br>
            +&nbsp;&nbsp;&nbsp; drm_info(drm, &quot;VRAM: [%u]: DPA range: [%pa-%llx], io
            range: [%pa-%llx]\n&quot;,
            <br>
            +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vram-&gt;id, &amp;vram-&gt;dpa_base,
            vram-&gt;dpa_base + (u64)vram-&gt;actual_physical_size,
            <br>
            +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &amp;vram-&gt;io_start, vram-&gt;io_start +
            (u64)vram-&gt;io_size);
            <br>
            &nbsp; }
            <br>
          </blockquote>
          <br>
          Can you please restore it to the changes before this commit
          <br>
          <br>
          Fixes: 95ef64e67a23 (&quot;drm/xe/vram: Report VRAM errors using
          structured xe_log API&quot;)
          <br>
        </blockquote>
        <br>
        Hmm, Ok, however that fixes changes is having VRAM: prefix tag
        in drm_info, like
        <br>
        <br>
        1. drm_info(&amp;xe-&gt;drm, &quot;VRAM: %pa is larger...
        <br>
        <br>
        2. drm_info(&amp;xe-&gt;drm, &quot;VISIBLE VRAM: %pa ...
        <br>
        <br>
        <blockquote type="cite">
          <br>
          <br>
          -&nbsp; &nbsp; &nbsp; &nbsp;drm_info(drm,
          <br>
          -&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &quot;VRAM[%u]: Actual physical size %pa, usable
          size exclude stolen %pa, CPU accessible size %pa\n&quot;,
          <br>
          -&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; vram-&gt;id,
          &amp;vram-&gt;actual_physical_size, &amp;vram-&gt;usable_size,
          &amp;vram-&gt;io_size);
          <br>
          -&nbsp; &nbsp; &nbsp; &nbsp;drm_info(drm, &quot;VRAM[%u]: DPA range: [%pa-%llx], io
          range: [%pa-%llx]\n&quot;,
          <br>
          -&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; vram-&gt;id, &amp;vram-&gt;dpa_base,
          vram-&gt;dpa_base + (u64)vram-&gt;actual_physical_size,
          <br>
          <br>
          The previous logs had VRAM[id]: which was more accurate than
          VRAM: [1]:
          <br>
        </blockquote>
        <br>
        IMO, it's varies person to person, anyhow I will change to
        VRAM[id].
        <br>
        <br>
        +&nbsp; &nbsp; &nbsp; &nbsp;drm_info(drm, &quot;VRAM[%u]: DPA range: blabla..
        <br>
      </blockquote>
      <br>
      vram:[id] reads a bit awkward to me. But upto you.
      <br>
    </blockquote>
    Anyhow, I've changed it VRAM[%u] as suggested . Hope it doesn't look
    awkward anymore! :)
    <blockquote type="cite" cite="mid:db862c3d-63c2-476e-a6c2-50dfb01edf65@intel.com">As
      mentioned above, sashiko comment was regarding this
      <br>
      Any broader log-format changes would be better handled in a
      separate patch.
      <br>
      <br>
    </blockquote>
    Agreed!
    <blockquote type="cite" cite="mid:db862c3d-63c2-476e-a6c2-50dfb01edf65@intel.com">
      <blockquote type="cite">
        <br>
        <blockquote type="cite">
          <br>
          <blockquote type="cite">&nbsp; &nbsp; static int vram_region_init(struct
            xe_device *xe, struct xe_vram_region *vram,
            <br>
            @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
            <br>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; err = determine_lmem_bar_size(xe, &amp;lmem_bar);
            <br>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (err)
            <br>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return err;
            <br>
            -&nbsp;&nbsp;&nbsp; xe_log_info(xe, VRAM, &quot;VISIBLE VRAM: start %pa, size
            %#llx\n&quot;,
            <br>
            -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &amp;lmem_bar.io_start, (u64)lmem_bar.io_size);
            <br>
            +&nbsp;&nbsp;&nbsp; drm_info(&amp;xe-&gt;drm, &quot;VISIBLE VRAM: start %pa,
            size %#llx\n&quot;,
            <br>
            +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &amp;lmem_bar.io_start, (u64)lmem_bar.io_size);
            <br>
          </blockquote>
          <br>
          not consistent with
          <br>
          drm_info(drm, &quot;VRAM: Small BAR device\n&quot;);
          <br>
        </blockquote>
        <br>
        hmm, will change it as:
        <br>
        <br>
        +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;drm_info(drm, &quot;Small BAR device\n&quot;);
        <br>
        <br>
        <blockquote type="cite">
          <br>
          <blockquote type="cite">&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; remain_io_size =
            lmem_bar.io_size;
            <br>
            &nbsp; @@ -347,9 +349,8 @@ int xe_vram_probe(struct xe_device
            *xe)
            <br>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return err;
            <br>
            &nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (total_size &gt; lmem_bar.io_size) {
            <br>
            -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; xe_log_info(xe, VRAM,
            <br>
            -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;Total size %#llx is larger than
            resource %#llx\n&quot;,
            <br>
            -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; total_size, (u64)lmem_bar.io_size);
            <br>
            +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; drm_info(&amp;xe-&gt;drm, &quot;VRAM: Total size
            %#llx is larger than resource %#llx\n&quot;,
            <br>
            +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; total_size, (u64)lmem_bar.io_size);
            <br>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }
            <br>
            &nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; remain_io_size -= min_t(u64,
            tile-&gt;mem.vram-&gt;actual_physical_size, remain_io_size);
            <br>
          </blockquote>
        </blockquote>
      </blockquote>
    </blockquote>
  </body>
</html>

--------------AmMv8bQxXaaOHIkGm1Ehhg1a--
