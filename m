Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD56606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hRqRDgxS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F88610ECB5;
	Mon, 14 Dec 2026 22:39:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F297210ECB5
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797287934; x=1828823934;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XgZFLGdkb//jiVd92FGkqMasrlbix0aU2bnAmSDEM3s=;
 b=hRqRDgxSIijz56Wbb+jm8G1k9RV7SiQKcv20MsoXbMW9rYpa2E6D33yk
 r06RCdKpIlxWqI5yg7w7ytMW/thCxPblbg9fMp4FZEZMjAZdJX3yrPXT8
 DEnFOmy/3j7auBk6N7u2uogSoX7qxmFL83Yh5LRvdmrQMzWdv3o6bFno6
 0d5MakA4dBOGnEGcpX+XGE6f0mUIhb6mR5KQZwiwCUd8VaWJrwqH07rss
 +4G/6DPl99GCu1RLS0qBsNdztQei9hufE7+OUCHz+/lh4Q726/UjjRcSj
 kTMr9NZtmLmvgd5cXXf6gUKzRtjclsVuNeHmy76W3mqlIXUMUbJR0Sa7b w==;
X-CSE-ConnectionGUID: j3UcOpe+SviR16ax8AYH+A==
X-CSE-MsgGUID: 6enStZ53TEqvF0Q6ohpqHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6324126"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6324126"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:38:53 -0800
X-CSE-ConnectionGUID: lbKlDPXVRTSYTP/e2vAJ/w==
X-CSE-MsgGUID: ePLduvHzQySJyN6uQlQwkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16711925"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:38:54 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:38:53 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:38:53 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:38:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D5HOu8mbh7foTJOIwWWj9Mi3jAVGBXuEzU1bedZ/hf9zkeRSwifljd2VsNcrCNxnrVOIn5wEOLIg28lAIyIuTBGTXRjIN7mAxJQpF6qsG3iHUZQAVTYIAS4Ou8KPgRJA7UZEP0sdKtJWVvzi3bfPuyd6lqK45/K/iHcscR5kiXSCredS0Anq2KNk7r4nXLds4CljSHoMEH7kr0IhAh0B33mUTYtyszBZx9EiRpmHS3Gf5DAXs/tsLt0+H36Xe+w3gkCSWh21u8uOWiHH+WovERRCmelvGUCGEN6Zv77XNrxPoYXLigcxn6FUj8k+f7U4eBWxtwWCd+dR0bjyg2JgfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XgZFLGdkb//jiVd92FGkqMasrlbix0aU2bnAmSDEM3s=;
 b=Tm/FNR4dDuBq7j5lJ2o8FZZL5QRi69EQQADyfaOd66COEpSPpR2BqONVes5g+t+o+PnMY7n5eK0/SDTsQi44swU1/HQEMAEH56qW7N05x2AbJeNQPU9m6YBqYl8t4IlDc17EeZYPBvFPjfPzHKodkV2/7ralTakLNKTin8CYft6QwbSDo2/yqa5gMJ0YWBag0GCT/kUVD6ZZlb2RGuGLJaPscA/+gTb+8cgpHyFc3ubSemUfNSRM6SnM+F+0LigG1xFCzHWgqK5nbVwA6n3rO9EkPN7LRg2OrnrVOqR2vD+lu5a4cMYBe+GRPu+xFwgK21p54JRPl84j1ogWrPmWOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by BN9PR11MB5322.namprd11.prod.outlook.com
 (2603:10b6:408:137::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 22:38:50 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:38:50 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 13/13] drm/xe/debugfs: Only show the BMG G7 residency
 where the PMT telemetry has it
Thread-Topic: [PATCH v4 13/13] drm/xe/debugfs: Only show the BMG G7 residency
 where the PMT telemetry has it
