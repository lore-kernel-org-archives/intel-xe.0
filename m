Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71200606A326
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ftlpbP8o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 394C010EDF1;
	Mon,  7 Dec 2026 14:37:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D7AC10EDF1
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654237; x=1828190237;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=djtNNxtqogmYOqvoVB7Z3C2nUO4p6/ltMR0r7UU1DIY=;
 b=ftlpbP8opzV966XYaXrQplManSiXFoMvIDLIi8clf7tSLLnwxHcvbNQU
 u8vYLWKVVR6tNgEOmVUhZJei2f/mzmSY/VAAvue1O6z14o+GKc4fc1ZrF
 Tp/hhu9AbxRNsh+ZBRjMFyhim1i3nmg1tx3EwbFk7oTR++AHKTxkZtVCe
 UybnJLQ8UAHQQBHb9bSwBP4ODJPinpy8/ESbLyD7yOP6ZAsKQmr3ZRcNn
 TzXBKqDgeDv4kuUdc7pYbGbe71YA2GD6IVTpFw+JixeCAgXLQsGvQe5AZ
 KTHxziS0xUek1gTT2Nae0LQxKmJK/Y81+D3U/I0eUOEK9+P1wFOKwUlg3 Q==;
X-CSE-ConnectionGUID: PntR09nLQ1STau+2LyCqsA==
X-CSE-MsgGUID: jcDmXo9lTpi8aosVkgfv3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5490826"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5490826"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:16 -0800
X-CSE-ConnectionGUID: XOUfe1fXS46/fnTtXwHxPw==
X-CSE-MsgGUID: bXIpwjgIRBiWEXrel9uDiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15015029"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:15 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:15 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 06:37:15 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.61) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LuxLHHpM189+3Z4+MwklfMW5REbZCq3IIoQ4EqjkhtgKX/VtyoU1HRgKe1a284RjD4OMpyw9m2dDjVk8lx8g8Dje0r3DKkobwXv0jO1pLhguUXCtP8qxmY1nkgYqifpEYhEu0wjPgBGoU9o5Iz+E+/dvfcEywdaFKBp5s4/AIuhxY5EMh7SJMRF7AhCFhirwHKXziG+McHnx4VcHkUrKl0b5CL9fgJDhMGUsU7sz0YNnHLHekwhzYyaTv/4pY+3qbPHtz4lMeW+xSMz/LC72ENXB5wqkByCv5PXIVgNJez4+DGjiQnEgSQAEBLD+o1uZBSZld89fn7x8IkBixzGroQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=djtNNxtqogmYOqvoVB7Z3C2nUO4p6/ltMR0r7UU1DIY=;
 b=kZ4TA0sBjplClx1oUYpYHR9VeUdUWh7nbpyOtK2LvIy0XkHGPSeupJV3Qe4EEqIdPRGy1cz5AVSBIkqD4mDaG4M1ATgYTNINea13fwJR9oq43QJmlUjcv1tkm0/qubH4mZR7d5WUtf/X64Cq0DnLu/75zAZa8Lbki74HFLimd/3SGewfXjt4qvE31i8Kv82WjYVsdk7oR9sktn9NsazTQ4fwXF5JOSPcYvsnVdt5uka6e1AvlWzyZCS/Rc45Cc4FKogxl41Hi7+OpowcrtJelegm+Qme/e5i6rTQWxskJzQCfvXKVEwscpetUPXu53BGqRcTOA2YTe+drEEXFTi5oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA2PR11MB4890.namprd11.prod.outlook.com (2603:10b6:806:117::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:37:10 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:37:10 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v5 1/8] drm/xe/ttm: Treat zero lpfn as unbounded in
 intersects/compatible
Date: Mon,  7 Dec 2026 15:36:53 +0100
Message-Id: <20261207143700.833625-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207143700.833625-1-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0053.eurprd04.prod.outlook.com
 (2603:10a6:10:234::28) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA2PR11MB4890:EE_
