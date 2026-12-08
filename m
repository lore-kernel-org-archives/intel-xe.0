Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDE3606A338
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OnvSYKau
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C15D10FA27;
	Tue,  8 Dec 2026 12:09:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25EE810FA29
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731762; x=1828267762;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=1DDLabZk/vNFkszYbH2odE60V3ctswIFWkZUa01Q/9Q=;
 b=OnvSYKau86WEUooEoqi2CrL/55uUu022wd141fPvDDohPEsK4wA6brAR
 wjV/Yt0yEfMwp1dKREobPyoQdasb/kmo3iGx6D7rWkSQfRfHCh3f+7UYt
 Zky8vkLmJWL2spJ1RabTubA2YVAn7hcfCQzuR9a8e/VzndDaWkV5HlvdY
 DnFQcZ7waMiK4riehLaQvoNFop8n4RLgYkmFG6LO70Y+13J1YsIkTBXKB
 etnCEZevcJ6mpcHlK/E/DnX1tp+anx67gFPQLg5q2G2pe2rFmLjJkSvYn
 qbedbS+3oJs6qmkedAdAy0rYtVPOaPaJ4mJXdl1q7yvYKWrYbk6+2/8q/ Q==;
X-CSE-ConnectionGUID: +KDxZ3UvS3qhSTjfyL9jjg==
X-CSE-MsgGUID: 9A0BlFDMQfCkrDnVcklt1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5718241"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5718241"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:22 -0800
X-CSE-ConnectionGUID: yjwSZz0wS9KgC3gQl640og==
X-CSE-MsgGUID: kHOrGlt7QwWI+OyyBBbRmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15086749"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:22 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:21 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:09:21 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VpdOLgpfpMT+wNmParIWufCd4BsPQUE2k4d7J6R/wZlSZiZujg+YqYV9IPluVaYKB6kuf3hDM424w26hs51cm1d1JIOamRl7TBuPSyT+jstoFDGymNHw1bB2Ai8ZAH2K+RXm62oIbiGC6SQubEt1yyPIxLvgZHySWo0M5toN25JZMrLZwjvu8/L463P4QaNbpyEe+JVpbthiNGi2EYJ9povgbrpZOKRJ6r793zbDHX/q6zzvD+W3nZQ4CHo9pGNFqYjq9tiqw3WVkHoLCB4wecCDm6gXqMZOy4Sg5INIpohj2dx1Dw8E4Zg0GKmOVtZ3G6iFGgRnmPs/aYdcjw/uiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1DDLabZk/vNFkszYbH2odE60V3ctswIFWkZUa01Q/9Q=;
 b=ikE+cB2JEUhOJpLzFY+uGEUJlLGvwo9sswKwbbJfMlTB0qYbixlXDu3hHUgSLTIQ0JLL2QuCE1H8MIUJrOANSD0WCM4LW8iqiOx8fp1yoQ+M0qDjssyoaYGn4sn7R/1/7rFKUAUJgO8jhi4rwsSKZwboqEzaaxGkhXmLbOoDLGxY67U7TvHjXvXE/NR6YbJU55+xE7sf8pehGRk6y6tB+Fn1g47isps67rkHPKAbZFBFYghklrP0u1FxsY363wzKMP5FC3MYjM3AAE0DAfqp4ew229PaHGnlK/gNwyDWghbBoXq9ezcgO+nw4qNqc+XpbIhFva0yiJRScrWi+CBKpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5949.namprd11.prod.outlook.com (2603:10b6:510:144::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:09:18 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:09:18 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v6 7/8] drm/xe/kunit: Test zoned VRAM manager
