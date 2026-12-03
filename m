Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5249606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hEOvwGYH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A673112B8C;
	Thu,  3 Dec 2026 20:10:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EAF010E78B
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328617; x=1827864617;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=wR5ZTstf2JpmypH/FIruxeAzfU3dH7rYsCPbiG39STI=;
 b=hEOvwGYHSqOOosMEy8I4rH+E3ML5GwUC2bVWtqes1ktfZTjQ4itnm4iK
 qyZq4CxzpBCMm7tjCKcxArEfI/AVqLBw9WsSBo+TgTQURp0fU+y2V81o2
 SmYhTyW0XPRrJXS5Cvnc/Wus5ryYyxWPfvpFLSy10MWC1j7OlQ9XaEjEQ
 MBHXD/f81zkYbPOSKe6hZu7RkN/2Bhx8lHi8ixKiCsDg4xtWCpmkc273j
 yhZtsjvjhHdRlhMkv7SJq0NRF2Cfv64OhxbEhu/8NVe0N6zMwTV++Hogf
 oOvLwOjdRJMTnVWP+z9dnWkCb+I/nrISfvUweN97+pwBAOA7lOCDSpyYt A==;
X-CSE-ConnectionGUID: 0jKTbCSIQtKxaU28wtuTrg==
X-CSE-MsgGUID: IP9lDrwBSl6UGXNN4hFerg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5407223"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5407223"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:14 -0800
X-CSE-ConnectionGUID: pgtgvkafSHWXeA9o3jlqiQ==
X-CSE-MsgGUID: NonVlJC5RQW56UVkzTU3/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13724271"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:13 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:13 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.58) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PJ9GsHVNDJVFe83ywenIi6bylKEKSCnn2gi+82hj6QzoBOUfBgtjICun1S6oMqzNCC/vSquclAxLCTBNZwZs0FljG+9wVmrFd/gI7AenuRyfVp0JAc+JJJ7ojYkNReKjbhHsbEdrni6JAQrZ0FkuQWA4jYbk4GU+wZBRKFnztiwHZmKR0i24mBc2Hx22oeNqGjAStdeB18vZOqVyxOo0d3aXKdKvnjigOD0zxt2Q5Dvu8l3pQ8ehYFKMJbeYkQdum9+ds0JnSA104NmuSez6U4WrJ8dN2GdA+SpbCSK2aXtUYJ4xCrRH/iNkmZiMMzOjfhOA6VoEva5EIAFJ64tK4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wR5ZTstf2JpmypH/FIruxeAzfU3dH7rYsCPbiG39STI=;
 b=kf/7qW5ktfz2Xo9fHLl5laPxlNI9DaR4Ri2aU11YcJtrvVsMfRNP6IKIwHWhdt05fv8LX4+X93S08yDrVlmkL4rAxA5vkvpHUH8/A+chAe1vP/dzR/blXPk0hDoN7HO8DBi++DwQ1VNaAifVFbbuGH2irFUi1oefaUXEpKUqB4BcY0HG4zt2xjZNIM6WDF4ytCgIQsMiqWhTyhtXANyie/HXDc2ohmzcpDZVtPnIneQz4jpMrflGPKSWmxk5AHn/8IhB9wRKnF2I2Lp0NBoYYOTeE2JZCOQ2CYZfMPAF5gLbg7BYA2sFEplfRoOym1+iByeo/AM+B3MCA4LMH2q4hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB6975.namprd11.prod.outlook.com (2603:10b6:510:224::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:11 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:11 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 00/15] drm/xe: Read the PMT telemetry samples as defined per
 GUID
Date: Thu,  3 Dec 2026 15:10:04 -0500
Message-ID: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0086.namprd03.prod.outlook.com
 (2603:10b6:a03:331::31) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB6975:EE_
