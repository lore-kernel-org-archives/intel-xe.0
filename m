Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB60606A680
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 19:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=URZh4gnt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCFDF112BC1;
	Wed, 16 Dec 2026 18:59:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 764AD112BA3
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447585; x=1828983585;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=DRvYJai0DnbBStbtZ4fGPewONsjwoHLJkkYckiiq50k=;
 b=URZh4gntMa4STuOQMzApXPylmdDbePEiD/iYb36/v14w4oABRIY8WMY+
 dGfUtc75CUbFGP67QWDZWFIcqJqn/TUyAPo+nflcA1p6S/bFqhMafCt4P
 RGKoJnAaBIQnZVBRsn+j1OO9nwe5N2n0zNTWJMaD3x+UxwCL62zyEKxph
 P6saXfR+nO2jJhacA9D6Q1MG8Q3qKF732575S1WO1NeWIl0SjduJwxB3K
 P+WLYRsUZXncSauUt3OBS13n6sbDZaAJuEHl5GI+kGhT9Kl7UMuvuY0ax
 OSjw8ZnqLTc/bp8iqRp4bSGRmLfb4yiDtbjqyyAjBcmFAgsN9iBK9TWcN A==;
X-CSE-ConnectionGUID: a/qJlYheSYqM2SwPd9Is7g==
X-CSE-MsgGUID: aFyj4DL7SCC9D94dDd4yCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6552784"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6552784"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:42 -0800
X-CSE-ConnectionGUID: ViiedKvITDS/chbychoQpQ==
X-CSE-MsgGUID: r9Lg9ZHeQBa3bLoUnuIV8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17196991"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:39 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:37 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:37 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AdCPV/GM/gwfaNC4usXV8UEsfToKhu9sfjt/lcgmyjx+/3f8y9bnU8TwGSsbig9KINVE0oO1irf/lJj9MfdFs/4zJj6kJs+nHZBmb/Wzn9K0yGtBtwLYnmG0RB+1wtOz0m/8OD53Hx2/G8e1+63vWketkThsX9pm0AlloZCJdAt8sg/o2u70zFBaZUohTCFff6QGTJpR7CX+vTxc4cfy3+HgsYNS+CTweUgc4YFNiOZmS3NmWXoGLQM15Za/bonzsy97eZogBrE3FF1OcwxeHv4q+UEsz1HAp0sow5BBxe9QA4v6EGputB5Q9LtTV43LGm26eQiQ8waE0B1kNrLCDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DRvYJai0DnbBStbtZ4fGPewONsjwoHLJkkYckiiq50k=;
 b=S6xSysJImGJmeAP3sYz0LwOUcvRIq4wLmIaFo9vZ456p/mPajg9S43zACNNOclWWIf6cchdsXk4KD2W9KZI81GrCkKaeeqgKtRolcme8UTzPxrUiYHqESjix85HOXFDtYlU+xfMRNC5JEbMPTwcW4CIvFy1yAMOIgd+3Xpk9s3zRVLxcq743r1qKolgur+/eOrK+aq4yWJuZzOtFyBL7RsfBwrUt3yewQ7gRESSEspuozwMcQ4nHDFWiqXHpVaLL4D0hkgmp6V4AD7Xg5rmnNWZuTnV2snCUWPqJwGqBr9QNz+jNPUiyAk9ajJPF0WIe2INHiu1AAzLDXU+9PbgaYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:24 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:24 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 09/15] drm/xe/hwmon: Read the BMG energy and fan PWM as PMT
 samples
