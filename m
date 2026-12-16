Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C774D606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bfg+1qxW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81BA2112A1D;
	Wed, 16 Dec 2026 15:12:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DE94112A0C
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433967; x=1828969967;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=GITuE6OmRjVFHG9EdKnE3svr3OaiKbV23jHzm4vAZ6k=;
 b=bfg+1qxWi3jVVuQxLTzC73sg2XQ+0Wu7BWdYEcgN6lmmPBGGmaVG38rW
 1D0kD8NAa7GEVMTXQiPSITr4m4/uXgC8Hnu2iJJsKxDLPxlyQHSGWOJSf
 8acF8pe1AW4jkFvu5WAqSF58FzymMbFtk+VArkmsqJPlG5MrmLL6fQo/j
 4zAXbjh1Oga2CQMSMZZ2Ru0fd3l2iDdlwGCdU4BT4RBhJetHzIbh9xx36
 CzRHnxVIAcVmLUeIh5z2LoPwmTBtIkNBqC5cgu+9QKNoQYkM1Ml/A/MKf
 shZwiGuk8SHRqmFVMzZ3x4mNlkA9cC80yOnlbYqIWVWXaXjyc6ZVn0QY6 Q==;
X-CSE-ConnectionGUID: CF3HglaZR3izv8Dvs8HtyA==
X-CSE-MsgGUID: U9Y4Rgg0T6KK1Zc2ie+7lA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6547216"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6547216"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:47 -0800
X-CSE-ConnectionGUID: 2OuoLeITQzOrRFiRnVwexw==
X-CSE-MsgGUID: 3G/232aRSji9mw6MDb+cvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19357856"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:46 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:45 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:12:45 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yy1OGPj3Uf+wTpErqhI1KsCoI84oVOpMY2FC5oGVO1uAbCsh+wsfW5Ew6WLVdc4W92azRzlwbkSzkvPW2U/8Secfo3BrwgWIDLGqPGdgwBzcIWRcR+EyE/Kk5oOBJ/c5Ldtao3WR3mlqezeZD2VQ+CHjDQmPSs+1KeghTGNDUZKSGviJuE+bn/h4gLJnTWd46MSg3HII7uweHfBD8U9JpuFKSjIiQ5jsIxshjGX+rBwlO3yAYhClSOvU06t+1zjJw9q2y6vJ46KAmQvtLUDLBMnZHicGK8gxPRnvGcpuYYm2Yqd9SeehuBfujvNIx3eonjFm2TETQj1aBvCObIIOlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GITuE6OmRjVFHG9EdKnE3svr3OaiKbV23jHzm4vAZ6k=;
 b=PQm01QJ2+/Hnd8J1YOouC3zetw1LpXG5SdipkZVefM8XweIUWzgfFiV5672lSy1vYrEkCnewiojn1FZizXAUHnopCrsOA08zGjCmO73w4bnIr7HWoCPtMDjJ0G4dyrFWYkN6gJQZHUogZaQMXD06BTYdhImqRT3/zZZlo+H5uZxjuRoix8lgC2whd/8ALb3A+/PZzFERkDrRfSgDF5Xy5X5kDqM0ocFi+rOZvdRJs6aHJ+By7hcZOVlt2crexSUhfRPw2D4S+nPWojs3tYMc+RjQ5hja/eH0OZyzXCh7ZmlKU6A+vGVL0O1P/VdnX2Soatz8E1NgCyld9mupxl69TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:12:34 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:34 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 00/14] drm/xe: Read the PMT telemetry samples as defined
 per GUID
