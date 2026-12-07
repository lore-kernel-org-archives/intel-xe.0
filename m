Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AB7606A32F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F/zs89Og
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60F1610F613;
	Mon,  7 Dec 2026 19:24:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D402610F605;
 Mon,  7 Dec 2026 19:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671490; x=1828207490;
 h=from:to:subject:date:message-id:in-reply-to:references:
 content-transfer-encoding:mime-version;
 bh=0KaKZpFoK4PD7bWbOYWKQUr1PFOIbtDH34bBQaaQS0Q=;
 b=F/zs89OgjhQFhkqkb1YYljtPyP/5VT8xNgh9PQ65xNujgOWjdWtUISgx
 tzI3vg8kwNbFUo5W1TUTItEh1R9WcWCL3TPzBmJyhZdiKVkqSWJDl+/VD
 7+Np1UpE+CRA9x8M4ZZvQWHpryWSsasLb02jVT/pVtGq+ZygEluJDwD6I
 psQha0iZKMMMFqg87VXT8yucj8Z8S5NJ5zuI0/w/WkdFC92yHBRq8tEgZ
 w1EyUQwCJV/gGz+BzODHvWLnLk2+qRwqGGUXrG8SVUdxC0q0GzjObxjSu
 o4bxBZj59GrCgWLPqEL8009BjO6GzRgSyCI3K3UCcYUEA69yvS+ClYyUw Q==;
X-CSE-ConnectionGUID: nz1Exm2GRni52iAqfOpYkA==
X-CSE-MsgGUID: L9eE+20HRES5Nx00+M+zGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5514130"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5514130"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:49 -0800
X-CSE-ConnectionGUID: UIyHdnbmQ1KzwxxlxS3PgQ==
X-CSE-MsgGUID: zhac3C0+TvePkwLydq5ETg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14571060"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:48 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:48 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:48 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LPZUxMs1GJb0wMhnR08SLEstInxppDr2dFnpQysCF9ZS/EBorODTArug12A7mKpSG1sjsKQ78Nl8nc4HgokQQIv6vHzUvmjCS0aBOb0AZ9k/QO/SVS5sGPf/vmM1VyJObRgOPIVn6t75eXT+8zGW63cT1WVbWEk7aQ1nbCFvWH19OldskbJWtkqyxVIZ0Bus4jEcwfHAA3WUqCfmWS53W6DFaYADzuHSZHL6PIf5X7NYsZGxrKZII4cYR3ugadcHMQ3yJyo2ZAhH9MHXUmLLyPeE8IQLxaimCVeuuEo/m3wqvvBjDeEZwjPj/0Ivt331MkZbLVwFgUxGF0xAgKy8Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0KaKZpFoK4PD7bWbOYWKQUr1PFOIbtDH34bBQaaQS0Q=;
 b=pP12QFx4bea10bJ9FDvTUegggRzUP0aOg7303nQ+7Hlp7Ya0Wx69E1ue26fE+vcuwi0NFo7j7Skgo0RcNMRG0ctMPGWA+GOnd3MzsrWgitIjN5lyhYXuTvwmiy+D+ZZaUUn+BjCxt0CGMQF2mfAI1bjhOUXMBxPNr3O6hMJfEp6U71CN3Uff7Tw1KFaSIdLPgqRdZP/ktoMlxA6lWgFLmvC0jkeh8gHdTK+rdLosPPRkmy6+jOnO0c1WsaBLiOR/jCoJtC9pvLMPlYbrGy6zUzntEEzrAaBDyJ7p/Xiyeb/Z8ZIDur8mZRiuM8aqqtivr2ocpSF1VV8Xj7wdWaJSJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:35 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:35 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: [PATCH v2 02/13] drm/i915/hotplug: Set detector enable bits without a
 clear mask
