Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F9D606A338
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sv4TZqwT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 640C010F8E1;
	Tue,  8 Dec 2026 10:08:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C1B610F8EE
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724475; x=1828260475;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=QwmqLOgFfN69og2q98tqnmVVnLjcTsZ2+izvTMzrhBw=;
 b=Sv4TZqwTQhk4Gz9dfq5wv/riyPmtV5w66rZp9lVt7x/ZJRNFf2a//vlx
 3HeQNZjGvyi8l+wlWJxqgyko20ZDnOcyWd+TLdHvEUd4Ravym+UUSIh4Q
 VEupDsD46TKBnkjsBZQUTiiToxVB/XHW65X3I5FKmFa7N1PrYsSNBZ16T
 BhJzv/yQo+9RDYI8DhOUkd/FkcRTSYwCO8XwXQa72d+Qz0OWURT6yFMzE
 IonPoNprcyQ708ytq6vsDMa9iZ+Hlu8D3B0+AwGkDKpkmiQ8p7XqX71Xg
 MC+s2IshOb4jnm7uVLqNVF5jaVo/p8U0BFy2+Go7KefSb7sYLV2RJa50c g==;
X-CSE-ConnectionGUID: RJ06+UeSTT+Nhjxdbj9wHg==
X-CSE-MsgGUID: tuSidyhQSNa54cFUMCjNoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5739292"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5739292"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:55 -0800
X-CSE-ConnectionGUID: +jnOeHHwQISUkAa6DVoqmw==
X-CSE-MsgGUID: ISRA+UplS1y4OlogQVJTFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6406387"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:55 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:54 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:07:54 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.47) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=knFMTAGzXc0s1haN08RMxh2uObL7YavRCFfip3d2SDrfYDEc22ikTCnnnNczcAwQZqMZ2a2y/b52lamOHui/luApdjHy3ZqIqRPj+o7pCEBWCAJZ7HL+iiZl58qv6MJ29drEQLK6dPYfmGmCH3NDs9N6wz7YQL7lmABySgO1uBgPLBojfTzbo3/SBEizAmeRCjTlXdTlrOg8UOJYBsJcbIH0UsVQu2XN9IxsiGMTMSJIwDXRsAhUNVOq19x2KxJnn80Nc0XFwbF3495Rh7cMqAMIge9uNzlc/StW5RG/dLpPhmUVNIJzkYD/oyOmeZCQ3yK3r7xygN14tI/TjwEmXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QwmqLOgFfN69og2q98tqnmVVnLjcTsZ2+izvTMzrhBw=;
 b=LE0el62I9tb5RnqDBDFR7UTw7miPgPQ1IRz5mO9EyY6BubZONMoCvqHQKAHWqcxTiGMSZ1x+R288XOhp3LzzZsQ2kN6Xdym8EdeiJo5xJyJlNVIFWC1NxDc49YDE3q09d80IOAk0s1h/k5UIIWR3GvKIdwlLAxsNmh/POpCfB/e73Yk1Fwo4gsl4hj3EJ1LXABHB9xj/a02d+Qhrb4uEzkppNFZ8SHvN1iDSQ60JBodfDGcvCvwawmUodobBhiIdjeTM8oH5JPcHV/yOmdWt7LE5XuGKf32jibTuTbgjahOnAoESeT1ztu5c5S9zIGFIzHkh5Y4RssN8Y+woA0DrgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:07:51 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:51 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 06/12] drm/xe/pf: Reconfigure VFs using VGPU profile
