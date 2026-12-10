Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605D9606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUjhxBYl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BE38112FA2;
	Thu, 10 Dec 2026 22:39:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DA14112FA2
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942335; x=1828478335;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=whzM0m8+3S4/WiPIwE5NVmONzwEckURqYQUAm/QNC/o=;
 b=jUjhxBYl43tdV0djeQWr++PkOeaxkmqU6ZOunCrrvb/FaNrElEGoET1o
 05MXeklzSA4WqIneOmLXSU6sB78migmzXtUVfhtGInyxAM19zSfKn/+EP
 tuWlvfPsPMSXUXcn0L5vjy57jTLrwKDpTOT5HdU7F22f8LXy0qJDHTB69
 rTIKudNO+a+J6mhwFQ362iufHoP98BjUHnKYrIxpS/C6LoBdJNAbDzv4Q
 MxNh5agFUSJwnEZzRycqFuy2kOKSawOznwDC7TO9k7949iFQrK4wsOpE+
 9X64r6aqPyU99jgkA0oWrCmjvcFxui/U/joeCfc3F7Q5hujpYJNsTrEZ/ g==;
X-CSE-ConnectionGUID: bj9JY59XQT+4BF4zHMpLAw==
X-CSE-MsgGUID: 9JHe/f6JTQWeiTs/mFW2wQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5861431"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5861431"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:55 -0800
X-CSE-ConnectionGUID: XU3hZxJdRsiNdFmL49w/7g==
X-CSE-MsgGUID: CrF78UrNR2yUs/eh0wgsgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15659241"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:55 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:54 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:38:54 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.44) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yeg2tZrUxnSjY2l5hSjREC0vI1OnrsyPljcB6RryDyKg2Vj21TBFh5FygAxNa2Qv6YqfJ/GfLNtpKw4grYHubc3lkn71ELe+2u9d4lhsPy8xDqT4or9Y09WEG7T/6lI+KPMNitn5kM1u6kEfDe9P4MgbfuifsoiveZgRw+N2jrumgbt58m1x7DGNoXtm+E2a0N1aj24d9mjoa40XWlz8kyGFgeYZJ9ctBBEjzOH/hePB8dL8ZBAugwpK9u6p0Pn6dIJG2rICx5CW9axsIXYoVNK58XL9ycvuM8s2kvD2VC9487Hzp1oSWwnfDjh+LFV9aVNS2oZAM7TerYFnloubxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=whzM0m8+3S4/WiPIwE5NVmONzwEckURqYQUAm/QNC/o=;
 b=yyKZDPVkGqaVwHCqfLvtPovhJddxIz7eZb5j8/IA8V9PdKy7s4aRSJ+Nu5ttYMs1NTFGcF4fyIYPE2ZJFnCZdbcemyr6yYMg53XpalsJ3Cp+/fkt8QMqHKvjJdavN4Jvwi3j33o7WmOyNjnzvIhAsSzhHcJo3gc5Vdsl/MzCJAox+DIaUOB5TOCxSJsmTA2RLEFBgkDkJlwkvm659Js1l2trfvLMrFESHPnC5jm2LjWH+DdCZe5lClyPlC1hXBUfLoJhgPJlSKTHZ7kMEB7/gTrmh8T54WMKOOO1AfN732TbYpK+V6Im6g84kPP7gRsfHpGMGSROFbNsmLUTTnww+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:38:50 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:38:50 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 02/13] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Date: Thu, 10 Dec 2026 17:37:36 -0500
