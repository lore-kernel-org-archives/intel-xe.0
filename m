Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7273B606A332
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VgcC4gKQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33477112B8A;
	Thu,  3 Dec 2026 20:10:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8C9D112B8D
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328624; x=1827864624;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fy7w+Q267lEavfCM+LrbTwJN7VKxuMY7/gETFnAAJZA=;
 b=VgcC4gKQSvjEKsHJ5Jht5Oye3aig8QGJRTPuH4+rEkhcHUAadmC8nRPf
 R9vc2q0S5QkyNXPEHJlhENoHCx453mcc5njHP0PxjYMmH616v6FkzZJ3v
 MWdZ4xKzER8frnJDYiik87vJCbWv4fgOoL9K7rYXxmyoNS8+H6yUH1XA0
 khVrG0P425MOdptif/Ady0jJsaWg2+VdfNH3X67Q10XSj7Y8uAbmJOAi1
 +NVrjbtC2HUW/iKrbXIpNSJaoQcKbskGqhi4KuTA710sDZtoijsb9sanJ
 X8eHn4lXcgdTr7zCSR0toxcVB1h44SQY9BtVjFd2fI6H6R2O6TilCxZGl A==;
X-CSE-ConnectionGUID: 25ne8qGeSJyNDEWroGjrqQ==
X-CSE-MsgGUID: EK4uNGaSQ4eJMHX2mkQB1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5158801"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5158801"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:24 -0800
X-CSE-ConnectionGUID: 9iGmnC9bSy+z1qfOoyn+bw==
X-CSE-MsgGUID: HK75efM7Qv61ZnIgY6imlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15551497"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:22 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:22 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.34) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y5EZU5kASgmVhOlSgHBR0YHiGplDjAaQfh9m1R4RbtuMOvEi7o/IP698zfQzNLLTW455zzuBSEm/UAuuKYHbKfbKuO38HYXSbH0ZjczNeWXASXeffCGU6Iv4GzIDJzpLVogzsGxr2Hczk8cYz79jx7oSKkc+RsdEk2Mpompehoo4lDkm6BFsSsY5IQAOaGRticPLSTC8d2nztBZXxEny5xtqfw7FDzYZ0Zzgubl7cPmsncZ5z+uy4aTuS8DRcjeFL21B9sV/76/kJev1+lNgNLl9cZzOjHGqweHoZhfw3IXfE2esfHnAFxhq31JMU5mBM8YeMjVJlLHVM8x9+aE/Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fy7w+Q267lEavfCM+LrbTwJN7VKxuMY7/gETFnAAJZA=;
 b=PF7vevzPlpbMJLD6pIoT/xcD7B2MgJcS16+nkfnz9jy8/xLPw7LIfF4bwtZMRo+UqwbLL42/kfkeHeYhNQcX/3Aucm8oB7tKBgTlQXxuWIUUD+fGHQeyibyKRYRa3+Gd5AljWiqyhj0FKA0bErRcCCG3SSQcnNnl4UE47UB06U6bfdKvD8d91mlkM4hRxRd2ll3FJniR/x0CPhXUvqSjrsBQ/3aluOivfxTla6i9/vARHm19w8Gp59iTjgIz/gC6Qi386u4I9CEpysVQDg+zK00gsTDdCNYWSY93729OpxW2WSV1AVSeZqvNEs1bfqloJlgU2LB6NYTQ7FVPAj5hVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB6975.namprd11.prod.outlook.com (2603:10b6:510:224::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:17 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:17 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 02/15] drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry
 region
