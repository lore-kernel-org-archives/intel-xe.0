Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91B5606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gjQpjUnT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FC5410F3CF;
	Tue, 15 Dec 2026 03:36:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 458F510F3CF
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305767; x=1828841767;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=+1tdGQuvJw8rIX0qSMSuBgW32FUjhwyUbB8YZ5IRegQ=;
 b=gjQpjUnTMEaurqrF21Bn0Elqu7lTVCo90LFQJlESpF7WNaO4pdT2PYWC
 gJvnJFED+s7KpCmxAP+RIc+4YN9/0mQw+/lAOQqhNGceJdFUENvn7HA6u
 csx6WiKXNWr8gZNCWj3zLhSpIOjNk5SJMED662nkmbZevV7CtdhBjD7Fh
 exI/yeLmmgHGEXBxH2nbT+ZTirDLHsQeD0F+zAa5RLTMSycgKHV8ZWOyR
 XsrBD5gt8FpiVED/XSNXBggiX2f/gfDO7S+acQUGn3XlNFPGqqgdcJf8e
 taB0M89Olz5ahDep3xKOdCPCQBC1gdCRtxjdmXD+o4AdWnH0nEMXJ8Bgl A==;
X-CSE-ConnectionGUID: mJM5T5cLS4ujxZj7+0mooA==
X-CSE-MsgGUID: CDla7DILQHSyKjDC2LQUVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6296412"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6296412"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:06 -0800
X-CSE-ConnectionGUID: VUXX5RzkRsmVLefOgUalgA==
X-CSE-MsgGUID: fFxRFuQKQ8WcJPudMv6uiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16760882"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:06 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:05 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:36:05 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.67) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xtaSABd++3JAyvX59e2V3BaUjdmuQU9ddDuOPp76tlVHS/OUXjkjcN81k9cf2uvQjypXct42+x0kpQ2p0uEZG/fkOtCJVKQjPYBAaWZUsGFG+jjM+Zcgc+e9S1pjizAig78Gd60MUlTSOIHFpMexo5B86s5QrvEzzZD1KJTtGKOMnXWM8/cwd0VmWUOpLbhpf5/bCTLDFMcyCr8OmaYGPHl+DRNIOqdHQkPQVipN7HJP4nLAc6UgfC6ZXcecIR2EY3JLTdiiNdwTfrcCkEAOph5FrIMwM0SZaaPEmBxFWz/7O8fLD82VE505+MvMjv7GO36toqyJH41Cr9cOn53GAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+1tdGQuvJw8rIX0qSMSuBgW32FUjhwyUbB8YZ5IRegQ=;
 b=FBnHtv9FsedFtm4OC5/HRcVWJHbhpr2hVyEDABhcqKIOJlSO4KK6cN4NuWHgZyCzK4NKl2mST48As0pmhvW7RJgn3kQ9WGaq+mCcaYtvrmPywbulTwGH6ZjEf+j4D1MpnghHYPUU17PhhFrd6Qgn/QVh2BxwXGaErPOT/zIM0Tefql0Xi/0f5Gyh49SsKQ9JLdlavIU7BKXYKKW+bC/wh2i38z32WjTvFDQMOgV6RHuxFiBKa6eS0tIIowc/Q/yeyoHUbQgIyAyCCWd4IEsd+hAz42lrgS5EcYcxINNpnkIJemdHOcQg9f4DrP5u4UVxTW0G77xJQI5Oxzmn53egQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:36:03 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:36:03 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 10/14] drm/xe/pcode: Read the pcode version as a PMT sample
Date: Mon, 14 Dec 2026 22:35:43 -0500
Message-ID: <20261215033532.2970763-26-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR07CA0105.namprd07.prod.outlook.com
 (2603:10b6:a03:60::41) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d6c98c9-3b42-4a63-2dc5-08df5a5c8b22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261021135927099003|261022105027099003|261021133027099003|261021123027099003|261022113327099003|261022115727099003|261021130227099003|261021121427099003|261026140227099003|261026121527099003|261026130827099003|261022075727099003|261026135527099003|11063799006;
