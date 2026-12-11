Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F00606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CsTASdoU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 893DE10E98C;
	Fri, 11 Dec 2026 12:58:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F185E10E977
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 12:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796993906; x=1828529906;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=FHEpCm2oM/U8hfiiiE+GLsW9CPVd5yxUEaG16+X6YNA=;
 b=CsTASdoU93FtjW9plMIanfHB/aUmes0sXmAsqj0wWNhVL+SqxirmIjiG
 UKJkYH0aV7madoiIsK2w07OhdQKHNyIOonr9z5yqZJFuhH2pfnm+IinGa
 K9lgt2x9jnwSXD9Kti8UBrfhXKIH7W4VlSYbEeJyYhPzow1A8CIHMLfog
 HSWkyMlieFBTRu4kfqGdF2OZ/KXuTqdPjjWxPXnGS+aPmIiwv7281ap/a
 DivKI7AuRIgokl2GT/vdduVJan1tvjhIIZwZJD5VuozU+4cPsiWQEN6a0
 10uDJOAQ64+8oMIUPD/oPoIkJJfq/rk8OjHa5I70hCWseU6vj9IWwRGpI w==;
X-CSE-ConnectionGUID: VmM90x09TNyotwHqT6z7mQ==
X-CSE-MsgGUID: nSIMYeznTYSP9FczKfK0pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5919555"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5919555"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:22 -0800
X-CSE-ConnectionGUID: X8mmplQgT+KPoDN2Z01xhg==
X-CSE-MsgGUID: MCfw4gAeSVauRvriwCzS2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16409427"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:22 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:21 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:58:21 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.22) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NdmQsd1pYmzLGjxToa8XS4YCua1YZtMG4g6LNpoc50/Eu3+kHilM5UOm/4vfsRs42Eaxf4EO8fLozDVdHJEQsu+yBnMO0yz8m5e5fIjY7bRbZY+/L8EM7IIiBMc4LS+yEKWIUTx30/ZMp9INOsWhcdLNxmUqFrtdVnXOK9SAPI2k5lAAA+/OM7ltvSTBXeAWO9SIcX2ZGXpOvkVReirMWMXcAI1xjIlUJhTMyCndNOTyZO/VlBuXMXqS6y/AWhCGXUkbz9O42YzFKQmcitnexhnlVAsNr0SsE4wkDW1agUX7dtK/zRqwMjQKRH0oIWCCM3eshB/UbM2GKKUXzK6ljQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FHEpCm2oM/U8hfiiiE+GLsW9CPVd5yxUEaG16+X6YNA=;
 b=XQ2IJjlqKFKTE84gPfyUMVNePQlbAMFBwLhoWRBLgGx52bbP/zmcND7Ivvk36iFHbGXoEy28bXcwryZcl9vUCofKpm2/73qYZ5q6GNL/iti7TeaxxYdtmYJk6QDu+LkiL9HfuAW1vRbjJwTCBntBpevlNSdDEOTk+WRFeuIlUMv11ZW1NFJdHy/36ArP+GYnOfmJ1CPDvtWaQ7eh2+JEesakTZizVzJGqXCQfbW4Fb/eoftcVSDI4yUgQtavnkF0un+co7SaNz33MDLlJR+S+LX2MP4l+0iMkeuVmtKtrMedjjcEeloKIfRFN8g+xagc3/CQNaXNLUc4nQ1sfBurUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:58:16 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:58:16 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v2 2/4] drm/xe/kunit: Extend GuC doorbells manager split-pool
 coverage
