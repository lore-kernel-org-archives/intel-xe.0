Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD07606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iz3Iivmp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53E64112BA6;
	Wed, 16 Dec 2026 18:59:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26BD5112BA7
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447566; x=1828983566;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=/KqLrDJPkwfId8PXcEMwoptxmyafZflMbD8fZgNofMk=;
 b=iz3IivmpNqRqLFpVzaJjY1VBM70AAWqu0I82ROGdganNmDDHYoeFOe+a
 HNOMK/95og9RtviKnEJnrTzMc50ugu4TZiY8WYZCWsRsDR+lmVZGC4/hE
 /whkYfMNxUcNjQefE8N8BjGSEAXUNsm/ezaNvips2EoUPBkTxwb9qDbi0
 q+8zN2lhxA7f7Gd8cc1klB3Zgsq+B01odSf+51BgTl5HqHm4lOAnrYUol
 nBdvWNoIK+Voh/5G41Jetwy9vM0bY9LlqCVjEiGB3q2cB3gQGR10z6Cvv
 O08x61IYHXKIBXENLlmIulpQpom5SWrUAgCagKw7iVHX1qr54HgouNMvh g==;
X-CSE-ConnectionGUID: qp7h+YFSSeO9HSJbxU5XNQ==
X-CSE-MsgGUID: rG7t9GRqRlOtE8MK49JiSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6594045"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6594045"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:19 -0800
X-CSE-ConnectionGUID: eYlWdVtJQeWVgHQqC27m/w==
X-CSE-MsgGUID: 3hCh/BE0SKmU3Y0GprmJLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17542091"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:18 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.45) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X+oT1e8BeDgsB5RgWfW0k+0XzBljYb68454A75trxFz+s0/hvm5hO/GgfwKLzidqmrlaqhbJtGB/4To7Q6C4OFGOZTodhwOMIdeR6BLfSHEQpCiWNCNpgAWl7E/MGyetfJYCjQQY0Q/820241X3V0a6o++KqBS0XbWfYY3AeiFhCNfWgXkEI+QV3yIbcCNApOxsgSojBnLLD8miHqhDOPo7cZDt8DXcE5qDOhomuIMFuaaDfDrW/YizCVLZ1VeuWTSa9jT9ouHwZRumJ8iZX/weX8MEOO933O3CJxIhhL715L6JAVTCmNNedf09+Bx/RsOCNTqYcKg3rJ0tPHE+R2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/KqLrDJPkwfId8PXcEMwoptxmyafZflMbD8fZgNofMk=;
 b=L1VRipa62xxunu2ZRtwCbh/zrhKpAnkORiMzkHHYdWMVxw/PV+u+tWArYy2klJDQxebV9WIzgZbyMpLQ6P7W4GQlVUFYR+Tm5o7M8fFgqFE1QRe/k+eOfSrtNvKgFmTLn/cQqroV/MStfqdx3x6QmSlaXw8x9Cuu9k7x6bgEhWkJ1XIqqmkBftZCchlM0QtXDa2ct7MhfHZtsFS2CPAv3UeZm/BIJtQRV9nG9HHozGBabNdd0rW3F6Opw2Gy23vhVn7SN2iS/TZHK0h2MdSguAgnhzUKKKCeh33+Yjb3DfGXu4HfyJany+TeBUhND3LzuEorcunuYBQ3OemDl0zosw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB8106.namprd11.prod.outlook.com (2603:10b6:510:255::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 18:59:13 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:04 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 02/15] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Date: Wed, 16 Dec 2026 13:58:05 -0500
