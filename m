Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B76606A332
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 17:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YhCue/V2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4A5910E764;
	Thu,  3 Dec 2026 17:14:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF14710E538
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 17:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796318072; x=1827854072;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=+HgtqkWKMvs+emNcCWitCCacymcKkWmJ0vLf0upxKVQ=;
 b=YhCue/V2MK7EKcxlcJEnK80dkyB4lxTJlGLL4ZtgLlFIVLF1esdluQ0o
 PVM7ImUsnP2D9A0Oe95ULBw3HT24du9W9FrSpHSPKUtnXTQcgfI/HIrqT
 j6slGtGw1cGhs/JSoJONIgHjh/eCLvOEqtdfwuHcgeiIWB4ajVzqmEnrt
 SJXAXMQ7EhIzm05VCs/KoqsILiHzpgVsTs+U502jC7Z0ihUrKozKA7nJw
 milLvBCQVmNK7mnFUAlVJXqKQUASgCbAHbXsk8sEyGy6ycw4UNef+drej
 WyBAquRfLhVeEIoz3eKQYUjy3IZEB8Ul7vS5GjQX+7DVeyGMBJGiPHL7H g==;
X-CSE-ConnectionGUID: skeyfRTEQ1+4dpsNcdrzIA==
X-CSE-MsgGUID: 3/1IBbgXSneoDy5qfA1Ajw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5192990"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5192990"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:14:30 -0800
X-CSE-ConnectionGUID: sO8xcdvVSySjJv/LZF/5zA==
X-CSE-MsgGUID: K1Y+huHrRdKvRknMJHx2kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13990556"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:14:30 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:14:28 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 09:14:28 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.34)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:14:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GyHOydDvZo1f8rdXl0T+Zqc/0HVWBOG3k5Isa3sORGli9ixJSQHFIf7pURIPP8Wj7tzYeHm6MnaItiAZbJR+R0V/1B32ym7Rb+yZL6elauaoQBB9sMZer8WjlW3gwN+0iU+dJbzHlV3tkigECRpybzowkBr0Qb7zIQMBMMLNNX2wTKHIH3r9pYh1psCWl4Rp1QeWjjGUocwGnnaaNoVDlXZWOZw3nhAi2ouJUewxWRwiSP3RFlqxdNbPqS7W0ZcRFl5iJhKYEFT7N4Z04IdyYku3htNPLgveMv8YShWemV5Byuc8d2KtMxPWJwcJFKXLZzlPyWW6QLCBhMNzf5O1PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+HgtqkWKMvs+emNcCWitCCacymcKkWmJ0vLf0upxKVQ=;
 b=efvlloA36pJBY2JcHr+R36vMGQ8Y4v0KR5T+RJXHppbW3e+jAUPrIpZy+0SRFDWJrXC9AV/efaLHhgKV1vsO+1HXqUu21E/QaAe2Jr8/64pLvf/v8vg5W0RfB1Z2m4SHR5b5kKuY4rWyH859qJehXjUH4ULm0Otq9blUcWv7ew0MeT9hIj42CWhmHJzhgWUfKfhu6byr2QxquiU6O03swv4FoZ+A0n+7LpnDF9+hwG06MOldQDOdmnz5RIZdTgqrJxnRKYdEInaRR1+Nlgk0T6cYQR+CQIAGPM93gfARt0c/Uu8UrKGJVdpCwqqzGQBz0Rn3Tv4ZgLgTX8cUbdS4lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA1PR11MB6243.namprd11.prod.outlook.com (2603:10b6:208:3e7::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:14:25 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:14:25 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v1 0/5] Apply Wa_14028597154 to SR-IOV VF