Date: Tue,  8 Dec 2026 13:08:37 +0100
Message-Id: <20261208120838.1094716-8-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA1P291CA0005.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::28) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: 564caa5f-1ff1-4488-6138-08df5524159b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026121527099003|261022113327099003|261026140227099003|261022075727099003|261028144727099003|261009223027099003|261021121427099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: YpCMlcmFI09jPcoTDxLGNCWJph8jIX/9OTQm+htgTxG8OT/HE6RnldDY4fHXh9V/yfFiKsMMpfiwhobECchYY+6nqeX03iL+Jz1B1/3Lweh3WflyyKDvcjJ4RAZSf66eD5FpIC781aIOXChJPMd8yOiDSe3pZoTYb7UAPFP4DNlWyONFiUQbiZn/sJ0hU0EaAOm3FihliWHi0aIhaWV32l3BhZirx8poPT7eaUZfGzeszTGCOJbf/0aXc36dGMKDh2wWnYGIl+tQNJ+fbBYwGmUr8ZQbHf6OhrjSsx2dwUOGGNBokgeVlqoMHJ9TslDVbT4pVAFs4Hc1Nxc2mdAjYER7u+bf8C9PorimJ65penhgiX4Waro4OVaT1/vFvb+HeD9eGYaWRYmNHWksxBh3j6kEcWtT/AgpovtByLhWtxK6SNfs6xXraBSraR38IJsbyHQP9wiwOYaZLYOSvyFyL9JhBoy6NUvNlXVJZwk5g1XZyXD6DHZLnsw5hFebClgxQ5SUZiAuyysjwAlpiWpPYSBBEb1sga7UY6aprK60PoAiT9tDUABe2M628fcbcX++iEnnglMdRTD03qxj/4jcZqrEMGZOlqPTOKNOKLW35ivZ3AmpalEcq73gfytf/xVEdivgipxp5TAEz+JtBpg6OBwqqhGxKCdu9KgmGIdNzxs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026121527099003)(261022113327099003)(261026140227099003)(261022075727099003)(261028144727099003)(261009223027099003)(261021121427099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZGFtTDl3b2xEMk1XekI0a1lvMkJPTWp3R082aDBtdFVtQ0VnYlJ4dElaVVZ0?=
 =?utf-8?B?WUtaQkZjSXF0bkY3ZmNwQUxRQmcwM1NTaFc3eTFjaWttNSt0WFB1ZjkzRmJ3?=
 =?utf-8?B?OWRGcXZPeEZtOURrZS9sWlJVakNPTG93SXNTZlBjSjFnZjNKVnN4ZFUrRG5x?=
 =?utf-8?B?eTF0bUlkQW9TT0I2M2xiNWRHZ2laM25vdG5OSmNOd1Fya012Mk1ubGp3Qk1C?=
 =?utf-8?B?OUNJZWRxeWZOWWZ1d2Z1OGhXL2JhbHlDNWZ0djg3c2NRQlRNdjYxSEV0QnhR?=
 =?utf-8?B?MkdZNzJ0ZWhtTW15Nysrd2ZHZjVBU1dQQndVRXh2UVBDblVmVytaa1BnSlB1?=
 =?utf-8?B?UmZPeENmNDZWS0VtdFBWT1Y4UTJwS3lOd094YTd6d3V2TXVQdnVlUDRzTk55?=
 =?utf-8?B?MFA4WjJ1UWdOOXE5eERmUkZSMzZTM3NXakppdWQ0Qlo1eHo5VmZmWG1qREE5?=
 =?utf-8?B?QUVHTWFKWlorZndMb3Y2Mi80NEdEUmRXenE5cUpGaXNVMitOYS9JKzFZbnYw?=
 =?utf-8?B?R2RGb29PYkJOZVFpcXhOL2RRc1pDSjVETlFNQWpIVDlZelNJTE1aa0IyUVVD?=
 =?utf-8?B?YlBPamloamlWMDJzaTd1cjRySldQTzBKQit2VENEbm52UVRpNEg4TTBGMi9Z?=
 =?utf-8?B?VDdHR3NiVGQ5c1hVT3NHTDErdUJhMDlLdDR3VnFGcHAxUmZKVkI0d0FVa1pX?=
 =?utf-8?B?b0prZ2ZrelZKQllNd3JJYzcvOGNPLzlEZU9yL0xobHVPT3k1R1hrUG1KYTMv?=
 =?utf-8?B?UzB5Y1I0SFdqazRva2w3cDh4b3o4NmhGV0cxTDE0MTF2RzNIOEVleVY1Njdr?=
 =?utf-8?B?Mi96bXhOSXYrSnNBcHN0eFEzaUduSCsyS0ttVEVoek04VGQ2K0hOT1lVM2tn?=
 =?utf-8?B?aFp1cG9IRmJOTFhDTVJmbm5NK3pHdDZuQldCL3JQN2YxQ3BBYVNEaVFMamds?=
 =?utf-8?B?ZWVUeFVMSXlhck9xVXhSVkkwK0dXWUZMTHRzbE9PMlBCRmNGZWovdCt3Y0lP?=
 =?utf-8?B?UUlBU1RvM1gwNWNiN0l3YzdLNmF5RlRKMWFhTmRvd2UwVE8yU1RFcGtNSWZT?=
 =?utf-8?B?VEkrbllhOU1GUzZZVWJNU3pGdEdDV0ZzWVlDRDdQclM3bFdCWU55cEFkSWE3?=
 =?utf-8?B?aVhvbTFtekFJUTBqbzExak56M2hNRUxDdXYyM29qS0ptRFFXS2FXMUovL1pY?=
 =?utf-8?B?a3FKM3dlSEs0QmxOSkVGampyc21ndkorOUg3blczYmpQa0lQenVxbXgzaXQ1?=
 =?utf-8?B?M1JhbysrN1o1N3dUSHRYUGZXMUd6S0hRdXp0UTJQTW42R2JveHRyY2JWYTJq?=
 =?utf-8?B?Q1VabWx5b21KZnk3T0FDR09sL1hZVWMzZ1JVOWNtNUdtR0FwYWNtWkRSL2s5?=
 =?utf-8?B?SjAxNkVzd2VVdFJUUE03b055TGkwaHBPTmRjWUg1bGl6YUxvQitMeitkSXlt?=
 =?utf-8?B?NElJR2JCQ3FDOU9QS0t2cFAvd0I5VElLazdaWkUyaTVDbEs3SHFSQThrWEhj?=
 =?utf-8?B?S0Jmd2lhekpuTWwyUEovdVJ4bVRicUtORnR0a0lYVVFNUE1Ob0JzT09ZNnNx?=
 =?utf-8?B?MXZSYkFSZFFYZXl1YVZ3bHFvRGlZVFprYkpsVXBXQlN4eUtkOEVXeVltdGIy?=
 =?utf-8?B?T1FkNEJDN1dLUXoyMUhKSCtld1Rrc3FDdE83YlZWN0pLWEg0SWh4RVdpNlJ5?=
 =?utf-8?B?RjRpa2R5TkNWcDlRYVVkZlpKWnNodlcwN2U2bnBheXFiSnFWTFFTK1dkVllz?=
 =?utf-8?B?QUlaL2ZRaHUyN0tIM2h0cUdPK2pWcXlJK045WjB2L2JBM0dEWFhMdTg3djlM?=
 =?utf-8?B?VUl2bVMrb3NoV052OXVGSWoyRUlaeGV4VXV5L2kxQkR2Yzd4T2Y5WUxBemVx?=
 =?utf-8?B?Tm9nMGlaZ0dPQWN0ZE1KdCt0SUFJaFZuRFRBR3JsRmdBTlNkV0JjV2NhaTY5?=
 =?utf-8?B?RnN2R0lOY2JGMjZ2cHlZUStCaUd5L21CMm1WaDdaUXNHN3NmZlhmMlFRMTRR?=
 =?utf-8?B?UGRJOFNnRmhGMFhiQzVsY29UMkVQY3dHdEZmUm95M0NXNmdPbDNVQTNmY01M?=
 =?utf-8?B?SlVWWUxKYWhPWFBWeERTT3ZlL253eVNYa0pWSGJtRUpNaHRCei9BWUNwTHFB?=
 =?utf-8?B?WFZUMnNXZFArN2VwL01kYkJycVU2YXRZdGZiRkVWMEVDNDZLa050ZktWSUxQ?=
 =?utf-8?B?YkVXRkM0Q21SZmpnQ0t6M3pOcE5UallhclQ0YWlOU0dqYisxSU92ZEQ1Ullu?=
 =?utf-8?B?NXRYc1d0TjA3Z3VqQ3ZOblRKcVljZlZadDVEa002V2x5dHR5c0VsT3pZc2dB?=
 =?utf-8?B?YzEzS2FTN3hSQTdMY1IwWVFxTGJ3R1I5MkxkczAvVm8rQzRURm9HL0l3SzBt?=
 =?utf-8?Q?XAPUOshm6VxXHaCs=3D?=
X-Exchange-RoutingPolicyChecked: T934Ho7TCbOf/KINUX7pR526o3FAyC5ja+afqNEUppyXSzO/QlJDahYDnYNnlIVtsF+Hzy4Y1Sl9dz3MR3VjUjuvzDxZF/rdRi0ZECzFpv4bDzaSbJ1iI2sAvW9HQU9sdZChvekLDHVKdCnOJFWLUiTMMmSKZTg9bZntfdbB28i2a2GSZ3NeHupCyjG4/ZG0+CLWwranbb3ePBgr90SDskHW6B66/0q8DnwM6IV+pUTl5FlXN9SmKJSKwvZ3ql0st1q/fAAPKf4yLAZ3htuOD7XAPCaWznkO+9mwTmrLs8KQd6vm9ddm5u97MaLXnWdVNLkkBFHSaUV2bW/j7+677w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 564caa5f-1ff1-4488-6138-08df5524159b
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:09:18.3941 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yXwlAF6LgCbbiTogXg86IjZa3sSL6SgmBFYPe0chvrpQrFusvac7r44YF4vSO7KbO7vW5xYaeRxLpo5tkjz6RHSFLhJ/D7OtHKaGhZ/jIGM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5949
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Add KUnit coverage for the zone handling in xe_ttm_vram_mgr: carving
zones out of a region (including invalid sizes and alignment), picking
the zone for a placement range, address to zone lookup, per-pool total
and CPU visible usage across the small BAR boundary, and intersects() and
compatible() for places inside, outside and across the zone of a
resource, including places without an upper limit and resources that
are only partly CPU visible.

v2:
 - Guard the test include with IS_BUILTIN() instead of IS_ENABLED(), so
   that the suite is not built into xe.ko when the KUnit tests are
   modular (Sashiko).
v5:
 - Follow the move of the zone layout to the VRAM manager, and test
   adding zones (Matthew Auld).
 - Release the buddy allocators and the lock with KUnit actions, so that
   a failed assertion does not leak them.
 - Rename the test file to tests/xe_ttm_vram_mgr_kunit.c.
 - Test intersects() and compatible().
v6:
 - Test carving a zone out of the top of a region (Sashiko).

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 .../gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c  | 351 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |   4 +
 2 files changed, 355 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c b/drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c
new file mode 100644
index 0000000000000..aba57b455fe96
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c
@@ -0,0 +1,351 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include "xe_vram_types.h"
+
+/*
+ * A region of size bytes with a kernel zone of kernel_size bytes carved out
+ * of its bottom: zones[1] is [0, kernel_size), zones[0] is [kernel_size, size).
+ */
+static struct xe_vram_region *split_region(struct kunit *test, u64 kernel_size, u64 size)
+{
+	struct xe_vram_region *vram;
+
+	vram = kunit_kzalloc(test, sizeof(*vram), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	vram->usable_size = size;
+
+	xe_ttm_vram_mgr_setup_zones(&vram->ttm, size);
+	KUNIT_ASSERT_PTR_EQ(test, xe_ttm_vram_mgr_add_zone(&vram->ttm, kernel_size, false),
+			    &vram->ttm.zones[1]);
+
+	return vram;
+}
+
+static void add_zone(struct kunit *test)
+{
+	struct xe_vram_region *vram = split_region(test, SZ_128M, SZ_1G);
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
+
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 2u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, (u64)SZ_128M);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].size, (u64)SZ_128M);
+
+	/* All zones are in use */
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_2M, false));
+}
+
+static void add_zone_top(struct kunit *test)
+{
+	struct xe_vram_region *vram;
+	struct xe_ttm_vram_mgr *mgr;
+
+	vram = kunit_kzalloc(test, sizeof(*vram), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	mgr = &vram->ttm;
+
+	/* zones[0] keeps starting at 0 */
+	xe_ttm_vram_mgr_setup_zones(mgr, SZ_1G);
+	KUNIT_ASSERT_PTR_EQ(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_128M, true),
+			    &mgr->zones[1]);
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 2u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].offset, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].size, (u64)SZ_128M);
+
+	/* The aligned zone offset extends the new zone up to an unaligned end */
+	xe_ttm_vram_mgr_setup_zones(mgr, SZ_1G - SZ_1M);
+	KUNIT_ASSERT_PTR_EQ(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_128M, true),
+			    &mgr->zones[1]);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)(SZ_1G - SZ_128M - SZ_2M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].offset, (u64)(SZ_1G - SZ_128M - SZ_2M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].size, (u64)(SZ_128M + SZ_1M));
+
+	/* zones[0] can't be left empty by the alignment */
+	xe_ttm_vram_mgr_setup_zones(mgr, SZ_128M + SZ_1M);
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_128M, true));
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 1u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)(SZ_128M + SZ_1M));
+}
+
+static void add_zone_invalid(struct kunit *test)
+{
+	struct xe_vram_region *vram;
+	struct xe_ttm_vram_mgr *mgr;
+
+	vram = kunit_kzalloc(test, sizeof(*vram), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	mgr = &vram->ttm;
+
+	/* A manager without zones, e.g. of the device aggregate */
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_2M, false));
+
+	xe_ttm_vram_mgr_setup_zones(mgr, SZ_64M);
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, 0, false));
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_1M, false));
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_64M, false));
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 1u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)SZ_64M);
+}
+
+static void select_zone(struct kunit *test)
+{
+	struct xe_ttm_vram_mgr *mgr = &split_region(test, SZ_128M, SZ_1G)->ttm;
+	struct xe_ttm_vram_mgr_zone *zone;
+	bool exact = false;
+
+	/* The ranges a pool places in cover a whole zone */
+	zone = xe_ttm_vram_mgr_select_zone(mgr, 0, SZ_128M, &exact);
+	KUNIT_EXPECT_PTR_EQ(test, zone, &mgr->zones[1]);
+	KUNIT_EXPECT_TRUE(test, exact);
+
+	zone = xe_ttm_vram_mgr_select_zone(mgr, SZ_128M, SZ_1G, &exact);
+	KUNIT_EXPECT_PTR_EQ(test, zone, &mgr->zones[0]);
+	KUNIT_EXPECT_TRUE(test, exact);
+
+	/* A smaller range still works, but needs a range allocation */
+	zone = xe_ttm_vram_mgr_select_zone(mgr, SZ_256M, SZ_512M, &exact);
+	KUNIT_EXPECT_PTR_EQ(test, zone, &mgr->zones[0]);
+	KUNIT_EXPECT_FALSE(test, exact);
+
+	/* A range can never cross a zone boundary */
+	zone = xe_ttm_vram_mgr_select_zone(mgr, 0, SZ_256M, &exact);
+	KUNIT_EXPECT_NULL(test, zone);
+	zone = xe_ttm_vram_mgr_select_zone(mgr, 0, SZ_2G, &exact);
+	KUNIT_EXPECT_NULL(test, zone);
+}
+
+static void addr_to_zone(struct kunit *test)
+{
+	struct xe_ttm_vram_mgr *mgr = &split_region(test, SZ_128M, SZ_1G)->ttm;
+
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, 0), &mgr->zones[1]);
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_128M - PAGE_SIZE),
+			    &mgr->zones[1]);
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_128M), &mgr->zones[0]);
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_1G - PAGE_SIZE),
+			    &mgr->zones[0]);
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_1G));
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(mutex_destroy_action, mutex_destroy, struct mutex *);
+KUNIT_DEFINE_ACTION_WRAPPER(buddy_fini_action, gpu_buddy_fini, struct gpu_buddy *);
+
+/*
+ * Initialize the lock and the buddy allocators of a region set up by
+ * split_region(), with only the bottom visible_size bytes CPU visible.
+ */
+static void init_zones(struct kunit *test, struct xe_ttm_vram_mgr *mgr, u64 visible_size)
+{
+	unsigned int i;
+
+	mutex_init(&mgr->lock);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, mutex_destroy_action,
+							&mgr->lock), 0);
+	mgr->manager.size = mgr->zones[0].offset + mgr->zones[0].size;
+	mgr->visible_size = visible_size;
+	mgr->visible_avail = visible_size;
+	for (i = 0; i < mgr->num_zones; ++i) {
+		KUNIT_ASSERT_EQ(test, gpu_buddy_init(&mgr->zones[i].mm,
+						     mgr->zones[i].size,
+						     PAGE_SIZE), 0);
+		KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, buddy_fini_action,
+								&mgr->zones[i].mm), 0);
+		gpu_buddy_driver_set_lock(&mgr->zones[i].mm, &mgr->lock);
+	}
+}
+
+static void pool_usage(struct kunit *test)
+{
+	struct xe_vram_region *vram = split_region(test, SZ_128M, SZ_1G);
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
+	struct xe_vram_pool general = {
+		.region = vram,
+		.zone = &mgr->zones[0],
+		.purpose = XE_VRAM_POOL_GENERAL,
+	};
+	struct xe_vram_pool kernel = {
+		.region = vram,
+		.zone = &mgr->zones[1],
+		.purpose = XE_VRAM_POOL_KERNEL,
+	};
+	LIST_HEAD(kernel_blocks);
+	LIST_HEAD(general_blocks);
+	u64 kernel_visible = 0;
+	u64 general_visible = 0;
+	u64 used, used_visible;
+	u64 size, visible_size;
+	int err;
+
+	/* Only the bottom 256M are CPU visible */
+	init_zones(test, mgr, SZ_256M);
+
+	xe_ttm_vram_get_pool_sizes(&general, &size, &visible_size);
+	KUNIT_EXPECT_EQ(test, size, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, visible_size, (u64)(SZ_256M - SZ_128M));
+	xe_ttm_vram_get_pool_sizes(&kernel, &size, &visible_size);
+	KUNIT_EXPECT_EQ(test, size, (u64)SZ_128M);
+	KUNIT_EXPECT_EQ(test, visible_size, (u64)SZ_128M);
+
+	mutex_lock(&mgr->lock);
+	err = xe_ttm_vram_buddy_alloc(mgr, kernel.zone, 0, SZ_128M, SZ_8M,
+				      PAGE_SIZE, &kernel_blocks,
+				      GPU_BUDDY_RANGE_ALLOCATION, NULL,
+				      &kernel_visible);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	/* Crosses the end of the CPU visible range */
+	err = xe_ttm_vram_buddy_alloc(mgr, general.zone, SZ_256M - SZ_4M,
+				      SZ_256M + SZ_4M, SZ_8M, PAGE_SIZE,
+				      &general_blocks,
+				      GPU_BUDDY_RANGE_ALLOCATION, NULL,
+				      &general_visible);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	mutex_unlock(&mgr->lock);
+
+	KUNIT_EXPECT_EQ(test, kernel_visible, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, general_visible, (u64)SZ_4M);
+	KUNIT_EXPECT_EQ(test, mgr->visible_avail, (u64)(SZ_256M - SZ_8M - SZ_4M));
+
+	/* Each pool only counts the VRAM allocated from its own zone */
+	xe_ttm_vram_get_pool_used(&general, &used, &used_visible);
+	KUNIT_EXPECT_EQ(test, used, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, used_visible, (u64)SZ_4M);
+	xe_ttm_vram_get_pool_used(&kernel, &used, &used_visible);
+	KUNIT_EXPECT_EQ(test, used, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, used_visible, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, xe_ttm_vram_get_pool_avail(&kernel),
+			(u64)(SZ_128M - SZ_8M));
+
+	mutex_lock(&mgr->lock);
+	xe_ttm_vram_buddy_free(mgr, kernel.zone, &kernel_blocks, kernel_visible);
+	xe_ttm_vram_buddy_free(mgr, general.zone, &general_blocks, general_visible);
+	mutex_unlock(&mgr->lock);
+
+	xe_ttm_vram_get_pool_used(&general, &used, &used_visible);
+	KUNIT_EXPECT_EQ(test, used, 0ull);
+	KUNIT_EXPECT_EQ(test, used_visible, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->visible_avail, (u64)SZ_256M);
+}
+
+struct place_case {
+	u64 start, end;
+	bool intersects, compatible;
+};
+
+/*
+ * Allocate size bytes of the general zone of a region set up by
+ * split_region() and init_zones() at offset start, and check how
+ * intersects() and compatible() see the resource for each place.
+ */
+static void check_places(struct kunit *test, struct xe_ttm_vram_mgr *mgr,
+			 u64 start, u64 size, const struct place_case *cases,
+			 unsigned int count)
+{
+	struct xe_ttm_vram_mgr_resource *vres;
+	unsigned int i;
+	int err;
+
+	vres = kunit_kzalloc(test, sizeof(*vres), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vres);
+	INIT_LIST_HEAD(&vres->blocks);
+	vres->zone = &mgr->zones[0];
+
+	mutex_lock(&mgr->lock);
+	err = xe_ttm_vram_buddy_alloc(mgr, vres->zone, start, start + size, size,
+				      PAGE_SIZE, &vres->blocks,
+				      GPU_BUDDY_RANGE_ALLOCATION, NULL,
+				      &vres->used_visible_size);
+	mutex_unlock(&mgr->lock);
+	KUNIT_ASSERT_EQ(test, err, 0);
+
+	for (i = 0; i < count; i++) {
+		struct ttm_place place = {
+			.fpfn = cases[i].start >> PAGE_SHIFT,
+			.lpfn = cases[i].end >> PAGE_SHIFT,
+		};
+
+		KUNIT_EXPECT_EQ_MSG(test,
+				    xe_ttm_vram_mgr_intersects(&mgr->manager, &vres->base,
+							       &place, size),
+				    cases[i].intersects,
+				    "resource 0x%llx, place [0x%llx, 0x%llx)",
+				    start, cases[i].start, cases[i].end);
+		KUNIT_EXPECT_EQ_MSG(test,
+				    xe_ttm_vram_mgr_compatible(&mgr->manager, &vres->base,
+							       &place, size),
+				    cases[i].compatible,
+				    "resource 0x%llx, place [0x%llx, 0x%llx)",
+				    start, cases[i].start, cases[i].end);
+	}
+
+	mutex_lock(&mgr->lock);
+	xe_ttm_vram_buddy_free(mgr, vres->zone, &vres->blocks, vres->used_visible_size);
+	mutex_unlock(&mgr->lock);
+}
+
+static void intersects_compatible(struct kunit *test)
+{
+	/* 8M of the general zone, above the CPU visible range */
+	static const struct place_case above_visible[] = {
+		/* Anywhere */
+		{ 0, 0, true, true },
+		/* A zero end means no upper limit */
+		{ SZ_256M, 0, true, true },
+		{ SZ_512M + SZ_256M, 0, false, false },
+		/* The kernel zone */
+		{ 0, SZ_128M, false, false },
+		/* The whole general zone */
+		{ SZ_128M, SZ_1G, true, true },
+		/* The CPU visible range, also limited to the general zone */
+		{ 0, SZ_256M, false, false },
+		{ SZ_128M, SZ_256M, false, false },
+		/* Parts of the general zone */
+		{ SZ_512M - SZ_4M, SZ_512M + SZ_4M, true, false },
+		{ SZ_512M - SZ_4M, SZ_512M + SZ_16M, true, true },
+		{ SZ_512M + SZ_256M, SZ_1G, false, false },
+	};
+	/* 8M of the general zone, across the end of the CPU visible range */
+	static const struct place_case across_visible[] = {
+		{ 0, 0, true, true },
+		{ SZ_256M, 0, true, false },
+		{ SZ_128M, SZ_1G, true, true },
+		{ 0, SZ_256M, true, false },
+		{ SZ_128M, SZ_256M, true, false },
+		{ SZ_512M, SZ_1G, false, false },
+	};
+	struct xe_vram_region *vram = split_region(test, SZ_128M, SZ_1G);
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
+
+	init_zones(test, mgr, SZ_256M);
+
+	check_places(test, mgr, SZ_512M, SZ_8M, above_visible, ARRAY_SIZE(above_visible));
+	check_places(test, mgr, SZ_256M - SZ_4M, SZ_8M, across_visible,
+		     ARRAY_SIZE(across_visible));
+}
+
+static struct kunit_case xe_ttm_vram_mgr_tests[] = {
+	KUNIT_CASE(add_zone),
+	KUNIT_CASE(add_zone_top),
+	KUNIT_CASE(add_zone_invalid),
+	KUNIT_CASE(select_zone),
+	KUNIT_CASE(addr_to_zone),
+	KUNIT_CASE(pool_usage),
+	KUNIT_CASE(intersects_compatible),
+	{}
+};
+
+static struct kunit_suite xe_ttm_vram_mgr_test_suite = {
+	.name = "xe_ttm_vram_mgr",
+	.test_cases = xe_ttm_vram_mgr_tests,
+};
+
+kunit_test_suite(xe_ttm_vram_mgr_test_suite);
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 0c31dcd78eeea..850ea7a5522e2 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -1459,3 +1459,7 @@ void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root)
 		return;
 	debugfs_create_file("vram_bad_pages", 0444, root, xe, &vram_bad_pages_fops);
 }
+
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_ttm_vram_mgr_kunit.c"
+#endif
-- 
2.34.1

