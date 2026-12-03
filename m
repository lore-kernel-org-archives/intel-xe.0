Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD37F606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 23:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyN2tFfN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2C9D10E6FB;
	Thu,  3 Dec 2026 23:19:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC7FC10EB95
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 23:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796339965; x=1827875965;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=b2HesmV126XbmCFjcLd1u5oN880lfXgNsxbHr+fxB94=;
 b=GyN2tFfNQiOznAyKgu7a5yAVSDK8Ar1em8ajWPyZpIKkaCqnjhJIxRPZ
 MabRkuTXLSFN2DTfOf42+VuDF3gKMYPQnCMZWcb53upSPiH+CJp6FbsoD
 vONQFo37cg34TXtH9hfX04QYJc1ivPT+1DuEBG5qmD3SkiYx83lOa0/uM
 kP8XNzaoL84hIE7XcxTk3d/abNRBFehE320DOThTEQDFRht1xw9lr09Iu
 +YkfLZoeTaML95Qg9EQm0cD8TkZfHeJH1HsK5toIZ+HOthLKk2h2hoqxv
 NK+PAUC86NMbIV51/R0e0w/ohR+TnDT+kq4wDX1+RtqWWKTLd1u6SFjIB A==;
X-CSE-ConnectionGUID: 6smghGDoQpOYSWlIalGkYw==
X-CSE-MsgGUID: tAoM1sSPQduORTzS5rK+Pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5312943"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5312943"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:24 -0800
X-CSE-ConnectionGUID: IEAOA5BSQ4CbAES9f+L3Ng==
X-CSE-MsgGUID: t/Htl9LcTIGut7neW2BAyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13930804"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:23 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:19:23 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.6) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eqyd3fqcER/J435kiwuWAp/QttMSPHytIZquTkLtfkdlGoIMbB42H/r5AW8GFJfV8V6J8ZDlmQWb1QFkGLd5ZbtPJj6yHDZEy46frerJ9d1y974pyUyDi/IrLrO9aqdy4tzOPCfF9pM9h/yGBB54+8IPqVm16ejmhbndlKM6fmAxdNViCDSvuCwKyySJe1tAFsK3YFYTKqdG6ChtEQwMSHw+OHFqy4xQFIvbo1kAeInIEJU8A1GZ2qKxobh0GfsL+ARLSjGZ57q6GZ56ikbEfjrZ/h/9LnnZvuH4gWBk/+316HRKuYdC9R5UFPCxkZUi61M6xI40n8ZyaikJ0XDIuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b2HesmV126XbmCFjcLd1u5oN880lfXgNsxbHr+fxB94=;
 b=ZpNQRvDLUKDrwkPazvSJB7CSRCxPHIeW9hZxHeV2gbI8JcRdYf9IIq1y7BDDBacR7O42nzibHBvGDGQ6rTkQcLTZXuw0FS5Vk7EnScOgr/60tIBsJzMikfM3afySOEQxA/uIUH5rAs7AeHpVSnkICk8umkX+kAY3QcxIutePB40aA2QrEdUw3ZW6v/YWTkadEmfOhX+zWP3jhgB42mLcopvyRRCmu/g6k1QEhsZS5v5BsTpeIFAy7t9BJepkN0lxSQGuR32VMrBWqVjXMObuRy/foDOHKR0pejdE6k50OIi+2KfGeVY4k5LYYOEmW7wyN4CCmxqbOMNtJ/GiiGPSig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB5117.namprd11.prod.outlook.com (2603:10b6:a03:2d0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:19:16 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 23:19:16 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Varun Gupta <varun.gupta@intel.com>, Matt Atwood
 <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Tomasz Lis <tomasz.lis@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v3 5/5] drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV VF