Date: Thu,  3 Dec 2026 18:13:50 +0100
Message-Id: <20261203171355.335807-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB3PR08CA0030.eurprd08.prod.outlook.com (2603:10a6:8::34)
 To PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA1PR11MB6243:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d0fb196-afa1-4618-a3f6-08df5160e16a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|10067099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: 9Spc7KUMLPU8DNLhPxbBZU+3E4W/k2RnnhUIQwphR3QYXFKvnRhAys1zMYGmxFy8fuDtooCPYPlZddGeGKqBCRrRpyd6NHG8EELZ4qw9el0emOIU6dxn8D8MQ+PUYHkqdBbtLvWWr5X8/RvRM2fmeio4K/dp2me2wt4+2liRYdsLslnxfmzNv/r/WMd3R3kDNcOmifVKMjZUN13T+2kbZ0HCFapukGCqWJUqeRzln1gsjnIUH+Y2rXLm+6T6yWBSs8XZLGEFHFe+KdqzVBSetHkWfrgKtYAWa0f9PmliadlnseFUy+8PzG1BnqNWm4vLlit8iguaCtuF2BiFQAbfMF7RGZE2WxOHYzfYMRvEV9n0AaqdDnBH5Fu/8mJyRsOaE/QxjOHbGuNvsPR4TQrreWSDtx4qvBrTD+7nDiGimJJwlyTlvk0UW3fdTMA5BPPSZHholTcJsYk5trcwmEzBRB3kpCMsbBerf34F2lP4AQKnxmZJKBcuM+5Bt1Hrl4rD+kha8cCe5to/tKrSCZvix20CzBdrc4k+14J46Ba5Fpk0RXJf7+0qQQ1l4OpuQW6xBv0qlCNmcQcDzbkZRe/2CDZPQOJIPv+R1u+2u1X7lIh02kIjs5XaBD/V/j6ErfvLp24M0oEaOciptGiQGqz77uJzDuQ4H7Bck7OTbJcCDVs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RDNnWlFSU3U4TXJ1V00wSGRXWFFGNWxOYmNTd3pIRmdoZXoyakV2YUR1NFZl?=
 =?utf-8?B?b3FGWVBrUnJpQTl4YmVUS1lneGhuYnd2S3BPYnpTMHdJSkZKUFlEMmVsYTlj?=
 =?utf-8?B?aVpDUzVUUGZqOHQ2c0ZFN0xiOU9WQklFN2dlMEFyaXZUeEI0d2t0T2tkdVVB?=
 =?utf-8?B?QllaNk1rODcwVzVRRE5kOWdHK2dET2JqYmk0azlnZ3FWSlgzRTZ3WFQycjBV?=
 =?utf-8?B?LzgxaDVkanFaS25INGE2RUhDS1Fpa3EycFk0K3FCWVZVeFl0OWVCdzBhUWN4?=
 =?utf-8?B?aTNGVG5IVC9lUTBVUktac0pUVFlqRStRdHEwekNMaytTUnM4UDVwNEgxcXdV?=
 =?utf-8?B?bnFjUHFUQi9sd1RMM0VCbkpzL1RaT0xJQjFldVVySjdCRU83SmZDbnBRTi9R?=
 =?utf-8?B?L2h2L1VQV01pRUF1NkNLTnR2SXlrR29qeC9UYmZlT0crN0QwVkhNajFpQW1W?=
 =?utf-8?B?bU1na25rTHlDeG80Tzc2ZVI2MUxkQzc2NGtkWC9tUW5LQ2tiUXdEWFBrMXVE?=
 =?utf-8?B?V25WbS8vUmpZS2sxdWhpU09FYkNHZzc5WmR4amEvYWJSaytRdEFiUG80MUNP?=
 =?utf-8?B?OWo5b3paYTVvVkFmVjI2WkxDQkE3NldtV3RVbXJTN3laUi9USTZuQzhDZzFl?=
 =?utf-8?B?aEhTV0gwMFhJUDNzL3cwUHBsM2hiOUtiMnJFL1AwVjBoYjJueEhTNDVHaC9u?=
 =?utf-8?B?dXJyQTRYbjNtTnQ0bzRsRjg4UE9sRzdzeHVEWFVleStCVStzRU1BSGhJWDN1?=
 =?utf-8?B?WGNvb1IxTGkwaG1xSUpQK0JnRnl3bStYaUJFOHN4S2JRSGRhamt3ZFIvajZQ?=
 =?utf-8?B?Snc1am9JMUlaS3RoR2UyTStFTURIdkJNa0RTekthN1crbGxGNnFJb1NNWk1L?=
 =?utf-8?B?RndNaVNtb2xkMGZiUWFWRmtwT3lSWnF4ZzdRNGpLRUVHTEp3K0d2SDZpWTA4?=
 =?utf-8?B?bFJsdFlFbThwZ1k2QWpUOXFUTk14aTIyK2tRSzk5TDhHb0l5UWU5cTJ1U2xH?=
 =?utf-8?B?SXFHcE1yZjh6a0NzK05CSkM5b1NKN2NmREo0U0drUHhjWTFjU3NwNjdQMEsx?=
 =?utf-8?B?R2JLUStVSXZEZ0R0T0E1UlliUjdSdjVVckxWTHBvVi84dmZaV0tvVFI1WXd1?=
 =?utf-8?B?K3hHNm53V0w0bkR3OXJMMnRsM1Mwd1hvRmdzQk9mUDQ5MHo5a0pTQVp6eHpE?=
 =?utf-8?B?d3Jyb3hMdDVhVXlhT3AxTStHekUrK0VvR0Y5emw5bWpoMHdUejViVGJTNGg4?=
 =?utf-8?B?MWJ3UFpoVGQ3NFU1cnJzUmdMa1E1NEpjQnRma3MzbjN6QndHNUQ3QWxtemZ6?=
 =?utf-8?B?NC9VSnpMVVJyYW9mZVUrV0JqQmtRY2YrK3JUZW4yNERmZ05EQVl1djJOSldE?=
 =?utf-8?B?aUxSdnkvUmMyOWt5MGo5UWFGOUVQcmFmYWsxcHdLcVU1VEhnODM5TU1jV3NT?=
 =?utf-8?B?TTNNQnFxYTl0dHpWOWJNQVpZb3ZwQWJwVWFaOGJsL3Nzd0pZNkltLzhjSzFP?=
 =?utf-8?B?Mk9MN3pydURCUzBMNFNMbERYM0thR1NxMVBYcjJ1V2dQRmFkeUJjSVpmZ3E0?=
 =?utf-8?B?UllERDllVjBqZjlNUEZpOHpHWjVQRW9kSGxGYyt5NFZEcW9FcVZUYmlZQkND?=
 =?utf-8?B?NXBFRHpxTmxiM1R3QURUVVVWYWoxVWZmZHVQVUtKYWFjS2FaS0daRTJpc3Y2?=
 =?utf-8?B?SnI0Rkk1eWxHOWZVMHVrVEhlMFV1T2F1UTNlRWYvY0tyR2RESUd1RGZ1Qlhx?=
 =?utf-8?B?WHNYV0QwQnVYSWgySUl6d2E4dXVPamszTmpabEpxRTdDUllCYjI4bDVaTmhM?=
 =?utf-8?B?QWpxeXV6WUxMclMxT29LSjQ5eHdtQWlNaVZGTGxtQTUxSGNUNGl6TExKZ3lo?=
 =?utf-8?B?eGNlejZ1YWQwL1JnMS8rSTlyZ3JiMDFiTFJSRCtTVlFySGh4L3A2RktHWENs?=
 =?utf-8?B?MUF1V1hKNjYvK2IyWHh5T25NQkljRzNXbmhvc0lFWVhUNDc0Mk5sWGkyQlpZ?=
 =?utf-8?B?L3plY3VtRFg5QWk0UjFCWkZvOXhEd1ZUamlsWTlZRldVdkZxWmwzWkJ4SmJp?=
 =?utf-8?B?ZEFpSlphWHpCWEcyTHlQOHZjVWc5RVdnbDhHak5BZWFuMGhTWFRmT1JhUTh3?=
 =?utf-8?B?UmJ5ZmVYQnNPcGJuMk1adUduNTdidEtCVzdKUURBMFVnUTZFbisvV2loclNI?=
 =?utf-8?B?T2traVZTaEtCSDBFVkNxS25hbzFzaG5RbmNLZnV5ZzByUVlFRlVsQmU5QkxS?=
 =?utf-8?B?b3dnbEhURGp2YUFWbDRwaldFajJCSDdXYXdFS0FIVHR4MHR1V1VUWko1SWV5?=
 =?utf-8?B?MzgwY2ZNSFRNdGtpRUdOMnpJUS9rVm80cFM2Z2UwN3dmUEdLRXNmakxZMTEy?=
 =?utf-8?Q?wWOhZOer2h2nu/RM=3D?=
