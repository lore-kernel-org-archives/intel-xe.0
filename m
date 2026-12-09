Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03762606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CmoFzK8s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC43210ECB0;
	Wed,  9 Dec 2026 22:43:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBD6C10E89F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856203; x=1828392203;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=OeUdMuUVTOT329ddiqkuzYvdeq68deoaUhKR7qHokmE=;
 b=CmoFzK8sa92tOt0Zl86DBA8RFSPYtc5H1dCpcxyMSuw90PAyFNrVdxXh
 TS+ZUeFIwLB8NPPNIs9hKezqXMqg+u9UtMcReMDlPMekerpYVkNoT6vDb
 U2mAyhUyrDSeAJa6V2MaBefyNXkUcahRUibypx+e+f+EtrvFem3P0NWfW
 6QmqTAO2DQ3m9NF4JnfiZuE3r7d48ky5GsShr2K7I/BU/7Q/0kPoIlFjD
 cJgk7AZKh3ugdGTyeCIE7T4E4myt0wMgxxY9957TwNdvuUPRIU9zTGubV
 QnG0tRHqb/SOtQgf6/0Zdh3tzp3jCmCrcdIbsRpV837eDb10K0G+7ydbx Q==;
X-CSE-ConnectionGUID: KNy9LGaWRtq0dA1MowZrRg==
X-CSE-MsgGUID: kzI1wzmCTzGFQ5f05xudaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5753132"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5753132"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:22 -0800
X-CSE-ConnectionGUID: 7/gG5zTsRAaDwoCW/Pg49A==
X-CSE-MsgGUID: 6YA5f0/AT9OeSVk36fs/+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15285939"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:23 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:21 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:21 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.69)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ow3Ni30ReMpatJuspsZsTsNToGIU/5oAH18WToXMxmKrupqEa4jvkInp7ptUwwCs4LGRdnQK3IcPjo87Na7l7JGsKCSHy0tbQzg51ipP4eCbeeoZwqWzcj9dI9nN2U1hbEgiTF8k5zD5vITeCwLERyvTJFyf0Phv2v+usdk+X6bXnuEKvFbtPOXTbzcwM8dQQLIU3LgYPoD1wxKPmxu2S6zhAkgLbhujxPdvVZdyqToh2y5hvV5yvizDW2Y/sIknf0uMcGVT2ZezipTmN7pHCDxbZe4r5gjRWVdYpZ8jlqKkIPaOSH/x3TFUh6pKrK4TTfIRP+NLtjrcnc2evw5tiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OeUdMuUVTOT329ddiqkuzYvdeq68deoaUhKR7qHokmE=;
 b=ClQh6WefLNrOYEGWlD5tZnLYYa/vkbfZTrt++vXY7PlZPtn5SP1AK03fWWLnPg9tJWJ2YRFuyef7wXibRvHhlH5CU28KI+aT+q1vj17BU+TaDbDgmC6BVKVzlAFO5Mu7xpfQLZ0JCoRHDifPKdQAWSnimHOatGz6q8ZzlJyTEoKZgG+v/wxRWB0av1HhyTSy/fbQ2FLrrKkV8Gt7uGj8pUITLfij5zTcokPdTu3f4vTuEoJuJZANmCx60JfswmvVYFDweiVnxwynegZi8c10SjTcoMaiyloqTYDdo/CqTY7r1r1BG6U623cvquUETp13H9NMJDxCyuDsIb9gFk6eSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:20 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:18 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 09/14] drm/xe/pcode: Read the pcode version as a PMT sample