X-MS-Office365-Filtering-Correlation-Id: 139f7310-ac87-4981-b473-08df546f939a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: K9fo0NNgwX0nkuKxkjyZOJMQRPN+2T83pcqbDBeu0UFW6xfQ/y3uZuFmgDrFUf0u5ZD3JoRG4lu1g1dXzGBypLNUsn49BJbq4PxDfzyL7eUfF1X78bf0uMNxKLZHmBS02HHxn3eyNTctpY4Xx2UZPJGUWmEKuqkC/K2DXUXXLaeMvYSfXovxjvDOP8SOvsiNx1Zzkb01366y6iqUcxf2dtsqDblz7sLKq/pPDzhhpmIVzO4R6877/pGetVyNMqofptec7bbrtsgRrgQuIcX0KHSGIGKfgq/iI8zd7C4ufNfoI1kxtDbJm4jw/40q38Kc4ZRDySwcI25Vjn++I9CLIHOKPwDnmPivgWOqrGprtutTVk8kMj4ECoI/OXJ7mDsbQLGh/WPabUCcRqN87yV+72n20Cpn7pnjsQtJTtG60/f6WZfbmsNKF9SJu5kjzzPByNBh/CcXBEljItPL3zzcWqhFkesPXXGDAGPBkk8wsYyfUcxmMTUiexXxw3qHAEyAa2ohIe+cFwBUcKB4dPyM5zNR81iQODkzdAqZj8LM1NEWUuGkOcmP0qLTyj3P7nPxp0hvTcugu3numZsphWXeBqkFiqpuPg0Iijmb9Pv1/31PGWTzvolx5geUtZxIWFLdlmn30+TPyfBNESD48CqEnHzEAo389mEq0Po6Zf7AeTo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N3gvblJrbzhEQ1ZiYXM2VTAzcHJvRlFTN0lFTlBucG9pRzF5eGd6d0VMRk10?=
 =?utf-8?B?WGJEM1JWK1E0NU9TSWlNcmtRUEl1VDJSZHA5T2w0SjBvSHdHTWg0ZUpvTW55?=
 =?utf-8?B?bjc5UWNDUVZaQ1JpVnpDV0xJK00xbXg3SlpnUkNzMmNIM0RCRThmOFZMVmdJ?=
 =?utf-8?B?a2xtcEFjT2tLS0F0TFdjb3p1eGNicFlvc1RvcFRWRG12dk1STzRXUjhJU0RT?=
 =?utf-8?B?YWdvZCtCcUhQNTFDNXpoMElpRVl6bjBMU1M3UUc1WEt4WU5meDJWNE1HYkV0?=
 =?utf-8?B?MTBjSTNLM2ZBQUFVZzRYNUdDTDBHK1VWU1NXUmE1ZDhETlQzcHdGbGtnckFH?=
 =?utf-8?B?Y0VHSytJeUlXRWhseHNZdFdMSkVzbGF1YnhHUFNmaTh6enpRbEhTZUpJRmEx?=
 =?utf-8?B?ZitOaklaZlRiTFZuTmFZZDA0UXc0eE5nR1JPTUIzSThjWkZIQk1hNGNzcGpS?=
 =?utf-8?B?d0hpYUZvR1JiR09hY2VCOWNhbHpEVUR4SHFmUUFPSFBKZGk4T1dvYjNxaWFS?=
 =?utf-8?B?SVg4OFpnVEVHSkRvclhIZmg3KytaY1JEa1UzcjVRR3BpRFM3UWhCL2w3LzNB?=
 =?utf-8?B?S2liN3pRQ1NBMTRnWmdla0Fla0VhN2RFdnJ0M2xTTTZzY2FENURRMlJyY0Ni?=
 =?utf-8?B?Y0NMeXRYSHNmQ2NUM2pJZ25MYzRzWFVWYXMvRGxhaXpES05Vb0hiVllLNDFj?=
 =?utf-8?B?cWN3cG5QcUkvQm1iRG5UNTRBeTNLcy9OcDIxUnl6bVhHRDBLZzJOMXRkSWJa?=
 =?utf-8?B?bmhHTWJ2UFpJTFkxVVI5a0puaFBic1VVYkdMWGNyeWNDYnFCY2lXbjg4bzZ0?=
 =?utf-8?B?M01LRHl0eDZqMDNrWDhlcjhWT1ZCeWF4NDdSYlFNWS80VVY3OEpOK1lHRXBl?=
 =?utf-8?B?anlUZFpUWDlwcXJuNW1ONFU4V0ZKODhkY1pxYUhxRmRaRkdRNmhvS01RU3Qx?=
 =?utf-8?B?blZVdS9QN1ZDWmROekIyTzlocjZuVW9FY1ZnOFFqVG9IaHBOd2xtTEdqVmxC?=
 =?utf-8?B?d1FOcVJqZTluRW92RHJtMFRsL1R4NlZBc3Qvd3hOajk0Q0w5UjVxZHBtdHAr?=
 =?utf-8?B?TURMZzVaeWlCb25WWTB5czc1amthb3BHb0JIZjdnRGtpNnZzT0JzTmNLekpN?=
 =?utf-8?B?dXVFUGJUV3QxYXJHN1hXZ2UzRHZzZEV4UkxibUt0M2tWRGlJN2ErOHJ4NHN4?=
 =?utf-8?B?SWJQQnBSN1Z4MjEwUmdPcWRMeE5oanlXZ1pUYTRGT1FZbDgycEJsSCtzZDFm?=
 =?utf-8?B?ZmJlQW8xTXQ3ZlhoM2EyUW5wcGJtcUZraE11dTY1L1ZTZWswUGV4MEx4L2tM?=
 =?utf-8?B?Zk5kZUo5UXAwa05pb2NUTlZleWFTMnQyU0VOb2hZWm9BOVZzalEweXNTeWJ4?=
 =?utf-8?B?SVd1TnNPZit3V0JVNUxaeEZtOWJ1dGRkSllTTXlOOGNGeE92YTVtd0NRNjha?=
 =?utf-8?B?NXl6eTdERGFDNVUzOFRrZ0JtWE02YUF0c2dRUXFoSmNweXZQM2NWZDZCOUtE?=
 =?utf-8?B?Rld0TDIxNDJaYVBWMVdPRGFBanZIWkZPa2xCb1EyZUNBczI1eGltZzFRdUwy?=
 =?utf-8?B?bGJITExTN1hCZUFKQWlFTFR1b2Mvd1FlUTNSbVR0ZDVYdHJoVk0yaHgvbGk3?=
 =?utf-8?B?RE4rcmFYQ3JnTVpGUEFzR1lyS0w4N0hTMllscTVROWI3KzQzVzJhUFpqVTd1?=
 =?utf-8?B?cGQyME5DK3c0RXVOZE84aWlNcVVqSGErQjdwVFRKTS82ZlBWaSsxWVRzY0xN?=
 =?utf-8?B?bkhyQjUvOTN0dVlRdUQrUDdPajVQT3VUSFVXMGFIcmFCeDErbFlLdks2cVF0?=
 =?utf-8?B?ckdoeEcvNGRFdlpJTU9FL2w5UG9DaUhwSDh3MjJidklGNDFXQ2NOOERJUTR1?=
 =?utf-8?B?bWFvTjcwbTU5SmY3ZTh3Uno3SUVZNG82Mng2MC9kWUM4U3RmdmxKYmo5SjA1?=
 =?utf-8?B?R0hnNDJ6bFNkUTdDZk5VTEFzM05UWmJ5L2pvSjB2aDBaTUY2dzhJSW16WXds?=
 =?utf-8?B?UkxOdmp0ZGZGZS9aM2Rvam1lMlpHSXIvRWVpYU4vTGZJRldWaDQxazBNQ0dB?=
 =?utf-8?B?ZytIaDNNUURkbXd1WXo4RjJOT2ZHeVBpNnJxcjZsTGZmUFIwUW5pZmIxMTFT?=
 =?utf-8?B?Z3lQMTVTdVhiT296ZFMzbHlyTjlxYUh0MGZvQy9IYklPZm9uNjdqUFp1Sktp?=
 =?utf-8?B?Skxuc1MvZHhnYlNEZEZzRklzT3NPbUpyOVNwdmlldlhLRzVDUkxpYlZwbWhY?=
 =?utf-8?B?ZVRZbEhLdTJqdkxQYWNHd0dqdnBPTDg3R09jT2xtNzBEYWZ5dTdMRklqYm5Y?=
 =?utf-8?B?UFR3aHRPK1lZNEdrZHNibWovQWNpVURDc09LR3V2Z0ZydFM3SHdmelU5SjNU?=
 =?utf-8?Q?vTLOn5YBZkZt5bPY=3D?=