Date: Tue,  8 Dec 2026 11:07:09 +0100
Message-Id: <20261208100715.967706-7-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0044.eurprd04.prod.outlook.com
 (2603:10a6:10:234::19) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e5d05a8-a934-4c57-41b1-08df55131e82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: QcxrTyNUgRu0ufNv0xvUdkWeK8KTvnwWfak46Ccp1EBvTbiIA5HE7NqIjqK0bA9INQUuc+sP+FALiU7BRJcpr/38yDEt8S9WEAhqrmh5IVydlJwe5KwVRbUMh9QOjNeUQkNnUfywf/1kzV+VB6CfzbSa4BJ26YJbwDID3rBgemZW+XFLYcr/ejV9i4hXib84Wi/+dtv8r5y+8S0AL3x66nHdUqVu/YDYlmMM8AATBbv+xxA7Y8dh1YJsGtjlt8JmRM+joZRDDwyy/G1V5baVUFJBxeRKnCvdjE+VsePEE5RtlNpWml3JA8nWrJKOHWEKD8g6xp2pyezVHSga8Z5UUbxsmq5nAZbu9KE9CWLZeWw5dQjgVtg/lqzkWTRi0W6bzHU6H6AjKJl815ICQhAHNLKAQ2R717qm26fdSOn4Nz0dpXLRA/ePfTO23Kk1vil5+DaotMFnl8WlEyk7CDt+J0jk7+DYU8ZS2FPDQesfJXN1n3Ob5F6aFzbJtdi8i3ivMRs0HEq2kj2kDYPmg3S47+uQ8d4s+Ud3TsLfn2vjVYiTda090g2ylWevOYxJ8Ee53zAtF/w+NLoICMvT+KOEfKXg3X8vEmZwMJA9aMGe5iUh0w1f36qGqRPqfvFgR1l1Uy2wCp2mt//hZWEVaefUSSSIeeIa0S18f+M60ZtgQ3U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M3h4OWZyaytUMDNyd21uTXNRZS8zaHhtSGZVWFc2REVSWUkrVzZiaTcveWhW?=
 =?utf-8?B?S0YrVEExNWFJamNGVktsMGVGa0ptWHg4R3JKYW9MTWlBWHRmRDVJZEZ6YjFY?=
 =?utf-8?B?UGswcWtHbVZYZWQvQ1lST1FrbmtOMDVseS9Gay8vTjJnMmVvcEU2cCtLK2xl?=
 =?utf-8?B?ZGZxUmNlbUN5NGxBYlE0SFhpeFkvNjZuejB2NnV0VXg3TmtqMG55Z25TdVVK?=
 =?utf-8?B?cnAxZ2wrLzViTEs5aEQyd05FbHpXdjNKZklQeDVhQ0RaSU84OVppcHdGZTkr?=
 =?utf-8?B?U1pOVGhDaWdRaFBCMXQxL2VTTUFpbVRUclVwdHYwaUdkT2c0VmZYeWQvRmYr?=
 =?utf-8?B?My9qbmsxU3dkM0FiT3N0ZVQ0TlllOFM1ZFdhQW9aeUdmWkNDc29rOHRlSEF3?=
 =?utf-8?B?SVF6SGdxaXRZVUZQcG1zRXE1dEpVOHpQSVUxdnllcDVNWG5saWtOMHI2Ynpz?=
 =?utf-8?B?dXllMDNrOTBTbThhVlJIK0JHTytpU2h2cDJzWWluY09IU2xIZm9yL0szZzVG?=
 =?utf-8?B?SHBaRDZpUlFFK0h3eXBOb1JLS2k3YVQrdnlmNGR4MkN6RG5NdDdza0ZlUVlW?=
 =?utf-8?B?VlhEbjNjRnFhdUpKaEVsOTZYdzV1SEdUZG4yWisyS2JDY25wVUN0czl2NXlG?=
 =?utf-8?B?MGR4R3VIbG1oLzJJQWJjZHVMQk8zdVpGTFo4SEljU240YUkrTG0rcUJYVmtw?=
 =?utf-8?B?T0w3cUlabmg2dE5ROFVFZld0OVJnM29RbHl5SDY5Y1FrSFlRaFhvWS93WnFa?=
 =?utf-8?B?a3IrUGpqOTh0cnhlL3JGaEswTkpoQ2szajFvZ3JoaHYrUFUyNy91K1hSWkpy?=
 =?utf-8?B?TXhDOTg5ZnUwVWpQUjBrMnRBejFGSnRHekQ2R2pDTEhOSjF5RHZSYVh3WDhM?=
 =?utf-8?B?eHZsUFYyYTFvQlA5cC96N3JsSnpqdGFLSjB4eVlqQ1YvRXJuaVgrWmc1a1BU?=
 =?utf-8?B?SHJod1JtcDAzbG9yNFRsdGo4em56ek5lQ0FGZG80MktaeHF5NEdBMEdyU0RM?=
 =?utf-8?B?cXdkaTdYd1pubkpQTTJXeUNXMkZlaXo3OFBmZThnNFpUZU9EVTJ3S2pPRnJB?=
 =?utf-8?B?UnMycWh6VDBtNHNKV08zOVVKUVdZTWRBRENTbUdpQ2ptL2d0UnZ4cUFHR2VY?=
 =?utf-8?B?SVVhemxhRkRQdnRwLzBuWXp6ZENqZkorQmJ4SFlucTJVRHZHSlJxbkJpakV4?=
 =?utf-8?B?QURnaXRyTEZSOVBaYVpCeE5jejhsTkxXYnpUbHZxQjRvWWd4bmxMWGlzejhG?=
 =?utf-8?B?ZXVjQnZBejJncldjVFc0VmJSSXNOYmUwZ1M1VEZWWDdTa1czQkM4Skx4WDYy?=
 =?utf-8?B?STZmVkN5UGQvMEFqK2tSaUtUOFFRYk90NDhwOWQ0Y3hNUkppZGZvenhPZjJp?=
 =?utf-8?B?dVJPQ2RnckZuT2hJbTBVQVFpSTFKV2x0SGkyRXVmRi9ENnRkN3NER0VFSVJ5?=
 =?utf-8?B?THVQaGU3MkVSeW5XTTJZSG1yMkt6VXA3czJ0UUtuUEpaZUxicFI5cm9CMG5k?=
 =?utf-8?B?dVZZTHBHTXVnMys4NEdJS2hSRlV1NmpldEgrbjkxZiszUy83KzdwcVJQZHBY?=
 =?utf-8?B?YlpMbEJDeHE1aElXYXBJdEFFTWQxc2VOekFlVEtkK3FpYjEwSmY1UDMvVGMz?=
 =?utf-8?B?b0s4MG5qanhsQTBGUjFHMGxJY2NWd3FVOE93V3JGWVNpVGpIQVllYTdVMXh6?=
 =?utf-8?B?RW5BTGt0cVFVRWJoNjlraGUrMUN6a2s4SFJKMDFxWmVrWmQ1bEZwaU5OeUNy?=
 =?utf-8?B?VVJqOEpiTjJ2RUw1YlE2ZngwS1UwVmhtaDFEcFFKTWo0c2lwT2MzVE50emlt?=
 =?utf-8?B?TUxYRTQ3blpBWTBDbzFEUzhJdlh2RHBZWlByVW9kRDU0dGRHZTFVYkpQdFZz?=
 =?utf-8?B?RUZndFFZbUU0VENZUGpsZ0RIVDgvMFp5b3hwNkhMSXFSUmY1enJPYVcvZGJv?=
 =?utf-8?B?VENRUE5LbFJFOWNrdFdhREg0dU5aamcvL0t0d0ozMFpscDZmSVhMVHd3UVR5?=
 =?utf-8?B?WTVoQWgycmtRczF1TXoxcGxEeDZsZ0pjVWVoK2ZDaHlNamRFUW96RlRYdnRV?=
 =?utf-8?B?K2xSMGpDazI1ang0RUhQUnJHckFSUXBvNzVPTTltRW9lLzRab2xBWldGUWd3?=
 =?utf-8?B?KzZkTUFESCtXMTRaU1AyeEJrdkFLRGttSUJQcGJWb1Ivdm5JY0lIbWVHS3Bi?=
 =?utf-8?B?YWYyd3ltcWhlcmxsNFh2SkUvbitnMkhXS00wOFpkdmNIdWs5ekl1VUFST2V3?=
 =?utf-8?B?NTY1UjhYaTZOMndyY1FHMGNnWjk5TTZMKzdublRXcmlnQVo2Yzg5dXd0S082?=
 =?utf-8?B?Z3NZWGlpM00wcXh1UGdFT0xWeDV2aG5uZG10OExpczJsTDNHM2E0a1JTT1FX?=
 =?utf-8?Q?0aLwBpO8+IlIsDGI=3D?=
