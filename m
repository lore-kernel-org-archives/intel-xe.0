Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55C5606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GTaDYyxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9817B10E4CA;
	Mon,  7 Dec 2026 10:47:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59EE110E572
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640428; x=1828176428;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=dM9kujIFP0pKtCHdjbI1Y3Hv4t+CdVY2AR/Mt0MZM+s=;
 b=GTaDYyxvSzdmoQAvShKDPRdAEdV5ICVAzoVEyBVeo4Dc/usvYlPgwF9m
 +IFiSmPo+YlMSsTsEDIp+wJweksBGU+dcLw9BLS3M0KZw62rjnAJ1Ye/s
 Dq8mLtYl+9nYUNYqtOy/xd0ZfBlyePNxlEol7uwro3vdscQX/zZIfPD5q
 5YyiUbe2M/dhjN+mGK6SvnbVwUXXsjXjtolfyJIcqD/nSSR7NbPuun6qg
 qDxshWBceVtuH1Mx4fyMrVZ6ED/3pYrQxMrb9JeQ+mte1DcONNEawYS6i
 4JmMTKqanINQUV8vZnW4NC5LYZ3b9R0CgDVrvYJumFBVGNaUbncuK+Wbg A==;
X-CSE-ConnectionGUID: ceDQL4cTT9WCEgR2LJ5Pbw==
X-CSE-MsgGUID: IxvWS3gHREWZOtQRYJbf8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5470453"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5470453"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:08 -0800
X-CSE-ConnectionGUID: 05plqZMESNqnGWIFDVOR2A==
X-CSE-MsgGUID: gZ7y0COfS/2GOH6IBuAu1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14479067"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:09 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:07 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:47:07 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.29) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bGphpmL2Twy/eQMJhvuToDJnKmX+LTx6HiAuVMqmorncOiKs/7TPVbYI9q1vzxv9kmCGay/DXBDUzkQBPL4eQXdxGtGlEIpUgJG1xi1Pu8fTUBC+tR83QDzgj9TdtDLb6Gu1es6/JpJb22PlK0K/tLzcav8dISSTU/lg2ZtvjpO+E5jLuLUyGLZGP6jcg+kGOHXDa5Dx6rTSepQFCCKfqkLfmi6wlOxT2DvtCvA18LNh7OWJCYDQifYqw3ifYDXuhBWxzUbPMgHI+WvpboBFkNfnJYCeHUP4qhfvYlqtcaKGZfdDU/9dkOZy6VO8dW6h+W6i9igulBQQbXFHWx+1IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dM9kujIFP0pKtCHdjbI1Y3Hv4t+CdVY2AR/Mt0MZM+s=;
 b=vElaH5bgdRBPgWuFXqDEago/iaJkKFBqDJEPJTCWxtSSwlAyTexTQqsmNFI5SJA05bS/1B9S5H+gEyz0RSHYdHz8J1RvRoJ0pHWssgUpd0df9IMkTIA9wpDAfVE4rDzEnxUc6q+l01f15Eth+2lS92mo0pOsg9zrTofWIKdJtJRFQjCltMT5hzhFNuNLu9i/ACRvnnDW60jpCGc5b1nEKo1FMAVuR2iMRwesgDNtEy+GprrVMKhas4WXNlq7I7ptXi6g+D1FgXNAzQtlCSfzw1nOatM8sJv9OkPzAlS5jqKTgdxojFTJQCcBT+cQFnpV/ez9btSxjSY4yGljYaUFCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:47:05 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:47:05 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 05/12] drm/xe/pf: Provision VFs using VGPU profile
