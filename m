Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0845606A686
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bDdl2Pai
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85E5710E988;
	Fri, 11 Dec 2026 12:58:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D8A710E988
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 12:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796993909; x=1828529909;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=sdOYQc1fxlJ8oOwannOJILkxx6hqKm45QjA7soTToqo=;
 b=bDdl2PailKZ6Ics+i5HQnAvUhn6TUwA/3CYHa9j6bcz6OJcRjR0bmwJf
 hGgH/SVKpjOrDNI+YSDxjFKRVD/z1EUW+4AFKDdrYhkSPlQIa7Z5MsAOW
 xwd4lbVO80uAhWvcAoOyoDFNe2B6hNUyn53dmwcM89O4cf3VPUtVxRVei
 DLmxFqLsanDpNTs9wfuiA+VnLOJvAcsF1vlXApuj9P35hI822gwNru7ci
 B7s/lQ9o5ZIw493mrbmU39Vpme/Ke+8aeFzTgGhuWkM+s38gVOb4jGWrN
 sFvfMNMIXuADDgxNRt0MZpFo2YaScQAsEGEGKHQzObQx8aHVj1XY7zn9s Q==;
X-CSE-ConnectionGUID: 93k25YYwSXKd3MUbfmxlng==
X-CSE-MsgGUID: z7NqkyOJThaOoxXSNqZblw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5919566"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5919566"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:29 -0800
X-CSE-ConnectionGUID: t0hxyvTnQRuMtfEM6/aA6w==
X-CSE-MsgGUID: dcX/D5UNSoqcQjNIFXGhsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16409454"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:28 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:27 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:58:27 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.57) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NaZKp0BKZY5mnXfwoIs6ltgQeFuXNLbFjIUUsdbJdZOAbLjHO9vklbUAUwGmL2J7WY51O21Pdgqo6LWUIJ14HafmS5rR3EPJzjgbd4TEASWxta0DtPZdMKaLgyV7VgeLQyOEO/lPrvQOgBdWCdilfl6P1qKzzb88ReVSPVqJRIhkzT8TpF6+y4e5gDgGjC+vNph/5XUIN0xcEyi3C7SLNPTLRXQfI08e4KBZ9GbkNIcwln8I3VDXTjloeaTIUHLey/w6qFCUT3HYT2aDlRwlRa+XbfD2kWY5YaDXZnXG6PZEgQdXhkJUmipHyte/AjjNMnmn3ct4ZcTLnAYLcRs+Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sdOYQc1fxlJ8oOwannOJILkxx6hqKm45QjA7soTToqo=;
 b=PKb66WfE7bIe91zHekndf77Ly98iCPiOgShILb0tgtNdUgtxDpZ9pyL6sJu4WgyjX8gF9GYDJpBC/obPhoRMGO+3CI4vOzOYwfz80ESnRVdJIoZw2xAgzfpbjgDDCHhBybWhDj6PBi6Lf2B5io/Sn9zkbqsPL8Kh68Uxs7JCFMi7LDX/aIoArNs1Wn5ulKFxRIY5TPpxbUHB1WpDfg68u0csDTHq4GwqXuHGH3mp/gKwwZsb2OugOccBVkbJuRweOmUGgC6Yvogge/mTrNqurDcy/pH2JApLIbFFFqLZOnQ+m49f392Sp3vmc0omLjlIX1v/zhkhUJSoNubxp9lfkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:58:24 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:58:24 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Subject: [PATCH v2 4/4] drm/xe/pf: Explicitly use shareable GuC doorbells for
 VFs provisioning