X-Exchange-RoutingPolicyChecked: iacCQ16EGDSjEDZKf7tN3DD7nDVx1w/oAyTO0RcoFjz2E73ylRjg9HMWJVgKcCaxJFLmra0Ttjen9Y53hmptmeh6ObUXM6fp+McR/go7aFMrLuHuoQmZf9bBEnubpW86vFWl5PsmTmXHKABAXJgsccwABoh1kh+eibUwiUU+jHX0/Ar4fNPRHl/GNZPK6awh5P/DpxgvoZrCf4hFL4xDHDwFZJ6FABqWV6xI+R0kquADdUgrylpQIeVN59RCPcK+G09rtwZga9o120DkxQzizo/Ffeo0wKZvpQIPha9aadvCG59Cc8xHjtz7R7/DeUa9HBmeyC6+arKPzjY4JPZzBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e5d05a8-a934-4c57-41b1-08df55131e82
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:07:51.5661 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uHMWskUwboNoC00MmsHEkjEsy6A6DcazVXhRg99YBlj8iOXj7o8Zp3SPSiBAnXEQ/H15/B68RdVvPuwUlb2W+/8histWBLcuJJaW+L8Dke8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB452602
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

Add a function that replaces the current SR-IOV configuration with
the one from the VGPU profile: it disables already enabled VFs,
provisions the PF and VFs using the profile and enables as many VFs
as the profile defines.