Date: Mon,  7 Dec 2026 11:46:19 +0100
Message-Id: <20261207104626.649886-6-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0027.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::11) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f58ed7b-c80d-4d0d-e8ba-08df544f6f28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|260925021911599003|260925021311599003|260925022911599003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 7DLQwCRM9dmSlYPr6IW0ENIQwKD8wDv9Yy+727r8LKp164W7BUqmV9xZuHfTCxIoOJFTCaLn2keFnZkc6dgYVNe8pR/FW8dY+DgWcsbt9P7DFOYYcqkvmzKJHtkoLTI0fb+AxuW8FVjFEFr2fcfEvTiT5d5yhf3ZK3weW6Doh2gfcGde/m1CYAUwUWCi3cnKfb10DD45Izl4B61QPFw0iNX54DUObg5LQQmWofRKbqxBCCDC872XkhWdtFte3RrpFU78dieYknr1qcGlwFJSZUYni7h4gbTdysH6NwvkHzWLC1CuxJufNb1WfePJy5NxazwkTiB4AcLV4Y0cjCJ1dan0mZHAqNhyQlu4clAMeGhP4uken+QfAM/dQ5FlSeKgMIQTEI7oTwqQ2RiRHmetaot4Z8WbV4U1jeJyByKHkOXTfYNkbdbtFSsHXzcbhtTrZ3+6KFdH6LK1PtZPoCBDeCHO0IEiBqKoWJWK4HaAbyPRcPxFBXdiAfeiKXAHik1w0Okd+KkEUrae/NT/aqaQ4+tk92zI39gQZjWg/mzKKf3q3zaRRNkdazcuH1f3yhVJg9ckqa47r2kmgdIap7SJLlIYyFhKas3zzl0OaxZgMEdgqb0FEaKbzVaDDFxix9D5qvImGSKEa78/2nTDYimXp9wvpfTa3DOlt/h85EaoK2M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFBESk85dk9SVGlpRFdYTk1qMVZESkQyTWMvLy9hQmh3VzMyRk42b1JCRmZy?=
 =?utf-8?B?dk5SR3ZPWjlRR2pseXhUL1QyMTR1M09vU3B3cktLMEhSdVRkUlY2czlNWnE2?=
 =?utf-8?B?azhwaDkzd3kySHZSeDNWaCt2ZjNiU2dMTEVKa2JlNHFRa2t6V0ZiMW4yNW5x?=
 =?utf-8?B?ZG5DeVMvOVFKc1d5VEQydHJpU0hkeXFmUW8wWExVNVRQc0ZweDc0M3pWdmlP?=
 =?utf-8?B?cXFNTDk4bXZ5U3FoTE5zMlUzT0NkZm0wTkhkQ09GT1A4aXhnaEZYOENwNFI1?=
 =?utf-8?B?a3lQOE9TRWF1b2cvQ1I0RUF2T3V2MExyWVNnOUdVUlNyblhOTzVZMDFscTl3?=
 =?utf-8?B?ZHpUNnZjdFV2MmwwTmkxSFNiVVkrZjJEWFB1ajBrUFVZK09wQ1pwUTd0cjdD?=
 =?utf-8?B?cVdtRGo5Q056Mk5jV3VEREM1SlBuemN2SGgybXYwZW5SeTdSZ25IWFBBRDc0?=
 =?utf-8?B?WXpnaTdxZ1Q3Z3ZmbVM5QTR6ekIwWWVZWmlZR3MzdlhPcW9JRStxOGxYeUlI?=
 =?utf-8?B?KzI4ejkwdFY0cGV5c1JhbkFQYTVSWFlnSWgzY1piUVhIS05vbGlhVDN0cVpS?=
 =?utf-8?B?MDA3RFRsckVPTFdBQXUwVGhjMzJ0UjJuKzMwTVVDZU9YamtTeTk2YSsxZXdl?=
 =?utf-8?B?c1dVa0xBSGlqL1ZKSkdDd01qU1FKT1o4Z2FBWXdGbnFQRStaeDVaM2ZyRjh6?=
 =?utf-8?B?WkhPSFBSUDhST3hPb0U5cU1MZ1dLalR0NXhDQy9iSThZV3hLUkkwQitsb1dx?=
 =?utf-8?B?cjFlQUh5dnU2TXdXT0JKYUFSUE1IMUtCTk0xaXlZbS9WOVMyM25hOEs3THRX?=
 =?utf-8?B?dlcwTHZ0eDVwMFplYU5ZZytPU2RFNGw5WlVQN1J1OXNVQWV5L09LZmdIYzE1?=
 =?utf-8?B?TERhWDFWNFFQSUI3cnBUQUdjWTlPUjhlUVZMMUgyL1lZeUdEZkpqK0ZndWNN?=
 =?utf-8?B?b3ljM0NkYjV2dWpXV09LMzZrU0NEVUJhdkNYR2pwL1RYMVptWDIySytuaks0?=
 =?utf-8?B?SEo0aHhKR2E3L3VrcEpsd0x0SUxNVkdNSEFieFdPNWVnMStCR0lRWXIvaUJI?=
 =?utf-8?B?bDB1YlloQ3d5Um1PMGhOUEkyN21KZTBlM3lCbmJNSWRBV2J4S2JmclVjTm9N?=
 =?utf-8?B?Z1FJczNndkdmQTVmUDk0WGU3NldGb0hSTkR5aVhDemI1MTJxMHFwenN6d2dI?=
 =?utf-8?B?VU5EVlVGSlNwUDd4NHNxcWN5UEovWlVtSk5XMWx1dzRtdkM3WnA2MUc2R0F2?=
 =?utf-8?B?NjRIdkY5dUx4ZVUvZXd5cGtENFg5a2pFRTdscTBKSVJYOEdKL3BEUWhpWkln?=
 =?utf-8?B?Z0t3Zko5eHZWekxGdWlnWGVEbGNickhkcmlCMTBMR1diWTc3bGhRempKUU4x?=
 =?utf-8?B?c3ZzTkZ5Zi91dXBtS0JOZlVxd0RHdFJ5L3dSM2dDSUx5Y3VaejRlcWxDQW1n?=
 =?utf-8?B?UEJkVWJzZlh5Q0pmOXI1S3EwV0IxVzN4eWpqMjRzaWRnNzAzLzdGdHZ2WElo?=
 =?utf-8?B?bXN0eFdQSzJ3dGZIQTd6aW9MdHFVZHVRYXRDMWxBS3hIWVVwUG8zYlJKMEFK?=
 =?utf-8?B?MS8rdmxkTEtTS1VIakQ5RWZuZXMybnRhQlExd1JlUmFVNndSNDhSSzZvcjZj?=
 =?utf-8?B?bE55dVV6MVBsVUF6Rk9hRCtxNEZXNVBZc0pieEMrQUJ2SFMxOGg5bld2WWt2?=
 =?utf-8?B?RlpRTVYwRFd2Yy9kK3pMQVl1THJIOGh3STM3MFh4VHgxaWVTL0lRWHdHd3lK?=
 =?utf-8?B?VFlEcXdVVnJhdTRzYnBlRkVEaXlVZVk4K1BHRUx2cml6Y2dWd1BhUGlIT1A2?=
 =?utf-8?B?eW15YTdPNCtaVzFOTSsvdS9JSjRGNUhIKzR3WXBqNzdIYWVlb2c5eEI5VndU?=
 =?utf-8?B?aWJ5V0MwOGVYNjRGL2RWSmN6cEV6dHl3a1FXWXM5ZUJXdWJEd1VoZm85QmRF?=
 =?utf-8?B?cmFhSEFoWk9Rc2ZJN05EWHg3dVE0TEJlTUNCZkhFZmxNdzMvb0xJeENMU3B3?=
 =?utf-8?B?YjdTMUxSQmUrSGZFSlJBS1RiU0NQQ2RNSlJFcittMHppNEVjWjdIZW0vNjFp?=
 =?utf-8?B?UnlOYmcwK1pUdElxeEV6bUQrMGhoL0VONXY0V1FZUTFtWjdSY0w5SkNTMElS?=
 =?utf-8?B?RUFBdEhPR3BWOCt5RXpDbDFpM2hqcENvL2ZYb21ZSXppUkk3NUdvNFpVYlRI?=
 =?utf-8?B?OHhLbGJ4am11MUp2VkxOcG1XSmgyN2tNWGVvaGJRR1dnNXBnY0UyT3RlaVRW?=
 =?utf-8?B?QStZSTJZVzNhbTN3cDFIS1RLdEZXaFdyVmxWMlVwRXhhaTNHdWt2dUthRm11?=
 =?utf-8?B?N0UzUDRnV1llVkhTUHhHQ1NMdSs1L0NSeWxOK0txc1YwK3ByWlc1YTh5ZG5y?=
 =?utf-8?Q?16/PBsrfFrqWPGdY=3D?=