Date: Fri, 11 Dec 2026 13:57:46 +0100
Message-Id: <20261211125748.1342035-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
References: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0304.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b7::6) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 031070da-6053-4711-81f0-08df57866be2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261021123027099003|56012099006|261026121527099003|261022113327099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 62en7vTtBGWFX6E/ZTlvx+mdVj05ZmD3bhCjW8/jHnOOcr9YrQsHdBDhlnantKkVoIIMkH4RXnl40/UZf8zOQoHKCNMlesl0MXrvGAnF3gQn1+mm8oIRLprGUOcLyvtkSUAlVcAEQ78jStErF4AoU7mzQ36exNhxCyOFxLdx6WBdITwc7XAtlSbhl7r3j/tEW0wttoKSrivLVzEXmU2gEpvNT6GJUVT2c2LHp3keDOiHyu260GOIZbB7eii5/o0a4tVD2yhr+jg4mRC7psKvK2MAhL29guNArgLhjmdr0Vsc0ynrW9581Jq+gJeiSJMgh18WUnZ7fR5Oe9UngcU9hGv/1X5mpklaSWd2E2qYF5HBAZ8vIkhkYpMmoR5YEFp04ATgay5IJt5vvtCNbVA5FH206YQbPDKbsiWYNuu3sRpdF+0WSH3JgyTrz/1QotV1TBEwoFFQZj8WtBmDGbQvxAM3ZTy8JyGnBEf4lBQ/amDEDYWTKGjkbdQLRPU66GvamxFYMkyBKs1mgBWJXylsbhnuFf2uWaa2lYwlB12mdKCe2iTy+M9CDDVGSPNMvkbfVyzfFy4GePz5iOF2VZsgqvO1X79UKTvqivbCxUHE9HjmJkkeb5CujdESFHfu0x3oxd6NbNCqvuiAaGVmuIVyGiLS5rc0TSmr97GtK/opJ0M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(56012099006)(261026121527099003)(261022113327099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVZRZmd0YTF0STJ0Y2JiSTR4aGRLOGJtWHg4NDFkWGZYUXd6SzR3QkxaQ0xO?=
 =?utf-8?B?dUdEYk9yMytxQ1JCK1dVK2hoWVV6RGlBWm5xeG5RMXM1Z0xwSG1EbTlCVkRL?=
 =?utf-8?B?OGYyL0dQSjE5SkR4b1krUmJMT0VmOFZ6MGxaTkJPb2pKWHhtc2dLakQvdkNY?=
 =?utf-8?B?T09jZ2F3OEFyTFljM0ZrV3B3elJCRVhWRHRDZlhwakt5YUk5SU5qWldKUUVv?=
 =?utf-8?B?WUMyS3NwT05OT2hXbXByUWFSMlhBYUFBbU5KSldPQnRUQldLYU4rWVNiZzVJ?=
 =?utf-8?B?OEQvZVVFNnpWOXJEaFY2VzI3UWZvaEQ5dDVCaGMvNG9WRTFNdElFT3lUaUhM?=
 =?utf-8?B?bzdPZStMQjdoejhod1RRWDcrenZXM2VVVUYzNDl0YnI1dlJ3Q0MxYktoS1Ba?=
 =?utf-8?B?OGRWYUMxMnF1VUllaDNaNE5TR2ZSaDdPbG1RM3Z2Z25XQUI3b0JUN2ZTdk01?=
 =?utf-8?B?QzFNeUVtSnlxeVd6a3lZcEtLS3oycDBySlVYU2x0bUh1NnBHQWxxY3RhWk5I?=
 =?utf-8?B?NUpnOHpSVDhXYTFFVVNQVTF1VEE4WlpSM0hYZW15KzNsZUM1NzdhaGptYllh?=
 =?utf-8?B?Z2E5c0Jpdm9lWDB3N2RPNVBXVHozYThnU1BNMDNJdVFKUmZ4R0Zlc2tyTDhX?=
 =?utf-8?B?VUhaaXA3MUhaQXNaMG94TEtRVlE0NENOc0o1SXRXaG90anVDNnN6NnVhMGht?=
 =?utf-8?B?b0NEWVZubzVOSTE2aHpnYXNWdGJ1U0hYZnoxZnd2alJ3TXk5NkRxMzN0c09u?=
 =?utf-8?B?bnhMVkEvNFNKWlRpdzVnSE5wekZpd1JLc1dlQWRXZnBHWWxDYlVJZU9YUzNw?=
 =?utf-8?B?SURjbGlobzJNTHFsV0JDU3Y0UXdrY1dlelVPdjBCUEpodlZqcmY3UVJzdTZH?=
 =?utf-8?B?NjBJWFNpalhiemhHcVllQTJZSHNGNVV3TEYwTFJSK3l6ME9uZGljbUZGUE9C?=
 =?utf-8?B?MkdEc3FJN0puM2UyblZ5amZlRUhKWW5NTjF0RDl1QTVlUFY4NjJTSHhQM2s5?=
 =?utf-8?B?cXNzL2s0dWI1c3orYTM4elVzdXN6Q2ZLVThtZ2VIN3hhV0VPN2o5blJlTUJG?=
 =?utf-8?B?VFg1Qyt1V3NNK05SUko2WmhKa29qQTNiOTk1RnBKYzNPU3NUOFJNckxKWnlP?=
 =?utf-8?B?RE9obDZTcE5FYmxpTTRWRmkyR2hTOVRpLzVTcWltcEpEQ2NaVm95TUZ0VVZJ?=
 =?utf-8?B?VytSbCsrUXRCR0NJUjBITTE2YTU1WkpHaFpDRDQrcENXK0YyeXFHRGRVOVFW?=
 =?utf-8?B?NDl0QXh2R3F5SExPWkw5YU05VE0yQXZIdXNiT0p4d2xOb0EwYyt0eTczeXZ0?=
 =?utf-8?B?ZkpuWU1Gb0lQdnpsV1QwQmprL08waVhyTzJsY3llZmJhWUo1UnczRFNBUTQx?=
 =?utf-8?B?Y3p6dm1GbE4vUVIvdkFkcnhCb1dBTHJldnA5UlNCZXdyWEFTNXlCQy9WcE44?=
 =?utf-8?B?M1krQjExOUFmWWwyR3YrSG1aNnRlNWwvYkQwK1FYdlFHbmFMSjYrNGNsa2M2?=
 =?utf-8?B?VXppb1JTMFQ1eDZXdGJicFZyTEloQkFwWEwwdE5nR3l3VVBKcUJFNUUyamJr?=
 =?utf-8?B?bzlKK1d3UzNVYmVHUmNZUFBiRWpGdkJlSnlNSzJUYVZXeWZRRkVEanY4ckZR?=
 =?utf-8?B?blUzV25VeEpoUC9Cc3pvVnppajl0MG1icy9kVWczS1p6ZzViQnRZOVo4Q0ZJ?=
 =?utf-8?B?V1F5aWMrY24yUzM5NkVPSVVnQVp5RjEvc1gyd1A4VzFKS2ZLRFVFVFZ4eTNJ?=
 =?utf-8?B?WkxoeEViSW5WNlJkNXdZajAyOEx4eXhsTFplbkk3bDU1RnpoMWdXQlpZY3cr?=
 =?utf-8?B?ZVVFNGc3OFY0NUI1dStQcmxlNjZiUmRhelY1bXhqRnhmNlFrUmg4c1VQbkxp?=
 =?utf-8?B?Q0xsOVJRRXZjTkZtMmVhRUlyU1dwaTlIcktXZzdwZmI3eDVVaGkrWVBvMkx3?=
 =?utf-8?B?bkhaUnU4OW5UcFRueEN2SzZybDNSUDB3Z1o2UEd5S1A1MWZ3ZCtTWXZtL1Rq?=
 =?utf-8?B?RnpBdVcwYkgzUERydVFZbXp0NElzOHZpMFBRTGl2Y0NvMDJ1OCtyTmFWME1N?=
 =?utf-8?B?UWNQVWZKRW93UGpNbFVFUDdmNkxsRzlOd1J2N2lBak5qcUVqYnhwQ2h3aGwr?=
 =?utf-8?B?eFEyYTBZdjVKWDl1bUs0bllnTHJKY1VWcm9FUy9VU0Y0VDlKL2R2SEp0cVBm?=
 =?utf-8?B?UTJzY1pPNmpzc0FoSC8wK1ErREJNNXlPVjlVcWFZa2dTU3YzekEyS3JkcHZw?=
 =?utf-8?B?b2xabXp2cVMxZmRqd2IyKy90dGc1dHpYVGpHclZzeFQ0QWhoSDQ4Q3h4K3d5?=
 =?utf-8?B?UlpmMDdQcW9FZCtqV0R0VTMwZ2FLdkFqWWdLdzYwWS9XcGxCczdlSWljbjdS?=
 =?utf-8?Q?ikf19iUSPxnb72x4=3D?=
X-Exchange-RoutingPolicyChecked: crceMDLKCYdW8bYOe7aczkU4YBkN/WpUBMSIC9rktIYDDPuxXwfNK6eKMtKooftJ5zV6cLVEdN0HgV88/Sden5PWcQu9rjlw9ZCfOPbbOkO44n6UV0LyGAQ74BfcMo4tt8ldP7UwLKQn9drtfNG29WI9VtZpIR46X0eYKoXgLRKYDS1zXp/ozFQCEKFJyrVvphVWm0DCSWMlo2d2R3+488OuwiqpxQacaf2CAdxfwzx+c5KRLiGLZ8hPJIprmT7k8xG0WZm8C9MOS2/jGgdFYRfeT9K8aSeNWJnHZYxd/DQzsgRx8EqB+VIbMF1lTNYrr3QB0RrzYdK+PM0RlKjmxA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 031070da-6053-4711-81f0-08df57866be2
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:58:16.1582 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TIGK4bkB3ydz4z0WplXB3siTFp6ZK5bPLEh66VixACRB9clmZi2dIw0JaGqLOj3KUBh0XTIRtxv6zHskU5L4ZmwOy5lJvglp/sbr+pcsE4w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Expand the GuC doorbells manager KUnit coverage to exercise the new
usable/shareable pool model.

Keep tests that use only the usable pool in the native mode suite and
move tests that need the shareable pool to a separate PF suite, which
is skipped without CONFIG_PCI_IOV.

v2:
 - Rename pool size macros to describe disjoint and overlapping pools (Satya).
 - Rename test_bad_init() to test_init_out_of_range() (Satya).
 - Split tests that need CONFIG_PCI_IOV into a separate PF suite and do
   the IOV check only in its init (Satya).

Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c | 770 ++++++++++++++++--
 1 file changed, 714 insertions(+), 56 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
index 014f2dd6f3cc3..8af7c83711e3c 100644
--- a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
+++ b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
@@ -7,31 +7,125 @@
 
 #include "xe_device.h"
 #include "xe_kunit_helpers.h"
+#include "xe_pci_test.h"
 
-static int guc_dbm_test_init(struct kunit *test)
+/* Small usable and shareable pools that don't overlap. */
+#define DBM_TEST_DISJOINT_POOL_SIZE	8
+/* Usable and shareable pools that overlap only in the middle of the doorbells range. */
+#define DBM_TEST_OVERLAP_POOL_SIZE	((GUC_NUM_DOORBELLS / 4) * 3)
+
+static int guc_dbm_test_init_mode(struct kunit *test, enum xe_sriov_mode mode)
 {
+	struct xe_pci_fake_data *fake;
 	struct xe_guc_db_mgr *dbm;
 
+	fake = kunit_kzalloc(test, sizeof(*fake), GFP_KERNEL);
+	if (!fake)
+		return -ENOMEM;
+
+	*fake = (struct xe_pci_fake_data) {
+		.sriov_mode = mode,
+		.platform = XE_TIGERLAKE, /* some random platform */
+		.subplatform = XE_SUBPLATFORM_NONE,
+	};
+	test->priv = fake;
+
 	xe_kunit_helper_xe_device_test_init(test);
-	dbm = &xe_device_get_gt(test->priv, 0)->uc.guc.dbm;
+	dbm = &xe_root_mmio_gt(test->priv)->uc.guc.dbm;
 
 	mutex_init(dbm_mutex(dbm));
 	test->priv = dbm;
 	return 0;
 }
 
+static int guc_dbm_test_init(struct kunit *test)
+{
+	return guc_dbm_test_init_mode(test, XE_SRIOV_MODE_NONE);
+}
+
+static int guc_dbm_pf_test_init(struct kunit *test)
+{
+	/* The shareable pool can only be used by the PF. */
+	if (!IS_ENABLED(CONFIG_PCI_IOV))
+		kunit_skip(test, "requires CONFIG_PCI_IOV");
+
+	return guc_dbm_test_init_mode(test, XE_SRIOV_MODE_PF);
+}
+
+static unsigned int test_dbm_used_total(struct xe_guc_db_mgr *dbm)
+{
+	lockdep_assert_held(dbm_mutex(dbm));
+
+	return bitmap_weight(dbm->bitmap, dbm_total(dbm));
+}
+
+/* There is no allocator for usable doorbells yet, simulate PF use of them. */
+static int test_dbm_reserve_usable_locked(struct xe_guc_db_mgr *dbm, unsigned int count)
+{
+	int id;
+
+	lockdep_assert_held(dbm_mutex(dbm));
+
+	if (!dbm->usable)
+		return -ENODATA;
+
+	id = bitmap_find_next_zero_area(dbm->bitmap, dbm->usable, 0, count, 0);
+	if (id >= dbm->usable)
+		return -ENOSPC;
+
+	bitmap_set(dbm->bitmap, id, count);
+
+	return id;
+}
+
+static int test_dbm_reserve_usable(struct xe_guc_db_mgr *dbm, unsigned int count)
+{
+	guard(mutex)(dbm_mutex(dbm));
+
+	return test_dbm_reserve_usable_locked(dbm, count);
+}
+
+static int test_dbm_release_usable_locked(struct xe_guc_db_mgr *dbm, unsigned int id,
+					  unsigned int count)
+{
+	return dbm_release_chunk_in_range_locked(dbm, id, count, 0, dbm->usable);
+}
+
+static int test_dbm_release_usable(struct xe_guc_db_mgr *dbm, unsigned int id,
+				   unsigned int count)
+{
+	guard(mutex)(dbm_mutex(dbm));
+
+	return test_dbm_release_usable_locked(dbm, id, count);
+}
+
+static int test_dbm_release_shareable_locked(struct xe_guc_db_mgr *dbm, unsigned int id,
+					     unsigned int count)
+{
+	return dbm_release_chunk_in_range_locked(dbm, id, count,
+						 dbm_shareable_start(dbm), dbm_total(dbm));
+}
+
+static void test_init_out_of_range(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+
+	KUNIT_EXPECT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS + 1, 0), -ERANGE);
+	KUNIT_EXPECT_EQ(test, dbm_init(dbm, 0, GUC_NUM_DOORBELLS + 1), -ERANGE);
+	KUNIT_EXPECT_NULL(test, dbm->bitmap);
+}
+
 static void test_empty(struct kunit *test)
 {
 	struct xe_guc_db_mgr *dbm = test->priv;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, 0), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, 0, 0), 0);
 	KUNIT_ASSERT_EQ(test, dbm_total(dbm), 0);
 
