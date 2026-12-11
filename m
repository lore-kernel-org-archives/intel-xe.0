Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FB1606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 18:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e8lfs6RV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50B2910E36A;
	Fri, 11 Dec 2026 18:46:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7222710E36A
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 18:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797014772; x=1828550772;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ExlRpIRYb6TzymcF06FaLwyC/PyrOlHbNvN7p4GKn2w=;
 b=e8lfs6RVE9aBu7RvbqSCPBmSsyVwwbeBeKQoMnnFlB4esh0uf+34Fgzf
 Aaqzb0eYnIPCrRe4/Xw+fK+ZYWGUnanIJ4EnexaUpepChOAZNjQOVFUKG
 ct6jUbPcQDAEFjADHhX0GRhDPHu7Bl7E8Qt0WETXB/q4W084B1U+/+T1k
 YytKr4W8MQBZ4u0gohmDwojh+12HHMFCKRy/mSgm9DFhicF3HfwJI6EAT
 8TgqJp05RYvGbnX/rSj153dvam01++Z4b8qxHN11+jfy70kbxG6c6Ei2t
 0MwsLSwWMqwjZqrwyTzbYVuWesJfKdy79S76a8lUH42ABIgkDYj23Vwex A==;
X-CSE-ConnectionGUID: c7De1r8aQ/mqlpd6zx/znQ==
X-CSE-MsgGUID: tNVEi8FkTLWKl6x0SBwFMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6021380"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6021380"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:46:11 -0800
X-CSE-ConnectionGUID: qHC4I08RRiqgjvsQ5Ev0uA==
X-CSE-MsgGUID: 3VjrZYi6Sc6UXUYgK+/R0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16510243"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:46:11 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 10:46:10 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 10:46:10 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.61) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 10:46:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WC2QfgEcIJ5ZCg6tuorfwWz1xNMuSN1VYqe/NC4r8XHtQGWRBqFE38Tbf7TZLe5KhyCwATcVFeTlBuKyUQNof8EKdnPhcoQr7M+gHeholHyL2FBrQytvFnFr9iNdBfZRq3FLX1rIyHF2CE7D5CAD1rdaNCMa/3qt9CWlJo+Z8V6ZJLLu3kN3mhB3qWS5hDiaOK0EUuHGmt9UhE3FoAWSkqw+lL3XWtBTS+CaF5/SoQMeS9DkOw76foywKPQiRyXBYzUpEvAVhZcy0yWCqfjs+LrVsdPgOl3xKWFc1o3nkat1FJDLvcPjhma9e5j8nkzn7N+h5IfdGPJS745BAG7LNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ExlRpIRYb6TzymcF06FaLwyC/PyrOlHbNvN7p4GKn2w=;
 b=cOSBfks91jX1gO4kk6ISpRy1BDAeE2zJOR6Phz38ExJhag7N3khyxBiomyuYfjOsaGGrRY2F19vPKpyxoCulaT1s4pz5siXoH8g3WRWwe1cw7XicnbY7WUREn6bxOm3nv5wZRS7jDdUBjpXpdrI5GTKgDU/uMu4w5tkmjuSVpK95/O1t09+6AAMdHkf9wH5W9j6bqu1QtY3/3FE+utJnGELoXTvb532Cfa9rYUy9sR9ke0T93aOrJG7BmFb3rb2xk9uFEHAm3t7kmVZyJwRaDmltvdok09tfAQ+K3OznpBYS29FqTxx49wauQKDsxv/zwq1MnncN9A1Evbfi9F3h9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by IA1PR11MB8830.namprd11.prod.outlook.com
 (2603:10b6:208:599::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 18:46:04 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:46:04 +0000
Message-ID: <3a9edf7a-fbe6-48b8-b807-3244ed13d378@intel.com>
Date: Fri, 11 Dec 2026 10:46:02 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: drm/xe: Enable read L3 caching for all engines
To: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: Matt Roper <matthew.d.roper@intel.com>
References: <20261211084005.2115895-2-balasubramani.vivekanandan@intel.com>
Content-Language: en-US
From: Daniel Charles <daniel.charles@intel.com>
In-Reply-To: <20261211084005.2115895-2-balasubramani.vivekanandan@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0197.namprd03.prod.outlook.com
 (2603:10b6:303:b8::22) To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|IA1PR11MB8830:EE_
X-MS-Office365-Filtering-Correlation-Id: b7d3a624-ae64-4663-46d2-08df57b702a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 2xodsD6VSVAT1TCvZ2EcqFK5j/GddEAiaTguEBhq6RWB+SLMS+Lxcvz/9sW4R3mOGUK1yKXuzophiYQGi897VxMaeoj6K7Qjr9AnhaJpewWbRYDk0Sxq+Sf4ejcwZjVVQhKzl80e8c0Q/FEz94tIQa5Pg/ipcNw33jA6jozFW756Po+etHGRgCOuGpsVhFMXGkvoF0rh32oFK0AMCTMNWBkK/5h1zPcFOSA2K45XlUWLNeaH4ZQ+l5LBjHuabLlWDSeqq+wn/gqaQIM/kP1LCoIk5+DdmJyRD3zL47nRUXEtEUpmBo1O/HTLMojvrKb8m033PRkp+kr8CnvKIIJiYIqk7RrPAwKoUAXWcdcBcbb9wN0Ob5jamNJui9stLAi4yylMh5iHn9/rbfgZGbe9FaRFPI8HEGDvuHK0ePGECQtct7VywGWEQUlnMOvtUNv8tDxH9i48Oj4nSOJNzaeLkztKNafmIJU0zxk4Ywtu/H4NiTl2e7gCWlQcwfYtQGcjiDHl4OMJi3OQ8FCnqJhNZ0NL5DnbhHECWhLsyKqIXUpc/ItX21qpHLUJP/S/jtjvJLS7kzSdAhLEKnzdKqTH/VZYicpWgPGU5CjcD8Xo2tSfRwd8Tz4Ne3AXBYRYGaVX/8bs3H+Zhv+z8mb/v3T1PT9RKv79jBziv9hEzrp25J8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b25wZE9PWWYzcnd5bXlOVXc1LzVlcm01dHhWVkpHMkVQZ0lPcW9ZeUpCenFX?=
 =?utf-8?B?SnBsL3c5MFJrVlF6UXQ2SEtTdVUwVVNwU2xFaGlsYmdQSnJ5ZUp4OXpsc3Ni?=
 =?utf-8?B?MFlBVEkyUXl5c1ZzWm11TWpybzZ4Z0pmV0pvM2FOVEMxcnZROVVvL3RPdmhx?=
 =?utf-8?B?WkR1Ri8rMVlhOEMzWGpUeUhsMTRTK3dxQnJOeGNjK0JoQm9TanBIUGpQM29I?=
 =?utf-8?B?dkpwdWxROS95SkJUU0pMOS9Pbjd6WHhjeDMwZGpjdXhzUHNtcnl3SW1XbHUz?=
 =?utf-8?B?L2xCYTRyclMwV29MU2EySmdhUE1GaXR3QUhmQk9WeGh0dDhsV1ZTWkJjS3hD?=
 =?utf-8?B?WFhxRUM5MWdJQ0NwK1g1ZEtvcURmWk5JNTBRMVo5TmdiUW5hVGJSWVdMU1gx?=
 =?utf-8?B?QkoybU9pWDM1b0JKdXU4RDI4THRXc0svU2VOS014V3A4MEJ3enZmSXBGbDZo?=
 =?utf-8?B?TG12cFpma2U4ekZRSjgyaUllN29PN2RQdnlQNlYvRXNmSzkxbm0xL1I2ek1J?=
 =?utf-8?B?dC9sdjRtQ21tM0Z1ZHNhd3I2enI5dy9tRkRpTWE4eXFyMkJoVmpsOEtsRzlx?=
 =?utf-8?B?c0l6YXpKd3lUMFZvSFFlUnRCS1dGMmc1NlRuUGdJdUJzZ3RqRlVBUHB4V2lZ?=
 =?utf-8?B?dlNaaENSVWIydHJvNFMyVkk0dThiUnBkbWV2VGxIcWZEUmNOQzc4eW5yWllE?=
 =?utf-8?B?Vm50bXZvY3BaWUc0TEVjTmp5QU91L3V3c1RJT1htYUFFOHJLWkJTVlUrTitT?=
 =?utf-8?B?MjJ3dW90NmZ3dUFWb1ora3BNanpEdmxxS0VYc3lwS0U1b0pwalZVQ2M4bEhs?=
 =?utf-8?B?WFhtRVIzeFJ5cHFlUGZZakwvZzhlT1BUYW9tc2YycW9zbWpwVnZFOVdGOUFI?=
 =?utf-8?B?RE9jT0c2VWJ5NFRKSFg0WDJlN2lWczVBVnRPMXNzK1NaekVCdjNGUnVBdW0w?=
 =?utf-8?B?Q3RHZnBkcnFpTVF4ai9uVlBHZHZKMXBvR1FyVnU5MDNCd1pRZ3dJdFRVenIw?=
 =?utf-8?B?Wm9GUXNoYThoUU45c0hobDBWQ0JpdmR0VURHMko2c2FjaTY5cnlBbHc1US9n?=
 =?utf-8?B?VDdOb1NFNlVzMUxQcEtoVitMWkpUSkdOcEx5cmNxbXp0bXdQUGlaQjNheEFl?=
 =?utf-8?B?Y2tpbUlVeC81UHFmSXhUdEs1c2xGSFd5eUY3ekxkZm45QW1oa0x2Mkgxd1Ny?=
 =?utf-8?B?cXk0U25JNGhYSWQ2enBPSGdmbHFCUEgwc3E0Uk1tZm9YMGdLZit5elROUjVR?=
 =?utf-8?B?ZG9xdGcxUDVMQmtDdkhUYnQwcWJiZUtneW5DTmZHeDlwaUFic1NGNGhpd1Vr?=
 =?utf-8?B?dmdDWVJYaXlWQ1hBcGx4b3pONTBsckRjWjdiZnJFTHhjWUdRNzlHUzdGbTBr?=
 =?utf-8?B?Uk8zcVk1bFkwWnNwRkNSeStmNHNpQ0pxYkhhaVpkSEdKampERDNIc3Y4L1N0?=
 =?utf-8?B?VDhRRUwydU5tb2ZoNm0vWEE2WDZBLy96c20wWkdjMU5aVStNV0o0NFNva1ZB?=
 =?utf-8?B?YUJPRnBxdFpacmRXdTg0alZuNXlZY0F2S29leGN2bFFYc25jU3Zjb2wyQkl5?=
 =?utf-8?B?eHplcCtJcElDNTM0NUxJZ1RpWnNma0RTd2E3aEpJK1Q1QldFRUJTNHBJWmpC?=
 =?utf-8?B?bUQ4VHV4OUZMVXVxVW5pOHhOSHI0Y1V2S1NZTnErNmg2emh4TTZpM05mVHdH?=
 =?utf-8?B?SVNUQm1laFh0dDVMZkFybW9mNVdML1crR0lrRi9CeG5vNDNpVEp2eWJoeFVZ?=
 =?utf-8?B?dnBINmQ4K3lEbEFHRExTc1J3N1pRcEF4Kzc4REV5RWhDR3pySkt6eWtZQ1Jp?=
 =?utf-8?B?ZitZNXpWQ2lsWCtCOU8zT3hCcUkxWEpWQWR4SUhkZEhPWGZXalZ5OUNLb08z?=
 =?utf-8?B?VFhaSi9rVGFSRE96ck1pUUtRY0Ziai9pY0o0dG5tU1JaVXd1UG00MExJNk8x?=
 =?utf-8?B?MC8xL3NnaHZBSXpra1M3eExTaU9IeWRyQktkZWdQMklzWXl0QTVCYlpSVGtR?=
 =?utf-8?B?d0R3WWFTWW1rWGF5M0luZ3N5L2VYbVRweGVmbmZBSDhscXBjZ0ZnUnNEWm1q?=
 =?utf-8?B?d3VDZ0xTbG1OSy9CNXBLcGJCYitZMC8vK1ErVEh0Y25LK1RZME5yNUI1dWxU?=
 =?utf-8?B?ZkJKWlRhOC9pMVFjMmZKRUdmakVzWENZVVNCNW4vZnJGMmRTRlVjMUV4TkJz?=
 =?utf-8?B?T3h0RzhySjhLQ1NWeHN1SlNndmluZzVDUE93U1lXSEdpU2dqVWdCYXlIeUhw?=
 =?utf-8?B?UFpDdk1NRDNNNDFUOVMwYkRLaG1BN0R5Rm12TFU0dFplYk1Hc2Mramhpbmdm?=
 =?utf-8?B?NHJqZUljbXhWOGNCMDhtcFQ2Si9wWkUzeTlJUHA2SUdLSHpYSTBRL1ZKV2JB?=
 =?utf-8?Q?RqhWhTj5TKyrJGzc=3D?=
X-Exchange-RoutingPolicyChecked: KBrOjtOJ+SUzJryWr8ZxRbhR7Pt6qVMWXxpHiT3hhC9mWxzxOV1sl05A/vaU0jIG9RY0hlf0MFx4yQ3LgCZL/CxmnKpJ0lcaaZiAdQNFdgbanh32tXdco+Uuk3+3dYinH0wOV16uGFfoGZCUt/88TK89YttPTOfZ0eMdQ99E4aCJkHN1B920M42bUZZB4vZUKZ7TLBagDhhJlMo2NdMh5MEnArvE5VJz7/SbUsNzXej8fUk1aWijpjWA6/kLBuRAEFpxJW7QsWwYjlQ06BO3leuA9+m09FzA2u989XA2OsBYQmAXx/B+p6k5IqbJcMS9YrJTUjVLSlCK9BNWNRepbQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: b7d3a624-ae64-4663-46d2-08df57b702a0
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:46:04.5982 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yq+BxJgLS0OIPMRdbM6UGUCCE/E02UBEtr8lYs7reAzn2TZqA/+r5gie6PZ/kIaD7PGLnzgXCJuJj+ntB3bpd6yFzaGHY+HyJPBkkpbX/gY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8830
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/2026 12:40 AM, Balasubramani Vivekanandan wrote:
> L3 caching for CS reads was enabled only for Compute as recommended by
> the Bspec.
> However, it was a typo in the Bspec. It should be enabled for all
> engines. Bspec has been corrected.
>
> Bspec: 72161
> Fixes: 328e089bfb376 ("drm/xe: Leverage ComputeCS read L3 caching")
> Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_hw_engine.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
> index 959661ecb1a26..ec97931ebcbe3 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> @@ -413,7 +413,7 @@ static u32 ring_cmd_cctl_val(struct xe_gt *gt, struct xe_hw_engine *hwe)
>   	struct xe_device *xe = gt_to_xe(gt);
>   	u8 mocs_read_idx = gt->mocs.uc_index;
>   
> -	if (hwe->class == XE_ENGINE_CLASS_COMPUTE && IS_DGFX(xe) &&
> +	if (IS_DGFX(xe) &&
>   	    (GRAPHICS_VER(xe) >= 20 || xe->info.platform == XE_PVC))
>   		mocs_read_idx = gt->mocs.wb_index;
>   

Reviewed against bspec updated article and it lgtm

Reviewed-by: Daniel Charles <daniel.charles@intel.com>