Date: Mon,  7 Dec 2026 21:24:04 +0200
Message-ID: <20261207192418.1584765-3-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GV3PEPF0001DBC7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6b3) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b3e312f-7b78-4135-6033-08df5497ba02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: VRaknFPJh9DlJf625Z+8p8mMf6wXUKf6Rk97coweOZnRrmg6X1GY5tSAMXwaq3Z0vo5DJ97BamDfar5yPjed6XpjHU0UMIyWQ6p8ApQZGhOJtqzqdY05p2ZHR8gqWD8wKbPcvHHleIut+RPAq6xvOnBPI/PfpXfslwqZKqkhu6LW/Aonq1lekUSYB9zxYLrg5hJVbMn3GC8j+9KFcBGnpKoyNox3WUuPfPTf4baLDlWAkw3RnePAIIQCXuGDNcCEM2Wyvn+ZUFJQipfsy22MUKqZkU08LkU8XuR4aVAREhC90z5Qq06QuM9PdgyznUx+Mca9t4BFIrN81dmRrcg8xVGTlka+I9MxloZIeNDdso6VH5nM00QyPvTekimXtTrmCtGip8N1umCxg67ACyF34A5OqMCNJygyqnD0oTSVlnQBedZ+qa8He09ZagGa1gPft8OyytY1ud+0VOHMa/coZQfAW3p5BSrPYbYecdqIyJZJROpiiZmtjimrZjrcju3YIKsQUZLtXDtqnK2y3dl1rhA+6l07DSxRei1nBtuGOuntjrPjI3f1nGN1kfWc82v/1wLeGz3ZSEvk4poSMP0+DikkWWbvdnjXZXXC2OVOAN5Z8EaYl1o2IpjyEDtUvfOW+oi0Kcq+rUrP9pSR5yA5L4uxO8+CHPi7gGGtqUb+gLU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kCdsGVssXe9Tr1fySMGusGSNj9tGeev9dEbRsaO05gxbYvQ78rlxT5VfvbDd?=
 =?us-ascii?Q?GG3Kxui4f6WnLHNSTXjfXleHsg9QeskyV95wHCg3bySUYexNSlAmnd8PqIFu?=
 =?us-ascii?Q?0SfT6oBzore6ewcyUpTFd8pybyh6pZ6h6AU9cIJiSSijGWFhrgl5MJ/LnuOl?=
 =?us-ascii?Q?82u9+ShaiqQBQlkb33Wk5IgZ47wAiuvZnTuJGpb8mI8q1rbpw17r/CZlQLQA?=
 =?us-ascii?Q?Ts/94Sqg9v3mSc7FaJ5OFyvBPrgmndFjYy1KSipdMKEgzsC/nIJim6RFucav?=
 =?us-ascii?Q?D3Pt3xCKIVQLQ9Ei8uHwfDKOgfpBYBIq2wGgAqYN2Cl5jw/dKsb34+PQ8XiJ?=
 =?us-ascii?Q?LKwCfZMUf2PhawkOuQ0mDWsn/1LI9IAp9YJlEvhvNNt5QyR6Nn47LUlsIpdo?=
 =?us-ascii?Q?19Hn2eNm7tFT5JiY2hg29KDRRETunT1JdZUUdfn4YwAGzR8TdcZog0bgGcNS?=
 =?us-ascii?Q?2wzMY3BfJqhmXnAD5kpB0ZXU/tyXy20Zlw6m8IXmHWMndXZwU6v8PLrh0oy1?=
 =?us-ascii?Q?iMkgv0mRyZny/0uIltxkBIJWMbmINnVrKmyDWbq+OsPrziIBJU2Z1u73WI/n?=
 =?us-ascii?Q?nAttg1yljkRptkD7HvdleWLPytgoqDcud+wACK2yPSMW79GxNmOKB0i6fO1o?=
 =?us-ascii?Q?77fdOtLsMy0lF5eqF4V3x5C3+akl7Gf0fjJrW1j3tfwghRVzagSgx0seOoRn?=
 =?us-ascii?Q?zWsUF7YDrKNw1zIddbkIRZ2GUOOHjp94clB1R2IOGnJnQlFvGQqz+U8LxNJs?=
 =?us-ascii?Q?kr1VfzocHORHDXEEvMYz/4MnR2znIl+bj3hEQWsSoAadeUW1onPybSYGafkE?=
 =?us-ascii?Q?9ZdroTvl2kjJWxGO8wNGj80toopo9dB018t++smX4RY0PMQRxua1RW8xegK1?=
 =?us-ascii?Q?fVGydsUSKF04webgE5Js129YOHkHTtEk2brap1jE/jVruXZe14pLMgGYJWWY?=
 =?us-ascii?Q?7y2H0URHAsm1nstIESWRjTzxy+u/C+ZmllkbYGUu/VRszAH1aGfGU1JLC0Yu?=
 =?us-ascii?Q?ODXEsydaYm9NqPfTWHXFSx0cluuJla9ZsmY1+VnVCXAjP8m3ALAnsYj0Tr49?=
 =?us-ascii?Q?jks5mTzdiHwA4VyEyNp1LUapzLSe7ZG+bgL1zicJOp5dbHnvCLQAy1vB9fYF?=
 =?us-ascii?Q?UegZJe4kyiD+z5caMDPOaaJNU8X4xRl/WkGWtxaYl3qiuthBNGb1AqYzbaDj?=
 =?us-ascii?Q?6lweK+E0hmcNa/KcYehkTnywnCY1MbbFb/MA5uQwOMO9hYKiV03kd8De8CNA?=
 =?us-ascii?Q?Q5HywO/OjzFch/zgnQkKFORL/dDRq/Qqhni+NjIkagoBFn22uOTYx7dE036F?=
 =?us-ascii?Q?wqvk4J+GGbXWihxitBiaLvnod4M+GUe0RqvgYDgrSc++pfd5Hj4VNangBvNw?=
 =?us-ascii?Q?l5SSLxRxZO2Pf7jnNt3PL5nk4cpDAbThjP8if95YJt0tjh/Tbgy39VE9pfRF?=
 =?us-ascii?Q?7VQu2l4DHVfadqQLbdlJ425OPm1v8Ki8KucD2S0xvfcDs9Q9QNSgoFLrp7Uy?=
 =?us-ascii?Q?Bq5Bg66k7s+CkgR98iTtPJA9FtoHCClo9psAtKE27nAw0YZ4WlWLVg2/23yz?=
 =?us-ascii?Q?oCeWB4pg9nrlzdxw0TP6oJHUEIBHZAmSYtsST08KEzlghWrs90fgvY055jSc?=
 =?us-ascii?Q?b63ckAKXr7sWSDGsFufYGy/b0nJ+KpGPMMYnKL4nDa3PlYwCnxocw/APlKDK?=
 =?us-ascii?Q?T9b0t4ewNBTbcnmVEoMSGdZ3L8LyBVJssJpGd8fmjIRrtxHLsM+/OXUwsEfS?=
 =?us-ascii?Q?lmDVykiVcg=3D=3D?=