The reconfiguration is rejected before disabling any VFs if the VGPU
profile is unknown, or if any of the VFs is assigned, as we must not
disable VFs that are in use. If enabling the profile fails, the VFs
provisioning is reverted the same way as in the case of a failed VFs
enabling using sriov_numvfs. The profiles are held from the initial
check until the profile is used, so that they can't be replaced in
the meantime, once replacing them will be possible.

This function will be called from the sysfs and debugfs attributes,
which are removed during the driver unbind with the device lock held,
so like lock_device_hotplug_sysfs(), restart the syscall instead of
waiting for the device lock to avoid a deadlock.

v2: - don't allow switching to the auto mode while VFs are being enabled,
      as it would release just provisioned VFs resources (Sashiko)
    - don't mix goto with scoped_guard() in xe_pci_sriov_reconfigure()
      (Sashiko)
    - comment that the locking is the same as in sriov_numvfs_store()
      (Sashiko)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_pci_sriov.c             | 102 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_pci_sriov.h             |   8 ++
 drivers/gpu/drm/xe/xe_sriov_pf_helpers.h      |  14 +++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     |  37 +++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h     |   2 +
 .../gpu/drm/xe/xe_sriov_pf_profiles_types.h   |   3 +
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    |  22 +++-
 7 files changed, 184 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.c b/drivers/gpu/drm/xe/xe_pci_sriov.c
index b0cfa6e46d8b1..dd5dd89dfbd95 100644
--- a/drivers/gpu/drm/xe/xe_pci_sriov.c
+++ b/drivers/gpu/drm/xe/xe_pci_sriov.c
@@ -4,7 +4,9 @@
  */
 
 #include <linux/bitops.h>
+#include <linux/delay.h>
 #include <linux/pci.h>
+#include <linux/sched/signal.h>
 
 #include "regs/xe_bars.h"
 #include "xe_assert.h"
@@ -19,6 +21,7 @@
 #include "xe_sriov_pf.h"
 #include "xe_sriov_pf_control.h"
 #include "xe_sriov_pf_helpers.h"
+#include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_sysfs.h"
 #include "xe_sriov_printk.h"
@@ -221,6 +224,41 @@ static int pf_enable_vfs(struct xe_device *xe, int num_vfs)
 	return ret;
 }
 
+static int pf_enable_profile(struct xe_device *xe, const char *profile_name)
+{
+	int name_len = strchrnul(profile_name, '\n') - profile_name;
+	int num_vfs, ret;
+
+	xe_sriov_dbg(xe, "enabling VGPU profile %.*s\n", name_len, profile_name);
+
+	ret = pf_enable_vfs_prepare(xe);
+	if (ret < 0)
+		goto failed;
+
+	ret = xe_sriov_pf_provision_profile(xe, profile_name);
+	if (ret < 0)
+		goto revert;
+	num_vfs = ret;
+
+	ret = pf_enable_vfs_commit(xe, num_vfs);
+	if (ret < 0)
+		goto unprovision;
+
+	xe_sriov_info(xe, "Enabled profile %.*s with %d VF%s\n",
+		      name_len, profile_name, ret, str_plural(ret));
+	return 0;
+
+unprovision:
+	xe_sriov_pf_reprovision_default(xe);
+	xe_sriov_pf_unprovision_vfs(xe, num_vfs);
+revert:
+	pf_enable_vfs_revert(xe);
+failed:
+	xe_sriov_notice(xe, "Failed to enable profile %.*s (%pe)\n",
+			name_len, profile_name, ERR_PTR(ret));
+	return ret;
+}
+
 static int pf_disable_vfs(struct xe_device *xe)
 {
 	struct device *dev = xe->drm.dev;
@@ -286,6 +324,70 @@ int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs)
 		return pf_disable_vfs(xe);
 }
 
