Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A971606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 12:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MPNJEnNq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C59910E321;
	Mon, 28 Dec 2026 12:07:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC87D10E321
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 12:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798459650; x=1829995650;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=bPyIQxOFn1sivbQ8IcX/azN3H4Hws+kIs0d6qIXtc04=;
 b=MPNJEnNqCHc3ElzT6MtZV/KLytC7g0ZUQjm4+L8DKP/or6FaDR79CbI7
 zlv7mz0m/N/9QwTRQsDCmK9Tb+Xl9Xp0u121rwTZy+OGZGJATzp+PC/iY
 bvccxCZKcY9av47t6CkV+ZoTkAa5/IivwudWmkF4DB9QnRxSic4Hfd4U+
 E3Zo3TF8ACfFd5UmzFu6AME1jXbAYJKSEF2iKndKj2yLAY0SqP29bBtra
 BXU/oY4oF3f1ObFDwgoroE1H7lp2Dxrn/YG4QCSfJPEwvILYKlxHljUBA
 rmr7RQJR7uJGRz4eeyAfZdBu44ppn/Q74lLTrbHaBoCavrJQhs1+awfrl Q==;
X-CSE-ConnectionGUID: +akuL8pOT3mm+z1Bf/Gs6Q==
X-CSE-MsgGUID: O8icDvcbSD65sCP2BxCVMg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="337346"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="337346"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 04:07:30 -0800
X-CSE-ConnectionGUID: GHrAJNiWTAedMHfPWY0bYg==
X-CSE-MsgGUID: TB99RVLnT6igf+UQgKuVIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20748068"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 04:07:30 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 04:07:28 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 04:07:28 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.47) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 04:07:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FmlXUiUWZBLt69e3wpkY05KJ6XzC454ROMCCZjNbnFSBo4cF8aQdYIBX4n2KN4RJMJJT5Vhs3QBDdeda2K+740KlQI6qgGztoa5hzi4kPG4jhaUpNfO2RWNXjpK5A1KQe/f7azXjP5peUP56K294n5tpMofB7LpM9XDvsQQj8oZTDZNskuIEjd+8Q24AHSoxsdtm+P7erlC1fUaA5S2I1w38u4mckdd9QTad71cMQEgljg23Qphqth3JX71CXA1IWg6rr6nI4agAqlh3Kq7855YV6NO2Oyko15z1hb45OCZ/rviIDVoFoCJJkb6seQ4HbhYqMfjDX7mHW9b79GFYGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wqX64ZRg/fMUzPvDb6VaqlOOUv7c9rj/vjR+ZW5033c=;
 b=gfNmErtq6C/2H38l9JQ/6mIT+B54HES2XesS9F4xcbDNy34DyHPJM3tQwKFZ1u32IMTgdT2LKIE85MNZsK9K4Q39BKa4x7JTHfeaG2RTwwfiKXRxU0CbrLiNzSca3R9TI19SjKeSefAns+gzHXstq/EsFR8zHXVx5q9fbAMgZwwzSt7SnFyCNmByk2wjsDz5OtfMfZo3ViS1BWv206Tmy0zYGMJRUFeDpVjeimFEYIggUe+E1qzNFj2gtk0HbR0piDYSuwTCr0FsB+4ixJB1K7ze13cns5A0lf7KdQVLVuE+y0G6MiwBDGZecs5TYYo9cG5+p23txuuHj7gcpCTDkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by BL3PR11MB6459.namprd11.prod.outlook.com (2603:10b6:208:3be::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:07:23 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:07:23 +0000
Date: Mon, 28 Dec 2026 13:07:19 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Matthew Brost <matthew.brost@intel.com>
Subject: Re: [PATCH v6 3/8] drm/xe: Define VRAM regions and pools
Message-ID: <20261228120719.5ijbngnm5wic74j5@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-4-piotr.piorkowski@intel.com>
 <aab23221-28af-414b-80b6-585ef5867cf8@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aab23221-28af-414b-80b6-585ef5867cf8@intel.com>
X-ClientProxiedBy: DB8PR06CA0061.eurprd06.prod.outlook.com
 (2603:10a6:10:120::35) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|BL3PR11MB6459:EE_
X-MS-Office365-Filtering-Correlation-Id: 4307eb5a-1cf5-4689-c8bc-08df64db2138
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|1800799024|23010399003|366016|5023799004|11063799006|4143699003|56012099006|6133799003|3023799007|18002099003|22082099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: /jVZjdGMxIZ0opmcmGq92/BUQRPqcCWPV3yW4c1oKAv2hH+NTfMRPr9jpepxhu88ezXRICoIQjRvWA6iCB38IweuiUag78GvcxbKD3MgMIdlMXy/cMvWAuLlPWdxxTQfPLgTRvFhE4nHcvkxSgrqf0CShGtah8OjEtUzWy6HBseD5CBVWw6R5ZhJ7Duu6D9QgLexnUkIf6cwt4191SJpHeV5rXnbEmUba8gZWBUu8aw3l8pQjl4SRnMpZybOC7PcwJV5vIAxSeYyguks8R+y4MbpxHGlxOfb6oiRdS/fG3dE6+A5+Pvyv+zTsNOBH3q+LufkqSiLqkw2kY8S68uwDP7vBOAhpIFaY0vQT2iHYJeImvdwmb/00Z6ni+k//pnKfNpeQirKAG1uDMX6J3V2w5ohu4D904CzT3j8PExqRTG/vaW21V3aINSXT/0opetyMb71zH3lHA/zRXPaNgFwrxP9yM8jbsM/X9Pa88gRYku9bJuXixaX1e4qe5Xiv69CMIEWqhED773DoIljMQ9m9fcs53VsoVFzhBbSuAIu58qMPmLdPpeKPkWao9HHxgcX1TP6Yz7lgGNYWke/ztJe34sMq/i0mLxqMAQfe+Aqm34MDL/s5Za0wGh3Sv15OiPE9KOHET/CrB59uIoAkLz/n55ECHHPV1zdNAxGUA03YHg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(1800799024)(23010399003)(366016)(5023799004)(11063799006)(4143699003)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SHE2blh0ZXFqa0laUEJNbG1TWjZlVmovQlcwUnlXaG14NWt1ZzQ1dFB6Uy9K?=
 =?utf-8?B?ZHowaGg4RHJqYkZRUzJjSnZlZ3BZNnFCNFMvMlFXTTdtRUttODdoU0drTnA2?=
 =?utf-8?B?N2d2a0lEMEpWOVdveEYwTmFmRlBXWWphbVB4ZHN2LzFsY1dwL0F3Yi84UlFE?=
 =?utf-8?B?d1BnK0FqSHhRaWVVdlY5S1lQOWpvRE4wMU44cHEzRmpsQzV5aXVSeURkSmho?=
 =?utf-8?B?cUxFTFdzTGc5UzhBRkZoREt6NzlDWWI4M3l0bXBmbDU4MEVsMFVIQU1JVjdx?=
 =?utf-8?B?bUlnNVp0aWFBUlhQYUo1eENlU0U0K3dsTkcxUXJxWCs4ZGJOWS9CUUVWVzM3?=
 =?utf-8?B?dTRRb1M1SSt0NUZDOCtUdHR6aUZvdWhYSk91dDI0L1QwY1VBcVZFQS8reVNi?=
 =?utf-8?B?bTJUc1FzRm45MVpjM1g5TFpoSmQxMTAyYTNpUnFtSHlhKzYvclI2SlhSQ0Vy?=
 =?utf-8?B?Q0dDK2o5eE5sb2RKWU9aUnE4a0xvOXZhc2ZjbHQ4aDlxVk9tcitJQlRQM2U4?=
 =?utf-8?B?bzZWZEhyMmJOT1RvK1hCMGZvUE9XamJCT2Y2TnRDTk0zQ3M5V2lKTWdEb1BK?=
 =?utf-8?B?SnlpV1NPdHhRUFRlQ2FoWVhsOTZBbjI4ME8wL01YL0JDdVNEbnNNUDNTOFVU?=
 =?utf-8?B?MTgyQXdLYmdQdU9nZHFnQzFQSGc4SHRqRGcrMzRKUG1TM2xKWnBKRFNGNEdG?=
 =?utf-8?B?WFFqNElTNHg1eDQvM0U3Y2U1aW14R2c1d3h2eHlncUd2US9TMDhlUVh0eUZs?=
 =?utf-8?B?ZUhHV2NMOXlJYklXUXdKK0VXSzRKRjBIdHhsRHV2RTh3WXdLT0RYaC9iWXlZ?=
 =?utf-8?B?OElCdlkyZTVLRFNEL0RRbDJQYWhBRzBWWVZwQm5PM2hSZmNwQkR1YVBuWjZG?=
 =?utf-8?B?VnNXc01ZQnJGalJaL1NQeVFFRW1FWFFxbmF6eDdXalpRakx5UHBUZzkySGND?=
 =?utf-8?B?eHg5ZkI4Y3FtNWFuTmZZendKYUhRNG41bVlhME5sd1VDR3ZOemVocGtKZjFN?=
 =?utf-8?B?SWFwaTlONmNQSzUvSVp3MjVibHd3enkxRW5NaUxSK0NPTzFvQldSQlFHOU9x?=
 =?utf-8?B?bmdZdnJLTE16QlY4RFNCdFRlZ3NWdjNxbDlHNTE3MS94YzNjSmFnQzZ6Nlgv?=
 =?utf-8?B?dk5OUHNyVUptTW9YdThLY1FoL3hYYk1UQjJxZHQxTXNxUjMvUjM3MXUrZFc0?=
 =?utf-8?B?VllNcHRJUXFtQU8ySHBIdjlQeUZJeGJJSDR5Vy9RSXZkNkFLQlZiRXF1dXpZ?=
 =?utf-8?B?TlB4M2RYd2tNNzhFaEVkTndrY1E2MmRucnNOL1FkRmZxNWJBaGRBZ3ljOTZx?=
 =?utf-8?B?NUZZWm5VWTdMdTRiRGVnVEUwb1NNdHZTS1ZNN05nQThIWjRrbGthdlZaaXJR?=
 =?utf-8?B?OFd1bGZhbnQ1QmlXVklVSDB4YnNGeGo4YnNTMGMvOENUeXlrTzdDY1FTS2Vn?=
 =?utf-8?B?eGFYUnhoZTYzUE53bk9WNUtpZ2o1WTUxQjlEVnZXK3N1cHMxNDhHVVVzaU9W?=
 =?utf-8?B?VWNKeDB1QmwyUG93TVMyUURCMlNjaExsZCtYaGFOZUtrQklwcTRQK0VGUUhZ?=
 =?utf-8?B?d0ZjZ0cvZW1IbnJLOFRXb3Q3SVJMU1pqS2JqL2NXSlM4eE5jc09HdUYxeFZj?=
 =?utf-8?B?NUNSYWFUZnBCaHZ6Umd0RHVZK0dJMXRDUzhJcWlacUNvUnozYi9QZjFpYVJD?=
 =?utf-8?B?Vjgvb2RvNHJKNFo3b1hKUkN1d2N0NnVPeTR5dFFRbHEvRkNQWkhCNGVxNnlE?=
 =?utf-8?B?T29xRmtqaDVhY0pPR1hzL3Z5dk5GK3VUL09WOHpkUXhlNFpJUWpUd2g4dEpU?=
 =?utf-8?B?TFZ1ZEhqd0UrV3BNZFFiaDE5bzRtZnVEbGVHVXhjRkdHc1Q4Z3NFeWFJSldu?=
 =?utf-8?B?SjRiZVpSc2M5VnQvdHNzVExEOTNOSmNqVmwvOGRPSFZ5blIrWHBZVitPS1dI?=
 =?utf-8?B?R1ZjcjUvL2M3bU5LYXo1d1JtQjVubHV2cXBmc1EyaE5rQnBuZmIwWUhnMzF5?=
 =?utf-8?B?OXJjVWZBMlZsNzVTSkVuRnpNbWhuUUJFKzJxcGpyclpQYmV3MVNkalJ2NEF3?=
 =?utf-8?B?N3ZtQXNIQkdBaXFRdzNwYkpDT3oyMDNyQVVvTWIwOHJzUGg3YUJMaTlIVzdk?=
 =?utf-8?B?NHV0aVQ2N1ZTWWNwQjlyK1F6ZzBvZmJuL1Fid0kzdko0OTdHdVBSYjlqN1ov?=
 =?utf-8?B?aGFhM3F2R1ZXVjZ0cTEybzRTbVEvZkF5UGN4dnRCTmhwZUVOQm9IN2NPUW42?=
 =?utf-8?B?TTBocHEzazFCRWViOXM0SkttVFdpWko5R0tGOVlXRWFjRWJCTm5qajc0UTJB?=
 =?utf-8?B?ZjBhR01SSFZzL1l6RVNYYTBic0Uxd2NkcUJRYUx3VG0yZzhOQnBMY1hhQm1x?=
 =?utf-8?Q?5a1WHNJy6AQEn7E8=3D?=
X-Exchange-RoutingPolicyChecked: UTVjlBnhpH885L1o5ziv++UnehCIbxgOIxXAwHNq4anuQ+1316JUz7cMjlxJiJu0yV/qPbfpUsemPsAOXR3P1L6hyHGV3MDWhK06B3o+bqt+/+Q+1H3+8pUw4d6lvQclpX8llodFRVL898Q232P/s7u9JsuxxPrbpapwVbKlgQjM6+G78vBIpS1BXags53HBntQhL4NBbX8tSI/guAjd6mMyQYzcBtCfxkCo8DHQpqjRztQIz2OuZ1DQSs9HMJcgqEnqBJtdq7SM62Mj6WFjAUoQRXLbzZCuk/rfKSCUULkrpQ/d30T63kvstOzVSzrFaTu6Zg/GdkEULgT4s3CLiA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4307eb5a-1cf5-4689-c8bc-08df64db2138
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:07:22.9731 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WB7PI97/UVVbBZc5ySDiHRYzry+uzsnj0GE8qslHZo1nVHoA3BlIpR+TYLzQKF3bkYUuxKR4DB2WfFuRaVZukgwgmFtq4RRC3V7ldVZ61kA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6459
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Matthew Auld <matthew.auld@intel.com> wrote on śro [2026-gru-09 13:47:58 +0000]:
> On 08/12/2026 12:08, Piórkowski, Piotr wrote:
> > From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> > 
> > struct xe_vram_region currently describes both the physical VRAM range
> > (DPA, BAR mapping, TTM manager) and the target that BO allocation paths
> > ask for. Allocations carry no intended use, so there is no way to keep
> > part of a tile's VRAM for kernel-only allocations such as page tables
> > and LRCs, or for VRAM provisioned to VFs.
> > 
> > Add struct xe_vram_pool, a stateless allocation handle that ties an
> > intended use (general or kernel-only) to the region and manager zone
> > backing it. The split of a region stays in the manager zones only.
> > 
> > Also add enum xe_vram_binding to tell the device-level aggregate region
> > from the tile0 region, as both use id 0, and add a DOC section
> > describing how regions, zones and pools relate. Hook it up in xe_mm.rst.
> > 
> > v5:
> >   - Make the pool a small handle, drop the pool array from the region and
> >     keep the split in the manager zones only (Matthew Auld).
> >   - Reword the documentation (Matthew Auld).
> >   - Drop the claim that a pool can be backed by a region of its own, BO
> >     placement does not support that.
> >   - Include the DOC section in xe_mm.rst.
> > 
> > Cc: Matthew Auld <matthew.auld@intel.com>
> > Cc: Matthew Brost <matthew.brost@intel.com>
> > Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> > ---
> >   Documentation/gpu/xe/xe_mm.rst     |   6 ++
> >   drivers/gpu/drm/xe/xe_vram_types.h | 139 ++++++++++++++++++++++++++++-
> >   2 files changed, 144 insertions(+), 1 deletion(-)
> > 
> > diff --git a/Documentation/gpu/xe/xe_mm.rst b/Documentation/gpu/xe/xe_mm.rst
> > index 95864a4502dd9..0a1b83486d92f 100644
> > --- a/Documentation/gpu/xe/xe_mm.rst
> > +++ b/Documentation/gpu/xe/xe_mm.rst
> > @@ -22,6 +22,12 @@ GGTT Internal API
> >   .. kernel-doc:: drivers/gpu/drm/xe/xe_ggtt.c
> >      :internal:
> > +VRAM
> > +====
> > +
> > +.. kernel-doc:: drivers/gpu/drm/xe/xe_vram_types.h
> > +   :doc: VRAM regions, pools and zones
> > +
> >   Pagetable building
> >   ==================
> > diff --git a/drivers/gpu/drm/xe/xe_vram_types.h b/drivers/gpu/drm/xe/xe_vram_types.h
> > index 646e3c12ae9f7..4e64db4aedd7a 100644
> > --- a/drivers/gpu/drm/xe/xe_vram_types.h
> > +++ b/drivers/gpu/drm/xe/xe_vram_types.h
> > @@ -15,6 +15,141 @@
> >   struct xe_device;
> >   struct xe_migrate;
> > +/**
> > + * enum xe_vram_binding - VRAM region binding types
> > + * @XE_VRAM_BINDING_NONE: no binding assigned, default value of a zeroed region
> > + * @XE_VRAM_BINDING_DEVICE: device-level region aggregating all tile VRAM regions
> > + * @XE_VRAM_BINDING_TILE: VRAM region bound to a tile
> > + */
> > +enum xe_vram_binding {
> > +	XE_VRAM_BINDING_NONE = 0,
> > +	XE_VRAM_BINDING_DEVICE,
> > +	XE_VRAM_BINDING_TILE,
> > +};
> > +
> > +/**
> > + * enum xe_vram_pool_purpose - Intended use of a VRAM pool
> > + * @XE_VRAM_POOL_GENERAL: general use, available to userspace
> > + * @XE_VRAM_POOL_KERNEL: kernel only, never exposed to userspace
> > + */
> > +enum xe_vram_pool_purpose {
> 
> pool_type is perhaps more natural IMO.

Agreed, renamed to enum xe_vram_pool_type...

> 
> As discussed, potentially we could explore just making everything a zone,
> even if there are gaps between zones. With zone just becoming a lightweight
> region within a manager. With the idea that we don't need two different ways
> to describe the kernel region/zone, depending on the exact config. But not
> sure what that would look like exactly, or whether it would run into
> issues...
> 
I'd rather keep regions as they are for now. A region, and with it its manager,
describes one physically contiguous range of VRAM, and the zones only split that range.
On multi-tile each tile's VRAM is a separate region with its own TTM memory type,
and the uAPI exposes those regions per tile. Making everything a zone,
with gaps between them, would mean one manager covering VRAM of several tiles.
That doesn't fit the per-tile memory types that BO placement, eviction and the uAPI rely on.

It's worth looking at in the future, though.

> Reviewed-by: Matthew Auld <matthew.auld@intel.com>

Thanks,
Piotr
> 
> > +	XE_VRAM_POOL_GENERAL = 0,
> > +	XE_VRAM_POOL_KERNEL,
> > +};
> > +
> > +/**
> > + * DOC: VRAM regions, pools and zones
> > + *
> > + * VRAM is described by three objects:
> > + *
> > + * - struct xe_vram_region: a physically contiguous range of VRAM with its
> > + *   DPA range, BAR mapping and TTM resource manager.
> > + * - struct xe_ttm_vram_mgr_zone: a non-overlapping part of a region, backed
> > + *   by a separate buddy allocator.
> > + * - struct xe_vram_pool: the handle used to allocate VRAM. It carries the
> > + *   intended use (general or kernel-only) and points to the region and zone
> > + *   backing it, so allocation paths never deal with regions or zones
> > + *   directly.
> > + *
> > + * Regions
> > + * -------
> > + *
> > + * A VRAM region is the physical representation of a piece of VRAM. It holds
> > + * the hardware properties of that memory: its DPA range, the part mapped
> > + * through the VRAM BAR and its usable size. It also owns the TTM placement
> > + * and resource manager, so TTM sees every region as a separate memory type.
> > + *
> > + * Each tile has at least one VRAM region. A region is identified by the
> > + * (binding, id) pair. For tile regions the id is the tile id, which the uAPI
> > + * relies on.
> > + *
> > + * The device-level aggregate region only sums up the tile regions for
> > + * reporting. It has no resource manager and no zones, and nothing is ever
> > + * allocated from it::
> > + *
> > + *         xe_vram_region "device" (VRAM region id 0, binding DEVICE)
> > + *         ,-------------------------------------------------------------.
> > + *         | ttm:   unused, no resource manager                          |
> > + *         | zones: none, nothing is allocated from this region          |
> > + *         | size:  total VRAM of all tiles                              |
> > + *         `-------------------------------------------------------------'
> > + *
> > + * Zones
> > + * -----
> > + *
> > + * The VRAM manager of a region holds its zone layout. An allocation is
> > + * always served by a single zone and never crosses a zone boundary.
> > + *
> > + * By default a tile region has a single zone, zones[0], spanning the whole
> > + * usable range. zones[0] always backs the general pool. Before the manager
> > + * is initialized, a dedicated zone can be carved out of the bottom of the
> > + * region. It takes the next free index, and zones[0] is shrunk from the
> > + * bottom by the same size.
> > + *
> > + * The VRAM BAR maps a region from its bottom, so on small BAR only the
> > + * bottom of the region is CPU visible. A zone is a single range, and only
> > + * zones[0] may cross the end of the CPU visible range. A dedicated zone
> > + * therefore has to fit in the CPU visible range, leaving some of it to
> > + * zones[0].
> > + *
> > + * Example of a region split for a CPU visible kernel pool and of a region
> > + * with the default layout::
> > + *
> > + *         xe_vram_region "tile0" (VRAM region id 0, binding TILE)
> > + *         ,-------------------------------------------------------------.
> > + *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
> > + *         | .---------------------------------------------------------. |
> > + *         | |  zones[1]                 |  zones[0]                   | |
> > + *         | |  offset 0                 |  offset zone_size           | |
> > + *         | |  size   zone_size         |  size   usable - zone_size  | |
> > + *         | |  own buddy allocator      |  own buddy allocator        | |
> > + *         | `---------------------------------------------------------' |
> > + *         `-------------------------------------------------------------'
> > + *                  ^                               ^
> > + *                  |                               |
> > + *             kernel pool                     general pool
> > + *
> > + *         xe_vram_region "tile1" (VRAM region id 1, binding TILE)
> > + *         ,-------------------------------------------------------------.
> > + *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
> > + *         | .---------------------------------------------------------. |
> > + *         | |  zones[0]                                               | |
> > + *         | |  offset 0                                               | |
> > + *         | |  size   whole usable range                              | |
> > + *         | |  own buddy allocator                                    | |
> > + *         | `---------------------------------------------------------' |
> > + *         `-------------------------------------------------------------'
> > + *                                     ^
> > + *                                     |
> > + *                                general pool
> > + *
> > + * Pools
> > + * -----
> > + *
> > + * BO placement takes the pools from the tile (&xe_tile.mem.vram and
> > + * &xe_tile.mem.kernel_vram) and turns them into a TTM placement restricted
> > + * to the pool's zone.
> > + *
> > + * A full zone never spills into another zone or another region, otherwise
> > + * the reservation would be meaningless. Until a dedicated kernel zone is
> > + * carved out, &xe_tile.mem.kernel_vram simply points to the general pool.
> > + */
> > +
> > +/**
> > + * struct xe_vram_pool - VRAM allocation handle
> > + *
> > + * Stateless handle tying an intended use to the VRAM region and zone that
> > + * back it. See the DOC above.
> > + */
> > +struct xe_vram_pool {
> > +	/** @region: VRAM region serving this pool */
> > +	struct xe_vram_region *region;
> > +	/** @zone: zone of the @region manager serving this pool */
> > +	struct xe_ttm_vram_mgr_zone *zone;
> > +	/** @purpose: what allocations from this pool are for */
> > +	enum xe_vram_pool_purpose purpose;
> > +};
> > +
> >   /**
> >    * struct xe_vram_region - memory region structure
> >    * This is used to describe a memory region in xe
> > @@ -26,9 +161,11 @@ struct xe_vram_region {
> >   	/**
> >   	 * @id: VRAM region instance id
> >   	 *
> > -	 * The value should be unique for VRAM region.
> > +	 * The pair (@binding, @id) must uniquely identify a VRAM region.
> >   	 */
> >   	u8 id;
> > +	/** @binding: VRAM region instance binding */
> > +	enum xe_vram_binding binding;
> >   	/** @io_start: IO start address of this VRAM instance */
> >   	resource_size_t io_start;
> >   	/**
> 

-- 