Date: Wed, 16 Dec 2026 13:58:12 -0500
Message-ID: <20261216185802.1920764-26-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0239.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::34) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: ebdf05c2-7564-4357-4b7d-08df5ba6b339
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: yqaT8HKqGfdAHjqUIaH2b3mWgYNawYYy1klp3Y7bcGeU2LDkh+cHw4fq0j/hS/d0bv4XdelQB8j8HblYwUI5uZJrjCb/2u6oedaPj9dF5ahklNhqqz2W63frujop/11wR0s+YitUydeS6IlAEhlIG/o5VWXYuePPkCdg1fhJinGLLZr6Sd4pEdjNpVSRgD01YnCw8uz8hxvE1bKm0mBkGR0o3mTNeiN/eX7Q7/sfq+8afNvAfevRjKOUYBGNz8w+Pprure8rfWoAXoxFLFwrsP7yEUuqsD+yV76mOrpZX5ius2D7rsFgqJBkg9cc7QmaHXYCScsqN9OpDX6ZHvImKFkVC0fb1/i6deoKgogUkBs5dCpmJ2AsoP6XED+5O6F4jBajDqgDN7CIh3B6n1OY+HRQCBx4Uue/7CHi/72Tp764HPEEdCrYnx9KCFrCTXQDEoGDtzpSiOAUNQbwEp53SmG59yX3JFH0BzfRXJp+/lUtAOKqxLKm9TdU17wpCT0E+wEerI/6nWaZnCkxbmxgOGoL2FoRNhsiHngG3i+m7z6+OdqmsuEtP6QBQ9RSdW7pTepAQpEVuCXojse3BhB9QPVqwP3w5obja+EM2tQUf4HkGojGBw6l2H4u/WvgDkJOjjNZT0EeI9KVvompcZ3jZRmENK/IbQOk8pQPib/3+WY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2Jt6yqwo4ioChnfSlZibym1kxnAHkQ2xY1z8+Yb/CqRPQ+7Awv37Dgf8A4lQ?=
 =?us-ascii?Q?k2PPEk5q3P/p1dy7P+Zjzkp3vIh4RG982AaRWN0LO+YPiLw8287s8O4eDQWZ?=
 =?us-ascii?Q?NytVNO14lQ0H0LEjGWcIAL67iuPXMj+8ph6Vr6yOY90YqgJvCk/IPJUb4NbS?=
 =?us-ascii?Q?Ic5FmsHHGFtDXCqzZMn+HL4BwBZm1Pju2nQI/maXCjvFQtm0I24TuCL2KnBK?=
 =?us-ascii?Q?nrURX9whdt4XR2pX1H4L7e8dW76kZxMW5KOH1AE75V9Jr7iH0xt8SEqBt8Se?=
 =?us-ascii?Q?JTpTUZaMjUEdid/7iZMTzBNyxEJ5yhAh+FqsceHc2QLLKqTUCRADgwTAb/BE?=
 =?us-ascii?Q?3JjpNaBA5pfVkafNycou+tCp53Ul5XOnQ13uCV7OE2VZnGDsMUJqvcn4Q2dp?=
 =?us-ascii?Q?hTspMy3yTlZQXYLJmR9YCv2/h4CIK7Nnohjc7fhd7JAK/7PGyR9DJq8vK6ox?=
 =?us-ascii?Q?uvL21x+YoTVj3O77aWSRPI4AuDBA9g35nD51zN/NBgo+wfqO6zRXHWKg0GFz?=
 =?us-ascii?Q?Bsx23/Bhm3DpWminCwqeDC/LoGK1nrTK3gFvVXC1xYZr3fN4Lu5FlcU6WLY2?=
 =?us-ascii?Q?OqlyKH0C2v7jlHi6NVxHA7zlFyBoWdPdmXzsmb0220zm0TzruDOiU0faK+Cd?=
 =?us-ascii?Q?H3auUG6CYuLgz/BCK0tHParn+RqOs+JnMFMMqUd+syBRWZnobqF2xeFV6yS9?=
 =?us-ascii?Q?82jMDUMw70ldA+Jp0u7s43tMbvn8pnHBWfYaIUaHzVKBt9safeD0DLKxeVtQ?=
 =?us-ascii?Q?3V+8sTBkDbn3c/5YAouGoqQQdbF6P7PEB2fTmSRtMaK0eZI1kI+6Ri8ixdIi?=
 =?us-ascii?Q?45XWuT1Fgr20ndnu6d44yvgr/TZ1v3tSn4qm88vrKK+udHfwJH5C0uwWlJ/A?=
 =?us-ascii?Q?O4BVJ2JW4QvI46t3VmEzl93B7aNn5qQ/o1ZBsPjVRGYkO0eJ11/+oR/ngmhb?=
 =?us-ascii?Q?twdn6sLRiicg9BJKN2T6cGbMLxgjG0pEmPAoYM528Ou8xacgPhTRefDYfI7V?=
 =?us-ascii?Q?gVuoliUhh71Fe+dSNHlhpQVC0fxzI6MYv0cL8C2Mmwii+0kALRFBGpFjtctG?=
 =?us-ascii?Q?YwVl+HFmLFLXt8xOLIsdeIphfW8QAifw+eof5Z2Xzukpf3E2f/U3qnzqhS9K?=
 =?us-ascii?Q?JvWkGZ+0FYAi/dfNdjdjtynUcAPxZL24r+4g8SDHSDOpzgX+AznYUb+0pcS9?=
 =?us-ascii?Q?g1ATaym1FZinAWZ862epNc+ISiHI9AKggBNx06qXmTgvjqoIXUP1AHmuknsB?=
 =?us-ascii?Q?qf0RaHSoIfW+z58UeQVacUXWE4CHlztVtMSEJpRfkzgWiF1ACkWHl1Qd2f6c?=
 =?us-ascii?Q?Sy3Zs28ivM+PhmZSgudZdiZDUlksUZWk0ZO93SiV4YGIoiCe5qqoNM1ptQ0a?=
 =?us-ascii?Q?Ek5PPE1T9AGwmkXnEC1gQSZ07qfxKQQrZZRfxdPMawqHWUcVW5BEjFVD0hmt?=
 =?us-ascii?Q?GZ69sk9vTuy4yc+Y867aTbyLmzSn4eSSXJF5zz4jochYlybLEWCJ/QNQlPzN?=
 =?us-ascii?Q?osp42qdj7AI3c8PWxPnW0UDaXToGxGUUrgaXX8wcsQ2gHW/sU99wXHwtk4Jw?=
 =?us-ascii?Q?+//peYyFvHKi9G/wnz74mk+fN2W9FwAW2bMV7M17adaWdOkOEfSgc6M6WPkl?=
 =?us-ascii?Q?aPVqme3BrwRnKgTM/fHF6fen4nJ9p3CzwaaOSsQ7fa+nF/sHr7HGQp5dWa3n?=
 =?us-ascii?Q?+8BJBmxaHlFWBRknbQdsW7I7PPGvMR1ENZfpZJxR47ShkeXkdoaYXNkMUGi6?=
 =?us-ascii?Q?IBJOORbfdg=3D=3D?=