Date: Thu,  3 Dec 2026 15:10:06 -0500
Message-ID: <20261203201003.2301159-19-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR07CA0009.namprd07.prod.outlook.com
 (2603:10b6:a03:414::23) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB6975:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cf8cd7e-d0e1-41e8-7def-08df517971e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|11063799006|261102123227099003|261022075727099003|261009223027099003|261021121427099003|261022105027099003|261022115727099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: HaV2cG+gv1Eep06zrHKxeID5h97X7Hfe2vtK03685rAqgqJ59DtI9U3OIUF5Bhx3GdqnDb3lkExIMDb2NUowRoM73cywF6hEjM1y+9zTjHXRg/Py4nn/Zb3ICfIqQj8UD438ggtTWHLMZfmYg98W/2joCx7/Ga5hhdRFL9rgFxuohRYKUmso1vHQI0tHiMs00xLUPIULyFm92iEeFJjcR0AqF2S2QdoVQ9xIe1Ri7q9j64rt5DVbTMKf4nDogYK1JUPljVwBtpG7YLnN7hYs3gnBE+PdGZwUhK1fZfec7ydX6MOTru7usCLlHEfQBnTIldN/eAGPZVAf7KmRJ0OoJh7x2mzMZUM+9Lb/3kZQl2UUud3aZIBo14jTv+nCwiuwAZE2SIdUNSdJTz6xw+F4v2pBzxY3KRtZF74MUCWNm8C9KdcWN4FRB8gayjxNLh0eUZBPJ+2Fwkc3xt9sLgRsB+RMxSmG14fp+W2FLhvnb9JnBOmIbcKaaYjFdpXHLTnGq3Yt8XeXpYp/CkSpAZI42GX7eWFN0CZ/CARsWaoTTvD2PWU3hLYvv3nMrgc3vIp9DHdPo100onGG5IDRRNHsqqsVE6s1CSfo3QgyWL5qrAeciLRsH89+FRcMT4kgz32q
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(11063799006)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022115727099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?C30GjNeSUOicBje6QmiN057kE2kSgtipiwArCrhh5U890Lwdu3JLPSkOmPMf?=
 =?us-ascii?Q?SoPos+9nsA7VUuHdr4CXLpwpuitOMQUk9IODWNZwRrDRGxO9FCGfg7QF6FDL?=
 =?us-ascii?Q?SFY2nPCvOQpUUDRw/SrFg9+ZEUUDt0CiNJH/f4em1j+4Wiy5Dz9cRA2xFcFH?=
 =?us-ascii?Q?gyOahf4zfXWx+3JpwhAWwfz1uFqOGABvql5VIl+HDCYgE/pDtoBHoLXgd9jm?=
 =?us-ascii?Q?wWRCg/sDYWbP8gRl6YMlTw+oPq6+A9oldY9uXnYQpFGXR0MrWtyBo8jIdDQi?=
 =?us-ascii?Q?td3FbEeKhp1k8GN0coPpl02139uWNJa2x6tXIGUvDWCPBeDdHMRCI4vgQOWQ?=
 =?us-ascii?Q?pE8erjZDAFbTHkvAFd9YBM1W0NWG1nClF6Udp5Yi8QDYBetg9ErOmXldi7AP?=
 =?us-ascii?Q?2uCFwcVVMEKLEB7wPb2CkQVEOO6qAG0bmN/oqEyqg+DOJrxgB3NCI0etJdXy?=
 =?us-ascii?Q?9YdMNOtqfweOeg+j7uJwiRNb4scVZ1isLFb6Sfn8ZmtAsy4IsUO9DhEyMQ/q?=
 =?us-ascii?Q?gwcVvYlymtgR0pr3ksPZHCgGdgBB+y9lV+SHUZDqCUILwWr9HVj/ABIsboZf?=
 =?us-ascii?Q?QW3ClDGS3wzO9sAVsERY+1Eq7buTHWO7GFEGNNXLl1TtGZaDJVtv2WE0PKQc?=
 =?us-ascii?Q?X+rEk/i20mfX70QJ1f9+u/qvK8zKwqoIE3+7UuW25fOlkuR81lE8GJ52x8Ib?=
 =?us-ascii?Q?DNU3x3GbSFAfHWke8EELzQfEmdMDgBJK0NZvyrkTh+m5UVMlyutJSmyF/vMz?=
 =?us-ascii?Q?JDv+3C0yJ4zySu1Z6PmLLSVoKwuOtEe2fIuC9ENzUIy3pXlEgVRxfAEdw4z8?=
 =?us-ascii?Q?CCKiPP4gtg3UolXzSiKIeVZ361lMv/0psiWALIkjmo8/1ldnlAXtODm98sdd?=
 =?us-ascii?Q?5YluZuN/Msh8/IDh8cSiSosePM3cVMD3Q1yn29wp93oiOsWz8JZnCXb6hex7?=
 =?us-ascii?Q?kcIkYvCr9pTBhU7N06SyzVNlGxGam/TzciQZupKY0WIKZcQyvzSwNAtFZ0g/?=
 =?us-ascii?Q?Eiwxbj841Vwo3kZCF9OWhTy276ZJJoFzkAu1pHuFBKflpl8iYsL0YTQOZp3f?=
 =?us-ascii?Q?Co1CG8+t0sOkZYogbqBEoBJY2Lmqi+Uc+16HcfN8cQDlzpKsZqMy+2VMJ4cN?=
 =?us-ascii?Q?5whszO5VVsLEXy3+B1vBIjiCNTP009RJr4aXq2IfpSZnU413doXIA4b1ss0V?=
 =?us-ascii?Q?WlAeMfZwkf4jLUbVJFNwdIsBcG3ILvASXazYuEJv04ALVBKRsnnvX4gc1igK?=
 =?us-ascii?Q?YmiNac7eqYEN3dzpxBaLoEwVelWE/RBItM1OCJiKL4XNKcg5FjTzXTOffdQN?=
 =?us-ascii?Q?d+lE13/XxlyGfzqVoJKOpWPfJfve3R2v8M5vmZVIljmjOhBIbTFi9FVaohu0?=
 =?us-ascii?Q?IU6F0PHHzwDG7BvfC/LFXsyqijupNK4MWDza/LRZb8pVSxprBo/J1BFcl7Gi?=
 =?us-ascii?Q?vXiWh8GN+s73aBn8sBSvvQdAlKQfxeqURLlr0HuKi8KyBE/usnzA6Y3FIJjf?=
 =?us-ascii?Q?MDTHoTx1Sq1rM5N+D0OeK99XoEYe8Ds//hctOOAy5o22TexKtX1py4CJMK05?=
 =?us-ascii?Q?EeXUjiJKzcVk5EU/yHm+5xrl3mhCAhMuq2KfyJeiEUl5YtWt3yG/LPqs2O62?=
 =?us-ascii?Q?L5R7elL609aTmXgrk+s9TIGswrcrFoisuhO2lwa1+qTuBuW6rC8u3xxkDvyD?=
 =?us-ascii?Q?THH/X0n1SrxrpipKmUqrIKQZsznLSZYNSF49cUdjnD89MJlrljYGBRf08ziT?=
 =?us-ascii?Q?TRkO6K4EhQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: fBB9QFA/oYHPVNyPqmSI1uKgwPD8OARKoaadraLQZ4UoUB+LhL2AWm5WEW8Tft19Ysr5B+HTGugLZ5yE3L04UdKhfyVPNgAPfG0xlTbY8qexN5FN4w1ZPVvJ5m3nXqx4orZCEYNCMkqUsR8nB2yAgh7qwu3VVmg52OFtu9+M3cMvGXHJE9l8YqFI/obFJrqIy7mPidyk356Up1pU+PxBs1bQLliSt/2sJbHQ3rCcpCbKevvY7Ssvmxw8ptKYf7h1oyJZ+zEUbDbXB6iz+fWtogqIS1uz9IvpzqvI2rC3dpQNp1PwsBk+qFIEdOYLlblFxeR5enWE3dny0umqyb2O9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cf8cd7e-d0e1-41e8-7def-08df517971e9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:15.5752 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AlSlyPI+IYi45/NZjAhaCN4lBqJwcJxYTx6VnfcZhgXrOrhSbGCnmtXIQjreEnpyGbwo7GJoCJpHhwVf2p/gvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6975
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Users of the PMT telemetry in xe need the GUID of a region before they
can call xe_pmt_telem_read(), and xe_vsec_get_guid() only returns the
one of the PUNIT region. They also need to know which offset to use,
which the PMT definitions do not make obvious: each SampleGroup there
has a "Groupname" address, like 0x6230 for the BMG PUNIT energy, but the
offset is its sampleID * 8, 0x30. That is how the PMT tools from
Intel-PMT and the Level Zero sysman read them, in:
https://github.com/intel/Intel-PMT/blob/main/tools/collectd-agent/pmt.py
https://github.com/intel/compute-runtime/blob/master/level_zero/sysman/source/shared/linux/product_helper/xe2_hpg_core/bmg/sysman_product_helper_bmg.cpp