Date: Wed, 16 Dec 2026 10:12:21 -0500
Message-ID: <20261216151220.843098-16-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0344.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::19) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 8174b1f9-3981-48b5-d365-08df5b8702f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: dYNcEjdEqskmocgFwNNTiWMsHUhzQu/7oTVUR2QJQMXX0rn21raojaf+K46lpbQRQXImwI/V8KGdww+O+WaK9lQ0DeGet6IP2sQiD2kwzxul69xtTszqUr8o7oDWCjfp3LIc+JToHrhm5Xaenn2hwyswIKWDzgwfEHS+TNEseoglT0QqEG7QwLzwDpJ/ueaW5HShz5hCJ36drKEiFS2ENGTUuaks8H5dgCWe+LfZ4mJoBKjWT+OImPRTKh70AfCqKy5HFP6bjo4mBruQJSjo9Q2aUIbSndia+r0BFC70hDBx+5LZEFR1kyS7/Nglq8LC1067PGICLxGB1Xj+ljNK5GdnYzyF8jHXM6UgW4iWoqCZblzyrF3+2v3svoQMeBZiVxYPm+SEVeWgYB3t8AAUJhOC4EjMCODITldes/mKp/qaX6gUwt/3lwcYr1cjBJzYbCaXLBgBUUh7J2Uzt7MU1ho3Wv4TgJ1H24fsg4Q2fwwQS22TR/o9WCH/01/e7ChVvGShuvxZL7oXRobafnITaY0SUORmAlBrJovlgB+zp+2acZYPrF9vH1xJf8MYd4kaUqY4CX8SvazGZVoK2Wl+EvrdvvH4WOSe1F6HqpgYM05GWgvJpvS90+wa0kJ9/i5W9yC5iWBY81UDVeAXJChLmGR51GcP7Rm9eZGKfjtaZSU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?q6nYdNTG/IlMtzlbJAcjqXkn0Zmtd5kBSqlE5bORhDO4MyMyN5XlyE4cS8fi?=
 =?us-ascii?Q?xTTJOcEikaX/lV1OVG9EFZ1HbqvotrI/YlHecXmOf/+MMk4uTCq0ykw7MRtu?=
 =?us-ascii?Q?tb2CGHTx2m8K4po4wsqUWIFz8ww9mdVK504F20yWlrN+5GmuqngeiVoON3W1?=
 =?us-ascii?Q?YbzuMYIK8AFjkEImFgbssCoLPCwD0BL3nsW+pvqu0ey0R13k+MDy9B+aHrK9?=
 =?us-ascii?Q?8seZzVQSd486Xi88UOiAriOhKvBJJkMe01QbiXr3JPp9U+rOboo7XFhbEefg?=
 =?us-ascii?Q?pOrQyWt8jmRjnASTJhm+4g52SNc4sg4ITGNUU6z/RZ08mpAoyY/v9rUEXi3P?=
 =?us-ascii?Q?25nNein/Xumh6pw1GNYep0laXbnttW+i3x/aLj1auR0Ne5VC2cgvx1/aaNM8?=
 =?us-ascii?Q?Ssbwcq19FmgKCJe3IIG9bhIqrChNcuGhMFgtPnj0ZHSOtcoUOAeyE6Qv41yy?=
 =?us-ascii?Q?CSohZpChzy/x/xs1RAuP7cma9vMNqunUeFCKZVFotcUqthgUw+4e1+I15F7N?=
 =?us-ascii?Q?tdP2nB9CfV06ILusyXaivqQMeMZ8xRk6B5CZDLK9at4D1Mo/OBpEeOU2pIUe?=
 =?us-ascii?Q?B30QbjLRJ1ggY3i3t9WWuy9MKrrODPB7xFnCNatFeLUB1BqUjHbzpcmPFmUn?=
 =?us-ascii?Q?70k2Q+omRXJ3aAn75kSPPgGFi7Ovjghgo0OA93u1LAxJHyWcN+V6VHasU8Nn?=
 =?us-ascii?Q?Puikt4WZssmhKCjehP7f2UPS/eo1nW6xMKJ2FMUyRebJgd/i1WD0hIY+43RJ?=
 =?us-ascii?Q?hzr77X/29qBcYVn1R2B5/Rf8GfhX4I592D21eFMHWm6PR0/r7E18OZhfONPx?=
 =?us-ascii?Q?POGuH2OlQ/iGc+ekFqbE4gT4ymNh3LdIghPqo/185nbnXKE9Ex7dhEXCOvqE?=
 =?us-ascii?Q?96NBjSr65OQdzfAYL3xc+2S8Q6n0Npaj2yF6XxzAvgallrZbvjltROmgOm4F?=
 =?us-ascii?Q?pjdLCnFeHSZP2FzK4vTh2lFWF3qRfRihgjg8rxo8iGm04zbC7SiMB4tCh7MO?=
 =?us-ascii?Q?szJF7h1eC28Hg/8p+/dRvLCj+SUqohYzszyHBTOdbo+Q6cTBr2y8u/gVpuAG?=
 =?us-ascii?Q?ss5vmaoauGtdqwcwk8r8vgKVwoNTghSVXUbnjl/eSckgHFXwGXLAfjdJsFmL?=
 =?us-ascii?Q?z0qN1+ZNNVm+SGcd0lt0agx/JgUl6V5jsgNMvT35I1Fgv9BmU8deerIoDfgx?=
 =?us-ascii?Q?ZbLEZ4EsgP2lHBKorycrwfkyIlc2uCHYMGCRVk0t58BDHZOT9xpbFy3caZ2o?=
 =?us-ascii?Q?z3cLHIQz0WeWMmp8drWPH3QucPuLFJlywtjs1VSy+Whl9P996ZGhEblwWgFO?=
 =?us-ascii?Q?MquWFZ7GPz8wSvWwYsaB1e5JgPYRoRBPs9vw0yrLaJMgZNDJpLGVhYZeCThk?=
 =?us-ascii?Q?74MsvqU40PSbx4UzaYdsjCpsX14K/DrBBpKy5IGiNxnwPrd5X45nysN2NAnN?=
 =?us-ascii?Q?/EpYbDGjN1HyRWuAIgB5Q5rWLBtY3aJKqflqgFaNuDh2k74RvVClf6o36lgj?=
 =?us-ascii?Q?bS2+s1A+/TIZ6z3N5WRv87QImT1MwurEgKxipBVez/jYfq7pC5a+bWwSpO+R?=
 =?us-ascii?Q?iqxSi6ex1tkyM8MtFJ1l3ln3oHyFvZiKbNDLWPGp5hMCqbkTqzgenpDD14hz?=
 =?us-ascii?Q?eAEt/HFtsWCvMKeuO9r5zK7m3kvwM+E081cWkP/5uXG0p9tTEr2WiEotYtwz?=
 =?us-ascii?Q?mVP4umB1ROS6k3AGm5ZGBl7BWiJTBxKwNTvhXlSGOYSTCKX4ZVMv1IvltE5j?=
 =?us-ascii?Q?DDTJY46cXw=3D=3D?=
