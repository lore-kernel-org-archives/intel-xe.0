Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1899606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kC/gq/s/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 969BF112B91;
	Thu,  3 Dec 2026 20:10:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A6F8112B8A
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328647; x=1827864647;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=i6XfR/T3Y8hZ/NzWvAdAMQK3zUFlpHDij2CyY2lIVJc=;
 b=kC/gq/s/QC3BfKdo+tgF0T8sPzHxYPEOjs76rJHT7D+u98QlkzWAYo44
 cS3iYQaXoTQnfsoRlPW9MWLPP2C9bWUbtVbJQCWrOyrH4u00YXJBme5M0
 AYV3mdvPLMlj2EhbHMCHd0vv/+Cdg4lqOQIg1il9GgX1CS9iKmSfVgwaV
 CLW4yCAWwOUILxqFvL23S7Wr/t7mizEAA/zNh1RY9uYeUkZeBzcmWld7B
 hVejx85ucgyaHTfcFROC/dCeyPj6LCg6fgzsuN7DPZ36UZmbcHPustD14
 eSqUFs8mnJOFRnZax/9yP5RMgNhagkOgEk7RyWNEFH1hxabJBo3bOx68T w==;
X-CSE-ConnectionGUID: b26Ih2tISEGmmv3jZp5bSg==
X-CSE-MsgGUID: lM8du8xaSGGPZxbL9bw1jw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5275085"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5275085"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:46 -0800
X-CSE-ConnectionGUID: LgZMMV2WREyi0P5lQaAEAA==
X-CSE-MsgGUID: 4WjKY60IQx6NWaiB8evFdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13938606"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:47 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:45 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:45 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SEVyPSFsV5cwwDV03mUNRj6sN3+awC+iGFhJUHXF0xmPuhS/lZqVKwIwowO4G2nyLPEnemDZe78pCE3BwP9aoMh9mRRJi5jlhbGQ+bAUJUtv8W5GerBbH9U/bW7xnXhju9BDp3lfYxhjU+TlaMDXn8TiUY3F8u214G5c5LSmLv8BpBQrj4WzPeyzTmAyOVlQbVm5kktkxXFGckP2QIiMwCEY9hp8FKbErjh2JvQXy8hBbmkwv35RIvnaL0OFot9khQwOoeqYJCYwhqdXKxU0O1FGyFP+nE5H0KUiQD54BVFlb5j0QVkw0m0u/9/0Sm9Onk7N4JGTRtu8BVl3Nz5QYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i6XfR/T3Y8hZ/NzWvAdAMQK3zUFlpHDij2CyY2lIVJc=;
 b=Ra5c2dF/ZvQ5XtdWaoIQB9skIf0DqJoCcUIphJwr3Ewx9eyRXkKry2iNOXKGcluO0DfhKerzEG2xHodVyWqehLyyjs7xNCh/9ra2ihgZSOrkPey3VBxzP1+6Siy6wa4ZLfOzDYM+IeiWGA0DsOPXztDe4+cv66YhBDOPhWFukBEYRvRWRF8HCQSYd1OJIljosrLXMFjMeT35AERx5zcahFoGaAzESk74Kc/WBrc/TMaE/yYvSOLmQkR+Fxsq9NQYepH1DAYiNLbc0QzmlfNJhSNOun6YOn2rNo2OSTOyN9clwzwc/cswa1D9N8QwKOS2ZvAJCNH586Sg4+kZlqP1Nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:29 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:29 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 07/15] drm/xe/vsec: Add the PMT telemetry samples per GUID
