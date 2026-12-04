Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104F3606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 19:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SdqeieUP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCD3D10E863;
	Fri,  4 Dec 2026 19:01:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E590710EC57
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 19:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796410905; x=1827946905;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=Frd2HvSN8bZ1AIk73bJ0ZjgYHRG37tWIuadYG/mP5GY=;
 b=SdqeieUPImK11mKheH/1egI2cVZj7QSNCeXVUewfWjrAP//cBFPJ4nVA
 mX4QD+NoB7TqnTpV6Wu8T7n41eOpUZAPgXktxwyJuwJw6Ds8i5oTjpwIi
 UV+KBcos3gwXXi0EHtvX4xd+/xXWsJpc73MyK5M1JxDyZtqCi1t6xGZ5W
 C5shK7yo97qcGNsTQj7B9zlnfsmXSqS/nyY0OJbbmfVbAGcOMO5RSGBbZ
 katT5UQaepw/iXjmrIUlMR03YAV3NegqzTwZwtL9qqe3PKPv+ZVrSwFNI
 vnmJISt8q0IhUu+Hrv2PSbUsQFqkluejD+Pg1Lz5l2/rwLbHJ+a3FWpUN w==;
X-CSE-ConnectionGUID: qizn1WAYQqCYdpGXGW3e8w==
X-CSE-MsgGUID: MYY1GB/nQDOlx0tEEoVw0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5409692"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5409692"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:01:44 -0800
X-CSE-ConnectionGUID: lBurlMh0T3WpxJuVUi7VtA==
X-CSE-MsgGUID: +g3/MYLuS4GXQXqMGOW7Zw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15789986"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:01:44 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:01:44 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 11:01:44 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.20) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:01:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SG2Z0enn+Oo2FZHVOqxsaOH12Tyynpy3Br3hmnrwcFjChTZUKWZ9kL63DRKQP2nv1DbLNyWbEymq8ox8/fHcFvoG32wmZM7OMWyDqJthOIcRI9pNxEnKrAZ7QUyCorpniNxbr+jjEH4vX1vf8M+A23LF8J50Inlh/rCDedijzuGP9ak1ey1nSdTqT2kD2kNlJgfYKNFWHomQ6n2+7GLRuV6dkETS6164Vgn9lgTLewmXHgKH8wDkn/KyCEGpFc259lmKEZ+oihj6eRgpo79IhrxRAPVtvJLBk1h0hauO/lmtcu9iM20BvMrA5kr3vw6SAd8a9rLMWpJ0HDyN2YMHzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Frd2HvSN8bZ1AIk73bJ0ZjgYHRG37tWIuadYG/mP5GY=;
 b=Heb4an0qrtIrL/7K3Jeg+xlMtbvYv+ZPENbwt77s8omheSt4pFezz+jM8onmgD2txGzRP+NXFifbvWj+kDoF1+6kbwIrd+aqY4JHjdGUavSEX1Du7nBGJeTGUGHtIkBIWNzwJCELi5byHEyfDTdxG+qL0cFgV1aVdxNGQ24RuWL0n5TpVxpQToQV0jpj9XLeO11OK0NLNtS9WtpqAE493jYXqdsOZU84pI5Xcz3azd/Lis2fLy6dpRZW2/b6wDR0OCvJnegId3EnI1py8emVzXaYQrboHXN9cSbm8CruF7OEsN5R0pY5MSU2TrE4W9L6SyK4RwaiVPxwDCyd07B4Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CO1PR11MB4771.namprd11.prod.outlook.com (2603:10b6:303:9f::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Fri, 4 Dec 2026 19:01:36 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:01:36 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Rodrigo Vivi <rodrigo.vivi@intel.com>, Carl Zhang <carl.zhang@intel.com>, 
 Tony Ye <tony.ye@intel.com>, Matthew Brost <matthew.brost@intel.com>,
 "Matthew Auld" <matthew.auld@intel.com>, Matt Roper
 <matthew.d.roper@intel.com>, Gustavo Sousa <gustavo.sousa@intel.com>, Michal
 Wajdeczko <michal.wajdeczko@intel.com>
Subject: [PATCH] drm/xe: Order video decode engines even physical instances
 first
Date: Fri,  4 Dec 2026 14:01:31 -0500
Message-ID: <20261204190130.937235-2-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0280.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::15) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CO1PR11MB4771:EE_
X-MS-Office365-Filtering-Correlation-Id: 72a52835-3f71-4238-f402-08df523904bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261009223027099003|18002099003|261026140227099003|56012099006|261022105027099003|261021121427099003|261102123227099003|261028144727099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: NyOdVG9q2mqaWYIXlE5u/gE8J5Gps24vvxcd9laY7EH38w/eydOJUWb55LnSh7OqNWOLs5f0fKpAvvsB0CMEdoavkQNnh2DNzqS8XZ+0Zawgy7w4uNbMZ9sxSMOx9H4so11Apqh1C63zrXMkSVWwND672G3u0AJ6W8kMmx9P9+LiDCRzDvJfnhHhemQRMdDaDehQmAlT8UgXn3xueh/dpmMgyIGxS8+t3PK5KRINv9ZIkBSrhUiWG3puLisujoYQ2pRbgbMdL6qbutpC9lx4wMbpBeQtOX538itVxNXfyS6GMFJvXpOloy/0TXFLunDkn6x9zV4+qRZX2D8q0TN1pUuRw/dcwcp1NdQ7VYlWJZmDV1YzWk7JkYrUcN+QAVTUVz4IqS9GR0Kl4IhtbMDSziYyfebyi0psw0cCkRsTr6iVFqMy3Yvb0EaD+fsraK7dT5wx4ML9anzugmVap2HLAJrYmZ4wNgEm6WE1K9XmBFNI8FoYpAkRUJ6N19RFzpraCvA93q2BMi2/ayB3/TcjPaZv5iJdP1J2KlfxqnXvp00Kj5H+6VYal5g/9sSmxV7rXQB0axuI+xNtueR9qX2qW+xs4ikNlAjiLlGxngZYakmkAxdmsDjjU0Jh+jgpPCfI9RYXSh5dd+jad4fz3iBTgIeFmmWq8WnDKvZP19kBHAs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(261026140227099003)(56012099006)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?b4PKF7IOVmxs1aytCPC9aFgXG4pMu2ebUtnWHj3a1IJ2Lu9SWy41nw4cUfWm?=
 =?us-ascii?Q?LJ4InSlWcGixYllL/U/YpA69jgjHKq4s67TqTXQ/lF4Y89hyBv71xQQbr/s3?=
 =?us-ascii?Q?c46DvMj34YALwOBIcIgi8QPfqiBBeQFVtuIMzX7bsxMUB43tr+GXfzEjWdtt?=
 =?us-ascii?Q?qzAO5feykj9vyIx4+UiTji15HdGDcTgpUIBWpdvXCtJPPjWc/++kgEy6JoYN?=
 =?us-ascii?Q?xNbW2GzEkW74+25Vbel/haZXDVt7eD787SofkasczOR77zvjqd4/WMOvr40s?=
 =?us-ascii?Q?HT1jIvnrc/x6dwf7o86Pxj7lYcU7ZSFYIp9brOGeFkIlDl2ymPZR09QOyBN7?=
 =?us-ascii?Q?KCbVh2WMiFgR3yvCWZAvRU2CDNrqZIJ/C1Mo9Sere/L89r0RetxYsMyRJzxd?=
 =?us-ascii?Q?JjDlQI8WOJaZg7keW8uzIIs4F0PQE4R0RbXarggCnxOHXh2Mfn7TRXt6x1c9?=
 =?us-ascii?Q?qMwvP14LFI+9tl20IT60namZORJb1M5rwmLiGuF/gsyjjlyQ9W+ggAQxOjdF?=
 =?us-ascii?Q?3/Pjjof/65h6oRBZY2FipfFbKSPHh0IKD3r9qq7ztOt29kcqAnU54f8w5k+3?=
 =?us-ascii?Q?iI7EY17ybGFFPpMiNT/CKlxGMRgHPrBpQ72t4orxNwZLap569NZdMx0/p/s8?=
 =?us-ascii?Q?HMK/iXH/Sf4dk8yFojSuZ4pjRGUkaKejymXppUxin5076FQ17qax7E0gnLBJ?=
 =?us-ascii?Q?J29W6TfYlZ6x38Ix/BptTuXFsCi4lGTo2D/KjOYsv+vBfuGbPlIdjUsDF80T?=
 =?us-ascii?Q?lh8EAMbXLm5ypiA7Jn4g24E+AQtqaNZTiFBz18t2kb5HLYKWgfVPOZmAR/m0?=
 =?us-ascii?Q?B9PzBj4G8DbJxfVTDyE2tgigqoKZ8vywbjRHFolqpEgvOHLnHO2T49zIy28M?=
 =?us-ascii?Q?AujYAgall9jTuGzue4+YVAZ3M5Z9vwgY8Pp56zEtOFoSuFHF4W5agTzZdkpp?=
 =?us-ascii?Q?nNlDeBEW095lwDb2CV1fyZd3AM0oZ2KSAdUUgDpzSeV2kUSD7Gds68h0OYmE?=
 =?us-ascii?Q?FnIRPwYh5DcXTisC0mLOZAufyBMGMw82dIouLqOl8B/AhD+IdiJqKoVv3ZwY?=
 =?us-ascii?Q?Pv25UFdYgSfzk8KytyEvRwYDg+2K2yzWDxvlEOHyu1Zc2WRKN9/fQg9tThyJ?=
 =?us-ascii?Q?H+LB7jWp6ZVENdXWTRwPO7qmKgVkOpWlEvNvbBbHri1UVblfVgquU5an/1y+?=
 =?us-ascii?Q?irLyJYl+n/cMBAVRWYaw7Y4I0xBnqa1aqqOSqlqyAkRQES5SSGq2P1c9/CTY?=
 =?us-ascii?Q?xykfvzSXE9Im8oKt/AhMz0j5JxbqDHY6cStomQ8TSe29DGK5znq7Ee2mL6EO?=
 =?us-ascii?Q?F4kbbRWwkpPPgER3Igph7/NEBO2CKuue6JEquGkOubDrH4Wc9jj4ezmPdatY?=
 =?us-ascii?Q?KCwQ37RjjmZZai38ByJpcej+MJke5r5LzY2PPMXxBgV73oaWhb8FxuCWF0zM?=
 =?us-ascii?Q?LXSA6hAN9w+LDeh4yAUUznYZGi+vE0IXNLId/maR6cmZF6Zb7u3sDhztR8l6?=
 =?us-ascii?Q?hFCoxctcw604W3VvdFJJtBMePli04Td4YCMr8S1R5r2iWg6n4MUwMjHriBnP?=
 =?us-ascii?Q?BBaHHujXCKGOce7NypJip61PGuckcG7UIAp/C5sPZ1t+wA7Jl4saMK4bStJG?=
 =?us-ascii?Q?MGUpaTHZ+Uw1YdM/+UovYCwvMbw2zBYHSM6/tJWymXS1/wKGeebfElNnJAKU?=
 =?us-ascii?Q?ZRJnDfcYDiPL4hcwDtXyKw+MvWuGEqalBfhs0Gt1Av+uSuwNgfGWc7dMW7Mt?=
 =?us-ascii?Q?N9Xd7hr4oQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: VeD2PuBD8wAQWTxOm4duvrSQfxUwkvYSwl3aL8uksCgUanwlbyfYPT/c3uWBI/XZAOEMDVrEIQ7T70laOIuREcEV/pUQj7VzkizAHwJmT56UwFaB+/s7KHO99D+LFjyB4I5C85fj4YGP6JF7kpTlYp1Hb69o90AAfJ45zG0EbebitlW2xusn3FcbkobmVBYD0YDgccME9pVrn4EjnvEKXg8yscbQmHX+6x24icmxNeMGptebQLckBSHRhCYFyyFssZ/OuWjezGZ9qLSs27QDymD/M+iJfPjd7B7OIX1PP2yUj3uuFwnYlZPgyt5Xuzy50+EDzGbJn0HpIJQPpxNjiw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 72a52835-3f71-4238-f402-08df523904bf
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:01:35.9255 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +IBIrdhR+FyMe/bcandt+LqKbujChi4u5BHuBSWR7Rq+qN4rqIwYlJUkcdU7CXU4U+pUeuOzQJYMIyj3By1xoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4771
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Video decode engines share some units in pairs (VCS0/VCS1, VCS2/VCS3,
...), and only engines from different pairs can decode the same frame
together. GuC requires the engines of a parallel exec queue to be
logically contiguous, but logical instances are assigned in physical
order. So on a part with VCS0, VCS1 and VCS2, the valid pair VCS0+VCS2
can't be used, and the logically contiguous VCS0+VCS1 is not useful.