Date: Fri, 11 Dec 2026 13:57:48 +0100
Message-Id: <20261211125748.1342035-5-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
References: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0060.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:469::18) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 19013352-67f2-44e5-953d-08df57867123
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261021123027099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: qnVw9uG5Dvys0AuVJZr7fIEtmMipus5qyUxLSK/KU4sR8ym8qV7DwehOOEEIClF68tFCvMM7AcnbNOpRv5djkjXweAezhsEg2BvBRqCz7xmu8gRu3vgX6xZ3PI/O5LzvgFvVrxdymzZQ9pBfRqVvcdtPkPrSJw7ko3KGjYhzpOQsmR8iYW4gV9OiT0lo3ex4Q1Te+DiYge/kJJggNZ+IShCNwoF4KFMgLPGAZWWeebfz3QQSZOPwbTwbphngKA3tBUUx4TG+4gOZdzh6uWeXMRbuxamA2Yktpxrk0Ab2r18IdGDyRgbSLdH/+J16XkdDiwf3FKBA+1oQKuRfoumycaKgeHL1SxRkoBophql+kP5sKO4INvFOLtZ1KJeqNJzX5p6ZGiO5beefc7OlgDNz577fT+zT2xPwBMtdKePbbXBi1i21HKI8JKQEEPv5EI6vtWuwqkJXoEOefRWjqqHHd+zkEwXKJ3xL0j+LXp22/uY5DSF8bYlqwY2uKyk5HJnGKg4e/um3usEfBBbtw906YgksGTRavTMxqrvf76RL4STNY2yiaA4Qu39cTZIshYYmtccbnV5d1DsNC+nuXIY1IkeSTOvrGx51pHZEKqseSjLJGh70jORIg7s2NI4vkikHTOBbS3fk6Vq+bvyxTtRVww1eQzANix8SSZjX0C1WkXw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUtjTDFoS0dwVEphTVVmenc0SE5STzBhaFNPdlBNNWRLRm9xTTRuY1JPd2Jn?=
 =?utf-8?B?QUg1bmY3RDNCSk90Yyt5LzdPaXFYNXAyUUdzYVBPUUI5cTR1YXJzVThNZTcw?=
 =?utf-8?B?T21PSHhHbVQrTjlJUWVtL1hnVGhiNmg0T2JKR3cvYTc5MkdQd3d0Q3VlUUxo?=
 =?utf-8?B?T0szdUtHWlovQTVCVFVoRUt6U1ZqUTVxK2hpN05uSFBISlgyM1RyclVibEN2?=
 =?utf-8?B?UTBuQUdObzJ6WFArTmJEZUpGMWlvOTZWdGdCOGFtdmpXSWpGWHZFaEowM3Nz?=
 =?utf-8?B?MjllSy9udDNEUlBlQjg0WWYzUlliZ0dDRTZ4V1ltVlJsTDFheUxhKzRnZVZ5?=
 =?utf-8?B?TU5kUWJ2V1c1SUhFRGJZYThXaUNuMk1xTmluRFZ1RXcvUUJoWE0xbUdTemVz?=
 =?utf-8?B?VkgzUkNVT3Q0WTlWdEVmQkhveTBjbG5iODZSWi82b0F6NXZpS0hQRkdKR2N6?=
 =?utf-8?B?bkF3ODJUOXdzL3VaZ002MlBjSVkyMEJPSGVRRTJkMS85dytPb0FzVkkzYkhv?=
 =?utf-8?B?bjRYandpYkZnQUJNeko1bzYvZEJxdWU1VEtMSkhQUzUrcXZwaGVaQWI2eUxX?=
 =?utf-8?B?RVRCL1F2SXhaNUtoZlc4SEVYdm1TUE55SGJnQnJWUHFsRXY4NGRLei9CdXhP?=
 =?utf-8?B?cW9vTGY5Zk5kNjJSdnhpL3dobi9UZ3lxS0pJY01SbW4xSk5GL3J3bFY1YWF4?=
 =?utf-8?B?NWJjUXVZOGhEQmZML2NIQkJTelV1WjZQejBERHg5Z3FMcUJMOGlObjl4L01m?=
 =?utf-8?B?N1RTU0U4azhJV3FHNHJSYy9OODgyaUVvVEpSUU1pdUJXdE8ybWxNZ1RBUU51?=
 =?utf-8?B?MEJXdlJJZEplb1ZUa3BRYUdsMmcyY0Rwb3l6eFZWMklBU0svSVRFZ21jK0Rp?=
 =?utf-8?B?eE5ZL1A3YVltS0JpOUlFbjgwbnlEUzJQOXVWRUlsQnY3dllFczJTbXpZR1F3?=
 =?utf-8?B?YW95SENoWm8rYnlYVitLK3pVUFE0bFlzdGVpc0JrWUZxU2t2a0N0L3N5K1dI?=
 =?utf-8?B?UE4xSXJub1VyK25ObEtNbXdSSlV4Tjh5SnAwY05CbHZuNjF6NnlRL3pibzVh?=
 =?utf-8?B?dkZqTlc4ZytyMys5WW13OE03ZGhsNEFvaTBVUDBxT1VGUHhONlJKSzI2RmpV?=
 =?utf-8?B?YlU0Wjg0Wm9QTy9qeFc5K3NqSFJvMWZHdFRKMHpHVkpJVjNGNnk0Zko2UVZv?=
 =?utf-8?B?UVEvS2pnM3MrQzFtdHJCRkUzVUZSdThLMzdISUJIMGk4Qi93VHdCTXBYQ09J?=
 =?utf-8?B?YWRaRGZCMldHVXZyTzdlblFJVVI3c0ZsRjZMNTQ5d0Jia1BWdTdTZWZoS3Qv?=
 =?utf-8?B?Z2dDZDVHL3dURzRiRjBzcGZoNUtHaHJGR0dzVWZ4ZDR2d0k4clFSNnJQd3Y3?=
 =?utf-8?B?TlFPcCsxVjNsbUx1RWo2SmhScXBYeDdiSC85eFg1TlhkVnkwZmdxVE5tWTZG?=
 =?utf-8?B?amxScHhPYlFJTkpZblJRZDQrR0E5d0lTZWdneWtFTU5XdlBqajE3TUZOM1NZ?=
 =?utf-8?B?cTdOSzRUdmdLMmt1VXVEOUVpSTZnYVBtODRNcVFnOFpzK0gvR0pUV1VhaXYw?=
 =?utf-8?B?cVo3SkJkSWhlOUlmSDZYblFja0xWM2F1N1hrYXNFaGVybmliU1ZYdW9jdEJ1?=
 =?utf-8?B?TFZJWEpnZ1ppZlBBeStRZzNobkErZEVqUU1CcDk0aHo0UnlMS01KWEdmV045?=
 =?utf-8?B?RmVqN3F5UGlsd1ZBbEl1bWV2VU1PemI3WERudGd3YW9mNUR0TUhQWVI0WEJT?=
 =?utf-8?B?cE00TUEvZVg5TllMMGlUdmN3UllmblhERjVaTFcwczJHQTZkL1BjVnZ0clc5?=
 =?utf-8?B?eEdYVkErRlF3N3ZuZk5JMENrT1FtUzV2Qzc4WENickFCbDVXSGliRm9WM0x0?=
 =?utf-8?B?MFVkSEN4ODF0V2ZCb1I3YTRQdWx1ZGNnRDhTemRKV3ZQQU5uRW1oRG5Ea3hp?=
 =?utf-8?B?bEpSbVZVeDVUSk1RM2hoa05RZE93bFNqbDZGbHZmMExSRnFjSTJWSjZkVEVV?=
 =?utf-8?B?K1EyVy9Ub3hQaFl4N0FuM2xGdU1yY2UxcHc5V2pXV1llS09zdE45NER4Uklt?=
 =?utf-8?B?bjBmOXBNRng1aVFMeHE0RHdxM0JvQmw1L01iM2FkclVPdm1EcnRMTTM1NzNL?=
 =?utf-8?B?SjBtbWRXR3BhcUplMkhSVDM5ck1Ld3l0K2RwUWFwd2dmdFNaVmkzS3ROWkRt?=
 =?utf-8?B?TU1GU1g4RStQU3dxZHVTcHNkRlhPc2U4SGNrdmY4NVl2aG4yZVpxS2JLd2VB?=
 =?utf-8?B?RWV2cFFoZlk1b2JCdHJwVURDd01kVVpudWxiS2JyZnFMVHdaRk0zRktVdktX?=
 =?utf-8?B?TCt0cFc1MEs5OWs4Z2Z0bjVMby9hMTNPWVIzWm5jNDcrVjZOclVYeWt1ZDlI?=
 =?utf-8?Q?ryX4OgtDGXh1AnMM=3D?=
