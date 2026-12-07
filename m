Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00C2606A32F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ErpMdJsN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8439110F20F;
	Mon,  7 Dec 2026 10:47:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF9DA10E572
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640450; x=1828176450;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=sJvsnGbUPe19k4icTofVUpDSuQEy+2dA8rMSZkMtVj0=;
 b=ErpMdJsNbFI/PXWJ9H6KjkhGpey6RgM3cbtOMv0VCePN/pTRo7LtKHKD
 NI3/09q9M0kw/O2QcbAbWEDN4gFNEB+VYYCXzLh+VikFmoxTP4idXq3wF
 4cgYlKgrgNxl4UcKzxcaKnNGgUF18qtsjZkJufetny4MiPPfU8sDwnJi/
 idoXKrQTJIdg90AXTFpvFhY+nIS/Oq09T6EWoLofRN+aZq9l6UP8A1CZH
 gwuIAa6uL2K2R7Z0O3E2tGvNzxxSNfI54eob2bGtpGq0OH4fhblovUPF4
 FQn6+gaZHIGgUCDjuDs5Cqfj+OGHqlDnFODWKLv9/6gxWswDrPrRMB5O9 g==;
X-CSE-ConnectionGUID: PB/wWLOTSm6yWXWP6QZp/A==
X-CSE-MsgGUID: BsdkkzNwTeinstP2ZJbU4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5470595"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5470595"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:30 -0800
X-CSE-ConnectionGUID: XIeIEYZYTziMe2tciYyyrw==
X-CSE-MsgGUID: 5C8+xYcFRwiCtQPUooJQeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14964455"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:28 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:47:28 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.41) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i7px/gi1KmP0sKaeAezxsiEOMcxjQHSJl80NBm13MTv8GAkI+iMqRLM5FDnnA0DXw1JSH+Vt2CsxijVg2wPT+/6ji4JUFIuh89TiC7iv7/sy+XnAgEFj53i2Y3ohCK4pD/tLOHXUVl1BWSr7GDSgLrxH0+E63eecATwQaBJ9RLfpepn+tID6J+EfOVfJASK7thG8KM4HE4PSCxQUnmQWTvhAIf/GYbxnPxF0l32+4DgajF9ZYYUY8rpAd2hO28fsRPAC4P5YwIFCRVW8BGSRZJ2RkaPVQAZdyGuYyvuUGtznSANQSrA/MXwjLdvJTh9KQhSzMNnnBHQLFV+/qzDlew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sJvsnGbUPe19k4icTofVUpDSuQEy+2dA8rMSZkMtVj0=;
 b=i5/9cY5zAmLoy8zLbimf2yu4sZD0xoYleWWtxeK9IqUmV6mq2XoLkAbin+gTMUljsrpxZvYss48WH8aHvM4/QPnvL4ERUqesgN7lKDioUi7OTntvFYEZ5Ebe6syyDlekkqWd+4ohsmL6cWRPY6O1s8jON/vkLnACGetw7R+6i2MsSxzui08VJW/aybVIgE3Y1nVkywq6h8bSSoF2a5CQ4bRSQX8j0IUahvq84+MEwekZ6KqKNboKMYNeYiChC5aGWj6KfgXYWt5cAyFcJ1Z7ylGfAtEO+iIHUXIFCbdX48I08lHBxAZmFhx/HtfBBl9pLOtlObB7rGJtyNkcYdF+5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:47:26 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:47:26 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 09/12] drm/xe/pf: Prepare to import VGPU Profiles