X-Exchange-RoutingPolicyChecked: pWHHjuH9Sm9E49VXpAdloIFaA6VZRoWe7u5ZqtsAun/oUTwzx0z+1st0B5YZNw0U461jmYFlVn1julsHL/b87DH0i9z1YhqVddyAQqM8kz4aCWacXhW7+mpfP7tW7baXTx78V+GKV1j7hVjl6izQTkB5YMPnw5IQUOhML+qVf0M2iO6d2XSLhhXFJRmwCe9sidz7vpwV3+t53wauu6sUs7i3SUADnQ18RlNcpJp9IhkjG7dgYN6V1cocUPqgEsCJaUY7QnKgthoFHlMgFH+f+kcHCxngvqEqeCLBC2pW4zo1kSaeLGW+WUqUWONo7ytcJ2yVGBrAbmAXoYQN3ChNzw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f58ed7b-c80d-4d0d-e8ba-08df544f6f28
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:47:05.5311 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H3cZ/4qXm4DTzIrcU2+q9mEEB9M1sgZGiEvYz3mEyLoEyxMCyIriXq8CMzREKoBt1xP7BpDFGDN4KmLk/D9lMhGVcr49VF6XN3rp6C2GYMM=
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

Based on the VGPU Profile name we can find full profile definition
and use it to reprovision PF and VFs.

