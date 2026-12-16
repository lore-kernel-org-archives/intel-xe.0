Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C34606A338
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D32LDFnE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48B0010EE8E;
	Wed, 16 Dec 2026 18:59:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4399210EE8C
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447561; x=1828983561;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=tDP/tW3Gqzqx9QtTJmmtV1SkA2dr4Vb87CkKci/LDCc=;
 b=D32LDFnEtc+vYD2w8O3eMi+WJybsRgD3wDLKHjOEghNaupqXvHzdvW7u
 3VtIP0OxeZQj1eedlFaEVG2GoxTIb+88yXQObfLLsLY60Iy0IT9MBnhUT
 ejAOHF1NgtnCWzfOsD0TEliHqZrw6qvsZ6tu2eKYLj4PQjiioX7O7xXHj
 RufyypMiF//HIDHuaqX7UDrpSvmBp5uvoq1RDkKLBQQR6ni3CYQYwZmwp
 zkaZYA30ebJhxDwpvLHj2KkNw2Q607oYptoKOctNGu0oZL8aOEFyl/2VD
 lfiTwFwIryNIQ6aAE9+Jnva3JSIYE7R/QQeAkkHJkD4x/TeHhL9J5AbwL w==;
X-CSE-ConnectionGUID: M2Tch1TqTfGKl/x5GGfdSw==
X-CSE-MsgGUID: XjUInrI9Tti87PfFyhtcag==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6552764"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6552764"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:21 -0800
X-CSE-ConnectionGUID: FSOcHDRKS+qzBEUncL1ghg==
X-CSE-MsgGUID: z4ziyvX8T7qMpq7fgCo1/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17216478"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:22 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:20 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:20 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.65) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uw5VNyX9ZZlBG2GdUx+dDah/dXSDO8XUged38KMaU7muT0sQ3Ksjp40QcgeBK/o2rSGXPPk2wnU4hqBSlUWnBZPbtBtWTGwlHm8NoZF7myXZinctZqWaTTn8YyJ6GkhlBA27DRbLLZ1LD5IfyKjvYnW+enKWq+dOZulJWUnY3BWfzYX5QrtqAfuWxt+LsjzTHhTE+AEOgxNqr3cn78FZEebczQ9TUVYikl3SXgFm1XrNOg05gHUH9kbD1d5Kev9DAXyNBDnQJvXfBqbD1Tok7J73TqoxXo0/Hz/BYvkFkaoR72uLLJiTElAB9jrR3dS0wBLZse57MZsWYzFCryWpvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tDP/tW3Gqzqx9QtTJmmtV1SkA2dr4Vb87CkKci/LDCc=;
 b=PAMHIznw+ksLOjIzHTXylFkjszskkSaMZPSMznQqb7n2NjDcfBNP+dCkE+/m57Ky7TqP93MbWdeSQdajBCXVI+0bTSCk/5Mdl0ZfcYi/tNiYHqZKvUkp1Tys0XFAlKxtREcUFwvl1NHzlUHLIfnYY2hNOhSxv6XOWQQeSyos7oX/MrygA7q8Ev2/t+/OiNhh3EKuvvZAw5l7+lriDb0yIyxFYH9k/PmsOE+ApN9Q7iD/S4AZsMxxHKSZCedP6x6x87Ade4L1tMJPKLr5d7tEThpmGhyV38CUPFTl39z/ShOXYkZIJXlvoCqzxjWmk2N/giLay8XpZj6pZSzmVJIe4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB8106.namprd11.prod.outlook.com (2603:10b6:510:255::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 18:59:14 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:14 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 03/15] drm/xe/vsec: Cache the telemetry GUID of each PMT
 record
