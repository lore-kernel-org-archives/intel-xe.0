Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58AC606A32D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWpE72Gl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DAC4112FAB;
	Thu, 10 Dec 2026 22:39:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A86D7112FAA
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942352; x=1828478352;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=gQgGCPWLvo+NITjd0l0YxedVxow4PAdOJJ22EkC4wFI=;
 b=UWpE72Gl1cAVbFMvd7OMPkzGX5q+d/eoPlnpbF0faE7eUzv/4ke4/KlU
 uaBl0GHItt2GaJUlXrZp2QEYcgmuLmbqs9YZ74+gwZRR7MseniRyiYVqR
 xtqv9f9H0i7V2gGS52SZ16eiq6do1XRuDF94e33tRTASQpvjZcjRVMSyY
 8Xt3N47UTvzvegpJNm3VKrlfdxIcnWYwnOTPx5wPGHsJfbzv1nnMS7deq
 iGu5eGkzYS3FEA1ZigYuqrJu+R7ZjinQspcRAvyQVt8mT28NDi4qN/iUv
 9ySX8apYBji1d8rNjRxqeFQahuLyzNX4bRmGzUvRRKWljSOiOE62zaB5X g==;
X-CSE-ConnectionGUID: 9HkBPnUgSyazobOX+2n+MQ==
X-CSE-MsgGUID: HLZPBYedSTufccx0YAUviQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5861439"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5861439"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:12 -0800
X-CSE-ConnectionGUID: hPXR4pqzQ/y9i+jdjeD+4g==
X-CSE-MsgGUID: ZfxlzhunScODd/dXedmQHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15659316"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:13 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:12 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:39:12 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.17) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nRzAY6iMuRptzIyTTa2HMkh+RM4UXxPjtHHoobuqdEp/Cb6Lo649gc7Cwfl+8ABzpVZDTDVUY7tu5IXvIvtyWjQnBMGwCcaoVoAWTLysEuLMo9lOtKj/HghcaulU5G/oNfK0hlf12Mwy9a5eHzCzNgaJD2NtULjE573zMgQoAfYvnerFP/0/Z/0d0ipUGtDArRlnYJXtAdpAEdGd+m1yAwpCrMPa2jKPnh2joYJuuT+q/f7fm+MLelzpClVfwVwa6+E0dJZQXMxTuxm6/6ZliNo5XO0Ob0hgHLT7BM+QtFr9uTxBwLyG1S3TQUK9XHumN36I5QvtgRzWXXvZO7ghuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gQgGCPWLvo+NITjd0l0YxedVxow4PAdOJJ22EkC4wFI=;
 b=TDhkOZskcyxqPtYt/FEXorAn1lJ86gIqGcLq9mafUXEa1z2HQTN/bfz89V0d53VKT8Pz9WnhZR9SIePBdDYu3hXA9kHWwFXa2EPa+LJwVxdXHAYc2HMo/Hd9IA75BZ7xbbptDGe4RBMWj+DBLkfzYcXl4lp8sjdCA33/OH1G9wMwZcjjN7w3EddW3to/f03mmc6tiWNYlsfsBmdclrZ2XLvESTy228c92UQDfeatZC8NiEdPzsKBJrM05V9O3E+uGrboODvJivKt2Ui/1IB73CD1tJnw7PEohOuEM2QKLQF/91oSGG2ZAKw/mL0AbB7DiAxRHZISF2vEvJEmhj3cYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:39:07 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:39:07 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 09/13] drm/xe/pcode: Read the pcode version as a PMT sample