X-Exchange-RoutingPolicyChecked: aehSeEg0LQOPIgp7pZGgCk9bEK9jDZe0L+dj9p/cy+8nEWhZ82PdSEO4EOD9W4T6uVnafxZOGIbwiXxtpGPWjI8aISOczvVYCbdvmCmLhPPHoulO6ydYNRpZzkIqAwoPJvjQ7IwOeNwhkOxwduWTLZ+MU8Ct2XN/lscQ5FgIIPXOrq4kJ+CCeHJS7jIWXAbswxf9NLBwEEdRLLTCDsQ9fsbSJjPoTqYpEFBcYKVgikQaIJHlOBOYeiAGR89DmLTzFB/dmcxFcbHGJSIpGEg/THGi6YMcRojXq/L7j5Px6kd9BGNzR3+hWNEJp37U7VfyhIJa1DkD7AH4iqWhB8LIPg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d0fb196-afa1-4618-a3f6-08df5160e16a
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:14:25.1937 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SB0BapNdCBBqCibF1JmAg1Yvhid2T9W5XK/H7DyWbhpnjI+aHaPU85tCWbZ9/2WoBgM1wGA7V15/2861AR0MseDqcGElxkdIsnLud61gq0I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6243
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Wa_14028597154 requires the low-4MB GGTT PTE matching each 4MB chunk of
GGTT (addr >> 10), plus the following page, to be backed by a dummy page
of the function owning that chunk. The WA is currently applied only on
native, this series extends it to SR-IOV PF and VF.