X-Exchange-RoutingPolicyChecked: eVOV+NGShtQMo6XsC3NEdTjaI6OfJec6gt7xCEksElTlmj8czNyG80HpqE7BmLck8OPMKFvjcDRwYdRN6ew4K9gjKsdDJjH7XtQ1V7PyxDwL7oQa28uyX36P2kBEhinkFunb62anTayelrRq0MeIVo46axIMO/oNY4d/1Hq8z6ZxuraeAZzzo6DorMupBD4pm+fNU8WCEXUdW0TWhrfFP5s7TrRKd3XHlulQJraY9ZfukbGf7nQl3yu6RsNnLya0KiAt3fuoXSAUsV6bxXMnkirVpJl6cJuurtLbDgYpmvf39Q/82Cb1KAEOP2grGj8+5qwI/FQsISu3xNWNTYQxiw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 139f7310-ac87-4981-b473-08df546f939a
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:37:10.5792 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s4IjrTh5XYGGVD58uDDuH+EZkqw1WNF/5+HY1Cq/G+CYJeVBgK4anMbwwNsYN0dRbsApDZAKI7pWT/Yat+LdKVwTfJmM9Y2850y64XmjPZU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4890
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

TTM defines a zero lpfn as no upper limit. xe_ttm_vram_mgr_new() already
follows that, but xe_ttm_vram_mgr_intersects() and
xe_ttm_vram_mgr_compatible() only special-case fpfn == 0 && lpfn == 0.
With a non-zero fpfn and a zero lpfn they compare the blocks against
lpfn == 0 literally, so intersects() never reports an overlap and
compatible() never reports a match.