X-Exchange-RoutingPolicyChecked: iVNIMn55dVW8az74grveCmw9P9a6O2pk2JJ/SQBJv4BqzUFE7zUxnHowRUIXrtQckmwcl6nJP5ZuvS3l3CkdDfcTgPnSDdgV2pB96DNG5p0suR3Y/QhxdMxdYazcPq6txbCUkTcJXU84ZbI7cE9GYf71EVg4Gy9udkjUIfaljFb9Ez4tWe2OyZ+xaPqGLpSq3sFrgq6HmaE87NsEPGp8PiAj8w+djuV+c43FEw8S+z3fPRmjV11vGqUgoYcn02SY36L7NHC/T5IRafLQqfueEGL87IjVvDdlK8Zm4ycDpUkkdMcjvK62fa4NpB1Fq6y64CPNqULW6M9U6ZisrweEgQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ebdf05c2-7564-4357-4b7d-08df5ba6b339
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:24.1460 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4XbQ5vfxirrh8DCEf2Ha0XrVdDI9saR5QDY3xR6TwvBqQd7EO3jToPZX+E01SBtg7QqPmjrhBosMPso2891++Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5239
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

Read the energy and fan PWM with xe_pmt_read_sample() instead of reading
the qword at a fixed offset and masking it. Add their definitions to the
BMG PUNIT GUIDs, at the offsets read today, and remove the fixed offsets
and masks.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).

v7 (Rodrigo+LLM):
 - Check the sample in xe_pmt_read_sample(), and document -EINVAL for it,
   now that there are samples (Sashiko).

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  9 --------
 drivers/gpu/drm/xe/xe_hwmon.c    | 36 +++++++++++++++-----------------
 drivers/gpu/drm/xe/xe_vsec.c     | 21 ++++++++++++++++++-
 drivers/gpu/drm/xe/xe_vsec.h     | 10 +++++++++
 4 files changed, 47 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index bf4c3959a91f..4e6f659150b1 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -11,15 +11,6 @@
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
 /* PMT telemetry sample offsets, see xe_pmt_read() */
-#define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
-#define	ENERGY_PKG			REG_GENMASK64(31, 0)
-#define	ENERGY_CARD			REG_GENMASK64(63, 32)
-
-#define BMG_FAN_PWM_PMT_OFFSET		(0x58)
-#define BMG_FAN1_PWM			REG_GENMASK64(15, 0)
-#define BMG_FAN2_PWM			REG_GENMASK64(31, 16)
-#define BMG_FAN3_PWM			REG_GENMASK64(47, 32)
-
 #define PUNIT_VERSION_OFFSET		0xA0
 
 #define XE_PMT_BASE_OFFSET		0xE0000
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 194b84cf4015..767c6b29e114 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -26,7 +26,6 @@
 #include "xe_sriov.h"
 #include "xe_pm.h"
 #include "xe_vsec.h"
