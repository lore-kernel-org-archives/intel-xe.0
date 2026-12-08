Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9902C606A68A
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lRlMNwDd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D0F810FA1B;
	Tue,  8 Dec 2026 12:09:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F47610E6C0
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731737; x=1828267737;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=7lTfq8hJa8J9GbcG9KjPJGG+iAcDIuwqJk0UDCPtPT0=;
 b=lRlMNwDdGeq3FilKl6oKBB1KtnYjwYPIjvd9qeoe3vUXWiR5vCey2AAJ
 NL4LrzAjb6plsvfiqaOJIAFrHLfH28tzYB2TXSR3LeRU4N2/fzASUgkmG
 Mmi+963k9MLaGx8q4Snz+jmjCQ/yaOjX4p7CG/KaYkpX3DA7JZQ1NlQ6B
 4qLes8EEs6Mto3Fh64dCiWtXDoHkn4Mz/9aHiFyivRqAOwrBhdccM2iyE
 RDIHtlE/QZ+UWDQjbgIgdPP/LzPbts4T6KtzyUyBB2vlNdWcX9PWdlG20
 v7NednXDEaYFTYJPDcKbAWu54q/zYXfjy75GWC4KMopEUXWNcahX+YxwH Q==;
X-CSE-ConnectionGUID: qkgmQk77SXmpMJsRIteBXQ==
X-CSE-MsgGUID: vBNkC4KXR86DyklTXssHQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5596805"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5596805"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:08:57 -0800
X-CSE-ConnectionGUID: ju7juOtpT7KB/lAtyESOPw==
X-CSE-MsgGUID: elT74cNQQ3+6FlWISGwTUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14906178"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:08:56 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:08:55 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:08:55 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.61) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:08:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z+9tESctXbrrNfAxnQ+auRi4wDYHpsPG1WWqg2WFuC0dw+eJX+qnisKqcI3F0+48LmEspQ6AObkKSXT+diGhG7SpmvLnLhYgG14YGHagS8zFnfSJxw+RxImKoCCwFy6+Ao+ql5wpT5elFWlGUCjjp+EsTSRmaOIoOlhSdc97ezkKBZe7MT10M5SsQOTaT/oBvj5rilDYQog6EvBfd+/sJQpZzSwz9mV3hpMk1aprGKc3aQY/xl6SiO3Jnh0QuAfj9vkex5LIlZNMbqqSpMuAKeH0pIrII+afRsWzxyf9nqZ5irJ7tLzscTFdn/eM5spmOyM54Ia5DirQM1qUOYO7uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7lTfq8hJa8J9GbcG9KjPJGG+iAcDIuwqJk0UDCPtPT0=;
 b=FvLRqp72J/B0aJglJpR+nId9X+r01doJie9j9em+AS5O2C3Fn9gDLRYn76/hP6XW3/nXWBQXtkF+NguEHH8sqVQBz+kzyQBTEI+/fVSCzBMt8FEWyRJpinLs4qs57GjsVtwk2Hd+jKUOxZgyNFakx+hMeP5nwgE19jXQhp7bDSBhMH75u8p8Ui3ZDnoSteSw0LbOWyBeZAg/PK5oZTwFp+U7MWUuQeI+kbJGF3pRCZWNZjkJejSdjG+nI6v42O1cS69j4f729lswA4Y675I+9yt+ry5+ePnOC0oRGDPODSVs/+x9dodPap00tx/8TTQJJrbbnecRE0ToYl33/qWtRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5949.namprd11.prod.outlook.com (2603:10b6:510:144::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:08:47 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:08:47 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v6 0/8] Introduce purpose-specific VRAM pools