Date: Thu,  3 Dec 2026 15:10:11 -0500
Message-ID: <20261203201003.2301159-24-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0214.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e77a892-6856-4a56-d25c-08df517979f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261022105027099003|10067099003|56012099006|11063799006|261026121527099003|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261022115727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: HGhBr9hI7PGLjmT8MP1EezchEAsxXiv11TO6Amwg0TuQRCu7Sx/ikaLQX8ZAI9482aRhcZHF4QKFsZWhszCLQuB8SHWwiLtLFJ1Y+uQYdpjIxug1EUKpRmD7y1AEUp6LpvRkrSt8ihWJmBjWjw7qI0W/tGWEehReJe+CYO2jAICP55BYnOoGgv18Q0AYh258d056cGAJ41U5WfSwbkhYhGhmHHdWZ+TvZI63kSLHE08DqTREF4ZXK0FJ9uVVcT3k+gpAhQc8kSni64xIbzI1jY5RKKfNQlD3Y8wJywhQCCw6BPJwn8RVeDzhON9FQBz8rhrHYzTuWun98bcI2kG8ngztO4cIgMwZbifHRr1X28f6dkUZai6cOE+oAeWJxU+cidcV7aVoExDxZSjkr6ALnzXrtf9WF4NGOgqVs12AzutkCh8DGvhc2XDBMWUbSGWCk5nexKydNNYodjMmXGowcRu/Xqw90VzyYjvuM9RAbl2qPG4qEnopEHrU55UvPDdL1pXaVTqzvwxrfhP0XMcO9gYBcsVUGjDKELAKThcMNcJu3ppmbBDGd1zeGt4hnY03+w2LWXRSxyoMQNqmrtD2qofT8o0Xsq3zmAA+JaAh/ACx0qHJbg734/3TCuuQHh4n
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261022105027099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022115727099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Da0Z7eY9ujuIfWTxcKxZKjFGXxCpS/30xQCXJZAbMDGjUaRwB9PA+k+mYGoG?=
 =?us-ascii?Q?SWGS+EVWID0otsx4VQF+fSajQx0uITSWHp8a9MCPCJP53PI5SvZsUbQS2Njy?=
 =?us-ascii?Q?2FPm865nVEPrm3iPoH+r2Eo4FV1H17JK1udWj1Qb9eJ36L7BhtFSblO+HZ2b?=
 =?us-ascii?Q?AbmwmvTv8jMVthkMr0DQfZvo+9VK7b/JspJ/fLVA8eTZSftOYO2IDPHs3GgQ?=
 =?us-ascii?Q?MczRO0ORyQwaM96bapX5xCcVPv5SuPAt/t2nYSq5GPop+uV9O3EbjBti4XMi?=
 =?us-ascii?Q?YcGSIDo3K4iuTybA+EvcrBA3NEUzzBn5Umya59JaZvWVHIy5y3pgVhgWHf9M?=
 =?us-ascii?Q?4IhrTPbYQKoMuw8oYPhagoRXZXpaowRXTjYZcU5NUgpremIgZV8w9OkPRrk3?=
 =?us-ascii?Q?fU5wcUdy1zg1AgnyRiKNB6aZvgOoOCv08iLJMbtJreWl51i5MP3/pG8XhkM3?=
 =?us-ascii?Q?nJRCoiWJzQ++aNCVafeMOk9y94HsmQVxXEshTFPi7qO2POxdJTZF8si34gtW?=
 =?us-ascii?Q?3uCd5R68CMoHo8/sUsSBD9unAZNbMJXhKisSm06aBio7TNmnt20JpOW8TvlF?=
 =?us-ascii?Q?DMT1x2kRNhiVALbNEEoUU2KrK5Taoq+hGyy7jH4rrNG18Ii/EZg/GTSvlrSj?=
 =?us-ascii?Q?c9X0LTC3KyOHs5HPqTdQ+FSO/OPbPn4B5Q1fZ9j/kJdmdx/dxV7QbeVNmQpa?=
 =?us-ascii?Q?oBSi/RJR/+RoMAoBCvvxZrpY2vPsUJARVjzjWucS/vSLrACBx7m2+ycEugSl?=
 =?us-ascii?Q?5Q1GzJ2TBsCtNKUI0k9XCIIvELqfCW9kjuyLgDsBHF9EEka749h4fffecEBS?=
 =?us-ascii?Q?+gdE1c8a/nRnnT7ozG+M9h42MkZJ0aenS/u2ui9kYKK3Ip14SvOz7Jh8tTnv?=
 =?us-ascii?Q?Fsn+oIr1MouQFSP7mdNGF7uabQoiDLPbee8CEyIzlYiahzQ4Kik6B9lPC2pr?=
 =?us-ascii?Q?MvcJVlX4Jiv9AhIpF9lNkDYznCEIyjQVbJzDlBMZ3txygcVTiCAYevGWwSDj?=
 =?us-ascii?Q?dZ1LpgmcidltT+ErDftTTLW9upPXlnxL5WgJ4QG0i8gXCLPSruuyV7scUanu?=
 =?us-ascii?Q?aWA8eDZ4+W3l7WqO1ZG2r3Ev2glGFHAxmOqBnluJjKKilNeyetRlGwKrMj1B?=
 =?us-ascii?Q?mjlQvp5sMP/p32tG40kZxb7ze3kz/7yxED2akqAlfXFhw4WtwSwS7xROFvbB?=
 =?us-ascii?Q?zYMK5L2EiKcQP18wOJ32OmIGq5d09Al0mEFtrLJpiYs7s/3SYhpteSCuzg3q?=
 =?us-ascii?Q?Wjo/CKVkZicjxy6iR4Lmq5m2NLUG2yEDoh5eMYtO/+JEjidQD1IGOZqVo96G?=
 =?us-ascii?Q?/ifUJb0x7ag7Vdm0mWHBGRcHnqErveLlAX55Pp9tmyOV0E1nmCKRd6dowS85?=
 =?us-ascii?Q?ATc6k7HamMVBEg5mcywNevgwvFhuoDFw8QshJ264V338x8Tx8R/JGUvMexML?=
 =?us-ascii?Q?pT8U4u8qwpAQfRgJEYgWUYKrX6yP6HhKbQw5iW4peo2vzwWBdWh8YxPJ0RKS?=
 =?us-ascii?Q?qr2dffsAoqtHqnkEGJoL3i9IgvyPoWfy1xZ/YYWyHDas7HK7o81372EjZEmG?=
 =?us-ascii?Q?3v1Fn/DrM2kHpolzVJI143lR/Y0D8cV+WmFJQ7/5zsIaWp4v40Hhi92iAUVY?=
 =?us-ascii?Q?lisQbSI5OyIFxSXJr6mpgFD4+ASQylekxm4DYGbauZzP6dPenw5GFK+wDM60?=
 =?us-ascii?Q?aHoEF1HrcjGB+V8yGaR2gRWFdWwgnvg6hklWMv3cVl9RJ5KuxqobsWifxCAp?=
 =?us-ascii?Q?/oQyAGpd2A=3D=3D?=
