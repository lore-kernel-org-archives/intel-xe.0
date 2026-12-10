Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D34606A330
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DomhtcmG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57635112F8D;
	Thu, 10 Dec 2026 22:39:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCBF1112FAB
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942353; x=1828478353;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=RzI3mSeXI7FRW8Ubin/cIzsSqIYeXn6iO4vXGOUk93o=;
 b=DomhtcmGvVhjhHuxz8SIjP0BsewpldFeSBh/WH3gRn2WZfIhYHZDOB9b
 s/0N4L3l7WYRFySEMjJwWvgawHEezp+eNqbQlmanfx4P8TLU7MsEN/0x7
 yT7aScQ1Y2Ny+ubmbL+ulhTbWKieFAg1bnXfr0kDU717wfIoWu5ECf/cE
 BBuRLdAUe3XmmrEhXQhU/6/sk9Zz2JkpjZNwJO6otAbl4+RV6bylmDTe8
 Y96JUGftE6QQ1g6qQnvEN6kMxlFpbVPCYp9OxRPyMe1qlW93erXb3SPGd
 muAxJGwJYlolOh8p5Zm4kKu4WsrLOn+Lx2IIp9DQE/X6I5faWbk8NR2FZ w==;
X-CSE-ConnectionGUID: QZ9qezEIROmhs6+7CxybqQ==
X-CSE-MsgGUID: PerzV6QvQ4CHgVPjaLLh5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="712461"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="712461"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:12 -0800
X-CSE-ConnectionGUID: HzA67rkTQRale+uo/NwX5w==
X-CSE-MsgGUID: 8lpADfsoQHKVWUuzJDRNNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17661700"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:13 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:11 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:39:11 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.17) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DGMPyaq4FwUpwzaBxsAvSbOjWuHoFIu5E6azPOHE9NiAWer5ABXBgruDeyuY97lLLPA+w+C0PqAJ18AXGerNYrY6tR4FeLaPfArLloiIGoH2+Y3xkWear/GlT9FstEWAtWgN24X2093MDhc5hbOi9sxdreiNpx79vhlkK3xB/s1vxSPlY92WNEM11kmzeJ/PHXhDhNVYuydTSFDjLdGVm/rmgubLL4uxFzDO68o5QBHYzZJ2svIB4yXpOOYvcmG1guRHKB3E1PmOChi5YwmPKKZ7gpss0Uu2amf/ICe5SQ2zWNxA2eMNq78s+SbgzgsCi9i5NkJ/rrzCBQRVhzwe/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sMhlwM5Ccqnm2tqvC0YOKVg7wcaNNGnmrIXQLHcHKP0=;
 b=p9VWrnoR8cwh0+038T6LG8wotizyko3Foj5D/N0X4bCLCplY6AVPwbKJUhUBwf6FP5Afo5yetpWm7bDwkLp/QjyTJqPh3/Kf4vMAOkUqrAzAe3F37BzU/sx5kOtVopwLwTzRxbFlkbVLpPKkcyMovkBz1C4v3wazwobQY500Md93T+I36SIKMpHN/C9n0G8Vdi/DdCGusOm3VD12v3PmnCgOFqWmENrv67vob74CsqqSMPtYI95LSjNyx10zTo+2qhRuwmTwccKK5Yq/SnZ2SmDVAwk2ZDQDG19vU1X+KAsKMIafc3JMaGgOcjcBcMATBZRZpiF0tK6Mp5LXnTKZdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:39:05 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:39:05 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 08/13] drm/xe/hwmon: Read the BMG energy and fan PWM as PMT
 samples