-	mutex_lock(dbm_mutex(dbm));
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	mutex_unlock(dbm_mutex(dbm));
+	scoped_guard(mutex, dbm_mutex(dbm))
+		KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENODATA);
 
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
+	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_reserve_shareable(dbm, 1, 0), -ENODATA);
 }
 
 static void test_default(struct kunit *test)
@@ -39,7 +133,9 @@ static void test_default(struct kunit *test)
 	struct xe_guc_db_mgr *dbm = test->priv;
 
 	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
-	KUNIT_ASSERT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, dbm->usable, GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), 0);
+	KUNIT_EXPECT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
 }
 
 static const unsigned int guc_dbm_params[] = {
@@ -63,21 +159,23 @@ static void test_size(struct kunit *test)
 	unsigned int n;
 	int id;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, *p), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, *p, 0), 0);
 	KUNIT_ASSERT_EQ(test, dbm_total(dbm), *p);
 
-	mutex_lock(dbm_mutex(dbm));
+	guard(mutex)(dbm_mutex(dbm));
+
 	for (n = 0; n < *p; n++) {
-		KUNIT_EXPECT_GE(test, id = xe_guc_db_mgr_reserve_id_locked(dbm), 0);
+		id = test_dbm_reserve_usable_locked(dbm, 1);
+		KUNIT_EXPECT_GE(test, id, 0);
+		if (id < 0)
+			break;
 		KUNIT_EXPECT_LT(test, id, dbm_total(dbm));
 	}
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	mutex_unlock(dbm_mutex(dbm));
+	if (n == *p)
+		KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
 