+/**
+ * xe_pci_sriov_reconfigure() - Configure SR-IOV using a VGPU profile name.
+ * @pdev: the Xe PF &pci_dev
+ * @profile_name: the VGPU profile name to use
+ *
+ * Replace any current SR-IOV configuration with the VGPU profile settings.
+ * Any already enabled VFs will be disabled first, unless they are assigned
+ * or the VGPU profile is unknown.
+ *
+ * This function is intended to be called from the sysfs or debugfs attributes,
+ * as it may restart the syscall if the device lock is contended.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_name)
+{
+	struct xe_device *xe = pdev_to_xe_device(pdev);
+	int err;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	xe_assert(xe, profile_name);
+
+	/*
+	 * Don't disable the VFs if we can't enable them using the profile,
+	 * and don't let the profile go away until we use it.
+	 */
+	err = xe_sriov_pf_profiles_hold(xe, profile_name);
+	if (err)
+		return err;
+
+	/*
+	 * We are called from sysfs and debugfs attributes, which are removed
+	 * during the driver unbind with the device lock held, and that removal
+	 * waits for us to complete. Like lock_device_hotplug_sysfs() does, don't
+	 * wait for the device lock, but restart the syscall instead.
+	 */
+	if (!device_trylock(&pdev->dev)) {
+		xe_sriov_pf_profiles_release(xe);
+		usleep_range(5000, 10000);
+		return restart_syscall();
+	}
+
+	if (pci_vfs_assigned(pdev)) {
+		err = -EBUSY;
+	} else {
+		/*
+		 * Same locking as in sriov_numvfs_store(): the device lock first,
+		 * then the PCI rescan/remove lock around the VFs (re)configuration.
+		 */
+		pci_lock_rescan_remove();
+		scoped_guard(xe_pm_runtime, xe) {
+			err = pf_disable_vfs(xe);
+			if (err)
+				break;
+			err = pf_enable_profile(xe, profile_name);
+		}
+		pci_unlock_rescan_remove();
+	}
+
+	device_unlock(&pdev->dev);
+	xe_sriov_pf_profiles_release(xe);
+	return err;
+}
+
 /**
  * xe_pci_sriov_get_vf_pdev() - Lookup the VF's PCI device using the VF identifier.
  * @pdev: the PF's &pci_dev
diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.h b/drivers/gpu/drm/xe/xe_pci_sriov.h
index b9105d71dbb1e..00957f10dda0b 100644
--- a/drivers/gpu/drm/xe/xe_pci_sriov.h
+++ b/drivers/gpu/drm/xe/xe_pci_sriov.h
@@ -6,16 +6,24 @@
 #ifndef _XE_PCI_SRIOV_H_
 #define _XE_PCI_SRIOV_H_
 
+#include <linux/errno.h>
+
 struct pci_dev;
 
 #ifdef CONFIG_PCI_IOV
 int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs);
+int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_name);
 struct pci_dev *xe_pci_sriov_get_vf_pdev(struct pci_dev *pdev, unsigned int vfid);
 #else
 static inline int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs)
 {
 	return 0;
 }
+
+static inline int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_name)
+{
+	return -ENODEV;
+}
 #endif
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
index edee89cd823fa..2e563d695b1f3 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
@@ -10,6 +10,7 @@
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_device_types.h"
+#include "xe_pci_sriov.h"
 #include "xe_sriov.h"
 #include "xe_sriov_types.h"
 
@@ -98,6 +99,19 @@ static inline const char *xe_sriov_pf_sched_priority_unit(u32 priority)
 		"(?)";
 }
 
+/**
+ * xe_sriov_pf_reconfigure() - Configure SR-IOV using a VGPU profile name.
+ * @xe: the PF &xe_device
+ * @profile_name: the VGPU profile name to use
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+static inline int xe_sriov_pf_reconfigure(struct xe_device *xe, const char *profile_name)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	return xe_pci_sriov_reconfigure(to_pci_dev(xe->drm.dev), profile_name);
+}
+
 static inline struct mutex *xe_sriov_pf_master_mutex(struct xe_device *xe)
 {
 	xe_assert(xe, IS_SRIOV_PF(xe));
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
index 60df62f299bcf..7dfe28589fd11 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
@@ -91,6 +91,43 @@ static unsigned int pf_num_profiles(struct xe_device *xe)
 	return list_count_nodes(&xe->sriov.pf.profiles.profiles);
 }
 
+/**
+ * xe_sriov_pf_profiles_hold() - Hold VGPU profiles if the profile is available.
+ * @xe: the PF &xe_device
+ * @name: name of the VGPU profile that must be available
+ *
+ * Prevent VGPU profiles from being replaced or deleted, until released by
+ * xe_sriov_pf_profiles_release(), so the profile can be used later.
+ *
+ * Return: 0 on success or -EINVAL if the profile is not available.
+ */
+int xe_sriov_pf_profiles_hold(struct xe_device *xe, const char *name)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	if (!find_profile(&xe->sriov.pf.profiles.profiles, name))
+		return -EINVAL;
+
+	xe->sriov.pf.profiles.holds++;
+	return 0;
+}
+
+/**
+ * xe_sriov_pf_profiles_release() - Release VGPU profiles.
+ * @xe: the PF &xe_device
+ *
+ * Release VGPU profiles held by xe_sriov_pf_profiles_hold().
+ */
+void xe_sriov_pf_profiles_release(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	xe_assert(xe, xe->sriov.pf.profiles.holds);
+	xe->sriov.pf.profiles.holds--;
+}
+
 static void pf_delete_profiles(struct xe_device *xe)
 {
 	xe_assert(xe, IS_SRIOV_PF(xe));
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
index 680c584f9ff4d..f917aaad93c15 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
@@ -13,6 +13,8 @@ struct xe_device;
 struct xe_vgpu_profile;
 
 int xe_sriov_pf_profiles_init(struct xe_device *xe);
+int xe_sriov_pf_profiles_hold(struct xe_device *xe, const char *name);
+void xe_sriov_pf_profiles_release(struct xe_device *xe);
 void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p);
 
 size_t xe_sriov_pf_profiles_enum_locked(struct xe_device *xe, const char *names[], size_t size);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