Add xe_pmt_read(), which takes the PMT record of the region and the
sample offset. It finds the GUID of the region in the PMT telemetry
discovery entries that xe_vsec already describes, and reads from it.
Document there how to get the offset from the PMT definition.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  1 +
 drivers/gpu/drm/xe/xe_vsec.c     | 90 ++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     |  2 +
 3 files changed, 93 insertions(+)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 4fec057b2dd6..2a55a10be37a 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -11,6 +11,7 @@
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
 #define BMG_PUNIT_TELEMETRY_GUID	XE_REG(BMG_DISCOVERY_OFFSET + 0x4)
+/* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
 #define	ENERGY_PKG			REG_GENMASK64(31, 0)
 #define	ENERGY_CARD			REG_GENMASK64(63, 32)
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index f8f10c16b9fd..3d20065dd269 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -163,6 +163,9 @@ static struct intel_vsec_platform_info xe_vsec_info[] = {
 #define CRI_GUID_SEGMENT	GENMASK(5, 4)
 #define CRI_GUID_INSTANCE	GENMASK(7, 6)
 
+/* Dword of a PMT discovery entry that holds the GUID */
+#define PMT_DISC_GUID_DW	1
+
 #define BMG_IDX_TELEM_PUNIT		0x00
 #define BMG_IDX_TELEM_OOBMSM		0x01
 #define BMG_IDX_CRASHLOG_PUNIT		0x02