X-Microsoft-Antispam-Message-Info: 9NDQbnRaS7SOpJZnHev4vyutwe/EHsGHW6TSay3r3r7b2YXPi9UI4yWgCYB+K6SxxEZ1NM2FGmEP0KBSgkSZWwGy4BJpkJeChyIWhC3qzVx2BbLbwM7pjQIUHyM/v0E7SkEz46tDyUNDFG3NMTd60FIP8BZH3YiktW1pSgaNHKbPTRhgYoX+bZa7TRorFZEtqvj1qqO4xrwtpLwgvNiOVYT9GJzRPnYkIdmSCkzKz6qHuSVA1i7PoldpV2quuSzGTTMp6ANF8rQ0XRZLT+lrHGimJ9CfrD1n65+coxFNG7cxw324u2da2QoL/Fq+fcVuM+H33Pa5GMcyAius42JDhP/wH6FAa4gwUX27xi0tDJt6nS9MfbAWE0J6O7Xn+aewQNIRLr2U56whBBHBLmJFcz3dTfXgnrxfD1BUNT61r8mJ2mNjYaTWy8O+DqxUZ/xN9eFT1IF9ArjjaIvKOUNsYcgXrjYDCIm53z/dHfhs0XgrH18YG21r7EoT8ohQdkT2EhF02j1PcFLF7qhv5HkYjRUmW7QSB7CYWiWE9uO4JvtJAVqUfKSF/hLYCA9JZQMPp1VoLF5MOtzPNPDFcZoDWpQB0TBahBBZQ9DXOlQWlfcyP9vUeKfj9s6ePt9XfaezR0HqMFbOKpKC+tqd31pHY75tyAA4PbglvcZmUfqZehI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261021135927099003)(261022105027099003)(261021133027099003)(261021123027099003)(261022113327099003)(261022115727099003)(261021130227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261026130827099003)(261022075727099003)(261026135527099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DyGspWjyHWcSjlJ+hHvvJ0xSjGBIEvql1SaLTIGt/bvc2cddQKSUWk3X9K1h?=
 =?us-ascii?Q?XseiON7h5IJ47ioxrnyCuk8pSvNqM5fJoXwVbCpTc41sspEVTllcTpn4b/aD?=
 =?us-ascii?Q?T+tz8nVhrg9chiIb2RZ8t843fHjxjmMjeQ1r9C/MLu03vBwcwMlvDazPAwYQ?=
 =?us-ascii?Q?hz99bLLXir9mBwTUaObHl90KrZrLXHGbCyZskjHJIBlRAmHCTs/wBWMmqHn+?=
 =?us-ascii?Q?V7YcaNKkj8TfIYOMiSCvgu0rUrxBD5QLASHesb6Wfv41dGHEp2vp7hbmZh9k?=
 =?us-ascii?Q?p2LaIOITsM8GFY8YPBFkGmukI7M7vmCl+nnqg2YZBeh7snAcyWRly3XkFsOw?=
 =?us-ascii?Q?fzpc/t2CnUjxFgg8GXSnCBbd9CTU9oxz0nfn6dHeTdetTJ2UKBXHztKtvecz?=
 =?us-ascii?Q?dYsMa3Ts5Wi4nzIF1qBj1+p/mNblEL8DU1SANTmAnDYBOYPIQUmL/uR0cW56?=
 =?us-ascii?Q?LGOz6GVRmPJilk4c5tuJWdceFZVvHxvuz7/9Yy8zrpjDF5LgtFsJQNItsAQ4?=
 =?us-ascii?Q?MwGHt6FMwLc4LV0X5pJHnzY/FzkdbUqUOM+YFNrLaO/PO4UHwfI2y5cfxNMo?=
 =?us-ascii?Q?s/sIHajFUQ3aYrI9jsjdWmhHIl+VrJRTDJQlka0w0O7yAPewWiuhp6xwlQLb?=
 =?us-ascii?Q?6yBl8W6F2fGJqlkLOviE3BtJdoNJdBmcdCNNqvwGJhE2nYSl9v41EfQ9WJHS?=
 =?us-ascii?Q?53gqkHwXP4/wRWG33kwU0LgD2hS3pgbBcWmfE5UmwFF4gzjj1rO0yZgPas1i?=
 =?us-ascii?Q?vInGom7H0LEPXfgjDpHQiTxxdgtM7JC1Jx6AWMhXBfLLT+0BmiXiWNHVI11c?=
 =?us-ascii?Q?hNQWb9wq/xoop3DlNm5Ez7k+LWGU1MXJOBN5KtoMgVdeO5QLgAt/LQk8cGNX?=
 =?us-ascii?Q?Qj4DwaKeNAmvBEkzKp/tQEt7mYB20Ex1Lk/5uxMuhoCq3t0mtwgnVQtY/jb4?=
 =?us-ascii?Q?2aMKfQJ2i6hhaaCi5jyyxuIFF2wcjhn6MvrDsi25xEJr+AqLzEApnbTBiLXB?=
 =?us-ascii?Q?uIxmNsM2JD8jY7wTl0uniuike3dc9SiJP80aDfE57jlxq9Q6HysIEvb9wGOM?=
 =?us-ascii?Q?dNDMuzsnK2xCzd9tPEsO2ah87eLria6ndulv5hpo94FHzBcYKGrf5r2j/E4z?=
 =?us-ascii?Q?aTc+YC4sLpofxGfpm4LGbItxLImENF82Zagxt/z9UHH6+BtTg0cVJ2HrFY9A?=
 =?us-ascii?Q?pKpfr3HXLV0296TgaMcEBi7CnThcDsx5gbrgiDNjTlkwqm5Rn9jjsM/k6HFy?=
 =?us-ascii?Q?97fT+aIz2aNbUmdDP2VES0FrmPqzXC4m3ZUVUJ9HZunIw75nkYshzRa1/0Vs?=
 =?us-ascii?Q?cz9tSEP5ykkVaLRwyYnyyPJb/afgevBmz3RzZl9HyCslERO/SLKoOsw3NmTp?=
 =?us-ascii?Q?TJ8MlhtbIUeCrj3sH3B5GALpIc+s+ZH8X669WuoT4S1Y0CQSXrNw1XA913dv?=
 =?us-ascii?Q?B7Jre8tb4XHUiqpyHOHkFsd1WgsArddZVt0qyJ1sOdBUgFUUQuR6tqHmOgA8?=
 =?us-ascii?Q?GVlset58U8WzJkBLkz84yc4L3/mubz1Ni9+fc0lV03TPqcGm5bAVVIFW8l64?=
 =?us-ascii?Q?rkGH9KW/iOluHNUl9nmRk2ySS+X2V3k9TGwTNRkIG7sxl64n57Epc4lIHId6?=
 =?us-ascii?Q?MKI0qfKZl2MFQ2RwuIvTY/YAdm+SXZB4Ag2USoqEyFUnVZ2zdtnEpY8Dh4LT?=
 =?us-ascii?Q?IBfWLYVRsECZSne2FoDLVgX1zWj8u/ra1FlrLXR1GQfn7b6r7iZkRipbKLaH?=
 =?us-ascii?Q?94Lgf4mFNA=3D=3D?=
X-Exchange-RoutingPolicyChecked: UZTRz2CkhEJsFS2SnAuUV0CCO5Px1fkBbQN7padBebj6wgEw9ctX9johBajCJZD56z7r3gaeZn6y6Ukrcs3ZPGIl6beKPCakTk8nwvdflKj9n3yrkv+jWYQT7IhAylx5QDxlF2LaGcmT+XV7V3AGCQBHn9ZSU/ZpmUllhHbmVvVN3+PS8pvFIaS9VY7VzSArnc251e4rCkZw3C0rs/O8T5ijIP3yg/tYsI36ayTB9tdx5CsLErjx81GSOzQCO4G/Gj4MC1nKiO0sP0CknZbUTxzDBSvQRtBng+p7CkfIoSbZ8mB8PBoA1wru2MsYxiQCjmI4DWOSTKTbFfYlafm8iA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d6c98c9-3b42-4a63-2dc5-08df5a5c8b22
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:36:02.9406 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EBqlY7olzp2p/q/6BGUyd/7YWWD8rJlhnogkLnuSfrctC3/CC8MMbeGaFwKjXdhRDyp4scCaDGcMBDUalKix1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6822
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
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
index 61559d0628fa..da4f92c8c47c 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -830,6 +830,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -839,6 +841,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -848,10 +852,14 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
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
index 9f5c0783f1ea..8b87ec959a0e 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -15,6 +15,7 @@ struct xe_device;
  * @XE_PMT_FAN1_PWM: PWM of fan 1
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
+ * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -27,6 +28,7 @@ enum xe_pmt_sample {
 	XE_PMT_FAN1_PWM,
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
+	XE_PMT_PUNIT_VERSION,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

