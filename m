Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B35606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 23:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nb/Qar47
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C631112B93;
	Thu,  3 Dec 2026 23:19:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 368E410EB95
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 23:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796339959; x=1827875959;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=KqxVu8ynfGeeiCFME/jYNsI/2aoNWek9b8ReGjgztfw=;
 b=nb/Qar47ocyirxVmGcgUNWOGRTpFITtl4py4KVOktEoaONdV3Ytvm+0B
 9FCFBJq21onXr44Km/filgblB32ghwPtV/TwFKB/OEo+5or3vVEpf0d9A
 isaVBzdv1ncApeImi7OKJdUEINclYsjUcUTqE1LvdLbDQE1qe1RJHkQc2
 LagcOgHz5tY5xJ3j5G8s7s4xMLQ64Cv3HDg0HzNBJvCKalb9T5O6K57C2
 0fYuiazs/8aj4f4CY1pSqMR3v0ibu2/fqEdpApWw7s9pT3jCMa48pI4yU
 6Yt8hq8DsfQTiQfHFVwBCg6+LePWDQ/WGFxfYkoizJO21s5i+43s0gxFX Q==;
X-CSE-ConnectionGUID: hI/HjnoERS+8/a3r0ouVvg==
X-CSE-MsgGUID: ZWQLLMrnQ72UD8v1B7Bptw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5312931"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5312931"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:19 -0800
X-CSE-ConnectionGUID: zOLJKbn5RBi6Ikm4QTgzXA==
X-CSE-MsgGUID: qJ64wGl+QE6GAxgtxVDPkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13930775"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:18 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:14 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:19:14 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.40) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TMGHPd0yadOrEebtQeslAJww6BrHonVPPGcBRyg4XF2yjaTskOANmkceugYEGZ9GEK5k3WyQDrNkb43hrqcglpNtyCBu2hGKi6D+imDVcihPZocyTCEcO+dxZADpT1b+/9pq0Z6PPULpRLgdcYgDbs2fR6zK+VAGoKcUdJO4NtaGNp90tfNNfA33C5M+hN3EEt1qkmiQv1OYen+boE/UsX4RkqdP8/rK1n7WTrRHvnTPSSW9qQSjEgGQzfzERy/AAnEs2BEUbosI1i6mSwWykXm33H3Uc4ZS9QEu9yoiO50JrNMpSRwHqhHJ3wv61FC0+ncwnXEsqQdZhHm6jDBj9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KqxVu8ynfGeeiCFME/jYNsI/2aoNWek9b8ReGjgztfw=;
 b=Qa+j9ligvyuLDSTATx63xB93jyDI7EwtCgGNTnLti+lCcd8RRIdMntBwwG9dgm7cW0qxz+Ni7BKsI/4btoqu6oRMgyeMNi9S8WM0G299vMeQ3VhlJG4pvFaQzSXbOc1ju4x+1TtBMXz0vE6lVJCqTzZMfadqmH+6/gnVUvrAaFCeYJ/ec0fWiJauBvyRjxWfkXHKPZIrlcRKWnT1j2ltHVD3KLswfc1pCIMH2qabAhV2lIK5iXgoJJWQwDGAK3DGOIPczvZzxpDqEsyu7oNguLS3Do3HQotC/c9kpUbGTy0roUU0N4ODa8d8gYyQljbUIXPweF3APtRJhkI6XDdovw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB5117.namprd11.prod.outlook.com (2603:10b6:a03:2d0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:19:08 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 23:19:07 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matt
 Atwood" <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: [PATCH v3 3/5] drm/xe/tests: Test shareable GGTT alignment by GGTT
 address
Date: Fri,  4 Dec 2026 00:18:33 +0100
Message-Id: <20261203231835.437637-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203231835.437637-1-piotr.piorkowski@intel.com>
References: <20261203231835.437637-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU7PR01CA0002.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::24) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB5117:EE_
X-MS-Office365-Filtering-Correlation-Id: 0392d45b-de82-4acc-982d-08df5193d466
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 4oXfL2zG1wWxz7u2sw936fiJR3+lpiyDY1wCwO25/ETHOj5j+7qoSzULGYn+q/HoYH/qMDILNjh/WCISpQFkkNYsRecDBRwLdcpP2WeHNZwzyz6Tiv6vQSyIX6iq0h3s8uFkXoRAG4Ut4Pc/UQMEXrU+kwTSUGOBrjcCMsFuuN+VvLcBBN/Q/E29ztPCkEY/7d/ouaT44CbHtE8NCLHuYb5roA+uyn9uCyZMvl3OtnJsHQF1jbo3HA4UmsP/z2qbwLU4FX1TvZbb0MBn7vaTyT7Cr6IRsg+7trFQrhm6pSobNiVjsd0jeFsxcFmqtFpK5eg8fXkpcyAmbsl6bHCxgIkmBvC/VGFXITeDCRrlw9Fnzxeml90Dp12koXvUN0F9BLiXTdZwqZAMiuyBGkZ+6NPX9gUx7lQGrxxZaiZAeLRc+2SLAOZLWJmtqMhVp6VgKOVQyxwjlyqlbp/Z23nwkvQ+a6z1Ux1IND0/KJBPEcmz/pJOqZ6Ng3FHw66Yfs2e2RLui/GWGwvCVrCkJBmpteIE2i9cAtY+G7i+EKpj/8lnsS7Av9894geiaxFHsphbuiG6Ne3f2ozSUb21KdxxWLK7r3YJByG/P91OJbnQc64QY/7kxeuASq2d63X7TqJucHPaKWVvlpv5eeD7kADdSYlnyyNkcejOACobAIOGEgs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0g2QVBmaXVITDM3YzhsazU0VWMwc2pXdysyT0xGcGZPL0k4T1BxOGxrd1Q3?=
 =?utf-8?B?azZhNFZ6elBGekdmQTdyb1RPdU13L0RRaUZzSXptdDJHNEFveDlKY1dsMGFV?=
 =?utf-8?B?NW1vbUFoYmlSTGxOSXZONUVqeHpmak9UZkRCSUUyN2d2MDVPWnYvNDRDQUlD?=
 =?utf-8?B?Z21aTmd3L1JrQml2bUpNYnIzT3N4d2F6cVlVQnFUUlFmRWNpME9FOFg1cHRz?=
 =?utf-8?B?ODdSNURaVS9jMS96ejdaS3FKQkVLZmhZWVdmSXhtOFNZZmV6dzEwWk9DSUJw?=
 =?utf-8?B?RitlWm5vdEVEVHRzaFlDWldQR0k3QmRmWWhpcGExVHlPWGhkd2VlcGZXMXJp?=
 =?utf-8?B?R2IzemlvUXlqVkVsaTVycUJaSWRkc09TVEN2Nlp0Y2lqaXpkeWc0ellSQTFR?=
 =?utf-8?B?VmVxQWVkUDMrbUx0dkNjTXF2N1l0dWVRY1ZlVEdDU0VURHVldzlreXQybUoz?=
 =?utf-8?B?ZGV5amNnUjdvTzlybFhBWm5rQ3YvNVVZK3k2ZWlsMHk5NFJ3RFNJOStGTmVW?=
 =?utf-8?B?VkM3L2lUUGNMNWJaWUFVU3UwaWVReVdHdXFJL2U0K1V0cDFvNUJvejNGUklZ?=
 =?utf-8?B?OHA4YW9PdFA2bk8zTi9YR20vSEJsb1QrQUt4TXl2WTVBZnhlcUNoUnp2cWJU?=
 =?utf-8?B?RUpKV1NkeWhvVjVndGxUZ0FGdGZwSEY4bThaRE9VTzBCZjVSYXo5VDNLQWlt?=
 =?utf-8?B?QkxBaG5kR3dYRWZhMVNmT3d1NlRwOU4yT0N6TFkyUnlyTVR1QVMxYWFqajR5?=
 =?utf-8?B?QVBiQTBVQXlmY3gzRzFBb3BteU9HeS95VmJaQmZHZXAzNlVtczg5aW5vMHQz?=
 =?utf-8?B?Zmx2dHVpSHZ5SEc1RVpxZFBCdGJtNVpPNzU2aVY5MWQ2YWQ5UjA5TXUvOGk3?=
 =?utf-8?B?UXZXZmFvd2dqY2NtTVpCai9Fc3VRQnlYUFhtYjJwUy9PMHpVS1dPUHQ4SDc1?=
 =?utf-8?B?QTVQK2cvNEVGdmMxUGtIWDZHUjlvRHJHcFptZE85SVVaNDcvQjlrZS9leGo1?=
 =?utf-8?B?eFRDRHF5Rjh6c2E5anFUYW90NVFXdTRkcFNPMzZKUkYzRXM0ZXZabzNBblBp?=
 =?utf-8?B?QjV6ZXRWWTRaam1ZS3BXL0t0d1V6NFFwdkFxNXpDU1lHSGxjSUx3Ry9yTkFD?=
 =?utf-8?B?UG5ueW54YlpUNGRDMUNrdDZBWHhrN3o2ZjBmeVA2K0dQVDFaUzl0MWUvL09w?=
 =?utf-8?B?R1pLcm5zampyOTJtaXQ0K2VhS2J2dTZnNmNtVnVEOXROMEdySUltZ3BtUmZx?=
 =?utf-8?B?THFYbWF2KzNwNEJqK1VMM0hBR05ud0xjKzdGWVFtbWUwLzJ6UWZQUXRVMktZ?=
 =?utf-8?B?aXdhZE1CTk9adXV1dWQzbGcweGtQNVYrcUVhbm5Ocndzdm55KytpZEdmNE90?=
 =?utf-8?B?aXFXWTZETmx2eUZaTEdWZnlYQ2t0SFpvZTNKUU00L3JvSkVCVTNzcnlqb0dN?=
 =?utf-8?B?N0VOd0h2cnF2Y2tWWjRmOWFhRHoxWVl3MkVlOGUyN0k3YUsvS1ZLWWt1VDlV?=
 =?utf-8?B?blArOXpaa0lNUDIyOEhnQXY2M2E4UklhMmFCc0RiOGlGcU1CaXZ6WHFDbTNk?=
 =?utf-8?B?Nzhlb0I4RjQxWkhuM3RPUnRuYmR6T2VJa1dDMWkwSUdhV3RuMDViNTZ4L3A4?=
 =?utf-8?B?cFNOM0hxS1FmaUxsTTNoWXg0dU10OUU2L2pSOWpvYS9vR0hCRkdWRHJINkU5?=
 =?utf-8?B?OHJjTVZOaHJtcktSdGg3ZWgyUWxNWDRIOU52cnhGRFc3LzZDSHRUVVJhaXh4?=
 =?utf-8?B?eUpyUnZyUVF1WU5wSzBtaXFuUWlNd0d1enFST1hQblpoMUJuOUNoajhrTGp0?=
 =?utf-8?B?WlljMVBiVmcwa1NrcFhXVytiQ2VrdW8rcC9kSTBDUGo3RkUzci83R3h2TXBH?=
 =?utf-8?B?TEVqcXZyVUN3UnlibmZFZWp6NHNZNnVZMzB2TEtqdk5Gby8wZWdSU051bEp0?=
 =?utf-8?B?OU00VWNlZmRMTzYzRWFVWFYyem5qcU9IbEdwckV0MXZRVFNDZkdlMnA4cHdX?=
 =?utf-8?B?RVFjSEUxWTRqMXhST2ZaMlNJSGJSNkFRM0RJM1EwSkNqVEg2T2swUEJubVpX?=
 =?utf-8?B?TG5aQlNwWlMzelNIYVRvSG1PclZiNjRVdHYyTG5qaldLVjVUQ21GOGl1T0lT?=
 =?utf-8?B?b09UcERMNTlYczJUc2pUUEtENHFGZjcvMnRzTkVpNEFFYXZQbWhWbkR4YzdM?=
 =?utf-8?B?VjA2R0s5TlRFY3IzUjg5M29IN1ZQTGtuUEZkQ2tvTDRDUmI3c1FUaXp6WkNj?=
 =?utf-8?B?N2NSWVBRczVkUWJ3Y211WHBiVmdYMkJoM29nZjh6ZEFxclNSQnlLb1ZYRTYw?=
 =?utf-8?B?UFF2UDkxOE8wcGY4WU96c1RVTFhOaHBCaWRVVlJERlN3ek03S3JDY2x1d0tj?=
 =?utf-8?Q?nYWSR3XbsgLUTdsM=3D?=