@@ -722,6 +725,93 @@ int xe_vsec_get_guid(struct xe_device *xe, u32 *guid)
 	return ret;
 }
 
+static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
+{
+	return xe->info.platform == XE_CRESCENTISLAND ? FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
+}
+
+static int xe_pmt_get_telem_guid(struct xe_device *xe, enum xe_pmt_record record,
+				 u32 instance, u32 *guid)
+{
+	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
+	const struct intel_vsec_header *disc;
+	int ret = -ENOENT;
+	u32 i;
+
+	xe_assert(xe, !IS_SRIOV_VF(xe));
+
+	switch (xe->info.platform) {
+	case XE_BATTLEMAGE:
+		disc = &bmg_telemetry;
+		break;
+	case XE_CRESCENTISLAND:
+		disc = &cri_telemetry;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!xe_pm_runtime_get_if_active(xe))
+		return -ENODATA;
+
+	scoped_guard(mutex, &xe->pmt.lock) {
+		if (xe->info.platform == XE_CRESCENTISLAND)
+			xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_DISCOVERY);
+
+		for (i = 0; i < disc->num_entries; i++) {
+			u32 offset = disc->offset +
+				     (i * disc->entry_size + PMT_DISC_GUID_DW) * sizeof(u32);
+			u32 val = xe_mmio_read32(mmio, XE_REG(offset));
+
+			if (FIELD_GET(GUID_CAP_TYPE, val) == TELEMETRY &&
+			    FIELD_GET(GUID_RECORD_ID, val) == record &&
+			    xe_guid_instance(xe, val) == instance) {
+				*guid = val;
+				ret = 0;
+				break;
+			}
+		}
+	}
+
+	xe_pm_runtime_put(xe);
+
+	return ret;
+}
+
+/**
+ * xe_pmt_read - Read samples from a PMT telemetry region
+ * @xe: valid xe device
+ * @record: PMT record of the region
+ * @instance: instance of the region within @record, 0 if there is only one
+ * @offset: offset of the first sample in the region
+ * @data: buffer to place the samples in
+ * @count: bytes to read
+ *
+ * Read from the telemetry region of @record, found from the PMT discovery
+ * entries of the device. In the PMT definition of the region, each
+ * SampleGroup is a 64-bit container at sampleID * 8, which is the @offset to
+ * use. The "Groupname" address in its description is not the offset.
+ *
+ * Return:
+ * * -ENODATA device is not active
+ * * -EINVAL unsupported platform
+ * * -ENOENT no such region on this device
+ * * count   number of bytes read on success
+ * * or any error from xe_pmt_telem_read()
+ */
+int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
+		u32 offset, u64 *data, u32 count)
+{
+	u32 guid;
+	int ret;
+
+	ret = xe_pmt_get_telem_guid(xe, record, instance, &guid);
+	if (ret)
+		return ret;
+
+	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
+}
+
 /**
  * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
  * interface
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 3715a597b7dd..20f45b890c70 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -27,5 +27,7 @@ void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
+int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
+		u32 offset, u64 *data, u32 count);
 
 #endif
-- 
2.56.0

