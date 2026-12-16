Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94B2606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oG3DDuJg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79EAD112BBE;
	Wed, 16 Dec 2026 18:59:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E2E3112BA3
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447577; x=1828983577;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=UaHJWyKkWPkeXPLxhFyx3g3gemvTj9yFqb7kE+pu0fY=;
 b=oG3DDuJgEiPB08xttw3ZNHF6nays2hFmU1WKyVExsvh+N1g4SCJRDoFD
 8jEHEquR8H6TAG54PnYh0LQ8/xaa5u83pjZZ+CQwS3l9U4fZlooU3HZKw
 TG+ycaMGN8HIL7B1jLEPjb+B68wQO0YyPCBd7c3lzsESH8dkd5iVwlfHa
 A0Bf73Lh0fU+41qi61ve5i7o11YZyZBonO6qa1BLKoIsmge9aVzq70+5N
 Zy2e6JkFKSnmxtME3E8p/K0J7scpusFuJRt25UW8jnCh8v3Jj6zkKmtsg
 QEHtNk9FQ29qB3hjObTRmFkKi+QUsPsgd6B22aEEOA6VLiWWjPLm1nmB9 w==;
X-CSE-ConnectionGUID: 00BySih0SGOW9qnZ/med+Q==
X-CSE-MsgGUID: qhwBnPhwQN+sht1adPhkwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6594069"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6594069"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:37 -0800
X-CSE-ConnectionGUID: 2RqGuOBhTraBv0RwaPhXKA==
X-CSE-MsgGUID: X6EINYu9Rli64mWJpLv8ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17542274"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:36 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:36 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IJKYXt+HBLzRG2aZ+iMe/DvOh3bAam7G+ErvEN5OQCwU/sLSQkPGK3FIuIgGn9ts0ga0rVpDAQl9NDOZg3Cfkm2NdwKJ3mq4q2zMvghayhahwZz+atFnLzlggX+wIUP6cyoK3y4DYd/+9WOlPMZ7tYvfa/Odbt9jcvNMfq4oqqsMbFMrhbVnLaztFyI7o655Y6UPvIomfropVUVjP3+gdSP5MyBkHpE6FhlDn42Xk60Ek3W3EyobtAqx7DHN8A1YRoDmTWj5QmRIApi/yEwb6pDSpgH6xr2aK5k43Q+beiLhEdr1bTtMAMjRI1h87bUwYwTev77sZ6JIl2DU9c4ghQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UaHJWyKkWPkeXPLxhFyx3g3gemvTj9yFqb7kE+pu0fY=;
 b=J0eeulwfwGw7T6mKTirkjLqwbjIlx0N1gtsugea+75SLXad/EIoNs3SycZC4PkDhCzlKFI/+fKA+b/NdeRTN9Qk3bHFY3giMgRNIm5BuKwENj8+gnW6ZmoDPSy4bZ5kAJbj83iUUKaxMP3BtR5phIDUm9iRnCQPma0kVXKPgBPeXpo8c184Ip/tliYDF1W/2qcGF8FVanT5QtcbglBphnyGpAC/o9jH6bPVUBt+rOVa7cK1uWHZPVbApeZIU4CDrg1MCiojSATxV7HqhDRRpazIgSBvLfr8vIBiMIB7B2R6q+qcGucrqepEpstx44iq+rSZH4pd39iFqqVDMAjqTXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:21 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:21 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 08/15] drm/xe/vsec: Add the PMT telemetry samples per GUID