Date: Mon,  7 Dec 2026 11:46:23 +0100
Message-Id: <20261207104626.649886-10-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::6)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: baa62c95-7840-488a-a09e-08df544f7b46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|5023799004|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: JPC2Kb3bRabEXKSFCdWphjF/REUCxOFE2iMOVEXRafxS2+Ke2GSVQtdlekiHcmioKoW8rNCer3vZs4hDIfsLYRRNdJfmfeWBWk732ap1LVuH5vtNvSjDkTgyQNJCV1cATcoY8GJUup3swPKPjS838AOCQUx1TJtfaR0y14iefpoPyWmc+APA5/0D2DlGKZ99Auu9VUjtVNnchObETHDxIuX9n5fAIVEmO15q7Nc4tAITIpc0Z24Kz19GQt7gNJLdW/dpAoKOQqlma0Dt/udKapze3vXoLjV1bTvMWjCsCNhK3j91A5+io3ges3ShleCnJt5Sym3Yg6AgeSyzy2H6Xcs4kXWQsqGySdbxJPjZgQqTjWU7NsISDCWzM1jk9V7GyCRLOu1KC2LVyWXa8rTya3BT8jMRDznjZwV60VYpZ11ZFVHMeoIw1RhopD3pNmMuZXBRA8Fs8JKceHjAbeM7sUOyqp/x821zGdNx0WA49pVOc9ZfTZDW0EmuDJ+f3y0HIpCi/MgxNjm/lgPrQ/FLkT04NnsLmxEo/h/vk4HuHrcB4zbAtx2qQr5FdWUT/GSK1nYQmIZbl1hhWt1UjWNpkWuXfU2SOG4vFQD9x317DbTYvjOZoIiVGqzPTO3TEJRHQAAXKDPREfu7WxO1Cj6rC0wC2QJv2cHRFIsoiInAX08=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VjNLcmd3UHlxemdFZE1CNTRwa3BCZlVsSnN1UktKWGJCNUhuVkdBdDZ6bkMy?=
 =?utf-8?B?a2R5cU1zajgrdmU2ZVFaSjB0eXRDR0o3Q2RaVDFyZjFMU1pkVWcxbzJpWTll?=
 =?utf-8?B?WnVJSWNBNVBYSHpPZEY1c0J4S1F6aW0vY1Bya0xKbWRzTVpmVlRLZzJGS0o5?=
 =?utf-8?B?clIzcUNPMlo3TUMwaWRPN0czeG5kMnAzZHJvYXg2RFpKZ0ZZM0Zsd1gwYVMx?=
 =?utf-8?B?and4RFZFdG9pRVpLT3FvQUFUYmMvdTRLaWdGNVNMS2xpV2JkbDk0YUFKVzlZ?=
 =?utf-8?B?cVpwZ2NwMmJxUmh5enF0bVZUMUhBWDdTdlNXSG9xV2pmT1pVaUFLRFlxbU9u?=
 =?utf-8?B?QncrZmJGTlJiZlN6bGRXNkdhYjBxNHkzVVVCRDd1dE4xcVorcU5vUzJUWTJM?=
 =?utf-8?B?S1IwUXNuRXZCd2VxbGs1TDF3Z0pyQk9Yd3M5S2VwY01jTmwrZUpKdDRMTUJw?=
 =?utf-8?B?dGg1SWJYbTJVZmtvSDZsUlMydzg0MnBxSDNpQ0ovSXZsOXlkaUVXcjF0bWNL?=
 =?utf-8?B?Vjc4anVEUHIreFNESS80OXB4UWIyTVRjbGV2VmhtbTRiQkVnTnA1SndlR2s1?=
 =?utf-8?B?WWNhTDR3UG9RZUExTjgrUFpvVENOUkFGeDlJbHlaUCtjeHVLNERzVVhlUzJz?=
 =?utf-8?B?eEt1REs1U21VWmxEL0J6Y1RYYzlhZmNSVFZPNUFmT1I2eGdzeE82QU8rc3hi?=
 =?utf-8?B?NTFxQTVPNkFUUjFDOVY5MmVDRWhad25FSVpSVUFYRjcxN1B2bDJseDQ5ZWJx?=
 =?utf-8?B?T0tnMWcrNG9aUTc3QXlaV1p0eDJQalpkWjhIRXJGRjFpcFpzeERIS1JyZ0dN?=
 =?utf-8?B?NDZWakNjZ1VQRFJJYVZwSm1va0FaUVEzYnlUd080ZE4wWnJ2akJya2lVUTc0?=
 =?utf-8?B?eFc5WEVCRytZREpBUzcreTRkK0MxRmZORDZ1QU1wcml4YTJac0doYjdqNkFI?=
 =?utf-8?B?RGFUZ2NKZ280UG93L1BjQ0NSQWlFVW9Tb3c4TC9VWHdxbDkwanpVciswVGdu?=
 =?utf-8?B?eENjdEFFL0ZHcHBTbUZ5MlViMllvc1U5QzhGYjdST3Z1dk9sREwyTmJlNUVV?=
 =?utf-8?B?WEdTa3pVMW9VR2FRWTNVYkRJdTluOERkbGpzcXJxMXVLV2ZFVnJHQkR6NWZq?=
 =?utf-8?B?YThRdHRjMFNXdlZIK3oyak84bHRudUo2UXIwOWxmd2d6T2ZNc2NIelptV2M4?=
 =?utf-8?B?UVhLeG1zK1BRRWtVTGMvd0ZEcUozTmpwWkIyTnQ3NStGL1VRUnJiOFlsQ2Nr?=
 =?utf-8?B?Sm1wSWtFWmZySzV1SWNGUW4rR2E2aldGZkRWWUpLL0ljMlpTakI5aVFwVG9k?=
 =?utf-8?B?ZHhJT2NGcytVNXY3eU5HaHRGemd6cTFGdytBU0xHTW9ITXFldk5KbGVKTUcw?=
 =?utf-8?B?d0dha0tVRnQrVk9KM3M1TVF1Snd0L04vWWIwazF6M1ZsTG0wTzJ0WHhRRGtu?=
 =?utf-8?B?ZHpnY0lYYVM0a2pNUW5SOXdEQmFnUHhhSVVabXlRdXZXN2tkVlNLSWlieVNN?=
 =?utf-8?B?cTgrclZ3NjZycDY4T2RoaFF4MVV6aCtLTjlBRXZRNnNPNER4b1lPVkMvR2Z3?=
 =?utf-8?B?bElTMTFjR25aMUxyV3ZjZGZKZzJ4UUFITXROUzJkeUFwTFJqdWViK2h6bjdN?=
 =?utf-8?B?UTFlT1BmQm05cEdldlFLblVPbkw2K0hsTjB0WjRYckY1YWJGc0d2dDNzejEz?=
 =?utf-8?B?ZXRVVmNFSFR4U1d4MGoxTmZ6VUhXRGZZMStwK3E3bm9GMXdDTW90WHZqYnFD?=
 =?utf-8?B?OURlUDJGdEdOdk9XNUhnTDU3K3lWQkY2VElsSzE4a0FuVXZTYmE1K3RUV3NI?=
 =?utf-8?B?OHFYV1AwaVkrU1Z6WGRZS1dUUDM2eTZYVkhWazZNQUwxN2pJSHZrTCtOby85?=
 =?utf-8?B?ekx3aUprM3RYc3RSZDVidnpWMnZIVVRvSXg0T1VBN3Jibmc3aVJVMGFhNzhR?=
 =?utf-8?B?Skl6UzM4VjNna3Rsc3BaZ1NsVjYvejEwR1llN05oTjhFMkRXdWlMVEZhYWQ2?=
 =?utf-8?B?aFErWDU1R2h1Z3NZQXhSYXRsbGFxdFFJSkg3dVA3R3ZSMVg2R2JacjdSTXQ4?=
 =?utf-8?B?QXNGZVlESmhydlo3L3NOVHJCdlRWSVJUZldVS1NldTBrVVBZK1V2VjNWMkpL?=
 =?utf-8?B?Zm15YnlBWmRXNjZNaFhGcG9XaCtQSWpDbkVnb3laWlJiYVVwaktzVGZrU3N1?=
 =?utf-8?B?dHNncDZVSHRwUmxPK0hybGlUcFlGUm1TQmNLVGx3Smptd0lTbFVtVEZITVl4?=
 =?utf-8?B?NVloS1pDZkRUdjBxQlphYVRndVkyTFFZemU4S3V6RGNJUjNhN3pNRWVmck9j?=
 =?utf-8?B?Snh5dmpiSUZqRUI2MnN5cVNwalJrWDlKWjgxQThPR3JycVNtNVN1NHU4eTVE?=
 =?utf-8?Q?Krt8G1U5wCQSmSv8=3D?=
