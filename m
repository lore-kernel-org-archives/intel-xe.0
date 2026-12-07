Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6CD606A686
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZniabsA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70B7F10E077;
	Mon,  7 Dec 2026 14:37:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D67D10EA55
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654248; x=1828190248;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=N6zZlr1FoATlONV6Qtf1Mwi1C0GGxUPxJJuRERfcwy4=;
 b=PZniabsAJQu9ylpXmugQM+r+52I0AP/Z2DZ2VvA1oMRsAd4sPszPvGWA
 uneE+uve32gyW7Lox/q/COFU83ClvMjlWVCexrHqspre4cKqzdF0Tp5TV
 yXd2ObmB6KCQrZaNV+cLwmDYJA9rbSiysnE+i8S/cDWluMc5NhsWGqWCo
 8joCr6nOydcRPzpxTBkcfHciAOANkFRjbN0gL5y4kazIKkkKUPFfUtOfd
 T5opcUxW5Z9xaVzSILHLl/TkSopyNcOje9RlLH3Aj12HJSL5bsTBilY2n
 rII1ftvO6oEXF5jQa/+yiBs4XKdiP07s/mUhNgCnvr8nG0JkkIw+7qxFt A==;
X-CSE-ConnectionGUID: WWUgqLs5SpSIChXoIyfjzw==
X-CSE-MsgGUID: hUCoqdZyQhmm5+uUDw8gmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5580439"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5580439"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:18 -0800
X-CSE-ConnectionGUID: F/TlANoGRvmxwPsGJZgMjA==
X-CSE-MsgGUID: ctlCOO8kSvO1CcRKfMXTaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14737316"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:18 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 06:37:18 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.45) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lOJI0KQHpskaQg8pfCW7iD4laWXCA/kirLzdmPNjb2ukvOA7TC6U6Y8MBqg6d5YaWGtt5MzTImejwm8VO+ozE/Hzmo5B68Tum/x2ITxYrqY8aKVXMLga1pP8IhO1iRLQsjVHuGiSXr2V4CwKcWQ+62Au6ryhieSzlsfVJSUSbW84tpWIwdmCaYCmwx8SVvjDV0mg7qABHiG+UumcYiFzSPeIpyMMCYCKzJj5AQoKK9mptceF/YcSB3ns619Ftf0hDKu/RxQqiXaiznVyvSImncETkYMuKc+KwqiRo5dQl9upr7bCzBPC7kRPChMu0e0cuVdxp9HBJhb3YIPsbBYs1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N6zZlr1FoATlONV6Qtf1Mwi1C0GGxUPxJJuRERfcwy4=;
 b=vqGaEowk9xxuCYVj1CTkqgM+nqVFetB3M5N9AuA7n9Wc4E+hZKXpZsb7cVduXPngAGTZPyes3b/TR0ohVI5YW8X4QLyeaI8gdQgAwuNVVjWErYFvO9no4Mia5W8ZPg9hf/njO6yVjObEUJO93FNfYYprlziO0RnQWforKB12XBcWoR0mCjIt7yr0hp32yS0pkeDurQhrQDc1yOePoEq6gizHo2WsnJQsLnHGsuMS8qjzCAK6thaxALGqNaEKnMvQWh4xK+twPXep5tQtmhTQLwHWbYmrNDoX5TPUx+fLwFtzr3HrRqzuae6rHN2/jhjxVanXV+LS4uEVdA68iMZKSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA2PR11MB4890.namprd11.prod.outlook.com (2603:10b6:806:117::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:37:14 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:37:14 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Brost" <matthew.brost@intel.com>, Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH v5 2/8] drm/xe: Define zoned VRAM manager types
Date: Mon,  7 Dec 2026 15:36:54 +0100
Message-Id: <20261207143700.833625-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207143700.833625-1-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB9PR06CA0001.eurprd06.prod.outlook.com
 (2603:10a6:10:1db::6) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA2PR11MB4890:EE_
X-MS-Office365-Filtering-Correlation-Id: 49050c84-4714-4378-4aae-08df546f95f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261026121527099003|261021121427099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: tLj4jmUFjXq6XvGc1s8doHEoLMLVdpoYBHCraVFcx1/Vurs6jgJmDgJzz9IV6MWl14oONkCsayOy5V0gbPFVYfkqKeBqThXnHQB3RVrKRKcdrPQnILj++bG4G93btafYb7Xif3ahEloQ0bS26siE4VDVM+/G1dF4qCp4N7Bscyw1sLrcAaFQY9Dj8PyIpCpQpxgttNVGTnkkJTjCqnH34YoEzZozWC2DkbN1Gz05m8cZ5mMqv8XZKCUtuYtvRchw6ecn1HFLANWz1et0whLWCODFq8HKVY4sLotJlTTU7Kf75oSis7nZwM7QyofEPHn5GkWS5ojGQcSX50Gzs5IwEJtRsRuqB5yremYlOuLVajbFZ5QMAPN/f3315enm2Ip6L0ixm9yQOgYt3AVfMWHwK7dSQ9ns1Icpav+7N2DiL3XrX4RNquOnK6RFAg1NrGw1C79/NsiiGmjwOtVlHQ01tH2v774/bbdG/R57ZLSbeW7ctHs2tFvVq7aOb+ukEgdg57zMn8tgClMrSjec43h6YdNkqGE08AI1eZtbbRghdKW5ZuaWrlGsrvKH+9gw74Y0Hwnuf01O/cArhryav8w14LFjiTa4cWhZBNf2FV1b4j/fLXDoxUWk4Iqb75Rbzb+XP4epCycSDicunbAyPa8vTIaZfk5eRyEL3PVXRa6mdLA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261009223027099003)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bmJOTUJuVUg2MHRYYjRybmROY0l5UVhPTFE5bG1aMkc5T282M0VFSmo4S0Vh?=
 =?utf-8?B?TElmQjF0b1JsMllUT05BcS9SUE1TcWFkTmNrSERmUFNqYXRDc1FwdlN4dFhY?=
 =?utf-8?B?UUN6L1pMV0FhNXRsUnJkSUFDQU5rRk9vRnFUVlpZQ2xETVJGK3ZnL296eEpp?=
 =?utf-8?B?d1hvQkNheHBKaldEQTcvNUZTMUJsbGVVWFlQQ25lK2Jlc1hDdHJRSjZTaTJW?=
 =?utf-8?B?NW5pa2lJVkJVZ0JOb1hlQVVTbG9ZWGRkK2pjZVJRanFiemJoOUMxeVZKaFla?=
 =?utf-8?B?bXErRTJFK0h5Mzc3M1VTQUlMcUhqZ3V4WE1OaXdINWdIZWhYZXRGRnpieU1l?=
 =?utf-8?B?UlRCNFhuTG50U25oVXV5WFBOZFUzejJteHRIZ3lRdlpTWVhqVEIxcnc3REhP?=
 =?utf-8?B?cHpuM1hRUUdqK1VVelQrM0w4cGFkS2VySm44cUsvUENPdFMyQWE1WXJlb3J3?=
 =?utf-8?B?akYzT29pbXRNMzlYUjU4bWtxRDBkbnVxNk5ybm9WSGFZWGRKTS85ODBpZ3Jv?=
 =?utf-8?B?UTBobHdjd2lXc1VxdEVVT0ZZdFdQZEJ5SmVzcTFodnhOdCsvOTJ3ME9CbUNZ?=
 =?utf-8?B?U0RMZWloazh1S0krK2toeFY2STVmYVB4T0dVdzhDdVBPNVdHbEpNUmhrc0xD?=
 =?utf-8?B?RGVnUCtNTlVXeXp5ZFpnUFlwaENlTDI5N2d1ZmI2YzhzZlJtaWowSmk3V2F4?=
 =?utf-8?B?NnBwNWlrTytHdUZjQjY2dGxpQThvN3lHekpmcXN2Q1FtOC9JS3E0YVRFWDlN?=
 =?utf-8?B?NzZubW83WVdyS1Y3aHhBdWpoQWMvVStsRVpvdE4vQ2JqbTRiOWNvNFlja0ZN?=
 =?utf-8?B?NkluUlg3enlCcDVQVE1maTZCUDFteHNmY3JSL2lRNGp5WTJwYUR5QmlDdEhz?=
 =?utf-8?B?MDFLUU45Y1d5ZXQxcVVEcUJqQkxtalc2RWhqU0pFdk9XVFJFMll4OUYyMEtv?=
 =?utf-8?B?NnlHTlQ2eWZzcUdYT1pYc3ExYUNmYXhzMzlNV29nNFEzdEI4S3lvd1Y0Qmlj?=
 =?utf-8?B?dGNLUFU2VS9rNjNudkoxTUtDaFJlbUg0ckNSVEVuczRKL1Z4UkZOMHl4eVAv?=
 =?utf-8?B?UnBHUUNJSzh5ZTBWSFRBb0ZwY3pnQi9hTlFvNjZIZFV4TkhhdjBuZmhQdW9n?=
 =?utf-8?B?RHBhZm1kV1dCOVp0ai9MVGxYZUZSaUdHN3QvcnNyMTZ4N2FHREwxVmIzNnhV?=
 =?utf-8?B?VXdiTVRkZFlnUXRuVE9uUmNCaldubERDckVwZnpyenFpV3JnR0lXWWRuREIv?=
 =?utf-8?B?ek1ybDJ5SU5iYnRhWWdCR0NlR2hLbXljT2VDcVY4NTNWSEhmVGhTNXNZaDE0?=
 =?utf-8?B?RDJTazdpWnRVU2lqWWhWdmwzSHB4MU5iNDRBNG42aUpuTUVUS2xtbnVXQkVT?=
 =?utf-8?B?K2VsNUYvdFFmMU56Q0dBN3ltbEsyZ0hMd3h4Y2laVDRBRU03R0pGeHlNeHV6?=
 =?utf-8?B?a2x4WEdTQVdUV0FINVRxSERTc2tvMHBOSWRJZXZOR1FyVFNNT2s5SEdncEJD?=
 =?utf-8?B?ZHZveXV0VXJwVHJaMzQ0MEUzMFdjWnFmenQ1Rlh6QzBzcUtBajlwRW5US3E3?=
 =?utf-8?B?OWo1elA5THB0cS9vemNpWWNhOFFuUlhuRUwxNHpNRWg0UmxackpQZ2daQlNm?=
 =?utf-8?B?S3FWTlNNNmE3UTZRVDVIR0J2NWdIVXhES0xnVW9KeGhva2pvUFBjVzZlTmVO?=
 =?utf-8?B?SWc2SXVUcHNYSGFTL2hIY3lUS1hvaVQwaVhocGRrSVViYXVmTHVDVGdxUE54?=
 =?utf-8?B?cVFjaGhZSWhXdFRSVzZEajljMHk2V2NpOFNwZnJmTUNRVkZxbm1ld3pYRTlk?=
 =?utf-8?B?dlhWN1pQMXBNdVZMRjh1SGE1czFJRkJ0R0tJdTBqRU9vWURNZjRNZ3g0d1Y1?=
 =?utf-8?B?dURDbWRJY2hYNWZhcS9RVzRnSkJaM2JiNkE0WjZLRVIzREJJZkgrVDl0TFE4?=
 =?utf-8?B?N2RLUS9pSEROMWc4NnJCR2tZOXNFYzZFUDFDQXVreUJUV0p1a0Q4TVY4RHNs?=
 =?utf-8?B?OE5RRzliKy9vd293azJwdkphRUpaMmttVGVjZkw5MmVqVDVZcWhSWnhzTi92?=
 =?utf-8?B?aVloWlBrSDgwRnZNVTAyajBvNE14RVRsVSt6S3llMUhRakdsdWI5MW1qeEJu?=
 =?utf-8?B?YkptSDRBQ2ZWdHp3eFoyOTZnSnRYR1dxY2kzZUgrVzhkZGtIS09GUFdnT29F?=
 =?utf-8?B?WUtUdlJEcjd2a1hqWktPNWhyK3FkMmUvaFZzSDl0am9GUWJKNmo3RGQyRVVR?=
 =?utf-8?B?WFFubXpaNTk3TnVVMEo4VE5YU2FzeGJmOXZBcnhwL1VTWlNUR0czL1dHMU5q?=
 =?utf-8?B?RjVXWWI0NnVtUDBJTTZTdWdSTFJ2OUFHUThJOVkweERKdjlxMHE4SWtUbTBK?=
 =?utf-8?Q?kK4AteU0vTaAiZDU=3D?=