-	mutex_lock(dbm_mutex(dbm));
-	for (n = 0; n < *p; n++)
-		xe_guc_db_mgr_release_id_locked(dbm, n);
-	mutex_unlock(dbm_mutex(dbm));
+	if (n)
+		KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, n), 0);
 }
 
 static void test_reuse(struct kunit *test)
@@ -85,27 +183,40 @@ static void test_reuse(struct kunit *test)
 	const unsigned int *p = test->param_value;
 	struct xe_guc_db_mgr *dbm = test->priv;
 	unsigned int n;
+	int id;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, *p, 0), 0);
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, *p), 0);
+	guard(mutex)(dbm_mutex(dbm));
 
-	mutex_lock(dbm_mutex(dbm));
-	for (n = 0; n < *p; n++)
-		KUNIT_EXPECT_GE(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	mutex_unlock(dbm_mutex(dbm));
+	for (n = 0; n < *p; n++) {
+		id = test_dbm_reserve_usable_locked(dbm, 1);
+		KUNIT_EXPECT_EQ(test, id, n);
+		if (id < 0)
+			break;
+	}
+	if (n < *p) {
+		if (n)
+			dbm_release_chunk_locked(dbm, 0, n);
+		return;
+	}
+	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
 
-	mutex_lock(dbm_mutex(dbm));
 	for (n = 0; n < *p; n++) {
-		xe_guc_db_mgr_release_id_locked(dbm, n);
-		KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_reserve_id_locked(dbm), n);
+		KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, n, 1), 0);
+		id = test_dbm_reserve_usable_locked(dbm, 1);
+		KUNIT_EXPECT_EQ(test, id, n);
+		if (id < 0) {
+			if (n)
+				dbm_release_chunk_locked(dbm, 0, n);
+			if (n + 1 < *p)
+				dbm_release_chunk_locked(dbm, n + 1, *p - n - 1);
+			return;
+		}
 	}
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	mutex_unlock(dbm_mutex(dbm));
+	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
 
-	mutex_lock(dbm_mutex(dbm));
-	for (n = 0; n < *p; n++)
-		xe_guc_db_mgr_release_id_locked(dbm, n);
-	mutex_unlock(dbm_mutex(dbm));
+	KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, *p), 0);
 }
 
 static void test_range_overlap(struct kunit *test)
