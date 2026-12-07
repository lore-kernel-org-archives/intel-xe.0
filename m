Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1EE606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=glDSwjqv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 298DE10E507;
	Mon,  7 Dec 2026 10:46:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B868E10E507
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640407; x=1828176407;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=JB2YhUm7J05FyZMuXnK2NIyu+TtIiGzQJWtZJroCPqE=;
 b=glDSwjqvC8SrfIz0Muo51uLzgXLlCSt5lCsjBPvyso5bzfN3CLjaqgIt
 D3N05fSyN9w74QZVi/bJn4NlBLibxMFyAQcw64yAmGaQvhjs/9APWsI5X
 InXfGp0Ne/nIgsvNvaT1kLjwA0w/B0Lp2EN09ylQrwNw6aHlpvRXBUOqj
 e1KabROH7v7arlu1mFurv9WidHNx03eGCMSa/BMZmNxWGmoa4uiOxuqm0
 5OPinsTkSdapq5jAc2ppGNFmPrUfaMAAc89j9NhKOLUgVg+ww5PrjU8Na
 UgazqIuo0DjJYwek7sWrNhACLuYnQn72dktsp7zi4gmUv5ja7EEQ1z+dh g==;
X-CSE-ConnectionGUID: +69lbLKbSDOMKie8o0K1MA==
X-CSE-MsgGUID: dn8IEywdR16nJFV4qgwxLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5649159"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5649159"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:46:46 -0800
X-CSE-ConnectionGUID: az33ZeSaQzSmEXqTfSkRxg==
X-CSE-MsgGUID: VjxhugG2SOiftbLXNHoB+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="6137919"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:46:46 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:46:45 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:46:45 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.28) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:46:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C06nVS8sj0Y1uuxlRzW/8cDCzdC2LHNMwewY0WoJLf/VYHKKr2FqHIS+wREv8gQ672wiOwLHZYD5FGhq3jE8XlC1xjajHvHFgYqCMkKHN0IzbsJU205vyZov1UCcL+CcEB6fjOsDLuG8k5woeNCltEw7bomuEXKcd6OipNhorkMNCETE7oklROtvZ3lNARLgUmWlo4xCiHOKU5NCO+/7uQj6kHFdbMLHHIZozYbuP5nazFuXA/q6ySBCcjmhRteXTSSygMt00ltYzhHg1wSs1ZMbF3bl19fiysfTtwHwGswYVZMnKSPtbJGlWsf8aNY0HhJiDTVcrGcH1wU7VhfPDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JB2YhUm7J05FyZMuXnK2NIyu+TtIiGzQJWtZJroCPqE=;
 b=yHJKqxxKX1cFnc1374al8d54gWinAv/tficjxwpO/JYzFusayVqfrEXAO1yXTXQev3wikwoMENB6y4GER3gkqV7tXoZBuldnYlN3UJNgdf4x8HyBMtjSd9oVW9AhIGKFY8NzUCrkvBnNE9TF5Ke3HQ5T/n2XtfgY2KFhrbE7J+VMLG3RO5eop1YHrpTFprxJzSU3mzMT8aS4xuTlk6SkF5iQy0/FfvKjhOvuzSb9a8EFkZvLsP0OGB9NOLq+Dt+Yw6skKCAlHtwxpVUqvZV4SkRa+3h1zta8kpQvJjPRzxRCHXfxfbsysMelgsxTVqAPK3+GcjkB11Qi6HOXmTtRSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:46:42 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:46:41 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 01/12] drm/xe/pf: Introduce VGPU Profile