X-Exchange-RoutingPolicyChecked: BmvL9EBc1gpGsjbQdsCV9Wmbus6+wsEspTWxRYoNiO2LfsNLLryGbKxrjHvR/bfQe4kFLlba8welON7vVOAzTu9DxlK73g2ZEjNrHatCdOxwiJPbpT7r8my9zVz0tOZrF31tEl9dSlBNb8QudSGQqdAKrn8AaWDMYp0JsmlPDZ8sri/htIZFfyvdCGkjRkDytzOnsOwHGx4Vf7Ge4WZedv0mJ7754uahHjYew6GWDnxrd5Q/eGV1MgeyhEWuX/b3/9rSGPzNrX53Ev0Vx827JVPxDZXavjYPtQuiB4Zwq07RqJy8UBpC6FL4q+mMx+Cg+9pLjUxk2dEog7Q4XPT/5w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 19013352-67f2-44e5-953d-08df57867123
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:58:24.7905 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZwIHavI1vrq3dCzeIUAokFJ3yLF5mT5OJ2BsRBiUxzw9NmWlJIabTrMXsuu3DZ8TMyLWymTZ2wHx6wdpMTMhcdXLCMcEd139vg0Tke4aVhw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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

Switch PF VF-doorbells provisioning to explicitly reserve and release
doorbells from the dedicated shareable pool. Note that shareable
doorbells are now reserved starting from the end of the pool, the same
way as GuC context IDs, leaving the lower doorbells for the PF use.

