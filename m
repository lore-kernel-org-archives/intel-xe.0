Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57019606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UkdwxgL8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D3A410E083;
	Thu,  3 Dec 2026 03:23:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83EA210E137;
 Thu,  3 Dec 2026 03:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268199; x=1827804199;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ihralVM0ePecC+cSxWc12VfyGoh5qquykQLyoaF80UM=;
 b=UkdwxgL8HldCwY3Wp/VzSN5KPRiClmL2uWDehKsf88s9EedxNtftdYE1
 ixexjVmkwu0qZNIGrp7eenjWyjG4fltEx47nCibDg7gpBk47dynq3l1kl
 RxbrW1u97ePgI2bB8KXOhWHSUjad46ngKE8iduFS4LdVnlpSUX+9PqjkJ
 xlimtnb5beoTQzr0bihyv4jSp6eASuPk4LWIkk3D9xO9p17HP7friKRt9
 nXUgCaGqnG1w+EDy+w15hcMNt2fJUeOI1oT8DiZXW1G/5jpWH79cP3S6M
 GNJYYhEzohSKatTCSnth+1UcqVB6KU6cs9wwosuA/6XawmeMaRDXwn0NQ Q==;
X-CSE-ConnectionGUID: F8RwECB/Q/yBgLSrHFJn4A==
X-CSE-MsgGUID: oFU0130zT2+dE24kMc3ixg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150618"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5150618"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:23:18 -0800
X-CSE-ConnectionGUID: QQLTGe/MSkabS5KFAwbY0w==
X-CSE-MsgGUID: KAXRXsNnSUGHit6hpbidQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13941988"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:23:18 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:23:17 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:23:17 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.35) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:23:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K4x8OIcS9ZjkNpdIVo5huvAuN7691Ace6OYekkVWultWFDTBwNMoV5u42ecpT0SRmEJcHVACFBA1MZC2iZPEp71YKqlVDr8De0bv+v8TyL3myOFgsUL4/oASRPjJw7pKSmWjQ5y8qzGAj0NL35IY0POuBhojbhe9KMWRFwjo+f57Yf8sOZbY5uffQsKr/uJPMZzarihTxyEwwZxDAhDzpgpQp60A+wPcHjG4xkt0XVdsSYCYy13Ezu/7XoelrFKO9UcNpBNtpEtgE2ox1p2x4N+V85IZldB4MujoOFf5EjDvuMWEct2kHYdzjCG2wUBuFOAx7t4jEGXDH6sjCG1mMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ihralVM0ePecC+cSxWc12VfyGoh5qquykQLyoaF80UM=;
 b=O0DSDsbxA24tVFgau86GGVBVceFUnY7oVz2PTddlWGMvbDjOtLL3bXO/QDTRriz/DHcjnCNzEhKWlMCug92LnWfGmWJRkWDH8jsqJufBb+2mKnCixuE/giCcZsjOH0yIJw2KnaIFBYytpZ7mEJ7Zk51vtKLQ3l9o15Pu3sl0NrIUFpPBhIO2XQVlp3nS47cJ6+hohmzSm8FqeuzoEeEuVqN0CPdzcMPM2NxLjncI2QMjNM6WoEjU9ff9MQt5Kv47RF7SzpSdx9vHGL3tKyW5cp4nY5hYvNJhcWAd1E+j2DnLHtzc+AQ4cSofCKbmgbMGQuDSYYzNfT++D1K0cG9B3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB9748.namprd11.prod.outlook.com (2603:10b6:510:3a2::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 03:23:15 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:23:15 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v2 1/3] lib/xe: Add helpers for MI_SEMAPHORE_WAIT_64