Message-ID: <20261210223733.1780862-17-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR21CA0024.namprd21.prod.outlook.com
 (2603:10b6:a03:114::34) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: 11076b97-aa88-4ea6-01bb-08df570e5c4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261102123227099003|10067099003|261022075727099003|261028144727099003|261022115727099003|261026140227099003|261022105027099003|261026121527099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: nGx/xtfCB6rAyQ1EptANUzY2c2x65qR27Zs8/4a6oYLwv4eJXl1LGDM8lE56/gO0mrB52LQAa+I+c14KJGGypQnqrGIHk4vFP7bL9AePpFTv2rnrU+xBfeoCue/daSzRhOZcEhk5MR/c/dV7mSGyzZe5bOv2+ljmOd3eMVHopXV9b9d4PVBHUMgu2jMldukeJqO6GGSteiIibpgveHc2EH4tYQWICRh9N8ANUhMVUYbZxb7n2e7VYCeVr8KQC19/4S7ZhvWdeKEsblaxJt/Qjdew9DDAZMPbYTKaTGA1ZZPvvxCIRzSyHJ7qIp4tIOU7a61gVyqcpVtSGUbVgtYodSnrw9gLPo9GcCtEihiEuxuoqtGJTCNWUUUdIQb2bd9VUWNKamGKqjBMqDSOYSVU6+D+5c5RWAcHVDCpifWgsTt61ABrOeaqs3+iVmvApLV+Flv18/5PBy+qjW7VEdRiXKuFKWafA3ZcH9I2drDQErsi2/XVLyZkUp4MJL5C1kGBlTJfHNjh/TuT+hQJfIwM0adJ+WJo1H2ujlBRWfkrepD3y4bqx6ZhbtT7cciilT2Zx821wau5SdFlEshLZRqfJWhmwRWK8SExXj7srb7dQt+cISz6ZxjGwSF/FFz8C3we
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003)(261022075727099003)(261028144727099003)(261022115727099003)(261026140227099003)(261022105027099003)(261026121527099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?68meXKLFRgPI1Ijtok7mx/L4C/25xAQ9tnTWGwBzJiRzpyd8rFgG/EMmegNx?=
 =?us-ascii?Q?wnI+y2CDSx0omrl/4b4VFVCkAlycg1l6ujc9AsSj78d+mQ2gad04chJaqst3?=
 =?us-ascii?Q?4yz8kfUnyHw9gqgAbIST+z6qlnzUEYXOe3Pubg8YA/GP3vlcSXqh0YXaHz5e?=
 =?us-ascii?Q?O0sNJ4kmNFyQQUGOL9T6Zeg7c8yKFdbaE09G1S47h5X+Ui81ilLflzB2ZP52?=
 =?us-ascii?Q?fJ7Iw1/2O9YlZaeC0ZtjYBgbtMP6lqkIUjLad52vk0XJ45f0joLTk7iK8xew?=
 =?us-ascii?Q?sIZC3AdctgPy4nhUeBwKwpfENj32D0JzYfCMLPyEFDd6V+0IEBZvzS2LVMt0?=
 =?us-ascii?Q?R50WIgNMClfTr/zSHBRiWuqyAxd1iN3HUP7aRR5QY8FVRjcm9+c25xDZ/NZ5?=
 =?us-ascii?Q?MrmoDPhC0UorF1EgChNoW/DIExzzn8WAOhQoFR9bPtTxUEF1Y3QZuR4VC7yg?=
 =?us-ascii?Q?ebGE5ImRn1jP0Qemat4nFbxiSrjrZBRT7sEAgKrlV3FGNVLr7JpJvewA3axS?=
 =?us-ascii?Q?H8mYZtXgKU/ybKwoKjb7gPXS25BbVu8nbrezgX7z+yenLWS+nGq0sjI1wT6L?=
 =?us-ascii?Q?Dy/awsfd3k8gQ+F8zxnh3oAw1U4qYd+RjyE++KhySy926ZaLgjIKH0Enz9Vn?=
 =?us-ascii?Q?M1IC410Yb2hH7FHN2pOYSCAeeiymyfAWH8WiyqTdAFybToT/5gt+pMoKGWGJ?=
 =?us-ascii?Q?BFX9a9fa85zHBtg5Cb+NCm+aoN53JnqcLg9Pr6fPFwCtnnq3d/wIXqiFx7Hw?=
 =?us-ascii?Q?rmKOfu7wUP5XDuAnmVTWW831puO7Tlu+6hTHmijCdoExq5XBbotFIP3aCeZ/?=
 =?us-ascii?Q?ntwoezToRCxcbOmT3rh71EkiymNow22f+ZqBjNrv62D2arlR5b1aXhnbGay9?=
 =?us-ascii?Q?A2OKi1/yrGwUdcSsegn1j9/N+q/XLGDrPS+Bdz117l83QMbyO2wstfDeLoBu?=
 =?us-ascii?Q?VZC/DlaO1Rg8OB7kM/a5JI9qQaRg8eCZ6Vq8kOZAuabjOjV6YRJZxL+uKYvZ?=
 =?us-ascii?Q?zrod8XIEdcqIRMF4Q9B+X+ztGUcI259qRDKHh1ZmDditc5gHFDTVr1Vdu8CH?=
 =?us-ascii?Q?dYnB4Gh6Vn2DYxp1B8VxsNS/EhjSDW0TecRRsCJFKVhradPYkwUJQWwTjNYM?=
 =?us-ascii?Q?+xU8CSTZzvoMXjBD8Me22ncxQWqTQLwGZ5eijq8oqJWpYexq63BJoyxZSCg/?=
 =?us-ascii?Q?dF1XbxrAOxRMWPBQCFAC+/iV92KHZhlNjEpRpb/CewB6y4qah2JiF/+q7/C5?=
 =?us-ascii?Q?AZAeqNXbdb6almXnXeVllA46cTdIQ+4Jhvf8tJMCUPyDqr8QAa5ytRfL0s0c?=
 =?us-ascii?Q?7jeA1eEtkbXPYb4zwhTUhIUbVNrx9JstnsSmLKvWVF2gbsaKcUUXYv4btOU2?=
 =?us-ascii?Q?VJquUWmvot6EPi+4tGTehaorEzNkTX5/55MDc0id+c7YK1lPE1APCidfQdhG?=
 =?us-ascii?Q?nEQAs1I4FscM9K9bdE0OB58dmUSaQn4oASCJNxZ0UEMDT8tN/Zm7a5ArL0mE?=
 =?us-ascii?Q?86/HLmM6XH4YyErvKHiYyH8ybgXsn35ABDuAUvbweJcpMV5jkhAzVj2ZDU0r?=
 =?us-ascii?Q?vT+1wFtRUwKMWAO7j0bOIzV2ra8/KYV0M81baapLYXCi3ANEF5/nA9bFS41F?=
 =?us-ascii?Q?RZZ+fwWVOC3PxzQYj18/tWNFej6SjsaBXd7UYI84wzyH+64etLy2L8gcmYdW?=
 =?us-ascii?Q?ZIeFYQBMGU3k7PYKh1XeMvQ9SqW8f9C7PrYaX+Dh/J4GZs9FKoDujLO9BKwD?=
 =?us-ascii?Q?DfjCuqb+vA=3D=3D?=
X-Exchange-RoutingPolicyChecked: dY55lOIiBKRvoF9++tOMMYKjxEjogeADl7SC+L0ILfgE8H8ScSMo9F3si10N+2Q6vC2+lm+1ygvRnhvpTCq1OPINFRJjJN4npjafk2+FvJS6sekEPV2VFTz7GrNPEXmKjBvg7aHvHZENHru6FBeLSCEXwnf263een8d8v6BTiBKKWv6AMYUTz78IjCvB946FnNh8eatsqqsHL7xFx1dcPJYJc8DPC3q2j/FL5bEhehDQOgqGDdMTPYTkj9hWXt24xlVSYsZDAdKYMtpbyr7pQNmmS8ZbWgGMFo6luwld1i6qk8R/OOKQBSYf3ZZG/FhCp9mRADXszz81dEnN5zTrGw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 11076b97-aa88-4ea6-01bb-08df570e5c4c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:38:50.1304 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Tc3b1oh0XPlpg0P5LEpTbTHSTt0ahStPCsdyyVR7rcWXf2QBR11Ex9TH0ZrNx85jIT91/EI4VwjsGQRHtemkGA==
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