Date: Wed, 16 Dec 2026 13:58:11 -0500
Message-ID: <20261216185802.1920764-25-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0340.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::15) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: f82261cf-cc41-4b98-cd13-08df5ba6b1b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|6133799003|261009223027099003|22082099003|18002099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4B2/YmsBXDDIAp1ffjPxPJhS/4T2JEGBsr4DDBf1st1gEE4L5C2Ihi97/bTSticPk2byUasMFhAF8WGZmGmqt12J+VyANYVMfBAN+Z1SUoCXOrEF0rRvKVD23yboT1jhFaIPUFQ7u8QBWJgTUzoSnlCTVpTe9C7Ws6cFkqjQkrQO0hPaK2qHXa4h+WljzyG2xXvNausv7yzdQ2W6VQMRWnUTIUTWC90t1MlTn5cTdAMShMt70d8OgzukbXy65gLRSTY5PK54CcepclHejFGdyBz96KGPKxEoHaiSYi5dcB1QjwyihrvlrnFLuTQN0Zqop5KZaZk4jTbA1F/cF38HwSW1rgSZY9y53s2VrD+knXpww2nWRdRDthTJa7qWE23IIpEApKYCXzAJaDXvxqng2JDiCpQiGcaAa0A655vPDqyIEeFWS8gl4Uxnk2GH6xBR7qc56Yg1ezounKF/M+FDe8xBSNE8YpS2mWWH5/PnEosTCOckfcL5MdvNjRZtsqaNhPdzsaJ5XxQSVim68PqPiYuqUgrVQQIdyDedhLNgDAfT8oJgV2DYFzHkho5vtoLxs85X+UtVHFRx8KrgCYVFEV0V7ikTT5owyRtZs3CrAqygnQE3L7Zuojhk6kZ+dp/u
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3dsM+O95YWs/e+oxQMzGYgJx87XcvmevAKOW98aDyNba83lHnYGOBmqxBdgG?=
 =?us-ascii?Q?iGOBeHzEulYQqFWVoKmd0+a9yGGD7N2W5cPVwHSLCROd2DPcIy+iA1h5+MX/?=
 =?us-ascii?Q?ofjW2Li/eaQUlk8GOCc93ZCY2rZy62xFmn6cKUZrFZINB4EBrKjubZsEJlew?=
 =?us-ascii?Q?eFj8RK/TEf4glfsEw3zVk85BjbKzpgwGYq58oGuAvfzMdXo9B/ZSdXWc1RvI?=
 =?us-ascii?Q?/uUPX5CwC96LthNG7zvvq2+3TeoXmJeJ8FCP73ehllrDTdBi7Bbwg9R2bkAW?=
 =?us-ascii?Q?PDdGhcImqzJTcqerOScWEfWUlmkpYqyEt05OY9IzEiQ5mdXg0PBSmfZDYudy?=
 =?us-ascii?Q?eaaOMAVNwdOtjFa/FXbdcHiE5MdyGKYZk+Oi16eVkiq9SBTcHfRv/TlF8yk3?=
 =?us-ascii?Q?3Bx56Rw0ziOZWmf0tiJ2J40uIuw1y3YKvuk2I8X13CBuddrSS5rqh11Gj6aN?=
 =?us-ascii?Q?emM0S+OOOpp3ggke2PVSurdnt1Ifk1Lobd+Kb4mGNVsunzU187ySNkD6M3p7?=
 =?us-ascii?Q?XInmXlb58IQrIrKGhO7dicHOQprl0ewB9MEiT3H6FTye8FI/hU8zDym4UcOe?=
 =?us-ascii?Q?S/D+zU60TBOjgGjTYtBeFOcsc1i0HRiyviIBzMvQIoUnS5KJZJV6XbOAfa+b?=
 =?us-ascii?Q?ogXHidSZxpaklZj1xSZ2IKcSxqMEumnSQISp20UEkN4qyis63AOVRUCRtslI?=
 =?us-ascii?Q?ZU/gytP90LaeE2Sojs1lYOPnM4k56fonzmKd1d/FY0k9bVEt/TNwx2h90ED8?=
 =?us-ascii?Q?gcXhJm50OilkF0q3I/HUiVDxGLXxlLVYTGykWcWPh1dIj2DT3gpRz2kDG5kh?=
 =?us-ascii?Q?wGiPFrNEafgSrNr9CdTypd2Gu7pu0kjv66oLe27leDwOmbvtFrqy8pqSJroQ?=
 =?us-ascii?Q?LtTqHYk9N7NMVWEcjGGmcGjpe2J64tYXN+sjbC9Q+qL/nmq17YHP98Qo3L8i?=
 =?us-ascii?Q?GA9EVsAulbchyakp02+qMU8xcgGW9f+cNPi/Ik4E7h292Exiiy6iF9ovbp0V?=
 =?us-ascii?Q?o4tZ3T9w85LBZb4Dj3MbUDseGmvHB1mvbo02BhEt2zDQrHqAuLMv6dhko9CN?=
 =?us-ascii?Q?TSBNs64BikKcD/YvDAAZrzpACe1FJDXvwXFUFcr1k0IeqZRQji+N42QAxyvB?=
 =?us-ascii?Q?Ub5wHBMCNrXH+LZHVeihmRqvRim8KFtnwmONRFj2+iVoxIWBPt9rjgbYf6EQ?=
 =?us-ascii?Q?/SmDOELEdKQFUPfIMaK9lhPb51Sy83JHY3FwG7oaIOrdFjqMUJAphndMH90v?=
 =?us-ascii?Q?oLuVy+c5vjmkqyafhAbj32kVRy1brZaLFbmIjdf8sX8yfng+DMJx++LQ21Gt?=
 =?us-ascii?Q?+MUOylkOKQcpjjFg4qgK2afGKn/8Ie8qHEu1+uplctqo9n3WQPCLelZAZPDC?=
 =?us-ascii?Q?Hb1laHNVcpfd3xY5qy4li3MphW3MIN6e2+wp6wA0fqicQ+TfHSDNDKPStwl1?=
 =?us-ascii?Q?K3VWMlAfixtdhVQ0PQevggcjatLC1DKNmJH6FD8uiFfFo1jKGwpCKl/ocE/X?=
 =?us-ascii?Q?g3qCaExhvx4xj/VnMbvyiWGpI3Unj+WZlcWwQMU0s9XDOvr7kbcDBQI0dJTJ?=
 =?us-ascii?Q?ZILiY4nBnw8NjmtWhs53dHGNybsrjTlDuhC+Onb+AQLUXpu2lk/PXOtA2VEc?=
 =?us-ascii?Q?D9rGpo6CczX/EttxP+DlFtv7k5KpwwQFFC7SV7RJ/u8/yG6S3t7V6BUCSFPD?=
 =?us-ascii?Q?yrV4XYjx4HlUQuUCB8vUYNkl6fmgvaOBraWwXRK3M0L9SVA1SY7Ot4zXjoy6?=
 =?us-ascii?Q?6gIJW4SPVg=3D=3D?=
