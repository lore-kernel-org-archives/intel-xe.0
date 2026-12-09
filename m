Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16718606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E4oZ1BuN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC71110ECC9;
	Wed,  9 Dec 2026 22:43:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 784AB10E86F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856191; x=1828392191;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=p3x3bwxfhD8apNkl1tMVSvw5VgqeqkhjeVohs5FpmPc=;
 b=E4oZ1BuNhO5Tvzvo80xZl/OLKosjGZtqFUN11o8DJL28600CuIGomolC
 I7nUIJgSToynWJ9sXU4AaqrJXEz8ZpV3YmcU+aKHb1rkNGqbdgxqF8HM2
 GQPA/LiiYtE0Pez5RQ5iHNcLjwNddzFOzlkJH3pf59vISdv6PP0EPxjTF
 IfAhMRN8+7DCZyZ9NJO00Zh/bBcgv4clGK8VK4YEMw/UGdQVUibXwRTln
 ME1fZpBDCZDENt0R1rytLCnNWC/Med4h6wIf++q5kifL1hxvyrMdGA+vI
 IyHWMo+46GOK+0MVmUXF8IhROrJDq4xZ4ZMJ0K6tvP2l0zf9xGUzkJmYP g==;
X-CSE-ConnectionGUID: qX49hsB2S4Ksly5uw/NZuQ==
X-CSE-MsgGUID: 0MgMWsryQa2Rh/V0GpAIeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5746889"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5746889"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:11 -0800
X-CSE-ConnectionGUID: NPNFSBL1RVKhF70Y2/zaPw==
X-CSE-MsgGUID: ARIF/s+GTt2zKkBKVVzKHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15939234"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:11 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:10 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:10 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.70)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SJijbjvdxR1CqxFN8W6Bpv5AbQi6R1cbL/8aH42xa/d7uecLrY52A6jVZ1WUkdTGrZ9fI1VMXb3LIB0P7XX8QC+imn1+hARtY7r4OoGkhz1cG20QYKJbn4UfDzCAl2LeFAuIbiRwRZ3pko47PyOMdgA3H9hwcXbTSCOFytZpVXhPK3kpsfkUtb0BdBUk2ZxB6OLKDrPdEG9/s1l/Q3hpe/0hCAJKGQu17TqxU2lTncE6NzfaY+cZOaxht8GYd/Ih1HmfVQ/ny4zW8CApWUP7eEV+isqtAC278d9rSO33lRzLV533aizu6ZYmYu+v9iEZcFas7cTbJ8KprkDf/stvEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p3x3bwxfhD8apNkl1tMVSvw5VgqeqkhjeVohs5FpmPc=;
 b=vz7Plvok+7H9Pquc9ytpQ/rMJyTDUVhcQfKzAiUMqAGy96Wnf6H9lhgx2MkpFHG+IWmfKBQ9TGLiRxYIHP5F4A02lTJd+g0MQeahZEpbEZ20ZrA9NASAnUHcCbWanJiAHyAYFWnkUTCVxzZgS/Ir7VVuRu/CX/0ZEiS7iBuDbVfEvtfh4iA3ZhzzWAYGRX8oEWepRBHq/EwjmdRS00mTP4kYuEGB+iC/hUQ06bF2ZNepHEed+ABlkNFLGF6VUXTUJs0fNiGJtoKuAZxJlPjjKdcln/FNIQQy5owjFuqpXnL0FnGNk6pACHZ4kB+eHHEtToW64RiznXVfZg/LHOlxWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:08 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:08 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 06/14] drm/xe/vsec: Remove xe_vsec_get_guid()