@@ -115,34 +226,34 @@ static void test_range_overlap(struct kunit *test)
 	int id1, id2, id3;
 	unsigned int n;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
 	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
 
-	KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
+	KUNIT_ASSERT_GE(test, id1 = test_dbm_reserve_usable(dbm, *p), 0);
 	for (n = 0; n < dbm_total(dbm) - *p; n++) {
-		KUNIT_ASSERT_GE(test, id2 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
+		KUNIT_ASSERT_GE(test, id2 = test_dbm_reserve_usable(dbm, 1), 0);
 		KUNIT_ASSERT_NE(test, id2, id1);
 		KUNIT_ASSERT_NE_MSG(test, id2 < id1, id2 > id1 + *p - 1,
 				    "id1=%d id2=%d", id1, id2);
 	}
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
+	KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
+	KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
 
 	if (*p >= 1) {
-		KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-		KUNIT_ASSERT_GE(test, id2 = xe_guc_db_mgr_reserve_range(dbm, *p - 1, 0), 0);
+		KUNIT_ASSERT_GE(test, id1 = test_dbm_reserve_usable(dbm, 1), 0);
+		KUNIT_ASSERT_GE(test, id2 = test_dbm_reserve_usable(dbm, *p - 1), 0);
 		KUNIT_ASSERT_NE(test, id2, id1);
 		KUNIT_ASSERT_NE_MSG(test, id1 < id2, id1 > id2 + *p - 2,
 				    "id1=%d id2=%d", id1, id2);
 		for (n = 0; n < dbm_total(dbm) - *p; n++) {
-			KUNIT_ASSERT_GE(test, id3 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
+			KUNIT_ASSERT_GE(test, id3 = test_dbm_reserve_usable(dbm, 1), 0);
 			KUNIT_ASSERT_NE(test, id3, id1);
 			KUNIT_ASSERT_NE(test, id3, id2);
 			KUNIT_ASSERT_NE_MSG(test, id3 < id2, id3 > id2 + *p - 2,
 					    "id3=%d id2=%d", id3, id2);
 		}
-		KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-		xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
+		KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
+		KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
 	}
 }
 
@@ -152,43 +263,566 @@ static void test_range_compact(struct kunit *test)
 	struct xe_guc_db_mgr *dbm = test->priv;
 	unsigned int n;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
 	KUNIT_ASSERT_NE(test, *p, 0);
 	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
 	if (dbm_total(dbm) % *p)
 		kunit_skip(test, "must be divisible");
 
-	KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
+	KUNIT_ASSERT_GE(test, test_dbm_reserve_usable(dbm, *p), 0);
 	for (n = 1; n < dbm_total(dbm) / *p; n++)
-		KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
+		KUNIT_ASSERT_GE(test, test_dbm_reserve_usable(dbm, *p), 0);
+	KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
+	KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
 }
 
 static void test_range_spare(struct kunit *test)
 {
 	const unsigned int *p = test->param_value;
 	struct xe_guc_db_mgr *dbm = test->priv;
+	unsigned int total;
 	int id;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
-	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, GUC_NUM_DOORBELLS), 0);
+	total = dbm_total(dbm);
+	KUNIT_ASSERT_LE(test, *p, total);
+
+	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_reserve_shareable(dbm, *p, total), -EDQUOT);
+	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_reserve_shareable(dbm, *p, total - *p + 1), -EDQUOT);
+	KUNIT_ASSERT_EQ(test, id = xe_guc_db_mgr_reserve_shareable(dbm, *p, total - *p),
+			total - *p);
+	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_shareable(dbm, 1, total - *p), 0);
+	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_release_shareable(dbm, id, *p), 0);
+}
+
+static void test_limits(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int usable = 10;
+	const unsigned int shareable = 20;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, usable, shareable), 0);
+
+	KUNIT_EXPECT_EQ(test, dbm->usable, usable);
+	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), shareable);
+	KUNIT_EXPECT_EQ(test, dbm_total(dbm), usable + shareable);
+	KUNIT_EXPECT_EQ(test, dbm_shareable_start(dbm), usable);
+}
+
+static void test_overlap(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, GUC_NUM_DOORBELLS), 0);
+
+	KUNIT_EXPECT_EQ(test, dbm->usable, GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, dbm_shareable_start(dbm), 0);
+}
+
+static void test_overlap_alloc(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int usable_count = 2;
+	const unsigned int shareable_count = 3;
+	int usable_id, shareable_id;
+	unsigned int total;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, GUC_NUM_DOORBELLS), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+	total = dbm_total(dbm);
+
+	usable_id = test_dbm_reserve_usable_locked(dbm, usable_count);
+	KUNIT_EXPECT_EQ(test, usable_id, 0);
+	if (usable_id < 0)
+		return;
+
+	shareable_id = dbm_reserve_chunk_shareable_locked(dbm, shareable_count, 0);
+	KUNIT_EXPECT_EQ(test, shareable_id, total - shareable_count);
+	if (shareable_id < 0) {
+		dbm_release_chunk_locked(dbm, usable_id, usable_count);
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), usable_count + shareable_count);
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), usable_count + shareable_count);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), usable_count + shareable_count);
+
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_usable_locked(dbm, usable_id, usable_count), 0);
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_shareable_locked(dbm, shareable_id,
+							  shareable_count), 0);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+}
+
+static void test_overlap_release(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int count = 4;
+	unsigned int total;
+	int id;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, GUC_NUM_DOORBELLS), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+	total = dbm_total(dbm);
+
+	id = test_dbm_reserve_usable_locked(dbm, count);
+	KUNIT_EXPECT_EQ(test, id, 0);
+	if (id < 0)
+		return;
+
+	KUNIT_EXPECT_EQ(test, test_dbm_release_shareable_locked(dbm, id, count), 0);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+
+	id = dbm_reserve_chunk_shareable_locked(dbm, count, 0);
+	KUNIT_EXPECT_EQ(test, id, total - count);
+	if (id < 0)
+		return;
+
+	KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, id, count), 0);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+
+	KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, 0), -EINVAL);
+	KUNIT_EXPECT_EQ(test, test_dbm_release_shareable_locked(dbm, 0, 0), -EINVAL);
+}
+
+static void test_overlap_partial_init(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int pools_size = DBM_TEST_OVERLAP_POOL_SIZE;
+	unsigned int shareable_start;
+	int usable_id, shareable_id;
+	unsigned int rest;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, pools_size, pools_size), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+
+	shareable_start = dbm_shareable_start(dbm);
+	rest = dbm_total(dbm) - pools_size;
+
+	KUNIT_EXPECT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, dbm->usable, pools_size);
+	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), pools_size);
+	KUNIT_EXPECT_EQ(test, shareable_start, GUC_NUM_DOORBELLS - pools_size);
+
+	usable_id = test_dbm_reserve_usable_locked(dbm, pools_size);
+	KUNIT_EXPECT_EQ(test, usable_id, 0);
+	if (usable_id < 0)
+		return;
+
+	shareable_id = dbm_reserve_chunk_shareable_locked(dbm, rest, 0);
+	KUNIT_EXPECT_EQ(test, shareable_id, pools_size);
+	if (shareable_id < 0) {
+		dbm_release_chunk_locked(dbm, usable_id, pools_size);
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), pools_size);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), pools_size);
+
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_usable_locked(dbm, usable_id, pools_size), 0);
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_shareable_locked(dbm, shareable_id, rest), 0);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+}
 
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, *p, dbm_total(dbm)), 0);
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, *p, dbm_total(dbm) - *p + 1), 0);
-	KUNIT_ASSERT_EQ(test, id = xe_guc_db_mgr_reserve_range(dbm, *p, dbm_total(dbm) - *p), 0);
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, dbm_total(dbm) - *p), 0);
-	xe_guc_db_mgr_release_range(dbm, id, *p);
+static void test_overlap_partial_shared_range_blocking(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int pools_size = DBM_TEST_OVERLAP_POOL_SIZE;
+	int usable_id, shareable_range_id, shareable_overlap_id;
+	unsigned int shareable_start;
+	unsigned int nonoverlap_size;
+	unsigned int overlap_size;
+	unsigned int total;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, pools_size, pools_size), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+
+	total = dbm_total(dbm);
+	shareable_start = dbm_shareable_start(dbm);
+	nonoverlap_size = total - pools_size;
+	overlap_size = pools_size - shareable_start;
+
+	KUNIT_EXPECT_GT(test, nonoverlap_size, 0);
+	KUNIT_EXPECT_GT(test, overlap_size, 0);
+
+	shareable_range_id = dbm_reserve_chunk_shareable_locked(dbm, nonoverlap_size, 0);
+	KUNIT_EXPECT_EQ(test, shareable_range_id, pools_size);
+	if (shareable_range_id < 0)
+		return;
+
+	usable_id = test_dbm_reserve_usable_locked(dbm, pools_size);
+	KUNIT_EXPECT_EQ(test, usable_id, 0);
+	if (usable_id < 0) {
+		dbm_release_chunk_locked(dbm, shareable_range_id, nonoverlap_size);
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test, dbm_reserve_chunk_shareable_locked(dbm, 1, 0), -ENOSPC);
+
+	KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, usable_id, pools_size), 0);
+
+	shareable_overlap_id = dbm_reserve_chunk_shareable_locked(dbm, overlap_size, 0);
+	KUNIT_EXPECT_EQ(test, shareable_overlap_id, shareable_start);
+	if (shareable_overlap_id < 0) {
+		dbm_release_chunk_locked(dbm, shareable_range_id, nonoverlap_size);
+		return;
+	}
+
+	usable_id = test_dbm_reserve_usable_locked(dbm, shareable_start);
+	KUNIT_EXPECT_EQ(test, usable_id, 0);
+	if (usable_id < 0) {
+		dbm_release_chunk_locked(dbm, shareable_overlap_id, overlap_size);
+		dbm_release_chunk_locked(dbm, shareable_range_id, nonoverlap_size);
+		return;
+	}
+	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
+
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_usable_locked(dbm, usable_id, shareable_start),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_shareable_locked(dbm, shareable_overlap_id,
+							  overlap_size),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_shareable_locked(dbm, shareable_range_id,
+							  nonoverlap_size),
+			0);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+}
+
+static void test_used_usable(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int count = 2;
+	int id;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, DBM_TEST_DISJOINT_POOL_SIZE, 0), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), 0);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), 0);
+
+	id = test_dbm_reserve_usable_locked(dbm, count);
+	KUNIT_EXPECT_GE(test, id, 0);
+	if (id < 0)
+		return;
+
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), count);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), 0);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), count);
+
+	dbm_release_chunk_locked(dbm, id, count);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+}
+
+static void test_used_shareable(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int count = 3;
+	unsigned int shareable_start;
+	int id;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, DBM_TEST_DISJOINT_POOL_SIZE, DBM_TEST_DISJOINT_POOL_SIZE), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+	shareable_start = dbm_shareable_start(dbm);
+
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), 0);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), 0);
+
+	id = dbm_reserve_chunk_shareable_locked(dbm, count, 0);
+	KUNIT_EXPECT_EQ(test, id, shareable_start);
+	if (id < 0)
+		return;
+
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), 0);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), count);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), count);
+
+	dbm_release_chunk_locked(dbm, id, count);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+}
+
+static void test_used_mixed(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int usable_count = 2;
+	const unsigned int shareable_count = 3;
+	unsigned int shareable_start;
+	int usable_id, shareable_id;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, DBM_TEST_DISJOINT_POOL_SIZE, DBM_TEST_DISJOINT_POOL_SIZE), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+	shareable_start = dbm_shareable_start(dbm);
+
+	usable_id = test_dbm_reserve_usable_locked(dbm, usable_count);
+	KUNIT_EXPECT_EQ(test, usable_id, 0);
+	if (usable_id < 0)
+		return;
+
+	shareable_id = dbm_reserve_chunk_shareable_locked(dbm, shareable_count, 0);
+	KUNIT_EXPECT_EQ(test, shareable_id, shareable_start);
+	if (shareable_id < 0) {
+		dbm_release_chunk_locked(dbm, usable_id, usable_count);
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), usable_count);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), shareable_count);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), usable_count + shareable_count);
+
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_usable_locked(dbm, usable_id, usable_count), 0);
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_shareable_locked(dbm, shareable_id,
+							  shareable_count), 0);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+}
+
+static void test_release_usable_range(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int count = 4;
+	int id;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, DBM_TEST_DISJOINT_POOL_SIZE, 0), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+
+	id = test_dbm_reserve_usable_locked(dbm, count);
+	KUNIT_EXPECT_EQ(test, id, 0);
+	if (id < 0)
+		return;
+
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_usable_locked(dbm, count,
+						       DBM_TEST_DISJOINT_POOL_SIZE - count + 1),
+			-ERANGE);
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), count);
+
+	KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, 0), -EINVAL);
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), count);
+
+	KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, id, count), 0);
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), 0);
+}
+
+static void test_release_shareable_range(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int count = 4;
+	unsigned int shareable_start;
+	int id;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, DBM_TEST_DISJOINT_POOL_SIZE, DBM_TEST_DISJOINT_POOL_SIZE), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+
+	shareable_start = dbm_shareable_start(dbm);
+	id = dbm_reserve_chunk_shareable_locked(dbm, count, 0);
+	KUNIT_EXPECT_EQ(test, id, shareable_start);
+	if (id < 0)
+		return;
+
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_shareable_locked(dbm, shareable_start - 1, count),
+			-ERANGE);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), count);
+
+	KUNIT_EXPECT_EQ(test,
+			test_dbm_release_shareable_locked(dbm, shareable_start, 0),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), count);
+
+	KUNIT_EXPECT_EQ(test, test_dbm_release_shareable_locked(dbm, id, count), 0);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), 0);
+}
+
+static void test_split_boundaries(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int pool_size = DBM_TEST_DISJOINT_POOL_SIZE;
+	unsigned int shareable_start;
+	int usable_id, shareable_id;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, pool_size, pool_size), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+
+	shareable_start = dbm_shareable_start(dbm);
+
+	usable_id = test_dbm_reserve_usable_locked(dbm, pool_size);
+	KUNIT_EXPECT_EQ(test, usable_id, 0);
+	if (usable_id < 0)
+		return;
+	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
+
+	shareable_id = dbm_reserve_chunk_shareable_locked(dbm, pool_size, 0);
+	KUNIT_EXPECT_EQ(test, shareable_id, shareable_start);
+	if (shareable_id < 0) {
+		dbm_release_chunk_locked(dbm, usable_id, pool_size);
+		return;
+	}
+	KUNIT_EXPECT_EQ(test, dbm_reserve_chunk_shareable_locked(dbm, 1, 0), -ENOSPC);
+
+	KUNIT_EXPECT_EQ(test, dbm_used_usable(dbm), pool_size);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), pool_size);
+
+	dbm_release_chunk_locked(dbm, usable_id, pool_size);
+	dbm_release_chunk_locked(dbm, shareable_id, pool_size);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+}
+
+static void test_shareable_quota(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int overlap = 10;
+	const unsigned int tail = 10;
+	const unsigned int usable = GUC_NUM_DOORBELLS - tail;
+	const unsigned int shareable = overlap + tail;
+	const unsigned int spare = overlap + 1;
+	int usable_id, tail_id;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, usable, shareable), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+
+	/* spare is larger than the overlap, but the VF-exclusive tail is not limited by it */
+	usable_id = test_dbm_reserve_usable_locked(dbm, usable - spare);
+	KUNIT_EXPECT_GE(test, usable_id, 0);
+	if (usable_id < 0)
+		return;
+
+	tail_id = dbm_reserve_chunk_shareable_locked(dbm, tail, spare);
+	KUNIT_EXPECT_EQ(test, tail_id, usable);
+	if (tail_id < 0) {
+		dbm_release_chunk_locked(dbm, usable_id, usable - spare);
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test,
+			dbm_reserve_chunk_shareable_locked(dbm, 1, spare), -EDQUOT);
+
+	dbm_release_chunk_locked(dbm, usable_id, usable - spare);
+	dbm_release_chunk_locked(dbm, tail_id, tail);
+	KUNIT_EXPECT_EQ(test, test_dbm_used_total(dbm), 0);
+}
+
+static void test_shareable_spare(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int pools_size = DBM_TEST_OVERLAP_POOL_SIZE;
+	unsigned int shareable_start;
+	unsigned int overlap_size;
+	unsigned int shared_tail;
+	int id_tail, id_overlap, id_extra;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, pools_size, pools_size), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+	shareable_start = dbm_shareable_start(dbm);
+	overlap_size = dbm->usable - shareable_start;
+	shared_tail = dbm_total(dbm) - dbm->usable;
+
+	KUNIT_EXPECT_GT(test, overlap_size, 0);
+	KUNIT_EXPECT_GT(test, shared_tail, 0);
+
+	id_tail = dbm_reserve_chunk_shareable_locked(dbm, shared_tail, 1);
+	KUNIT_EXPECT_EQ(test, id_tail, dbm->usable);
+	if (id_tail < 0)
+		return;
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), shared_tail);
+
+	id_overlap = dbm_reserve_chunk_shareable_locked(dbm, overlap_size - 1, 1);
+	KUNIT_EXPECT_EQ(test, id_overlap, shareable_start + 1);
+	if (id_overlap < 0) {
+		dbm_release_chunk_locked(dbm, id_tail, shared_tail);
+		return;
+	}
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), dbm->shareable - 1);
+
+	id_extra = dbm_reserve_chunk_shareable_locked(dbm, 1, 1);
+	KUNIT_EXPECT_EQ(test, id_extra, shareable_start);
+	if (id_extra < 0) {
+		dbm_release_chunk_locked(dbm, id_tail, shared_tail);
+		dbm_release_chunk_locked(dbm, id_overlap, overlap_size - 1);
+		return;
+	}
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), dbm->shareable);
+
+	dbm_release_chunk_locked(dbm, id_tail, shared_tail);
+	dbm_release_chunk_locked(dbm, id_overlap, overlap_size - 1);
+	dbm_release_chunk_locked(dbm, id_extra, 1);
+	KUNIT_EXPECT_EQ(test, dbm_used_shareable(dbm), 0);
+}
+
+static void test_shareable_spare_fragmented_tail(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+	const unsigned int overlap = 40;
+	const unsigned int tail = 50;
+	const unsigned int usable = GUC_NUM_DOORBELLS - tail;
+	const unsigned int shareable = overlap + tail;
+	const unsigned int stride = 5;
+	const unsigned int count = overlap - 1;
+	const unsigned int spare = 10;
+	const unsigned int overlap_free = 30;
+	const unsigned int tail_free = 20;
+	unsigned int shareable_start;
+	unsigned int i;
+
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, usable, shareable), 0);
+
+	guard(mutex)(dbm_mutex(dbm));
+	shareable_start = dbm_shareable_start(dbm);
+	KUNIT_EXPECT_EQ(test, dbm->usable - shareable_start, overlap);
+
+	/*
+	 * Fragmented tail cannot fit @count doorbells, so the request must fall
+	 * back to the overlap, where it is limited by @spare.
+	 */
+	bitmap_fill(dbm->bitmap, dbm_total(dbm));
+	bitmap_clear(dbm->bitmap, shareable_start + 1, count);
+	for (i = dbm->usable; i < dbm_total(dbm); i++) {
+		if ((i - dbm->usable) % stride)
+			bitmap_clear(dbm->bitmap, i, 1);
+	}
+
+	KUNIT_EXPECT_EQ(test, dbm_reserve_chunk_shareable_locked(dbm, count, spare),
+			-EDQUOT);
+
+	bitmap_fill(dbm->bitmap, dbm_total(dbm));
+	bitmap_clear(dbm->bitmap, shareable_start, overlap_free);
+	bitmap_clear(dbm->bitmap, dbm_total(dbm) - tail_free, tail_free);
+	KUNIT_EXPECT_EQ(test, dbm_reserve_chunk_shareable_locked(dbm, overlap_free, 1),
+			-EDQUOT);
+
+	bitmap_zero(dbm->bitmap, dbm_total(dbm));
 }
 
 static struct kunit_case guc_dbm_test_cases[] = {
+	KUNIT_CASE(test_init_out_of_range),
 	KUNIT_CASE(test_empty),
 	KUNIT_CASE(test_default),
 	KUNIT_CASE_PARAM(test_size, guc_dbm_gen_params),
 	KUNIT_CASE_PARAM(test_reuse, guc_dbm_gen_params),
 	KUNIT_CASE_PARAM(test_range_overlap, guc_dbm_gen_params),
 	KUNIT_CASE_PARAM(test_range_compact, guc_dbm_gen_params),
-	KUNIT_CASE_PARAM(test_range_spare, guc_dbm_gen_params),
+	KUNIT_CASE(test_used_usable),
+	KUNIT_CASE(test_release_usable_range),
 	{}
 };
 