X-Exchange-RoutingPolicyChecked: h68re5GpuoOuBdIRYu8kwE4XR/iY8IU++EcvvgwRM8oo8Yrc06hzhM2pV1FD+rfPts/3/lVo14l1IyWVS4fchREPcXIN07akgdJYPqNP/WZYMKE+ymjYbuh8VHsWN4wcEWnSHiFBoNZtla/aJ9Ey8BBpzQUJgl1qDkpl5PH7IcUEGW3+UJ9VGO/2LPrS77G+YcGLh8JEginGghmg3Kd0/GnqK90BDvHYnnlQ2VCCHRokwZrpHMkEk2SDKhIRCuIeVbpErj26c6OpeLMXD8xzSgC16E5tx0HxyQXTNHAMHD7biwRuooUi09DaWixkAef33/fX4IZq4VkTS3lEfl3uHw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f82261cf-cc41-4b98-cd13-08df5ba6b1b8
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:21.7183 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZZ38j2f2NUS5QbFtxfQGrQIAST3ruF9oYrzvALupq3MwTEIYHQisOlzUpWm927g9gLkjqvPR39JdJlI6w0OGDg==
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
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The offset of a PMT telemetry sample, its bits, and whether it is there
at all depend on the GUID of the telemetry, like the Level Zero sysman
keeps it, but xe reads its samples at fixed offsets on any GUID.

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
The tables start empty: the next patches add each sample together with
its user, at the offset xe reads it today, with a note where the PMT
definition of a GUID has another sample there, so they do not change
what is read.

v2 (Rodrigo+LLM):
 - Say that the offset, the bits and the presence of a sample depend on
   the GUID (Karthik).
 - Check that the msb fits in the sample, check the sample, and warn when
   a GUID is not listed (Karthik).
 - Fix the BMG G21 and G31 paths, and document -EINVAL and -ENOENT
   (Karthik).
 - Say that the sampleID comes from the aggregator XML, not from the
   interface one (Karthik).

v3 (Rodrigo+LLM):
 - Read the sample from the GUID already found, instead of looking it
   up again in xe_pmt_read() (Sashiko).
 - Use if/else instead of a ternary of two enum types (Sashiko).

v5 (Rodrigo+LLM):
 - Assert that it is not a VF, like the other PMT functions (Mike).
 - Document the context of xe_pmt_read_sample(), and that the tables
   start empty (Sashiko).

v7 (Rodrigo+LLM):
 - Check the sample, and document -EINVAL for it, with the first samples,
   in the next patch, since a check against an empty enum is always true
   (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 153 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h |  13 +++
 2 files changed, 166 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 04a86c5c4bfe..0f1f425639b9 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -785,6 +785,159 @@ int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 cou
 	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
 }
 
+/*
+ * PMT telemetry samples, as in the aggregator XML of the PMT definition of
+ * each GUID: the sampleID of the SampleGroup, and the size, lsb and msb of the
+ * sample in it. The sampleID of a sample in the aggregator interface XML is
+ * another number, not used here. For instance, FAN1_PWM in the definition of
+ * the BMG PUNIT telemetry:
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
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}
+
+/* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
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
+
+		drm_warn_once(&xe->drm,
+			      "PMT telemetry GUID 0x%08x is not listed, using the latest definition\n",
+			      guid);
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
+ * Context: Process context. Can sleep, waiting for the firmware, and takes
+ * xe->pmt.lock.
+ *
+ * Return:
+ * * -ENODATA device is not active
+ * * -EINVAL unsupported platform
+ * * -ENOENT the device has no PUNIT telemetry, or its telemetry does not
+ *   have @sample
+ * * 0 success
+ * * or any error from xe_pmt_telem_read()
+ */
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val)
+{
+	const struct xe_pmt_sample_def *def;
+	u32 record;
+	u64 data;
+	u32 guid;
+	int ret;
+
+	xe_assert(xe, !IS_SRIOV_VF(xe));
+
+	if (xe->info.platform == XE_CRESCENTISLAND)
+		record = XE_PMT_CRI_PUNIT;
+	else
+		record = XE_PMT_BMG_PUNIT;
+
+	ret = xe_pmt_get_telem_guid(xe, record, &guid);
+	if (ret)
+		return ret;
+
+	def = xe_pmt_sample_def(xe, guid, sample);
+	if (!def)
+		return -ENOENT;
+
+	ret = xe_pmt_telem_read(xe->drm.dev, guid, &data, def->sample_id * sizeof(u64),
+				sizeof(data));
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
index 830956800882..d0844a2d13f3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -10,6 +10,18 @@ struct xe_device;
 
 #define XE_PMT_RECORD_MAX 3
 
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
  * enum xe_pmt_bmg_record - PMT records of BMG
  * @XE_PMT_BMG_PUNIT: PUNIT
@@ -43,5 +55,6 @@ enum xe_pmt_cri_record {
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

