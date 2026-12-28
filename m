Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25811606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J37RjwTk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 032EA10E545;
	Mon, 28 Dec 2026 13:14:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A270F10E545
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 13:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798463670; x=1829999670;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=jC4ZWtAWvZ2s7I2T7/0rxLRNQu2Mnig426gs3HnwAhg=;
 b=J37RjwTkSAthcTZN2XljvuxDKCBZjejY0GswiF3NyoDAkQ15MF8XMlP2
 GxNv+Oey0cHywILxG7mTYH0EZ+wJWRMY5J66scd2/9eVkZzvc1BpygpmM
 Nz/4XrsMiNFAmDKe9Yzn+TdtbzVQAFD1Tw60fG9u//tobKJUW15Xmk7Jw
 ArMA4uQsV1RIEGiBdoPP0NUQf7cjyUBgK6NgCZdL/RXviY6J1YNnLaKxD
 smktTOwo3ABeehcVccV3w3Ws6Gc4pVda6g6f3IdbkJmGcBGo5A24ZXUBu
 4uDocMY35vhI7GLm6gMDSh7L630bZ88ONiKRhA6qnXEOXnuYt1+p4Y/Xj w==;
X-CSE-ConnectionGUID: un7gLJEnQU6EYdbLSUdgZA==
X-CSE-MsgGUID: tiiLizhqRzGQbp7SMLz+4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7337059"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7337059"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:29 -0800
X-CSE-ConnectionGUID: HcIOD6+6Q3+fh5REYGzunA==
X-CSE-MsgGUID: +02TF7AbRDqTyILi06lgiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20005175"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:29 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:28 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 05:14:28 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.47) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X3ZnxeCH224g8XaPdLJwWk+34Gzqfk4gE8BEOseqQxa4qKKmgFoIsZGDdqtfgaK+nJj0/5EVFMz63oNcsRtjEghHsIdPdM/h3uxGxAc0HqaE6tSAsQn67m3nGdZoZM940tqBO+wWxBtJHafKS4G5koH90epZSlZ5ioEwsKJDCSg1OQgn/RIpcfUXewgelgptpGA1F4YOKy86WnP4gvRD1tUY7v2TkvE1mGCBvV+UGYbB6cEuSjN1EAayZfeTudItY+1yZxu6qwsEst1CJT6IJ4M/c59CNXrBIXq/HN0eG+dAYltxkGN+nYtjLBlp0rOEZ5w/7Fn8cmrDnvNUmhZfHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jC4ZWtAWvZ2s7I2T7/0rxLRNQu2Mnig426gs3HnwAhg=;
 b=QECxpfssrX6iiohkU7SM0jUtUlqPCJuU7pEmTg0kzEu4/3+Eiah6JiKqcGHTt2LHA3U656jeIOCvHA23Iy9bH+kLEEns5XMlAtytbvPE6ErrevQaJggGsgk8yjrnlBBLaY+AIBiGkeV1i10a7KV68t2YtxLIWyv0Y60vVe9luo3IF+f7pjxhALpe2O7KSDU0VG8owomnmMMS4DYDAvtBHn1LODybZjtMDXwf6DH8Ss/If0IpNxJR+gdAjc65GIJT/tkE7RDjTpqjlGKwUvo7r7A9Qi5V2xdS5MV8je4pxAps9nVBQ8RNiQkwbJ6qsjyk7zJcD2yIk9Cjo9Su2aNi3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:14:25 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:14:25 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v7 0/8] Introduce purpose-specific VRAM pools