index 77cdcf85e5222..63e9ccd13ec86 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
@@ -68,6 +68,9 @@ struct xe_vgpu_profile {
 struct xe_sriov_pf_profiles {
 	/** @profiles: list of known VGPU profiles */
 	struct list_head profiles;
+
+	/** @holds: number of holds preventing @profiles from being replaced */
+	unsigned int holds;
 };
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 03e62f6b10500..9aff4ca5401e6 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -11,6 +11,7 @@
 #include "xe_gt_sriov_pf_policy.h"
 #include "xe_lmtt.h"
 #include "xe_sriov.h"
+#include "xe_sriov_pf.h"
 #include "xe_sriov_pf_helpers.h"
 #include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_provision.h"
@@ -243,8 +244,8 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
  * will remain allocated and will not be released upon VFs disabling.
  *
  * When changing back to AUTO mode, if VFs are not enabled, already allocated
- * VFs resources will be immediately released. If VFs are still enabled, such
- * mode change is rejected.
+ * VFs resources will be immediately released. If VFs are still enabled, or
+ * are being enabled, such mode change is rejected.
  *
  * The PROFILE mode can't be selected here, use xe_sriov_pf_provision_profile().
  *
@@ -254,12 +255,25 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
  */
 int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode)
 {
+	int err;
+
 	xe_assert(xe, IS_SRIOV_PF(xe));
 	xe_assert(xe, mode != XE_SRIOV_PROVISIONING_MODE_PROFILE);
 
-	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+	/* switching to auto releases VFs resources, don't race with VFs enabling */
+	if (mode == XE_SRIOV_PROVISIONING_MODE_AUTO) {
+		err = xe_sriov_pf_lockdown(xe);
+		if (err)
+			return err;
+	}
+
+	scoped_guard(mutex, xe_sriov_pf_master_mutex(xe))
+		err = pf_change_mode(xe, mode, __builtin_return_address(0));
+
+	if (mode == XE_SRIOV_PROVISIONING_MODE_AUTO)
+		xe_sriov_pf_end_lockdown(xe);
 
-	return pf_change_mode(xe, mode, __builtin_return_address(0));
+	return err;
 }
 
 static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t size)
-- 
2.34.1

