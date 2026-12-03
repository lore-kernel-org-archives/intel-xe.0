Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BEC606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 23:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CyY6WvQN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5203310EB3C;
	Thu,  3 Dec 2026 23:32:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C051610E54A
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 23:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796340772; x=1827876772;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=63POfMJuehj5eLIbQV6skm7Glbj2pHYC/giuELiqHU0=;
 b=CyY6WvQNZFnY0LiO3On9AEOPCfgTZh2Hewbx8XRM6Hb/JxcDS72QNs4N
 8WPOlkivgLCxCEtEKn1c2CuXQIy2pqWQWGWs/9kQhKFo2tdaNj1vrcBIC
 NRrTp/GiMUnOI6UDEHGGqFk2yWeJG2VZd/HFHTAG5eCbb208oYz/Yw5DE
 r+v9VjYe/5WHzoWmSdFN1qmsPkUl3MqH4oaxOS0Ntb4hz0L1yhBUMJOcx
 +BUVdk9DOm2WwlLbjepnupQUOCXsHf+qw4kUmk+8TgbgZIpajzz+OKHp7
 N/o2VU9VAI8PREuv2H8ghwTQYmP3eSMgwLiIzkK226W7xdd7YGJqJF7Cd Q==;
X-CSE-ConnectionGUID: 6Hl1sHS4TpGyVZymAdbn7g==
X-CSE-MsgGUID: RnYGU/73SbyfLLCUH4L+cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5218759"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5218759"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:32:52 -0800
X-CSE-ConnectionGUID: E/Tug8TxQl2ELFUCPxs2EQ==
X-CSE-MsgGUID: RZFhwcroRRaF1U7N5/l6sQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15582771"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:32:52 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:32:52 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:32:52 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.0) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:32:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ii2OSxjQQGUTfoXNZc3/SZTKdY85PsI8NviqrTnFaCiSwPdhynnib6DUDBO51r9YGfRsKDxKySy3SFcS4uNNqDi+O+ggGUZOppwwUjGo6/gT0sJG6BA1amu1d3gLZF9xPRJVZswUmmxWfQK31oqO1/+ihKqhrKc1I/TkBwtxGdFtAsT4GCcOQ4aK6mJ79euWCvgInnSdpPTuVeGj8/AyDvP76EU+df5S4kYx3cLYMzIDJyrjqprB3SsrqyAAQpsFJfpaeP8sKVROTEd6716f52+ySRZOJYawm2EHfGn9EIFOqVnQ6galuh2TcWJLJuqMJPuVjsNGYDCuyZk8E3mHCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=63POfMJuehj5eLIbQV6skm7Glbj2pHYC/giuELiqHU0=;
 b=mVp1EkYNDMlOLbFBkAMmpfx3GjX0xU2n4pUclAsF+mzoK2bCBYb3v/6hgqEjcSYViaBZeIkKe0Ev8MygaaP9JceZtyJy0XmaP+HkJkRa26ie1x/uwwZ2qzZhXxzGTL+3u/C5suPTh4ChWki76+dgn50c+ZlNLai453cuxVSwz0I1JXs/CXZAdAJCrrd5ZvMh75EpNsvp3Dcv9i9AOSLUIvxH1bKicZzhd2fM+wQSUoY7dLKPqftflQwdkNS8SenO8cmJG/vFvYqFdui6c/ZHb5HFHYaPWi0VF2Bi1YoR+jnnzvCmlSYMbgI+XaACuH+QihLdNbAiaUM9BitOy0aufw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ5PPF57F27BA08.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::82b) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 23:32:48 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 23:32:48 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Shuicheng Lin <shuicheng.lin@intel.com>
Subject: [PATCH v1 1/1] drm/xe/guc: Don't send the multi-queue disable KLV to
 the media GT
Date: Fri,  4 Dec 2026 00:32:42 +0100
Message-Id: <20261203233242.457394-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0056.eurprd04.prod.outlook.com
 (2603:10a6:10:234::31) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ5PPF57F27BA08:EE_
