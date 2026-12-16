Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9C2606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BtAPdyMR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A58C10E9CA;
	Wed, 16 Dec 2026 15:12:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D88B9112A05
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433970; x=1828969970;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=/KqLrDJPkwfId8PXcEMwoptxmyafZflMbD8fZgNofMk=;
 b=BtAPdyMRYbbPApHIAroGK4S+twqiiw1cPfEuZIQOuKgPaFTnNpFAVnxn
 uiyMqZuT68p9Sf4a5ZJTEcd3j3Kbbc+23A9nd4GRloPsj4clYihSKxi1N
 JikPGnxAToSqOHtKT1Bi3LQcnzVkn6p4W1fFdC5ZqMiNjvNtnwHALlZX+
 iqbarupZKflE6MJ5BAE0ahu97fTpviVXFqsSNEbAEBdcLI+J0jcVef2+5
 hlzTPNNVZb/BPGhiAMI59u9+NBbe4OFjlSSF3OwyTu9XCqCN4T88dK1Wp
 JYvEPrEJASW1gx7vJyoJyUrqCjTMigO4g1HKJ9pfDvyaFqyPLIXjzCrCU g==;
X-CSE-ConnectionGUID: 1lMrc72gT4WdCikoHw9xxA==
X-CSE-MsgGUID: BmOSkiHnTfqRlUAGm8GOrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524832"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524832"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:48 -0800
X-CSE-ConnectionGUID: 69sKTyBVQBuPMwBItB4wBQ==
X-CSE-MsgGUID: D3wipctxQX6qvN6UbfZZ8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19090576"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:48 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:47 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:12:47 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RcZ5Er/++6ZCK0osH6T/ye64uuiF7qNWi20FjtsSXa041lb8KTnnu7cFJulc6kZ3lg4TgMJAIYt1tcOcHWfxywRB/5XYzwX1ZtmhE8oXO6W6dvqPjuCfRJkpJMH1fsQSUo2CzRt3eW3Ii1bMzbk2musDjhFmQcuZSaQcDflQ1cT/DUPRCqp95mwj8CZ1WC7/Hg0Tf7mBg5MQt+tjxSS6tuFXKnXLr5Y4aa8JQfRwloLU9PVE0xKwj0CcCua71EPFTYAWrLTTWv/kJXUcMgYF7UGd7RFA0A2AN1IKS5HygsBFzWFUbexGXS6cBguoGGQdLSZ0enqO8D8IFWrJ4p+9Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/KqLrDJPkwfId8PXcEMwoptxmyafZflMbD8fZgNofMk=;
 b=sJKeAMvgz/r6Z5s1x1zq2JQwVGPnl4C2XCzsSK/o1yrhYcV/GYW8wqL96f2Glnw934A6M9yrUvo9hxewvIySRpToKBvrxzlTXi5RNX2yK78L0IFQxElLfqKz5ypPG/Qn62RGmVGUP0fL3ohxfwsIIRZkYp4IX5gClpxYOETkfleGkHIZBK2xBRWyDdIlE4MAaxx6xTlMm60qIwSYfymA49qzbKin5zmn9U62j2Ds/WTvIrYtgHAkBZspWak8LIlmfLbp4QKIda9LVuIT23QwoDLJT7u4fa37l0daGh12iK02p1ekY4G/gnSIUx4GIKPGhky3Giaz4FoRmRkGbGZ3Kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:12:41 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:41 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 02/14] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Date: Wed, 16 Dec 2026 10:12:23 -0500