Date: Mon, 28 Dec 2026 14:14:10 +0100
Message-Id: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0162.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c7::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a034627-d63b-4eb3-2dcf-08df64e47ea0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|5023799004|11063799006|56012099006|261009223027099003|6133799003|18002099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: IW0kB3Da3fXpBMJt67v12NDXkXeCWYIrK4Licg7pKOQVnXCe5MFVjtm657Uhfa3zSwRMNYwtSS6X13MVqhhU0gWeJ00Dtq1rZsw69OR/w3dy05F+xdJi5b3vK8mICxRsiThAvi+nSOJ6g8z9AdBMmUlFd/9pHnliBR0Y8TbFHgUfIaoGv/UQ32N7QQzasZeAqz6Cbi+o27t9WBNLi5h5C6f0XC5YT5YjOM8O6wnOibjDs5wJlbkzZqWr+c0SQ5SJYAvJKZolvnUx4NfSNzwZIVQ3r3hxVbylsRgvSRrCRQw4DLjm6ZOeFcjcvFXgK2IovLxSvcRqZg1/NuJJa2rH061hIGbg4CQJdJMKdRXjad2zp7agRoVBw3S0CO+FEK9ijJ0Kq3bkewHrp79tmDtyBc9aP9s04k0b0B6CnpHLg7YetTMaYd4DF0rCQoL4kzxqFFPoDyqycwMw1FtPuQ+DBFbTATG8kQNx9D4PjzQd0FzxI0fH7eEuMO4iRFpK75EOnLw6c2IlFtNCsrlGddFch7OoZ+nip3NEqceLq1znnYJQNw9XC+n2NbTMgZ9Hd+HO7ffyb6MGmzNSoiYtrZqG/mMrfW1+cMvGhP7Ejsi7PwLBJsTgAVgd2d1jqT0PY4sQqRs4JHJHXR6xc8ko8fpzCGh+B2S3/+5DiTDfvF8IZgo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHpORzE1d0N2L3BHSmNwMndJd2FYR1I3eHRwdTdLT29wOEc2dlFKQUFyT3g5?=
 =?utf-8?B?K1ZKNEpVaVhMbTlTZytrSW1Cako2ZENDendtczlZOHljUTMxR1FqV0o4dEx6?=
 =?utf-8?B?QzVvVUx1QnFrUWdPZVkzRW5NYmxUMExzUTNTOWgvVmtXdXhnd0gxUlRMMklz?=
 =?utf-8?B?K0JaMmlaUVJHNWk0S2RjYU16SEtqTE5sV0xPby9HTzVWbk9WRVFrb3JQOXF4?=
 =?utf-8?B?RFR1akhocU1XSXlpTUp4enZTSFBCdjNMU1BWWXJwcko3ZW05V29UeDdrT25z?=
 =?utf-8?B?bnV3ZWgxUFdEbFRXMjk4dGpDTTdDeGdaTmY0WGJjQldvQ2JrWWh5bTd3NTJF?=
 =?utf-8?B?cTZyVXpCN2FVWlB3TjhkaWx2MHVDeDBsZ05GZ1NqWkpiZkhZMmgzZEpWQlI5?=
 =?utf-8?B?TVZhdWxuOXRzZ2hEY1pFOGtiVCtZQ2F4cWNJbGpJMXhUU0wyTjVBdkZTQmY2?=
 =?utf-8?B?c3l3MlhzY2szNTFacGhQa3cwS2tEYWNPL1EyekNSZHAvUCtBYjIyK0YwbUd1?=
 =?utf-8?B?S2tFMzBhNnk0QmtpcUJ3dytFb2ZjcUhROEZHQkx6VGo0cFB3QjFkdVVZSHpL?=
 =?utf-8?B?UHl3OVFIeXhtUzB1QkpSSkY4dmJ6d0FVOTJkT3FpVi94TEkrVGN3TXoyaWVS?=
 =?utf-8?B?a3ZKNWlLOFl3YXNWSmQrVjFmRVA4TTQzK1dzeHA0L0d4ZHVXOW1XUzBxNEV0?=
 =?utf-8?B?VXE0VElVTVZjWUVEdFBQMFRSMGtwa1lDTnFKNm1yd1BTSWVUUGdHTGxTMW5x?=
 =?utf-8?B?a0FSZW16LzdCMXYrK1JLMEF4bU1vbTJBYWc5Y3VFYVdhR1dtZGJ6QkdMaVk5?=
 =?utf-8?B?MkJ3WExWMlJJbkYxNU52dS96SXB4TmI1eVdtYUVQM25tZVdQWEhTZUZlR0RQ?=
 =?utf-8?B?cFl6Njh5S3Vhb1puNkVKbmYxM0hRN2xpVXhmUXE3NjBsNXFRY0lTUW9hVERQ?=
 =?utf-8?B?WFQxOGhwVmMxOGd3OEJxVHlnUXlNSi9ZRlVvS1kvdTZtSjlISENUd3dlbG1O?=
 =?utf-8?B?ZXRYL2xzYzZDdlBFVGZyNDZDc0xxeFRyeitzUjVMWHZzZ05PRGhlUnUwTEtl?=
 =?utf-8?B?eFFuNnBQWFZaMmdNRUQxOHJHVnhoY1o4bnpUMStuc0tLdlJwcjlpRCtQRGtv?=
 =?utf-8?B?UnRYd0JSQlNLUjk4ZlhqS0didTgwbFQzdzRCTjRKN1dZQXk4OEhFV0Fya2hO?=
 =?utf-8?B?THAzY2IrQy9DMHg3T0lyeFVEWnBjYzhSNXZkR0xLUmt0b1ZJZXBRQWI2REwx?=
 =?utf-8?B?bFdVVkZ4bTQvck5MUlV3cDJHbFBoeC8rWWNJSFo0WjZROHE4TUJKSmwxRndO?=
 =?utf-8?B?MjJLQzVMQmRYN3JqaUVTZ2ZKTkMyNFU5bVZzdWRrbnpSYnpkTUkzd3BVNHA4?=
 =?utf-8?B?OXpuUmZpdVo0K2JjNUp5bWg1ZUJBZkJ2cjh6VEVaNU5mb0RFT1ZLNVFuVEFQ?=
 =?utf-8?B?cU5mYkl6ODJ3TkdqNWRPSVN4MGNEY0JFOXVoZi9EMTEvRkJpTEMxRnlmRGZD?=
 =?utf-8?B?SWhIaHFKdy9keU93OVRxWEw3eVJZRGZjVGo1MGQrVlRBcDRrU0RFK0VUNE1T?=
 =?utf-8?B?bURTcko0R00ybWRZbUw1SzVOUWlaY0RWOUJQQ0NlcTFvMmpPRDV6bHk0L3Y2?=
 =?utf-8?B?SWIvWDRIVTMyei8zQ2RZV0ZJbzJXRlJTNUZWQ2JCWjRiOEZacEFyanJhanF1?=
 =?utf-8?B?aHdHbCswZEwvTGJ1NDZ1ZVlUZHBsVHE2em0vRzRDRE9aVEtuYUtzV1ZlSElC?=
 =?utf-8?B?RExGeWNkV012NWxCaE55KzB4RjhVWGNuSW9ha215Q1V1b2dPRE9aaXZVeUV1?=
 =?utf-8?B?aVJvVmM2MXhQWTBldHB4MjFwZC95cDdKd2xwU01adHpnMVRvUGxoMi8yYlIr?=
 =?utf-8?B?aWpwZTNkSkNXZHpBYUdoZDI5Z3JvZWtWemF3WFpKWXVNYW1QZDlqTi9Ib200?=
 =?utf-8?B?Vng1QkJEcjVhNzc4Sk5vS2dvcFE5eUY3ZWFjem5kNS9aZFRWWU9NeXRQQ0Mz?=
 =?utf-8?B?cVpDQzlOM1FmSDFmcVo4RHFwZGFHa0N0c016ekpncUo3ZCt3SzNBRnFSMUlm?=
 =?utf-8?B?cDRwU1BzbjJWU1VTejFweGEyR3dTUTFBRnZDek54Q2ZpaGo5MVAvcDE4THRZ?=
 =?utf-8?B?VGc4aXJIaGxJSDdsTUFoVi9sWi9jdW52MlVlQ3FaTTJhVmNUOUgrcGVJbnc1?=
 =?utf-8?B?WlU0b0VncFBNWnV3dnR3OEdMR2NRd3UzYWsxKzVVcDhTb1VvYndIMUpCRTJG?=
 =?utf-8?B?REhyRi9XRjZrSFhrV202Nk14cTRMMW1SMHIwU3FpM2NlZkpiUDh2OHdMc3FC?=
 =?utf-8?B?Vy9KdDNkSWhNVHUwUXFoaHhheEc2VFBnWmZIcWg0TVRQcDBHUkxhQytoNWJn?=
 =?utf-8?Q?TmPzxM4t7pJSQhjU=3D?=