Date: Tue,  8 Dec 2026 13:08:30 +0100
Message-Id: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR07CA0255.eurprd07.prod.outlook.com
 (2603:10a6:803:b4::22) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: f101c613-ee76-4433-a348-08df55240315
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|261021135927099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: RtWFy+CZTP45IweRO9O5er6VjCFJc+4B5CbKqnz8JAM5x4HfrUnNfIZf3qz0JK301pxJNALpiWG1ef2axeeZBzH+FwBbDZodtCbX8NXGrpzFLXqpZnkv1IM5PCd7SIDFJEFzLSCKMJ+5eaGD6R92MCLyDS7NXA9c6Ir46h3acyjNks8qnFY3LrV9OtCMqzXo4QVj5Xcyd12ybeLo0hIf5+UlNBG3Pwrdi6adq15n5hs1zYSsne1APnaBfl7pDOwGWM5U8BgYqUUzWJU8doEmi1nl1TWjmSBZ7VXVzmAlDk2GGUMQXpdjuVDdy0xHzYr9ccgzf7kuO2EmN5cmnX4mVWBcnqExlNxXdAzcmuc6Oqtm1yVV5rK+64jKGmF4ehGjsoVxVe5u3PqM8jYkN7smVzD9Gv21ilK9DwyUHExG4phwTBagTjeVqECurHjd9KbtmyZuLr/7eghLNqBL6Ji9XZ6Lu13TKH5P8LKqtDh5p2WdG6P88CITF0KC8DnvTpAbJSdMKOvK5wRFzWgEAQdKgsySfppC9L+3sbjRHp1O3qlvWAW2Tf3rbyLDE/47NKzVPwowd/YUou41HUmJz8GjQSwmBr1CZBpsln4j5kRs2JR+YvN+ImxSQKDNOqMG25hpe5OgfJoN2kPZgdmNEaTuQyq9dHRAamEcJsz1raWAGQI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261021135927099003)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SlllZWN6UHNuVG5uNGFnK0pjZHM3ajJMSE01L3I2SlczeWh6N1gzQlVyMTBB?=
 =?utf-8?B?UDhzUlBkZERZTFArUFI2NWg2MGphbmFuTCs1eWJmZXE2K0E2cUNDcHdnYjYr?=
 =?utf-8?B?WEVBblg2OC9jdTRpQnJjZlB4RTNna0dyNkQrZWZXdWdJMzZWUlBZb0tNUXE0?=
 =?utf-8?B?SldTYTlBcTQ1dGJ4c0phRExOMm9WYkxrdXZ4V242QzRaZXdRVUs5dlpuRXM2?=
 =?utf-8?B?Q0JTcjFHdWpSR1VUUUJxRTV6VDR4clgxTlhDQmpFT0c5VUduaW94TmgxdzdL?=
 =?utf-8?B?STZ2SVdWd2xLL0N5WmJNSTJXaE9LNmNlbTBoSkpwZ3lYbEN6eWlLNG8yRWtk?=
 =?utf-8?B?ZE5qQjlUM3NjNnBYZW1RbDEvbzF0S3VSRW1oeXBUaXNsbDloTUEwWTg2aEJs?=
 =?utf-8?B?YzNDY29CbkZ1ZG5JakhDbERlZlgyL3lYQXY1UzlCSm5nZFJGOWd0U29LNkdZ?=
 =?utf-8?B?ajVESnhSeHV6ZjcxcW5QcGFudW9lRS9NZEJZM2VhaVQxNDQ5eTFoYnJlWjNH?=
 =?utf-8?B?S2h1RFhmaUhURXcydVhEZ3RsTTBWek80V1RocldXSERKYWs1UDZBTUVxbm0x?=
 =?utf-8?B?OVA2OEk2b2F1NlIzUnlQUTlYbHlJaWM2K2lwWHpEVjZzVUlzaytTbjk4eVF4?=
 =?utf-8?B?Tlcydkxpb1huSWt4NStoejVSbGJ1aGl5UGt4U3QwTG00RzU0T1ZuLy9aVmhL?=
 =?utf-8?B?eU13akpUVFNIRXhaWVRGNFp1ZlZzMEFYZkdDakRnZC8wYzF6b0s4VncrTVhx?=
 =?utf-8?B?RTloMUxKN1d2TzJzazcyVlR4Q1p5aWgrRmJHcit5Vmk0ZUJZZVM2Y1pCVVI2?=
 =?utf-8?B?bjZJNnRWR0xyRk80aXdWWmdxYVVpWGtyaFgxaDhBM09QUkhlZWhYZml1Sk5k?=
 =?utf-8?B?dlRySWpSR1hCajQ4eFVNdHVBOFRSQy8zTk1tU1g4Ry9pUDh3V2xOUEJabkZE?=
 =?utf-8?B?TXpzNjZSdm81VlVLZDJpc0VDRU1nZG50VDRvVzA1MHdOZFBkUTQyZktuQ3NI?=
 =?utf-8?B?UERTWGZGK1NYSlpIblZwUFhrQ2g2UGtXMEhjTFNURE51Zk94YjBveW0xS09O?=
 =?utf-8?B?Zk9vVFZZS1UvVElKNERHazljSDRmSG1tVVpBSVNqNHZNN1ArM0piUSt1ZXRJ?=
 =?utf-8?B?TUFSVWkyM1ZER21xbHlwYVN1emdkdzRVNnlUTVdWbEEzeE44Ump3VEJCZ1Nj?=
 =?utf-8?B?dDJnUVdLc253VmIxMWd6UmRLTytwSVFtZ0lWRE1pbEw4QlpZMDVrcXFwTW9l?=
 =?utf-8?B?dUE2VS9DY21TL3BVajlWK1NWTWc3bDhlWmtHbUNGUGtsSXBMaWRGZk1WelRo?=
 =?utf-8?B?aU5lVjU4Ukt6MElnYW5OeTErM3ArOGoyMkRqUWJJOHdOREkzQmhGRE9TQnN6?=
 =?utf-8?B?SENIS0xON0RmUHlvS1dGclgyV0lPMllDVHh0UDh4c3lrTmQ1OEY5ZkNSY0pL?=
 =?utf-8?B?R2NRVkFuTTg0QUJkZGRDSUNSU3F3NmlUK1ZGUUZHMVJCeW5vY1k3OUpQaWls?=
 =?utf-8?B?WVJackg3R1NXanNFM3AvUitxRVRNejRscVNGMU5YL2xPN0ErenVDdFVGOUhK?=
 =?utf-8?B?QjZqd0ZGUm1tNWowYk5JL0EvVm5xd1RSWDFIWnQwREdnZTBnRkxVMXQyZFUy?=
 =?utf-8?B?NXZuWWx5OHU5ZHZTeDhiZUZLdDNPd3hjVFJpWkZ5N3d6OGsraThsbngxbmFY?=
 =?utf-8?B?VC8xWThxL3F4WUphLzVkMUJBekljQm53UjdpM1NSTURvcFJqZUtJWDJTZHMv?=
 =?utf-8?B?eFZWSTBsS2JPdUFuNEt3NXZuSXJCNjVwN0JFaEtXaTNkSzVrRmdqQmVDMENh?=
 =?utf-8?B?YXRlZStjT0FiNy93QXliTjVyK3dDaFF0QzE3K25XYnd6M002MlRXRTZtckpq?=
 =?utf-8?B?VkN2Y0xVRFcvWGU2dzkyVHZoYUhKWkl5ZUt5eTdDUEpkMFM0eis4UmV5U0lU?=
 =?utf-8?B?RnlWYkU5bTYvTnFVMTBac0NqbHFtcnBFb2xSR2E1RXZ2S3dVUVEvNDJHYlYw?=
 =?utf-8?B?R3dDTHI1NklsdFVURXltMTZBRFk4eXhTSndVcUFBdGVoS0RXVmtRM2FEcGlZ?=
 =?utf-8?B?S2haeDJJUVdLSUlCSFZheTVwMjArd0R1VDRWNnFNZ0wra1lLSTEzUnRCRnpO?=
 =?utf-8?B?UFpwN3crT1ZLOEZWTW83N1Y3V20yQW1qbThZdGRRWnI2eDNQYjVFVmZGZW1n?=
 =?utf-8?B?N0RnRWdQOU9SdU1SRy8xWVhYT2FwSHk3UzlkL2k3cDdBRDBmS2gyL3RDVVZQ?=
 =?utf-8?B?TFVYd2hxcXJYMTVnR0syL0NWVytSVXZiUjlJYkplRFQ4SHRsUDdRTFBnT1Yx?=
 =?utf-8?B?Q1ZMc3NuT3g0SVpmWkwyOW9PWDJDUk5pbUI3WHBxODZWVHVMbW9zY3p1RWJu?=
 =?utf-8?Q?vudP7tfhSIpbNbSU=3D?=
