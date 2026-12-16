Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42D5606A33A
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Olkv0ToY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6217F112A0C;
	Wed, 16 Dec 2026 15:13:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3A7F1129FF
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433972; x=1828969972;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=hdIf9uhwVUBiHcEy0PTGJhZoSy+Q808B5wX9ZzbkwLk=;
 b=Olkv0ToYNmw/uIocGmRogzFHS8B/TT37FRaBGyND8Qd890sGf9MXwTby
 XjgwyAv7bP/YddLA2zkEQmK7ixfTSSDIuAX7gFaqWeD9DHjrJ2Wvd+FTf
 YOxBVLDeTXGEm13kOlNY/yKD6QP+LOig9S9RWTRtMQ77Re/jeDWzl+Xjr
 Zfn9ugTu1JGbizyGgftjDVNpfN1zm3hS/CVS0OuozzFx554Ng4OQlfkiX
 hzKiDctyZ2vcSNtnqOCmv0JDPkH7y7VnntCYUtfqVIADDdtczjJKAXmjz
 v0cG0ZVWicF318rLJ8Nq8HjofELFTF1ZhIlWZwRXlszyXmasfqQ4dFPmF A==;
X-CSE-ConnectionGUID: VRWkUFWnQyO27mr2/t7qZw==
X-CSE-MsgGUID: wbARh5UaRYaWo010IaWK1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524835"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524835"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:50 -0800
X-CSE-ConnectionGUID: jRorRjvpR3C2UR/t5rKbeA==
X-CSE-MsgGUID: JP10pM2cSR+ESX/TprxHVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19090579"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:50 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:49 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:12:49 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WOvfzocLlsaRJ3hMKXaoiqmaZOeBO4KAzWqxavc/IE3PI5skZbxh3GMyhpMSPeltrmOjJsDMfXD7kVJG0rA5g3i8d5gYLAvLWa8ux8LBHXX+6H10YhIBgQzsXvKoJqRGYVPtWLyikQ7qH7DDj5dm06DfXl8DqizpgUqiso7TYRlUcvh+TUdK0kFgxyK+jbK/Yt7xbarCPPZI3XGWQDZeRQlcDQeBzkZ67saF1gLzi6kkWQQBxyVbpZ5xKryhHnHapxYSjs9EXLToJVIm4L8DLOk4pz9fnOK7/BN93N1CCTwntPhJNLsLvr31tyaEXwSDZI31/LnMj1vKuauVAAa+ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hdIf9uhwVUBiHcEy0PTGJhZoSy+Q808B5wX9ZzbkwLk=;
 b=p5JmCIT+W9rWTejxKCPGjmYIJ0ysXHvZ0MWuZQqQsuMEE38Utj5tBqCDqAen6MiqLnQa+iLlhqLQMbsTRyKy2jJSBe0PeD/Suwyg8+ktK/uHfNr3ga7Qv3IQgj3C95ru9ZnU2ZA2GCprKKTNwgfneJWVM799XSpVwBk9nD+CN3eD1SScvj43e93aY0Qxtc+XK/dB4d/8XRBHGTVD7p+sLB+ewQJQ+XxrCBQOVyM3ZSIaoAohV4BVVi3Vqz5LgYFlbquMn8ml4+vjOhKxP0qQPijvenkvSRPnunlPhE9d/DCllZ+SU8+wa7j4/Bh6npZLF6WxnCmnSbZRlrO+fJkvqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:12:42 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:42 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 03/14] drm/xe/vsec: Cache the telemetry GUID of each PMT
 record
