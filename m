Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51361606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FoCpvWIg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1169110EE86;
	Wed, 16 Dec 2026 18:59:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 118B810EE8C
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447541; x=1828983541;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=37yNxnKzopJkIGPoIZ+7HhxChCpgtLKp4fU5DSDbHQY=;
 b=FoCpvWIgoLbQx/88KNEdBp6Acq1ErBePUp5rnxKHjPXnWrGvPrVwpAHS
 8yNDVUdw5YlGR2jt1YkXPcrNCgvUbBx+hkdJNDuJ+myJ/1ujIXfFpsBTz
 G5TV42ae+7kfpvpl23ufvnPVrG0+k+sgndyEWqm1i56LGEi2+/C6N8ROb
 nzIW1ONBAQq8DtqCkgE6q/ea/pCzOf/udSzoFJKdwy8s0mTEarIWSnBLf
 ajRdFkcc1s/HURJP871GqY7J7k8VUKBjo2DJu+zjK6BYInN/C9SY9ZMPe
 F0tWBaorNxAbeTJ6wnL7dEMl7i+As5MRMRXlmKvbvWaqMrKHyCSmgk2QX w==;
X-CSE-ConnectionGUID: A9yri9moThKkcjjPHZKRnw==
X-CSE-MsgGUID: e6efk9E2RCGt28GipOhYhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6594011"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6594011"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:01 -0800
X-CSE-ConnectionGUID: z0orYfzkTHytsSR9zoZ27w==
X-CSE-MsgGUID: vRHrVXGZSZS1TWKtI6sSEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17541999"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:01 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:00 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:00 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HjkTS6P5Kh5rSbzet4bnOJx82hv/GEBlcf5xny8zvt8uI/52oB1OgefpPCUtmhArdJp4WUuev9MJ8OFGiddZqJtiSb5G8CzaegNZe19hJj8xsMPZkGl+/Y+JuMupKyQAKa4He3lG7GHaIBFZ+501glh/gJ7ZHO40DXt+WH43cnJi8GuTgs/M7+6XfinwnSkLZ17Ke5FB00QjmT8tr9vWjiN4Hno+yR8vr0W12Qn0AP2YFu2nNrcYh+W6Hfil6v3FR9+RFjlE8rcHCFegkURV0g5x0LOlLVYclyc0Zyok4bN6E6freSKCHjvN2ctW1ulN/+rUVNKmHeGw5acgMMrGYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=37yNxnKzopJkIGPoIZ+7HhxChCpgtLKp4fU5DSDbHQY=;
 b=cqt3N1cbP0cHY4To4iKnza67lfiDEQARsfECJzoH8Q0MwXwpjatSw3Yz6jCNz3oK+ASNrNMnhKduKlL7ZTLHwBCKONqpLUZRQaq9e5U1BC7S5a7eGXgv+Bx/0stjLi23XaWxzcyFPi3hnDwncu1QaJ8x7N1GY2ve4kDzcSFQYHoxp10qD/5PznjibI/ordjU38kOmWxQ7WQEcvWUTiL5RdKGyovG6rpuEwb+BuaIAG4g4LsjDg9DlxHLtiC0T5ENnae8WbhzZTBaZ3nl2xlEBDDtfAGqjtX6smC+IBYn1MkgTtYrIC7jJNEVflVihZxEp9UiH6JEnmPeiDopx69oUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB8106.namprd11.prod.outlook.com (2603:10b6:510:255::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 18:58:56 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:58:56 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 00/15] drm/xe: Read the PMT telemetry samples as defined
 per GUID