X-Exchange-RoutingPolicyChecked: TNcnaOw2Bzd1RS7buIsZbGP+Se+s4qiL5vSd70mQqH/pAirtktQfARuigeYgn0kV8E7BPwhlZeTRiyUpELG+T7TdAN3cAWlW+J4wrom+Y8YbF1RbMQBqJN1W1GTwKXUNZAcx4kYq4tFTHkm8SN8JobZTYk9dTtbpLNjsBIq1CHMZzdpfyqlHGsqfiRGxvMewEgjDJn+aYY+v1+bJMUR3uEQsP7beyxqVxbz9+gdG/98X7tnjKM2IE9QCJlY1hED6RUK+QgB4BpbGdQSq37spHKyofCAX2mbvf82g2+kexaGn+spwDeM0cvy63vY7qKeX7Y0TlvXTN/E/eXMnlZMWvw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f101c613-ee76-4433-a348-08df55240315
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:08:47.0217 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R4+xGVEwTuOERIlm3NF1bbh7MD/j/uJbRjpWmO+stIN3c6zpPyHtEMdK0ToPjvFMKYijWeXYHk60nI7tZTKHCG9NEmTzUfResUQ208TQzvw=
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

This series separates VRAM regions, which own the physical memory, from
VRAM pools, which are the allocation handles used by BO placement.
A region can then be split into fixed parts for different purposes,
without each allocation path having to manage the physical range itself.