Date: Fri,  4 Dec 2026 00:18:35 +0100
Message-Id: <20261203231835.437637-6-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203231835.437637-1-piotr.piorkowski@intel.com>
References: <20261203231835.437637-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0097.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB5117:EE_
X-MS-Office365-Filtering-Correlation-Id: 7eff5efc-0735-4892-a04d-08df5193d9da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261026140227099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261021130227099003|261021135927099003|261102130727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 2uSjVxIu3XZqQdlffZ18ViDIZ0FLNI7efTlMHagl0lliy8/rbor4TTF7HgPKGWHihfTO8Cx5YM3LoBaPSn4J2XDRAprTUOxf24bp6juPK0uxBxhZMj6+pc+uNYadEd4cEuQFZlAy5d73jMIDQML8F1zZ9UXITIVj5/lThJ+juoPw1FiWVYM+ts8YLCe8XnZJnJcz9Ss1nlgWcTc/252qlKWDIQoGrHX32rImYPGj/vYxAeuV07XluuthKnRDgZjLN3zYkqHL4xBJDlJacYiALqp3xUqOhXv7diBV8/g4uBT471w7iiH4VpMT9EBNvUD7BRN5ZJn00GCAsaVf5m65W0yagQzG0LYiKU0cr6lqZFxiWKB4G8f1sHFHgUHFu7O5IQOvb8hU5WTluGQr1FXnfuYOMg1pr6PsWBaeXARyj1RLa9JJvY5aUSxihWLLeLC29JOOCW6FQQ94kUHb06lwlpvXe/7WJkUObaTyPzGok87zGE6xsMy7bDHwKu8oNmRw75mHdVfxCjd2fwvnmWbB4OaXjcFzY7FQINvFPYBW+btJ0PHjRP+vz+x/FjaLQ+KYaFPgigjm2VoMhVy7D5aMtb9Qsm5Z4Cbpm1gC/svjfucUZfaysoGN8H6ks66fmolGyQnqEA8q7R1XQboHOX4RI7OI2y/vQNZq/SUA3SjyhSY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261026140227099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021135927099003)(261102130727099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0dmK2UxZG5aYmkvdFRRcC8zV3dZUkQ5TzFiajArMEpLTTZueHl0NjlDV0dV?=
 =?utf-8?B?WlhiMnJqZUhhSzE3S2dQSDFBUStMQVRyTm4vY3oyTkFRdE5PZHNkWC9JWWVl?=
 =?utf-8?B?MG9BREVidFM4QytNRnRLc3Y2bjlzeTE1clNQaUx0Qy9OUWZ5a0lWUnlCTzU3?=
 =?utf-8?B?Q2ZYRTZIVEpVeGtKcjRyRzB2b2ZvUkVsa2R4bDRBa2RuNUlLc0tOdndVMVZr?=
 =?utf-8?B?Qm1RRUdUVzhmaThjemZEczc5aXRtV0dpTlRENTRQdmZDYXp0ZTQvczFKVmhn?=
 =?utf-8?B?WjZvUlU2QXhYNENlWUFkc1c3alRMQm5maFZaazN1WHBncGxPUTZJcXo4TDRY?=
 =?utf-8?B?elB0aDEzcElGdWx6WTFIbEREWk1pbFNFR0FBY3JSdHVMYVdGV3AxMXl0KzIx?=
 =?utf-8?B?bXpaZEdDNnlEQWJNT09PdnBjSXR1K1dBVzNObGZ1anNrS2dRL2tWUmNORnRB?=
 =?utf-8?B?eUtxQm1vRXhjN0t1bDVraWIvNkJ1K1pKMnBlZUNRSjhSSzFhN2kwT0dCaEZ0?=
 =?utf-8?B?YWMxbmE0K3JxOXJQbTlMVE9GQkorbFZMc0NoczNaN3FpQkRpSUNqSG8vUVI3?=
 =?utf-8?B?WlFSdkY3L2d4Ylo0SXdPRkdraHBGNFN0SVd5ZGl1OHNnTGo3OFlNUENKVkhl?=
 =?utf-8?B?VFVGU2ZGc00renNTWkhMb1d4QVQ3RVZRU1NoVEF1MjFXWEcxUUxVMlQwMlp0?=
 =?utf-8?B?TTRxVjNibStCZTdQNG5Td1lwU095bllqaGFwWitFYjZlUWNoVHdoK3ZMTFF2?=
 =?utf-8?B?SE9aYXhTajBDN0t2WnBxRkpVY2Q0TUhlMCtTRkdDLzhrdk8zSkk5R1c1Vmti?=
 =?utf-8?B?c1FWcFFsWUtaamFObDAwYXBXclZacGU5NHJ6VUxSTGU3SGVRd1ZmL2NtWWpi?=
 =?utf-8?B?eWxvdGdveUczMGk1OXRGUWRxQWwxZEhvVll1L2VpM1ozMnU2bDlwY08xRDd2?=
 =?utf-8?B?RHlab2l2VmlMeUZscnZtdkxLcjFFcFBNMzJGSVRZQ2JXT25KTEZsajVUbW9x?=
 =?utf-8?B?c2JrR2dnZmNJRmx5L2V0SS9xR0FUZjd5US9iSzVsN250eHdDOG5ZaWtGbFhF?=
 =?utf-8?B?d2JONHMzakNBVHEzLzhSOW1FRkp0dXF4V3lFRHltY25jZ3RiTXEwSTRQY0ZN?=
 =?utf-8?B?SDZHOGxqM29VL1pxdktRanF4L2pPbmxIKzgzNkRpL09pOEtWSGtRNUI5Tmkw?=
 =?utf-8?B?a0FOdGIxZjkwbVlYWEF5YUZXRlpBQUFoOXpQZklBWllWK25JQWR5Nm1ONXdC?=
 =?utf-8?B?S1cyaTJlSUpPT2Z5K2xORk9jV1dFTXNoUGZDRVJ3U0NtRWxiSGd0L2NRR0dB?=
 =?utf-8?B?djJUYU5zREtLTHRQR2VWdTRRc0FhQUFNMHRBaUtzaVJNcElsOE5zd1VaTVNh?=
 =?utf-8?B?RklJaXhwUHRoN1VYc0VhRDVnS2R2MUtyS2NUVTlXWXhqMG15ZG1OSkQyd1R5?=
 =?utf-8?B?MDdOMk5qVDZEVkNJdG85ZithQkxxY0NhR1dXNEdkZUtrTEVQOG1PMmxuN2x6?=
 =?utf-8?B?OTlvUlFkL2VVQTlqRVJISFlIdHFiQjVZMUh2dW1MTnIvbDNKRXNUZUJkcHNa?=
 =?utf-8?B?a1pBeTNsNlVyYUcrVzg4YTVXVjZXR3lmeGVHTDgrcFU2L1JJNXY4amVacEJw?=
 =?utf-8?B?b3U2bmNDaDRRN3NwbGpadUU1MmJYWkU0OExhemF0NkRocCszNENkNkNKckp0?=
 =?utf-8?B?Zmg3SXZPYUtEYUs4NHA0TmhtTCtYNml1ODJQTGZhYTk1eEhVOHpOWHlZTFY4?=
 =?utf-8?B?TGVpdHpLZ1lJNUZtZ2Rqb01ra0JqaGRLWHVldXp0MVFjeHZ0OEdZUVRmMnZN?=
 =?utf-8?B?bXVhaW9nRVQremI0UVRRYnhDcG9qY25VVHBnRTRCelRzQ09pUGtGZ1ZQMmtz?=
 =?utf-8?B?OHJLSEhpanp3U3RaSUQ5RTZETktURHdzSGlWNE1lc2ltU0xWTmFZazVaLzZl?=
 =?utf-8?B?alRocnFDQlplV3ZaYkZmOXU0NHlRTGN6T1pZTXZGelBsUFZ3dmhFd0xYL3F0?=
 =?utf-8?B?Z2FFZVltS0I4ODZnNHNxRHZ4Ry8yTjYwNWUzMXQxb3QvZTRBYU5PWVVkdnNm?=
 =?utf-8?B?SElETzk3cU5LRmJST0ZXTEdOTHJRaCtZcGF2dHhYVHE1bndhQmhBOVBMcS8y?=
 =?utf-8?B?OXRNSW9seTVqVlRqTVhsL05Za1FjcTdEMms3R1p0ZzJJZXFyZk1FN0pDV0Jp?=
 =?utf-8?B?Q2c3cEloam1ubEZEY3FOSE5SMXU0TXlMSm5YTlU1N0xiOUNqQ3JVYVVOdHph?=
 =?utf-8?B?N3o2RTFyT1Y5QWRsSlltZWpGUnd6RHJaeSt6YVNSQWpjelg5YUNGOWlhajl5?=
 =?utf-8?B?NlNWWWIxTHltYzBuY2Q4aEplUm9HdkR1c1FMVjNQRlBjU3FsSXVsbUJRa3BW?=
 =?utf-8?Q?6w0huK5c/LnPev7c=3D?=
X-Exchange-RoutingPolicyChecked: XdlT0ooPW4DIGRYqjD4G6L5UEAPRbLRn/K+Fbmuty0cpHSdgxDdne/7roEdMQ1ELtdUPqYoFBExL/+dlpnNVkRBHSSg+m3zqC6CFL8xNYB2C2x3qIlftzNwhpw6T0LWk5yp0T8M6keFr/E9yirtcR6n08EOUUt4ULMh5uy0sXdlulB0QsNvJQ5aPwm+1WW2J1zw3zpKzJrbFWpEhn4Wv/c+Lw7L+lilIr45FUlDwTO6AWLizTfYWMDVeu4Frh5/5KcKQKs9T2Qap9V12oISHsP7m7xl+V5YPBRrwJexzZR9uM6ooblznNOwkFh73EpPe/KI7f+cC4cASp9IKBbmjlQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7eff5efc-0735-4892-a04d-08df5193d9da
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:19:16.8197 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g0l6BKTU1yJqIWrK+PxXcvLvajEow6DIgtNSMf3HcfjVVe8ST3VnhNqb+7bxDlykkl8rk1FaSwBZcpikFlrVUyx4Lo8aocSoAMlPuBrInj0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5117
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

From: Varun Gupta <varun.gupta@intel.com>

Wa_14028597154 requires the low-4MB GGTT PTEs to be backed by a dummy
page, as the HW may write multi-queue semaphore tokens there.

The PF driver assigns these PTEs to each VF, matching the GGTT range
provisioned for that VF. The VF driver then has to map them to its own
dummy page.

When the WA is active, map the VF dummy page into the low-4MB PTEs
matching the VF GGTT range at probe, on resume and in
xe_ggtt_shift_nodes(), even if the GGTT base did not change, as these
PTEs are not migrated with the VF. Read them back to verify the mapping
and log an error on resume if they were not written. Keep the top 4MB
chunk of the VF GGTT range out of the usable range.

The WA can only be applied if the PF has enabled the GuC part of it,
the VF GGTT range is 4MB aligned, starts at or above 4MB, is at least
8MB and its low-4MB PTEs are assigned to the VF. Multi-queue is not used
during the probe, so instead of failing the probe, don't use multi-queue
on the VF if any of this is not met. Query the GuC part of the WA from
the GuC together with the multi-queue status. Check the GGTT range and
write a test PTE to each of the low-4MB PTEs in xe_ggtt_init_early().
Map the VF dummy page in xe_ggtt_init() before the scratch page is set
up, so the scratch setup sees the final multi-queue state.

Let xe_ggtt_shift_nodes() return an error, without moving the nodes, if
the low-4MB PTEs of the new GGTT range can't be mapped, so the
post-migration recovery fails.

v3:
 - Don't use multi-queue on the VF instead of failing the probe if the
   WA can't be applied
 - Flush the GSM writes before reading back the low-4MB PTEs
 - Move the VF GGTT range setup to a helper (Tomasz)
 - Reword comments and commit message (Tomasz)

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Tomasz Lis <tomasz.lis@intel.com>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ggtt.c        | 181 +++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_ggtt.h        |   2 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c |  37 +++++-
 3 files changed, 197 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index 64b81c0c48a38..065247ed358b6 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -280,6 +280,11 @@ static void ggtt_set_low_4m_pte(struct xe_ggtt *ggtt, u64 addr, u64 pte)
 	__xe_ggtt_set_pte(ggtt, addr, pte);
 }
 