X-Exchange-RoutingPolicyChecked: VaA4n6qS2hOwZmE0NsnO/1J0gcJdHkcTxK8XnDZwwSU/XR7fr+0qYY2HzBK1gHVrhDSoWKEVXd8uqAbrfxQY0+bLQ5eis7Bky1Ncc7rUDeykdNOy4E4lH9TJw3n9rK9cex5ODZCNDUjkQLFqJxBNE5XlZfEvk52BAZ6VndycSmCwRS8gCdBStb9HdROtLSH9F7hFmp9BLAY2M/LEK+zpVZl4c3mgHfzm/9+Estg1eJFS1TQSWSDo0pn+HbzN4vZe7DOdgwlTIdn80QW3ui55iAKjdyuHTBKCG7pEI6Ql49OYzwXjMqIif01bhNYop+B2Ouib1uuMRpNyHcw57g+vcg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e77a892-6856-4a56-d25c-08df517979f3
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:29.1404 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /6EDCuOSAEKfjQWGcd+h9FD7zjODDEfvlWbDWy2VXDteg6Cz47la+tAUtRbCCJaxa8Ay1/LHnI3MArAuoP1ltg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9231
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The definition of a PMT telemetry sample depends on the GUID of the
telemetry, like the Level Zero sysman keeps it, but xe reads its samples
at fixed offsets on any GUID.

Add a table of the PUNIT GUIDs, grouped by the revision of their PMT
definition, each with the samples xe reads from it, written as in the PMT
definition: the sampleID of the SampleGroup, and the size, lsb and msb of
the sample in it. For instance, the definition of the BMG PUNIT telemetry,
GUID 0x1e2f8200, is in:
https://github.com/intel/Intel-PMT/blob/main/xml/BMG/PUNIT/bmg_punit_aggregator.xml

A sample like FAN1_PWM, defined there as:

	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
		<TELC:sample name="FAN1_PWM" ...>
			<TELC:size>16</TELC:size>
			<TELC:lsb>0</TELC:lsb>
			<TELC:msb>15</TELC:msb>

is added as XE_PMT_FAN1_PWM in enum xe_pmt_sample, and to the table of
each GUID that has it as:

	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),

The size must match the lsb and msb, or the build fails.

Add xe_pmt_read_sample() to read a sample as defined for the GUID of the
device. A GUID that is not listed uses the latest table of its platform.
The samples are added with their users, at the offsets xe reads them
today, and with a note where the PMT definition of a GUID has another
sample there, so this does not change what is read.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 134 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h |  13 ++++
 2 files changed, 147 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index cb62179e48c9..136622c2501d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -753,6 +753,140 @@ int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
 	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
 }
 