Date: Wed,  9 Dec 2026 17:42:54 -0500
Message-ID: <20261209224247.164784-22-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR10CA0008.namprd10.prod.outlook.com
 (2603:10b6:a03:255::13) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: 0555476b-9132-4afe-102d-08df5645cba1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021123027099003|261022115727099003|261026121527099003|261009223027099003|56012099006|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: iZSioWiv6HJK8QYZkKgjADhSIca1gsyuzvIV4Ly24nNkeNYk8MCNuw+OizG1MVeIRbIqh6ScTkcKdE9F/pmu5FkF+lPrsDxysXXorpE72JstSQkHzUcjrlpZPEn/H3qOT4xzsF9bYkUoKRBEXrTTjGAwroCuR73cKQrj3NsbWhPo8pxI7En2RGsI3lZEsF1SboAVXQxyUMaVwfLkQXaZUChVaa+uqv3AuxB0v7MoSWS54fWtUTYfMww/qfjoNtsfRTTvI9SWkzeGVDS4fZPgYPzPRqM3NdKCG1U2PMAMhD1/r4Iuw9Nwm7k2r/qx6GH1hZFM4K02NsPn0BBAPPDOVUEEadqZ37EbohRY6+cqU+sqjyt7tz/DdJIJQ0VLKIw109C+rzgNTSaWICHCGPIObrjnYDaXJO8C0EymtbOb0gVJ2QueLVjbiFGqqHwGi8rARv4EVpuEZxFHkP57MQhZWZWg74QLA4JacscXHVpJa3YyA6qh0rXVWTgzG/0SJ2MgX0x036B16Xt1zZx1V/L1+SO2WVXWuu4vteNvJ7M0eP2xvOoNtfVuEbuJr05qTYBp6sPhecbIloFW3glG+mSnwJHC9xhYxQD1kRsNiVVxFLIGbRV5owdvW5QilywBmyi4NizjXl3ol3ZmpfeqaYZ+LPsaREbs/egYZxlk/SWOO9o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021123027099003)(261022115727099003)(261026121527099003)(261009223027099003)(56012099006)(11063799006)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Wv6QvrQ40t4bn5sjnjpY4MF5nLyetekOZ5IRGRlkGhaYrgmowXAqKhQtLFdn?=
 =?us-ascii?Q?MEcUwI9ojyi6ep5MlS6jORgh/8Qd+BbC3RmReUQ6Vcm6ZEZSoXA7TLfVhCZ4?=
 =?us-ascii?Q?0XdqjI7ofygBrtmq9DPc7G+bCMrRJr5gY1nPftLNBIsd44AxXD1TeCI3xIn3?=
 =?us-ascii?Q?dHOXqYMkjo483By6Tfd7mZMOoKZkBeb7HiB6sDfQBEHJ53kV9uPNOCBuS9Pu?=
 =?us-ascii?Q?dtm/RhqaiRAcSsTXOM1J5qDSzaNLwloERmE61yMQm0uAOD0FM2o7uB3mcmQw?=
 =?us-ascii?Q?d1wAUay0lcUhlna222p/AVAuGwLV8X/xxikZzstMjaOVMd5mDohC72S8y+PH?=
 =?us-ascii?Q?tsAfYrKN1gnuWshaGyLHHIukpo7XLBrVUKDSjd5YlzhisYm8R7KfAJy13l5m?=
 =?us-ascii?Q?TpjF8zyi0T3XGRAkQD1giQpPa0aI9sjlaIr5O8JtqMMKwExetdArLw8fbTC2?=
 =?us-ascii?Q?wRx6glg4EetMAr31idcGl0ofyDui6X9YyRz25kAOHLEh+y02gf8/t3uVkm7N?=
 =?us-ascii?Q?ULTLbcXrXYMMR3JIskGw/AGuYXTiL6lC0efmP0UzHjsxdF0a0oQsRV9+06pJ?=
 =?us-ascii?Q?ml5ULAB0cxJsEbhqveUKP3+0g4AX2PonTX+2FzheovzRbX8s874ZxgwZWBRO?=
 =?us-ascii?Q?VgS2nm6aMDKmFlssmHD5XMOu6hKDz3cV4azmS8oKwjJN5GffOKZi8sWZbDjI?=
 =?us-ascii?Q?nfM4vAVc/xD9E3ftKxpvzHpNawdfKr7KRerhWAWW/7Bc7mpqwvQjC16qt81L?=
 =?us-ascii?Q?fJugcq2iSs/i/+XiZEE3zdR/dbmpz5y+fc7QwCgV0rk+MthsYc9lOWZfvhYj?=
 =?us-ascii?Q?+IDcEznCSMjBbOlfYK1FypGOVtqJV1jNIIqmkVjnnieg1uDn0vfY8ulQmhJU?=
 =?us-ascii?Q?FKXIWgIg1WSjictt6en0Gu7CV13O3fakgMfBe7jIBDbWm3vn5K/4Ah6g1Uq7?=
 =?us-ascii?Q?gnmBh41qul0UZSv6JGZR2Uv8Z8huZVPMFHnv62jcOzL4brtPJxzun2DQFsRD?=
 =?us-ascii?Q?m4DFP67eyWzQji3zknA7arr5EbvMNQGRZhnsO1lUxKfrV/nqy4U8XUhc2kMJ?=
 =?us-ascii?Q?XR9NK71gaVXuQFSYVhdIP9HD6WJOY+I2eL8MfhNvPCuunhbBDJ8kId6ImFtK?=
 =?us-ascii?Q?tlo6K3DxjPWYY/fjp11UeNkFSEFm75UdEhMUsMur3mk3awkwgrEBdhWzzEXQ?=
 =?us-ascii?Q?LBeQeCrsPmV+Rkyzn0qjMSWF6on66/zrKp/+AWnCQqs/qfjYRbKjazmj32YD?=
 =?us-ascii?Q?u9htpf8q62Jih9icQ7G8o0wzefWELb8vzB8olBDXnkoV32jR0iizQ3S/KEcq?=
 =?us-ascii?Q?EuwnU7Oh9uy0I+RGj3B+ZJwgPG6QCMzZdyUGtBDiPd3dxR89bDxMgP2Sovrd?=
 =?us-ascii?Q?AW3wigcFFtkzhkSq3TMm7RNp4V+xAb8ny8JH1PDFLEASa67UGhqjKR9pNlLF?=
 =?us-ascii?Q?EYGnZWo+3ATO5nc9BczUCpI89JdboynC7fk28pFtc4vFwLkAVyC79k/av/ej?=
 =?us-ascii?Q?hEvlAzc9oFKN4ji9FYEzyVIKA/9ANGVS6QvX3iR6QEQFoc0cBuZzUoWOf5uP?=
 =?us-ascii?Q?7vhQj0o5YSNikP9Jxbox6AsIHEj6IOP3sH24xTylJI/5Uq0V6qey6vlj/siD?=
 =?us-ascii?Q?+AHR3lIWL17nnvHF6qJ9/uErRpgo8qphkZpTJKMzIywyFq9/ThpSVYOyIjFh?=
 =?us-ascii?Q?3x+XTAYGKINXS02wwPgQg8E5kW9O67E8VxAohpJlF8UqznY+bmjAQtC4R6ar?=
 =?us-ascii?Q?q0uCSlr/wg=3D=3D?=