Date: Mon,  7 Dec 2026 11:46:15 +0100
Message-Id: <20261207104626.649886-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::12) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: ea05d074-6e55-4733-824f-08df544f6105
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|5023799004|6133799003|261009223027099003|261009221227099003|3023799007|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 9F5xQKjkNy23G/Fo7N1dMSk2SnHlQpxL1cbMSVa4Y0Jf7QyRMUvuxq1zGqYvIesaJBmh/A43nsgMfEda6vkxI6kNIrvGpkeGC0h+5pgW31vgkHY8o2I3/ZbPWtDFeDHezFQHulNnfbsO2Z+OTmkBt5y3pzknsMmDQMLpMMtT2FY6PVC1k3cC54dOrQ5hUdQnIDPlfRiapytGqq1CG5ZqC3l/i9cFHsC6u3XzoVXx6WSDtuhNM3Ml6IyMH7hMPFjVrj2HESphwY1rk97ejFMGLSG/I2579HNfIro3lPAnaUW2HrOkjIiiFqLm+IR1ABFVeurrLTQgpXfKU/wemh4CtNaraxgJgSEZlBMJZVYDlKJzSHBLp7NBHLfFBQytPJU5iMUEhUvlh8bGnWjPS8h/hjjda/e0N95UVidQFnHtApAQkMrH71BZPHBBRb4RZUo8reRmid0FDqKCF+e6bnvFdJPRgNy3BZ2luuPdX02u5UoRsKJFGuoK479aSBYDuSXAvccWTmFRrW8L1aYuq24HmJCjOByyeko1hXzltAxlrNoQ4xKRsysBu8m1O2LG+LRYw9Y8Fb81651rVA59la5Dsv8mhhN7sazX76xJhc7RoM/JawINMxU4NagviA5uRemIgATxjDr0d8ZUEbdSLXOyvvAY/p4lppyERybu8c6d1M4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(6133799003)(261009223027099003)(261009221227099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RUNWSHQzMUZNcW9GVlJ0YThHdm55anBOTStZN0xyS1ZVWGFPeUR0bmVzQVJH?=
 =?utf-8?B?Y0dyeU1BOSthT21YKzUwUWFsQXMweEJVdkJlY29JeGxva2Y3NnJTeWs2MDlB?=
 =?utf-8?B?UGxycUtkdHNmT3hDT0pRbXJYRWNLUlFGeThFZUxibGNjYURnYk83YlNGTjFK?=
 =?utf-8?B?bUhlTE9SWGxJNUlvQ0Q1WDkvNTFVcFh0MVh4d3VpQTZjeFpKSU40RGpNd2dZ?=
 =?utf-8?B?ZHpQbmNqTVJXWDVXcXE3Z0VKUEhZcVllSVhGdExGM0psWFg5QVcrRGh6V3Vz?=
 =?utf-8?B?ekl5cXJxL0F4VGduTnNoOUdPVUxxWEl1Z2dqSzl3Z1VDekl2ZDVKNStTc2x5?=
 =?utf-8?B?aG1reDJzY3Q3bCt2eUMrUmlNSVFnTkFDNkI1ejFoMHhiTlVieStKOGFWL3F0?=
 =?utf-8?B?WnBrOElucDZveWs3VGMzZ2hTYm50SGZGQWRGaFpXalAwcHBYaE9VWlFIck5X?=
 =?utf-8?B?ajhHZ3R6SVB0UWVXZU5YaXhnVVJwY1E0VWJLWFVySnFOSjdKNE54SDF6M0hG?=
 =?utf-8?B?VkFQaGFyR3F4S295WlE0dVRKNU85NGxZRTEvVkxKU1JqQS9XcnNRM0RuN01y?=
 =?utf-8?B?aVNaYWx5N3Y4SWoya3k2OVdyR1d3cW0zdTJ2bXh3SFZZNlA2VEplYVVXcjBi?=
 =?utf-8?B?T0Ntckwra2kzVnYwQVFsMWpSbzZ3Rk9iSTAxY2tOQ1pnaFhjUVlMSlhPaXJn?=
 =?utf-8?B?QkFaRzFPdHF5Yk5QdGVvNHllNVlnUGVXWk1IcDkvVEhPcUovd3ZZSTI5OFVk?=
 =?utf-8?B?OC9LdUVoOHBDei9meVVEcjFZKzhzQy9IVE9vYk1KNEtvbHg2RGFCZHhIWjJj?=
 =?utf-8?B?L0ZLR1ZwTWJKQmd4aVZBSjdZalI2UFVINEFoTmN5cVp1Z21UcDkwWG90V0Vv?=
 =?utf-8?B?Szc3aTVJcmpjUmVnc2gyc1c0WCtEV0Z1VmoxK0RqVjVub2t4TExlc08vYk9q?=
 =?utf-8?B?VE1BT3FuSnl6WG9xQ2xuVVptaXgwTitpWDdsOFhRYTd1YURmT2FKR2ErOXBY?=
 =?utf-8?B?b0UzYk9UUmVWQVZjNHhKOFV2am9JYVpPN3JZdGp6MTJ3WjM0ZjBETG5xempO?=
 =?utf-8?B?SFRURk51a29VcVExRjNDQmRMNXBlRTNoOW9YNCtCSHpRNUNMWCtzYzErdmZQ?=
 =?utf-8?B?cDhoc0xGK3QyR1QrOHdtTTQ4YnQreGEyODRaemh6TlFHaXd4TG4xRzZ1ZnFU?=
 =?utf-8?B?K29CUElkSEt0ZWd5KzE0WU0wSC9ibXlEMllKdmtSeXJxVXNxMnErUXJLcnYx?=
 =?utf-8?B?Z094Y2xXblRQaFQ5ZGkwcjN2NWZkZ0ZXYXhkMkpMcWR1ZmN3aWc1WWJMS2pC?=
 =?utf-8?B?R1pXL0IwRlQzMzhmWnJ0cTVxblRPR3pNdVAyV05SdlNLczBqQkFDYWh1Y2VV?=
 =?utf-8?B?b2J3RWVIS2xPWUlQUXFwQWZxVG1LRHRhVEFrc0tTL2hjQTh6bnVsREY3VlhK?=
 =?utf-8?B?RWZIYmNLaGdXZWFQT0NraXBjbXQreWZEWC90YUMwUTdvbU52bDFPZUFOZlpG?=
 =?utf-8?B?YWR3K2hQcllEN0ErNkxER2dWTVRFSnNPL0xTSTh3MmNRcWtZV3U5ZVZKYWVK?=
 =?utf-8?B?TUtvSFZwYUt1MnM3SnRjUm9sbXhHRFR1QVVqbDUxSHhuUE5ydmRBZkwxR2gr?=
 =?utf-8?B?bTl6bjR5bVQxbHhuTk5yWWNEN1ZCYUpTcElqaTFIc1c3STZ3bWkwbG1JYys3?=
 =?utf-8?B?MHZ2TjVrY2U3L3FBbWVFLyt4dWwzQ1p5SCtrdCt4OHYvdm81SVFlSXpMUkx5?=
 =?utf-8?B?S2poUTRUUTJPRXVYUEpzNlVRU05LejV3OVF3SEhMckFnMDRtK09KeEFnZEYw?=
 =?utf-8?B?WmVwcG5TeStFbllZWFNJTU4zQmdVOWh3bWdWVGdGalZXQTdJSnl3bHlVUnly?=
 =?utf-8?B?OHVsZjY3cTZHZWFCNGJPczV0ckVXOXZFUHEvRU9tYm5IZnkxZDdpU0F1SFBu?=
 =?utf-8?B?QS9MZmNNVW41VGxudDJBUW5mVmQ0V2FobUZsRXFvR05kRWZoSXR6QWNiRG54?=
 =?utf-8?B?WFczRXNiUFRXTG83WnNMTHhNN3hZTnVCN2JUTHdtL0NHalVTMkdudGhHdGVI?=
 =?utf-8?B?U0YxdjAzQXZ6VFJrZ2xIZm1WMDNHRHBQQ0tlTTU1Y0lKZWNyMzBoTEdlU0xt?=
 =?utf-8?B?SStIeUgzNzNUYTFvWGJJWWxSTm5Td21XUFpaUFd5Ylk5K0grd2NpdE1TekIr?=
 =?utf-8?B?Q2FVZWpWdU1jNGdCVE1PQUIwTVRrYnJUY005YTNKUmZTNXd4dC9qcTN4a3dn?=
 =?utf-8?B?RHE0MitDVDZ6ODVvbjBEMUYxN3NnWno0ZU8xbkc5Z2xpMWlIZDlZUHNOOWhP?=
 =?utf-8?B?QmMwa0RLbHphOFc4VmVtRDEzaWJuWDQ0NnZMYmxzRDBFaDY0U1QrKytFdHV6?=
 =?utf-8?Q?gGzsY559hAwJrsO0=3D?=
X-Exchange-RoutingPolicyChecked: QOfiVYj6lVAeHT22+ANFK5ZfDLqNwTSD9G9tuCyKXNHGHBeciLV2qk7ntMhTJ/m3KZLwxCmlblCwmjlZofonZyJFHT+/Oz1zESRpr3JusdzGMCPtCuLv28ZMk/EL8sWSoBdU/KpIlW1fIESVtxEbTbW+poVQIu7e8o9Wi4SICsc11FYLCLJEIaaTnbVz1I8mOI5pMJfBp5mnSHuCiarUs+/W1WeKFX0jEZO0haDQSDSCPBIRcq6xMW1a+kRJh1jdRA/WisuxpE+m0MsQaEKCYCirhOaIatiLS/6d1xoDGn9BMOOs8TgzaPFGiy9m8t+VOVwPYxG5kFLPqKrkWZWU3g==
X-MS-Exchange-CrossTenant-Network-Message-Id: ea05d074-6e55-4733-824f-08df544f6105
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:46:41.8036 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FmOE4enUfVMOA2b0UpvCndvw4bMkHRdsyl7t+07l13AzBRwk3u1xTTMQuIc/c2EjM7fRCsmv6LdAbJ36N7HrY3asuVRaD5+IfCEEvY/Ics0=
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

The VGPU Profile declares the possible usage of the underlying SR-IOV
capable hardware for the specific workloads that would meet expected
performance. Start adding necessary functions and structures to allow
management of those VGPU profiles. Actual VGPU Profile definitions will
be provided later.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/Makefile                   |   1 +
 drivers/gpu/drm/xe/xe_sriov_pf.c              |   5 +
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     | 224 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h     |  22 ++
 .../gpu/drm/xe/xe_sriov_pf_profiles_types.h   |  73 ++++++
 drivers/gpu/drm/xe/xe_sriov_pf_types.h        |   4 +
 6 files changed, 329 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h

diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index acd32476356cc..658b21df45fb8 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -200,6 +200,7 @@ xe-$(CONFIG_PCI_IOV) += \
 	xe_sriov_pf_control.o \
 	xe_sriov_pf_debugfs.o \
 	xe_sriov_pf_migration.o \
+	xe_sriov_pf_profiles.o \
 	xe_sriov_pf_provision.o \
 	xe_sriov_pf_service.o \
 	xe_sriov_pf_sysfs.o \
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf.c b/drivers/gpu/drm/xe/xe_sriov_pf.c
index ce0db26203ec7..d87aeea406864 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf.c
@@ -16,6 +16,7 @@
 #include "xe_sriov_pf.h"
 #include "xe_sriov_pf_helpers.h"
 #include "xe_sriov_pf_migration.h"
+#include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_service.h"
 #include "xe_sriov_pf_sysfs.h"
 #include "xe_sriov_printk.h"
@@ -106,6 +107,10 @@ int xe_sriov_pf_init_early(struct xe_device *xe)
 	if (err)
 		return err;
 
+	err = xe_sriov_pf_profiles_init(xe);
+	if (err)
+		return err;
+
 	xe_guard_init(&xe->sriov.pf.guard_vfs_enabling, "vfs_enabling");
 
 	xe_sriov_pf_service_init(xe);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
new file mode 100644
index 0000000000000..60df62f299bcf
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
@@ -0,0 +1,224 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <drm/drm_managed.h>
+
+#include "xe_assert.h"
+#include "xe_device.h"
+#include "xe_sriov.h"
+#include "xe_sriov_pf_helpers.h"
+#include "xe_sriov_pf_profiles.h"
+#include "xe_sriov_printk.h"
+
+/**
+ * DOC: VGPU Profile
+ *
+ * The VGPU Profile declares the possible usage of the underlying SR-IOV capable
+ * hardware for the specific workloads that would meet expected performance.
+ *
+ * The definition of each VGPU Profile includes at least:
+ *
+ *  * name of the profile
+ *  * number of supported VFs
+ *  * configuration details for the PF
+ *  * configuration details for each VF
+ *
+ * While most of the PF and VFs configuration tuning could be done manually
+ * using already exposed sriov_admin sysfs attributes, some of the parameters
+ * might be either assigned by the PF in suboptimal way or are not available
+ * over the sysfs at all, but require debugfs tweaks instead.
+ *
+ * The VGPU PF configuration includes, if applicable:
+ *
+ *  * execution quantum,
+ *  * preemption timeout,
+ *  * scheduling priority.
+ *
+ * Similarly, the VGPU VFs configuration includes, if applicable:
+ *
+ *  * execution quantum,
+ *  * preemption timeout,
+ *  * scheduling priority,
+ *  * GGTT size (on each tile),
+ *  * VRAM size (total, split evenly between tiles),
+ *  * GuC context and doorbells.
+ *
+ * Each VGPU Profile definition is associated with one or more PCI device IDs
+ * of the PF, so only profiles compatible with the given device can be selected.
+ */
+
+static void vgpu_profile_fini(struct xe_vgpu_profile *profile)
+{
+	kfree(profile->name);
+	kfree(profile->desc);
+	kfree(profile->devids);
+	list_del(&profile->link);
+}
+
+static void vgpu_profile_free(struct xe_vgpu_profile *profile)
+{
+	vgpu_profile_fini(profile);
+	kfree(profile);
+}
+
+static struct xe_vgpu_profile *find_profile(const struct list_head *head, const char *name)
+{
+	struct xe_vgpu_profile *profile;
+
+	list_for_each_entry(profile, head, link) {
+		if (sysfs_streq(name, profile->name))
+			return profile;
+	}
+
+	return NULL;
+}
+
+static void delete_profiles(struct list_head *head)
+{
+	struct xe_vgpu_profile *profile, *next;
+
+	list_for_each_entry_safe(profile, next, head, link)
+		vgpu_profile_free(profile);
+}
+
+static unsigned int pf_num_profiles(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	return list_count_nodes(&xe->sriov.pf.profiles.profiles);
+}
+
+static void pf_delete_profiles(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	delete_profiles(&xe->sriov.pf.profiles.profiles);
+
+	xe_assert(xe, !pf_num_profiles(xe));
+}
+
+static void action_pf_profiles_fini(struct drm_device *drm, void *arg)
+{
+	struct xe_device *xe = arg;
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+	pf_delete_profiles(xe);
+}
+
+/**
+ * xe_sriov_pf_profiles_init() - Initialize VGPU Profile Manager.
+ * @xe: the PF &xe_device
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_sriov_pf_profiles_init(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	INIT_LIST_HEAD(&xe->sriov.pf.profiles.profiles);
+
+	return drmm_add_action_or_reset(&xe->drm, action_pf_profiles_fini, xe);
+}
+
+/**
+ * xe_sriov_pf_profiles_enum_locked() - Enumerate available VGPU profiles.
+ * @xe: the PF &xe_device
+ * @names: array where to store VGPU profile names
+ * @size: size of the @names array
+ *
+ * Only up to @size names will be stored in the @names array.
+ * Note: The caller must hold the master PF mutex.
+ *
+ * Return: number of the available VGPU profiles.
+ */
+size_t xe_sriov_pf_profiles_enum_locked(struct xe_device *xe, const char *names[], size_t size)
+{
+	const struct list_head *head = &xe->sriov.pf.profiles.profiles;
+	struct xe_vgpu_profile *profile;
+	size_t ret = 0;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	list_for_each_entry(profile, head, link) {
+		if (ret < size)
+			names[ret] = profile->name;
+		ret++;
+	}
+
+	return ret;
+}
+
+/**
+ * xe_sriov_pf_profiles_find_locked() - Find the VGPU profile.
+ * @xe: the PF &xe_device
+ * @name: name of the VGPU profile to find
+ *
+ * Note: The caller must hold the master PF mutex.
+ *
+ * Return: the VGPU Profile definition or NULL if not found.
+ */
+const struct xe_vgpu_profile *xe_sriov_pf_profiles_find_locked(struct xe_device *xe,
+							       const char *name)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	return find_profile(&xe->sriov.pf.profiles.profiles, name);
+}
+
+static void vgpu_profile_print(const struct xe_vgpu_profile *profile,
+			       struct drm_printer *p)
+{
+	unsigned int n;
+
+	drm_printf(p, "Name: %s\n", profile->name);
+	drm_printf(p, "Description: %s\n",
+		   profile->desc && *profile->desc ? profile->desc : "(none)");
+	drm_puts(p, "Device IDs:");
+	for (n = 0; n < profile->num_devids; n++)
+		drm_printf(p, " %#06x", profile->devids[n]);
+	drm_puts(p, "\n");
+	drm_printf(p, "Number of VFs: %u\n", profile->num_vfs);
+	drm_printf(p, "PF configuration: EQ %u%s, PT %u%s, PRIORITY %u%s\n",
+		   profile->pf.eq, xe_sriov_pf_exec_quantum_unit(profile->pf.eq),
+		   profile->pf.pt, xe_sriov_pf_preempt_timeout_unit(profile->pf.pt),
+		   profile->pf.priority, xe_sriov_pf_sched_priority_unit(profile->pf.priority));
+	drm_printf(p, "VF configuration: EQ %u%s, PT %u%s, PRIORITY %u%s\n",
+		   profile->vf.eq, xe_sriov_pf_exec_quantum_unit(profile->vf.eq),
+		   profile->vf.pt, xe_sriov_pf_preempt_timeout_unit(profile->vf.pt),
+		   profile->vf.priority, xe_sriov_pf_sched_priority_unit(profile->vf.priority));
+	drm_printf(p, "VF resources: CTXs %u, DBs %u, GGTT %llu%s, VRAM %llu%s\n",
+		   profile->vf.num_ctxs,
+		   profile->vf.num_dbs,
+		   profile->vf.ggtt_size / SZ_1K,
+		   profile->vf.ggtt_size ? "KiB per tile" : "(invalid)",
+		   profile->vf.vram_size / SZ_1M,
+		   profile->vf.vram_size ? "MiB total" : "(none)");
+}
+
+/**
+ * xe_sriov_pf_profiles_print() - Print details about available profiles.
+ * @xe: the PF &xe_device
+ * @p: the &drm_printer
+ *
+ * This function is for PF use only.
+ */
+void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p)
+{
+	const struct list_head *head = &xe->sriov.pf.profiles.profiles;
+	struct xe_vgpu_profile *profile;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	drm_printf(p, "Number of profiles: %u\n", pf_num_profiles(xe));
+	list_for_each_entry(profile, head, link) {
+		drm_puts(p, "----\n");
+		vgpu_profile_print(profile, p);
+	}
+}
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
new file mode 100644
index 0000000000000..680c584f9ff4d
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef _XE_SRIOV_PF_PROFILES_H_
+#define _XE_SRIOV_PF_PROFILES_H_
+
+#include <linux/types.h>
+
+struct drm_printer;
+struct xe_device;
+struct xe_vgpu_profile;
+
+int xe_sriov_pf_profiles_init(struct xe_device *xe);
+void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p);
+
+size_t xe_sriov_pf_profiles_enum_locked(struct xe_device *xe, const char *names[], size_t size);
+const struct xe_vgpu_profile *xe_sriov_pf_profiles_find_locked(struct xe_device *xe,
+							       const char *name);
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
new file mode 100644
index 0000000000000..77cdcf85e5222
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
@@ -0,0 +1,73 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef _XE_SRIOV_PF_PROFILES_TYPES_H_
+#define _XE_SRIOV_PF_PROFILES_TYPES_H_
+
+#include <linux/types.h>
+
+/**
+ * struct xe_vgpu_profile - VGPU Profile definition
+ */
+struct xe_vgpu_profile {
+	/** @name: short name of the profile, can't contain spaces */
+	char *name;
+
+	/** @desc: full description of this profile */
+	char *desc;
+
+	/** @devids: PCI device IDs of the PF for which this profile is applicable */
+	u16 *devids;
+
+	/** @num_devids: number of entries in @devids */
+	unsigned int num_devids;
+
+	/** @num_vfs: number of VFs supported by this profile */
+	u16 num_vfs;
+
+	/** @pf: VGPU PF config */
+	struct xe_vgpu_pf_config {
+		/** @pf.eq: PF execution quantum */
+		u32 eq;
+		/** @pf.pt: PF preemption timeout */
+		u32 pt;
+		/** @pf.priority: PF scheduling priority */
+		u32 priority;
+	} pf;
+
+	/** @vf: VGPU VFs config */
+	struct xe_vgpu_vf_config {
+		/** @vf.eq: execution quantum assigned for each VF */
+		u32 eq;
+		/** @vf.pt: preemption timeout assigned for each VF */
+		u32 pt;
+		/** @vf.priority: scheduling priority assigned for each VF */
+		u32 priority;
+		/** @vf.ggtt_size: GGTT size assigned per VF on each tile */
+		u64 ggtt_size;
+		/**
+		 * @vf.vram_size: total VRAM size (if applicable) assigned per VF,
+		 * split evenly between tiles
+		 */
+		u64 vram_size;
+		/** @vf.num_ctxs: number of GuC context IDs assigned per VF */
+		u32 num_ctxs;
+		/** @vf.num_dbs: number of GuC doorbells IDs assigned per VF */
+		u32 num_dbs;
+	} vf;
+
+	/** @link: list link */
+	struct list_head link;
+};
+
+/**
+ * struct xe_sriov_pf_profiles - PF VGPU profiles management
+ */
+struct xe_sriov_pf_profiles {
+	/** @profiles: list of known VGPU profiles */
+	struct list_head profiles;
+};
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_types.h
index b0253e1ae5da4..b9a780ea4960d 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_types.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_types.h
@@ -11,6 +11,7 @@
 
 #include "xe_guard.h"
 #include "xe_sriov_pf_migration_types.h"
+#include "xe_sriov_pf_profiles_types.h"
 #include "xe_sriov_pf_provision_types.h"
 #include "xe_sriov_pf_service_types.h"
 
@@ -48,6 +49,9 @@ struct xe_device_pf {
 	/** @master_lock: protects all VFs configurations across GTs */
 	struct mutex master_lock;
 
+	/** @profiles: VGPU profiles management. */
+	struct xe_sriov_pf_profiles profiles;
+
 	/** @provision: device level provisioning data. */
 	struct xe_sriov_pf_provision provision;
 
-- 
2.34.1

