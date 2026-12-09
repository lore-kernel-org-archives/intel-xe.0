Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD47606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X+P6wDyq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EF0810E217;
	Wed,  9 Dec 2026 22:43:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7FAC10E217
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856205; x=1828392205;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=cKPU0b/0jt6lKXl0R4DaU67hEE/My3OZDEm0dBndWZc=;
 b=X+P6wDyqFISHFmKdIf2+9JNFvN80oQB8XIrFFRBVScHIZejwwP/qoqnn
 F+/fNrr1h8OwdqoPgp8gPtzL571E0heLYZdWyWwljCYpKNj2eqGaKJCeW
 bOwysG3GTXihyuaE4cIiQdZ0NfrBW6tGgSyyuIWzhgjNhfwyAFtMko8q4
 HisN9IT1cx3AWVcaO2hKyADLHiPz5iD/rdBMgraQ5+L00Ude3OD5/u+3H
 oy4BpP4CqE2omsZq+xS2lsERDWMSZsL/sJa3m3qM2cEu7Y/bCICQhYYWV
 /vJ45uPaBPEl2MEcN3vvbwMVpZFcwD2TIrqpS1QJhm+4IC5pveTvpqhx7 A==;
X-CSE-ConnectionGUID: 65xroUNGT/uHPWl1f8r3Lw==
X-CSE-MsgGUID: TwbyQGFfS6y2C6p0RAX9LQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5714755"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5714755"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:25 -0800
X-CSE-ConnectionGUID: nxGeHt3JQripiwgPgRvJXw==
X-CSE-MsgGUID: X/J3+ADuTaWzxcRtn+tjbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15198914"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:24 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:23 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:23 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.17)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wOQ5h4C92ymS20wTiBWmRimZkrk14xuSpFwtJ6Ht2MQPjUHIML0NsZ7a2qPuEvnh19WygrCL9NJscDcV42qGKTO8KFgjI2iHLvGxukWI0/E/skP1NmqTlkLYewCpF3V7D/oLJ1dqj6W7hpTCxhSXLpdshEZ0DCYwvWBcXLiDHCV6KZYI6I83lVcWfX690t+gUiv87UCEOk0HVH0hBt4wDUUIILCWIxK5+BK1lTb7vPgMSfzcxOiU2Ecn5TczTQxq26PkvtXTykn+M9bcHy4hbCojNPspulUbHiWsEl31pT0dKcgDcpdX1Mzlw0SSlBQvqp3tN4smQwJosNcVHC0Xyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cKPU0b/0jt6lKXl0R4DaU67hEE/My3OZDEm0dBndWZc=;
 b=UOjwwRXQGESSdp+Q4omvJdHYrZ6EFkqFQleSnhea2EL9Tj3l7qGWhY9KxkVCoSwpDvOU4z+v3gBcU13WYrbsGR2Lx7Y+DCeaV7AHUas6olLxajszRbwCOlFfgj/PSyyyZfYWmqbmInUivK5wBfF+y/3C+WVNYFfXv/mT2Q7ZtJbX4MDMk+MKU8otYYlXt/Q/nKXjMFvSr3v8RaUEvEfaJkayDbI+rOQyPPrLVNoDtlunN57q59nTLHSagg6zQsv+iYXB2b98P0VPg4xF2MErKNYvg64f+GduzJ89l8r051vR/roerfG+Qad9wZ8+G6vS65s9wdad5/0ixvQUopBb2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:21 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:21 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 10/14] drm/xe/debugfs: Read the residencies as PMT samples