Date: Wed,  9 Dec 2026 17:42:57 -0500
Message-ID: <20261209224247.164784-25-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR05CA0028.namprd05.prod.outlook.com
 (2603:10b6:a03:254::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: ee1881d8-bfe4-4bcc-bf2f-08df5645d1a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021133027099003|261021121427099003|261021123027099003|261021135927099003|261022113327099003|261022115727099003|261021130227099003|261022075727099003|261026135527099003|261022105027099003|261026130827099003|261026121527099003|261026140227099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: Wut4psnmmyScuQ5JO4K8zEy9x3KUYhVxsc81VqU3bP5odFZhgaqJpQek3tYS7Jvu8S+PvXGLZjhIXw1S5Fe9OIuem7ycFlwYHOKtUIDiQPjDWwW9h+HQUpERcAeT/d98R5pXQ/xqHHb0kA038arP8S7YZUAupWxCazPSW91icWxaqIMGszaqCYv0p3TrT6nQz9nLlxSmTum66S3jr5yTHWYB/ejy5NrM2yCdTaV9Y13IN3PCXNE+dUzBSFJy4ejglQEZY+QmUwq1+c7udmy3wg4jgQSXRWDKdCwA8IDvV1i1PMHoQCGOr3jNr1uhWuYNiiMN95EjI/nx92MnSRiD3rpocqse8ppxOv52+VQDOrRy5XSuW70oAr1kHquu5OVlRFQYChfwY0+UJM0+qeu1FzmXelX3PQIE5WlA1xpFj2s3/p1wIvX/OmMTTgk4di5P2w8UEI82BtsHwTh7Ymtz91Z4ncC2nuvcBv9S2UoFIMACK3YlrTtKQ1Ipe4nXPPoTxsAKzrjWWmSAZwZMC15JEZnwg/2wOEXZp+nr1ts9mMV2FUvptGEgtgODd6u8jxUrbpRLOjbJiWm8ZLjF8JJ8cn55VxMM7A/K01pTv5OfplhEN8LjJ2bwmqs8VGsVna2gdZyz2U55JjTFVC9e/6xMutBslAVJXcUzcuTuqC4F24A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021133027099003)(261021121427099003)(261021123027099003)(261021135927099003)(261022113327099003)(261022115727099003)(261021130227099003)(261022075727099003)(261026135527099003)(261022105027099003)(261026130827099003)(261026121527099003)(261026140227099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5pI+se8m8JHdjTa8+RhXCbD292IAHMs8iexZQ62FCuySTcilkfXhpXBuYp6o?=
 =?us-ascii?Q?SaEbLUdpS1M9zgNmSkeQYPPVz5xktCSkcueeZ85GlmweJn93Q/aklTobGEg/?=
 =?us-ascii?Q?rST+J1gY2KpWos8c05RRsOd3VYKIiB/lrqtqtQ/m8xlDqyr6ufrL5iNMxff7?=
 =?us-ascii?Q?IWY0e8fgAhCZJ9rjKslJQuSp4nQXqO9txjdXc/QbAxJzpUPDjWfn2cyN30pb?=
 =?us-ascii?Q?oLDqWxGdpx+urfO5AZ34KWWA+C+z/v4VZLrb+dT9G1Gu37YhwKfcDVGgdf+r?=
 =?us-ascii?Q?A9Dyec8sz9q5jbZvOAOzbhWngORwPVa9ft6Il9sGkvhzKUpH9RsnkgJqLtkm?=
 =?us-ascii?Q?IjCFvU+5tOzpay7a4q8MHswGSnbL0rhTgKDtK7iXsgCkqcARVHFAr6/OXdUK?=
 =?us-ascii?Q?B4fs28wga9+B9hvN9C0kYz+m5nrzMs1NcT7RcaG7hr+yXEvV5M+ssuZ5WWqb?=
 =?us-ascii?Q?3upsiznLCd1UsJECAERdaFBWHCjQ1sY1Nyk/XD6j9oOOFtuwvPJb3w87LEAH?=
 =?us-ascii?Q?qYP4t6fwWt6vpdYuQkSgy784Pi/WRX11pjRZVjcIBwDP5VEXNJYyWjZHPelc?=
 =?us-ascii?Q?tdNQUK2oUnFeGP88c9pbBNTW/eOXu1YHBEHr7VDZoyfHwjGjG1wJwPKirXyn?=
 =?us-ascii?Q?o7pW9xic28pasUxW/L23kffkCAFJsN2PwPjQUvlJUJBZrSIiDcRqVJoKZKB4?=
 =?us-ascii?Q?pvBdx8qOe1Y/qIzj+ngIb/yFnGJq24lDcPPS8dB+O3gv6paxGMmjkBlb4H8g?=
 =?us-ascii?Q?Pq7omWH4cw0X1eXOi1Xz54wWG4FILlTduAQJjIOf5gqw+Havl3A/mhPgWoLD?=
 =?us-ascii?Q?fB9vmfyX/0FTZ/isAo+7ri5ju5PLl49f5hxKafS2rZaCrv8Ps5BMt/JiLwsx?=
 =?us-ascii?Q?s/8wKw1w9vyw3MfpDN1C4/f/1fgrRE+XCwAxzCYyQYcF6SxcICxcKHgObvJ9?=
 =?us-ascii?Q?rUE3TNDPyHf5ewMXHUgx4g1UgkCtjo8m86vmTYKfe0vXz+oBvskiQYhqC2Wj?=
 =?us-ascii?Q?kHzXyJSwtYYD6Fq0PIywwaiUwASwlAj3t/dpPM+4R9xy2T0EEe1GfinWxiML?=
 =?us-ascii?Q?TQCXLf/jIAZm9aJGT9CweMeGBsvUFzrVoMZk2ehuW2QyARjlLxrXX934P29r?=
 =?us-ascii?Q?t8CiT8FBhsPB6nXyKtEEd8JizR58fkf8/QrdR+Cg5HvLTaZwkflXiBXakT+S?=
 =?us-ascii?Q?uOcx/fRG0cQtnYOsRzRRYTSPnL18eorhpCKNGKTL13lq5yLhZJZV/MU6HsMd?=
 =?us-ascii?Q?/JeCq0mi6boCrgzrd+kbzRo62qafOUeWmPQEnhoy6QAD0SVlvIZMDLuq1LG7?=
 =?us-ascii?Q?YAv70nssTKPka1QVTAiR7kUQAkuPFprnNOX6Jkt7Sxq15HumsKKCV/PCgUEr?=
 =?us-ascii?Q?M/onJik53Fbrm/I8HFcTe4MGV0gei8W8eJ0FhgcLFy7pWW08j38yt9JLwvwV?=
 =?us-ascii?Q?s679J7D1jbHMa6bru60JAYNUjs2Fl7pcD6JJDTH3TbXyhmuLZJV514sRchn2?=
 =?us-ascii?Q?IcV9BXQcS2MUXeS4KqZozmv7v7Cm/9Pwo0v1o8eTaYRTdl1ROFea1P+D9pxN?=
 =?us-ascii?Q?TNgAW6bXa3HmaoLSA5l4CgJJpQSRb3rAuCuzNhXWCKk41yTn/njlses7cnMS?=
 =?us-ascii?Q?NdSRK5frvgoIZDO5Fl1ittfLABznIUayCG8kndcT0toIWbih5+Fb5FK+eU5z?=
 =?us-ascii?Q?Crn9aV7Z5OnJwVW0nCmUuBUQ3RJAOtgx8DNg2xE58K5c3pAihaqi3i1Y0toR?=
 =?us-ascii?Q?f5L6rDZCUA=3D=3D?=
X-Exchange-RoutingPolicyChecked: FyMvZEZ29MnMH4LBADTc9RNT0etNNOWgD+P6zkpMIqGCACINZUGDYFtpPk7nqtRXQrcRUzrWsyc48ZIiYSYmq04kSL4YrS5A50bx7RU6lFlnu1bVTfVzG8tKtxq4tym6Wo7Y2kt6F36fQEQdvR/cPasA4Oupo+2gVW0gjhh28LODuTUqSUh57Iu4hwfu9y9xWTnrQS8vVc2kizX+nN2oQr4KxPFdtoZeiFx9tBL3K00+AR19kpnhAGoDHy5GjGoypd5DHk/nUT5a0Hn0NU1U0qORRF+po2/VrT8XtI0Bo/W1Y/YjlPHEgVkS4vucqEeyceuOTGBEKZbqtO8QZwj07g==
X-MS-Exchange-CrossTenant-Network-Message-Id: ee1881d8-bfe4-4bcc-bf2f-08df5645d1a0
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:18.4512 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eXnG+xk1sFtkHOo0y43x96D26VqdZ8gPjIUjPBw8vVScozKMCuUnsjk6YCSmpxyZBsp9h7J70qmns3twlkPbnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9629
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the pcode version with xe_pmt_read_sample() instead of reading it at
a fixed offset. Add its definition to the PUNIT GUIDs, as the whole
SampleGroup read today, and remove the fixed offset.

No functional change.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  4 +---
 drivers/gpu/drm/xe/xe_pcode.c    | 12 +++++++-----
 drivers/gpu/drm/xe/xe_vsec.c     |  8 ++++++++
 drivers/gpu/drm/xe/xe_vsec.h     |  2 ++
 4 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 4e6f659150b1..b9e2edb38a50 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -10,9 +10,6 @@
 #define BMG_PMT_BASE_OFFSET		0xDB000
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
-/* PMT telemetry sample offsets, see xe_pmt_read() */
-#define PUNIT_VERSION_OFFSET		0xA0
-
 #define XE_PMT_BASE_OFFSET		0xE0000
 
 #define BMG_TELEMETRY_OFFSET		(SOC_BASE + XE_PMT_BASE_OFFSET)
@@ -20,6 +17,7 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
+/* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
 #define BMG_G2_RESIDENCY_OFFSET		(0x530)
 #define BMG_G6_RESIDENCY_OFFSET		(0x538)
diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index 40179dc0a067..58f9044ab1e8 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -413,17 +413,19 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
  */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
-	u32 record;
-	int ret = 0;
+	u64 val;
+	int ret;
+
+	BUILD_BUG_ON(sizeof(*version) != sizeof(val));
 
 	guard(xe_pm_runtime)(xe);
 
-	record = xe->info.platform == XE_CRESCENTISLAND ? XE_PMT_CRI_PUNIT : XE_PMT_BMG_PUNIT;
-	ret = xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64 *)version, sizeof(*version));
-	if (ret != sizeof(*version)) {
+	ret = xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);
+	if (ret) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
 	}
+	memcpy(version, &val, sizeof(*version));
 	xe_dbg(xe, "pcode version major %u minor %u engg %u\n", version->major,
 	       version->minor, version->engg);
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index ae067684ca71..b2d62699643c 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -818,6 +818,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -827,6 +829,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -836,10 +840,14 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 4885a728a46d..f99d6f4a2213 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -16,6 +16,7 @@ struct xe_device;
  * @XE_PMT_FAN1_PWM: PWM of fan 1
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
+ * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -28,6 +29,7 @@ enum xe_pmt_sample {
 	XE_PMT_FAN1_PWM,
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
+	XE_PMT_PUNIT_VERSION,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