Number the even physical instances first, then the odd ones, like i915
does (setup_logical_ids()) and like Windows. With VCS0/1/2, logical
0/1/2 map to physical 0/2/1, so both logical pairs are on different
units.

This changes the logical numbering of video decode engines on some parts,
but the logical order was never part of the uAPI and already changes with
fusing. On DG2 it also restores the order i915 always used there.

Cc: Carl Zhang <carl.zhang@intel.com>
Cc: Tony Ye <tony.ye@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matt Roper <matthew.d.roper@intel.com>
Cc: Gustavo Sousa <gustavo.sousa@intel.com>
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hw_engine.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index 959661ecb1a2..010e87cf5f4d 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -742,6 +742,27 @@ static int hw_engine_init(struct xe_gt *gt, struct xe_hw_engine *hwe,
 	return err;
 }
 
+/*
+ * Video decode engines share some units in pairs (VCS0/VCS1, VCS2/VCS3, ...),
+ * and only engines from different pairs can work together on the same frame.
+ * GuC requires the engines of a parallel exec queue to be logically
+ * contiguous, so number the even physical instances first, then the odd ones.
+ * This way logically adjacent engines are on different pairs.
+ */
+static void hw_engine_setup_vcs_logical_order(struct xe_gt *gt)
+{
+	static const u8 order[] = { 0, 2, 4, 6, 1, 3, 5, 7 };
+	int logical_instance = 0;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(order); i++) {
+		struct xe_hw_engine *hwe = &gt->hw_engines[XE_HW_ENGINE_VCS0 + order[i]];
+
+		if (xe_hw_engine_is_valid(hwe))
+			hwe->logical_instance = logical_instance++;
+	}
+}
+
 static int hw_engine_setup_logical_and_paging_mapping(struct xe_gt *gt)
 {
 	struct xe_device *xe = gt_to_xe(gt);
@@ -799,6 +820,11 @@ static int hw_engine_setup_logical_and_paging_mapping(struct xe_gt *gt)
 	for (class = 0; class < XE_ENGINE_CLASS_MAX; ++class) {
 		int logical_instance = 0;
 
+		if (class == XE_ENGINE_CLASS_VIDEO_DECODE) {
+			hw_engine_setup_vcs_logical_order(gt);
+			continue;
+		}
+
 		for_each_hw_engine(hwe, gt, id) {
 			if (hwe->class == class) {
 				hwe->logical_instance = logical_instance++;
-- 
2.56.0