X-MS-Office365-Filtering-Correlation-Id: ef5ec4b4-2c87-4d78-b593-08df5195bd81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261021135927099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: Qg/XvA8PF/W2dUv0TFY5JbBmHNF1C+LmZQgwY0H6wbpuesJoyL+zwOlKuRNJYqRxFfHJ/XZK5hyV49eRVQWJx/Fhlg68Dv0k3cdMaQCSupaQy1VLgM+2DGehQLE5il6LexD2qVLfoHpBcgEHJ++/hkSVt1OgZ67AAUnunGxOWYYTlWZGoK/ko3Q53VE+0LhiN5N8DMz+fu5vfKgHYEYaBKrO1GvVxjiC0xqs/iZAQaKQ74P3Xwlypyg4jxMsDfAWeJUGn8GBv+rhSYdRRvvqGmepY1YExxkuU00xHpjV+h3X7bfaYSRDo6922YUIHmo6+FR2vS6zvF8DYsIAPRQwhJHZg/g0L3TzImsqY+/AFRbGPrst/CFNVWKtm5sM8ncJlh/2ZKk6BTipSZUsS0QHrXoMes32geFUDjAcKqGlupcmu22VuqDPpOIJh6KdBTln3ffLUYz97LcIKHj4/4XlmXEVMdiMS5t2zbFoctb4WF3ak9ruURtxVIdvDw/xZHce9v7halQykosxwYMeTO2flQC7jMU5sEoxKX4dIvbVzghw49wnrmLW1Guisc4pZ0Fzm9vpF4Q3cNnwCcyBbW7O1MC4YR7nUdTqaih1X6Hhxobz6Bzqwwk4iWHPZYl7F9V2DXsIycHj2k8HF3xiH+1MbAeEO7M8s/6ToKmkDoL6y+4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021135927099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDRmZkY1TlViMW1YUUFNaXRtMFBrK2Z5VHRMMkx3L0syK21lT3J5Z1l0K1ha?=
 =?utf-8?B?OWNRa25SM1hlWVdWSEhKVkJoR2wxaTV0SWYwY05TNitvYkZxVDdFbXI5MTFB?=
 =?utf-8?B?NGltcXNFRmVuRjc4dWRxZUVDdmw4SklPVlNlS05hVnBxUGQ3WmtJcjFMb0FD?=
 =?utf-8?B?Z1l0TzFKTkNDa2Fqc24yYzNVN0srdWxab1J0TVFONTY3di9WSllXNmx6WVBk?=
 =?utf-8?B?d2xzWTF4QkE4RVVnUlNvS2Uzd0xrVndobXErRkcvRDVRYkdsNGVEdFF0Z0t3?=
 =?utf-8?B?U2hZYnp1eTU3VVRyOGFVNWxCOHgxSjl2R2Z3S3k4UnNwSUJCdzJHYWlCMTFM?=
 =?utf-8?B?QldLdXpjalpSQ3hMVDdnU1ZqczlMK2gvZCtUQ2dRS2VLQzFEL2VHaUExYTV3?=
 =?utf-8?B?OWViNzBIWEdCbnhQUVZxMFVyWVZaeUxWV0taNUFSRDZEbGVmQjNWZ0hMV2NK?=
 =?utf-8?B?SUhldmVoWGFQcmR1UkpuY0JRSDc1YWFOdGtnM0JVcDNtVHl5WnNoMmdwRWdP?=
 =?utf-8?B?T1dQa1FiOTArNStoMHE2VE0zVUNiSkUwUVNlWXo3RHJwaURPUVhmMGs1VVhp?=
 =?utf-8?B?Q0F1WUl6YzVhZURtM1JtZGZiSVhZUWRITkhKU1h3SkQwRWM3VkpwSXFRTWRN?=
 =?utf-8?B?OFVhZmtkUlVkTXJWWlo3S0s5T3gzc2M1QlpJRjJEY29wTVFOSU1La2EzbWE1?=
 =?utf-8?B?VUhzUlUyallTdndpY1BWamdtcTl5QWVDRzlUMVlTK0RyY0J5TVlDc0tqS3Nu?=
 =?utf-8?B?V2tXT0RzVlVmVGsxMDV4UTEydE5ZTXQrcE9jMnRUbmlGWkZjZ1NiMndteEc3?=
 =?utf-8?B?c1FEcGExdzFZaEM0Qnk4dUxXc3IvdzljM1NlYkFHc0pjTUhUdkFWTGpxZzIz?=
 =?utf-8?B?end2OE5yREs3bllMWUQ5dXhXNXR6dktaaGRhcWh1Zm9WQkNWZFV5Tm1qSk1u?=
 =?utf-8?B?SVovT2JuUHZtVzFvU09DYlpDWDR1bXdKZUxBdy9XWGpwSWRMa1Ivang5bjNX?=
 =?utf-8?B?YU9HdVBMaWEvbEw2elduYyt1R0xpbmhNWWU2SkZuMnNHVkZPUlUwMWJrS211?=
 =?utf-8?B?NHY5TlhDWkY4MkpEL0lsZE94L00zaXRaZWk0bEY3Q0VqTmpSU3N6NExYd1VZ?=
 =?utf-8?B?eExZaTZoQWJWZjY2Z1FSN2k1azAvUWxFV0xSMmRZODRkTkZaeHFsQklTRlVM?=
 =?utf-8?B?Wk14NU5ockNNYis2NEtlOVNoOHUyYy9sOS9JeUl4VXk1RytEelpGZ3BmWk5t?=
 =?utf-8?B?ME9MdG5jSVlrRktOSkZlSUJaaVZqSDc2elk5czJoUzczczE5WEVhY1grK1hX?=
 =?utf-8?B?K3QzQ2dSRExOVDVMRlVRQUtjbXg5TS9sTkN5eXhtNTIvdFQ0ZkJHYmNrWDVz?=
 =?utf-8?B?N2FWVXkvVVdLWWNsYUFkQjVnL0t6TTBha1Fra3FTMXNMR3FCZm1YVEoyYnl0?=
 =?utf-8?B?VmxYVzNvUlV5V3Y4RVhIRG9MT2dRQThpYnRXcytZdDdKbFZTaTd2UVFxdkFs?=
 =?utf-8?B?Q0tvSUQ1VFcxK1EzaW5nWkhkb3hxSnl2RkVLaUkxOEZvcGE5dENXaDVSUkNV?=
 =?utf-8?B?eHpQK3JRQzVpZUZocklidzNTUE9IWklXY3NqNGZYU1pKMzc5QnhGdGswNXBW?=
 =?utf-8?B?cC9Vc2Z6L1NtMmRGRjlNTStrT3NxeUdhYzhMcjZHWTRReXM4cEt6RnlGUHNj?=
 =?utf-8?B?Z2FWeDhGVGpGN0lBbWZHdEwxb2M2SitCM1JGbnhHUmVRL2RhcDJWcGo0a0tC?=
 =?utf-8?B?SUJ5RTd3VnRyelgrQ09EVEtJbHo1cUZMaFRBdHRuclVZWmVINDVUOVMvbmo5?=
 =?utf-8?B?WGZVVmV4aGM4QllrYW8wZDlpMFpkV1VveDJGVWpBeWVCejlTM2VHQ3lGdk9j?=
 =?utf-8?B?ajI1Z3JpcnNScnBJNG1KalVBMGJ2SGtxLzg2TjhvVHN3aVkwS0YrdUZOMEFX?=
 =?utf-8?B?bnRtdmszQ2ozK3Uwblh5REt6MGNZb3M0bElHdUdFbXpZeitzYWxBSi9KN3J6?=
 =?utf-8?B?S3hOUU1JSGErcjViMFBDOHZBd2RBWDNtb0twNmZyN3I3aStCNFllaXIzbSs1?=
 =?utf-8?B?Rjk1NUZpUkNlNEYza1ptZzd4cnpoTEFuWGY2dlk5QUtaTjVicFo4dVZQV3V5?=
 =?utf-8?B?ekgxSklDQ1lTdzlBQjlsNE5zQVlJME1vdmFBdm1rblVPc1B1aGs3SnQvK2Z5?=
 =?utf-8?B?TnVYY2VPVW5wOU1tL09ZZEhPU1pCRXB5MzFGMDBqU1pvZ3krMnIxVThmU3pw?=
 =?utf-8?B?R1B3cmhRaVFJRkM3L25LWVExbUtPTm9vMXNyM3dQN0w0MnFJVkVuREZPMzhU?=
 =?utf-8?B?c0VRK1c0Ymg5bVRtN01xYTVjWHhXR2VjdHoyek1FYjNqU0tNZ0txZEwxN3hk?=
 =?utf-8?Q?VZ6B+66oouY2Ju/0=3D?=
