Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF7F606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kut37Uwq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8239810FA69;
	Mon, 14 Dec 2026 20:31:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 682D310FA5F
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280255; x=1828816255;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=whzM0m8+3S4/WiPIwE5NVmONzwEckURqYQUAm/QNC/o=;
 b=kut37UwqVtiib5Ux9ZqLAGn7HEhGVt/0JxkM2ldxbgwp0k4c2OZBndvG
 H+KPJ6jn+ZWvz3C4jvD7tiOS4878/Dw/cRlpcdGgCt4niib2XAjtA1/CK
 ZYc2v23QwVx0Wta9lgX440tCAf0oq2aqEKzr1zxJz+iGm/QcL/Fbpn4xx
 9ND8a/UtTHpy5H+gIr2+p5U7XiR2PBkwin5NoEfVHXLfZPgbW+vdTMW8z
 w8KQGr2Od5jlf8KDnM/cXAdpSSiK9+97RGX2JlQ77tcclbj8e89UHPVdp
 Kibm4uHL/Ibubp83HgVeLj5gtcd/pLUzJlDbAsNrOWV3Jz5qAXOew1O8c w==;
X-CSE-ConnectionGUID: sDAnpCh1R++1RzQYUoRl+g==
X-CSE-MsgGUID: PaK1VruYR+Cc4gWHOVRycQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6318412"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6318412"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:55 -0800
X-CSE-ConnectionGUID: IaKZh/AbR+e2gXcHa8vjVg==
X-CSE-MsgGUID: x48l7PvnRhu3Zk6W5XsqsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16938467"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:30:48 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.62) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QnzU+9H0Hxpo99AIplGRdsgkJBhpDzIzBIme3f+z3HkFMXHLc5m/fwkBaiWv+9nwFRj8TkuhZXMaageSfbQ1m6YSZ6u0aD7LG+oWmDr+CRSkCB55K3KAJGVpyTJOssZ1rigNTnrpFp03uxGbDtRSnUS/80Mjd3WDDZan1cjezbLtsPAkb7yBl9HtkD1dOz+Cgx0To6sMfNACubZtAV7G/BZCryrs64wT+A7WdS/fKa/M7Yn9PXlIANZ3Fd903h4QEQjF+/t1DLyw5Rfg9q4kdsgVDfjHrmOTKN98oj27jvF0GGNcEYHTUwz1S4PzhyC4IHJWlEFmNkvmjvFHw8Hn+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=whzM0m8+3S4/WiPIwE5NVmONzwEckURqYQUAm/QNC/o=;
 b=oaL/Csrc/838ZUPT3WgUeS7d7pApLlo0k6xzmwXgSwQIgBNdo/7KTGKGY/Tir0z6rwmXJwJelrPzs6NJkg7nFxOqsMDwhw+YxWbjU49J+5qhEXY69FID2mJqbQDpqQLevxk8lX4muV/BFHDFUqioRp6y/jzaH5peOdulFWsOsnHkQAKlRTO4WLfflVVOIdOLm0FdEEVNt0f1SpforoqxmsErxiGB0pqqDjmYGwmPLJVPe02XthP36NDy+ugtIZ8sm/LrCXxWsAIfFaEO/obBdTlIGqtpmfvCRvWGWnOOMk++RO+M3aikUb1s36kmN/x+ZRCvByjNC3vWu8rsOP/iTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6446.namprd11.prod.outlook.com (2603:10b6:8:c5::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.17; Mon, 14 Dec 2026 20:30:42 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:39 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 02/13] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Date: Mon, 14 Dec 2026 15:28:08 -0500