Thread-Index: AQHdjAoO5hNXtMfhXk6hTCMOUeO2xbddH6Wg
Date: Mon, 14 Dec 2026 22:38:50 +0000
Message-ID: <CH3PR11MB0461498368CB431257DFC2F442C1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-28-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-28-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|BN9PR11MB5322:EE_
x-ms-office365-filtering-correlation-id: f42ca581-0816-4e80-c6b6-08df5a330666
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|6133799003|5023799004|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: 33uFtgCBWRrt+uKphyVbmDCgn6hQ2MnfgkGy30XsMsFeO0poX5lfrjM/6SeAqRXfw/M7GGgYSWG6g8KJB0kJR+/FaMhsSNOudchitmDVvBz3p+BDdPax/dDUUeODcMQu/H2wB8pKW2M8CVFikOY2cUVkoLz8VAuddkyZqL2wfn6byFAWoJyKaoC2L7JBc3VgQQuxaZuHNKfRJTE5qwDqfM7hxHX+SkOZXIhOtJqc3AV5WQDEPtOc4oMwFe10KOdmDBjXXYXhlkbkBssklC/v4XnKDPlwDwBFbPI9ykak3rgGsOqc5K7nVI6PAHYsEA28OeKoHtr4P/afsC3Gpm6Fjg5Z8zpmShRDI9sQQXoBmD0FY5JmSMvZOEc9vWZLqmZdTPEwb4g8z8EzH8R2zQHXpTlruFzi8NIXJTaJQRa1c0piGYX22/Y9wNCCUEtH8aAh5K7iV+T6hsa3J1gi429iR+r8svthh8Nd5qRSEPyLyxaaXhfmIILVF8aM/yz+71+88MMgAetEFGzJXLVhm79xNvyDDD5k4Lpfe9k41dJ+EqjmaAFSZcriSnr3iRswiGRaDKOKCb476Upu6HBNtLmTTIEv0zwfjHfVBLGFxBfAcxRA5B5vXWB03mC6g5wFhKagH4NtjddTXx+z+yq+gr4l1O1xx8bS2B0FHVgFtI/PZUpnf3tbSqckSHLW9hjcu5thOROoNKjKY0UhDwH782ORsSHa0PolIRCdpeuFlUo//N8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(6133799003)(5023799004)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?SU7VXOjB2L4AMzvNTOuT/2rntolkCfUoEE+xN5nns8sGqiQW/TRK5q2XEC8t?=
 =?us-ascii?Q?q0gAmzW4bels3n5Ijnzymo946w1mFa3M3NqJ0gLd7MDxo8aJcYB7ay6KIk4p?=
 =?us-ascii?Q?zpwCQkJt9pYh/8046tk/uuZ8XD+16iAsO6UtTAJUCpCS4eh27PsjfcaPgtCu?=
 =?us-ascii?Q?IuaYtTC2Cwl2JcAtM+JZHO/KAVlXtZ2g7zOrQkUK8r+axG+kdKU/EJH0DO7e?=
 =?us-ascii?Q?ZiFjGJnqv8V6E781fOnNQ04fi1bKF9VF5cpYwKQBlP5dyOLSj5Fgs5LT7S0B?=
 =?us-ascii?Q?1gUQXaI0WyZNGFjh6O5nTh1g2VLgbaelI5CIly/QSbsWin5qnGpuYFHFcfNR?=
 =?us-ascii?Q?IdUkYX7EjxOnkO5+EkQat2EB+y/7JslXWTaPkavvra33EjyqNTPU96ox5Lyk?=
 =?us-ascii?Q?RjpFljxaZDY3jvkyaoJvbQEOoF1ism3gs2Nuxi0nFfik837nmRqmrcWSe8IN?=
 =?us-ascii?Q?MzC28GXGo+1e3+8jpXcezv+qiRvdawa+0wbBMPFntSUzs96u6yrjYOiR0zlx?=
 =?us-ascii?Q?mmb7a0sliDnCBYkpEJiicsdWG0Yc/RiqOBf0pQ+Zd4V6XHsuzNswyz++oECw?=
 =?us-ascii?Q?GCDvuf1zjAU7S++9qk5L3y2ZuCS0Y7X3j4+D+dIa5IylV04HbYTbNdRThkkK?=
 =?us-ascii?Q?brwVadoxdRJV7mzwjbvbAhksmPqSr8ZDLrZks6AQ2/9LgtKj7+iMMQePECzO?=
 =?us-ascii?Q?j7CkB/dOfttPsoO/qyQ93ymU6XZK0acI3bZxUpN/sfLg2RWMmlULeU0JnUuJ?=
 =?us-ascii?Q?rNNPl/jlgRBTYbTjqZKKG9N1VeCSDy73Q+NbjQ9neDzfLsfE/QDamXDBZTnU?=
 =?us-ascii?Q?o57W62ldscjBqErv9+c2iND4gdK3Nur3k7BDFXfeQ9Z+5w9BSeyb31Hxf7Zq?=
 =?us-ascii?Q?2A+Z5F2MlGrtbC1h7JK+oY47tWg6NLJe01h0Z7D/foMyhVFyivTHQ90lGPg+?=
 =?us-ascii?Q?zu+LUQZQLM6h6qEzZpY5Si/u2xcwqPLYnoOvEjJwSzWobYBtqY8dpQlAJA4r?=
 =?us-ascii?Q?+XvxLX40RKVSZ6jMr3gHYPmupPBTyvcH1bkYjTspQ1hoPcGjd+WDpG0ZmkL7?=
 =?us-ascii?Q?AoXrOpDSn7X0NFvaXFOzFX6mdTOVFBDbzOtSEDgbe//hKvQl6E+OJB5ezAd+?=
 =?us-ascii?Q?TCBfia0yKYjOQn5xyWWFfXusiQcYqC4D2tBTs8Nc1UdSiAMZHCr/UvrYW3ka?=
 =?us-ascii?Q?RsrH/BZpbZYJFeNlS6XKiJLSlVC4ZIDISBL3eymjO+ibK8RdBzkarZzvd2lg?=
 =?us-ascii?Q?tMmrnimieVyzDoALxKDFxFxy0cudaI+z+KC4PK6fd6F0NlCcDr+NSpKJlA9r?=
 =?us-ascii?Q?ZmyV8pzT3HaIpsCmPJhP91eVM6bLheX5jzrDVBpaRMxOkxJGez+9hQvbZ4bT?=
 =?us-ascii?Q?K0WwVACWvofeQoamDtVlWvKIp6hmk4Me3dks8cQa08qgOPFAXvHcWgx8uwgn?=
 =?us-ascii?Q?hHoF2zoGoSVJ5s2BUdvjrNbw77AGKGXwj3CNZ/cvyOfzRA+4JTMLCFsKXCeK?=
 =?us-ascii?Q?hDnEzJgc/gtTN07olPKSWXmxaoltRemjSClKTmnKDsqRqxSWa0CDYcp5VSDo?=
 =?us-ascii?Q?s65/7gLZ7bd6a+FcYf0bpwLV5cLW/NEVmvaerOD+iUoTtJv3d6YsiexZMsDB?=
 =?us-ascii?Q?fsutMzI0Wb6BtKrXXpp0kpjLNfy6WlI8E42g4wgFG6XlKLP9RyqoIDIsqwFF?=
 =?us-ascii?Q?aMHygMuD+YoC1pXzIXyMkGK+kXEEVsXL0CPe5hyX+dhZANHf92+R882amBzR?=
 =?us-ascii?Q?4szC+55UaQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fg/E+/4kJZ9CAESndCjY/VjgXhhewTJeh1Pa/5My/4Br90YQ8DtfIcBC47fCTFBGLx7yMusXrOGkDn2bCpOxPVp2rg2azoQWSeywMxJZJWFXlxcS0Yh+fJvJdhHlaXgoyc5OVt4Nio0sH1RunM1benHQJ5WKFjueK+dPYtFjnG6kyEyrlV8gctd0UqaeQzilZcllTve4pm54U/57uC+sMSWx3hJGqVzH1nN/CA04yf4wLMdeyY63dyxlO0+2DpYmpmwWUDMxhrHnOx3z0j2q9q6Rbp+Okq2mW1cxALcVlwFuu2Wv9naF28kFBvYNlYFehOYiQ5fsbbUatJy9wBn0Qw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f42ca581-0816-4e80-c6b6-08df5a330666
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:38:50.7024 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NcYiU8blLA0W05zQv3IGKgqlZqhalvgBwaJuN2HL/7WWKzF6bHuA3A5oExBjnkzCJhZu76vt4D+Vp28IVK3DBnphfcq1uL5xAX1ma1Q9bpQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR11MB5322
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>-----Original Message-----
>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Sent: Monday, December 14, 2026 3:28 PM
>To: intel-xe@lists.freedesktop.org
>Cc: Ruhl, Michael J <michael.j.ruhl@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>; Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Subject: [PATCH v4 13/13] drm/xe/debugfs: Only show the BMG G7 residency
>where the PMT telemetry has it
>
>The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
>0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
>read, the PMT telemetry has ADM_C6_RESIDENCY instead.
>
>Leave the G7 residency out of the definition of the first two, and leave
>out of the residencies in debugfs the ones the telemetry of the device
>does not have.
>
>Behavior change: on BMG with the first or second PUNIT telemetry,
>dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
>ADM C6 residency. Nothing changes with the third one.
>
>v2 (Rodrigo+LLM):
> - Log at debug level the residencies the telemetry does not have
>   (Karthik).
>
>v3 (Rodrigo+LLM):
> - Add the Fixes tag (Sashiko).
>
>Fixes: 3cc0bce86e68 ("drm/xe/xe_debugfs: Expose G7 package state residency
>counter through debugfs")

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>


>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_debugfs.c | 4 ++++
> drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
> 2 files changed, 4 insertions(+), 4 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_debugfs.c
>b/drivers/gpu/drm/xe/xe_debugfs.c
>index c51b21a0d599..036f7ad20183 100644
>--- a/drivers/gpu/drm/xe/xe_debugfs.c
>+++ b/drivers/gpu/drm/xe/xe_debugfs.c
>@@ -155,6 +155,10 @@ static void read_residency_counter(struct xe_device
>*xe, enum xe_pmt_sample samp
> 	int ret;
>
> 	ret =3D xe_pmt_read_sample(xe, sample, &residency);
>+	if (ret =3D=3D -ENOENT) {
>+		drm_dbg(&xe->drm, "%s residency is not in the PMT telemetry
>of the device\n", name);
>+		return;
>+	}
> 	if (ret) {
> 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n",
>name, ret);
> 		return;
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index c6001eafefa4..3ea2c86d0ff3 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -785,8 +785,6 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
> 	[XE_PMT_G2_RESIDENCY]			=3D
>XE_PMT_SAMPLE(166, 64, 0, 63),
> 	[XE_PMT_G6_RESIDENCY]			=3D
>XE_PMT_SAMPLE(167, 64, 0, 63),
>-	/* ADM_C6_RESIDENCY in this revision */
>-	[XE_PMT_G7_RESIDENCY]			=3D
>XE_PMT_SAMPLE(150, 64, 0, 63),
> 	[XE_PMT_G8_RESIDENCY]			=3D
>XE_PMT_SAMPLE(168, 64, 0, 63),
> 	[XE_PMT_G10_RESIDENCY]			=3D
>XE_PMT_SAMPLE(169, 64, 0, 63),
> 	[XE_PMT_MODS_RESIDENCY]			=3D
>XE_PMT_SAMPLE(154, 64, 0, 63),
>@@ -806,8 +804,6 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
> 	[XE_PMT_G2_RESIDENCY]			=3D
>XE_PMT_SAMPLE(166, 64, 0, 63),
> 	[XE_PMT_G6_RESIDENCY]			=3D
>XE_PMT_SAMPLE(167, 64, 0, 63),
>-	/* ADM_C6_RESIDENCY in this revision */
>-	[XE_PMT_G7_RESIDENCY]			=3D
>XE_PMT_SAMPLE(150, 64, 0, 63),
> 	[XE_PMT_G8_RESIDENCY]			=3D
>XE_PMT_SAMPLE(168, 64, 0, 63),
> 	[XE_PMT_G10_RESIDENCY]			=3D
>XE_PMT_SAMPLE(169, 64, 0, 63),
> 	[XE_PMT_MODS_RESIDENCY]			=3D
>XE_PMT_SAMPLE(154, 64, 0, 63),
>--
>2.56.0