Clamp a zero lpfn to the end of the manager before walking the blocks.

No current caller passes such a placement, so there is no functional
change.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index c3d2bccaa695b..848bbc10d1e20 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -304,6 +304,7 @@ static bool xe_ttm_vram_mgr_intersects(struct ttm_resource_manager *man,
 		to_xe_ttm_vram_mgr_resource(res);
 	struct gpu_buddy *mm = &mgr->mm;
 	struct gpu_buddy_block *block;
+	unsigned long place_lpfn;
 
 	if (!place->fpfn && !place->lpfn)
 		return true;
@@ -311,13 +312,16 @@ static bool xe_ttm_vram_mgr_intersects(struct ttm_resource_manager *man,
 	if (!place->fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
 		return vres->used_visible_size > 0;
 
+	/* A zero lpfn means no upper limit */
+	place_lpfn = place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
+
 	list_for_each_entry(block, &vres->blocks, link) {
 		unsigned long fpfn =
 			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
 		unsigned long lpfn = fpfn +
 			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
 
-		if (place->fpfn < lpfn && place->lpfn > fpfn)
+		if (place->fpfn < lpfn && place_lpfn > fpfn)
 			return true;
 	}
 
@@ -334,6 +338,7 @@ static bool xe_ttm_vram_mgr_compatible(struct ttm_resource_manager *man,
 		to_xe_ttm_vram_mgr_resource(res);
 	struct gpu_buddy *mm = &mgr->mm;
 	struct gpu_buddy_block *block;
+	unsigned long place_lpfn;
 
 	if (!place->fpfn && !place->lpfn)
 		return true;
@@ -341,13 +346,16 @@ static bool xe_ttm_vram_mgr_compatible(struct ttm_resource_manager *man,
 	if (!place->fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
 		return vres->used_visible_size == size;
 
+	/* A zero lpfn means no upper limit */
+	place_lpfn = place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
+
 	list_for_each_entry(block, &vres->blocks, link) {
 		unsigned long fpfn =
 			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
 		unsigned long lpfn = fpfn +
 			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
 
-		if (fpfn < place->fpfn || lpfn > place->lpfn)
+		if (fpfn < place->fpfn || lpfn > place_lpfn)
 			return false;
 	}
 
-- 
2.34.1