Date: Thu, 10 Dec 2026 17:37:43 -0500
Message-ID: <20261210223733.1780862-24-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0342.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::17) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: 48e44563-9829-4df6-1da4-08df570e668e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021135927099003|261026135527099003|261021121427099003|261021133027099003|261009223027099003|261021123027099003|261102123227099003|261021130227099003|10067099003|261022075727099003|261028144727099003|261022115727099003|261026130827099003|261026140227099003|261022113327099003|261022105027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: bqFGat95BKaF5Wbs1qYcx4GCml8yDQuavMWrLWEpIIbjhXUlh/zS1yKKErtkezlYtNzCO7fZyFyh+moA9LqD1Ut5CmVA/CvGJRtPZvgs3qS9Cr9lWVmUhJ2eYNGEouMDsXgt9VKuLB0d9f8SpENO86WuoCB/4vNvPFAJStiEDZNpaoXhVPu+ET6xsOdAlT8LYEEK3gJz54sGVdUws3tBoYuru3Q7+qyzfeZsckl2QuXnRKHM7xF/JheDUBncYpC+tfTyTJRz5jQuNqFje8f2Ge/HxEeAGI6YRPEhnFmC9yMK4Riy39XXTASjvkDLo4kaBmeC9WBpYXGxTM3OMymgaA1KT6WEG4VuGv1Tkg0DA73gkv1bHFXPgzyjFhBqcxBn9h3Xi/DIwJvBZbVUeR2D009CZbdDHD8YIkieDkJFVCySCH4MTBQOG0e/zpuRc/7XtZBCcLx3UZoz2GvKn8KSVe2lDtKXTw7FyJUzECPz0I0R5Hc/4RBb9Vf5wCtJ+BVC/wBPkLo9eU6cB+ClF3p8P642DRHTrDIfCIIVb2/kgKLzh9+AHm2d0cQrSxTpoKtZme9gmEo8XZVmnFn+hL6s/GiSC+K7Zc64Ad3PaebjuPSThH95qjO/8X5tFM9Y39+EDnskHHFxImXfQ3++uiaLTAkodBlzJyNUHI0VhmwNIiQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021135927099003)(261026135527099003)(261021121427099003)(261021133027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021130227099003)(10067099003)(261022075727099003)(261028144727099003)(261022115727099003)(261026130827099003)(261026140227099003)(261022113327099003)(261022105027099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ipUN5zr6NRNCPBBBUdk1ee7oXG/W77WlV0OcOnMtsy3Yt7r1mIY4kwsUuYvw?=
 =?us-ascii?Q?EQzCSNPyGDZMQePOQ4qZ9vlGqn57rKdLJm6vUnmx4qY+9T1Q82W04+/GDJpu?=
 =?us-ascii?Q?2UYjZuhrbFIHJ+lw4KAjGI5V/11vezZ5agDtI11pnvtqh6XEm7ceyXB98GjV?=
 =?us-ascii?Q?yve/r6Qo/kq4l6iJNmsj5pFhXHab/zx7i984v+XkUcgEMro3uj96XqJKPmDv?=
 =?us-ascii?Q?6F2OtF67meNdiNptxiLa80k4hd+2l5RcgZr+nQ2kQSqEwpDb6T1H9t2nrzo9?=
 =?us-ascii?Q?nCbfvJKxRe76spVjzhP66LgArMpwP7fzq8QehkFUrR4E/4S9wovFXtTJt7VN?=
 =?us-ascii?Q?BtpBDLDsh9j9FVQIoE/3KmqZHvHPi+cQSTuAMcyZlAWS6AsKnrQjjiRAwdeG?=
 =?us-ascii?Q?hNfg4yOHpzntMUQh9+lKd575zy2NrZi7qLAD1lRz8MmWD6A+vhHUSumNcpE5?=
 =?us-ascii?Q?7PeGNJ6uQPQscG3FL8LMr968TXs7nOp/mC20s8mU+ZOFid0hchIFqZ3vsw2m?=
 =?us-ascii?Q?UEqYIYNpwj3etF0a6cDdeVRTAO+WkF2JEePCk6eY3ANFMzofJKf9Ha65xNFB?=
 =?us-ascii?Q?5ZqqFu4aIIxHv2QYWuatDVlw0nhnEPHwycRSC0/U9m63NRLBjPwWuvk6K6nM?=
 =?us-ascii?Q?ycbLFrWUfqRYgksYFZfUgr4KUVUrMLHuOMN6qMbY8f4QpwKwjSOv0rRvbOnq?=
 =?us-ascii?Q?XgoN4QKmXwzrKmzqrZZXMQPhdSAKfWnjgtmIgJnizm8Sf4oQYHgXXpHKkUkd?=
 =?us-ascii?Q?5tLfexFOc5N94FTTgGEYA4Gw6/yO8+t+di+5Wi1b3bUu/M4ZCp6oFZ2cWhpZ?=
 =?us-ascii?Q?Vxa3u9pVZrkSiK99RCCKDCl6Yf7T4z5yhYyY/uJKzxoUk8xfnEXy+hDThTTe?=
 =?us-ascii?Q?SD6yHZT9wiwDLx70eNS1/yHxL98FpB7+EciZ6wbwpVxS0X1GRbXhfvvuIUHQ?=
 =?us-ascii?Q?XYsD2N19TeqK55AMLgrC7xGDl6VMEC1VqKdCAy3pQNWQ1rb2KbWcPPmRDW5p?=
 =?us-ascii?Q?KI0/KgZJntmutctDNu0/tbvDGvJpjsKHnL8Bm5i/Pzg+xbo4dDcgVv84nfPD?=
 =?us-ascii?Q?K30JyO/WvqsCYmdM3krfWVJIw+9XqMft2GyB4Ja2JPQg0KY9eNB+7Iaxq1/+?=
 =?us-ascii?Q?3Nyz1g2MwGDW7eiodk2aar+/hvuizYToZx9ZKiS7CSppGOxQymL6cAoIUtCe?=
 =?us-ascii?Q?JCIb4enRY82Z8k97+RmjEb4cUFOdZiyPOKWLE0WxsP5zi2J6qerWQilwr/kY?=
 =?us-ascii?Q?SdqhIbP42C63iqyA0a7z0Z0SUFX45WddaEr111no4322PEgt24TXSrBho6X9?=
 =?us-ascii?Q?epto3/p7XWST3KBDpE3T7SS5S3VEKHZuI18JyMb6U3lh8WLIDm/1gEuLCoxh?=
 =?us-ascii?Q?6WBCJPrdt/TWC8Q0xdqNk1Feb0qrU9wJ+8LbQIcq33Wbm67GOW2SxJ9/3iU5?=
 =?us-ascii?Q?WtOlI2P2EgLs899qGa3m2K35b+u4hKiHmMRW8Pb9c9UJJfJrz9FSt/bLRiYf?=
 =?us-ascii?Q?Gp3jHvsA9kSOgdToso6ixE8oN7DviCV3FUerk/+lUTOzJRND1lMLj4GtIAyZ?=
 =?us-ascii?Q?Os3iDg2UjxRvJ2wERvDVmru1NIpSv1JN7uywus1OEIGl/5gSJMcGvWNZWdAp?=
 =?us-ascii?Q?0GFtJMMLLPWlWkYmhp57Uz46w6w9Mrknp17TsbVmy4HHjN1q2VCRpC9+pYpE?=
 =?us-ascii?Q?5c5d0VCcK1xzsWWXkgRu8ffkHgzhkQNgi2K17YmaSmM41BOckhOHGDqK6OIX?=
 =?us-ascii?Q?TYmPjSD99w=3D=3D?=
X-Exchange-RoutingPolicyChecked: cUl4Cx7e7H87bc42+TX70HmH+pjUKZTSGCojwPVsUfjSVtnp7LU/Ialv3HfYGe+op47pPAYvydVLMmQiqo1QpGJjlbbZhV0AvQdv8g/AF0fQQ16Xmh2Om3iYnYpEgJuYIlYokBGr19BYes8uaHN8e8EB4bldPvApbYfznfKH5arOTHjR6z45xQQCj3AtiounBLZqlNEbd5adQtdK930grJJy0Cq5G9X3s2jka33rZIkprndoUZ0gKYnMZHEFScGPKxcX9lFAWTVUqrBMPAu9vcFxp1QTq2PetuqiaH3Qvl98Mf5clDRuaFybV3jsQp05VnHfVIFmxb4Qgr+wpz0dxw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 48e44563-9829-4df6-1da4-08df570e668e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:39:07.3951 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FAGkD9uR2IeRXysgTH2tg4ZAKEJhPzoJqpQXwqYs6y1kPx6Jo7VEy8liuN6ZHF8/f0cUJo11AgtILuHOvrrqFA==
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

Read the pcode version with xe_pmt_read_sample() instead of reading it at
a fixed offset. Add its definition to the PUNIT GUIDs, as the whole
SampleGroup read today, and remove the fixed offset.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  4 +---
 drivers/gpu/drm/xe/xe_pcode.c    | 17 +++++++----------
 drivers/gpu/drm/xe/xe_vsec.c     |  8 ++++++++
 drivers/gpu/drm/xe/xe_vsec.h     |  2 ++
 4 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 4e6f659150b1..b9e2edb38a50 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -10,9 +10,6 @@
 #define BMG_PMT_BASE_OFFSET		0xDB000
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
-/* PMT telemetry sample offsets, see xe_pmt_read() */
-#define PUNIT_VERSION_OFFSET		0xA0
-
 #define XE_PMT_BASE_OFFSET		0xE0000
 
 #define BMG_TELEMETRY_OFFSET		(SOC_BASE + XE_PMT_BASE_OFFSET)
@@ -20,6 +17,7 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
+/* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
 #define BMG_G2_RESIDENCY_OFFSET		(0x530)
 #define BMG_G6_RESIDENCY_OFFSET		(0x538)
diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index 29abe88ccc0a..9ac8a5c31efc 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -11,7 +11,6 @@
 
 #include <drm/drm_managed.h>
 
-#include "regs/xe_pmt.h"
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_log.h"
@@ -413,21 +412,19 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
  */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
-	u32 record;
-	int ret = 0;
+	u64 val;
+	int ret;
 
-	guard(xe_pm_runtime)(xe);
+	BUILD_BUG_ON(sizeof(*version) != sizeof(val));
 
-	if (xe->info.platform == XE_CRESCENTISLAND)
-		record = XE_PMT_CRI_PUNIT;
-	else
-		record = XE_PMT_BMG_PUNIT;
+	guard(xe_pm_runtime)(xe);
 
-	ret = xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64 *)version, sizeof(*version));
-	if (ret != sizeof(*version)) {
+	ret = xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);
+	if (ret) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
 	}
+	memcpy(version, &val, sizeof(*version));
 	xe_dbg(xe, "pcode version major %u minor %u engg %u\n", version->major,
 	       version->minor, version->engg);
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 290dfc442917..6c8850774a56 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -818,6 +818,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -827,6 +829,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -836,10 +840,14 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 4885a728a46d..f99d6f4a2213 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -16,6 +16,7 @@ struct xe_device;
  * @XE_PMT_FAN1_PWM: PWM of fan 1
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
+ * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -28,6 +29,7 @@ enum xe_pmt_sample {
 	XE_PMT_FAN1_PWM,
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
+	XE_PMT_PUNIT_VERSION,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