Message-ID: <20261216151220.843098-18-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0154.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 7fa00729-ba27-409f-2f88-08df5b8705fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|6133799003|261009223027099003|18002099003|22082099003|261022115727099003|261021121427099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: x9iFy2RPmuTmc5ZFKtw1Q6sQPLn21/H3QMjRAn5da2DHfzr+78kEuJPYbiKFxEVSqJzuB2ZGxLk8pwkBYgtF0zOEhu7I/7EohVfcJcxf0tc4+QIA8xXlMSudrsY2p95FXd6aTn9HodAyIYd+yZ0KnJNF0vPR5OeN+fLkplUQ/GjvnoGvk+qqZw3U/GOb87coY/SCUi7Sx3cuRzfr8DYg081aS84E+WBSPvDoBfGNYljHmoKdpVbG36dw3bLd9ZqFi4RJDGKjCJakhccoVD7se39GXEdfWh8ON5SfKnFU8cmMkI2JL/1zv46sJgFqbKjtW0KmtQfV9i5iayMopQOH/zkRlwFvhTmD3LVrSILqQ2kygFfqHrf5b4kXL9Ab4/pecU3ORR3+U3i+ICqd9HB4Wrk0kY8ELOeIs9DFX3c7MDLnQ8ijyvaiCXhPUCM+I86pNJQB7iwP5OnBs1x2TDKXSUhclygaoZ9BSORFucNxH+JJwMoAy5+IR79Yto0oH656n3AOdvOleXwQqfABV7YKFyT6UTn16RvpSlW8YkhGK36VOK9l9UDaP4cUcBcSkoJgImrReXWNoB1X2lkZnAgV5TA53gQn3gOKCIvJMXl20Uug+gVP2DunhRQZ3SblcL9d
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261022115727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?C+oy0z5jKr820NlTvOjmFHuUrRBjN44+hQ27u5lSITWI3UwQ20WH2MwxpWop?=
 =?us-ascii?Q?rL6cKhXVn1uZx3D7Rz1OVq7DkiFgQ94DK4YaHSFN2JxanhEVQ9ZqQEjWZHZ4?=
 =?us-ascii?Q?jLX2rEK/+WI2+jImo4lGW/4NSFdRkLuueikZevnFBYorMXM6er+d61GvLLfh?=
 =?us-ascii?Q?aWbdvHD1bbGF+lFoih8RF8+Mi+NlaaDP080bk7J2oxaE+f0sfa9pMKhUAa47?=
 =?us-ascii?Q?DfoK8hX2nSEiwc35iQH08I5u9sicXDBTab26QutthMiXptQVpThu7VMDfbQn?=
 =?us-ascii?Q?HXuWQczEZ/Yoorh8recC8pHubRs7zAZrfmZ12lr2J33L8IK/yR5+p1MZeYBO?=
 =?us-ascii?Q?54EpjzH7ikBtl6IwkmZlHM/wuwgMbwGDNb/4Q+8PcikCqvW/VmaGyFEs/k4T?=
 =?us-ascii?Q?yXekMdkvxlq81oN9rWO3xmyqLNh2dKPbyy+Vz1HM/QJMK6pIMKZqLdy3TkOi?=
 =?us-ascii?Q?vP2GVvytKIfBlN6qBxBpOlvIgipih2GpLE91j8K7g9pFAS/ETTnAc13Hl5ND?=
 =?us-ascii?Q?XEH+TH/U3DhBJKGL+nAHRoSFMzPaP9eK7fZQlb+gI8Nr6MBBS2nPAlmwIAcn?=
 =?us-ascii?Q?oAGWEomyV1/FmcJL96Ndq3J4AzjsXFrUjE2gHwl4p1yWjZWkT8KaQY/KiG+m?=
 =?us-ascii?Q?fCWSxgxVT0HwOZdO51fpwV9PbK/W6Yv8s1B+lwT1Ew7NSIKGCmNlawHN0+Yi?=
 =?us-ascii?Q?jEWIIuInMoqGmMegH8d3C9sBC2NMqMNlIVxh/OhIhgZpfnkBzcuTrPc3eJXb?=
 =?us-ascii?Q?D/kdL3RdbMwiYBWfhg74UY73JvAIrERekPk7C52keIiETg9L2Qk3DWtt8igs?=
 =?us-ascii?Q?kyD1T2DyxkKO7lFEqrTA+41c6VBON2b5L5/8i5PU2IOEmp9Hscds0mzri2ZK?=
 =?us-ascii?Q?0Q8h6j1yE5BDkUhZPu5TGjiLpFIsGYX/OG1S1ct2JE/v2LK5SMiA76FiCmar?=
 =?us-ascii?Q?0UDe+WDkW5RgYzGjKcQFJkCdj8yOc4KnhLoj7AthMExPc4E6bY7w4XJKyoPY?=
 =?us-ascii?Q?J1fq3GG576Qxq0ybYP04YVRwOxVLLF0oQcj26j1TeWnHnEezhkW6B5dOpaJJ?=
 =?us-ascii?Q?p0kexViHceg+zl8OX2NnBmBAYKTvbwl9r38n7GEFjww0AWwmSDLGvwCARRX+?=
 =?us-ascii?Q?xbSbcisY14AB8SZcUdVifBrN3I908V4peIuzYCyDmOr1RubJLucNlZpmvktE?=
 =?us-ascii?Q?pwGtLCGDLVx8bkP0gjoVy/GrHGVLnaQJ5VnWW73sP3yZK3VoSGJUZK1IOs98?=
 =?us-ascii?Q?f8TJqvj+IGoWXUfoNuLK1pVPnUfHrbF8Jj8H5r1QlJ/UPPQC6VMJQw6DCEuU?=
 =?us-ascii?Q?9VHPem8qSJ+JSLFv7iOyqtswG3YM8f5IpjhlJ4o1URbH5IwA4UwhoHnfAT4B?=
 =?us-ascii?Q?c9wWab0qA5w6UsPukHmEUNXgEGPOao3XNf+Mdv4D8YqEC8XiEO6wPkgpGDJV?=
 =?us-ascii?Q?6k4/8QR5tF8mhhH7OIx4dzl8JmL5Pn2/VydFsUTHHu0sLc8x14Ee7n4JV69Z?=
 =?us-ascii?Q?eVkQ51cRCoPZeSzh2f0yHN6nNXfAeP8PHLiVeALzNzF+b8qZfZm/Ek5Em5zU?=
 =?us-ascii?Q?rZfA5mRXirHnukIG0cQWKt7qMDsLaozjdtVLGeoFK3WtXHglRGV+f28IxK+N?=
 =?us-ascii?Q?Q+yoGgppHRDmpJ6qEkfN+dtQH/wp8QC8iq53WeTDaiwE6kXA3G4ZgOWQ4evK?=
 =?us-ascii?Q?Asj/bxS9XhQ+V/QpxuqgY6DDynPnK+QFygXeL4nWvpQYl+5c0e42qHC+fvdT?=
 =?us-ascii?Q?TQfLkbfgzw=3D=3D?=