Date: Wed,  2 Dec 2026 22:23:10 -0500
Message-ID: <20261203032308.1369878-6-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203032308.1369878-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
 <20261203032308.1369878-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0007.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::17) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d3ab0ba-7eb1-4824-52f2-08df50ecc4d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022113327099003|261022105027099003|261021135927099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: kZM9CpIJzmxCYZ0Z7DZ5fBAJqQ016Dqos0afUy3XCVBzXDMBamXelPkRckHxkBuscy7+I2ZhKgkPkP6BxgN5BSEhlNPF5Gmrz7K0Vo6xsVX/xcMbwdciCizHqwDdwYuN4ZzPgMLN4XBjl/wYVmqsMiFQK0MoxqTFMv0CmZV+Tfs6eGp/H+VtKVDNyE7rk3wf9XzButGzPvrFAHW1EdrHDFEbpMvybPY4FzCiyeOgLgVxHxgA60oStnKI6jZOYQ6nDYTByKzeMwoEdDw2cXNpw7UEmKnbGT+EoHIanICQv98BuSLtYiOKDY/jUDpdG1NCRcBu8xUi0mx4hfEpR3cX/OgMWqViCkFgZci4Fw6oe1M7Auv1N8hkS9bqcDB5SLbbeZVil3+mPoSjsXujTIyyMI3pVaK0AGTXjVtKoOwtv5jVgmxvDzfGthvOOHZ0JI0x3QEGI9Y2kk8kGfnz41+kVF2YJl/v8YJd6tE0dvYied7x9VrWVZ5J29fd9ZJp8F0477A7QZbRsQZY+6K2rWyOvdbZLyIKQ/1tfL79gKPHSGqpGMQbXkjhJI1XWauEmKpWTCJi8y1g6xtyRECibhBNnM9sKg7vrfpCZB98wm0qdzgX4wci7tuANgw6fTcbNFv+SXeNnPuppunrPaUKr5cxL+0qtWIm4Bf5ZKa8IXKzD5w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261021135927099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aaKPqkh5YIzsIXUkwSHKFsqZ3IgTKlSgrKbSbwvGtosGG60aN4tX3FPQ+Zwx?=
 =?us-ascii?Q?IBGNmf+25CBF/oBgk4z64qjC22gGYgqIlKJ+ljbsY+q0MFVrA9ZZ5NIToUau?=
 =?us-ascii?Q?mMu02Lo19gxzneyv/OjYOv9bNV279LeSx5SjLgDFCfpZCgfiIR95k2G3rSUk?=
 =?us-ascii?Q?o84AREBYbWDrUp6r64H8uYMZ02sGZmV3Luu4OdFzT7mZ0Ep6H2Z3hSSMBqRD?=
 =?us-ascii?Q?qbAfXCrEKuGbsXcIOc0cv58YNE8HMOsNW+NFXA/98ewFnoK6nCiSh/SRFdET?=
 =?us-ascii?Q?63k1qFHGOM/JarMmYpbqvEHTWg1HpvaollqZxqlbIQKvdFL34hmVVbTAgHzv?=
 =?us-ascii?Q?gQzvLXaFGtkIZ3jETc6/zpo4BEGAOik9I7rMTEJ/OCo/+49uYAc/JUj0zKKt?=
 =?us-ascii?Q?kmdTEHmK+ZamixEvuxL2162zk85KL5eZlv/SfHMK9oiykhZEzE42Z08xIPyU?=
 =?us-ascii?Q?7oAcs2TDdsuVPDlKFuveNgkqhNQWJrwNwpFl+j/lnRrjGIVY/XcfhC4/VuDk?=
 =?us-ascii?Q?dEp7oGH4taymbRLXYUuZEM9mYu95nof22zb7LiTDE//pr1Ezkf1dH52Kt8ez?=
 =?us-ascii?Q?TsOHPEmZhH7wGm50wXYi9tun084AXDCx3IroFdmkUTdHpmTaOVLl9Ah/IPV3?=
 =?us-ascii?Q?v3IVAZSrKmqROJVvGjD2h95KRDDv7JOz/qqBrNQTDRt9s010IUI84RM9tQ7d?=
 =?us-ascii?Q?gz06qQucUlbDIIpf2iGFpewtn/WpakRKULekU9ZYv80BSedyXYAYWT2Y2Hae?=
 =?us-ascii?Q?i+8Po4d0XQDAqMpw6i2hIlmuHvg3UHHHQ1muR8+OyDWlmnwHWWZAzEsi+zFX?=
 =?us-ascii?Q?lZda+dkh4H7YjHzurncfczzNY51E85wYu2zuDBSvXd8zeRB56iZ9n/Sylq8I?=
 =?us-ascii?Q?JRIO+jtoypSCHoAz/2uLA8gY/ehcvvXypVQpihLDJT+d4YQ0DAJR5JcOqP58?=
 =?us-ascii?Q?H5o5/eLW0i9VBhz4gR74kY7G1h4l4RvVWE6kFrx+BoXZ18RjbVFdm4QjUB6Y?=
 =?us-ascii?Q?7CggE39tes03Bpnx1yYhC5/KuoM5zdiWSKHrlu81TQjrFdTUMcgW8GbsYSXg?=
 =?us-ascii?Q?G7ymkX7VJ2b0jmvbLuQTL2xbWRaEW8sMHK8pmjxxtO8H32EQZKEAYcExHJSs?=
 =?us-ascii?Q?tNGk4q5vAc4MPQev4YJiUqNH1oszZ8ASfu1GpAK+1XHQ6BhWSDgYhCgC0yo+?=
 =?us-ascii?Q?Lnb0M92lQ0W78fMBdVTD52j32IQqIeaeNj+egDiXHCaBuWbLODgEYRttpy4B?=
 =?us-ascii?Q?KiYtOMD36h+AWm17//UjHo9Uk0CZg0SR95FhOiAGzHKVgZDeXVZCWUjk8Ie5?=
 =?us-ascii?Q?+RVox1Z4RLa3wssrpYwsJqn+V2u4fBoKgiTh4OFSxZRc8F6B2yGEZxUxfs+Y?=
 =?us-ascii?Q?dORYbbLtd1mI6HYlUVqJyOdIMPvhv2tUFWu3CtgTLRRtul3WYfbHTortATQL?=
 =?us-ascii?Q?1H7b5KI/TpjRQNGKageG4xk/AeL0JscPmAG5WOsRABXh0GO8PUFDA1x/hH+7?=
 =?us-ascii?Q?HDVliWjwQt5CpTKTtuPkDgYtggfjEuw3aH5ElYtwpJLM9DLaDB7dTwEOR2gM?=
 =?us-ascii?Q?rW34VAund9QcS/idQYez4CVNoxIT1JzpmxyP5bCkok7+S/nnCMX7wdvwyAjw?=
 =?us-ascii?Q?MMBPij3FEe2lcKtD6DpKQANHcFZjqNeLibW+Xmc/iPhGFWaW8cAzbkcrzKJn?=
 =?us-ascii?Q?7T+sYgOSNHlx90y9Cum7zEqmgzb8A9aeBncAR7FY+zihv8NYAO2Wuwh9QlSL?=
 =?us-ascii?Q?OhcZWJI1GA=3D=3D?=