X-Exchange-RoutingPolicyChecked: kq9vAFJr4dp4AILkMp0k/otwUJx0L3hJFs/veSxrelO25WndKMdRklhVMDWAlxGF3iQzMU6Ru8Sh3v2Wia4XD2W2c2G4lZ47rUudSadKrPR3Dis3S3Y2ILg7rFPJzfw/HG5ZRKhWfudgMTxi++96pf9p7Ekkpu4iqLTOCVK+ZlwZr9cEqyx4eqmgneFpTlJ6yI2jDXULRpdzZyX3YepuTPlneGjN+SYmZFlqHWd4OAolgrVhp/3gGCJ+RC7xaCB1oGFwRHdZgzAEomZG63wIRSIeP3HYknyfq1olzkpF9t/oYhNQhJ2aL8vxgsfvq1BSmOESv4PbSQWA+207YpsXRQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b3e312f-7b78-4135-6033-08df5497ba02
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:35.0770 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w41bM4y0FhI6Qxkdclku5NUiAVOFrLztAVE0j5SOVcdAXK/57wa3Bz8WyHZ7e+cDIkn4o1RTMvN9IlMyeTKilA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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

The MTP DDI and TC HPD detection enable fields are single bits, so set
them without clearing them first. This simplifies a follow-up change
that remaps an encoder's logical HPD pin to a hardware pin.

Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_hotplug_irq.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_hotplug_irq.c b/drivers/gpu/drm/i915/display/intel_hotplug_irq.c
index ce0c8f56106a9..81aaf38f1b130 100644
--- a/drivers/gpu/drm/i915/display/intel_hotplug_irq.c
+++ b/drivers/gpu/drm/i915/display/intel_hotplug_irq.c
@@ -1007,10 +1007,10 @@ static void mtp_ddi_hpd_detection_setup(struct intel_display *display)
 static void mtp_ddi_hpd_enable_detection(struct intel_encoder *encoder)
 {
 	struct intel_display *display = to_intel_display(encoder);
+	u32 enables = mtp_ddi_hotplug_enables(encoder);
 
-	intel_de_rmw(display, SHOTPLUG_CTL_DDI,
-		     mtp_ddi_hotplug_mask(encoder->hpd_pin),
-		     mtp_ddi_hotplug_enables(encoder));
+	/* Only set the enable bit; no clear mask is needed. */
+	intel_de_rmw(display, SHOTPLUG_CTL_DDI, 0, enables);
 }
 
 static void mtp_tc_hpd_detection_setup(struct intel_display *display)
@@ -1023,10 +1023,10 @@ static void mtp_tc_hpd_detection_setup(struct intel_display *display)
 static void mtp_tc_hpd_enable_detection(struct intel_encoder *encoder)
 {
 	struct intel_display *display = to_intel_display(encoder);
+	u32 enables = mtp_tc_hotplug_enables(encoder);
 
-	intel_de_rmw(display, SHOTPLUG_CTL_TC,
-		     mtp_tc_hotplug_mask(encoder->hpd_pin),
-		     mtp_tc_hotplug_enables(encoder));
+	/* Only set the enable bit; no clear mask is needed. */
+	intel_de_rmw(display, SHOTPLUG_CTL_TC, 0, enables);
 }
 
 static void mtp_hpd_invert(struct intel_display *display)
-- 
2.49.1