X-Exchange-RoutingPolicyChecked: YKrgiiJg4vF+1xNP+D3xJjaKlmhjn7ckeGsR4gVFGxCfXL+eMG+B7/FlAuf4A92s20DLQ5NJGAfiSadViWuiwBV37AW/7ZyTCkmpQyQiWCl/1jCwQz0IHAmVn9Fw5+Kx+qoavFR1HG+5Gez87qM8STznXKLfehsxblpEtHqxLkqDdOxXG8HCofvuquZzj66suc7C0y+FWGlbuyvAZHw5x98f+x1059V0wFNt2A6l+3v9aJfP3auNzYOcq8fnHTcdkSbUW8UxmGlgMiX/AK2zqDvBUewTezPHXUvv0XEVFohcj5gA7g4sT68EvRlsFAdgntDA1VjfWHHU7WM1Hydk3A==
X-MS-Exchange-CrossTenant-Network-Message-Id: ef5ec4b4-2c87-4d78-b593-08df5195bd81
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:32:48.2536 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vrM42t+3qq+K8sDLo3hgmFk6WRP/m/GXcxEAbPKf6Jm3uB4fYytZTb6AvSdG4dRXZcJ/4wWXA75LEBNNWtuf8RcwF0FC4H0rWjt6TbNEIL4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF57F27BA08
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

