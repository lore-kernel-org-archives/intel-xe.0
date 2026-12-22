Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBC0606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 12:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H/3t8nFZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3E2110EE9D;
	Tue, 22 Dec 2026 12:51:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36B1710EE9D
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 12:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797943912; x=1829479912;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=bx2d4uO2AnYCTFEw1cJ5TMs1k3qwmA2E4Thiur5pAoI=;
 b=H/3t8nFZ4Pjbv+l/9zd8dZgLx1imEQ+ASNNvduBGLVPT1Z/NUNYD6jlv
 E5qQelhJ6TLSJAuYXl+3BddNFzwmKsSQ0j2KOHZwaQ+yK0SnaG0zGvUA/
 xv+5Bz8Ch5j5yjoa/q81Co2lffeBbBhFce0GEtPzvtQhXwXUbT5QWZwtC
 N1QY6drh/eZBwYG9QrKuJNstHj8ejSWKyzAwpGCaMuy3x9ydKUqsGzxnx
 3Y1Ft+Rpea3csyP3SbDCXaAJYcFGNXNbiCaPA5tc0yDrWvt7dqn9QMkdF
 Ca2kPYf1sUZoF4l/W2WnS9PapfXVd8CQrdKd9LxwcaEZbgIw0wG04OA3j w==;
X-CSE-ConnectionGUID: qKSKkoxQRf2lJ1ill9BH/Q==
X-CSE-MsgGUID: RnFb5dxZTiSTR3llHfX27w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6986660"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6986660"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 04:51:51 -0800
X-CSE-ConnectionGUID: BPH8sqzoS7aJziFihfnMuQ==
X-CSE-MsgGUID: piN1XzZVR2u1vOKg/+YUlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20749914"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 04:51:50 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:51:49 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 04:51:49 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.20) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:51:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YcHGVl7AGR/tOJXofdQy7kJEjipnf8DlFHTQYbXMqZwwpNFQlBL7SGV90FIozRYwmfxQHdZvp8bpEunsVRV1GQVw4D21MRyzHogXGTJuArvv4dtahyhb0hHIDzY49tog2fXR2Nm1iWLJQ73w4bur5vt7uf8c1Kl55jFNNr9vgBWJHPBek4w6U4YrkI84zbOWu0t4zPdpTfxlOYh2ToxyihVB06wZmdfexTeWJ2I4HsHVst9wNwX3Q8oc2bmEB+1NHbG7lNh250lMbmAB6sfnhJn9S31w7jSYrJTz1eUTuA/Mqdhvk/cr4RKlXkJNnMVH4R+l/4H5z1FlKWYCz2g+rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bx2d4uO2AnYCTFEw1cJ5TMs1k3qwmA2E4Thiur5pAoI=;
 b=vzkF6+wv3LqeH+beWJHr8j4eQ2nJ60yMwrYJtlBFs6kJxeOypyEEFan4KD29VSauu2UKPmateMILUSi7JkozH1ykNPKiLtwLY5vKLQSPwIH2L7uS7dhH1JBEisxL1EVROK8d9JuG0DjRJ8ZD6Zjy6AVqbzN2FCJPzyz1y6XjVw9G131UR3ZFrsUhorX1N2+Asmk8C+OntmcCTfTiLxtegkF3HS2vXdJy+zlomsxwTYlNJpuuW5wcz7tsKzNBt4MQcC20Uwm7FlUzSTAXJ/i9kW+NZj1rWyU//2sF6CCvdQN5JkwqGAbngLb8x9P3U9U4IQsPUvJZhYKArdUsNcSQHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS4PPF00BBED10C.namprd11.prod.outlook.com (2603:10b6:f:fc02::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 12:51:46 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 12:51:46 +0000
Date: Tue, 22 Dec 2026 13:51:41 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <himal.prasad.ghimiray@intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, Matthew Brost
 <matthew.brost@intel.com>
Subject: Re: [PATCH 4/6] drm/xe/guc: Tell whether a relay message to a VF was
 sent
Message-ID: <20261222125141.4horvj5imb57apst@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
 <20261221100005.980988-12-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221100005.980988-12-tejas.upadhyay@intel.com>