X-Exchange-RoutingPolicyChecked: FoU3CqsuWQNeKIQhmTsPMEEgGw+9CrtSbfzUOxVjbN1r+STVO5HQuhss2s0e0g4zeWC7IEhkttE7KFMThsMtwUx11Y4uP95yNmcCLjn76pMF57SRuE9EwIUiX3kVE3RKWQgoMsYu2L7EpuijyORIWIzOl04iYTme62NJreEKi6VXJdaE7wJySf4vWfZdDeOxclkn9hHAyhaFkC815p3Oe4S0RYJ+7jBUhSagvGgN8V1+FA7k/9i65irpkVkuc/5VOnPZ0hPN394anvW5biresCDVZXGN0P6L3Rzup5K582NRfYk/Zz/YTxhzXOXSNfzVBIBc+l+GWsd+n6dutN1g9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 49050c84-4714-4378-4aae-08df546f95f6
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:37:14.4998 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BStyQz38gdbjutPXix6otKFeUM4Pm4fE8mhkKya2nY+gYDtqad0/eRMau6JiKA2EgwYkB5GyNjkDpgKrlrqsly77nC929THuujQ/Y3eK9IY=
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

We want to reserve a fixed part of a tile's VRAM for a dedicated use,
e.g. kernel-only BOs. Doing that with fpfn/lpfn on every allocation
would push all VRAM allocations through GPU_BUDDY_RANGE_ALLOCATION, even
though the split is static and known at probe time.