The layout of a region is kept in its VRAM manager as zones. Each zone
has its own buddy allocator, so an allocation always comes from a single
zone and never crosses a zone boundary. A pool is a small handle that
points to one zone. zones[0] always backs the general pool, and the
tile kernel pool aliases it until a dedicated zone is carved out.

BO creation and migration resolve the pool for an allocation the same
way, and the placement is narrowed to the zone of that pool. A fixed
placement at an exact address, such as the BIOS framebuffer, uses the
zone containing that address. A fixed range is narrowed to the zone of
the pool. VRAM usage and CPU visible usage are reported per pool.
DRM_XE_DEVICE_QUERY_MEM_REGIONS and the PF free LMEM accounting use the
general pool.

xe_vram_pool_create() can carve a kernel pool out of the bottom of a
tile region before its manager is initialized. On small BAR the BAR maps
VRAM from offset 0, so the new zone has to fit in the CPU visible range
and leave some of it to the general pool. Only the general pool can
cross the end of the CPU visible range.

Nothing calls xe_vram_pool_create() yet. A follow-up series will use it
to reserve kernel-only VRAM. Without that, every tile still has a single
zone spanning its usable range, so no functional change is expected.

The series also makes xe_ttm_vram_mgr_intersects() and
xe_ttm_vram_mgr_compatible() treat lpfn == 0 as unbounded, as TTM
defines it. It adds KUnit coverage for zone setup, zone lookup,
intersects/compatible, per-pool accounting, pool creation and pool
placement.

v5 -> v6:
 - carve the kernel zone out of the top of the region, unless on small
   BAR, so the general pool keeps starting at 0 and can use 1G pages
   (Sashiko)
 - document that a zone with an offset not aligned to 1G can't use 1G
   pages, which is the case for the general pool on small BAR (Sashiko)
 - don't trigger eviction when a placement can't fit in a single zone or
   needs a larger alignment than the zone offset provides, return -E2BIG
   instead of -ENOSPC (Sashiko)
 - test carving a zone out of the top of a region, and expect the kernel
   pool at the top unless on small BAR (Sashiko)
v4 -> v5:
 - Keep the zone layout in the VRAM manager and make the pool a small
   handle pointing to a zone. Drop the pool array from the region
   and the copy of the range in the pool (Matthew Auld).
 - Rename partitions to zones (Matthew Auld).
 - Reword the documentation and the commit messages (Matthew Auld).
 - Split the lpfn == 0 fix in intersects/compatible into its own patch.
 - In intersects/compatible, compare the place with the zone of the resource
   before walking its blocks.
 - Fail an allocation early when its zone does not have enough free space, or
  enough free CPU visible space.
 - Look up the zone by address only for an exact fixed placement, and narrow
   a fixed range to the zone of the pool. Reject a range that does not fit in that zone,
   or that ends before it starts, with -EINVAL.
 - Drop the assert on kernel BOs with a fixed address outside the kernel pool, it could never fail.
 - Drop xe_vram_region_addr_to_pool(), the zone of an address is now found through
   the VRAM manager.
 - Only allow creating a kernel pool, and require a new zone to fit in the CPU visible range.
 - Log a new pool with xe_log_info().
 - Include the VRAM DOC section in xe_mm.rst.
 - Rename the KUnit test files to tests/xe_ttm_vram_mgr_kunit.c and tests/xe_vram_kunit.c.
   Release KUnit resources with KUnit actions, and add tests for intersects/compatible and
   small BAR.