X-ClientProxiedBy: TLZP290CA0006.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::16) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS4PPF00BBED10C:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c6a5bc0-a6d0-4cd0-5714-08df602a5638
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|11063799006|4143699003|56012099006|10067099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: TjWx/tk+EqPIfcSg9kaiPZhTr3LZ/ABy87HjvV/Y/CdeORJmI/9m1q9PWZMl/3AeHaiSosINqKIaMQPqsSBTlnAIwENllUtVvRaQ249aK3KCwCkdWw3OjT/GV+e/T2kavwsT0TpGMsxuvL0ietchESXWZUqEpf4ot878EUeDtP1YQYvm4xm5L4cUkTpIyCiPUaUNE0rYdXWsxY1Rdw5rPk1G8Ibbe5djoz5P0svQSWzH1lHnGBXhCkGO86bugeZFW/m7wxFbWy2C78rCBmMiZ3HTQIM99B1vJky5GzLH5ejYeMeSSHhSy0vjB/Z+rn3w8hjd/Xn/1IXlxNsRlEFhm4IAIWh++kHzZZYcH9cYHIetuH1gB3wDV44aeibXD1Xmy+ie2I4BjnTJ6bKxIxnLtEooXF+pjSqsaOFbjdHFkYUXTPl/BBBeYGRgAHjeoZRCEdAJwDp9ikh4sG69tiUg1aHwU/5eGIUSGJKPJLnb/PcffAcqJeoz53iUKURhC84sw4z5iyFEzcPxMRLJrjLO80hZa/CW2CPI8DNcDpB5u7ePdhYyRGjDwFWOymO0N7LyA5WbITEbLLmHHXLR0EPnQo/E8flvUq7MboP15rast+tP4zz6yG9AV/OgGlIrLYQDFTXn3OBCJvw5Csb045gndS3cMEOt8bFOO/JrkMKzm2g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(4143699003)(56012099006)(10067099003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WnZqcUJWOENZNFhPYXZpcVdwTnBGSEFVSzlyM2FjYzExTDUxSVZrcDJkT1o5?=
 =?utf-8?B?RVFmM1k2RXZWTXVWMmRwcURWY2Y0SjA4UGhFNEFyV3c3M2drTElBS3MrWmha?=
 =?utf-8?B?aWRmTVFJYjJXRTVRZHl2VFpNR29ocjBuQzhZUVpLSmRkSTNwYiticldKVUdP?=
 =?utf-8?B?VjYrd0RST3ZHa3BRYkZ0dFQ3WThUM0xsMjlTTGRTcExUTGJOQWxsTFVxV1Zn?=
 =?utf-8?B?Y1h6eGVGMlNJRVk5TGNBZVJXSnZpRnRMUFhWZVg3WDcvUGNBUVV2NWlqSDd1?=
 =?utf-8?B?VVhJYjYwc0wrWHJWUVdNK2NkQm5vMnFIUFJTRUVPekJxbVEvbmprZW8zcTF2?=
 =?utf-8?B?OElTY0c3SVhTSElmeDlrT3ZQU3NURWJsNXNseUsrVWJDdVJKd2s1ZlRaYmdE?=
 =?utf-8?B?N0JIUXQ1MzJvOGRjTnhESU1yZy8zemhQeS9mZHp5K2JiWENMcjBUTElDdFMr?=
 =?utf-8?B?bXhOUmVCcWYvSHUzRm9nbGVxUHRyVFNrWnlDOWV3cGpKNU9QcFE1TE5RT1lu?=
 =?utf-8?B?RDAzUnFJR3AyUVNtSDNWN3BkaVNWUjIrdVdYVVVWZ0xYYndYc1RBTGVFd3dJ?=
 =?utf-8?B?bTZJTFcrckM2dU1tYTYwMy80dWh5T05GTnlXeUlYN3NRZ3VmZzQ5L2JTbzFT?=
 =?utf-8?B?TzRvNjVaTFM2bUozRTczRU93c0hzQ2FSZVpTQWU1ZzlodERxVkR2SjROaURy?=
 =?utf-8?B?UC9ld2lCc0RvQUxydjIvMW9PTS9VekdLVE14NTdCZFAwc3BWSlhOL0U5dE5m?=
 =?utf-8?B?YTZ2cHM5MnRSZUhJNlFvK3o5R0FoV2JqZ1hXMmJ0eHRsZzk4RG1Ra3UzcGdH?=
 =?utf-8?B?Uk9TRE5xc1phcW1nWitibXhreXROa08vbUE3KzRobS9PSzJsNEMvSG1TL1or?=
 =?utf-8?B?Q1FkcUNaMGV1MXZEeThIbFA2dDZQTkhSK0tLSG12dDBHa3R5WWsrN1MzWTg2?=
 =?utf-8?B?WCsxVnVzc1VNRGxsTFIyWGZWU2s5QXovMlRrRUdaTkhnQ21LZGh1NUorT21r?=
 =?utf-8?B?SEVOVmRoNDlicXJvOGo2eUhmNEt0MVBWanFHT2luUEJybHp3OWRDVm9NUXNH?=
 =?utf-8?B?RE1qeit3ekJyeFR2eWdHaHRobVNZbDRBUmk2UnV0OUk0ekpBN1ZKSlZmdm44?=
 =?utf-8?B?NkN5THlrYmY0NDd3dU81ZFRsejRRMWU5b1ZDTHBWUkFJNTRPQjRTNVFEREVY?=
 =?utf-8?B?TUtoSEtWOGtJcFRkT3hGNGFDWnNoV3JkOU5oVWE5YXFtbklUajBYdGQzNDJO?=
 =?utf-8?B?SHNkVndZWFcvVE1pY1FtWU9ONG9uNEplTWVEVUUwR1gxdWNzcTJaTVFETno4?=
 =?utf-8?B?bWJ5di95OEh2UG5KaW1lYnhleDkvcDl1VkFxTDh2S3JUZHNkQUZnVFBXdm9G?=
 =?utf-8?B?Q2lXZkgvYTFMK3FzUGhDcFFyelVWaVNRemR1YkRnYysrTE1ENWYyTkhUQWUv?=
 =?utf-8?B?L2phV3A3byt6K2t4Um9oU0N2VTlIRDBrR0ZESzVwVUswMXBscElKK0ZCYmhu?=
 =?utf-8?B?WWRFNVpiOXZsb1VGcG1QTGJOWTFJQTdLOUhLbEN0UFZIcklvbDY3NWhNQVdY?=
 =?utf-8?B?cEhiOFpjN0dWMjFqZ0FxcFFDVG1obVBlVUhDdnVLcWFZQUp0cFdYTnA5VkJC?=
 =?utf-8?B?NnhpUERXdktibXRDMDhRUmtKM1o5VEdnZ2RQbE5sVitqSUhqeGprUEFjNlFy?=
 =?utf-8?B?eTNjZE9FSi9hV0NjTkEzNmh6MzErN3FwZGc1VEdMdTZUeUlxQnJKZlRZN08r?=
 =?utf-8?B?NVZSTWRsYUFGNTFjWk4vQnFDMDQxNFh3L1NtNHpjZnpjNkI5d0RIOElGUHFw?=
 =?utf-8?B?Y0VHR3k2Smx0b3lrL0N1V2JQeEZEOUtJbUttbVkwdXlBZ2s0M3BIT3c0d1BI?=
 =?utf-8?B?OWJpTmdzUHN3S210TmhJYXhXUlB4USttK0JlQmd2bVR3dGNCM1g5SW1iQ2Mw?=
 =?utf-8?B?SEpXWDByN0ErMm1haTRnMHFWZmwwYWJYeTkyTUF5dGJIUDJiUWVuWUQ5TE5o?=
 =?utf-8?B?d3dEdG40WTcvYmh3ZWRiMGdWUFdYMzQxdnRXMnlDTzB3c0FaUGJGOGdGYVZs?=
 =?utf-8?B?RzVCUFJEQlc1RjNiN0RickdRc2tnZVZ2VzRJWE5tdElFZnlrdFpOWFFkOFZE?=
 =?utf-8?B?TitoVlN1WHhNQ081UnM1SlNjYWZoK0lIV21vZFYwdGg1cExGWmhZL0tmQk12?=
 =?utf-8?B?QVBlTGRkNTdoMHVwaXZLR1ZCK3BLOTZXQzhiVWN5cFVCVC9xL1Y2VGpFUGxI?=
 =?utf-8?B?YzFpVWJRenlqaWV5R0ZZdDg2dVNnQkZJRmFvY0RQRTUrd1o1NGIrTU9YRlR6?=
 =?utf-8?B?RTl1blBraGtQUWRMZHVzaUFRRUk0eG5VdWlvRy9nWElBZHp1ckc2MUdFSGtD?=
 =?utf-8?Q?ojNs/2c6BYvU1odY=3D?=
X-Exchange-RoutingPolicyChecked: TNU4OwSaDi+ZRjufo9E7utVu7c/8bsjTRzry9GI+NkoVKo5SHayLPrWJWQ39y/0QiOlyeulzbAVzYNuc/Hz3D9Zpckf+W7Myrbyu5AI/9FAx/UKGgUdg4isLpp4+HQr0+z1EkqgzGcVhVXg7Ysx2Fohw7wYkY5p/CiHUqNzN1RHnYaBxlZgoUZhYiSKC97/I9InS9P4w4bLi9JlIO42oERubQU1ckMDIsCt34Aj8hyzCkFlgIQqkvh6UVgjeTecJipW7VhDdAWiAxZJ1AFF1Zbfw0DB7Oe/lP9iV6kupzwgvHpAk/hi3l33pVHZhKUu9gYOWx8Svmv2eZ4e1JD+ukw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c6a5bc0-a6d0-4cd0-5714-08df602a5638
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:51:46.3170 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HnCxXpAlyXkyzfPnuWrxzhp5oozUC2J6M9lR3dSb9T/zOJtr92bmtBP3plwuL1EnDcFihmy0E+0SRaxYan/XLcjI0M9ef22tgPNVVEF+T54=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF00BBED10C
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tejas Upadhyay <tejas.upadhyay@intel.com> wrote on pon [2026-gru-21 15:30:09 +0530]:
> xe_guc_relay_send_to_vf() reports a failure reply from the VF and a
> failure to send the message the same way, as a negative error code. A
> caller that must only retry when the VF never got the message can't
> tell the two apart.
> 
> Add xe_guc_relay_send_to_vf_sent(), which also reports whether the
> message was handed over to the GuC.
> 
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>  drivers/gpu/drm/xe/tests/xe_guc_relay_test.c |  2 +-
>  drivers/gpu/drm/xe/xe_guc_relay.c            | 44 +++++++++++++++++---
>  drivers/gpu/drm/xe/xe_guc_relay.h            |  2 +
>  3 files changed, 42 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c b/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
> index 71773ce4b259..a533e9897879 100644
> --- a/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
> +++ b/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
> @@ -501,7 +501,7 @@ static void xe_rejects_send_if_not_ready(struct kunit *test)
>  	u32 len = ARRAY_SIZE(msg);
>  
>  	KUNIT_ASSERT_EQ(test, -ENODEV, xe_guc_relay_send_to_pf(relay, msg, len, NULL, 0));
> -	KUNIT_ASSERT_EQ(test, -ENODEV, relay_send_to(relay, TEST_VFID, msg, len, NULL, 0));
> +	KUNIT_ASSERT_EQ(test, -ENODEV, relay_send_to(relay, TEST_VFID, msg, len, NULL, 0, NULL));
>  }
>  
>  static struct kunit_case no_relay_test_cases[] = {
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index cf7ea72f7797..beaf0b2826c8 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -426,7 +426,7 @@ static void relay_testonly_nop(struct xe_guc_relay *relay)
>  
>  static int relay_send_message_and_wait(struct xe_guc_relay *relay,
>  				       struct relay_transaction *txn,
> -				       u32 *buf, u32 buf_size)
> +				       u32 *buf, u32 buf_size, bool *sent)
>  {
>  	unsigned long timeout = msecs_to_jiffies(RELAY_TIMEOUT_MSEC);
>  	u32 *msg = &txn->request_buf[txn->offset];
> @@ -452,6 +452,8 @@ static int relay_send_message_and_wait(struct xe_guc_relay *relay,
>  	ret = relay_send_transaction(relay, txn);
>  	if (unlikely(ret < 0))
>  		goto unlink;
> +	if (sent)
> +		*sent = true;
>  
>  wait:
>  	n = wait_for_completion_timeout(&txn->done, timeout);
> @@ -498,11 +500,14 @@ static int relay_send_message_and_wait(struct xe_guc_relay *relay,
>  }
>  
>  static int relay_send_to(struct xe_guc_relay *relay, u32 target,
> -			 const u32 *msg, u32 len, u32 *buf, u32 buf_size)
> +			 const u32 *msg, u32 len, u32 *buf, u32 buf_size, bool *sent)
>  {
>  	struct relay_transaction *txn;
>  	int ret;
>  
> +	if (sent)
> +		*sent = false;
> +
>  	relay_assert(relay, len >= GUC_RELAY_MSG_MIN_LEN);
>  	relay_assert(relay, len <= GUC_RELAY_MSG_MAX_LEN);
>  	relay_assert(relay, FIELD_GET(GUC_HXG_MSG_0_ORIGIN, msg[0]) == GUC_HXG_ORIGIN_HOST);
> @@ -517,13 +522,15 @@ static int relay_send_to(struct xe_guc_relay *relay, u32 target,
>  
>  	switch (FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0])) {
>  	case GUC_HXG_TYPE_REQUEST:
> -		ret = relay_send_message_and_wait(relay, txn, buf, buf_size);
> +		ret = relay_send_message_and_wait(relay, txn, buf, buf_size, sent);
>  		break;
>  	case GUC_HXG_TYPE_FAST_REQUEST:
>  		relay_assert(relay, !GUC_HXG_TYPE_FAST_REQUEST);
>  		fallthrough;
>  	case GUC_HXG_TYPE_EVENT:
>  		ret = relay_send_transaction(relay, txn);
> +		if (sent && ret >= 0)
> +			*sent = true;

What happens if the first send succeeds (setting *sent = true), then the
VF replies with GUC_HXG_TYPE_NO_RESPONSE_RETRY (txn->reply == -EAGAIN,
meaning the VF did not process the request and asked us to resend), and
after jumping back to resend: the second relay_send_transaction() fails?

Wouldn't we jump to unlink and return an error with *sent still left as
true from the first attempt, even though the VF never acted on the
message? Maybe we should reset *sent = false right after the resend:
label (and perhaps cover this in xe_guc_relay_test.c)?


>  		break;
>  	default:
>  		ret = -EINVAL;
> @@ -554,7 +561,34 @@ int xe_guc_relay_send_to_vf(struct xe_guc_relay *relay, u32 target,
>  {
>  	relay_assert(relay, IS_SRIOV_PF(relay_to_xe(relay)));
>  
> -	return relay_send_to(relay, target, msg, len, buf, buf_size);
> +	return relay_send_to(relay, target, msg, len, buf, buf_size, NULL);
> +}
> +
> +/**
> + * xe_guc_relay_send_to_vf_sent() - Send a message to the VF and track its dispatch.
> + * @relay: the &xe_guc_relay which will send the message
> + * @target: target VF number
> + * @msg: request message to be sent
> + * @len: length of the request message (in dwords, can't be 0)
> + * @buf: placeholder for the response message
> + * @buf_size: size of the response message placeholder (in dwords)
> + * @sent: set to true once the message was handed over to the GuC
> + *
> + * Like xe_guc_relay_send_to_vf(), but also tells whether the VF may have
> + * received the message, which the return value alone can't, since a failure
> + * reply from the VF and a failure to send are both negative error codes.
> + *
> + * This function can only be used by the driver running in the SR-IOV PF mode.
> + *
> + * Return: Non-negative response length (in dwords) or
> + *         a negative error code on failure.
> + */
> +int xe_guc_relay_send_to_vf_sent(struct xe_guc_relay *relay, u32 target,
> +				 const u32 *msg, u32 len, u32 *buf, u32 buf_size, bool *sent)
> +{
> +	relay_assert(relay, IS_SRIOV_PF(relay_to_xe(relay)));
> +
> +	return relay_send_to(relay, target, msg, len, buf, buf_size, sent);
>  }
>  #endif
>  
> @@ -576,7 +610,7 @@ int xe_guc_relay_send_to_pf(struct xe_guc_relay *relay,
>  {
>  	relay_assert(relay, IS_SRIOV_VF(relay_to_xe(relay)));
>  
> -	return relay_send_to(relay, PFID, msg, len, buf, buf_size);
> +	return relay_send_to(relay, PFID, msg, len, buf, buf_size, NULL);
>  }
>  
>  static int relay_handle_reply(struct xe_guc_relay *relay, u32 origin,
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.h b/drivers/gpu/drm/xe/xe_guc_relay.h
> index 385429aa188a..05ebd3e30e23 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.h
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.h
> @@ -21,6 +21,8 @@ int xe_guc_relay_process_guc2vf(struct xe_guc_relay *relay, const u32 *msg, u32
>  #ifdef CONFIG_PCI_IOV
>  int xe_guc_relay_send_to_vf(struct xe_guc_relay *relay, u32 target,
>  			    const u32 *msg, u32 len, u32 *buf, u32 buf_size);
> +int xe_guc_relay_send_to_vf_sent(struct xe_guc_relay *relay, u32 target,
> +				 const u32 *msg, u32 len, u32 *buf, u32 buf_size, bool *sent);


Please add a matching stub for xe_guc_relay_send_to_vf_sent() in the
#else block below (setting *sent = false if non-NULL and returning
-ENODEV).

Thanks,
Piotr

>  int xe_guc_relay_process_guc2pf(struct xe_guc_relay *relay, const u32 *msg, u32 len);
>  #else
>  static inline int xe_guc_relay_send_to_vf(struct xe_guc_relay *relay, u32 target,
> -- 
> 2.52.0
> 

-- 