Date: Thu, 10 Dec 2026 17:37:42 -0500
Message-ID: <20261210223733.1780862-23-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0077.namprd05.prod.outlook.com
 (2603:10b6:a03:e0::15) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: 0915a399-3e2b-437d-158e-08df570e6531
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261022115727099003|261026140227099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: YdsLZV47b3qR/xIzbcYhFJsVjfEcPCYo3hKPz2+cx65vyVuyakB3ovCUPmHXmFBlWNjH4zLTHZvtgCoQu6QRgrWgNbo2+rlFT17c9NvGTja/dE7jGWuh7rJV9xGZ1UBQf0/n5EdRDszE8HW5ACwf2CAYNEhgd8V5JkCRQ0acZl7EHQ2ng6NdDMeNRxE05sDsFeCpHwkXmQZ3swLaSZJPGfvscGpMaZPRpvWOoi2daogN/Q0/5U8RLG4qfFoFgqipT0KaYikMr3mpkmU1azRsY6qiZA9TqV9hZALcXTewf5cqzDAma/QX5RklPrHGSMecTCU6YRIjEsX/GzpoCMrXLKntTXjnEXPjs0AM/ItBj5GeNd+prZ++zFer5mZjuSDvn8OhOCq4pZiw/gwXIg3SBc8k5PISv+ke1Fz2Hm0Dnpq6M1+FealaJIbRuvZfKgwbEd0zU3BZlheb7gALKwCFzlhPrH35DrmmX3aJ2lYne/Q0p/o6Pi8a1cjUbtUftLWTkwqL/NE+ZBrfjbPl5RyvNaJsKePo9GYoVS8jOMD3mfENfYo2n1iwTKWfysl4JKWsNv6zEEam9wklFw4ty0ryE/6ZszlDeDsWpOZndUzgiBKhM/7sNFTVfhjHRYSHPbYDh5x79OVk6q/wZGd6Jya/ISiFV1J7GslPcZ24ATkK4yg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261022115727099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lULmlH4BEaVZ6Sh8yNfm/c6gJZZW8rJ/in4wDvx/lv6bojG/y90jS595EuaO?=
 =?us-ascii?Q?TdsFO2T6DNbrTzq5QU5umqpS7fwzCzvXbPjNCSPVd7eQ3Y/AGYDGd2+UIvQv?=
 =?us-ascii?Q?5A1ru9Uj7+Q1WqQOv4x7d8VLWA41BFP0rWDnlAjfoeCM/p4AvrWrxwS5WI+f?=
 =?us-ascii?Q?5ObaYD48Z+/dACW1wTEKN3BDdWjm7wmpoCa4btv5IeVIRpI3ldOBk/92yFFv?=
 =?us-ascii?Q?bfGz3t1wKvWzI2ZNl7nDQyLdyZ6tvWPmCS+FhA+fTXRdgE4/aAYMjjcO1AhO?=
 =?us-ascii?Q?04fvJ8udxRtrA6oMDxIsQwsLxrPFEBqNvuhvvVjux4WK5uvoDDg67J8aI6RO?=
 =?us-ascii?Q?k3iQzOB5fnzvkKOJkEgy3O8QVCKCzyLtrOLGUvd99ccCSPgxQ0AXsUhruMSX?=
 =?us-ascii?Q?G+YZaCMdWwMB9HLvSh2WqmIAMar/hgqekBPiHCnK1m7wMit5oHjFIwuzgffI?=
 =?us-ascii?Q?EHzbZJg9byfkTbDYyfrxVhO5iUb0U5VLZqvDW0Qj1YBZHq9GJTjw8dILE/7u?=
 =?us-ascii?Q?9MMMP9vInl85hAvekcTfKAlEXjLfcm9qpR+ETxCnIGnfwFuai4ZSaRd5ntQn?=
 =?us-ascii?Q?IWPK6hz1MbJjNtNI8Wf15ae5QS8JqsD6YNdyMRoEAA3YISfzdFjc5NrZRx1V?=
 =?us-ascii?Q?E6+e6hZ3LUND50K191lUDWAqtShggrD2y+ZGAjKHhHQJrtmE5DjCEvJiZKGi?=
 =?us-ascii?Q?Xzyfp0gLAoKgIiSF2OwbfFhNZAl+M4Tyix/5t61o8qGr1Wn1k7lBBlKsVhPE?=
 =?us-ascii?Q?0n5rbaG3ZjK3on6GVCoaKg9gG4qq4CgLXXso3LsGaH/YP2EDqDU4BfdOAJNV?=
 =?us-ascii?Q?VFBPOVl8mIzmU7xbKAREZO/C7kCwCZ6+VmDN8HpMByH//Wo+AvFUTfRiNQyE?=
 =?us-ascii?Q?VKp1wEgJZ0A5dIcOV/sLIVneEIkwQBGyBpT7PYH05G1J3poS4xEc575gwI1+?=
 =?us-ascii?Q?jYU+KFOMCHlVP7YkxhXaBzuPa/Q68wu7s3aStJRikWlLQ5u6nXULhWCyaMpf?=
 =?us-ascii?Q?Nq0tAG+IlD8zYNPknWIkrfxWbZjD6ajppgk8PWjT9Oeza+NTtV14kDkIADOn?=
 =?us-ascii?Q?c3iV3L5VBWCai+55Ui2a1WzVSUzaMqMf2mRE56YCN1LCGIt/fAcR3gdASY91?=
 =?us-ascii?Q?FnJRWRWRHBQt16z2VkUYzV+DsBYeMxSHoYmjyN7ICttlP2jQyfVfCYt5HI7x?=
 =?us-ascii?Q?sqyPoo5v1BNSUHivF+1NPZq9k7SoP0x86fWinKzzbwlEwFO5DiQbS5RRCkNI?=
 =?us-ascii?Q?NhP7Hyn4abs0IB7pfK0l7lz9ZJ/bj56lGWAkFcBVGxcdPVCkEqATqUeoxIWd?=
 =?us-ascii?Q?+5erRDaQWeXYriK2pBif/gDErizZqGrq/y8Ix3RZvo9a/2BXNnbM6LX7L79K?=
 =?us-ascii?Q?PUqrFwgoikVdzZhIgHKHQRc+TPjE+4X2vU91fZOlMz3y1dWQtcr/3LmtqZEQ?=
 =?us-ascii?Q?106vEFnl2WKs9uMquTufLfZHT2BsD4ZPZ4kVkcWYyRjIVLOrlvzukm8axato?=
 =?us-ascii?Q?ZjFBbMNtMcVCj5TH3XR0XmoNj2X+1L3pRMv6PGZK7GMU8+Cxf9d2vo4fVfAf?=
 =?us-ascii?Q?ddI5JjC2h6U2OplA08lCQ3gYlPN6y9Lr2uYvJjjyi5/SSpROvK6pZt8Soc0e?=
 =?us-ascii?Q?n/C9/Pc9/LykQYoIDt6nd+crB/DRZ6reel5Bfg9E00shkAZ6RrQVmeEcWEvm?=
 =?us-ascii?Q?G9tI1zkSHlM5vdwp3tUr9z1D1Rf+M0t0zXYQUUzwH0pH2NnNhAlZp0FjIFTE?=
 =?us-ascii?Q?Vu6C8/HXwQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: B88wPqapVlgl9mxVBVLepa6UJ3Ov6vgjh1LjFXao5RhcjCj8ZOX6LOOLs8UKxWPZz3ewXGpw3eFR6gqPQZS/or6fi6AfcpXNAol+7cYd79HwwnaUKLxQO/XpHEi3XMmIXakbsHbE1tZj0vF+GCRLIXC+ZmcXRU1XXq5NRx6PoNLm+Z3UbSDd+Iqe0OAjDjRwfgvr4Kigc14Gyf4HLp7u3dQsZX6bYQN/jtJ/EAL9adOsKnvGQrlAtuRCv8DwTK5ozXRwevC0/vXpmx9AoqOxgiZFCc3Vv8PCIAtxYq59dvOKrJZxMt6frp9yePfBFe3pf23KR5zw1T1PhdksoCHMqw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0915a399-3e2b-437d-158e-08df570e6531
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:39:05.0589 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uRu2eVCUjJ5ysfdFoVOdZYx0cbwnrrC2/D318v/8ZI0400vqhxUA9SHcHfm4C6QoP0Vpzwpiq9I4/KovuJR74g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7518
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