+static void ggtt_flush_pte_writes(struct xe_ggtt *ggtt)
+{
+	xe_mmio_read32(xe_root_tile_mmio(tile_to_xe(ggtt->tile)), VF_CAP_REG);
+}
+
 static void xe_ggtt_set_pte_and_flush(struct xe_ggtt *ggtt, u64 addr, u64 pte)
 {
 	xe_ggtt_set_pte(ggtt, addr, pte);
@@ -493,14 +498,22 @@ static bool ggtt_needs_low_4m_wa(struct xe_ggtt *ggtt)
 	       xe_gt_has_multi_queue(tile->primary_gt);
 }
 
+/* Wa_14028597154: the top 4MB chunk of the VF GGTT range is not usable */
+static void ggtt_init_vf_low_4m(struct xe_ggtt *ggtt, u64 start, u64 size)
+{
+	ggtt_init_ranges(ggtt, start, size, size - SZ_4M, 0);
+}
+
 static void ggtt_init_generic(struct xe_ggtt *ggtt, u64 start, u64 size)
 {
 	struct xe_device *xe = tile_to_xe(ggtt->tile);
 
-	if (!IS_SRIOV_PF(xe))
-		ggtt_init_native(ggtt, start, size);
-	else
+	if (IS_SRIOV_PF(xe))
 		ggtt_init_shared(ggtt, start, size);
+	else if (IS_SRIOV_VF(xe) && ggtt_needs_low_4m_wa(ggtt))
+		ggtt_init_vf_low_4m(ggtt, start, size);
+	else
+		ggtt_init_native(ggtt, start, size);
 
 	xe_tile_info(ggtt->tile, "GGTT usable %#llx-%#llx = %lluK\n",
 		     ggtt->start, ggtt->start + ggtt->size - 1,
@@ -521,6 +534,39 @@ int xe_ggtt_init_kunit(struct xe_ggtt *ggtt, u32 start, u32 size)
 }
 EXPORT_SYMBOL_IF_KUNIT(xe_ggtt_init_kunit);
 
+/*
+ * Wa_14028597154: the PF provisions VF GGTT ranges 4MB aligned, above 4MB and
+ * of at least 8MB, and assigns the matching low-4MB PTEs to the VF. The VF can
+ * only modify these PTEs if the PF has assigned them, so write a non-present
+ * test PTE to each of them, read it back and restore the previous value.
+ */
+static bool ggtt_vf_low_4m_usable(struct xe_ggtt *ggtt, u64 start, u64 size)
+{
+	u64 mask = XE_PAGE_ADDR_MASK(XE_PTE_SHIFT);
+	u64 va;
+
+	if (start < SZ_4M || size < SZ_8M || !IS_ALIGNED(start | size, SZ_4M))
+		return false;
+
+	for (va = start; va < start + size; va += SZ_4M) {
+		u64 __iomem *pte = &ggtt->gsm[(va >> 10) >> XE_PTE_SHIFT];
+		u64 old = readq(pte);
+		u64 test = (old & mask) == XE_PAGE_SIZE ? 2 * XE_PAGE_SIZE : XE_PAGE_SIZE;
+		bool written;
+
+		writeq(test, pte);
+		ggtt_flush_pte_writes(ggtt);
+		written = (readq(pte) & mask) == test;
+		writeq(old, pte);
+		ggtt_flush_pte_writes(ggtt);
+
+		if (!written)
+			return false;
+	}
+
+	return true;
+}
+
 static void dev_fini_ggtt(void *arg)
 {
 	struct xe_ggtt *ggtt = arg;
@@ -563,6 +609,18 @@ int xe_ggtt_init_early(struct xe_ggtt *ggtt)
 	else
 		ggtt->pt_ops = &xelp_pt_ops;
 
+	/*
+	 * Wa_14028597154: multi-queue is not used yet, so if the WA can't be
+	 * applied to the VF GGTT range, don't use multi-queue on the VF.
+	 */
+	if (IS_SRIOV_VF(xe) && ggtt_needs_low_4m_wa(ggtt) &&
+	    !ggtt_vf_low_4m_usable(ggtt, ggtt_start, ggtt_size)) {
+		xe_tile_warn(ggtt->tile,
+			     "Wa_14028597154 can't be applied to GGTT %#llx-%#llx, disabling multi-queue\n",
+			     ggtt_start, ggtt_start + ggtt_size - 1);
+		xe_gt_disable_multi_queue(ggtt->tile->primary_gt);
+	}
+
 	ggtt->wq = alloc_workqueue("xe-ggtt-wq", WQ_MEM_RECLAIM | WQ_PERCPU, 0);
 	if (!ggtt->wq)
 		return -ENOMEM;
@@ -581,6 +639,14 @@ ALLOW_ERROR_INJECTION(xe_ggtt_init_early, ERRNO); /* See xe_pci_probe() */
 static void xe_ggtt_invalidate(struct xe_ggtt *ggtt);
 static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt);
 
+static u64 ggtt_get_low_4m_pte(struct xe_ggtt *ggtt, u64 addr)
+{
+	xe_tile_assert(ggtt->tile, addr >= XE_PAGE_SIZE && addr < SZ_4M);
+	xe_tile_assert(ggtt->tile, !(addr & XE_PTE_MASK));
+
+	return readq(&ggtt->gsm[addr >> XE_PTE_SHIFT]);
+}
+
 /*
  * Return the low-4MB PTEs of the VF chunks in [start, start + size) to the PF
  * dummy page. Chunks not assigned to a VF are left alone, so releasing a PF
@@ -662,8 +728,42 @@ static u64 ggtt_low_4m_hole_start(struct xe_ggtt *ggtt, u64 hole_start)
 	return hole_start + SZ_4M;
 }
 
+/*
+ * Map the VF dummy page into the low-4MB PTEs matching the whole VF GGTT
+ * range from @start. The VF can only modify them if the PF has assigned them
+ * to it, so read them back to verify the mapping.
+ */
+static int ggtt_vf_map_low_4m_locked(struct xe_ggtt *ggtt, u64 start)
+{
+	u64 mask = XE_PAGE_ADDR_MASK(XE_PTE_SHIFT) | XE_PAGE_PRESENT;
+	u64 end = start + ggtt->full_size;
+	u64 va;
+
+	xe_tile_assert(ggtt->tile, IS_SRIOV_VF(tile_to_xe(ggtt->tile)));
+	xe_tile_assert(ggtt->tile, ggtt->low_4m_pte);
+	lockdep_assert_held(&ggtt->lock);
+
+	if (start < SZ_4M || !IS_ALIGNED(start | ggtt->full_size, SZ_4M))
+		return -ERANGE;
+
+	for (va = start; va < end; va += SZ_4M)
+		ggtt_set_low_4m_pte(ggtt, va >> 10, ggtt->low_4m_pte);
+
+	ggtt_flush_pte_writes(ggtt);
+
+	for (va = start; va < end; va += SZ_4M) {
+		u64 pte = ggtt_get_low_4m_pte(ggtt, va >> 10);
+
+		if ((pte & mask) != (ggtt->low_4m_pte & mask))
+			return -EPERM;
+	}
+
+	return 0;
+}
+
 static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 {
+	struct xe_device *xe = tile_to_xe(ggtt->tile);
 	u64 low_start = max_t(u64, ALIGN_DOWN(ggtt->start, SZ_4M) >> 10,
 			      XE_PAGE_SIZE);
 	u64 low_end = min_t(u64,
@@ -676,6 +776,14 @@ static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 	if (!ggtt->low_4m_pte)
 		return;
 
+	/* A VF only owns the low-4MB PTEs matching its own GGTT range */
+	if (IS_SRIOV_VF(xe)) {
+		if (ggtt_vf_map_low_4m_locked(ggtt, ggtt->start))
+			xe_tile_err(ggtt->tile,
+				    "Failed to restore low-4MB GGTT PTEs for Wa_14028597154\n");
+		return;
+	}
+
 	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE) {
 		if (test_bit(addr >> XE_PTE_SHIFT, ggtt->vf_chunks))
 			continue;
@@ -694,16 +802,9 @@ static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
 	struct xe_device *xe = tile_to_xe(tile);
 	u16 pat_index = xe_cache_pat_idx(xe, XE_CACHE_WB);
 	struct xe_bo *bo;
+	int err = 0;
 	u64 pte;
 
-	/*
-	 * TODO: SR-IOV VF support for Wa_14028597154 is deferred to a follow-up
-	 * (requires PF 4MB-aligned VF GGTT provisioning, low-4MB VFID PTE
-	 * assignment, and VF dummy-page mapping).
-	 */
-	if (IS_SRIOV_VF(xe))
-		return 0;
-
 	if (!ggtt_needs_low_4m_wa(ggtt))
 		return 0;
 
@@ -716,7 +817,21 @@ static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
 
 	scoped_guard(mutex, &ggtt->lock) {
 		ggtt->low_4m_pte = pte;
-		ggtt_restore_low_4m_locked(ggtt);
+		if (IS_SRIOV_VF(xe))
+			err = ggtt_vf_map_low_4m_locked(ggtt, ggtt->start);
+		else
+			ggtt_restore_low_4m_locked(ggtt);
+		if (err)
+			ggtt->low_4m_pte = 0;
+	}
+
+	/* Multi-queue is not used yet, so the VF can still go without it */
+	if (err) {
+		xe_tile_warn(tile,
+			     "Low-4MB GGTT range %#llx-%#llx not writable, disabling multi-queue (%pe)\n",
+			     ggtt->start >> 10,
+			     ((ggtt->start + ggtt->full_size) >> 10) - 1, ERR_PTR(err));
+		xe_gt_disable_multi_queue(tile->primary_gt);
 	}
 
 	return 0;
@@ -839,6 +954,11 @@ int xe_ggtt_init(struct xe_ggtt *ggtt)
 	struct xe_device *xe = tile_to_xe(ggtt->tile);
 	int err;
 
+	/* Before scratch, as the VF may disable multi-queue here */
+	err = ggtt_map_low_4m_wa(ggtt);
+	if (err)
+		return err;
+
 	/*
 	 * Multi-queue misses engine GGTT TLB invalidations (GuC lite-restore
 	 * skips the full context restore), so skip scratch: a stale translation
@@ -868,10 +988,6 @@ int xe_ggtt_init(struct xe_ggtt *ggtt)
 			      xe_bo_size(ggtt->scratch));
 	}
 
-	err = ggtt_map_low_4m_wa(ggtt);
-	if (err)
-		goto err;
-
 	/* Also invalidates GGTT TLBs for the low 4MB entries above */
 	xe_ggtt_initial_clear(ggtt);
 
@@ -945,23 +1061,48 @@ static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt)
  * Ensure that all struct &xe_ggtt_node are moved to the @new_start base address
  * by changing the base offset of the GGTT.
  *
- * This function may be called multiple times during recovery, but if
- * @new_start is unchanged from the current base, it's a noop.
+ * This function may be called multiple times during recovery. If @new_start
+ * is unchanged from the current base, the nodes stay where they are.
+ *
+ * When Wa_14028597154 is applied, the low-4MB PTEs matching the VF GGTT range
+ * are mapped to the VF dummy page again on every call, even if the base is
+ * unchanged, as they are not migrated with the VF.
  *
  * @new_start should be a value between the WOPCM size and #GUC_GGTT_TOP. VFs
  * don't have access to the WOPCM size so we can't test against that.
+ *
+ * Return: 0 on success or a negative error code if the low-4MB PTEs for the
+ * new range can't be mapped, in which case the nodes are not moved.
  */
-void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_start)
+int xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_start)
 {
+	int err;
+
 	guard(mutex)(&ggtt->lock);
 
-	xe_tile_assert(ggtt->tile, new_start + ggtt->size <= GUC_GGTT_TOP);
+	xe_tile_assert(ggtt->tile, new_start + ggtt->full_size <= GUC_GGTT_TOP);
 #ifdef CONFIG_PCI_IOV
 	xe_tile_assert(ggtt->tile, ggtt->shareable_size == 0);
 #endif
 
+	/*
+	 * Wa_14028597154: the low-4MB PTEs lie outside the VF GGTT range, so no
+	 * node covers them and they are not migrated with the VF. Map them again.
+	 */
+	if (ggtt->low_4m_pte) {
+		err = ggtt_vf_map_low_4m_locked(ggtt, new_start);
+		if (err) {
+			xe_tile_err(ggtt->tile,
+				    "Failed to map low-4MB GGTT PTEs for Wa_14028597154 (%pe)\n",
+				    ERR_PTR(err));
+			return err;
+		}
+	}
+
 	/* pairs with READ_ONCE in xe_ggtt_node_addr() */
 	WRITE_ONCE(ggtt->start, new_start);
+
+	return 0;
 }
 
 static int ggtt_insert_node_in_range_locked(struct xe_ggtt_node *node, u32 size,
diff --git a/drivers/gpu/drm/xe/xe_ggtt.h b/drivers/gpu/drm/xe/xe_ggtt.h
index 7b5221d6f733d..22cf19d2b8eb2 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.h
+++ b/drivers/gpu/drm/xe/xe_ggtt.h
@@ -20,7 +20,7 @@ int xe_ggtt_init(struct xe_ggtt *ggtt);
 void xe_ggtt_resume(struct xe_ggtt *ggtt);
 bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt);
 