X-Exchange-RoutingPolicyChecked: oqsg24ZASJwQ3CXuAUUenpY/RySdZrGJGfYtxO8muk0Tn7QACgPxZ6deuYalTvpOnrQ14F9mHPX+QLxGQastkJqxfFaVVdPTPAFDuRnRjTpYjACKMZQ8sEOoRuVWvfO1j6VvVhPJ6vqQ047bsVJkiB9c6p8K6vgzPgskh2tLq1znvp+3I5yFS3fDpaoAHZr9r78ECQorUVtts7jCk4SQY3RwYIFYT7fpWykMKqg48iJkgrVyoD8c8QYJPUgoXT2htVl9/8EH+oozCeYUHID+N2W5Grp918lWM34vBCGG66n+8yVvJj77UKijQUhq9yx1AHdK/msOILu62wDsLLM8UQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0392d45b-de82-4acc-982d-08df5193d466
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:19:07.7195 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vwjO69pI2q8V5QNYEUMR/ht8s3401ByZGTnXpHz07wUS5kYuvHBOEDYvuDzFJEuPiZxZAGq84taL6fW5xCEAB/JJA9s3K2UYchC7Ed0szR0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5117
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Add a test for a shareable GGTT node and the largest GGTT hole with a
4M alignment, which the 1M GGTT start used by the tests does not
satisfy. Check that the GGTT address of the node is aligned and that
the node is placed at the top of the GGTT. Also check the largest hole
before and after the node is inserted.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
index 202b48b0c984e..090b7dd88888b 100644
--- a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
@@ -306,6 +306,29 @@ static void alloc_shareable_pool_oversized(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, PTR_ERR(node), -ENOSPC);
 }
 