When multi-queue is disabled via configfs, guc_waklv_init() adds
GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE to the ADS of every GT. Multi-queue
is only supported on the primary GT and the media GuC rejects this KLV,
so the GuC load fails and the probe fails:

  xe 0000:00:02.0: [drm] *ERROR* SIGID=104 (-EINVAL) Tile0: GT1: GUC: Load failed, GUC_STATUS=0x80007534, time = 15ms, freq = 1250MHz (req 1250MHz)
  xe 0000:00:02.0: [drm] *ERROR* Tile0: GT1: load failed: status: Reset = 0, BootROM = 0x1A, UKernel = 0x75, MIA = 0x00, Auth = 0x02
  xe 0000:00:02.0: [drm] *ERROR* Tile0: GT1: illegal workaround KLV data
  xe 0000:00:02.0: [drm] *ERROR* SIGID=101 FATAL (-EINVAL) PROBE: driver loading failed for device 'd750'
  xe 0000:00:02.0: probe with driver xe failed with error -22
  xe 0000:00:02.0: [drm] *ERROR* Tile0: GT1: GuC RC setup HOST_CONTROL(0) failed (-ENODEV)
  xe 0000:00:02.0: [drm:guc_ct_change_state [xe]] Tile0: GT1: GuC CT communication channel stopped
  xe 0000:00:02.0: [drm:guc_ct_change_state [xe]] Tile0: GT1: GuC CT communication channel disabled
  xe 0000:00:02.0: [drm] Tile0: GT1: GuC not ready after disabling idle flow (GUC_STATUS: 0x80007534)

Send the KLV only to the GuC of the primary GT.

Fixes: 73c5a253068e ("drm/xe/configfs: Add enable_multi_queue attribute")
Cc: Shuicheng Lin <shuicheng.lin@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_ads.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_ads.c b/drivers/gpu/drm/xe/xe_guc_ads.c
index 4b7d423e715c..d4b2b54f2027 100644
--- a/drivers/gpu/drm/xe/xe_guc_ads.c
+++ b/drivers/gpu/drm/xe/xe_guc_ads.c
@@ -403,9 +403,10 @@ static void guc_waklv_init(struct xe_guc_ads *ads)
 	/*
 	 * On GuC firmware 70.66 and above, use the Feature KLV (shared with the
 	 * WA KLV buffer); older firmware uses GUC_CTL_DISABLE_MULTI_QUEUE in
-	 * the init params instead.
+	 * the init params instead. Only the primary GT supports multi-queue.
 	 */
-	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(gt_to_xe(gt)->drm.dev)) &&
+	if (xe_gt_is_main_type(gt) &&
+	    !xe_configfs_get_enable_multi_queue(to_pci_dev(gt_to_xe(gt)->drm.dev)) &&
 	    GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 66)) {
 		u32 data = 1;
 
-- 
2.34.1