Read the energy and fan PWM with xe_pmt_read_sample() instead of reading
the qword at a fixed offset and masking it. Add their definitions to the
BMG PUNIT GUIDs, at the offsets read today, and remove the fixed offsets
and masks.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  9 --------
 drivers/gpu/drm/xe/xe_hwmon.c    | 36 +++++++++++++++-----------------
 drivers/gpu/drm/xe/xe_vsec.c     | 16 ++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     | 10 +++++++++
 4 files changed, 43 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index bf4c3959a91f..4e6f659150b1 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -11,15 +11,6 @@
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
 /* PMT telemetry sample offsets, see xe_pmt_read() */
-#define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
-#define	ENERGY_PKG			REG_GENMASK64(31, 0)
-#define	ENERGY_CARD			REG_GENMASK64(63, 32)
-
-#define BMG_FAN_PWM_PMT_OFFSET		(0x58)
-#define BMG_FAN1_PWM			REG_GENMASK64(15, 0)
-#define BMG_FAN2_PWM			REG_GENMASK64(31, 16)
-#define BMG_FAN3_PWM			REG_GENMASK64(47, 32)
-
 #define PUNIT_VERSION_OFFSET		0xA0
 
 #define XE_PMT_BASE_OFFSET		0xE0000
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 194b84cf4015..767c6b29e114 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -26,7 +26,6 @@
 #include "xe_sriov.h"
 #include "xe_pm.h"
 #include "xe_vsec.h"