Date: Wed, 16 Dec 2026 10:12:24 -0500
Message-ID: <20261216151220.843098-19-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR02CA0034.namprd02.prod.outlook.com
 (2603:10b6:a03:54::30) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 201ebca8-90d1-4a71-12b9-08df5b870794
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022115727099003|261021121427099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: UTwrwVgOALxyPW5d5/6G3p1q/jmkASmhzwQzhHvX/gVMoR3XycoLLYCeXBdBNo29KmHX29umI05gzMaFUgk7ygEGgMQrtwBozMiLfht08PzodY/DXCM5esL1Nnx337eDTRAqKIXLvF+jNLtvXINz0d82nDCd7nQ7DfEW71m3udUUpDWc/54YBqhpvpvNuEaluebHJWW6+PwHtpAwoc/maTI/vpmPgjaGk+O+HGypdEQzC3AZ/I4zEKCWiDPJ0U8Niv8+wOXZf75V+sHSZnD9lG8rq7bZ8ISH3I8fYqULvad6CdA7z8wbGiH0Hl0lBZJqMeTvFvQNJvQ02RQ+osKVs7laaDdY+cltW/ndxM1MeT7w4DPCjrbUtuHC9QibRGskfiYcBRUb3bfuo9bvFS5MSoIrvVtOZfNNwjGxEblFwHpEgJDg33WMT/YCaI5nNrQ5ZhnUF0vsXQjugUCz2/EeG54pTxJQzKyq29ud/nbfBuSgH3nqcH9nrIX6lNjWzvS9J9Ix7jnbhneIwDQPHqfGX/tihSxdNPzmTnhuk5bCknB+BaltibPsO+BaOzofIdRMIDzlc06VPij+61sLNQFIYhUkzhJ2NKcr84ZDCfiRJI3Ex7foqHSuJ6fwrfQLOI3vL1XUGfGSijd0mtN/TWlZkrUt7l3elkGBl0NZLCYPgj8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022115727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/CK4ndjanfeqq2NzCseh25+VxDs2Q6QuxbWxMqc/+JR6FsAMgBTl9txTw2Sv?=
 =?us-ascii?Q?O8ILwlqkBaCwvQb+NLBsDPk+gGnneixbuE+IOSBDyIMDnjQWnk+F0m1kZ8qG?=
 =?us-ascii?Q?wcIR2BhAikqJB/zEwpXy2TWKuR3A7h1ZTdOGgQ00+2hi3ypA6hI+UGiSYbOB?=
 =?us-ascii?Q?6BLsa8925TdS+lSfBd7x35t3sQU7+SLQIEjvTik4/MDVUqhHVsnm1XW9lqjo?=
 =?us-ascii?Q?iecNHOlgoIg+eCCDsj3F40Dy6YwjmAK2Yw7ceLL0eKVkMQhZKLpFBnhBM61y?=
 =?us-ascii?Q?9Bv7LOizQ5UaFW0Kl66Xh0GzrI5x0K2gRHsVHCPXnfRO5wjRSWJS3B1oE4JC?=
 =?us-ascii?Q?6VMIT6MX5JssJ97xyV05rmjhTFOu+2Pt9kLD2LhF9cAbSeXRhEReMxmjwoXX?=
 =?us-ascii?Q?iiletq9YFUCPkaWjNG0u0bxykl0Fplka64BmmOLS83TWt4DiFC6TqYy/QG1O?=
 =?us-ascii?Q?0fxr5C1XbHz0nuCCROD0Xl2PcvhUS5I9AMbQVT+liJjuPTutLJ+Sh+fBWdIh?=
 =?us-ascii?Q?SY+k0l6ikVq2pELwrf7C4CDQeo30YiBS2OxpJk8qlUVepNxcj4MlY6ImJhmi?=
 =?us-ascii?Q?hvI6PJcCU5khCBlMiIvDERmKDZcm0ichxMDGDPOz5EQeeF6nwo/cPi4lle9l?=
 =?us-ascii?Q?+eLLczmRfF0o8o01GDoedRryDzhInHo42RpXvL6efFZGcA8ZlBOFK5gLtbpt?=
 =?us-ascii?Q?KjDFBY7FGzogGzLbMLEF3F1xZEz2/tgOPU08xgCroF0TDPbDtYuwT3+t7y9k?=
 =?us-ascii?Q?U2Wh9ttRtDHR7gIq8/9fz7sxEP+L5Q/fsn0PHHxYajWmZx4v29Ckh2bYIfYL?=
 =?us-ascii?Q?dx2hYDsDtv462bcNRiSBANJEcso8eLWp41xSvmL/KSB9oEadNNVcGQQYWLjK?=
 =?us-ascii?Q?MxpwC60PXlP6yoo96B2pMCBhWmkiDi1rRecR9z9Dih3lyzsu3KmD/pm57omr?=
 =?us-ascii?Q?qZ8hU+8YvY4eHAtt3Ee5PmXN8EHRX3JAKQ17XHGOHoD7NrvTDycSxN1cWHvA?=
 =?us-ascii?Q?BtqexRn6IIxCq1Af992yBR9SqSbpOhxUTCAFlrdrL1mlpGXJRpJI8e5AZYw+?=
 =?us-ascii?Q?a/5fS0yQdk5wSlHJ3bzjGg/P1NTrlJOIEVJA135bhOBJDGpXeBgR03SCvxzw?=
 =?us-ascii?Q?3aYV0/TgMMZublzhp139LCmNE4miOonPy4uaQn4/bChLKqludcoTi3MHijQs?=
 =?us-ascii?Q?aaIQj3grbxF9jANm9vK2Z1U38Xct4y7r/8mZHAa6IzE2Xad7FCd2RcJ5iYU1?=
 =?us-ascii?Q?7wJ/J0SEdQmnT4tDb+DMuMkRHL+fXjxxk/QQZcWwcU13G2zKtMjACPIU6sBW?=
 =?us-ascii?Q?YnHHilyQbTr08Wu2NvKEdsQI9uD+81GTchCXFD6HxWysFEgCkV3CifbB1uUC?=
 =?us-ascii?Q?VlgXQebO3Fr532U8LA4PthxcC1ulopcxCQCdBM9pyz3OnJptOl3CYwBZ2XmJ?=
 =?us-ascii?Q?OnYnCzHygEhQZ5f4F0AQtbYfhnfG/eNUiI9wlZYo3XaN3GN8P8oB5Kj9SsQX?=
 =?us-ascii?Q?lE1H/gzWraj9zeO/aLVfTx1wZfgQ+LwBcELFC9MCNtNP4XycU9hQ/0Em7fFB?=
 =?us-ascii?Q?2qmTVpKfgFzID1JHBrfxGOaNvGAJGnmXBE+0w4okqiHaIvosgrxM8rF0w+1o?=
 =?us-ascii?Q?9dLMiqzJn5Ei9GmhOrUtPqLWNMcX7yyiEimx4ManIjoMzwSBjqK7bTLQcZk7?=
 =?us-ascii?Q?lUeMQEnQHLn1eOKZtRLT0IPuAPSZRZlCWjT3Kg5+2Cj1ClIyeoilRz0wu+D0?=
 =?us-ascii?Q?kAGwfs2AMQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: kU2zLK6KPIkvEh0vtWNYyVIPUrsRp0NsiJIIAekDLftILfYU5EvHoiJ/AbXw5L/JkL8S5S/7YUVnpdOtfbHJbMp+m6R+Iosfs9LLx7nTtY5GgQ+HSxmX7wrz7F8+rPrI5oj5eBAAeYSsLlw1DqgkduYM74nGpA5pJ64Rjf4eLsM4Ba8OUUBQSn6sBvlBfm0gmrFilj5f0FEFUDJa1G19lz7GO+zabV2lKOZu09KEIbZhXJVZU/BY+1AHU6QP8k4QRY1sHrlo16ME6be37ls5NvaOyTRLSTCvg+OHWXPw6zBdD1y1RrieXAJymmyNFJUpVCKOxCLXjagl6v77C0VwaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 201ebca8-90d1-4a71-12b9-08df5b870794
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:41.8042 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TqxJsytBGpQYYKqwx4RZDLFDJ1hKAEEAmkZKAmMzdcbBWd9rRTmrfFgCVg3QQV1swayee7Dvs6/cJPlaMTK4UQ==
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