-void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
+int xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
 u64 xe_ggtt_start(struct xe_ggtt *ggtt);
 u64 xe_ggtt_size(struct xe_ggtt *ggtt);
 
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index 6cad30e4a892b..f28af714e7849 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -10,6 +10,8 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 
+#include <generated/xe_wa_oob.h>
+
 #include "abi/guc_actions_sriov_abi.h"
 #include "abi/guc_communication_mmio_abi.h"
 #include "abi/guc_klvs_abi.h"
@@ -38,6 +40,7 @@
 #include "xe_tile_sriov_vf.h"
 #include "xe_tlb_inval.h"
 #include "xe_uc_fw.h"
+#include "xe_wa.h"
 #include "xe_wedge.h"
 
 #define make_u64_from_u32(hi, lo) ((u64)((u64)(u32)(hi) << 32 | (u32)(lo)))
@@ -535,9 +538,12 @@ static int vf_get_ggtt_info(struct xe_gt *gt)
 	 * xe_ggtt_shift_nodes() may be called multiple times for each migration,
 	 * but will be a noop if the base is unchanged.
 	 */
-	xe_ggtt_shift_nodes(tile->mem.ggtt, start);
+	err = xe_ggtt_shift_nodes(tile->mem.ggtt, start);
+	if (err)
+		xe_gt_sriov_err(gt, "Failed to move GGTT to %#llx-%#llx (%pe)\n",
+				start, start + size - 1, ERR_PTR(err));
 