Date: Wed, 16 Dec 2026 13:58:06 -0500
Message-ID: <20261216185802.1920764-20-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2P221CA0001.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::15) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB8106:EE_
X-MS-Office365-Filtering-Correlation-Id: d100e12e-966a-4a15-940e-08df5ba6a92e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261026121527099003|261021121427099003|261026140227099003|261009223027099003|261022105027099003|261022115727099003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: DUSRn1w+ESLvTIkjIZmG6Vgnvljv20iLzV2dE3cYQFwC5D0H1kVkzdqCC3J2jLxj5py7lbWde4xDX+B8hz4XuClJCQw82LGKXazFmDfIFLFISRKjTuCv28WnpDj3AI11iQ7zLEWlK8RnRzBA/rBZR2cYrlBXIZPaGasWTBNff2Ydr6eGbbnhqPkYv1M8qzzbJShqS9tKyEVpI5z/R3kYXwE1HvrrSVp+k6JF2v5b/8ZnmW8LJVVPOqh0jYC/y9jg8H8bdkhPuUB8qISKs9DKvzgOuR9EvcFr+wn1O4GW2m0h4+uGZf8dKEXciOXEyaHvSfaV270lg+JHXG/Ry0HA1Ejvn/l9wmuzgSUrgbT2uAi7fu2JoQIOvVAuB0GugAt9TOq2TCz3Me+HRdzx04LJ49M+wOApznHy3z5HNI6Gvk4jv+IAUY4RY3D3kvQOPvnaBDqxX/glOKXaG2HosL8iCwgGqJfEGlwOmA7j40KoOD3rNboczyZm7/MaCrdxeqacnwp1JicsVb4uEGwJaPaR6F5/cAVeNzoop1kdCPivpuBGvw2p6DrcftUCsBaSwIR08Fb9OqTPxiSU2l05CQjkWNA/d1gcaJDEOMypBlx1eewl0E8edJ4kFazpYqNyS3m4CUzZfvMWLCtZTX1WClC8WQPjunb+IzQmgj3iA7gE7q4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261026121527099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022115727099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AY6kwiWOKk03c81tQelX8ldT6Y1MNMV9fnc+W5ipHs6rwhGJx282wcsogXSD?=
 =?us-ascii?Q?yAdQ5fSacoyEvBvpGRD6QIFLoCd+Cq7PSC//4x+8hQEPf9oO6eChKBE8Kg+p?=
 =?us-ascii?Q?RFFxysT7b6tBtbmjLbQuRAL9cKfkpGzD526lH3qKhanOBxd7XKlCNnfmBQUw?=
 =?us-ascii?Q?MGqdzQLOScZ461712MuCe/sphjShkDY8tZZxttHI8wWBEQ73Qxc/PQoQrayE?=
 =?us-ascii?Q?dSDqWbUmcLSsqgZY9f4m0XMdOA5FeAttAhswHXi+Tr6qA3Ex0oEf7nDw+JWa?=
 =?us-ascii?Q?mLaCSuoqCLuK4NLii40z9j8h0+G5veEttsUdJp+VkjnU2IZoUBhBW+oCXj1D?=
 =?us-ascii?Q?bitXEnR29vdBvRVPxHtd9JuTn1Mh1gahlnlIWi3AId8Z0QFh5+b0dCM/pVF7?=
 =?us-ascii?Q?w9NnwW7+oYU2COgxY1ohvJnCEl8DM8uXb6Gntau2avLYi30Fh9h3j+Fv7sq3?=
 =?us-ascii?Q?g3hzNiFril5Orn6qPHxLecwU4tjyfaZuC/oI/zQeqsCgjNfyMisoQoUz6EOX?=
 =?us-ascii?Q?Bl3KZnw0cujfz22kzqbQoiPNV/HBeElc3DyRvP6y//XMwCi/yq9qmyKLpFK6?=
 =?us-ascii?Q?i/TEsodf+bqqRVjN90hFDJRR7Bj4hOGF2aRGqVlBE0zD6FXc/XRyp54YsRN3?=
 =?us-ascii?Q?MIciheIX0sMCj7HYV9O3iAJkSJRvfltUgFLvmwoaCQccjj/sg402j6gMWnIk?=
 =?us-ascii?Q?qc72Xck4JsvrzMd8sWojUs1L89VHiJmR1qdDYCM1F1OswTnN5bL6VsXEnXwv?=
 =?us-ascii?Q?PY/TbOHFyFXl+XVcylrt3F74ab5y7IkhviRWDC3Q99JCwLoClUsd8tI5CT10?=
 =?us-ascii?Q?D+YrXHrUw8hDNtAFwlnDztgUtOE5/n7OyMLqR59b7lEdpLOt8Rq9cq4A9R0x?=
 =?us-ascii?Q?LlOZbH91RKWYj6ZbLmWjR6WOO0agehD9Ah4UA7rPIT/YYg+1isawo5OAXjuv?=
 =?us-ascii?Q?eSoN3XjM8Yv1PiuwRD0Esyly8JIAmHGv4PAR0hF7PYPSJYGuyIWDfpv2qtj4?=
 =?us-ascii?Q?PX3V+jM2VrW8IO7aWQfPM02sWJChAkW79zZ6vL/Qx/9XkXOus1LQDHZGSsIK?=
 =?us-ascii?Q?4X2pxwL42Yf4vjSHY/wg1zV4xXDCN2vt32YqE50+P/GiKHYocuti5b5SVWyR?=
 =?us-ascii?Q?7bIvsuMt2VPIwI5tMtTaGOtQaYQnfqKVsZtxdcNVd/4FxwgENcrKw+jaxOMK?=
 =?us-ascii?Q?dthGOEwwlKPSCBhtota+0rWoNhTg/9FdRJTFmxRHjbpVZNFavMV88zLTvBhR?=
 =?us-ascii?Q?2YCAl1M5or6LTyNE1ZC+Pt2VvGpQNeMiURlN6BtilAgJ7qBTHDma4yEPcX2S?=
 =?us-ascii?Q?hQurACgRt6LqugnD8RTM+iGnxmZdWZTKW3Dw1Xq3Y2p4IJhk8MGPiUu//nDk?=
 =?us-ascii?Q?au/iQIWQcvo6ipOlgUQpiXiMTXIzc0h8Fn1Vdz67tAK0QkMKCe6rcqFru2GT?=
 =?us-ascii?Q?AVZtGB8eZypISjWmOakHWwHrV9AH9CWjblCcbegQ7aN7ahsvQEx1kCuPXM/6?=
 =?us-ascii?Q?tmFV0tkuvhAwNKxZhxfyYds/q+kt4N+KCiC9aFVyYpzIL6rXBo+ZSn2ezWYB?=
 =?us-ascii?Q?aIsNOppSinAMnF6nS6/oMfWomNaVogrLiZvDdQ2YXw8vLUi6FAw8ojbPFJc+?=
 =?us-ascii?Q?46tAZpvds7J0f8Y+6kGkTB+vqU6Y5jV9rscHSkc15BQ6Q+0X3afvLYTACn78?=
 =?us-ascii?Q?zj6T72q5+UI6DShawCYsEZpNepldiwdK58W/p3SZlXYcolnvTT7K1T3r07WQ?=
 =?us-ascii?Q?TuB3/vejkg=3D=3D?=