The selected profile is remembered while in the profile mode. Once
the VFs are unprovisioned, either after disabling them or after a
failed enabling, the mode changes back to the auto mode, so that VFs
enabled later using sriov_numvfs are fairly provisioned again.

Only the VFs from the profile are provisioned, including their
execution quantum and preemption timeout, as otherwise the remaining
VFs would keep these values and block the fair provisioning. The GGTT
and VRAM sizes larger than available for all VFs are rejected upfront,
as they would also overflow when aligned and be treated as no
allocation.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 176 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |   1 +
 .../gpu/drm/xe/xe_sriov_pf_provision_types.h  |   4 +
 3 files changed, 179 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 69292fa032f75..a9c1bb670ba1a 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -3,6 +3,8 @@
  * Copyright © 2025 Intel Corporation
  */
 
+#include "regs/xe_gtt_defs.h"
+
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_gt_sriov_pf_config.h"
@@ -14,6 +16,7 @@
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_provision_types.h"
 #include "xe_sriov_printk.h"
+#include "xe_vram.h"
 
 static const char *mode_to_string(enum xe_sriov_provisioning_mode mode)
 {
@@ -43,6 +46,13 @@ static bool pf_custom_provisioning_mode(struct xe_device *xe)
 	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_CUSTOM;
 }
 
+static bool pf_profile_provisioning_mode(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_PROFILE;
+}
+
 static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 {
 	struct xe_gt *gt;
@@ -102,10 +112,11 @@ int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 }
 
 /**
- * xe_sriov_pf_unprovision_vfs() - Unprovision VFs in auto-mode.
+ * xe_sriov_pf_unprovision_vfs() - Unprovision VFs in auto or profile mode.
  * @xe: the PF &xe_device
  * @num_vfs: the number of VFs to unprovision
  *
+ * In the profile mode, this also changes the mode back to the auto mode.
  * This function can only be called on PF.
  *
  * Return: 0 on success or a negative error code on failure.
@@ -120,6 +131,20 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs)
 		return 0;
 
 	pf_unprovision_vfs(xe, num_vfs);
+
+	/*
+	 * The VGPU profile only lasts until its VFs are unprovisioned.
+	 * The PF EQ, PT and scheduling priority are expected to be already
+	 * restored to defaults by the xe_sriov_pf_reprovision_default().
+	 */
+	if (pf_profile_provisioning_mode(xe)) {
+		xe_sriov_dbg(xe, "mode %s changed to %s\n",
+			     mode_to_string(XE_SRIOV_PROVISIONING_MODE_PROFILE),
+			     mode_to_string(XE_SRIOV_PROVISIONING_MODE_AUTO));
+		xe->sriov.pf.provision.mode = XE_SRIOV_PROVISIONING_MODE_AUTO;
+		xe->sriov.pf.provision.profile = NULL;
+	}
+
 	return 0;
 }
 
