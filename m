Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A063E606A33B
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WyUJcR3X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66C2A10E308;
	Mon, 21 Dec 2026 14:33:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEA8110F6BF
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:32:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797863578; x=1829399578;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=szWMXDRjoJQbhSLyOz07q6wkr/vH3/yyWffEj0koe8M=;
 b=WyUJcR3Xb/PbJBRs0/h00VAFT/9SyrzglUJruPSNrbB8dPxtokrKLowQ
 cHOGCIX7TTLvcz/VZ/8ZliUrbCzLMkkSSPExPLsiD4D9MRTSyzucJwOu7
 HEImyeY3u6l/Pf8v7x8Ypu5Hxt6D3P65+YnXlTKSS3qmhl4jOkiFdZKlE
 YYcYiP/lUXeW3SNRWIfT0fmYPEbbqJWvJ6QkCXqFF5nXSSRuyXxdxAQiH
 UYQ2PSZ+q1Z8ayVfeYiWFveWN9mVz9PYx9iVCDocxpN5o4+5TTXdaKmlF
 jbaZNdiju1xWWTwD3xCyZuBiKKFQVT746/6FhGABqqHTWlmYO7coGIExH g==;
X-CSE-ConnectionGUID: nmZGJZLbT4WGbEOEIiY8hQ==
X-CSE-MsgGUID: 9iYBXc8KSo+0wyCpebJ4eA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6854094"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6854094"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:32:57 -0800
X-CSE-ConnectionGUID: dnL87JvHSBGT/Nn2Q+Z6FA==
X-CSE-MsgGUID: 7g2uyg2SQTqm/nk7UqoEyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20402861"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:32:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:32:57 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:32:57 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.1) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:32:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UVcybENOZbquiWPKUpQwY5ma2Z7GJnm/jGtqnIvKVNnsYI+U4du6ZnJ641QXo5HaQ0PuBWKDl/IJG/rD6IeZ1bA9AX31ZrtRtnTO2t4LUi4h9JzNnhljwWtxCNr0Pf0hPVdkUndBRgnntvz2XvlFMsOz+T3H+WIFXFhmnEr8/6NQW5pPJOv34lZ/IAE3h2LdoyJH6gR/u/YcEVZXJ0PrPV4zZyAiRzWdi2z9P7gC22zoJ4coj0Dsl0CtAz5qJURQBiSAXzTIAUrpwO7vD6KxPF2ArCGxOdTwivD7+vPiq+CM73HhpZrVP8aYfVMl1AsQfgAybz8c5/jeSeVdQKDLDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=szWMXDRjoJQbhSLyOz07q6wkr/vH3/yyWffEj0koe8M=;
 b=bIRkOLD6NGq4OWNnUm1f74Xt0CimeT8BNNbxH3JVVJs04z30Xdk6PaIg/pmYWTcbePLDN+SEKHxkRT2wjOg9VSCBhlkeMLJBLFAWuFubkQS1CZwCJMV+kt3059YZiAdoYlnH8S3Ka4IrdpE52E1Z6AMDsicCpKECQ9HNIKT33CkHXe2PwqhrNMr42KAjXvKPCJHpJNEd906rpV2Y9cT3wF7jocRc6+6oxHxEFG9/YKW8fMXmoOaAqzlxUlb29r1fxQHJ8q089zkNbgDgwRAkJG1z+ASH4RX38OX/IGV6C480ogtPv6FcE1nbMqtJhs8+yhIBBOacOnmROGEsnjeiiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA1PR11MB8393.namprd11.prod.outlook.com (2603:10b6:806:373::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Mon, 21 Dec
 2026 14:32:52 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 14:32:51 +0000
Date: Mon, 21 Dec 2026 15:32:47 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v3 08/13] drm/xe: Add helper to restore an offlined VRAM
 page