-	return 0;
+	return err;
 }
 
 static int vf_get_lmem_info(struct xe_gt *gt)
@@ -729,6 +735,23 @@ int xe_gt_sriov_vf_query_config(struct xe_gt *gt)
 	return 0;
 }
 
+/* Wa_14028597154: check that the PF has enabled the GuC part of the WA */
+static bool vf_low_4m_wa_enabled(struct xe_gt *gt)
+{
+	u32 key = GUC_FEATURE_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64;
+	u32 enabled;
+	int err;
+
+	err = guc_action_query_single_klv32(&gt->uc.guc, key, &enabled);
+	if (err) {
+		xe_gt_sriov_dbg(gt, "Failed to query Wa_14028597154 status (%pe)\n",
+				ERR_PTR(err));
+		return false;
+	}
+
+	return enabled;
+}
+
 /**
  * xe_gt_sriov_vf_check_multi_queue() - Check if multi-queue is enabled in GuC.
  * @gt: the &xe_gt
@@ -737,6 +760,9 @@ int xe_gt_sriov_vf_query_config(struct xe_gt *gt)
  * Query the GuC and don't use multi-queue on the VF if it is disabled there.
  * If the GuC can't report it, assume multi-queue is enabled.
  *
+ * If Wa_14028597154 applies, also don't use multi-queue if the GuC part of
+ * the WA is not enabled.
+ *
  * This function is for VF use only.
  */
 void xe_gt_sriov_vf_check_multi_queue(struct xe_gt *gt)
@@ -763,6 +789,13 @@ void xe_gt_sriov_vf_check_multi_queue(struct xe_gt *gt)
 	if (disabled) {
 		xe_gt_sriov_info(gt, "Multi-queue disabled by the PF\n");
 		xe_gt_disable_multi_queue(gt);
+		return;
+	}
+
+	if (XE_GT_WA(gt, 14028597154) && !vf_low_4m_wa_enabled(gt)) {
+		xe_gt_sriov_notice(gt,
+				   "Wa_14028597154 not enabled in GuC, disabling multi-queue\n");
+		xe_gt_disable_multi_queue(gt);
 	}
 }
 
-- 
2.34.1