X-Exchange-RoutingPolicyChecked: pFm5GBby5RCMccNwWetMbqCbteok11MmhbtsGoe+77KGB9LlWG3IzkdCIDmtuHg4ami7wn5DtMo/DlSmF3VOvWy4mmFI1AO3LkpgMGNQuYm/yreOONnHjdDifXoA+NpOq68usCcslJIWf3ovSiz0wzJ/y7gXREDyrP0yqlSlLEe8f2cxUymbwnwiyIa4HEbNq+UZ5txJmRy4OLJ7henPScvJbduzYbnI4XeOK98g2n8LhuSGOwWUp2kvfwwLECdaOCXKyRHMqsb/ehZvakgZTtWd/cyqAqCnrr+zo/TAeR6aoX+Go9eAl3R1PziHvvJmlcGhdT/5FjU5EzdRSv4Xlg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a034627-d63b-4eb3-2dcf-08df64e47ea0
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:14:25.2052 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4QEb2/Y/2IeFs91exsKlNo8RXkhGFsOynAAnJ87snpUadYByuJrS18QF2QSR4M7HPiDf/NPWGBxJUxpJBU3+1S2Gp4/1VUMoj/xq5+wWfRQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
DRM_XE_DEVICE_QUERY_MEM_REGIONS, the PF free LMEM accounting and the
VGPU profile size check use the general pool.