Also, let's remove the legacy GuC doorbells reservation API now that all
VFs provisioning paths use the shareable helpers.

Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
---
 .../xe/tests/xe_gt_sriov_pf_config_kunit.c    |  4 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 25 ++++--
 drivers/gpu/drm/xe/xe_guc_db_mgr.c            | 90 -------------------
 drivers/gpu/drm/xe/xe_guc_db_mgr.h            |  6 --
 4 files changed, 20 insertions(+), 105 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_gt_sriov_pf_config_kunit.c b/drivers/gpu/drm/xe/tests/xe_gt_sriov_pf_config_kunit.c
index 4d72411cd570c..77e587f5b4af6 100644
--- a/drivers/gpu/drm/xe/tests/xe_gt_sriov_pf_config_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_gt_sriov_pf_config_kunit.c
@@ -68,6 +68,7 @@ static int pf_gt_config_test_init(struct kunit *test)
 		.graphics_verx100 = 2001,
 	};
 	struct xe_vram_region *vram;
+	struct xe_guc_db_mgr *dbm;
 	struct xe_guc_id_mgr *idm;
 	struct xe_device *xe;
 	struct xe_gt *gt;
@@ -107,6 +108,9 @@ static int pf_gt_config_test_init(struct kunit *test)
 	mutex_init(&gt->uc.guc.submission_state.lock);
 	KUNIT_ASSERT_EQ(test, xe_guc_id_mgr_init_shared(idm), 0);
 
+	dbm = &gt->uc.guc.dbm;
+	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init_shared(dbm), 0);
+
 	/* more sanity checks */
 	KUNIT_EXPECT_EQ(test, GUC_ID_MAX + 1, SZ_64K);
 	KUNIT_EXPECT_EQ(test, GUC_NUM_DOORBELLS, SZ_256);
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 2a432e52ae5e9..2841fb96ecfbe 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -1278,7 +1278,7 @@ static int pf_set_spare_dbs(struct xe_gt *gt, u32 spare)
 	xe_gt_assert(gt, IS_SRIOV_PF(gt_to_xe(gt)));
 	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
 
-	if (spare > GUC_NUM_DOORBELLS)
+	if (spare > xe_guc_db_mgr_max_shareable(&gt->uc.guc.dbm))
 		return -EINVAL;
 
 	if (spare && spare < pf_get_min_spare_dbs(gt))
@@ -1294,7 +1294,7 @@ static int pf_reserve_dbs(struct xe_gt *gt, u32 num)
 	struct xe_guc_db_mgr *dbm = &gt->uc.guc.dbm;
 	unsigned int spare = pf_get_spare_dbs(gt);
 
-	return xe_guc_db_mgr_reserve_range(dbm, num, spare);
+	return xe_guc_db_mgr_reserve_shareable(dbm, num, spare);
 }
 
 static void pf_release_dbs(struct xe_gt *gt, u32 start, u32 num)
@@ -1302,7 +1302,7 @@ static void pf_release_dbs(struct xe_gt *gt, u32 start, u32 num)
 	struct xe_guc_db_mgr *dbm = &gt->uc.guc.dbm;
 
 	if (num)