Date: Wed,  9 Dec 2026 17:42:58 -0500
Message-ID: <20261209224247.164784-26-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0046.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::8) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: a1104141-afa4-4f4e-72d8-08df5645d391
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: leqttaQC7JsJ17IwwettjUA/lLIoAoB2dFx6VnWA/SXIn0dM+ZBibhVVFeoi/QOWrEmCYAoCPudd8RvujZSV1Kb89WMS5B9FW5j1o6RuyRNna5ZS+UJWNCAyQmsv7E8XyvMPk3PnDylD4+NQ5wAptLeU1JI+gjCdctTpPk3HOL/1ItBO5AlqZc3V28Ln2/AMCLPD/qFno8xp3n2eYwI67OZzfaS6d2mqyQvNlKl+vhIT36vS9fUSlf2SyGXcK7LHkn7eYZn2ugULBTzZzSNWYJms7ICjWM1smpSTPk/739oDiEjsHNGtBZU4VD6juufaNB8h5Ni6esbiYorum/Phk++lNTUPGyZBeMyTptbwajsYCmmsCQkJndZIXZnH5BLxW4ts3nN6/Wrqfjfo2oRWN/EdO3tpd+jRRX5tRkxtcTT3wW5zxgGb2guO+zeEw+GtyvaXK5jqApwjHqcV2jNkSGpIovYxZ1UA4TTdteDytXHt3LFoYZpkU/3r6WbuTnpZB/HmBwZXmGjUX92DG/VG9N7VP7Lbn0RhQhml8XqVpUrIjXnc/GvGxxrTk1Kf5XwY0wTuuBLuoj31LiUURPfpr+tCgfltXsgFK5beRHZ4Gu3QC1lQErEomk6xR3LAy6SrdJQNvLD1AOSN+hH7JQvwb+CLmAqPUw2AZ97hqgbfdKA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kiOkL9FE0dg/gHLsMHM+RU9DRqA6jIdIJmpNA/N/dmLzWGFVEGqTOTivJV7g?=
 =?us-ascii?Q?l2yjVea5zHCZUArVy8TBybh0tqUvg11YO3O6nfKw2UDRGFjIeL5doza98y9c?=
 =?us-ascii?Q?E66WMZWZ6vBvzXNpuHI4niFuzCLGYhfftGMC4CGakz+TujZ1mZRBdu1g284S?=
 =?us-ascii?Q?YYnESPfmeQkEWm918kPYynkPYzlSzZjimu1sw3BY04qBpObN368fRwAZUbZO?=
 =?us-ascii?Q?VI0DuxI5U1EILKDWRsC9dKK0d1HDa1fqT/VrUsOYm53UIIv9d7yC1jV9mxPV?=
 =?us-ascii?Q?SBGnGsBuON2sC+pGqZwXviNa16ScXeGnFcyuKAUeRs424SJEtjF48GMDX6Zi?=
 =?us-ascii?Q?uFnnHixHKkL8gdCtQ0PafOiYHsu9FpeShPFxkIAYipaMpB5jK15sfpIWWwtQ?=
 =?us-ascii?Q?ceYDOcYg2IDofAAmXwt2m3+dnBJkihF1gySPRd1sAXj6Ct6mojgXmdnu8XjJ?=
 =?us-ascii?Q?ZAAuagjRRbvpzqLbti8spLv3mh9TuqzzIBu9jjULkcvl3RFdaSVCiFWnr2HR?=
 =?us-ascii?Q?i7tjGfuRuk86M4fUhVDqY8sGNqZU5oTuc2Em959eBqgsJC5ktKBKGvMZ/++x?=
 =?us-ascii?Q?yHMnPeU5BHl+/Z+iVLCxThFBRlbz0KbEuOAncAikqvOl7tt1jM+e/HHPGtfa?=
 =?us-ascii?Q?PSqaq0ydp1jp8kP5/K+HNH9aaAoVka4wt5+1JlOpgj2QTcyEX5geGcMNXiB4?=
 =?us-ascii?Q?0CEvJRIS9BzWuJd8+CN1nGhaKM/OF2VNJ0V7WSdx32OeyPMp430+74mk4PYG?=
 =?us-ascii?Q?/ORCEhnxL35v6pxiEgd2Xi+meAPNJiqm3pemheet3cXa9xmEynJY1UXu57mL?=
 =?us-ascii?Q?Yi7CearsNQu0EpQj14mDvVB67udmtgeCdMcdJGzYBw4BPKFNJKyGryJNHF2X?=
 =?us-ascii?Q?PggfTBQapfkqQams3Krkr0nlxcjnpUl3sP8NHJ96KOXxhYw6UDQJjY5dHw3t?=
 =?us-ascii?Q?xoGcOnAhSNjY0LArrCZHbUT0uOG2u+T8sM7kjeAtgKOWGlVXmT4d2/d5x89o?=
 =?us-ascii?Q?r36/+GnsTyKgXPJ1h8cFdlPL4u+w/ePdsZIUiAiVl9pMXLjZmDTDOujgWR5i?=
 =?us-ascii?Q?K2/kQ7p9Eorz+6PjF8t175ahnV9YhJv/4Cd93hQTk2srY4p+oznyam8PEmR0?=
 =?us-ascii?Q?pZ9Suz3oIVbidEKdu1c0pXqXNCHs7wbXS4qgbPC0xvKMf0qM/gYsOgBPltGI?=
 =?us-ascii?Q?sruAI9+eCuQ8kF7GuKufpSNVsWb4VD4XNsWLlFJaC2h/2JAmp8ahp3WBd+RO?=
 =?us-ascii?Q?PCdlKbtlb1SwQpI2kF0TTwHCh0Wfb1qr5oXuAwsV1hgSJvI8+nkTA9aQluuO?=
 =?us-ascii?Q?cCpI3jAsvES9E+f0wzn8OtNa2HqXXYq5/a9VDDS1arEqr/KCRfYGrzkFOK2l?=
 =?us-ascii?Q?QJMsm+b7Q5Bi+oanF++OvxXhsf9CrhRCP8RFwleSa3jzHfbhGuZtUKp4Qwz3?=
 =?us-ascii?Q?g5tz7AjneylmA9JeyPohl/4PxwXk2sjGjs+EMANIOMaleKKRoZyMJiPCwh5f?=
 =?us-ascii?Q?klGDeyku/j+yEyVXss3tbZ76dR482zTVKQBNxFzOBwYlTMT2l8EM3rh3X1U6?=
 =?us-ascii?Q?5aWSpkE0F/ICOJgbpfRW6rVGoNCylQqVgg/wCsNr4crUZvZMJHkKZ8QEPIGw?=
 =?us-ascii?Q?wq78/7HJD8vSfho8CRX+HKwdLV657i334Y39MNeDscfQrex0vbIf0exjER7x?=
 =?us-ascii?Q?xu68zUFnE1pDpIDdRIhIXBOjLZP8Y5fB7x6OjPjxEMVWq30OWCX1GSgkHnFm?=
 =?us-ascii?Q?+zeJq0DOig=3D=3D?=
