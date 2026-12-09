Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D446606A33A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lhajS762
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FE6310E89F;
	Wed,  9 Dec 2026 22:43:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F33B510E89F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856180; x=1828392180;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=whzM0m8+3S4/WiPIwE5NVmONzwEckURqYQUAm/QNC/o=;
 b=lhajS762N7EZEcNE93QHUiFa6w6zdB/O5QjQ6zXa2c1kSLD1oDvyHoOY
 yYVb9y7Rki9izgTLddfQksWVWXoSIN2jxvnAqEpAoKSsIxT8fophHP1F4
 pOkH60DVvydpKG2TMo1NWThrY4ZakkGmHO0XBWjnOqXEtl2o8P0XkUI1v
 y3PQqM8fndMjGiF4IKwDI2RvQNkm13/y3aR4n3eNf6HWiaIcbbgPHsxBr
 /43m7rnlVBwPZWcTgNEc87W1BeK46BSrBCCRktiDIT/TF6a/lePXlJFx8
 ILIe08GCbMGx5mPF8Egih1li3eoEBqAfG+f/26JjMt5KRromrXylNIPmR w==;
X-CSE-ConnectionGUID: go5GslRhSLGepXjn7O5ruA==
X-CSE-MsgGUID: Y0/5Pk4HRueeUYdInJkp2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5714720"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5714720"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:42:59 -0800
X-CSE-ConnectionGUID: v/rAWuQ3TYqd8GK4Fu6Wpw==
X-CSE-MsgGUID: T3STGUeZQU+zs/BPcVK+iQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15198721"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:42:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:42:58 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:42:58 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.29) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:42:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W1v/Q3j4XhuNg3J9gq238ktk5P5cafk167lO4kh6A2TgtIa9pVpUl6NNz5wLAPTQqNDBPJRmxaoFXPRIZBJe1RpzcZ77ky3NsBexGdz+i4ehZUP+LI0jbBiekZcdrZtbelbUvydLemcr38xohdzFp9DF9I82CuQGh5EPlGira9t5xhmymnzUTI77P55A1f4x0td+QlBHAoncZ/P/Y7/zcps3HulkJvm3yEMvfMbEnKpiiDVmK614cjZFWWJbar3cSDbZDTSLeUa+fy1lW41AzgsDRaZ6jtSkRzdXdtTmxHedgiIfdhFxQdGVOFwuOyUTFP4ixMhYLmucYFORlokruA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=whzM0m8+3S4/WiPIwE5NVmONzwEckURqYQUAm/QNC/o=;
 b=uL6Z7vXyT8kE0K6VDW3budVU7WNdHnKAm3SUPuC30Kfs2f4jQJ1fujo0oWsLYTM+kA8HSd0zZZ0buJBb/D0d7S1uC1kTor4MLXms0WV6NcRLvbyxb2xg+j842/M2idMnIR/bDKJrleZ9skzT+QK5HrI5x7AKS3cey+/JoCnQ3NvTvZSSeRuEOtEDxjfxYMXXrmqH2kufXyE6iBOy9WH0t1jqbSDV6Bcj680CtCQTeS+gxDVpCPntsNM6wOsLiY1BxlzpMhyXq0CZdvPsYszh57itc2KsTLUWGLi5swZq7kmrR+flp/PCvQ/gNI4BTtys9ZNk+FlqIoQI/WzCn01uiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 22:42:56 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:42:56 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 02/14] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Date: Wed,  9 Dec 2026 17:42:50 -0500