+/*
+ * PMT telemetry samples, as in the PMT definition of each GUID: the sampleID
+ * of the SampleGroup, and the size, lsb and msb of the sample in it. For
+ * instance, FAN1_PWM in the definition of the BMG PUNIT telemetry:
+ *
+ *	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
+ *		...
+ *		<TELC:sample name="FAN1_PWM" ...>
+ *			...
+ *			<TELC:size>16</TELC:size>
+ *			<TELC:lsb>0</TELC:lsb>
+ *			<TELC:msb>15</TELC:msb>
+ *
+ * is XE_PMT_FAN1_PWM in enum xe_pmt_sample, and in the table of each GUID
+ * that has it:
+ *
+ *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
+ *
+ * A sample that a GUID does not have is left out, with size 0. A sample that
+ * is read where the definition of a GUID has another one notes it.
+ */
+struct xe_pmt_sample_def {
+	u16 sample_id;
+	u8 size;
+	u8 lsb;
+};
+
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)),	\
+	.lsb = (_lsb),								\
+}
+
+/* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G2{1,3}/rev1/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G2{1,3}/rev2/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G2{1,3}/rev3/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
+static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
+};
+
+static const struct {
+	u32 guid;
+	const struct xe_pmt_sample_def *samples;
+} xe_pmt_guids[] = {
+	{ 0x1e2f8200, bmg_punit_rev1 },	/* BMG G21 PUNIT rev1 */
+	{ 0x1e2f8201, bmg_punit_rev2 },	/* BMG G21 PUNIT rev2 */
+	{ 0x1e2f8202, bmg_punit_rev3 },	/* BMG G21 PUNIT rev3 */
+	{ 0x1e2f8300, bmg_punit_rev1 },	/* BMG G31 PUNIT rev1 */
+	{ 0x1e2f8301, bmg_punit_rev2 },	/* BMG G31 PUNIT rev2 */
+	{ 0x1e2f8302, bmg_punit_rev3 },	/* BMG G31 PUNIT rev3 */
+	{ 0x1e2fa030, cri_punit },	/* CRI PUNIT rev0 */
+	{ 0x1e2fa031, cri_punit },	/* CRI PUNIT rev1 */
+};
+
+static const struct xe_pmt_sample_def *
+xe_pmt_sample_def(struct xe_device *xe, u32 guid, enum xe_pmt_sample sample)
+{
+	const struct xe_pmt_sample_def *samples = NULL;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(xe_pmt_guids); i++) {
+		if (xe_pmt_guids[i].guid == guid) {
+			samples = xe_pmt_guids[i].samples;
+			break;
+		}
+	}
+
+	/* A GUID that is not listed uses the latest table of its platform */
+	if (!samples) {
+		switch (xe->info.platform) {
+		case XE_BATTLEMAGE:
+			samples = bmg_punit_rev3;
+			break;
+		case XE_CRESCENTISLAND:
+			samples = cri_punit;
+			break;
+		default:
+			return NULL;
+		}
+	}
+
+	return samples[sample].size ? &samples[sample] : NULL;
+}
+
+/**
+ * xe_pmt_read_sample - Read a PMT telemetry sample
+ * @xe: valid xe device
+ * @sample: sample to read
+ * @val: returned value of the sample
+ *
+ * Read @sample from the PUNIT telemetry, as defined for the GUID of the
+ * device.
+ *
+ * Return:
+ * * -ENODATA device is not active
+ * * -EINVAL unsupported platform
+ * * -ENOENT the telemetry of the device does not have @sample
+ * * 0 success
+ * * or any error from xe_pmt_read()
+ */
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val)
+{
+	const struct xe_pmt_sample_def *def;
+	u64 data;
+	u32 guid;
+	int ret;
+
+	ret = xe_pmt_get_telem_guid(xe, XE_PMT_PUNIT, 0, &guid);
+	if (ret)
+		return ret;
+
+	def = xe_pmt_sample_def(xe, guid, sample);
+	if (!def)
+		return -ENOENT;
+
+	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, def->sample_id * sizeof(u64), &data,
+			  sizeof(data));
+	if (ret != sizeof(data))
+		return ret < 0 ? ret : -EIO;
+
+	*val = (data >> def->lsb) & GENMASK_ULL(def->size - 1, 0);
+
+	return 0;
+}
+
 /**
  * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
  * interface
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 14d57374678f..82f1ccacc89f 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -9,6 +9,18 @@
 struct device;
 struct xe_device;
 
+/**
+ * enum xe_pmt_sample - PMT telemetry samples read by xe
+ * @XE_PMT_SAMPLE_COUNT: number of samples
+ *
+ * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
+ * telemetry, in upper case, like XE_PMT_FAN1_PWM for FAN1_PWM. The samples are
+ * read with xe_pmt_read_sample().
+ */
+enum xe_pmt_sample {
+	XE_PMT_SAMPLE_COUNT,
+};
+
 /**
  * enum xe_pmt_record - PMT record a region belongs to
  * @XE_PMT_PUNIT: PUNIT
@@ -28,5 +40,6 @@ void xe_vsec_remove(struct xe_device *xe);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
 		u32 offset, u64 *data, u32 count);
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