X-Exchange-RoutingPolicyChecked: gDl+945QqywV+NMk8liMPG/bcJJ3CusFn+1B7AXKFdMJoK3RWrXpnt11eNtX/i1ozBFTbwOaTlNyuTzL4iVgJC6d31CbQnsPP/7fR/5UrpbiZk58054daFxeeGDgjJejOPwniaujhK2q7TZ6MNRwowXeG8ZYmpePrl2Eh/3p35Ypk5kywu7Dkd1d3iYXdwkal30YZQeJRJP5+TwET5CY6+YDJ6zm+9tX0ntBqKbde+IYPYOSo1SGfZWsYkD+6qvjVDzp9WCz8MEcZV7Y4er8ez1wyUwrNRAae+7IKYJlx+Zs3RD389rCav95BPsIq7T6Nlg+1ZOQFKSxZ/KCLQJGSw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d100e12e-966a-4a15-940e-08df5ba6a92e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:07.7712 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MMLGEqzdnA43qE/27g+p28NDJ/fo/MauQnlkdU78MtlgVHePz0LTb3DD9OYu6mX5Mg9QODvh2jfwD9IRVxesVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB8106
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_pmt_read() looks up the GUID of the region in the PMT discovery
entries on every read, waiting for the firmware each time, while
xe_vsec_get_guid() cached the PUNIT GUID.

The GUIDs do not change, so keep the GUID of each record once it is
found, and return it before waking the device or waiting for the
firmware. xe_vsec_get_guid() and its PUNIT GUID cache go away later in
the series, once its users move to xe_pmt_read().

v6 (Rodrigo+LLM):
 - Use XE_PMT_RECORD_MAX instead of a magic number (Karthik).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_device_types.h |  3 +++
 drivers/gpu/drm/xe/xe_vsec.c         | 11 +++++++++++
 drivers/gpu/drm/xe/xe_vsec.h         |  2 ++
 3 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 62ca5c645179..1d79486a89c8 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -33,6 +33,7 @@
 #include "xe_sysctrl_types.h"
 #include "xe_tile_types.h"
 #include "xe_validation.h"
+#include "xe_vsec.h"
 #include "xe_wedge_types.h"
 
 #if IS_ENABLED(CONFIG_DRM_XE_DEBUG)
@@ -511,6 +512,8 @@ struct xe_device {
 		u32 punit_guid_cache;
 		/** @pmt.survivability_mode: cache of survivability mode state */
 		bool survivability_mode;
+		/** @pmt.telem_guid: cache of the telemetry GUID of each PMT record */
+		u32 telem_guid[XE_PMT_RECORD_MAX];
 	} pmt;
 
 	/** @soc_remapper: SoC remapper object */
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 48b76b7cf053..e12a7a57d1b3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -767,6 +767,16 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
 		return -EINVAL;
 	}
 
+	static_assert(XE_PMT_BMG_OOBMSM_1 < XE_PMT_RECORD_MAX);
+	static_assert(XE_PMT_CRI_GFSP < XE_PMT_RECORD_MAX);
+
+	scoped_guard(mutex, &xe->pmt.lock) {
+		if (xe->pmt.telem_guid[record]) {
+			*guid = xe->pmt.telem_guid[record];
+			return 0;
+		}
+	}
+
 	if (!xe_pm_runtime_get_if_active(xe))
 		return -ENODATA;
 
@@ -787,6 +797,7 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
 			if (FIELD_GET(GUID_CAP_TYPE, val) == TELEMETRY &&
 			    FIELD_GET(GUID_RECORD_ID, val) == record_id &&
 			    xe_guid_instance(xe, val) == instance) {
+				xe->pmt.telem_guid[record] = val;
 				*guid = val;
 				ret = 0;
 				break;
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 36f343aa384a..b780a6694ae6 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -9,6 +9,8 @@
 struct device;
 struct xe_device;
 
+#define XE_PMT_RECORD_MAX 3
+
 /**
  * enum xe_pmt_bmg_record - PMT records of BMG
  * @XE_PMT_BMG_PUNIT: PUNIT
-- 
2.56.0

