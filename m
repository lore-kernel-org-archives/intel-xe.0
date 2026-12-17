Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE461606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T573tlgD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7928910F0D5;
	Thu, 17 Dec 2026 22:04:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11FF110F0D5
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 22:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797545057; x=1829081057;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=woWsWt7JE/4e7F6LAoRaWrNwI48myGCueWWdheE5P7I=;
 b=T573tlgDivQ7sek05i8Dgz9pUaBhDrf0raDak926qqwLdGwV0yc5d17E
 vYLds+h2rB0CPZHiC+GPtuRxKdqAQOecu1dtomtFyAk3HR+mlX/rjccR3
 Zm1O9yog7ICJW/4Jy0FpXhr0S3ppshFX6NXS7j2r2f7Rd3w9rlml+Egj0
 xMTSiE2RWAFLJp46Z5WsDqDV1Wrz14vAL19j5jHx30nLAy19GVFYm3dt+
 r4/oV5+3bFPcSEyRM+u07WK5mrqQRREEC3ow/7d0D/Jbgfwvf05mbs7Li
 0zbkzi8imNOLBq82A99MEW6CDt/fOPJVZnRU8vx65KpXJOaxYz5lk3Mz2 Q==;
X-CSE-ConnectionGUID: 9rMuwWCxSFSk/wBgqVj3IA==
X-CSE-MsgGUID: jZJL5o20RqW0t1fPE8Ix0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6694792"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6694792"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:04:16 -0800
X-CSE-ConnectionGUID: IjP6JPTKR3+zj1FgGc4qsw==
X-CSE-MsgGUID: yKYl04AAS8+fPDIZF3LVKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9326412"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:04:16 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:04:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:04:15 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.1) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:04:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tAJez85RTyF4U6zVdVEC5jCBk9NPDKrlzfLlq0CbOc9ddHFoc6c/EHs5p9gANjQ4Z0/i4FCcqeyhEHDpR8xiWt+pqCobRfobLOfIadafOPMYgIwZ9WjRZO45DWmEmxetaWrYv8ELoF4x0OJqhS1cA1wz/H4M/eaqRgmhsJBPHlGQZySbbjtnxedoRXM634TJkwWEosBLzoGb/+VNPEkSmaMfnT/z5Ozp8JMZkk6Y/f6IPCkrZ8PZ8HOi8yu3rYBr4ndZJ0pw0fK+TM/+IJdQDY+PLW4pelxxu0m2aL6E1Oc4iGER+qfCul0K5ycwvSx4/7KADQtDun6QnXO6s1TVSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=woWsWt7JE/4e7F6LAoRaWrNwI48myGCueWWdheE5P7I=;
 b=lrzGow7QHgo0L/CXAxH+SGko/2nBeTHxwxB+eRdZS22Ad8SxH5RhQ5V1nY/c8bbO56cK8lIhSjN6/0rLporhFad2hmFYLJ9NgaZJ9de/m3/Pw6oJOV47ikWFGq0FF3qz9auyKoN56EPsgU3FIt5JmPQI3QY7TEDV0os9vPHRayUOS7pfaiHSwrMaC2n+zwEJlhfQLwAHmpwqyOpGNupZ+Wfl9LtPNhfF/nJZ0EKWeFgu/THD0B8fz36eYmVX7EY4fY/VgZP7FD7WpZTt80olrsWhmf3o7DQxrxD9QK0rdiI56Z+071B9HR+qnLDVvT91+HDd3Jm5GRBkq53b61DygA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by LV2PR11MB6070.namprd11.prod.outlook.com (2603:10b6:408:179::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 22:04:05 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:04:04 +0000
Date: Thu, 17 Dec 2026 14:04:02 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <matthew.d.roper@intel.com>,
 <rodrigo.vivi@intel.com>
Subject: Re: [PATCH v2 1/1] drm/xe/wa: Implement Wa_15019958655
Message-ID: <ayRcUkBXZdxzrdPk@soc-5CG1426VCC.clients.intel.com>
References: <d0ad8bdc7daf9759f8d674acea7851e95ab3291c.1797540510.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <d0ad8bdc7daf9759f8d674acea7851e95ab3291c.1797540510.git.harish.chegondi@intel.com>
X-ClientProxiedBy: MW4PR04CA0293.namprd04.prod.outlook.com
 (2603:10b6:303:89::28) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|LV2PR11MB6070:EE_
X-MS-Office365-Filtering-Correlation-Id: 18afc15c-3481-47ff-fb93-08df5c89aa07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|18002099003|22082099003|10067099003|260925021911599003|260925021311599003|261022075727099003|260925022911599003|261102130727099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: e3S59VqaoaSgE2acLfJ6/5dtp/WnE3urzv47onsOS1vukjslLSG8aUHsDa4svqSF//3/i+x5iLGaq++OYvPKTMDWF5AZo0buAzCzgRM7xWuBFsU9ltboK2vdG9Me3dgGye6X8zgYW4nupMxFHQdN7BLFKd/ne0iN/z68uh3Y16KsquEWM4tSz7oCblZqw8OfgzvyKHqSWvfrLASdQbtFmoTf6a3w+vcBzfkru9/wsg30ObYlzGmb8pBtJS8IG3gz4pa9rDM0HJuZ+KX9tzXxWhg8MRvKu2/fzuc+W0zs2rzRpfPmYODTVsh/4BcP/zc0GP06X7QXhNpEgniWcGe1495VCOBnjOImStqWB3Ti6izI0wM/x9OhU4SyyUmJq+uryOtFj7e7TQrmHBBaIvUHdJMp2VCfffxOAvZHP/RSeiSardQNIb5lACxubWRqMaI2NcmoqRU0I6ni0G3NXlk1JaMQTM5Zj6XcfuPKlLiYvJFe150jogUUBAJ4y6WDj+I3ZPjRAyvSAHmgXyx6NzJfY9oiCfcM+7RvH2jx4QdmmQks64jGnwz6EBECkP197I0G7xahrU7MLi+83nH172JzREmqO439F+6COJ9aiLYWIkinqRLcoz38vmZZr4JGX07ujpx1c4ePgFzg3VSBGKV/p1OK6TR1230MGRVDWfMExMY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925021311599003)(261022075727099003)(260925022911599003)(261102130727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2ovRGJQaTBRVXhuSitoMkdGV25zZDVNaVdzQ2J1djJMWXd6TnJ0UWR2TUxS?=
 =?utf-8?B?WVU3SkVvMDNWeVV1eUYvSmxvQ0lmaTcvOGxOVTFuSFhGQTk5U2hyK3g1MkpY?=
 =?utf-8?B?WDhQbFMxMEFOdVV4UXFGb2xGZk1ITTNtbXhsWkVOb3ZUcWoyTWljeHVFRVhD?=
 =?utf-8?B?UmtKcWNyYVlSalVHN1dqVnhDTENYRS9NRWxIZkZiMVJiYmdiN0pRT0ozYkY3?=
 =?utf-8?B?UkZQMkZ6L1hZODVpVmloMUVlYUpYeTdGa2NWZ1ZzNTNlV3hwb2o2bjFaeFRN?=
 =?utf-8?B?cUJUeHF5elJQRXBxMFlEZWNGbTBkMVA3aURtZWdVUzJkekhORXpRRTA2SGNH?=
 =?utf-8?B?Wk5taFByTHVrL2orMXp6NkZJR1h6WkZxbmdPOUIzeFhEaTJlZUdQZmk4dDFz?=
 =?utf-8?B?MmdSMzdYUFVBY0NjVE1XVDEwdFgzajgvQ296SndJa0pqU05od0Uzd1hUMjRr?=
 =?utf-8?B?QlZxQzNPSTh5VXAyTERVcVBFZ28ycS82Rzl5RW9seFVZMG15cVFLNy9uL0Y4?=
 =?utf-8?B?cHpjTDJHay93MFBTVXhDQTdBUkM1Z3ZiM1lFbGxYWkpzcVNBSFU0MEhMWFRO?=
 =?utf-8?B?WC93KzFnU3dEZ1pibWlxQkN3blJTSU1uWEZrTkZZQlVSNVR6aGk4RlNsRlNn?=
 =?utf-8?B?QW5NUEd1WlM0ZDFMbmY2cXA4VFp3YU9FbGJ4ZXIxYi9nWHFNQS80dkFMOFE5?=
 =?utf-8?B?Z0JCNFZleEY5amRURlh3b3M4V1hoQUViOEFqYmN3M3pZVUNWY2VPMEVOS2Fo?=
 =?utf-8?B?ckdEVXdBakVZYnlFZm1UcnBvQkZ4RVd4Y0loQ2NJZzVoVVdHS3B2QlVtNU5N?=
 =?utf-8?B?RTZod095QW8zaFFLdTZYQXlUbkFaMmdVMWw5UEo5aXhJb2lYU2pPYXRDOXBr?=
 =?utf-8?B?RmVHbmRuTFBEVGNYVFJZYllGdmd3dDFkMm8wK29ybjlwOFpOVi9KaytNNXJr?=
 =?utf-8?B?Kzc1djhNOU9VVXBWdXY5Wk5YZWdzeVl5VmR4Mzd2L1UrVGxndXN6WUlUNElk?=
 =?utf-8?B?dDJ2cWhDcjdmVWxvRWdtWE51QkxBNmFRR1pUWDhIYXVLNEFPZkxDL2FvRFgr?=
 =?utf-8?B?czF5anZicTRlTnQ1NXNoaFhrZ2lETmw1ZmJiM1ZtYmpTZDRRb3AySkVtbXNR?=
 =?utf-8?B?bC80VUlKYUVma1o0OVhnMUtqL3hzMDVnZ0pPRCtaTDR5eDdwdzNUWkpyb011?=
 =?utf-8?B?TGlDNTNMbkZLL013UnJiNGdzMzRsRlBCZ2ZSME96TmxqSWNzZDRhUzU0YS9C?=
 =?utf-8?B?TWpCYkdnVEloSjY0cG9WdHh5Z3BQem1mOUlweGIvYzBHTzVYeEl4SFp6UnFs?=
 =?utf-8?B?bTZsUGxHUkdKMmhUb0hJL2Z2M2JWYzNaM2pYRGZSWjRCSEc4QXVRZWgwaVdI?=
 =?utf-8?B?SUdqSWV2bkhsVW5MQ3c5R3VWQ21SWW1ydDU3OEluZElJVnZmdTVMMnBXaFlJ?=
 =?utf-8?B?cThpNERoMk5md25KVWZOVUx6VTZ5d3V1Slg4NmVIZG13SzZLNHhkQjFQOHg0?=
 =?utf-8?B?bGkvTjlTU1gzT200T2UzWjE1c2Y5b0Zqai9SOTN1Tzd5bjRxcVVtaGtkVEwr?=
 =?utf-8?B?dCs5R0lick94VStCcC9ScURsVUQ0TENMbnhLQzNxRUVRR1FBZHdQcGR2T085?=
 =?utf-8?B?VTlXR3I2MGJBS2cveEVlTUdKZlo1UnRUaEFneGFkbjFhcFhRQU00WVVKb0xJ?=
 =?utf-8?B?aUV3RjBLanJsbldDTm5ZNUZYU2J6QjRMZlY4NXlyM1cwK0xhRDVmdlJZOS94?=
 =?utf-8?B?d3FYSVlGY2pXTmRMRHJudzJ1dDhwVE1PQ2ZoV0NMY1JGN1VFUkpHTXdCemlB?=
 =?utf-8?B?MjhsQS9Ddm94SHJFNDgzb1lmbmVFcUtUcUxTakkzMENyVkpBSnJzNFdMay96?=
 =?utf-8?B?K24xN1FBakl5em9NSHRIemE1UnVVYVVPQ1JRS2FMVlUxcjVxb29vSWhKTzVi?=
 =?utf-8?B?UDJlWW9MT3JwMGdaL2pSYmJqWC8yUnZUZUk2WGVDNWFTeGJkR1hpNGlzZW1T?=
 =?utf-8?B?NjRZQlhEYlVmLzVnN1Yyb2llSzRvVkpCVW50Vzd4N0tkZUdpYnhEa0JneHds?=
 =?utf-8?B?dWtvZ3lTVlU2akE3eU5BV0RRYnF5aUFremd6aDdIWVdEczBKcGwwS1NJeEw0?=
 =?utf-8?B?TjVqY1E4bzF0SkI1Nng5TFgvNkxaN0JDSHZjOTZGNVA2aHBlTEtUQy9qZldF?=
 =?utf-8?B?RHF5R2p6eXdja3FzMjh5RmhhdnpvOFA1L0hHV2o1MktSMWR1TGs2MVByaHA2?=
 =?utf-8?B?dWlZSEZJSm5pdHh1djZ2UG5IR01ZcmFCSERPeGEwMVU0R3lUS2JyT0FFSkph?=
 =?utf-8?B?Q0JUTHNoSHBaS0NiK0NaR1ZPcmNXdUoraTBxVUc1em5KTHpSRzdTbHRhb0wv?=
 =?utf-8?Q?Tl1OPRnmZBqjpBlf87ORxPEmqD2esYOY8nY+E?=
X-Exchange-RoutingPolicyChecked: IqC+IAXdwoG6okBWXHybvuKlHtds64vIxyjA7u1c9TEeOPjj7Uy0y6PXyfSaH63yG3nQxc61RLEY9OnpG/coz4Bp+hMDu5KzmzJhwYH9HvrhjnncHWp3TaRxHEKmUaSTe/AHlSTnkZfhjjlN62miOKXk8BKBoY8eo11ZmZ6x4YJjXm66vzyuptLh1rn3G9Z3vOGzag2XqFKqsSLalNpkxs0NFb/EGwpvjNOcfIkzUkzntndRc6kxgBfP/P3R2uYvO8tq4gNYFiDj9vkkBbhe1KooQF6PwPxX2oMuV+h6kaNIWn7xeyluOl9BXTeJB2OIi/rf4S+eLkMFoIUZntOklg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 18afc15c-3481-47ff-fb93-08df5c89aa07
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:04:04.5376 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NSPedyr4W/pmA0NOAWRgR8em3x6WL7YWAG031Rs42RfLWHmFzBiwoxXmzSbEj/56znRayqe5CoG31z9TfiBZflDiBaUMfe7eNIIW8k8bjTs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB6070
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:52:15PM -0800, Harish Chegondi wrote:
>Implement Wa_15019958655 by disabling TDL clock gating for IP 35.11
>Disabling EU stall sampling when profiling a workload can lead to
>stuck samples due to TDL clock gating. Implement Wa_15019958655
>to restore EU stall sampling functionality by disabling TDL clock
>gating.
>
>Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>---
>v2: Add the reason for this workaround (Umesh)

The other option would be to do it in Eu Stall open, but that would need 
a bit more thought since forcewake/runtime_pm acquisition needs to move 
to open and close. For now, this addresses the issue, so LGTM

Reviewed-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>'

Thanks,
Umesh
>
> drivers/gpu/drm/xe/regs/xe_gt_regs.h | 1 +
> drivers/gpu/drm/xe/xe_wa.c           | 7 +++++++
> 2 files changed, 8 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/regs/xe_gt_regs.h b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
>index 06d45b1f2218..973901feb09c 100644
>--- a/drivers/gpu/drm/xe/regs/xe_gt_regs.h
>+++ b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
>@@ -378,6 +378,7 @@
>
> #define SUBSLICE_UNIT_LEVEL_CLKGATE2		XE_REG_MCR(0x9528)
> #define   CPSSUNIT_CLKGATE_DIS			REG_BIT(9)
>+#define   TDLUNIT_CLKGATE_DIS			REG_BIT(0)
>
> #define SSMCGCTL9530				XE_REG_MCR(0x9530)
> #define   RTFUNIT_CLKGATE_DIS			REG_BIT(18)
>diff --git a/drivers/gpu/drm/xe/xe_wa.c b/drivers/gpu/drm/xe/xe_wa.c
>index 32e7e2ba5a64..4c5766ca278d 100644
>--- a/drivers/gpu/drm/xe/xe_wa.c
>+++ b/drivers/gpu/drm/xe/xe_wa.c
>@@ -307,6 +307,13 @@ VISIBLE_IF_KUNIT const struct xe_rtp_table_sr gt_was = XE_RTP_TABLE_SR(
> 	  XE_RTP_RULES(GRAPHICS_VERSION(3510), GRAPHICS_STEP(A0, B0)),
> 	  XE_RTP_ACTIONS(SET(GUC_INTR_CHICKEN, DISABLE_SIGNALING_ENGINES))
> 	},
>+
>+	/* Xe3p_XPC */
>+
>+	{ XE_RTP_NAME("15019958655"),
>+	  XE_RTP_RULES(GRAPHICS_VERSION(3511)),
>+	  XE_RTP_ACTIONS(SET(SUBSLICE_UNIT_LEVEL_CLKGATE2, TDLUNIT_CLKGATE_DIS))
>+	},
> );
> EXPORT_SYMBOL_IF_KUNIT(gt_was);
>
>-- 
>2.43.0
>