X-Exchange-RoutingPolicyChecked: hO9wnnyPk/yBcVcm+qSGUFTSEHB5KbYsapwUjSGAUsx6ZZRdvy7OylNstnpgZyEPqD7lw4OYv5mInc0KzonhXWl1MkPO9k5DGw9FNZFmGHli+zamTv3pwKTx7wssFdrIMYgxRN6DmVO2w6ah7HLptnlxTgf2uKjbPoYnqFBmz02arTOLv0gfQn4NUPa+AyPcpCOJ4UpqFAplFlTkDG6gssEGZmkPB9Sv++m25U4sQpM84STVeFfR+B/Bc+GbRwa4aQ9js+Ly9ynJL3HtJiIcUYwtLMNeKtd5c+HKlGWQEHdcPlohEI+iZx/s63TGBfLf8tEmMkX9DGNic1faql+owg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fa00729-ba27-409f-2f88-08df5b8705fb
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:39.2110 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YNCaZospeyttwAv+k2njYSy+zimEKg9IIhvumT90c3lqmVVIjncKXV246v+Qt/0GQ6hyHYlNwCzFhkkFFFg2aA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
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
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Add xe_pmt_read(), which takes the PMT record of the region, as defined
for the platform, and the sample offset. It finds the GUID of the region
in the PMT telemetry discovery entries that xe_vsec already describes,
and reads from it. Document there how to get the offset from the PMT
definition.

v2 (Rodrigo+LLM):
 - Wait for the firmware before reading the discovery entries (Mike).
 - Take the record of the platform, instead of the record and its
   instance (Mike).
 - Say that the offset comes from the aggregator XML, not from the
   interface one (Karthik).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |   1 +
 drivers/gpu/drm/xe/xe_vsec.c     | 111 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     |   1 +
 3 files changed, 113 insertions(+)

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
index aa408434c3f2..48b76b7cf053 100644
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
@@ -722,6 +725,114 @@ int xe_vsec_get_guid(struct xe_device *xe, u32 *guid)
 	return ret;
 }
 
+static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
+{
+	return xe->info.platform == XE_CRESCENTISLAND ? FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
+}
+
+static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
+{
+	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
+	const struct intel_vsec_header *disc;
+	u32 record_id, instance = 0;
+	int ret = -ENOENT;
+	u32 i;
+
+	xe_assert(xe, !IS_SRIOV_VF(xe));
+
+	switch (xe->info.platform) {
+	case XE_BATTLEMAGE:
+		/* The BMG records are the Record-ID of the GUID */
+		if (record > XE_PMT_BMG_OOBMSM_1)
+			return -EINVAL;
+		disc = &bmg_telemetry;
+		record_id = record;
+		break;
+	case XE_CRESCENTISLAND:
+		switch (record) {
+		case XE_PMT_CRI_PUNIT:
+		case XE_PMT_CRI_OOBMSM:
+			record_id = record;
+			break;
+		case XE_PMT_CRI_GFSP:
+			record_id = XE_PMT_CRI_OOBMSM;
+			instance = 1;
+			break;
+		default:
+			return -EINVAL;
+		}
+		disc = &cri_telemetry;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!xe_pm_runtime_get_if_active(xe))
+		return -ENODATA;
+
+	if (!wait_for_fw(xe)) {
+		xe_pm_runtime_put(xe);
+		return -ENODATA;
+	}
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
+			    FIELD_GET(GUID_RECORD_ID, val) == record_id &&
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
+ * @record: PMT record of the region, an enum xe_pmt_bmg_record or
+ *          enum xe_pmt_cri_record value for the platform of @xe
+ * @offset: offset of the first sample in the region
+ * @data: buffer to place the samples in
+ * @count: bytes to read
+ *
+ * Read from the telemetry region of @record, found from the PMT discovery
+ * entries of the device. In the aggregator XML of the PMT definition of the
+ * region, each SampleGroup is a 64-bit container at its sampleID * 8, which
+ * is the @offset to use. The "Groupname" address in its description, and the
+ * sampleID of a sample in the aggregator interface XML, are not the offset.
+ *
+ * Return:
+ * * -ENODATA device is not active, or its firmware is not ready
+ * * -EINVAL unsupported platform, or @record is not one of the platform
+ * * -ENOENT no such region on this device
+ * * count   number of bytes read on success
+ * * or any error from xe_pmt_telem_read()
+ */
+int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count)
+{
+	u32 guid;
+	int ret;
+
+	ret = xe_pmt_get_telem_guid(xe, record, &guid);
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
index e744eb37a02d..36f343aa384a 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -43,5 +43,6 @@ void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
+int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 
 #endif
-- 
2.56.0