Message-ID: <20261214202805.1739731-17-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0101.namprd03.prod.outlook.com
 (2603:10b6:a03:333::16) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: 67e1072c-f3ac-43e8-e687-08df5a211d90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|6133799003|22082099003|18002099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261022115727099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: khna2caqPRqyxhhcP7mFalsFWCp0U8BMEzJv7pWaLK0G5+gJDFfsI2KU9x1lsRGIZOummlyRW/+ci5CYCm6XwPUKFDIDAvSaCtqa75quEGY5T7YL4Op0ly7sXQQA1CD08m7jVP6jQa9MEs6sxq1LsnZ3oum4ZhFXS3PmuJ0DinkAUI7a7OrkRl/kaLaL97cFJ3rCdLjbaz8VLyKCqIdZLmyKt40TdRo6JJOS5aaHkR13I33hsy4OL3eW7jE2/vxFePgaK59JAdfwSCl6uxvvwjmASDF65lCGkxkwmuvBpYSy/m0Wu+WUnd/ALc5CmjEHdnzdJsrwXIM0zUFUwpTvvBPp/GylNsxrErX+Ook12+lyWRp1z3MsEJ1+UHTtkp5SodTGHUgt/x8rhanJlV65bLpStZwWy+5emWidKQQYtxckCyd7IZP3t8v8hDrIhBLbrNNxYMzGq1jYXpzB8bb3kA15hRIhbNFEKRFXBOk2HbLSgzsDng+f+2eMASINblNlW8yBIyPLbSSP0tBhXiB5MYAKWaJYTeWsstanS/1V0+TlGXVPeNTzFIFiFvS3ekBwAO5NtYvIVgBkPNAXHIam84variIf4t0EKyiyVH6kR8mcvSyrmAAq1UpCVPRH3cTl
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HEsunXIwmFNaFDPge08sCk2/1JgjR+xi1LS0NNCH1YjBrs27E5ME1JAkgCaP?=
 =?us-ascii?Q?Qkw/xnd6UgLICZiZNO9hdaCx68x2R8GZkUslePCRO/UlF4F8QggmGYG15MAJ?=
 =?us-ascii?Q?fUiHUy1HR0O5QosL6APCRe3+VlpTnwQQVlYpYDir9D23txEcu2bw83s/NkCI?=
 =?us-ascii?Q?k+6aJptJMluldsM9M9OTRudQji8rP6SaIqK8D/29OcV5eAtdBdHAkLAPYIWt?=
 =?us-ascii?Q?+/YDNRNX2idak+1hQ9LwzFckdY5vJ5RLQdUH54x22Qwp+klCQ887Vc9Hv5Tp?=
 =?us-ascii?Q?mBbXuClp4Hb3cgrdpzERbPTnQnhosVPpcJ8dd9Dk8Lo9nhBfU5y0kztT/t4i?=
 =?us-ascii?Q?KroXaCc7fDny9YFh4OnfkQW7ZYowZEjn7Cl/r9Ilnv82LopYTkoI646I3PAv?=
 =?us-ascii?Q?SyugGV1RVxNp3HPduM6X5Fwm1LBUq7LeNqz19/Ep5fzTYrb0Wi2b5pAojLkt?=
 =?us-ascii?Q?cqKFd9WQNv1XYtFxQbRKiwpAx8OofEIlJxijBfjyiK6kyGLiCC4jvzPMlA51?=
 =?us-ascii?Q?LiIbmAsz9KaG+C2Wf0fxyKR2E/8quIaMyc/O/8SbyX1C0trUbDyLNd1iXMXl?=
 =?us-ascii?Q?92/jZnH/uVA6k7UlAKwwu2pAILMe7AVq7TlyZif+rfV7hmGVcC/oCLd3JUtR?=
 =?us-ascii?Q?r/kTqBSLk3Y9WI5QZtcpGOuxFBEi4qfQtl4J3DvqCJ4691Zn7Ivd49IsFBus?=
 =?us-ascii?Q?8EAHW+5JXPcfs3XguuJit2iLUTMaKrop++Oc8Oy2ef5Zi7DYpDxzl4gcoevm?=
 =?us-ascii?Q?zKANxrZS4V8VscVFhWUp22vOvfTzFnOQl/YOhZeaGGrP3shyRaQxZoNTZ8UH?=
 =?us-ascii?Q?xd6i6X3y9ajSX69dHGMURtBN+bQyqe/jYAvfjNjTUs5hRzfk8tDUtUyj9CQA?=
 =?us-ascii?Q?68kijL1QTJS2rrPMP7h/yeY/gV5gWnTBJTQeBnyT1XRKiL2ul0t4FUpHXRHt?=
 =?us-ascii?Q?1YGO2ubpcx8M7IcmUYtkMFJi0a0AEFqoC0mWE+v/DcmOTVFKTkBf8EFTDThj?=
 =?us-ascii?Q?UYBSqDcKpBlr2cPQMmLDpa/iHsGKa4YhDtZr82QWFKtEHdwyyAQDwCt1qZYG?=
 =?us-ascii?Q?E9wVB7vKwQmqAQxMzLxH3ukXEZhqbiOtm+tqXyISXCejgo0/D3E9RETLeWby?=
 =?us-ascii?Q?u8nKAHclfrH4i4PxwVRPkuJSI7WdV5eAl4DExaJ37nOgyC30hGEisptf0T8I?=
 =?us-ascii?Q?45LoPHkbuhY/b7q8jEPsaYtMDg9kiiBd+fmvCbCrhe0+dPItgzjgqJt4aNlx?=
 =?us-ascii?Q?GLEuXFtdEdJLOMJY//7pdrTgE5cGpVLJbYIWy+bPEEYsHJbIzOkaIbmHltJ+?=
 =?us-ascii?Q?w2M9G3WObfs22uDryPXH1p1JYVtC8n9kw/69NVuOknpL5DHHWv44D3IpE+lR?=
 =?us-ascii?Q?skSqlRvbvDhcUz2m5DvPav3uw9doVJLcOzpB/30XVJoQ+mRheSPNh2fMTymS?=
 =?us-ascii?Q?rYmpUnSMGmmw29LS28VQyxqEQYwvvLZIa+9QgEf94aqZhsvncl7JMdDAkhZW?=
 =?us-ascii?Q?0x9LvGa7W1KRYzlJUIBClm4x9kJKWGP0QX+UI75IPf0J9yfGavhNmpClauZe?=
 =?us-ascii?Q?UcwQDJ4aeLOh8TWbeeiSqQE5JzwdeFcgjN1PAPpM9mlyl4a5nEZIzoOSccqX?=
 =?us-ascii?Q?+Ply7r0Rnh/kUaRvjLiofa/wsk/5j8B8wwKfUZmiV2hZIZyR/gdN2qfydzO0?=
 =?us-ascii?Q?wAMOMtl7DU9rCmIkWorSQM4kmdrTsdbBd5Lb6Ldla5w00qDoQ21ZOzrikNOi?=
 =?us-ascii?Q?qlq+9sLtgQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: a+93nuVMfAb5O+3aXzAjuDEQ8FIvXxGntBy9cpbM8ekeXK71FvzBZBWGfdFqXrTcq/eAENdVlITNI5GiBLfnPFSYRFHBxzhm5nH5dKaOUmN+JKAoR6aH2fqDKx/WFwJe1p7umeJfq/e1hRVcX8mefiuTAU2HF1gXWr7vxGoosFItlu95GFyzJJDTeH2+eD9cFbml1P7voKeRYLEjoWb7R5mE7LvZzqdW+FibbC8YPXdtFLcQvjiesHDY1DIE+KxzzVtoFfEfs9UdihPaKC71WQu8FuTe7gjFjPDTqVac189rdFwbWaMbCgD/Ci39tJbL+B/BfU+4vaT4BJjg3uOJDA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 67e1072c-f3ac-43e8-e687-08df5a211d90
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:38.8756 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nXglHvm2um6qWDjpeCU43PkJfQ5lq9C9GouE66fUKcIN4HhktlKFVgk/1PmjO3QLt2yFhoZXQzVOSI9ZED7B4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6446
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
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