@@ -198,4 +832,28 @@ static struct kunit_suite guc_dbm_suite = {
 	.init = guc_dbm_test_init,
 };
 
-kunit_test_suites(&guc_dbm_suite);
+static struct kunit_case guc_dbm_pf_test_cases[] = {
+	KUNIT_CASE_PARAM(test_range_spare, guc_dbm_gen_params),
+	KUNIT_CASE(test_limits),
+	KUNIT_CASE(test_overlap),
+	KUNIT_CASE(test_overlap_alloc),
+	KUNIT_CASE(test_overlap_release),
+	KUNIT_CASE(test_overlap_partial_init),
+	KUNIT_CASE(test_overlap_partial_shared_range_blocking),
+	KUNIT_CASE(test_used_shareable),
+	KUNIT_CASE(test_used_mixed),
+	KUNIT_CASE(test_release_shareable_range),
+	KUNIT_CASE(test_split_boundaries),
+	KUNIT_CASE(test_shareable_quota),
+	KUNIT_CASE(test_shareable_spare),
+	KUNIT_CASE(test_shareable_spare_fragmented_tail),
+	{}
+};
+
+static struct kunit_suite guc_dbm_pf_suite = {
+	.name = "guc_dbm_pf",
+	.test_cases = guc_dbm_pf_test_cases,
+	.init = guc_dbm_pf_test_init,
+};
+
+kunit_test_suites(&guc_dbm_suite, &guc_dbm_pf_suite);
-- 
2.34.1