xe_vram_pool_create() can carve a kernel pool out of a tile region
before its manager is initialized. Buddy offsets are zone relative, so
the new zone is carved out of the top of the region, and the general
pool keeps starting at 0 and can use 1G pages. On small BAR the BAR maps
VRAM from offset 0, so the new zone is carved out of the bottom instead.
It has to fit in the CPU visible range and leave some of it to the
general pool. Only the general pool can cross the end of the CPU visible
range.

Nothing calls xe_vram_pool_create() yet. A follow-up series will use it
to reserve kernel-only VRAM. Without that, every tile still has a single
zone spanning its usable range, so no functional change is expected.

The series also makes xe_ttm_vram_mgr_intersects() and
xe_ttm_vram_mgr_compatible() treat lpfn == 0 as unbounded, as TTM
defines it. It adds KUnit coverage for zone setup, zone lookup,
intersects/compatible, per-pool accounting, pool creation and pool
placement.

v6 -> v7
 - rename enum xe_vram_pool_purpose to xe_vram_pool_type, and the pool
   purpose to pool type (Matthew Auld)
 - update the VRAM zones documentation: a new zone is carved out of the top
   of the region, the bottom is only used on small BAR (Sashiko)
 - select the zone and check its alignment before the VRAM usage check,
   so a placement that can never succeed doesn't trigger eviction (Sashiko)
 - carve the kernel zone out of the top of the region, unless on small BAR,
   so the general pool keeps starting at 0 and can use 1G pages (Sashiko)
 - document that a zone with an offset not aligned to 1G can't use 1G pages,
   which is the case for the general pool on small BAR (Sashiko)
 - don't trigger eviction when a placement can't fit in a single zone or
   needs a larger alignment than the zone offset provides, return -E2BIG
   instead of -ENOSPC (Sashiko)
 - test carving a zone out of the top of a region, and expect the kernel
   pool at the top unless on small BAR (Sashiko)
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
 drivers/gpu/drm/xe/tests/xe_vram_kunit.c      | 204 +++++++
 drivers/gpu/drm/xe/xe_assert.h                |   3 +-
 drivers/gpu/drm/xe/xe_bo.c                    | 113 +++-
 drivers/gpu/drm/xe/xe_bo.h                    |   2 +-
 drivers/gpu/drm/xe/xe_debugfs.c               |   3 +-
 drivers/gpu/drm/xe/xe_device.c                |   2 +-
 drivers/gpu/drm/xe/xe_device_types.h          |   2 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |   7 +-
 drivers/gpu/drm/xe/xe_migrate.c               |   2 +-
 drivers/gpu/drm/xe/xe_pagefault.c             |   3 +-
 drivers/gpu/drm/xe/xe_query.c                 |  30 +-
 drivers/gpu/drm/xe/xe_res_cursor.h            |  44 +-
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    |   2 +-
 drivers/gpu/drm/xe/xe_svm.c                   |  18 +-
 drivers/gpu/drm/xe/xe_tile.c                  |  24 +-
 drivers/gpu/drm/xe/xe_tile.h                  |   6 +-
 drivers/gpu/drm/xe/xe_tile_debugfs.c          |   4 +-
 drivers/gpu/drm/xe/xe_tile_types.h            |   8 +-
 drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c        |   2 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          | 496 ++++++++++++++----
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |  57 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h    |  54 +-
 drivers/gpu/drm/xe/xe_vram.c                  | 285 +++++++++-
 drivers/gpu/drm/xe/xe_vram.h                  |  15 +-
 drivers/gpu/drm/xe/xe_vram_types.h            | 142 ++++-
 31 files changed, 1658 insertions(+), 248 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c
 create mode 100644 drivers/gpu/drm/xe/tests/xe_vram_kunit.c

-- 
2.34.1