Patch 1 makes the probe fail if multi-queue is disabled via configfs on
an SR-IOV PF. The GuC is shared with the VFs and the PF has to prepare
the VF resources needed by multi-queue, so multi-queue can only be
disabled after SR-IOV is disabled (sriov/max_vfs=0).

Patches 2-3 make the shareable GGTT allocations align the GGTT address
instead of the drm_mm offset, which differ by ggtt->start (the WOPCM
size), and add a KUnit test for it. This is needed to provision VF GGTT
ranges with an alignment that ggtt->start does not satisfy.

Patch 4 is the PF side. When the WA is active, VF GGTT ranges are
provisioned 4MB aligned, in whole 4MB chunks and of at least 8MB. The
matching low-4MB PTEs are assigned to the VF together with its range
and returned to the PF dummy page on release. The 4MB chunk below a VF
range is kept free of PF allocations.

Patch 5 is the VF side. The VF maps its own dummy page into the low-4MB
PTEs matching its GGTT range at probe, on resume and after migration,
verifies that the PTEs were written and fails the probe if they were not
or if the provisioned range can't be used with the WA.

Piotr Piórkowski (3):
  drm/xe: Don't allow disabling multi-queue on PF
  drm/xe/ggtt: Align shareable GGTT nodes by GGTT address
  drm/xe/tests: Test shareable GGTT alignment by GGTT address

Varun Gupta (2):
  drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV PF
  drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV VF

 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c   |  24 ++
 drivers/gpu/drm/xe/xe_configfs.c           |   6 +
 drivers/gpu/drm/xe/xe_ggtt.c               | 368 ++++++++++++++++++---
 drivers/gpu/drm/xe/xe_ggtt.h               |   3 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c |  19 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c        |  12 +-
 drivers/gpu/drm/xe/xe_pci.c                |   6 +
 7 files changed, 392 insertions(+), 46 deletions(-)

-- 
2.34.1