-#include "regs/xe_pmt.h"
 
 enum xe_hwmon_reg {
 	REG_TEMP,
@@ -806,18 +805,16 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
 		u64 pmt_val;
 
-		ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_ENERGY_STATUS_PMT_OFFSET,
-				  &pmt_val, sizeof(pmt_val));
-		if (ret != sizeof(pmt_val)) {
+		ret = xe_pmt_read_sample(hwmon->xe, channel == CHANNEL_PKG ?
+					 XE_PMT_ACCUM_PACKAGE_ENERGY :
+					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
+		if (ret) {
 			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
 			*energy = 0;
-			return ret < 0 ? ret : -EIO;
+			return ret;
 		}
 
-		if (channel == CHANNEL_PKG)
-			reg_val = REG_FIELD_GET64(ENERGY_PKG, pmt_val);
-		else
-			reg_val = REG_FIELD_GET64(ENERGY_CARD, pmt_val);
+		reg_val = pmt_val;
 	} else {
 		reg_val = xe_mmio_read32(mmio, xe_hwmon_get_reg(hwmon, REG_PKG_ENERGY_STATUS,
 								channel));
@@ -2625,6 +2622,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
  */
 static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
 {
+	enum xe_pmt_sample sample;
 	u64 pmt_val;
 	u32 pwm;
 	int ret;
@@ -2634,27 +2632,27 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
 		return -EOPNOTSUPP;
 
-	ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_FAN_PWM_PMT_OFFSET,
-			  &pmt_val, sizeof(pmt_val));
-	if (ret != sizeof(pmt_val)) {
-		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
-		return ret < 0 ? ret : -EIO;
-	}
-
 	switch (channel) {
 	case FAN_1:
-		pwm = REG_FIELD_GET64(BMG_FAN1_PWM, pmt_val);
+		sample = XE_PMT_FAN1_PWM;
 		break;
 	case FAN_2:
-		pwm = REG_FIELD_GET64(BMG_FAN2_PWM, pmt_val);
+		sample = XE_PMT_FAN2_PWM;
 		break;
 	case FAN_3:
-		pwm = REG_FIELD_GET64(BMG_FAN3_PWM, pmt_val);
+		sample = XE_PMT_FAN3_PWM;
 		break;
 	default:
 		return -EOPNOTSUPP;
 	}
 
+	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
+	if (ret) {
+		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
+		return ret;
+	}
+
+	pwm = pmt_val;
 	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
 
 	*val = pwm;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 0f1f425639b9..ede0cee8e872 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -823,14 +823,30 @@ struct xe_pmt_sample_def {
 
 /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
+	/* Not in this revision, which has the ADM_* samples there */
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
@@ -899,7 +915,7 @@ xe_pmt_sample_def(struct xe_device *xe, u32 guid, enum xe_pmt_sample sample)
  *
  * Return:
  * * -ENODATA device is not active
- * * -EINVAL unsupported platform
+ * * -EINVAL unsupported platform, or invalid @sample
  * * -ENOENT the device has no PUNIT telemetry, or its telemetry does not
  *   have @sample
  * * 0 success
@@ -915,6 +931,9 @@ int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val
 
 	xe_assert(xe, !IS_SRIOV_VF(xe));
 
+	if (sample >= XE_PMT_SAMPLE_COUNT)
+		return -EINVAL;
+
 	if (xe->info.platform == XE_CRESCENTISLAND)
 		record = XE_PMT_CRI_PUNIT;
 	else
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index d0844a2d13f3..87140aa747b0 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -12,6 +12,11 @@ struct xe_device;
 
 /**
  * enum xe_pmt_sample - PMT telemetry samples read by xe
+ * @XE_PMT_ACCUM_PACKAGE_ENERGY: package energy
+ * @XE_PMT_ACCUM_PSYS_ENERGY: card energy
+ * @XE_PMT_FAN1_PWM: PWM of fan 1
+ * @XE_PMT_FAN2_PWM: PWM of fan 2
+ * @XE_PMT_FAN3_PWM: PWM of fan 3
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -19,6 +24,11 @@ struct xe_device;
  * read with xe_pmt_read_sample().
  */
 enum xe_pmt_sample {
+	XE_PMT_ACCUM_PACKAGE_ENERGY,
+	XE_PMT_ACCUM_PSYS_ENERGY,
+	XE_PMT_FAN1_PWM,
+	XE_PMT_FAN2_PWM,
+	XE_PMT_FAN3_PWM,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