X-Exchange-RoutingPolicyChecked: eA0HcJ+EXdVqckfxnRu1utCzTDECxtrd27dSq8th8LxKQT09zwbC/7yYidueBTS0CbGEfUC4oQ5XgzSDthtyll9sa9MK7BTQWdPwrxdxHLawd66j8K7ajPCynvaBcacXH2BFstOip5roj+Hup0AeyhZWoBynEJOOpeMjwXb4mavpgMWJ4Ps3HFOwaVwgITi53nOyrpzNUxdqPvhF6v/x30DD+AFyVFkLaCW3Q9mVuHZHJYrs/5NsL4CK4OnRfy2998Wq2dEgNVvvskmBP5q86Wd8Ow0SeSUSEaCBR/SqrPDcIQ0SlzDB7e5jNaAitbysqa5bIlL9zH/e2LTbMc8wuA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0555476b-9132-4afe-102d-08df5645cba1
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:08.3542 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0UpKEKcLnyaCocu55C1zbBYywUXpQFuMvCFee1jE/TPBExh5+VkEJ5+A3pgCytsryD9ONW+nsvCn8ntms+NuMQ==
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

xe_vsec_get_guid() has no users left, as xe_pmt_read() finds the GUID in
the discovery entries. Remove it, with its cache and the PUNIT GUID
registers.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h     |  3 --
 drivers/gpu/drm/xe/xe_device_types.h |  2 -
 drivers/gpu/drm/xe/xe_vsec.c         | 59 ----------------------------
 drivers/gpu/drm/xe/xe_vsec.h         |  1 -
 4 files changed, 65 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 2a55a10be37a..bf4c3959a91f 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -10,7 +10,6 @@
 #define BMG_PMT_BASE_OFFSET		0xDB000
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
-#define BMG_PUNIT_TELEMETRY_GUID	XE_REG(BMG_DISCOVERY_OFFSET + 0x4)
 /* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
 #define	ENERGY_PKG			REG_GENMASK64(31, 0)
@@ -30,8 +29,6 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
-#define CRI_PUNIT_TELEMETRY_GUID	XE_REG(CRI_PMT_OFFSET + 0x4)
-
 #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
 #define BMG_G2_RESIDENCY_OFFSET		(0x530)
 #define BMG_G6_RESIDENCY_OFFSET		(0x538)
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 62ca5c645179..2dd18c274827 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -507,8 +507,6 @@ struct xe_device {
 		struct delayed_work work;
 		/** @pmt.retry_count: late-bind probe retry */
 		u32 retry_count;