X-Exchange-RoutingPolicyChecked: TtM+esbJEvyt1FDNv50YFdMXFWRcgyxgA8Kntr/8BiFTXzxnpHKHz3lmmZFQDUjVDoRcyiQKfUYq6XStmIsXzm0wc9DXHbQr5QBe5bO4FZZbaQLHZlWkH4P9zFKrvu1gDpv53teBcVB6F9ZX/Q+1MADkLRGwZwo890IAiIEdJVTOk7fzRqx7BnYCmetFmgJJUbhN+LD3TqS7UwdyLtPMtIhqmLJMlF4rF6v6R4zs3V7uemFhbpVzmbkzQU57UmeplhxsvnbrQFXz4dm3AZUX6sTFM+HM5QMZfPg7ubtqAcbeVmsWabV5ju0prXTlsHdLkDwPAhcJbKNLb6QuOJ7J8w==
X-MS-Exchange-CrossTenant-Network-Message-Id: baa62c95-7840-488a-a09e-08df544f7b46
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:47:26.0564 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DO6o2tiO4SrHeDIsswZtM8/iJCs2ZlxRSN2t/NQvDFEZtQNuHoTSCjrdDekzmlR0JgjR+Gx/A9EGLUQybNwJgMfsqMFyukEdSK6fPhQ0Zq4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8698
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

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

We don't want to hardcode VGPU Profiles for each platform in the
driver, as those definitions might be either introduced later than
the initial platform support or we might want to add new profiles
for new workload types. Instead we want to allow to import profile
definitions from the external source. For profile encoding we use
KLVs, as almost all parameters are already defined as GuC KLVs.

The blob must start with its format version and a blob with an
unsupported major version is rejected, while unknown KLVs are
ignored to allow importing newer minor versions. Many blobs can be
concatenated, each starting with its own format version. Only
profiles applicable to the PF PCI device ID are imported, and profiles
with more VFs than the PF is allowed to enable, like if limited using
max_vfs, are skipped. The import is all or nothing, and both the blob
size and the number of profiles are limited.

Imported profiles can be either added to the already available ones
or replace all of them, which also allows to delete all profiles.
Profiles can't be replaced while one of them is used to provision
the VFs, or held while the VFs are being reconfigured, or by the
blob without any profile for this device. Since other profiles can
be deleted at any time, copy the profile names when querying the
provisioning modes.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 Documentation/gpu/xe/index.rst             |   1 +
 Documentation/gpu/xe/xe_sriov_profiles.rst |  26 +
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c  | 652 +++++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h  |  10 +
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c |  17 +-
 5 files changed, 702 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/gpu/xe/xe_sriov_profiles.rst

diff --git a/Documentation/gpu/xe/index.rst b/Documentation/gpu/xe/index.rst
index de829aecf8f19..203e45d876354 100644
--- a/Documentation/gpu/xe/index.rst
+++ b/Documentation/gpu/xe/index.rst
@@ -38,3 +38,4 @@ The display, or :ref:`drm-kms`, support for drm/xe is provided by
    xe_sigid
    xe_pci_error
    xe_vsec
+   xe_sriov_profiles
diff --git a/Documentation/gpu/xe/xe_sriov_profiles.rst b/Documentation/gpu/xe/xe_sriov_profiles.rst
new file mode 100644
index 0000000000000..869eec96eb72d
--- /dev/null
+++ b/Documentation/gpu/xe/xe_sriov_profiles.rst
@@ -0,0 +1,26 @@
+.. SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+
+====================
+SR-IOV VGPU Profiles
+====================
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+   :doc: VGPU Profile
+
+VGPU Profile Blob Format
+========================
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+   :doc: VGPU Profile Blob Format
+
+.. kernel-doc:: drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
+   :doc: Xe Driver KLVs
+
+Internal API
+============
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+   :internal:
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
+   :internal:
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
index 7dfe28589fd11..6e53ab827e3d0 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
@@ -3,10 +3,17 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include <linux/bitfield.h>
+#include <linux/bitmap.h>
+#include <linux/ctype.h>
+
 #include <drm/drm_managed.h>
 
+#include "abi/guc_klvs_abi.h"
+#include "abi/xe_driver_klvs_abi.h"
 #include "xe_assert.h"
 #include "xe_device.h"
+#include "xe_guc_klv_helpers.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf_helpers.h"
 #include "xe_sriov_pf_profiles.h"
@@ -83,6 +90,23 @@ static void delete_profiles(struct list_head *head)
 		vgpu_profile_free(profile);
 }
 