-		xe_guc_db_mgr_release_range(dbm, start, num);
+		xe_gt_WARN_ON(gt, xe_guc_db_mgr_release_shareable(dbm, start, num));
 }
 
 static void pf_release_config_dbs(struct xe_gt *gt, struct xe_gt_sriov_config *config)
@@ -1321,7 +1321,7 @@ static int pf_provision_vf_dbs(struct xe_gt *gt, unsigned int vfid, u32 num_dbs)
 
 	xe_gt_assert(gt, vfid);
 
-	if (num_dbs > GUC_NUM_DOORBELLS)
+	if (num_dbs > xe_guc_db_mgr_max_shareable(&gt->uc.guc.dbm))
 		return -EINVAL;
 
 	if (config->num_dbs) {
@@ -1475,27 +1475,34 @@ int xe_gt_sriov_pf_config_bulk_set_dbs(struct xe_gt *gt, unsigned int vfid,
 
 static u32 pf_profile_fair_dbs(struct xe_gt *gt, unsigned int num_vfs)
 {
+	u32 max_shareable = xe_guc_db_mgr_max_shareable(&gt->uc.guc.dbm);
 	bool admin_only_pf = xe_sriov_pf_admin_only(gt_to_xe(gt));
 
 	/* XXX: preliminary */
 	if (admin_only_pf && num_vfs == 1)
-		return GUC_NUM_DOORBELLS - SZ_16;
+		return max_shareable > SZ_16 ? max_shareable - SZ_16 : 0;
 
-	return rounddown_pow_of_two(GUC_NUM_DOORBELLS / (num_vfs + 1));
+	return rounddown_pow_of_two(max_shareable / (num_vfs + 1));
 }
 
 static u32 pf_estimate_fair_dbs(struct xe_gt *gt, unsigned int num_vfs)
 {
 	struct xe_guc_db_mgr *dbm = &gt->uc.guc.dbm;
+	u32 max_shareable = xe_guc_db_mgr_max_shareable(dbm);
 	u32 spare = pf_get_spare_dbs(gt);
-	u32 fair = (GUC_NUM_DOORBELLS - spare) / num_vfs;
+	u32 fair;
 	int ret;
 
+	if (max_shareable <= spare)
+		return 0;
+
+	fair = (max_shareable - spare) / num_vfs;
+
 	for (; fair; --fair) {
-		ret = xe_guc_db_mgr_reserve_range(dbm, fair * num_vfs, spare);
+		ret = xe_guc_db_mgr_reserve_shareable(dbm, fair * num_vfs, spare);
 		if (ret < 0)
 			continue;
-		xe_guc_db_mgr_release_range(dbm, ret, fair * num_vfs);
+		xe_gt_WARN_ON(gt, xe_guc_db_mgr_release_shareable(dbm, ret, fair * num_vfs));
 		break;
 	}
 
diff --git a/drivers/gpu/drm/xe/xe_guc_db_mgr.c b/drivers/gpu/drm/xe/xe_guc_db_mgr.c
index 7da37e838957b..c2cc63bc5f075 100644
--- a/drivers/gpu/drm/xe/xe_guc_db_mgr.c
+++ b/drivers/gpu/drm/xe/xe_guc_db_mgr.c
@@ -258,36 +258,6 @@ static int dbm_reserve_chunk_shareable_locked(struct xe_guc_db_mgr *dbm, unsigne
 	return id;
 }
 
-static int dbm_reserve_chunk_locked(struct xe_guc_db_mgr *dbm,
-				    unsigned int count, unsigned int spare)
-{
-	unsigned int total = dbm_total(dbm);
-	int index;
-
-	dbm_assert(dbm, count);
-	dbm_assert(dbm, count <= GUC_NUM_DOORBELLS);
-	lockdep_assert_held(dbm_mutex(dbm));
-
-	if (!total)
-		return -ENODATA;
-
-	if (spare) {
-		int err;
-
-		err = dbm_check_quota(bitmap_weight(dbm->bitmap, total), count, spare, total);
-		if (err)
-			return err;
-	}
-
-	index = bitmap_find_next_zero_area(dbm->bitmap, total, 0, count, 0);
-	if (index >= total)
-		return -ENOSPC;
-
-	bitmap_set(dbm->bitmap, index, count);
-
-	return index;
-}
-
 static void dbm_release_chunk_locked(struct xe_guc_db_mgr *dbm,
 				     unsigned int start, unsigned int count)
 {
@@ -364,66 +334,6 @@ int xe_guc_db_mgr_release_shareable(struct xe_guc_db_mgr *dbm, unsigned int id,
 						 dbm_shareable_start(dbm), dbm_total(dbm));
 }
 
-/**
- * xe_guc_db_mgr_reserve_id_locked() - Reserve a single GuC Doorbell ID.
- * @dbm: the &xe_guc_db_mgr
- *
- * This function expects that submission lock is already taken.
- *
- * Return: ID of the allocated GuC doorbell or a negative error code on failure.
- */
-int xe_guc_db_mgr_reserve_id_locked(struct xe_guc_db_mgr *dbm)
-{
-	return dbm_reserve_chunk_locked(dbm, 1, 0);
-}
-
-/**
- * xe_guc_db_mgr_release_id_locked() - Release a single GuC Doorbell ID.
- * @dbm: the &xe_guc_db_mgr
- * @id: the GuC Doorbell ID to release
- *
- * This function expects that submission lock is already taken.
- */
-void xe_guc_db_mgr_release_id_locked(struct xe_guc_db_mgr *dbm, unsigned int id)
-{
-	return dbm_release_chunk_locked(dbm, id, 1);
-}
-
-/**
- * xe_guc_db_mgr_reserve_range() - Reserve a range of GuC Doorbell IDs.
- * @dbm: the &xe_guc_db_mgr
- * @count: number of GuC doorbell IDs to reserve
- * @spare: number of GuC doorbell IDs to keep available
- *
- * This function is dedicated for the for use by the PF which expects that
- * allocated range for the VF will be contiguous and that there will be at
- * least &spare IDs still available for the PF use after this reservation.
- *
- * Return: starting ID of the allocated GuC doorbell ID range or
- *         a negative error code on failure.
- */
-int xe_guc_db_mgr_reserve_range(struct xe_guc_db_mgr *dbm,
-				unsigned int count, unsigned int spare)
-{
-	guard(mutex)(dbm_mutex(dbm));
-
-	return dbm_reserve_chunk_locked(dbm, count, spare);
-}
-
-/**
- * xe_guc_db_mgr_release_range() - Release a range of Doorbell IDs.
- * @dbm: the &xe_guc_db_mgr
- * @start: the starting ID of GuC doorbell ID range to release
- * @count: number of GuC doorbell IDs to release
- */
-void xe_guc_db_mgr_release_range(struct xe_guc_db_mgr *dbm,
-				 unsigned int start, unsigned int count)
-{
-	guard(mutex)(dbm_mutex(dbm));
-
-	dbm_release_chunk_locked(dbm, start, count);
-}
-
 static void dbm_print_range_locked(struct xe_guc_db_mgr *dbm,
 				   struct drm_printer *p,
 				   int indent,
diff --git a/drivers/gpu/drm/xe/xe_guc_db_mgr.h b/drivers/gpu/drm/xe/xe_guc_db_mgr.h
index ca62c6b86b273..9df4fdbde0db6 100644
--- a/drivers/gpu/drm/xe/xe_guc_db_mgr.h
+++ b/drivers/gpu/drm/xe/xe_guc_db_mgr.h
@@ -28,12 +28,6 @@ int xe_guc_db_mgr_reserve_shareable(struct xe_guc_db_mgr *dbm, unsigned int coun
 int xe_guc_db_mgr_release_shareable(struct xe_guc_db_mgr *dbm, unsigned int id,
 				    unsigned int count);
 
-int xe_guc_db_mgr_reserve_id_locked(struct xe_guc_db_mgr *dbm);
-void xe_guc_db_mgr_release_id_locked(struct xe_guc_db_mgr *dbm, unsigned int id);
-
-int xe_guc_db_mgr_reserve_range(struct xe_guc_db_mgr *dbm, unsigned int count, unsigned int spare);
-void xe_guc_db_mgr_release_range(struct xe_guc_db_mgr *dbm, unsigned int start, unsigned int count);
-
 void xe_guc_db_mgr_print(struct xe_guc_db_mgr *dbm, struct drm_printer *p, int indent);
 
 #endif
-- 
2.34.1