@@ -197,6 +222,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
 		     mode_to_string(xe->sriov.pf.provision.mode),
 		     mode_to_string(mode), who);
 	xe->sriov.pf.provision.mode = mode;
+	xe->sriov.pf.provision.profile = NULL;
 	return 0;
 }
 
@@ -212,6 +238,8 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
  * VFs resources will be immediately released. If VFs are still enabled, such
  * mode change is rejected.
  *
+ * The PROFILE mode can't be selected here, use xe_sriov_pf_provision_profile().
+ *
  * This function can only be called on PF.
  *
  * Return: 0 on success or a negative error code on failure.
@@ -219,6 +247,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
 int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode)
 {
 	xe_assert(xe, IS_SRIOV_PF(xe));
+	xe_assert(xe, mode != XE_SRIOV_PROVISIONING_MODE_PROFILE);
 
 	guard(mutex)(xe_sriov_pf_master_mutex(xe));
 
@@ -276,7 +305,10 @@ int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names,
 		return -ENOMEM;
 	pf_enum_modes(xe, array, count);
 
-	active_name = mode_to_string(xe->sriov.pf.provision.mode);
+	xe_assert(xe, !pf_profile_provisioning_mode(xe) || xe->sriov.pf.provision.profile);
+	active_name = pf_profile_provisioning_mode(xe) ?
+		      xe->sriov.pf.provision.profile->name :
+		      mode_to_string(xe->sriov.pf.provision.mode);
 
 	*active = match_string(array, count, active_name);
 	*names = array;
@@ -585,6 +617,146 @@ static u64 vram_per_tile(struct xe_tile *tile, u64 total)
 	return div_u64(total, tcount);
 }
 