X-Exchange-RoutingPolicyChecked: bTEYNwLSbyTs6kZRA5uuR2BRtKL0XS3IwPt10T4YHsP5nqiB1b7gjiOQB8Qpu966R1pL2EZoZ2pqGxiWdBExt5c6xhQnlUmcpkum55PgRZ+mutZB5Ht/h8H/LH7t5+/pJak88+MuE79niccdqogI4hMkPkOktsTZHvECG1KAQt/mnBhmAvRw4NjXYVspNIyIv/v+foBws1wJlhEEvBuCXun+iDTuGNwm01ucccRCjL9I38/5KYDYPJJNEHyQN4KDZAOfIy1DE585cq3X3sW4Ac7puV/1mdQCC5JyIAWFpE0gZm/DH8BLkJA3di+0QWFTVq9FtRGXmDlaHuoanShSxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d3ab0ba-7eb1-4824-52f2-08df50ecc4d5
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:23:15.6794 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wRlb94cYLloLFkOLvd7dIead0eIO8Y3C57PYzNSlSnSO7P/w2HN1WFQkj2bwuL7GW/fV/5CEc4ye8MBn5lB0Ng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9748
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xe3p platforms with Wa_16029281913 need MI_SEMAPHORE_WAIT_64 instead of
MI_SEMAPHORE_WAIT, and the two can't be mixed on the same device. The
kernel uses the 64-bit version on Xe3p_LPG from B0 when the media GT is
Xe3p_LPM from B0 or Xe3p_HPM, and the UMDs follow the same rule.