X-Exchange-RoutingPolicyChecked: d1uaqfFxjaqs2PFcQ5pHq/4s9E13qgsF1+lFqwrwvgUr0fuQLWRkBAPeUdYWNXQMzJ25l8HeEsN34LdMZ8aI129eWJoDymP3JkRhN9lf4dB2bEDOCqvkwwnqvyb/o2ypdAhnlP6ZT0hXgic9PdB9wiHa2y5YR8rMrZKAy6KxYGF9IUdKzgWSIyHoL6MDJCLeKueLMLzlyuBUoHudSBydg6U0LhF1UhhsvLDItqba3upfd1gWzQNbwLK264oyqJZJqfH4xobSbZFnJ6vC4R3NqZSJB2bp0UkJrRoU4Jwokl6/So5J3PmXbrRksKqEI0I5zvJY3BmcG1otQD0nIFyPGg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a1104141-afa4-4f4e-72d8-08df5645d391
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:21.5352 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KLQZs/xz1nSCgYSCEw+A76xqT3LWVJ4XMIC4ZpIqXxqkQpzlRIYQK9076BxPo3O0QH3Uu3+cyghXXgNVAbbmqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9629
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

Read the package and PCIe link residencies with xe_pmt_read_sample()
instead of reading them at fixed offsets. Add their definitions to the
PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.

No functional change.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h | 12 ----------
 drivers/gpu/drm/xe/xe_debugfs.c  | 36 ++++++++++++++---------------
 drivers/gpu/drm/xe/xe_vsec.c     | 39 ++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     | 18 +++++++++++++++
 4 files changed, 74 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index b9e2edb38a50..a736146edf90 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -17,16 +17,4 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
-/* PMT telemetry sample offsets, see xe_pmt_read() */
-#define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
-#define BMG_G2_RESIDENCY_OFFSET		(0x530)
-#define BMG_G6_RESIDENCY_OFFSET		(0x538)
-#define BMG_G7_RESIDENCY_OFFSET		(0x4B0)
-#define BMG_G8_RESIDENCY_OFFSET		(0x540)
-#define BMG_G10_RESIDENCY_OFFSET		(0x548)
-
-#define BMG_PCIE_LINK_L0_RESIDENCY_OFFSET	(0x570)
-#define BMG_PCIE_LINK_L1_RESIDENCY_OFFSET	(0x578)
-#define BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET	(0x580)
-
 #endif
diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 4ca53b0b5e80..174e2893b038 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -149,16 +149,14 @@ static void xe_fault_inject_debugfs_register(struct xe_device *xe,
 	}
 }
 