+static int pf_check_profile_sizes(struct xe_device *xe, const struct xe_vgpu_profile *profile)
+{
+	struct xe_tile *tile;
+	u64 vram = 0;
+	unsigned int id;
+
+	if (profile->vf.ggtt_size > div_u64(GUC_GGTT_TOP, profile->num_vfs))
+		return -E2BIG;
+
+	if (!xe_device_has_lmtt(xe))
+		return 0;
+
+	for_each_tile(tile, xe, id)
+		vram += xe_vram_region_usable_size(tile->mem.vram);
+	if (profile->vf.vram_size > div_u64(vram, profile->num_vfs))
+		return -E2BIG;
+
+	return 0;
+}
+
+static int pf_provision_profile(struct xe_device *xe, const struct xe_vgpu_profile *profile)
+{
+	struct xe_gt *gt;
+	unsigned int id;
+	u64 vram;
+	int result = 0;
+	int err;
+
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+	xe_sriov_dbg(xe, "provisioning %u VF%s using profile %s\n",
+		     profile->num_vfs, str_plural(profile->num_vfs), profile->name);
+
+	err = pf_check_profile_sizes(xe, profile);
+	if (err)
+		return err;
+
+	for_each_gt_with_type(gt, xe, id, BIT(XE_GT_TYPE_MAIN)) {
+		err = xe_gt_sriov_pf_config_bulk_set_ggtt_locked(gt, VFID(1), profile->num_vfs,
+								 profile->vf.ggtt_size);
+		result = result ?: err;
+
+		if (!xe_device_has_lmtt(xe))
+			continue;
+
+		/* the profile VRAM size is the total size, split between tiles */
+		vram = vram_per_tile(gt->tile, profile->vf.vram_size);
+		err = xe_gt_sriov_pf_config_bulk_set_lmem_locked(gt, VFID(1), profile->num_vfs,
+								 vram);
+		result = result ?: err;
+	}
+
+	for_each_gt(gt, xe, id) {
+		err = xe_gt_sriov_pf_config_bulk_set_ctxs_locked(gt, VFID(1), profile->num_vfs,
+								 profile->vf.num_ctxs);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_bulk_set_dbs_locked(gt, VFID(1), profile->num_vfs,
+								profile->vf.num_dbs);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_bulk_set_vfs_exec_quantum_locked(gt, VFID(1),
+									     profile->num_vfs,
+									     profile->vf.eq);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_bulk_set_vfs_preempt_timeout_locked(gt, VFID(1),
+										profile->num_vfs,
+										profile->vf.pt);
+		result = result ?: err;
+	}
+
+	/*
+	 * As of today, this is the only way to change the VFs priority.
+	 * It also impacts the PF priority, but it is set right below.
+	 */
+	err = pf_bulk_apply_priority(xe, profile->vf.priority);
+	result = result ?: err;
+
+	for_each_gt(gt, xe, id) {
+		err = xe_gt_sriov_pf_config_set_sched_priority_locked(gt, PFID,
+								      profile->pf.priority);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_set_exec_quantum_locked(gt, PFID, profile->pf.eq);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_config_set_preempt_timeout_locked(gt, PFID, profile->pf.pt);
+		result = result ?: err;
+	}
+
+	if (result) {
+		xe_assert(xe, result < 0);
+		return result;
+	}
+
+	return profile->num_vfs;
+}
+
+/**
+ * xe_sriov_pf_provision_profile() - Provision VFs using a VGPU profile.
+ * @xe: the PF &xe_device
+ * @name: name of the VGPU profile to apply
+ *
+ * The VFs must be disabled. Any existing VFs provisioning is released and the
+ * provisioning mode is changed to the profile mode. It is changed back to the
+ * auto mode once VFs are unprovisioned, see xe_sriov_pf_unprovision_vfs(),
+ * or if the provisioning using the profile fails.
+ *
+ * Return: number of the VFs in the profile on success,
+ *         -EBUSY if VFs are enabled, or other negative error code on failure.
+ */
+int xe_sriov_pf_provision_profile(struct xe_device *xe, const char *name)
+{
+	const struct xe_vgpu_profile *profile;
+	int ret;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	profile = xe_sriov_pf_profiles_find_locked(xe, name);
+	if (!profile)
+		return -EINVAL;
+
+	/*
+	 * Start from a clean state, even if we are already in the auto mode,
+	 * as VFs could be provisioned using sysfs.
+	 */
+	ret = pf_reset_provisioning(xe);
+	if (ret)
+		return ret;
+
+	ret = pf_change_mode(xe, XE_SRIOV_PROVISIONING_MODE_PROFILE, __builtin_return_address(0));
+	if (ret)
+		return ret;
+	xe->sriov.pf.provision.profile = profile;
+
+	ret = pf_provision_profile(xe, profile);
+	if (ret < 0)
+		/* don't leave partially applied profile, VFs are still disabled */
+		pf_change_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO, __builtin_return_address(0));
+
+	return ret;
+}
+
 /**
  * xe_sriov_pf_provision_bulk_apply_vram() - Change VRAM provisioning for all VFs.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
index 19af49798515f..5d59d27404542 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
@@ -28,6 +28,7 @@ int xe_sriov_pf_provision_bulk_apply_vram(struct xe_device *xe, u64 size);
 int xe_sriov_pf_provision_apply_vf_vram(struct xe_device *xe, unsigned int vfid, u64 size);
 int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid, u64 *size);
 
+int xe_sriov_pf_provision_profile(struct xe_device *xe, const char *name);
 int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_reprovision_default(struct xe_device *xe);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
index c8882474068bd..6ea36e82fb9f4 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
@@ -8,6 +8,8 @@
 
 #include <linux/build_bug.h>
 
+struct xe_vgpu_profile;
+
 /**
  * enum xe_sriov_provisioning_mode - SR-IOV provisioning mode.
  *
@@ -35,6 +37,8 @@ static_assert(XE_SRIOV_PROVISIONING_MODE_AUTO == 0);
 struct xe_sriov_pf_provision {
 	/** @mode: selected provisioning mode. */
 	enum xe_sriov_provisioning_mode mode;
+	/** @profile: VGPU profile used in the profile mode, NULL otherwise. */
+	const struct xe_vgpu_profile *profile;
 };
 
 #endif
-- 
2.34.1