Add struct xe_ttm_vram_mgr_zone so that one xe_ttm_vram_mgr can divide
its region into up to XE_TTM_VRAM_MGR_MAX_ZONES non-overlapping zones,
each with its own buddy allocator and CPU visible usage counter. Buddy
offsets become zone relative, so xe_ttm_vram_mgr_resource and
xe_ttm_vram_offline_resource now record the zone their blocks belong to,
and zone offsets must be aligned to XE_TTM_VRAM_MGR_ZONE_ALIGN.

No functional change, nothing uses the new types yet.

v5:
 - Rename partitions to zones (Matthew Auld).
 - Keep the zone offset and size in the zone and drop the pool pointer.

Suggested-by: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
index 0a6d8f8c2aa83..73eb05d9ed0df 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
@@ -7,6 +7,7 @@
 #define _XE_TTM_VRAM_MGR_TYPES_H_
 
 #include <linux/gpu_buddy.h>
+#include <linux/sizes.h>
 #include <linux/workqueue.h>
 #include <drm/ttm/ttm_device.h>
 
@@ -17,6 +18,42 @@ enum xe_page_offline_mode {
 	XE_PAGE_OFFLINE_HARD,
 };
 
+/**
+ * struct xe_ttm_vram_mgr_zone - Non-overlapping part of a VRAM region
+ *
+ * Each zone is backed by a separate buddy allocator, so an allocation is
+ * always served by exactly one zone and never crosses a zone boundary.
+ * Allocating a whole zone does not need %GPU_BUDDY_RANGE_ALLOCATION, which
+ * has to walk the buddy tree looking for free blocks inside the range.
+ *
+ * The zone layout is set up before the manager is initialized and is fixed
+ * afterwards. The buddy allocators are created by xe_ttm_vram_mgr_init().
+ */
+struct xe_ttm_vram_mgr_zone {
+	/** @offset: offset of the zone from the start of the VRAM region */
+	u64 offset;
+	/** @size: size of the zone in bytes */
+	u64 size;
+	/** @mm: DRM buddy allocator which manages this zone */
+	struct gpu_buddy mm;
+	/** @used_visible: CPU visible bytes allocated from this zone */
+	u64 used_visible;
+};
+
+/**
+ * define XE_TTM_VRAM_MGR_MAX_ZONES - Maximum number of zones in a VRAM region
+ */
+#define XE_TTM_VRAM_MGR_MAX_ZONES	2
+
+/**
+ * define XE_TTM_VRAM_MGR_ZONE_ALIGN - Required alignment of a zone offset
+ *
+ * Buddy offsets are relative to the start of the zone, so a block aligned
+ * within the zone is only aligned in the region if the zone offset is. Align
+ * zone offsets to the largest VRAM page size in regular use (2M).
+ */
+#define XE_TTM_VRAM_MGR_ZONE_ALIGN	SZ_2M
+
 /**
  * struct xe_ttm_vram_mgr - Xe TTM VRAM manager
  *
@@ -27,6 +64,10 @@ struct xe_ttm_vram_mgr {
 	struct ttm_resource_manager manager;
 	/** @mm: DRM buddy allocator which manages the VRAM */
 	struct gpu_buddy mm;