-		/** @pmt.punit_guid_cache: cache of the PUNIT GUID */
-		u32 punit_guid_cache;
 		/** @pmt.survivability_mode: cache of survivability mode state */
 		bool survivability_mode;
 	} pmt;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 48b76b7cf053..e558f635bbf5 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -666,65 +666,6 @@ static void cri_late_bind_probe(struct xe_device *xe)
 	intel_vsec_register(dev, info);
 }
 
-/**
- * xe_vsec_get_guid - Get and cache the PUNIT guid value
- * @xe: valid xe device
- * @guid: returned guid
- *
- * Return:
- * * -ENODATA device is not active
- * * -EINVAL unsupported platform
- * * 0 success
- */
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid)
-{
-	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
-	int ret = 0;
-
-	xe_assert(xe, !IS_SRIOV_VF(xe));
-
-	if (!xe_pm_runtime_get_if_active(xe))
-		return -ENODATA;
-
-	mutex_lock(&xe->pmt.lock);
-
-	if (xe->pmt.punit_guid_cache) {
-		*guid = xe->pmt.punit_guid_cache;
-		goto unlock;
-	}
-
-	switch (xe->info.platform) {
-	case XE_BATTLEMAGE:
-		*guid = xe_mmio_read32(mmio, BMG_PUNIT_TELEMETRY_GUID);
-		break;
-
-	case XE_CRESCENTISLAND:
-		xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_DISCOVERY);
-		*guid = xe_mmio_read32(mmio, CRI_PUNIT_TELEMETRY_GUID);
-		break;
-
-	default:
-		*guid = 0;
-		drm_err(&xe->drm, "Unsupported platform: %u\n", xe->info.platform);
-		ret = -EINVAL;
-		goto unlock;
-	}
-
-	/* the GUID is static, read once and cache for all requests */
-	if (*guid) {
-		xe->pmt.punit_guid_cache = *guid;
-	} else {
-		drm_err(&xe->drm, "Invalid GUID: 0x%x\n", *guid);
-		ret = -EINVAL;
-	}
-
-unlock:
-	mutex_unlock(&xe->pmt.lock);
-	xe_pm_runtime_put(xe);
-
-	return ret;
-}
-
 static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
 {
 	return xe->info.platform == XE_CRESCENTISLAND ? FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 36f343aa384a..534adfb99c8a 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -41,7 +41,6 @@ enum xe_pmt_cri_record {
 
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 
-- 
2.56.0