Message-ID: <20261209224247.164784-18-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0015.namprd07.prod.outlook.com
 (2603:10b6:a03:505::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 599e2d54-b60e-43e7-b347-08df5645c4cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|261102123227099003|18002099003|22082099003|56012099006|261028144727099003|261022115727099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: R6FcslBbTYzv6iCv/qi6cwz/AiDOa9+UtJ2ucq9fV5WLZAp0X+NpH5eWfDy1ky/cMN8KeB1t/5x0SsU8ZcxbwNMOayZpeBTDmE9hDFKMJLkQc2a+4IVKo6jrYbiH5mQEgy7LBkkSRz9a4jJntpEHSaZBdS2n2l2AOoVa0CAF0wuZBHoT1xA0XA8q1JM0rPe3LzL++du3kJJ5s1bfYr0FsDesjvfmSFhtDqL0GvE2kWKf6KulrqU6JnvLoZk2Wtfs7NKb+vMJ9IzJfg8pZcqWPcezUeF+9C6uYMdeHOHN4mreQGyYDMUpkajMRJKVbDwmaO0uCEK8R63rOKzVEIXx9Eo9D2sq8NH647cJXyvzejrJufIns5Wvc6uLzn5cleaSjzOReVOAbtveHfu3r48V6Vfej/grycF0uMdfBxIXaHmVi/r8CUmWq4k9SnBDmIoPNmp40NNbj3LOnWT2IV/F9H8qaJ4jss+KeRTKr6yx3xTiC5f8qNCgyG1qqPDzo91hGkL6ZagNvvMgeXgA2GG4sQO1L9NzMnfcn1xhebgqcS4K2EJ3lOFvDweHUibcbz0QcYGN1o9V0R0LB/zyub/Nvs31xqMhlI4TgtaxVLyhRDAwCDWQfOfIPQHqrU4Nxk4v
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261022115727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Un8T924hK+71mgMLfEkvNDllBT9vpqdd0J3Lh6kLA3nR7JzPL+pvyqcufFjE?=
 =?us-ascii?Q?sEZry6GhhercKHsPr62zXJusBVB+MrVOJDak5fq/XrwVXdcBTNmzn/814x4o?=
 =?us-ascii?Q?9w/VNc5irUPsRUcOAw3xKsALMQq+vxYlYHWuw0dtUNqUIVdSdpaFJxigb3Ms?=
 =?us-ascii?Q?LST/5V9MqgFktsbjBL9PI0Jj0/hUP+n+G5m+8dnMxIjUJoSGQwD+fIS3nAW5?=
 =?us-ascii?Q?GYyhRMr4hMKnhkDOkqF9vnFa1XZPnYBrCZbLsTErl71Ns/FwZgyWgBSP5eM8?=
 =?us-ascii?Q?gtme7HYK8V5EV9hjvfU5CI+uol3xRXdhJpDWJp7lj1Qx8V9RpyDvpXqBrW54?=
 =?us-ascii?Q?2JcN0odh+92IqT+OHEy6iJCPjelRcP7NCj8iKuJ8SoRQQPMsxWHwpk4T5uqZ?=
 =?us-ascii?Q?3oTyAYOo1zM9OMyuYINXZIA7EK11Bg1dsmyfHB/KEmdn2JPVxPN7V5PLB+BP?=
 =?us-ascii?Q?xdGPGsFx7eMPJVvEmpPY8TOiTpiDOzLwkKnhO2kfmLv1RR7HOV3340mjdKW/?=
 =?us-ascii?Q?D04N6HyoqroZcRZi74mACfe83Ct44kf3X7t3tUVzNHmgAN+FnnCNdLJP50hn?=
 =?us-ascii?Q?Ek3hAWGZ21D7xAfgbQuBUlys+/9MaXPWNgf5OiRZb+yDnNpWzfWVqS/fRhPu?=
 =?us-ascii?Q?5qQAXRqeO7FlzwZQgPY9S//yaNOT283qiBaybDm0l7q9K/CLwIM42oCDqWhU?=
 =?us-ascii?Q?RKpo5Yiwermfj5XX+RvgkmS/0rKwnXpRu4G8lsUYqfEBd6f45m5UKCa7uksj?=
 =?us-ascii?Q?WsEzLcHWfl7lLvw8c0UZZbdlfa1OobISXfIjWVErEggraM4ssjJYvEYa6NEc?=
 =?us-ascii?Q?uA3hUtB7yfTECsctPblBrGMeYR5oz/69KekRo5zFrEZY6pAFyY/2yds02CXW?=
 =?us-ascii?Q?VOONOauuCPrvRLUrt3FAGDJRXU9uBnA5KwjjhiE1uV7eZMbjh2JJr4TNiG4M?=
 =?us-ascii?Q?XZEuLGNwlN+lp0RqFtKiR31v1UFh4TE53tPxfE4FNgSCcyNNeKsHHEvdFHma?=
 =?us-ascii?Q?DkqTBEPNMGpiKhnET4K7bGG+7ECSHgpQ5LbkZkXltXKRPgNLDtqF3s7OqoSC?=
 =?us-ascii?Q?NyGObNIXUXhHMyghf00UpaCdL8Gz+BejbE4DvX6oUjbwlb6i/xTGfNXqNJa4?=
 =?us-ascii?Q?zBH8L5sKHyqVqnt61bBmedImIU06OWINyDWBamBXZlxqWbUAoY/Y9r2zBw1U?=
 =?us-ascii?Q?97qG5lWOIurF7/LdAan8juqdyx30I41Ro0vG2TjHIL0kKA4C5IRV76x4Tkhp?=
 =?us-ascii?Q?v+DXcvzWVy722Wlg97pzM9f+P2ZW4s97s0ML2wrzf1BtfgDFo9awKr8rhnz+?=
 =?us-ascii?Q?lc0KtOVbc5EsxO1X0BF5BHneetCsk0XymFdaqTfNKZPj8AyC45nMa86KMplS?=
 =?us-ascii?Q?KX7jzlFfaWLpcfWVcs88aQCS/x2AyPyDdpLu6c4cB8IXwYYJDKPwraItcv8N?=
 =?us-ascii?Q?GL86kbg8aDytZmUk4XISi7A12sGFoVhY5qXRjRLmPNf9lQj0wk1tZL+MphWB?=
 =?us-ascii?Q?MfA+enmipTEvwY++uzcySzOhy5v1OWp/m70i/SDytIlexwpfdvj8vcmKGC8l?=
 =?us-ascii?Q?EoEyWXQZU3FwMVUwTqhQ5ZMbVEvWcqIadv7LMcLTVbSIJbVHY5hW5836mqwo?=
 =?us-ascii?Q?KzYZs7ICW9kDBlmrs8o4GB/LOOBTDsUhOAVs8u4QKF/2/vLDovrWvPJBdmyO?=
 =?us-ascii?Q?S8CMQQQdRsiI7z6dn4Dtz2yuqCSF6bmWmECb9F1ov9oAhc59Mh3gCJQL9NnI?=
 =?us-ascii?Q?norYO2V3YQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: TBtbjvN1FYo/cHfaz7aBtd6uJo9oLWhwUcq2Pm5/XjBypZTPBYw0ArbvWzWj3RA/wG19+1Tk0ugV73ExtZ9IAL/GrIIyTrDh9AmiOVv4rBTuCggCZ/seQ0enhfa2Ca7WqkPe33fGENEjyq7CKbxdFys+hbs8pItbb0AoNobQ94lPTPmKQ2JE8xwI/6PZNFPn0ILRKL7pwRn5usN/vPmR2MDLLGW8+RGyf57M9vughsYP38ycqWYHI+Vz9PbIH7fdU3ee4+9LBb8c5tD1ylKNIUHTUHltSVJ5Z/Tv7/2AsDH/fqyMo1LxDPtmZMtrY0HVdh8YnT6OPmtVa68BTtyzAQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 599e2d54-b60e-43e7-b347-08df5645c4cf
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:42:56.6946 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fMC66MAQFN258cBQTA3l769Aha+MrRvTuN5kE4/J3Tj39Nljcl40p6m5ZTva18O+1og3reC0AcOCGbytsLo8uQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