+	/** @zones: Zones the VRAM region is split into */
+	struct xe_ttm_vram_mgr_zone zones[XE_TTM_VRAM_MGR_MAX_ZONES];
+	/** @num_zones: Number of valid entries in @zones */
+	unsigned int num_zones;
 	/** @offlined_pages: List of offlined pages */
 	struct list_head offlined_pages;
 	/** @n_offlined_pages: Number of offlined pages */
@@ -59,6 +100,8 @@ struct xe_ttm_vram_mgr_resource {
 	struct ttm_resource base;
 	/** @blocks: list of DRM buddy blocks */
 	struct list_head blocks;
+	/** @zone: Zone @blocks were allocated from */
+	struct xe_ttm_vram_mgr_zone *zone;
 	/** @used_visible_size: How many CPU visible bytes this resource is using */
 	u64 used_visible_size;
 	/** @flags: flags associated with the resource */
@@ -85,6 +128,8 @@ struct xe_ttm_vram_offline_resource {
 	struct list_head queued_link;
 	/** @blocks: Buddy blocks reserved for this page */
 	struct list_head blocks;
+	/** @zone: Zone @blocks were reserved from */
+	struct xe_ttm_vram_mgr_zone *zone;
 	/** @used_visible_size: CPU-visible bytes consumed */
 	u64 used_visible_size;
 	/** @addr: Faulty DPA reported by HW */
-- 
2.34.1