There is no uAPI for it, so add xe_has_sem64() with the same rule, based
on the GMD_ID versions from the GT list query. Also add
xe_emit_semaphore_wait(), which emits either the legacy command, the same
dwords as today, or the 64-bit one with a 32-bit compare.

v2 (Rodrigo+LLM):
 - Check for B0 on Xe3p_LPM too, as the kernel does (Tilak).

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 include/intel_gpu_commands.h |  4 ++++
 lib/xe/xe_query.c            | 41 +++++++++++++++++++++++++++++++++
 lib/xe/xe_query.h            |  1 +
 lib/xe/xe_util.c             | 44 ++++++++++++++++++++++++++++++++++++
 lib/xe/xe_util.h             |  3 +++
 5 files changed, 93 insertions(+)

diff --git a/include/intel_gpu_commands.h b/include/intel_gpu_commands.h
index 1998db479..ad0dd9687 100644
--- a/include/intel_gpu_commands.h
+++ b/include/intel_gpu_commands.h
@@ -132,6 +132,10 @@
 #define   MI_SEMAPHORE_SAD_NEQ_SDD	(5 << 12)
 #define   MI_SEMAPHORE_TOKEN_MASK	REG_GENMASK(9, 5)
 #define   MI_SEMAPHORE_TOKEN_SHIFT	5
+#define MI_SEMAPHORE_WAIT_64	MI_INSTR(0x3b, 5) /* Xe3p+, poll mode only */
+#define   MI_SEMAPHORE_64_INTERRUPT		(1 << 20)
+#define   MI_SEMAPHORE_64_32BIT_COMPARE		(1 << 19)
+#define   MI_SEMAPHORE_64_INHIBIT_CTX_SWITCH	(1 << 15)
 #define MI_STORE_DATA_IMM	MI_INSTR(0x20, 0)
 #define MI_STORE_DWORD_IMM	MI_INSTR(0x20, 1)
 #define MI_STORE_DWORD_IMM_GEN4	MI_INSTR(0x20, 2)
diff --git a/lib/xe/xe_query.c b/lib/xe/xe_query.c
index 2566d02fc..7a930f57e 100644
--- a/lib/xe/xe_query.c
+++ b/lib/xe/xe_query.c
@@ -1035,6 +1035,47 @@ bool xe_has_media_gt(int fd)
 	return false;
 }
 