Message-ID: <20261216185802.1920764-19-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0025.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::30) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB8106:EE_
X-MS-Office365-Filtering-Correlation-Id: 5eeedfee-5411-4caf-5f36-08df5ba6a737
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|6133799003|261026121527099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|261022105027099003|261022115727099003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: +MEmgyFveNWXg1jcikfmVdKIn1nYFiOK9SOIbp7N4O2V1PrJ2yCWW1r1yc99zTAmoFEAWwD9QQWhMCCDJ9fHFO4lhACwvwcBkfMxiYvbiyc6t9PV3XQ2BHVBpli9xM7i48nmF+6ltx+4DaE7DkXPibi2FiFNmZ8UQUZEQBX/Xj6YJohH+c0zG4goG10WF6h4Rt12ApslwKau+I5UuNF5o3M+lOGDVTzfXvw5tkE2MmkIXHxATILfS2x1xeabkmcIzEjNFi6BsOq7SnvTlk2j62PAMEM1GT2QDZDLqclZDGsRgQfuEowgSzwuBHggeGcnvpynHZL8nVlz+vuscwcO3I+Kb1buTJTEtIICFo6MIaEd6Ro+ZmzV8yCI3mtG6+Qf4FcOPJ6T4NBBmPAt/qTrfMZIsChGmnX8j928itQ9QldOnoevip86sFiAu3YjFq8Rauza3Rt9TMfpM2A4sxpZ6P9b1K4HudXmsDvVjnx+I6RNgQHk0mUzpoH9BApoGERGy2k85xs0RGrJTRk2ZjN25Ai+jduippcg8IlrD6t199lAMBFAg9gdjv9+SUkKyml8moKl+3TnZk6yOt5m4kQLI3N66bsaCRyNnipadVi0P+DHPr4QiZPusBdaacP3OUjZ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(6133799003)(261026121527099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022115727099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GWFmyq6GZkczIj5RRhpz1GIKdvM1sQo2A1kwoCe+iPhYhlpJXH3paq5mqy3q?=
 =?us-ascii?Q?0TNbGrp6jhk3fd/Z31x8N4lIBpRkEc1xLRbmoXa66/2f/+Q+hFxrfJhaB7vr?=
 =?us-ascii?Q?6ofDcIBmKXJHNUYaWb1+VQRG/5GhrkRJ2eLOYGpsKO6YIXPhDKm5s1QCB7CU?=
 =?us-ascii?Q?iTdSlLqtbvoh6BKMaDw/9DSLwngAx2nrBl45iATleelstd3OLMtgj9GLUuNL?=
 =?us-ascii?Q?t1BpnY7/vFkiz9PPBawfgbNcqq5uwr3Rc4WoXxNOFR2X2xWvD3HEjaaGL+MB?=
 =?us-ascii?Q?mPROlv4nBzdJsGb00nW5B0FkOQMy6C2n0WsY7NW5Clhuh8tzNwIdLPP3U+Ji?=
 =?us-ascii?Q?BRey+RX6YBbyowidOKqr/7Ubw/tr9Hl+CUhbNBRsn3dg/TirWC1pnLyk+EQ4?=
 =?us-ascii?Q?u+Auww7uQYfRoEW4JzEvT2Z53j7qoIV06OBpc+rsG2uk8w2e9WCHuhB+QjWL?=
 =?us-ascii?Q?A0XTHBv2cgX/J5QG1zIoMlIFn3HItagQ03pUp1c56CJY42Sl8XzL3MMpEEug?=
 =?us-ascii?Q?b7m2UDKykUxkd/8gChgdtI2MAU0Fz0Hw+oDbJCObF1+2jr7NZcYL52/nPDG1?=
 =?us-ascii?Q?+euzoJDD9HsoLJGrNQW59Y5z/RIYSOAnVdBJvsg0RNrYwqUwJZcossi2YEJJ?=
 =?us-ascii?Q?C1E9Ub/qBA349wq3oDSsNBzwn23GfnNcQ1p28INx/EPs8YZnpRuykvxSr6yB?=
 =?us-ascii?Q?3cOSS8cNMyQI11tkhVO0u+LUrk85/F1gZcnVhIfNscEKd/jViprOdNkhgiij?=
 =?us-ascii?Q?O9/eitsfOWmLhsawfnd6GDbAfHJ9sWuvpiCRC2ZWj34diKNXuBmJCCEsintq?=
 =?us-ascii?Q?bLRAMMjj/dubDnIjAQwTjtu3gzXK8iQ6FOOmeS4WzI78xuoY5o+FDphvI/yU?=
 =?us-ascii?Q?V/hADE1UgL8id6o6MSZP37wTOKt4l+0+EtvX9iQ2zOtcw3nsdJPKWHBJaXdo?=
 =?us-ascii?Q?odEiIdetjY08tDarnsZOjdsSrKcHUXVrlXzAjC10oY+Z0quvJkIunj1CjRH+?=
 =?us-ascii?Q?Fn/N2JTow8WUkW1iI7pXQSoCNN/FzEcFkI3moZTFmhMzZ2e98EIOuwT9ESgb?=
 =?us-ascii?Q?rPB+/MwpMrm283suvxnxguA5OhncdkRBSBHDKIOnuBkk7oKnau2cz2o/NFXl?=
 =?us-ascii?Q?S3BbxnmKarex84r4rbo+FbqZy6SIIj9uGgw5PAwt/uKlDz9eT853bxc+B06f?=
 =?us-ascii?Q?EHs4F36OgOvGl1rirCm5/l2+sZQq3IxBMKDQhL1ZChEldVu4XPpPku8+JKix?=
 =?us-ascii?Q?ftyJx8YFbtXP16mnx5H0ogQGoEY6ahPsVYcHGu9TUwbsgj+L2kMTA/fxp/4b?=
 =?us-ascii?Q?cJJ/07v1aRTe4jekm9Sp3O4am5X98KzqHJJd/gz8vNggMdjs5Q/quHJ1KW55?=
 =?us-ascii?Q?J74mzb2sHjUt51QRpHgp4yOwG6BTiZ6Nl1w/r1FrKdACr1WL9ZI76anHWuo3?=
 =?us-ascii?Q?z1ZLEWjNY6K2/XYoL6VQH8ltmVTyOhhu8KhATovXuqfuKo+cl+sku+GCWBbB?=
 =?us-ascii?Q?SlwVZI8pHNSIwp9y3RZmMATEJQXh1q7vAXImPHV36qAINqz7yYTYX3y4J6AT?=
 =?us-ascii?Q?VW4KVa2W9r0jC0c/xC8r1t7NJ0zfd5PZ+dz6FRbnCW3i7odOmmkS7m2lkpty?=
 =?us-ascii?Q?P0ZMEugdIcHVS/+p0H9cuyvuF9JgGWR4ZUkLftf3Eg1VxShaqBbYKTG1E5qL?=
 =?us-ascii?Q?C8BlrC2AfGeNS777PQoU5Wy1n7utFgJZ9Y/alDTW2oQaZP4ybScjOGBxm9ot?=
 =?us-ascii?Q?zpuzlh1azA=3D=3D?=
X-Exchange-RoutingPolicyChecked: cjba6v5OhS/8B4bn7Mi1fmrgK4cBODaiEgwCvWek6dyweD+5O/oq0XeUROYqY0oa0XXRgMkzcf745tNKwY6ziLgpvaRtQNCbALRKtbiuO+oVRA7kjzNJCdEwjRcFwlwtXXB3oREkrq0SZ1q5KysWoa/HdEeXIUB4sPlG7Qt88pTV95hlRvomzWYXZfSbdQo8vn6qs9lV3C+c2GybN6LJ8T5PlJdjPHIIKWVLEqrvYYmZW9+Y8ZhywpisDgkXo4e8ba0SmqGH00VNJ/Hxn9kiBtVX/4Tq/IEUhakPixQa2E6VNKz8gm72Wkenu8+VNS6J4il1c4FEQshF9uuDVcgRkQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5eeedfee-5411-4caf-5f36-08df5ba6a737
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:04.3926 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M1Rm4IEInpgu339sc5MKM2m38MTaZKBIaE5iJacsCeENullE6sVny2x6uwgXaUyy8n3x9Rz2z7WGUsP9apPmTA==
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