X-Exchange-RoutingPolicyChecked: oxSRqjVB3NE8NASy/WJEKg1yFnTwtvqw6f0B2d1ILZaM7l15OJflOGWAuW18Earf2GL5YERKWgoOQvocoPkAD/xgy+Xadu9FwLGnRZDpmGW+6G0U6+mxtLNeLWv58kqVMocAgunKtZ8F2gWPz4ZdGDvdSYN3/SAOVjlGfEH0997TJwWfMhsFwm6kA/riYJvvu1fRBYmUuSxk2wwrBP29K472uZxuJKWez+c8B84QBGkyAFdCA69zROKXtUAcFUVJq4l3loqKOlEtIfNCBdl1mVGWQT5+Qb4ODDbbvyht66SckAEosukRP1BCcKZwYap5wZn5nGgB4GeDbZW2vENGNg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8174b1f9-3981-48b5-d365-08df5b8702f7
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:34.0908 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ycGdYPmDmTwgVOV9YmzD9Y25AU51ZwzwOfoucchfg/rog1vdCBAq/kPyt5Z660NgJaMbkZBe/PlAVXRwbc9cKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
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
change. Patches 13-14 then read each sample as defined for its GUID, with
the behavior change in each commit message.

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

Rodrigo Vivi (14):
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

 drivers/gpu/drm/xe/regs/xe_pmt.h     |  25 --
 drivers/gpu/drm/xe/xe_debugfs.c      |  42 ++-
 drivers/gpu/drm/xe/xe_device_types.h |   5 +-
 drivers/gpu/drm/xe/xe_hwmon.c        |  53 ++--
 drivers/gpu/drm/xe/xe_pcode.c        |  17 +-
 drivers/gpu/drm/xe/xe_vsec.c         | 378 +++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_vsec.h         |  48 +++-
 7 files changed, 416 insertions(+), 152 deletions(-)


base-commit: f360b5218783450630793ca7a462fdcff2dfd2e5
-- 
2.56.0