+static bool xe_gt_has_sem64(const struct drm_xe_gt *gt)
+{
+	uint32_t ver = gt->ip_ver_major * 100 + gt->ip_ver_minor;
+
+	switch (gt->type) {
+	case DRM_XE_QUERY_GT_TYPE_MAIN:
+		/* Xe3p_LPG from B0 (GMD_ID revid 4) */
+		return ver == 3510 && gt->ip_ver_rev >= 4;
+	case DRM_XE_QUERY_GT_TYPE_MEDIA:
+		/* Xe3p_LPM from B0 (GMD_ID revid 4), and Xe3p_HPM */
+		return (ver == 3500 && gt->ip_ver_rev >= 4) || ver == 3503;
+	default:
+		return false;
+	}
+}
+
+/**
+ * xe_has_sem64:
+ * @fd: xe device fd
+ *
+ * Returns true if batches on device @fd must use MI_SEMAPHORE_WAIT_64
+ * instead of MI_SEMAPHORE_WAIT. The two can't be mixed on the same device,
+ * and the kernel uses the 64-bit version only when both the main and the
+ * media GT support it, so follow the same rule.
+ */
+bool xe_has_sem64(int fd)
+{
+	struct xe_device *xe_dev = xe_device_get(fd);
+
+	igt_assert(xe_dev);
+
+	if (!xe_dev->gt_list->num_gt)
+		return false;
+
+	for (int i = 0; i < xe_dev->gt_list->num_gt; i++)
+		if (!xe_gt_has_sem64(&xe_dev->gt_list->gt_list[i]))
+			return false;
+
+	return true;
+}
+
 /**
  * xe_gt_type:
  * @fd: xe device fd
diff --git a/lib/xe/xe_query.h b/lib/xe/xe_query.h
index c50df0e34..3f5cc1bf1 100644
--- a/lib/xe/xe_query.h
+++ b/lib/xe/xe_query.h
@@ -176,6 +176,7 @@ const char *xe_engine_class_short_string(uint32_t engine_class);
 bool xe_has_engine_class(int fd, uint16_t engine_class);
 struct drm_xe_engine *xe_find_engine_by_class(int fd, uint16_t engine_class);
 bool xe_has_media_gt(int fd);
+bool xe_has_sem64(int fd);
 uint16_t xe_gt_type(int fd, int gt);
 bool xe_is_media_gt(int fd, int gt);
 bool xe_is_main_gt(int fd, int gt);
diff --git a/lib/xe/xe_util.c b/lib/xe/xe_util.c
index 6246841e6..93bef6fe0 100644
--- a/lib/xe/xe_util.c
+++ b/lib/xe/xe_util.c
@@ -360,3 +360,47 @@ void xe_fast_copy(int fd,
 	put_ahnd(ahnd);
 	intel_ctx_destroy(fd, ctx);
 }
+
+/**
+ * xe_emit_semaphore_wait:
+ * @cs: batch buffer pointer to write to
+ * @sem64: emit MI_SEMAPHORE_WAIT_64, see xe_has_sem64()
+ * @flags: MI_SEMAPHORE_SAD_* compare operation, optionally with
+ *	   MI_SEMAPHORE_QUEUE_SWITCH_MODE
+ * @token: emit the token dword in the legacy MI_SEMAPHORE_WAIT
+ * @data: 32-bit value to compare with
+ * @addr: ppGTT address of the semaphore
+ *
+ * Emits a semaphore wait in poll mode. The legacy MI_SEMAPHORE_WAIT is used
+ * unless @sem64 is set, in which case MI_SEMAPHORE_WAIT_64 does a 32-bit
+ * compare.
+ *
+ * Returns: the number of dwords written.
+ */
+int xe_emit_semaphore_wait(uint32_t *cs, bool sem64, uint32_t flags, bool token,
+			   uint32_t data, uint64_t addr)
+{
+	int i = 0;
+
+	if (sem64) {
+		cs[i++] = MI_SEMAPHORE_WAIT_64 | MI_SEMAPHORE_64_INTERRUPT |
+			  MI_SEMAPHORE_64_32BIT_COMPARE |
+			  MI_SEMAPHORE_64_INHIBIT_CTX_SWITCH | flags;
+		cs[i++] = data;
+		cs[i++] = 0;
+		cs[i++] = lower_32_bits(addr);
+		cs[i++] = upper_32_bits(addr);
+		cs[i++] = 0;
+		cs[i++] = 0;
+	} else {
+		cs[i++] = (token ? MI_SEMAPHORE_WAIT_TOKEN : MI_SEMAPHORE_WAIT) |
+			  MI_SEMAPHORE_POLL | flags;
+		cs[i++] = data;
+		cs[i++] = lower_32_bits(addr);
+		cs[i++] = upper_32_bits(addr);
+		if (token)
+			cs[i++] = 0;
+	}
+
+	return i;
+}
diff --git a/lib/xe/xe_util.h b/lib/xe/xe_util.h
index 8dcfd2fb7..d4e5e8b03 100644
--- a/lib/xe/xe_util.h
+++ b/lib/xe/xe_util.h
@@ -59,4 +59,7 @@ static inline uint64_t xe_canonical_va(int fd, uint64_t offset) {
 	return sign_extend64(offset, xe_va_bits(fd) - 1);
 }
 
+int xe_emit_semaphore_wait(uint32_t *cs, bool sem64, uint32_t flags, bool token,
+			   uint32_t data, uint64_t addr);
+
 #endif /* XE_UTIL_H */
-- 
2.56.0