X-MS-Office365-Filtering-Correlation-Id: 7355d6f0-f454-47d1-2773-08df51796efe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|11063799006|261102123227099003|261021123027099003|261009223027099003|261021121427099003|261026121527099003|18002099003;
X-Microsoft-Antispam-Message-Info: NGJmRp395CyHqv3b2xgtRXAOI3eC5S1iZyFIntmzkBnboK0BfVYewxoqdqizoUBtnmbZdReoqTsox0qtCXtkr1Y/PFjPjR4DVlwtuf9SKo5qzCUaxp5Y7Ead2okoG4fZLjnjhC3Zzr88hJSCErMuctRq/D8ihVDeUCd8meXKOIQhQCt+jJ8db9TFc/oScAjRanJIJWmMuOpEVXDXQb+z7ntcuVgtSztQpVREJgtkKvpwS9irprhzqM5sTVC0Csa09U1TUYcYDhK46sVl8VH2uCXJ4dJ3TdQFWrmxTdkL81mlW/aZsKKLYzlpARu2Vt035NEdNM71q+gqRdC0spiCectXsNNPkwE1vZquvPyO51EjDM3hPPprw0BDgnrT5XZRTVpuWhBszqeqX4W4mBLIPSY37dOF1zUxdkFyisfcfgbI23VHDDgcz2DEcVUWpm56sXa1DRwNf2esRNhRGDc8Ctbrqdu1Xn9JbPkV7unO4q6C25bxQ1kSH7Vtf5yLHW85Xeko25v/YjTg4dvRa4iNn1/7NjxigneJSgBUzS778Ihrj2X/HZTX5pJCyDySaPrgY1CfFEn8eHNfbQk60TYj27OdUB7/tc14N7N5EkG0JjI+ueETe/PevaNyQlXqxsWQ+xxSFoA9qoaEKt555DAP5NJoG4xSgDxAEtqJn3kvffY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(11063799006)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(261026121527099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zJIy5z7cl4ubDdA/lAcQUUM0BZBeyoRIdVfEPgZhsRhUN2UEqVxSdrVA3VlM?=
 =?us-ascii?Q?N5/aaraN4R3Av5xKx9RP3pTrDMyed8kZHUYQ2ZsS8S5vndfxNi1CetVzlob0?=
 =?us-ascii?Q?JaNtWnM/9XJ4/gML9Z7GdVdXg3VLMip8MDImngxOLg6btIYJX4z0VrisPkxd?=
 =?us-ascii?Q?dSV1E/GwKJROHuCdgbALaFlI3OeuxRa/o26+U+KKWz/VQoZoRGtAM2KtbE7v?=
 =?us-ascii?Q?NfdSHB/jbH2OZ+BFNww1i4nfaMKiY1+q3yAeQvSaJ+W/xZlMnWDr1H16iUYD?=
 =?us-ascii?Q?30UElRmJnNVe3XgVSAIrBV8chs+UfGC/CwEG0IYH4AQpdYPR7oRSWyVtOlyv?=
 =?us-ascii?Q?q5pRNE+Ph05oak8ZXD1+g0YKteDyKpL3Sthi2z24VcJcXPzNI0PJ+aujwzmP?=
 =?us-ascii?Q?NDV1l6GEgSDddYJ3nyes7tPEsvRRSeAj4Gn6ppnVMyjnOVfGFsHCBg+X5Yvd?=
 =?us-ascii?Q?IosS06ckA4W/dhvDkv6/wC3feNitHdbnh1GfCrL1tE2fgyLQT6FH2ce++ZIP?=
 =?us-ascii?Q?eYZ2aO9psD/aQ8r1XbLeVxe5gOVKHw9aWHrO5k3pGPHhRgENxqv6q9tImn+H?=
 =?us-ascii?Q?W9KR04OzY78IG1TmVXdw/CvgpkX6dqEr23A6xw/PGwHJMPdVPih8ZFj/5NrB?=
 =?us-ascii?Q?q8BhWcpzYjumEg1RMR6EcXbXV//WqAXwhnmB+NkJQptOV1rjG0GRHXSOnY56?=
 =?us-ascii?Q?P7Rl8ZLgmdGDrsoDgLIWYLGCD8awPGhbAY0/F3JF1l8cVUuOCao6YevnBm+D?=
 =?us-ascii?Q?lC1Yl6wdAbS0fts+UKuGDvB+odo9aslVK2PH69FyJa9Ics5RoAjU+gdxu40R?=
 =?us-ascii?Q?Dv29tUNIso9oMhgqTS78Wq3O8rxCvsrQXwm2wlZEcMxKwxr/5gLRXskgNZny?=
 =?us-ascii?Q?Jg4E0R0TzH9YtYeSyWRtzJLyMZd/otiOdFn1KROK5ROzSqxfpaFRyJi/pQtf?=
 =?us-ascii?Q?LzWWD8bDsk9uu9G+324LQ9jcRxarx5Fk8zfuQyN6YrehlyksHOpWvDtKFY3L?=
 =?us-ascii?Q?i8aQx6bfzcUND09AZwxmHqAH1Qtsla58qALlB/ipQvKKv/QpWL9e9hqeuJku?=
 =?us-ascii?Q?fdQHygiZzW7Win5Op2IYGvpSV2RMoy8hiX3twJZxkg88ywMqlf1IATpZW7vU?=
 =?us-ascii?Q?mewtDrOl91E21DrSEJRL8z7rEGrxr7qPfcJFT3QaxfvzwU9CrTYg8nNOgFIl?=
 =?us-ascii?Q?feeryZvhDsBM4c95tusFhpWOYC+/O+pQYgxNKYgtQ/seXKKYOLEUnNNcJtVO?=
 =?us-ascii?Q?CPTW+EGGfKrtn6F95aLb6F8z04XcovYMSXhnyjkbEdnogFIn2UtPBLpW1l1N?=
 =?us-ascii?Q?m+6kRkTyyYZapnAUhGTJD7brbPhJwT8da/nuqKlBpK0mQ5gRCj+AhKc4zw66?=
 =?us-ascii?Q?0+9gU28XeuteCd92KXf5a6pTMeZ+FWqAR/uUBWvS+gnxKL5+1UpoJmyFlVLZ?=
 =?us-ascii?Q?PeoGNdgnoyr17M4AZ4y1Tt2MkJZdJaW+a2PbKNF3DYDlL/F85V2jU7FAwslj?=
 =?us-ascii?Q?tmco9XnwgqNJSZRjFPklR1n2RNAExt7c/1ufIpu7VlVubuRN4Vt2BpiKx94Q?=
 =?us-ascii?Q?01pyzRv+IyCqY4279UDnXm78zTj2u5cuIVd/feHH0X5QzFP6eCphHHifVnu4?=
 =?us-ascii?Q?BLb1OlyCtSfWq76HNHBNv02ODjKS0SYzAGXqp2aCT+6xPotPg+ux2mU4AFrV?=
 =?us-ascii?Q?Hdx65HLtRCFKDOzUupxAp9OjMw6J0ECR47oQJs8IRrtM8Rpe2YWDUMAhaS6L?=
 =?us-ascii?Q?Ruf8cwhbjg=3D=3D?=
X-Exchange-RoutingPolicyChecked: I9cd0ALfoP2X8f6J4zTTTXcet6ZWw/9W81qECz28+IxAM63zyGCRtVqiVYRIJa6YAykWxJGfDf491coivJU+/YITVbDyrX/+q+HeFAkH6cl8rzM0Ysa4QzhqLNDXaa8PRxqcEK2ercxvDc1rNUVQWanD8N3ylv1ehNO1sV4lSMEc6TQbAuakOqSH6+OVO0DuFcFmr7c8qTXqDAYKHGiCgc7PsBUK6N+LP9kebB3f8fleC6+IoHhQmxEI/4uzGCoqH5ygIZOBTzxHuADWsN6G+IGOW2N8g3W9qwMm4XKGWma2VdIy0nNQ3uC9BkmGB2AkOFli0WXnd70eh+ZGr8ljug==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7355d6f0-f454-47d1-2773-08df51796efe
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:10.7349 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f68f182ORhvPazPuG710TBmL/Asyc//l94R5yvXyiyK/4wGGMww4b/RLPuPUEDmHsA4RQC33ogJ6me43GFzRAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6975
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMT telemetry users in xe read their samples at fixed offsets, after
getting the GUID of the PUNIT region by hand. The offsets are hard to get
from the PMT definitions, and the definition of a sample depends on the
GUID of the telemetry, which xe does not look at.

Patches 1-6 add xe_pmt_read(), which finds the GUID of a region from the
PMT discovery entries, and move the users to it.

Patches 7-11 add a table of the samples per PUNIT GUID, written as in the
PMT definitions, and xe_pmt_read_sample() to read them. They read the
same offsets as today, with a note where the definition of a GUID has
another sample there, so there is no functional change up to patch 11.

Patches 12-15 then read each sample as defined for its GUID. Each has
the behavior change in its commit message:
 - 12: no BMG energy where the PUNIT telemetry has none
 - 13: no BMG "Package G7" line where it was the ADM C6 residency
 - 14: the pcode major version is MAJOR_VERSION, 1 where it showed 273
 - 15: the CRI residencies at their CRI offsets

Tested on BMG (GUID 0x1e2f8200): patch 11 reads the same as drm-tip, and
patch 15 changes only the pcode major version and the G7 line. Not tested
on CRI.

Thanks,
Rodrigo.

Rodrigo Vivi (15):
  drm/xe/vsec: Move the PMT record IDs to xe_vsec.h
  drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region
  drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
  drm/xe/pcode: Use xe_pmt_read() for the pcode version
  drm/xe/debugfs: Use xe_pmt_read() for the residencies
  drm/xe/vsec: Remove xe_vsec_get_guid()
  drm/xe/vsec: Add the PMT telemetry samples per GUID
  drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
  drm/xe/pcode: Read the pcode version as a PMT sample
  drm/xe/debugfs: Read the residencies as PMT samples
  drm/xe/vsec: Make xe_pmt_read() static
  drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has
    none
  drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry
    has it
  drm/xe/pcode: Read the pcode version as defined in the PMT telemetry
  drm/xe/debugfs: Read the CRI residencies at their offsets

 drivers/gpu/drm/xe/regs/xe_pmt.h     |  25 ---
 drivers/gpu/drm/xe/xe_debugfs.c      |  41 ++--
 drivers/gpu/drm/xe/xe_device_types.h |   2 -
 drivers/gpu/drm/xe/xe_hwmon.c        |  51 ++---
 drivers/gpu/drm/xe/xe_pcode.c        |  21 +-
 drivers/gpu/drm/xe/xe_vsec.c         | 322 ++++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_vsec.h         |  62 +++++-
 7 files changed, 380 insertions(+), 144 deletions(-)

-- 
2.56.0