+static void alloc_shareable_aligned_addr(struct kunit *test)
+{
+	u64 accessible = ggtt_test_accessible_size(test);
+	u64 top = ALIGN_DOWN(GGTT_TEST_START + accessible, SZ_4M);
+	struct xe_ggtt_node *node;
+	struct xe_ggtt *ggtt;
+
+	ggtt = ggtt_test_create(test, accessible, accessible, accessible);
+	KUNIT_ASSERT_NOT_NULL(test, ggtt);
+	/* Force the path for a GGTT start that is not aligned */
+	KUNIT_ASSERT_FALSE(test, IS_ALIGNED(GGTT_TEST_START, SZ_4M));
+
+	KUNIT_EXPECT_EQ(test, xe_ggtt_largest_hole(ggtt, SZ_4M, NULL),
+			top - ALIGN(GGTT_TEST_START, SZ_4M));
+
+	node = ggtt_test_track_node(test, xe_ggtt_insert_node_shareable(ggtt, SZ_8M, SZ_4M));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, node);
+	KUNIT_EXPECT_TRUE(test, IS_ALIGNED(xe_ggtt_node_addr(node), SZ_4M));
+	KUNIT_EXPECT_EQ(test, xe_ggtt_node_addr(node) + SZ_8M, top);
+	KUNIT_EXPECT_EQ(test, xe_ggtt_largest_hole(ggtt, SZ_4M, NULL),
+			top - SZ_8M - ALIGN(GGTT_TEST_START, SZ_4M));
+}
+
 static struct kunit_case ggtt_iov_test_cases[] = {
 	KUNIT_CASE(init_shared_pf),
 	KUNIT_CASE(init_partial_overlap),
@@ -316,6 +339,7 @@ static struct kunit_case ggtt_iov_test_cases[] = {
 	KUNIT_CASE(alloc_partial_overlap_shareable_full),
 	KUNIT_CASE(alloc_shareable_pool_unavailable),
 	KUNIT_CASE(alloc_shareable_pool_oversized),
+	KUNIT_CASE(alloc_shareable_aligned_addr),
 	{}
 };
 
-- 
2.34.1