-static void read_residency_counter(struct xe_device *xe, u32 offset, const char *name,
-				   struct drm_printer *p)
+static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample sample,
+				   const char *name, struct drm_printer *p)
 {
-	u32 record = xe->info.platform == XE_CRESCENTISLAND ? XE_PMT_CRI_PUNIT :
-							       XE_PMT_BMG_PUNIT;
 	u64 residency = 0;
 	int ret;
 
-	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
-	if (ret != sizeof(residency)) {
+	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
 	}
@@ -303,19 +301,19 @@ static int dgfx_pkg_residencies_show(struct seq_file *m, void *data)
 	guard(xe_pm_runtime)(xe);
 
 	static const struct {
-		u32 offset;
+		enum xe_pmt_sample sample;
 		const char *name;
 	} residencies[] = {
-		{BMG_G2_RESIDENCY_OFFSET, "Package G2"},
-		{BMG_G6_RESIDENCY_OFFSET, "Package G6"},
-		{BMG_G7_RESIDENCY_OFFSET, "Package G7"},
-		{BMG_G8_RESIDENCY_OFFSET, "Package G8"},
-		{BMG_G10_RESIDENCY_OFFSET, "Package G10"},
-		{BMG_MODS_RESIDENCY_OFFSET, "Package ModS"}
+		{XE_PMT_G2_RESIDENCY, "Package G2"},
+		{XE_PMT_G6_RESIDENCY, "Package G6"},
+		{XE_PMT_G7_RESIDENCY, "Package G7"},
+		{XE_PMT_G8_RESIDENCY, "Package G8"},
+		{XE_PMT_G10_RESIDENCY, "Package G10"},
+		{XE_PMT_MODS_RESIDENCY, "Package ModS"}
 	};
 
 	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
-		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
+		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
 
 	return 0;
 }
@@ -330,16 +328,16 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
 	guard(xe_pm_runtime)(xe);
 
 	static const struct {
-		u32 offset;
+		enum xe_pmt_sample sample;
 		const char *name;
 	} residencies[] = {
-		{BMG_PCIE_LINK_L0_RESIDENCY_OFFSET, "PCIE LINK L0 RESIDENCY"},
-		{BMG_PCIE_LINK_L1_RESIDENCY_OFFSET, "PCIE LINK L1 RESIDENCY"},
-		{BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET, "PCIE LINK L1.2 RESIDENCY"}
+		{XE_PMT_PCIE_LINK_L0_RESIDENCY, "PCIE LINK L0 RESIDENCY"},
+		{XE_PMT_PCIE_LINK_L1_RESIDENCY, "PCIE LINK L1 RESIDENCY"},
+		{XE_PMT_PCIE_LINK_L1_2_RESIDENCY, "PCIE LINK L1.2 RESIDENCY"}
 	};
 
 	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
-		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
+		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index b2d62699643c..5d29dad28efd 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -820,6 +820,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	/* ADM_C6_RESIDENCY in this revision */
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -831,6 +841,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	/* ADM_C6_RESIDENCY in this revision */
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -842,12 +862,31 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	/* The BMG offsets, not the ones of this revision */
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index f99d6f4a2213..14ebfd0b7bf3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -17,6 +17,15 @@ struct xe_device;
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
  * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
+ * @XE_PMT_G2_RESIDENCY: package G2 residency
+ * @XE_PMT_G6_RESIDENCY: package G6 residency
+ * @XE_PMT_G7_RESIDENCY: package G7 residency
+ * @XE_PMT_G8_RESIDENCY: package G8 residency
+ * @XE_PMT_G10_RESIDENCY: package G10 residency
+ * @XE_PMT_MODS_RESIDENCY: package ModS residency, ModS_RESIDENCY
+ * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
+ * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
+ * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -30,6 +39,15 @@ enum xe_pmt_sample {
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
 	XE_PMT_PUNIT_VERSION,
+	XE_PMT_G2_RESIDENCY,
+	XE_PMT_G6_RESIDENCY,
+	XE_PMT_G7_RESIDENCY,
+	XE_PMT_G8_RESIDENCY,
+	XE_PMT_G10_RESIDENCY,
+	XE_PMT_MODS_RESIDENCY,
+	XE_PMT_PCIE_LINK_L0_RESIDENCY,
+	XE_PMT_PCIE_LINK_L1_RESIDENCY,
+	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