v3 -> v4:
 - Guard the KUnit test includes with IS_BUILTIN() instead of
   IS_ENABLED(), so that the test suites are not built into xe.ko when
   the KUnit tests are built as a module (Sashiko).
 - Rebase on current drm-tip
v2 -> v3:
 - Place fixed placements in the pool covering their address instead of
   the pool serving their purpose, so that e.g. the BIOS framebuffer
   takeover keeps working once a kernel pool is carved out (Sashiko).
 - Assert that a kernel BO with a fixed address does not land outside
   the kernel pool on a PF without LMTT, where VFs could reach it.
 - Add xe_vram_region_addr_to_pool() and KUnit coverage for it.
 - Rebase on current drm-tip
v1 -> v2:
 - Fix NULL pointer dereferences of the tile VRAM pool on integrated
   GPUs in the page fault path, tile asserts and debugfs (Sashiko).


Piotr Piórkowski (8):
  drm/xe/ttm: Treat zero lpfn as unbounded in intersects/compatible
  drm/xe: Define zoned VRAM manager types
  drm/xe: Define VRAM regions and pools
  drm/xe/vram: Make VRAM pools the allocation handle
  drm/xe/ttm: Back each VRAM zone with its own buddy allocator
  drm/xe/vram: Allow splitting a region into pools
  drm/xe/kunit: Test zoned VRAM manager
  drm/xe/kunit: Test VRAM pool allocation

 Documentation/gpu/xe/xe_mm.rst                |   6 +
 drivers/gpu/drm/xe/display/xe_fb_pin.c        |   2 +-
 drivers/gpu/drm/xe/display/xe_initial_plane.c |   2 +-
 drivers/gpu/drm/xe/display/xe_panic.c         |   4 +-
 .../xe/tests/xe_gt_sriov_pf_config_kunit.c    |  13 +-
 .../gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c  | 351 +++++++++++++
 drivers/gpu/drm/xe/tests/xe_vram_kunit.c      | 204 ++++++++
 drivers/gpu/drm/xe/xe_assert.h                |   3 +-
 drivers/gpu/drm/xe/xe_bo.c                    | 113 ++++-
 drivers/gpu/drm/xe/xe_bo.h                    |   2 +-
 drivers/gpu/drm/xe/xe_debugfs.c               |   3 +-
 drivers/gpu/drm/xe/xe_device.c                |   2 +-
 drivers/gpu/drm/xe/xe_device_types.h          |   2 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |   7 +-
 drivers/gpu/drm/xe/xe_migrate.c               |   2 +-
 drivers/gpu/drm/xe/xe_pagefault.c             |   3 +-
 drivers/gpu/drm/xe/xe_query.c                 |  30 +-
 drivers/gpu/drm/xe/xe_res_cursor.h            |  44 +-
 drivers/gpu/drm/xe/xe_svm.c                   |  18 +-
 drivers/gpu/drm/xe/xe_tile.c                  |  24 +-
 drivers/gpu/drm/xe/xe_tile.h                  |   6 +-
 drivers/gpu/drm/xe/xe_tile_debugfs.c          |   4 +-
 drivers/gpu/drm/xe/xe_tile_types.h            |   8 +-
 drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c        |   2 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          | 477 ++++++++++++++----
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |  57 ++-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h    |  54 +-
 drivers/gpu/drm/xe/xe_vram.c                  | 285 ++++++++++-
 drivers/gpu/drm/xe/xe_vram.h                  |  15 +-
 drivers/gpu/drm/xe/xe_vram_types.h            | 139 ++++-
 30 files changed, 1645 insertions(+), 237 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c
 create mode 100644 drivers/gpu/drm/xe/tests/xe_vram_kunit.c

-- 
2.34.1