+static void vgpu_profile_init(struct xe_vgpu_profile *profile)
+{
+	INIT_LIST_HEAD(&profile->link);
+}
+
+static struct xe_vgpu_profile *vgpu_profile_alloc(void)
+{
+	struct xe_vgpu_profile *profile;
+
+	profile = kzalloc_obj(*profile);
+	if (!profile)
+		return NULL;
+
+	vgpu_profile_init(profile);
+	return profile;
+}
+
 static unsigned int pf_num_profiles(struct xe_device *xe)
 {
 	xe_assert(xe, IS_SRIOV_PF(xe));
@@ -91,6 +115,634 @@ static unsigned int pf_num_profiles(struct xe_device *xe)
 	return list_count_nodes(&xe->sriov.pf.profiles.profiles);
 }
 
+/**
+ * DOC: VGPU Profile Blob Format
+ *
+ * The Xe driver can import the VGPU Profile definitions from the binary file.
+ * The file starts with the blob format version, followed by the VGPU Profile
+ * definitions, each encoded as set of nested KLVs. Those KLVs are structured
+ * as follows:
+ *
+ *   - XE_KLV_VGPU_BLOB_VERSION
+ *
+ *   - XE_KLV_VGPU_PROFILE
+ *
+ *     - XE_KLV_VGPU_NAME_ID
+ *     - XE_KLV_VGPU_DEVIDS
+ *     - XE_KLV_VGPU_NUM_VFS
+ *     - XE_KLV_VGPU_DESCRIPTION
+ *
+ *     - XE_KLV_VGPU_PF_CONFIG
+ *
+ *       - GUC_KLV_VF_CFG_EXEC_QUANTUM
+ *       - GUC_KLV_VF_CFG_PREEMPT_TIMEOUT
+ *       - GUC_KLV_VF_CFG_SCHED_PRIORITY
+ *       - ...
+ *
+ *     - XE_KLV_VGPU_VF_CONFIG
+ *
+ *       - GUC_KLV_VF_CFG_EXEC_QUANTUM
+ *       - GUC_KLV_VF_CFG_PREEMPT_TIMEOUT
+ *       - GUC_KLV_VF_CFG_SCHED_PRIORITY
+ *       - GUC_KLV_VF_CFG_GGTT_SIZE
+ *       - GUC_KLV_VF_CFG_LMEM_SIZE
+ *       - GUC_KLV_VF_CFG_NUM_DOORBELLS
+ *       - GUC_KLV_VF_CFG_NUM_CONTEXTS
+ *       - ...
+ *
+ *   - XE_KLV_VGPU_PROFILE
+ *
+ *     - ...
+ *
+ * The blob is a stream of 32-bit dwords in little-endian byte order, with
+ * the 64-bit values encoded as the lower dword followed by the upper dword.
+ *
+ * The XE_KLV_VGPU_DESCRIPTION, the scheduling priorities and the number of
+ * doorbells are optional, all other listed KLVs are required, except the
+ * GUC_KLV_VF_CFG_LMEM_SIZE which is required only on devices with VRAM.
+ * The zero execution quantum or preemption timeout means infinity.
+ *
+ * The XE_KLV_VGPU_BLOB_VERSION must be the first KLV. A blob with a different
+ * major version is rejected. Unknown KLVs are ignored, so a newer minor version
+ * of the blob can be still imported.
+ *
+ * Many blobs can be concatenated and imported at once. Each XE_KLV_VGPU_BLOB_VERSION
+ * starts a new section of the blob, and applies only to the VGPU Profile
+ * definitions that follow it, up to the next XE_KLV_VGPU_BLOB_VERSION. This allows
+ * to import blobs with different minor versions together.
+ *
+ * Only profiles applicable to the PCI device ID of the PF are imported, other
+ * profiles are skipped. This allows to use the same blob for many devices and
+ * to define a profile with the same name for different devices. Profiles with
+ * more VFs than the PF is allowed to enable, like if limited using max_vfs, are
+ * also skipped, but profiles with more VFs than the device supports are invalid.
+ *
+ * The imported profiles can either be appended to the already available ones,
+ * or replace all of them. Profiles can't be replaced while one of them is used
+ * to provision the VFs, or while VFs are being reconfigured using a profile.
+ * Profiles are also not replaced if the blob has no profile for this device.
+ *
+ * The import is all or nothing: if any of the profiles or sections is invalid,
+ * no profile from the blob is imported and already available profiles are kept.
+ * The blob can't be larger than 64 KiB and up to 64 profiles can be available
+ * in total on a single device.
+ *
+ * Each known KLV can be used only once in the VGPU Profile definition and its
+ * PF and VF configurations, a profile with a duplicated KLV is invalid.
+ *
+ * The VF scheduling priority can only be low or normal.
+ */
+
+#define VGPU_BLOB_VERSION_MAJOR		1
+#define VGPU_BLOB_VERSION_MINOR		0
+#define VGPU_PROFILES_MAX		64
+
+static_assert(sizeof(u32) * XE_KLV_VGPU_NAME_ID_MAX_LEN == XE_SRIOV_PF_PROFILE_NAME_SIZE);
+
+enum vgpu_profile_field {
+	VGPU_FIELD_NAME,
+	VGPU_FIELD_DESC,
+	VGPU_FIELD_DEVIDS,
+	VGPU_FIELD_NUM_VFS,
+	VGPU_FIELD_PF_CONFIG,
+	VGPU_FIELD_VF_CONFIG,
+	VGPU_FIELD_PF_EQ,
+	VGPU_FIELD_PF_PT,
+	VGPU_FIELD_PF_PRIORITY,
+	VGPU_FIELD_VF_EQ,
+	VGPU_FIELD_VF_PT,
+	VGPU_FIELD_VF_PRIORITY,
+	VGPU_FIELD_VF_GGTT,
+	VGPU_FIELD_VF_VRAM,
+	VGPU_FIELD_VF_CTXS,
+	VGPU_FIELD_VF_DBS,
+	VGPU_NUM_FIELDS
+};
+
+struct vgpu_profile_decoder_args {
+	struct xe_device *xe;
+	struct xe_vgpu_profile *profile;
+	DECLARE_BITMAP(seen, VGPU_NUM_FIELDS);
+};
+
+/* any known KLV can be used only once, don't let a duplicate override it */
+static int klv_once(struct vgpu_profile_decoder_args *args, enum vgpu_profile_field field)
+{
+	return __test_and_set_bit(field, args->seen) ? -EUCLEAN : 0;
+}
+
+static int klv_vgpu_pf_config_decoder(void *obj, u16 key, u16 len, const u32 *value)
+{
+	struct vgpu_profile_decoder_args *args = obj;
+	struct xe_vgpu_profile *profile = args->profile;
+	int err;
+
+	switch (key) {
+	case GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY:
+		err = klv_once(args, VGPU_FIELD_PF_EQ) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->pf.eq);
+		break;
+	case GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY:
+		err = klv_once(args, VGPU_FIELD_PF_PT) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->pf.pt);
+		break;
+	case GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY:
+		err = klv_once(args, VGPU_FIELD_PF_PRIORITY) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->pf.priority);
+		break;
+	default:
+		xe_sriov_dbg_verbose(args->xe, "ignoring KLV %#x %s\n",
+				     key, xe_guc_klv_key_to_string(key));
+		return 0;
+	}
+	return err ?: 1;
+}
+
+static int klv_vgpu_vf_config_decoder(void *obj, u16 key, u16 len, const u32 *value)
+{
+	struct vgpu_profile_decoder_args *args = obj;
+	struct xe_vgpu_profile *profile = args->profile;
+	int err;
+
+	switch (key) {
+	case GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_EQ) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.eq);
+		break;
+	case GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_PT) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.pt);
+		break;
+	case GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_PRIORITY) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.priority);
+		break;
+	case GUC_KLV_VF_CFG_GGTT_SIZE_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_GGTT) ?:
+		      xe_guc_klv_decode_u64(value, len, &profile->vf.ggtt_size);
+		break;
+	case GUC_KLV_VF_CFG_LMEM_SIZE_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_VRAM) ?:
+		      xe_guc_klv_decode_u64(value, len, &profile->vf.vram_size);
+		break;
+	case GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_CTXS) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.num_ctxs);
+		break;
+	case GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_DBS) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.num_dbs);
+		break;
+	default:
+		xe_sriov_dbg_verbose(args->xe, "ignoring KLV %#x %s\n",
+				     key, xe_guc_klv_key_to_string(key));
+		return 0;
+	}
+	return err ?: 1;
+}
+
+static int decode_devids(const u32 *value, u16 len, struct xe_vgpu_profile *profile)
+{
+	unsigned int n;
+
+	if (!len)
+		return -ENODATA;
+	if (len > XE_KLV_VGPU_DEVIDS_MAX_LEN)
+		return -E2BIG;
+
+	profile->devids = kcalloc(len, sizeof(*profile->devids), GFP_KERNEL);
+	if (!profile->devids)
+		return -ENOMEM;
+
+	for (n = 0; n < len; n++) {
+		if (FIELD_GET(XE_KLV_VGPU_DEVIDS_MBZ, value[n]))
+			return -EPROTO;
+		profile->devids[n] = FIELD_GET(XE_KLV_VGPU_DEVIDS_DEVID, value[n]);
+	}
+	profile->num_devids = len;
+
+	return 0;
+}
+
+static int klv_vgpu_profile_decoder(void *obj, u16 key, u16 len, const u32 *value)
+{
+	struct vgpu_profile_decoder_args *args = obj;
+	struct xe_vgpu_profile *profile = args->profile;
+	int err;
+
+	switch (key) {
+	case XE_KLV_VGPU_NAME_ID_KEY:
+		if (klv_once(args, VGPU_FIELD_NAME))
+			return -EUCLEAN;
+		if (len > XE_KLV_VGPU_NAME_ID_MAX_LEN)
+			return -ENAMETOOLONG;
+		err = xe_guc_klv_decode_string(value, len, &profile->name);
+		break;
+	case XE_KLV_VGPU_DESCRIPTION_KEY:
+		if (klv_once(args, VGPU_FIELD_DESC))
+			return -EUCLEAN;
+		if (len > XE_KLV_VGPU_DESCRIPTION_MAX_LEN)
+			return -E2BIG;
+		err = xe_guc_klv_decode_string(value, len, &profile->desc);
+		break;
+	case XE_KLV_VGPU_DEVIDS_KEY:
+		err = klv_once(args, VGPU_FIELD_DEVIDS) ?:
+		      decode_devids(value, len, profile);
+		break;
+	case XE_KLV_VGPU_NUM_VFS_KEY:
+		err = klv_once(args, VGPU_FIELD_NUM_VFS) ?:
+		      xe_guc_klv_decode_u16(value, len, &profile->num_vfs);
+		break;
+	case XE_KLV_VGPU_PF_CONFIG_KEY:
+		err = klv_once(args, VGPU_FIELD_PF_CONFIG) ?:
+		      xe_guc_klv_parser(value, len, obj, klv_vgpu_pf_config_decoder);
+		break;
+	case XE_KLV_VGPU_VF_CONFIG_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_CONFIG) ?:
+		      xe_guc_klv_parser(value, len, obj, klv_vgpu_vf_config_decoder);
+		break;
+	default:
+		xe_sriov_dbg_verbose(args->xe, "ignoring KLV %#x %s\n",
+				     key, xe_guc_klv_key_to_string(key));
+		return 0;
+	}
+	return err < 0 ? err : 1;
+}
+
+static bool is_reserved_name(const char *name)
+{
+	static const char * const reserved[] = {
+		"auto",
+		"custom",
+		"profile",
+	};
+
+	return match_string(reserved, ARRAY_SIZE(reserved), name) >= 0;
+}
+
+static bool is_canonical_name(const char *name)
+{
+	const size_t maxlen = sizeof(u32) * XE_KLV_VGPU_NAME_ID_MAX_LEN;
+	size_t len = strnlen(name, maxlen);
+	size_t n;
+
+	if (!len || len >= maxlen)
+		return false;
+	for (n = 0; n < len; n++)
+		/* kernel ctype also accepts Latin-1, but we want ASCII only */
+		if (!isascii(name[n]) || (!isalnum(name[n]) && name[n] != '_'))
+			return false;
+	return true;
+}
+
+static bool is_valid_description(const char *desc)
+{
+	const size_t maxlen = sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_LEN;
+	size_t len = strnlen(desc, maxlen);
+	size_t n;
+
+	if (len >= maxlen)
+		return false;
+	for (n = 0; n < len; n++)
+		if (!isascii(desc[n]) || !isprint(desc[n]))
+			return false;
+	return true;
+}
+
+static int vgpu_profile_validate(const struct vgpu_profile_decoder_args *args)
+{
+	static const enum vgpu_profile_field required[] = {
+		VGPU_FIELD_NAME,
+		VGPU_FIELD_DEVIDS,
+		VGPU_FIELD_NUM_VFS,
+		VGPU_FIELD_PF_EQ,
+		VGPU_FIELD_PF_PT,
+		VGPU_FIELD_VF_EQ,
+		VGPU_FIELD_VF_PT,
+		VGPU_FIELD_VF_GGTT,
+		VGPU_FIELD_VF_CTXS,
+	};
+	const struct xe_vgpu_profile *profile = args->profile;
+	unsigned int n;
+
+	for (n = 0; n < ARRAY_SIZE(required); n++)
+		if (!test_bit(required[n], args->seen))
+			return -ENOKEY;
+
+	/* zero EQ and PT are valid, as they mean infinity */
+	if (!profile->num_vfs || !profile->vf.ggtt_size || !profile->vf.num_ctxs)
+		return -ERANGE;
+	if (profile->pf.priority > GUC_SCHED_PRIORITY_HIGH)
+		return -ERANGE;
+	/* VFs priority can only be changed using the 'sched_if_idle' policy */
+	if (profile->vf.priority > GUC_SCHED_PRIORITY_NORMAL)
+		return -ERANGE;
+	if (is_reserved_name(profile->name))
+		return -EROFS;
+	if (!is_canonical_name(profile->name))
+		return -ENOTNAM;
+	if (profile->desc && !is_valid_description(profile->desc))
+		return -EILSEQ;
+	return 0;
+}
+
+static bool vgpu_profile_is_applicable(struct xe_device *xe,
+				       const struct xe_vgpu_profile *profile)
+{
+	u16 devid = xe->info.devid;
+	unsigned int n;
+
+	for (n = 0; n < profile->num_devids; n++)
+		if (profile->devids[n] == devid)
+			return true;
+	return false;
+}
+
+struct vgpu_profiles_import_args {
+	struct xe_device *xe;
+	struct list_head pending;
+	unsigned int skipped;
+	bool replace;
+};
+
+static int pf_validate_vgpu_profile(struct vgpu_profiles_import_args *args,
+				    const struct vgpu_profile_decoder_args *decoder_args)
+{
+	const struct xe_vgpu_profile *profile = decoder_args->profile;
+	struct xe_device *xe = args->xe;
+
+	if (profile->num_vfs > xe->sriov.pf.device_total_vfs)
+		return -ERANGE;
+	if (xe_device_has_lmtt(xe)) {
+		if (!test_bit(VGPU_FIELD_VF_VRAM, decoder_args->seen))
+			return -ENOKEY;
+		if (!profile->vf.vram_size)
+			return -ERANGE;
+	}
+	if ((!args->replace && find_profile(&xe->sriov.pf.profiles.profiles, profile->name)) ||
+	    find_profile(&args->pending, profile->name))
+		return -EEXIST;
+	return 0;
+}
+
+static int pf_import_vgpu_profile(struct vgpu_profiles_import_args *args,
+				  const u32 *value, u16 len)
+{
+	struct vgpu_profile_decoder_args decoder_args = {};
+	struct xe_device *xe = args->xe;
+	struct xe_vgpu_profile *profile;
+	int ret;
+
+	profile = vgpu_profile_alloc();
+	if (!profile)
+		return -ENOMEM;
+
+	decoder_args.xe = xe;
+	decoder_args.profile = profile;
+
+	ret = xe_guc_klv_parser(value, len, &decoder_args, klv_vgpu_profile_decoder);
+	if (ret < 0)
+		goto failed;
+
+	ret = vgpu_profile_validate(&decoder_args);
+	if (ret < 0)
+		goto failed;
+
+	if (!vgpu_profile_is_applicable(xe, profile)) {
+		xe_sriov_dbg(xe, "skipping profile %s: not applicable\n", profile->name);
+		goto skipped;
+	}
+
+	/* respect the number of VFs limited by the admin, like using max_vfs */
+	if (profile->num_vfs > xe_sriov_pf_get_totalvfs(xe) &&
+	    profile->num_vfs <= xe->sriov.pf.device_total_vfs) {
+		xe_sriov_dbg(xe, "skipping profile %s: %u VFs over the limit %u\n",
+			     profile->name, profile->num_vfs, xe_sriov_pf_get_totalvfs(xe));
+		goto skipped;
+	}
+
+	ret = pf_validate_vgpu_profile(args, &decoder_args);
+	if (ret < 0)
+		goto failed;
+
+	list_add_tail(&profile->link, &args->pending);
+	xe_sriov_dbg(xe, "new profile: %s\n", profile->name);
+	return 1;
+
+skipped:
+	args->skipped++;
+	vgpu_profile_free(profile);
+	return 0;
+
+failed:
+	xe_sriov_dbg(xe, "invalid profile %s (%pe)\n",
+		     profile->name ?: "<unnamed>", ERR_PTR(ret));
+	vgpu_profile_free(profile);
+	return ret;
+}
+
+static int klv_profiles_decoder(void *arg, u16 key, u16 len, const u32 *value)
+{
+	struct vgpu_profiles_import_args *args = arg;
+
+	switch (key) {
+	case XE_KLV_VGPU_PROFILE_KEY:
+		return pf_import_vgpu_profile(args, value, len);
+	default:
+		xe_sriov_dbg_verbose(args->xe, "ignoring KLV %#x %s\n",
+				     key, xe_guc_klv_key_to_string(key));
+		return 0;
+	}
+}
+
+static int pf_check_blob_version(struct xe_device *xe, const u32 *klvs, u32 num_dwords)
+{
+	u32 major, minor;
+
+	if (num_dwords < GUC_KLV_LEN_MIN + XE_KLV_VGPU_BLOB_VERSION_LEN ||
+	    FIELD_GET(GUC_KLV_0_KEY, klvs[0]) != XE_KLV_VGPU_BLOB_VERSION_KEY ||
+	    FIELD_GET(GUC_KLV_0_LEN, klvs[0]) != XE_KLV_VGPU_BLOB_VERSION_LEN) {
+		xe_sriov_dbg(xe, "VGPU profiles blob without version\n");
+		return -EPROTO;
+	}
+
+	major = FIELD_GET(XE_KLV_VGPU_BLOB_VERSION_MAJOR, klvs[GUC_KLV_LEN_MIN]);
+	minor = FIELD_GET(XE_KLV_VGPU_BLOB_VERSION_MINOR, klvs[GUC_KLV_LEN_MIN]);
+	xe_sriov_dbg(xe, "VGPU profiles blob version %u.%u\n", major, minor);
+
+	if (major != VGPU_BLOB_VERSION_MAJOR) {
+		xe_sriov_dbg(xe, "VGPU profiles blob version %u.%u not supported (%u.%u)\n",
+			     major, minor, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+		return -EPROTONOSUPPORT;
+	}
+
+	return 0;
+}
+
+static bool pf_profiles_in_use(struct xe_device *xe)
+{
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	/* the profile used by the VFs must stay until the VFs are unprovisioned */
+	return xe->sriov.pf.provision.profile || xe->sriov.pf.profiles.holds;
+}
+
+/* number of dwords up to the next blob version KLV or the end of the buffer */
+static u32 pf_blob_section_len(const u32 *klvs, u32 num_dwords)
+{
+	u32 n = 0;
+
+	while (n < num_dwords) {
+		if (FIELD_GET(GUC_KLV_0_KEY, klvs[n]) == XE_KLV_VGPU_BLOB_VERSION_KEY)
+			break;
+		n += GUC_KLV_LEN_MIN + FIELD_GET(GUC_KLV_0_LEN, klvs[n]);
+	}
+
+	/* let the parser complain about the truncated KLV */
+	return min(n, num_dwords);
+}
+
+static int pf_parse_blob(struct vgpu_profiles_import_args *args, const u32 *klvs, u32 num_dwords)
+{
+	struct xe_device *xe = args->xe;
+	int total = 0;
+	u32 len;
+	int ret;
+
+	do {
+		ret = pf_check_blob_version(xe, klvs, num_dwords);
+		if (ret < 0)
+			return ret;
+
+		klvs += GUC_KLV_LEN_MIN + XE_KLV_VGPU_BLOB_VERSION_LEN;
+		num_dwords -= GUC_KLV_LEN_MIN + XE_KLV_VGPU_BLOB_VERSION_LEN;
+
+		len = pf_blob_section_len(klvs, num_dwords);
+		ret = xe_guc_klv_parser(klvs, len, args, klv_profiles_decoder);
+		if (ret < 0)
+			return ret;
+		total += ret;
+
+		klvs += len;
+		num_dwords -= len;
+	} while (num_dwords);
+
+	return total;
+}
+
+static int pf_import_profiles(struct xe_device *xe, const u32 *klvs, u32 num_dwords,
+			      bool replace)
+{
+	struct vgpu_profiles_import_args args = { .xe = xe, .replace = replace };
+	unsigned int available;
+	int ret;
+
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	if (replace && pf_profiles_in_use(xe)) {
+		xe_sriov_dbg(xe, "can't replace profiles while they are in use\n");
+		return -EBUSY;
+	}
+
+	if (IS_ENABLED(CONFIG_DRM_XE_DEBUG_SRIOV)) {
+		struct drm_printer p = xe_dbg_printer(xe);
+
+		xe_guc_klv_print(klvs, num_dwords, &p);
+	}
+
+	available = replace ? 0 : pf_num_profiles(xe);
+
+	INIT_LIST_HEAD(&args.pending);
+	/* empty blob is only allowed to delete all profiles */
+	ret = num_dwords || !replace ? pf_parse_blob(&args, klvs, num_dwords) : 0;
+	if (ret >= 0 && available + ret > VGPU_PROFILES_MAX)
+		ret = -ENOSPC;
+	/* don't delete all profiles by mistake, using the blob for other device */
+	if (!ret && replace && num_dwords)
+		ret = -ENOENT;
+	if (ret < 0) {
+		delete_profiles(&args.pending);
+		return ret;
+	}
+
+	if (replace)
+		delete_profiles(&xe->sriov.pf.profiles.profiles);
+	list_splice_tail(&args.pending, &xe->sriov.pf.profiles.profiles);
+	xe_sriov_dbg(xe, "%s %d, skipped %u, available %u profiles\n",
+		     replace ? "replaced with" : "imported",
+		     ret, args.skipped, pf_num_profiles(xe));
+	return ret;
+}
+
+static int pf_profiles_import(struct xe_device *xe, const void *buf, size_t len, bool replace)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	if (len > XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE)
+		return -EFBIG;
+	if (len % sizeof(u32))
+		return -EINVAL;
+
+	return pf_import_profiles(xe, buf, len / sizeof(u32), replace);
+}
+
+/**
+ * xe_sriov_pf_profiles_import() - Import VGPU profiles from the buffer.
+ * @xe: the PF &xe_device
+ * @buf: the buffer with VGPU profiles
+ * @len: number of bytes available
+ *
+ * The imported profiles are added to the already available profiles.
+ * Only profiles applicable to this device are imported. If any profile is
+ * invalid, or has the same name as already available profile, then none of
+ * the profiles is imported.
+ *
+ * Return: number of profiles that has been successfully imported,
+ *	   or -errno on failure.
+ */
+int xe_sriov_pf_profiles_import(struct xe_device *xe, const void *buf, size_t len)
+{
+	return pf_profiles_import(xe, buf, len, false);
+}
+
+/**
+ * xe_sriov_pf_profiles_replace() - Replace VGPU profiles with those from the buffer.
+ * @xe: the PF &xe_device
+ * @buf: the buffer with VGPU profiles
+ * @len: number of bytes available, could be 0 to just delete all profiles
+ *
+ * Like xe_sriov_pf_profiles_import() but all already available profiles are
+ * deleted once the new profiles are successfully imported. If any profile is
+ * invalid, or there is no profile applicable to this device in the non-empty
+ * buffer, then already available profiles are kept.
+ *
+ * Return: number of profiles that has been successfully imported,
+ *	   -EBUSY if any profile is in use, -ENOENT if no profile is applicable,
+ *	   or other -errno on failure.
+ */
+int xe_sriov_pf_profiles_replace(struct xe_device *xe, const void *buf, size_t len)
+{
+	return pf_profiles_import(xe, buf, len, true);
+}
+
+/**
+ * xe_sriov_pf_profiles_in_use() - Check if VGPU profiles can't be replaced.
+ * @xe: the PF &xe_device
+ *
+ * The VGPU profiles are in use if VFs are provisioned using one of them, or
+ * if they are held by xe_sriov_pf_profiles_hold().
+ *
+ * Return: true if VGPU profiles are in use and can't be replaced.
+ */
+bool xe_sriov_pf_profiles_in_use(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	return pf_profiles_in_use(xe);
+}
+
 /**
  * xe_sriov_pf_profiles_hold() - Hold VGPU profiles if the profile is available.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
index f917aaad93c15..41dbb6977ddd1 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
@@ -6,13 +6,23 @@
 #ifndef _XE_SRIOV_PF_PROFILES_H_
 #define _XE_SRIOV_PF_PROFILES_H_
 
+#include <linux/sizes.h>
 #include <linux/types.h>
 
+/* XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE - Max size of the VGPU profiles blob */
+#define XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE	SZ_64K
+
+/* XE_SRIOV_PF_PROFILE_NAME_SIZE - Max size of the VGPU profile name, including NUL */
+#define XE_SRIOV_PF_PROFILE_NAME_SIZE		16
+
 struct drm_printer;
 struct xe_device;
 struct xe_vgpu_profile;
 
 int xe_sriov_pf_profiles_init(struct xe_device *xe);