-#include "regs/xe_pmt.h"
 
 enum xe_hwmon_reg {
 	REG_TEMP,
@@ -806,18 +805,16 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
 		u64 pmt_val;
 
-		ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_ENERGY_STATUS_PMT_OFFSET,
-				  &pmt_val, sizeof(pmt_val));
-		if (ret != sizeof(pmt_val)) {
+		ret = xe_pmt_read_sample(hwmon->xe, channel == CHANNEL_PKG ?
+					 XE_PMT_ACCUM_PACKAGE_ENERGY :
+					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
+		if (ret) {
 			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
 			*energy = 0;
-			return ret < 0 ? ret : -EIO;
+			return ret;
 		}
 
-		if (channel == CHANNEL_PKG)
-			reg_val = REG_FIELD_GET64(ENERGY_PKG, pmt_val);
-		else
-			reg_val = REG_FIELD_GET64(ENERGY_CARD, pmt_val);
+		reg_val = pmt_val;
 	} else {
 		reg_val = xe_mmio_read32(mmio, xe_hwmon_get_reg(hwmon, REG_PKG_ENERGY_STATUS,
 								channel));
@@ -2625,6 +2622,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
  */
 static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
 {
+	enum xe_pmt_sample sample;
 	u64 pmt_val;
 	u32 pwm;
 	int ret;
@@ -2634,27 +2632,27 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
 		return -EOPNOTSUPP;
 
-	ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_FAN_PWM_PMT_OFFSET,
-			  &pmt_val, sizeof(pmt_val));
-	if (ret != sizeof(pmt_val)) {
-		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
-		return ret < 0 ? ret : -EIO;
-	}
-
 	switch (channel) {
 	case FAN_1:
-		pwm = REG_FIELD_GET64(BMG_FAN1_PWM, pmt_val);
+		sample = XE_PMT_FAN1_PWM;
 		break;
 	case FAN_2:
-		pwm = REG_FIELD_GET64(BMG_FAN2_PWM, pmt_val);
+		sample = XE_PMT_FAN2_PWM;
 		break;
 	case FAN_3:
-		pwm = REG_FIELD_GET64(BMG_FAN3_PWM, pmt_val);
+		sample = XE_PMT_FAN3_PWM;
 		break;
 	default:
 		return -EOPNOTSUPP;
 	}
 
+	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
+	if (ret) {
+		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
+		return ret;
+	}
+
+	pwm = pmt_val;
 	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
 
 	*val = pwm;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 131fbbe7b572..290dfc442917 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -812,14 +812,30 @@ struct xe_pmt_sample_def {
 
 /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
+	/* Not in this revision, which has the ADM_* samples there */
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 8a1fd9bc48b2..4885a728a46d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -11,6 +11,11 @@ struct xe_device;
 
 /**
  * enum xe_pmt_sample - PMT telemetry samples read by xe
+ * @XE_PMT_ACCUM_PACKAGE_ENERGY: package energy
+ * @XE_PMT_ACCUM_PSYS_ENERGY: card energy
+ * @XE_PMT_FAN1_PWM: PWM of fan 1
+ * @XE_PMT_FAN2_PWM: PWM of fan 2
+ * @XE_PMT_FAN3_PWM: PWM of fan 3
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -18,6 +23,11 @@ struct xe_device;
  * read with xe_pmt_read_sample().
  */
 enum xe_pmt_sample {
+	XE_PMT_ACCUM_PACKAGE_ENERGY,
+	XE_PMT_ACCUM_PSYS_ENERGY,
+	XE_PMT_FAN1_PWM,
+	XE_PMT_FAN2_PWM,
+	XE_PMT_FAN3_PWM,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