Message-ID: <20261221143247.is6xoris4wzitlpl@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-9-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219153903.359273-9-lukasz.laguna@intel.com>
X-ClientProxiedBy: WA3PEPF00000513.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::667) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA1PR11MB8393:EE_
X-MS-Office365-Filtering-Correlation-Id: cdc99db4-294a-4f53-c890-08df5f6f4b07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|5023799004|6133799003|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261009223327099003|261022105027099003|261009221727099003|261009220027099003|261021123027099003|261009221227099003|261102130727099003|261026140227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: Pv1E1ICpHggtDdUOH6a83EuiDb70G0WpDM2YWn5tS22A4dtwe4H4rwk7dM1hQdOXE5/Y9AYiWzPUx6IQcHOmgl0225+JWmVJ04jz1nur4kfF0jwkbdFqvcjC0L6Ni5JKL2N0BxtHfeADlIjWocP4cjPVV/2/iohZP06Zmmr1ur3xbe0egsbULkiYAm4R8U2M2rpbkY/BJ2d9QCwnUP7oHuaHDs44+Z671A433UXnQ2vHOmwr8Ecg4ZVaZbSFecROKfRVPS9ImG0sUMWbN6SOmX3KaChZYOqnqgMKUZA/MDLV88kOJ47vOm3irvZ7AjSsz1wpsB3jQZVuZoV1I01EreCrs9wOru96KiYycRqHJWMZoJUEPFHHj9nCDCLdP5di7CUfhpzUezdkRG5sDL2ixY1MugqHf+gK+78bPUr2UilAJo/KIf57ONSJ4qCoOHC6S3HTIMvoX2Nr4SFCutmu+bSgcQsJTRWZ9oSquhBpJkgTyH2chmEGE0iYRIZxguco7v3ziLrn+lTYCyOOS2+SDhh7x15sSxzn2gW+z5MopP47L8Qze3cgwXGK9I8qL6o2kRfWfWmgW1FvCJgiwki5j2BofTn8LdoYEs7PGBtWF4A7BookgefUp1E5o2I1eQCnTK8yHi+CgmWbzZPVi1UC67UgLAVcJIA696X6zD9cq0U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223327099003)(261022105027099003)(261009221727099003)(261009220027099003)(261021123027099003)(261009221227099003)(261102130727099003)(261026140227099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bHhYS044a0Nka3pOL3dsTXVLKzFERitrNWU1QW9Qa3FhVi9PcUIzazZvTHZF?=
 =?utf-8?B?UkhPMm1HeXRtNzdUQlc5ekpKaG0vTlpSVjFtRC92M09Fdlh4SisyQ013Q3Qv?=
 =?utf-8?B?MERWSXUyeUhvNjFTbWp5QzhxOUFDRnhJYzVVSEtIY0h6S3E1UkhFdE10azJ3?=
 =?utf-8?B?ZGxvZzNweDMvdjJ2TVZKTUhUMmVmMFB3cDNMM2w2OVNkUkxuUTN1VGQxWVAr?=
 =?utf-8?B?MWQ2QTZXRXNUL1pRTW14dnkrQ2w3bVE2N2tybkQ5Q0JlSWFVRUtjQ0pBRkdG?=
 =?utf-8?B?MTFUT0xuR0h4T25tUGZZRjFQR2tneWJJTU4rSUhYSlhTUVkrQ2ROZlJsYUZM?=
 =?utf-8?B?YkdVU1lTN0pTd1lxUXV0UmNVWXBSd1N5enE1bkdvUDRQZ3JVN2Z6dm9rWkk0?=
 =?utf-8?B?RitxbzZCcFZJbVl6VHVyc2xvQzRadXkzOU5RdzhvWHh3UGw0aWI0RXNxV056?=
 =?utf-8?B?dXg1b3laM3VjYkNraWFWRk1YRXIzRjBvb3FFOURYV0RNSnNPMmpTOWk2MmRh?=
 =?utf-8?B?T0xObCtWTG9pcnJUSkM4YmkzTkRKOEtYRWVDVGxrcHB0QnhGeUZKdmFMOHhL?=
 =?utf-8?B?MndFaUZ1dlByUTFxSjBqMHB2NDdOWkRUMzhaMnRHSk8vaTRRT3ZsaWZSQ0kr?=
 =?utf-8?B?M2lOTVI3NTRXNnMxRHNBT0RndVJrUUpaa3FhbGx6b3hmcUN0SUtqcmE3dFlx?=
 =?utf-8?B?bXJHbTRMNlhCYnJJVitjVFcwSDNDdittdGRyM2QxU1lqVGV5TVJWV0pVcnVQ?=
 =?utf-8?B?ZXhRVWV3c2grYnZLb0FBTGFwUVN6V1RYOGdSUWNaRW5MT3RKbVY0TEVybWlY?=
 =?utf-8?B?YjBGK0pMaHcxdVpGTXBqelh6ZnYwMk0xL0lYZU94NWFYd2dwdy9SQkU3S1kz?=
 =?utf-8?B?THRvT2tVekt5UGxaYllJeGxNWHk0eXN1R0k3Yjd0YW8va3ZlK0tBZStYa1li?=
 =?utf-8?B?aXJKM01kZWVSSk9TNXlMQ3VNYWh3TCtpM2pTMGF2cEtyclFLY0JmSWxrVlQx?=
 =?utf-8?B?RGZ0MjNUOHg3b0NBQ3R4eHVUZnJ4UGVHc0RNdlJFeGJJMENIWExNQkFqSFpY?=
 =?utf-8?B?U0FMSHhEaXJrWW8rSzBkUG5zcVAyYXJQMHVtSXRvTCt1NTJQbk5CRmRiM1pi?=
 =?utf-8?B?ZWVhOGtZVzA4d2dwaE9PVlFLeHlydms3bWpYeE1YR0hDWGQ3S0cwL0ZYYmto?=
 =?utf-8?B?RnBPRmo3UWxnZzNDZkQzenpKNUFaZUIxRnZPQ0U5QWtFMGZuZmpjRDV6Tmx1?=
 =?utf-8?B?eXRGQXFUVlA2L2p3TXdjN2ZBVDBUZ09RQTJkYnI3TXprb1dPVzBrNTc3Qitn?=
 =?utf-8?B?Rm5sOFBVcXZRRXNnRGo2SDZ6aWNzcTNUcFJtRVhPTEMvN2RGN2x1YzhaWlZV?=
 =?utf-8?B?N2xCK0hHYkRHaG1nYWlpamc3Y2NNOUVVWmk4RDBCRzAxcVRjS3lJSmtlQ3BO?=
 =?utf-8?B?dllvNkdsQ1VyejQxOTh6SXBqR0dJKzhBR2dialFkTjlKQ0Y1UzJRYTNLNTA1?=
 =?utf-8?B?SUs3Qmd2amI2YkN3OGVEU3o5SmxoRGc0ZGFBanNkTjNFbzdXMkt6S0U2cjFu?=
 =?utf-8?B?RmZCeUs0dEM2aDV2K2w2cXd3WUp2aEhkNUpoWmcxM3dMNTc2V2lvK1lENGsr?=
 =?utf-8?B?cnpPTGk5bWViNGNxUHQxMitnZ2h2WTFzWXlhZnU4aDJYYW1SSmdtUGo2RzJD?=
 =?utf-8?B?bXdQT1gweDZwM01DbGRHQUZOd2hpTXlJRzF3UERmTFRnTjdOOGZTY3MwVjRt?=
 =?utf-8?B?SVFGSlljdnU5T2NKWVJSRDRGS2VFQkllaGg5akxiaEFJUnhsNUJPUThrZzB4?=
 =?utf-8?B?V0F6UmNjNndRNjVjRXo4YXkwclJBVlVsZWw1WlhaMCtjUnFhMGJsaVV4QnBI?=
 =?utf-8?B?dTZtYVFmQytxSDU2dU1PZGNubGszajY3NWsvRW5LUDRPNm5KRjBvQ3BjaGVn?=
 =?utf-8?B?Z0UyVWtkZ3JxU0wzekZyOXVJMXFjUHZvZEJ1U1o1eHRRRkFRVFd1dWNtRXdk?=
 =?utf-8?B?c2h4dXEydWRMZ3crQktkdHZsUUw0RGJJdWErNUtUbkxoQzFKemY4b2xMRWtj?=
 =?utf-8?B?YVVqWm1QQkZ1OW1QZGRnQUh5N2pyS1I4WTI2amxrc2JTRnlzL1AzbmFhalRk?=
 =?utf-8?B?QSs5eUtUWWZUOU56OE4wVWZXWm0xSTJQMXhlT2FRNHVHTzJ6SVRCNEZ3TGR2?=
 =?utf-8?B?dGRFc2FXbWhqUk9STmlvRFZGN3FTaE82ZnkxWDYzbjg0V2xDRnVCU3Znekl3?=
 =?utf-8?B?a3dIUWpEc0lEOXVybGJPQVZpNFVabzY4amw3VXpqYWdMRUVzWjdwU00xNkwx?=
 =?utf-8?B?YXZyZkduTFN4UUtvZExtT1RiSkhhWDc5S29LWEhSY0k5c204M0hXbDlzSVpX?=
 =?utf-8?Q?hUEhMtlQO+yQyjy8=3D?=
X-Exchange-RoutingPolicyChecked: jngK7AgkLdI7gnlN+NXqndvwCw7xp7rmtR0LhMqOx3pCPBsQTZYEvHuf+yAMP1v4GSCr0deGk92LRiRaV8x+XEsrYTB94Xc56/C6aJu12IAoqup7rhG4R6406gmN1CfjFtIybtce7YnrofffDwAljwHQHUZBkl0KwFyF+c2lBAXSlqzZgo9+JS6Q2Mw86xTuHLEFCBW0mhxyJ1dr30/RjgTDgSpBPisOBV7KagDnNxB/HywCeXwogxFJ3TBWBinoAyAMRuIVU0ofmbCfHrwjwTvdrMWWWPHMhaOCsRhE9vdj4yz2kToY5eOjQy8ak4yIPOl6cDlQR5wGME/N3yj5iA==
X-MS-Exchange-CrossTenant-Network-Message-Id: cdc99db4-294a-4f53-c890-08df5f6f4b07
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:32:51.7297 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7BovuS0wlRi58uTFYWIJcVZojxXFb8gI4OeQ+BfE6h/ApaXiogHGpzdJf0Fiom81VG3a7qcRhLLtBzq9x5esb8qtLRLj2a5Ihwz/7fvJE+Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8393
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on sob [2026-gru-19 16:38:55 +0100]:
> An offlined VRAM page is released back to the allocator by the decay
> worker, once its soft-offline interval expires.
> 
> On a VF, the decay of bad pages is driven by the PF, which tells the VF
> when a page shall be restored. Add a helper that releases the offlined
> page at a given address, or cancels its reservation if it's still
> pending. The page is restored even if it was permanently offlined, as
> the caller decides whether the page is eligible for restore.
> 
> While at it, extract the release of offlined and queued pages to
> separate functions, so it can be reused by the decay worker, the
> teardown and the new helper.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 96 +++++++++++++++++++++++-----
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  1 +
>  2 files changed, 80 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 0b442aaa6d04..0a4e151054eb 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -219,6 +219,29 @@ static void xe_ttm_vram_buddy_free(struct xe_ttm_vram_mgr *mgr,
>  	mgr->visible_avail += used_visible;
>  }
>  
> +static void xe_ttm_vram_release_offlined_page(struct xe_ttm_vram_mgr *mgr,
> +					      struct xe_ttm_vram_offline_resource *pos)
> +{
> +	lockdep_assert_held(&mgr->lock);
> +
> +	list_del(&pos->offlined_link);
> +	xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
> +	--mgr->n_offlined_pages;
> +	kfree(pos);
> +}
> +
> +static void xe_ttm_vram_release_queued_page(struct xe_ttm_vram_mgr *mgr,
> +					    struct xe_ttm_vram_offline_resource *pos)
> +{
> +	lockdep_assert_held(&mgr->lock);
> +
> +	list_del(&pos->queued_link);
> +	/* queued entries have no buddy reservation yet */
> +	xe_ttm_vram_buddy_free(mgr, &pos->blocks, 0);
> +	--mgr->n_queued_pages;
> +	kfree(pos);
> +}
> +
>  /*
>   * Retry pending page-offline reservations.
>   *
> @@ -399,13 +422,10 @@ static void xe_ttm_vram_decay_gc_worker(struct work_struct *work)
>  			continue;
>  		}
>  
> -		list_del(&pos->offlined_link);
> -		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
> -		--mgr->n_offlined_pages;
>  		drm_info(&xe->drm,
>  			 "decay: reinstated soft-offlined page 0x%llx\n",
>  			 pos->addr);
> -		kfree(pos);
> +		xe_ttm_vram_release_offlined_page(mgr, pos);
>  	}
>  
>  	/* Nothing left to track; re-armed on demand when a new SOFT entry appears */
> @@ -455,19 +475,10 @@ static void xe_ttm_vram_free_bad_pages(struct xe_ttm_vram_mgr *mgr)
>  {
>  	struct xe_ttm_vram_offline_resource *pos, *n;
>  
> -	list_for_each_entry_safe(pos, n, &mgr->offlined_pages, offlined_link) {
> -		list_del(&pos->offlined_link);
> -		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
> -		--mgr->n_offlined_pages;
> -		kfree(pos);
> -	}
> -	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link) {
> -		list_del(&pos->queued_link);
> -		/* queued entries have no buddy reservation yet */
> -		xe_ttm_vram_buddy_free(mgr, &pos->blocks, 0);
> -		--mgr->n_queued_pages;
> -		kfree(pos);
> -	}
> +	list_for_each_entry_safe(pos, n, &mgr->offlined_pages, offlined_link)
> +		xe_ttm_vram_release_offlined_page(mgr, pos);
> +	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link)
> +		xe_ttm_vram_release_queued_page(mgr, pos);
>  }
>  
>  static void xe_ttm_vram_mgr_fini(struct drm_device *dev, void *arg)
> @@ -1113,6 +1124,57 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
>  }
>  EXPORT_SYMBOL(xe_ttm_vram_handle_addr_fault);
>  
> +/**
> + * xe_ttm_vram_restore_page - Return an offlined VRAM page to the allocator
> + * @xe: pointer to parent device
> + * @addr: physical address of the page
> + *
> + * Release the page at @addr, previously offlined with
> + * xe_ttm_vram_handle_addr_fault(), so it can be allocated again. If the
> + * page reservation is still pending, it is cancelled. The page is
> + * restored even if it was permanently offlined; the caller is responsible
> + * for deciding whether the page is eligible for restore.
> + *
> + * Return: 0 on success, also if the page was not offlined, negative error
> + * code otherwise.
> + */
> +int xe_ttm_vram_restore_page(struct xe_device *xe, u64 addr)
> +{
> +	struct xe_ttm_vram_offline_resource *pos;
> +	struct xe_ttm_vram_mgr *vram_mgr;
> +	struct xe_vram_region *vr;
> +
> +	if (WARN_ON_ONCE(!IS_ALIGNED(addr, PAGE_SIZE)))
> +		return -EINVAL;
> +
> +	vr = xe_ttm_vram_addr_to_region(xe, addr);
> +	if (IS_ERR_OR_NULL(vr))
> +		return -ENXIO;
> +
> +	vram_mgr = &vr->ttm;
> +	addr -= vr->dpa_base;
> +
> +	guard(mutex)(&vram_mgr->lock);
> +
> +	list_for_each_entry(pos, &vram_mgr->offlined_pages, offlined_link) {
> +		if (pos->addr == addr) {
> +			xe_ttm_vram_release_offlined_page(vram_mgr, pos);
> +			drm_dbg(&xe->drm, "Page at addr:0x%llx restored\n", addr);
> +			return 0;
> +		}
> +	}
> +
> +	list_for_each_entry(pos, &vram_mgr->queued_pages, queued_link) {
> +		if (pos->addr == addr) {
> +			xe_ttm_vram_release_queued_page(vram_mgr, pos);
> +			drm_dbg(&xe->drm, "Page at addr:0x%llx pending offline cancelled\n", addr);
> +			return 0;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  /**
>   * xe_ttm_vram_inject_fault - Inject a VRAM page fault for testing
>   * @xe: xe device instance
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> index 0e3081df0e7e..f78261c07d64 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> @@ -33,6 +33,7 @@ u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man);
>  void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
>  			  u64 *used, u64 *used_visible);
>  int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent);
> +int xe_ttm_vram_restore_page(struct xe_device *xe, u64 addr);
>  int xe_ttm_vram_inject_fault(struct xe_device *xe);
>  int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);

LGTM:
Reviewed-by: Piotr Piorkowski <piotr.piorkowski@intel.com>


>  
> -- 
> 2.43.0
> 

-- 