Date: Wed, 16 Dec 2026 13:58:03 -0500
Message-ID: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR06CA0019.namprd06.prod.outlook.com
 (2603:10b6:a03:14b::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB8106:EE_
X-MS-Office365-Filtering-Correlation-Id: 4271095a-81a7-4cee-7baa-08df5ba6a256
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261022105027099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: jAkg+U7ftisIa5sXUQKmyuQWjIfCG80kFzq9vhTl6LALB+6k5F9HtgbPOj6U27Omy/vJd45tvbnbVsDfMuZzhrfTRA1iVBRQQVOp8MmqYJjRnoupT3I9XIA+BqnHDWYZlPUdjSRbb47VZaIzfGjPsprC2VYhEg5b7zSaOFfUQfpiUegysMeI641yz35RuthUEueVDyvV3hnI05EIO+7Cv/tjB8kdZuBUxTIVUVBVGFWCovMRwe4grzrtcrXtHyoqOohvj1R30OIIQTFkbT2Pj3wQYgyxPCwqzJlzj/D2lYBe9yiZK1MjF2XtPAklAN+ofe0x6WZd8FQYxATNuJdxFvtf3YoLKd7QraHFoy78uHW0bw3gyxvFmoTODzFU9Cnz+YZKLbAC8CX4zCDq3KdBKaLAhfN14ssoUjqElP34mF54ER1Sf2WBbf8+kQUdWHbkkXuS2fBRq6RC42Lrl8NVaZKOSZ1ZqAKP7wo6KSRMY5R80ro/F7T69OAP+c7jQ5IevhcQEKbcOKnWIxFDJGErelqHH4MdkDVEJhFAuSPe5FBsI1sTVkJrluASmEB/ZAvu9F0mrEnpdBbAuKQEXEs/iX7tngoYGHKIA0NlaaSVvnUWk7A0gCVKyAvGREkYGlyNymW8gZuYbrS1rLneoPn6XtI8xVVBpIgv2AeIRnEawec=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022105027099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Mj19J4+F5+GdSg0g+Gv/KXh/0h+HOPzoLWjRr4d6xcalEBIQEMzZ5t1/e0U/?=
 =?us-ascii?Q?Yzs1ZL9aR+gAW6ZOWQF7dAnAAdj8k7bTBrzB5sxADqMy6ioYycRe7tZBoaxM?=
 =?us-ascii?Q?vs97GU2Qcw++6j2OwZCslbdvo9uCYZ9Wxe6fEyNWBoPz9HeKDVNrwPmGuNSJ?=
 =?us-ascii?Q?Qpzqcz87hFqI3MdBaUW1gIk3hDx2e3o1aseTqzQWMgQRnWubCpQYBAfAE5Ch?=
 =?us-ascii?Q?0zaqtO94YheOXJuLHsgPblN862agNEyuuFuaHEL8FbWy1JKYouNVvU+SJXRS?=
 =?us-ascii?Q?HICLAjXHPubTvjXIIxBdWuraM9n/G+939S3r9j7P9spaBrL4tc0tUMnZPAmf?=
 =?us-ascii?Q?rV/K2YKpnjQwfqUZdani2Bfs2uCEXQEl0AuJftVPs/L97JyJga1ffm9MnOfN?=
 =?us-ascii?Q?R4sjgwbVf05d3hXydCo5u1/e1RLLbzoJrs68DspkrFYKJ4EkhUq6Fc0gh3ad?=
 =?us-ascii?Q?qTw9j4N8A/53btHfIPnvQFczWsM6vypPyW7/TQdFn4cA/BeaRl+0/e91MhBB?=
 =?us-ascii?Q?8zv4tyId3e8V25erMMIcj7WOF9XpoM1tz7HtDpKZ64ozz8Lq0Boaf/ouHcC0?=
 =?us-ascii?Q?jHQsHn4sYmVfEE+s3dzw1TsiN75qvjRS2aDk0fHd1U0cioCPSR+7lZy2avrR?=
 =?us-ascii?Q?FW7jqMVxKDTvHfIOZPAE1PAdvcAQm9iHyy/qOPDW+3PV0Ciy48nITKg+HbWX?=
 =?us-ascii?Q?7M+oKEwes4iAWmIy7cJI3ElNyzr4vU9FV32wn5zSS6/ohUiVgWupRUT4e50Y?=
 =?us-ascii?Q?+4724ZhnF21TVK8xijsp+FIMrJcYn7/un5LdsdEQQwA16Dq3hQqH0bmHphuA?=
 =?us-ascii?Q?DLnekG2YCkRzibgikCoQw3fpHIDEsi0L/KsY+sDdtdd7/u87EZmmWcNxIq05?=
 =?us-ascii?Q?qXVpnwEQ/zX/Vj51GiKDpI2036lx989J6ofIgmD0+sI4QfELsilCx0GYW+Yh?=
 =?us-ascii?Q?kwpwlTJnPx7NNcFT4Mdf4N1Xi6UB+vuFE6Qxr+1qQZ5Iqi5cII5dGmxaVR5J?=
 =?us-ascii?Q?A2BX5sJINpWXT3jDN/r9CaymxOYN4mE1v2xtwYevwpD7XNCx6RXoXnhDszpO?=
 =?us-ascii?Q?ihB4l6yThJac/SSTs3XBSJcUz1BOZ4WlonijMsuhE6nbGOrDqT5Om/1HjWTw?=
 =?us-ascii?Q?LFARNHfdar2kl8jZh2K6Jzaa0ZfKEZCb2ZR/4vUmsjUB06kxd27v2MZ3hBvo?=
 =?us-ascii?Q?dClMWNBgg6VJlaeJm9m3hA+l13QS46S8gJg5NHP3jHlhv2OOG62yT6PulXXe?=
 =?us-ascii?Q?ti2JXGUJsweqUEqYSkHT8SWLoa/KSIZ0jL8JfH/U2tsSvDOD5cAJfdjcOkds?=
 =?us-ascii?Q?CUvJdkxifcOUEs1Ceym3dpTY1skM/RaN9SuyhlyvM6re6rvkopjxyQ4ngwkX?=
 =?us-ascii?Q?RttogmBJGYR7we2m0VPmCAe51CCe4yKBf6WpUStTz6JBB96r4ryB0SUQWCGx?=
 =?us-ascii?Q?oEdf+rGbkq1WxwUPJ/4nh8R7gAPdhFjez0IX+WXCrtXAbgyh+h0qT3LgQpug?=
 =?us-ascii?Q?tu3XsLRV+t+gJzDFbmSEb/cvfspOg7+9EWrJv/WoIvdt4D+/riu8sat4fGEP?=
 =?us-ascii?Q?po1mZBOHOaT7yYzpQxp5TpXavcldBCfamw4L6kplJ1ys++ckgVOpkC86yoEY?=
 =?us-ascii?Q?BTIc/zpw3BW9hYAgWj9fhS/ERt9GBmOhPMo8ZLC+OJEbJG8ynCsPJtv3jYsR?=
 =?us-ascii?Q?2m5s+girq9eV+P5S6doR0uucogN+Hk1QuPfUsj8Muzpuxmj/r8xaJLjK9AJL?=
 =?us-ascii?Q?W1ghviiRpg=3D=3D?=
X-Exchange-RoutingPolicyChecked: PWDlT2oAsESSzl0rH1foIQw05cpdFFwwuRGuZRwnZN5+c+Bj99fuHatof07xKTBGgWVq3dCS8ZIyN3ldCeqBJcHlBPUC8z8H5UTFiEz3xVj2v1d0XmVFF2O9AEbr1Vyb3p87HLVE+97vt54HowDe6t+IKZdd3F0giGaAjatDNbAYGDnClCY89MJHnDNk3wjOnjwcLQbw4IGdm0WPYK8RsxibxNzuahSxru5JfQDvWOZhYmhNzYudJsybZNoKWhzHp3r7rZ0uxCLh/wmxnhpYuNeuhv+gANgLgMzWv3kBnrCR8180SMS3TgE/q+G/AXPx4RwG91FRgWS1iQsg+vhuNA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4271095a-81a7-4cee-7baa-08df5ba6a256
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:58:56.4993 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gw8wGM041xJcV2JMcM7ys0ba7WzbRuos4iMQ9V/wfVAzKwcvDglB26axEnsq2I68873NIvP1/kG09EMXxQ0eJw==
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMT telemetry users in xe read their samples at fixed offsets, after
getting the GUID of the PUNIT region by hand. The offsets are hard to get
from the PMT definitions, and the definition of a sample depends on the
GUID of the telemetry, which xe does not look at.

Patches 1-7 add xe_pmt_read() and move the users to it. Patches 8-12 add
the samples per PUNIT GUID and xe_pmt_read_sample(), with no functional
change. Patches 13-15 then read each sample as defined for its GUID, with
the behavior change in each commit message.

v7 (Rodrigo+LLM):
 - Check the sample only once there are samples, so patch 8 builds on its
   own (Sashiko).
 - Bring back the CRI residencies at their CRI offsets (Karthik).

v6 (Rodrigo+LLM):
 - Use XE_PMT_RECORD_MAX for the GUID cache (Karthik).
 - Move the PMT record enums back to xe_vsec.c (Sashiko).

v5 (Rodrigo+LLM):
 - Cache the telemetry GUID of each PMT record (Sashiko).
 - Assert that xe_pmt_read_sample() is not called on a VF (Mike).

v4 (Rodrigo+LLM):
 - Make xe_pmt_telem_read() static (Sashiko).

v3 (Rodrigo+LLM):
 - Read the samples with the GUID already found, and remove xe_pmt_read()
   (Sashiko).
 - Fixes tags, if/else for the record enums, drop unused includes
   (Sashiko, Karthik).
 - Drop the CRI residency patch until the CRI PMT definitions are public
   (Karthik).

v2 (Rodrigo+LLM):
 - Per-platform record enums, and wait for the firmware (Mike).
 - Doc and checks in the sample tables, debug logs for missing samples
   (Karthik).
 - Say that the offsets come from the aggregator XML (Karthik).
 - Drop the pcode version patch, to keep matching GfxFwInfo (Karthik).

Tested on BMG (GUID 0x1e2f8200). Not tested on CRI.

Thanks,
Rodrigo.

Rodrigo Vivi (15):
  drm/xe/vsec: Move the PMT record IDs of each platform to xe_vsec.h
  drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region
  drm/xe/vsec: Cache the telemetry GUID of each PMT record
  drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
  drm/xe/pcode: Use xe_pmt_read() for the pcode version
  drm/xe/debugfs: Use xe_pmt_read() for the residencies
  drm/xe/vsec: Remove xe_vsec_get_guid()
  drm/xe/vsec: Add the PMT telemetry samples per GUID
  drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
  drm/xe/pcode: Read the pcode version as a PMT sample
  drm/xe/debugfs: Read the residencies as PMT samples
  drm/xe/vsec: Remove xe_pmt_read()
  drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has
    none
  drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry
    has it
  drm/xe/debugfs: Read the CRI residencies at their offsets

 drivers/gpu/drm/xe/regs/xe_pmt.h     |  25 --
 drivers/gpu/drm/xe/xe_debugfs.c      |  42 ++-
 drivers/gpu/drm/xe/xe_device_types.h |   5 +-
 drivers/gpu/drm/xe/xe_hwmon.c        |  53 ++--
 drivers/gpu/drm/xe/xe_pcode.c        |  17 +-
 drivers/gpu/drm/xe/xe_vsec.c         | 376 +++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_vsec.h         |  48 +++-
 7 files changed, 414 insertions(+), 152 deletions(-)


base-commit: f360b5218783450630793ca7a462fdcff2dfd2e5
-- 
2.56.0