+int xe_sriov_pf_profiles_import(struct xe_device *xe, const void *buf, size_t len);
+int xe_sriov_pf_profiles_replace(struct xe_device *xe, const void *buf, size_t len);
+bool xe_sriov_pf_profiles_in_use(struct xe_device *xe);
 int xe_sriov_pf_profiles_hold(struct xe_device *xe, const char *name);
 void xe_sriov_pf_profiles_release(struct xe_device *xe);
 void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index a9c1bb670ba1a..af11d228282aa 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -282,8 +282,8 @@ static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t si
  * @names: where to store the allocated array with the provisioning mode names
  * @active: where to store the index of the active mode in the @names array
  *
- * The provisioning mode names include the names of the available VGPU profiles,
- * which remain valid as long as the device is alive.
+ * The provisioning mode names include the names of the available VGPU profiles.
+ * All names are copied, as the profiles could be deleted at any time.
  * The caller must release the @names array using kfree().
  * This function can only be called on PF.
  *
@@ -291,20 +291,29 @@ static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t si
  */
 int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active)
 {
+	const size_t name_size = XE_SRIOV_PF_PROFILE_NAME_SIZE;
 	const char *active_name;
 	const char **array;
-	size_t count;
+	size_t count, n;
+	char *buf;
 
 	xe_assert(xe, IS_SRIOV_PF(xe));
 
 	guard(mutex)(xe_sriov_pf_master_mutex(xe));
 
 	count = pf_enum_modes(xe, NULL, 0);
-	array = kcalloc(count, sizeof(*array), GFP_KERNEL);
+	array = kcalloc(count, sizeof(*array) + name_size, GFP_KERNEL);
 	if (!array)
 		return -ENOMEM;
 	pf_enum_modes(xe, array, count);
 
+	/* names are stored right after the array of pointers */
+	buf = (char *)(array + count);
+	for (n = 0; n < count; n++, buf += name_size) {
+		strscpy(buf, array[n], name_size);
+		array[n] = buf;
+	}
+
 	xe_assert(xe, !pf_profile_provisioning_mode(xe) || xe->sriov.pf.provision.profile);
 	active_name = pf_profile_provisioning_mode(xe) ?
 		      xe->sriov.pf.provision.profile->name :
-- 
2.34.1

