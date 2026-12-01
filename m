Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DCC606A33D
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D5/L2gej
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57B4310FA96;
	Tue,  1 Dec 2026 16:25:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BF5810FA96
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796142305; x=1827678305;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=rOT019SpBpZVwyh3E3oBIDz+WDO+ZOnC+8YEGcPJg+M=;
 b=D5/L2gejDkf7ScAH5nhKe74g8Sr4iEmhSSgoeUMDKJKjazCKZXll24tD
 9PQ6ptHgLtG8DJxIoP47UgXtdT1shv7GxurMrHgjUFDOXvRXdFw5mGkPP
 CyF8Lf6pVpnV2ykTw+h7IN/XqgTmj6/vZsurcUETMzEXyBXf12tR9xRyl
 nXMD14mEb52p14Gzbc74O27Tmd5SuHK/M1lKC6se3q8WVZpeMzSZZTFvf
 8Mw99bnEPykPMTqrDb5iPr6IWGE0VtRGUIjLSVBu0mVE4gUhZOwpDt5ZR
 1dZ8YtcpWujhuGMOW0IYPOLyegvNSI6gFesj1smyG5mzy983B1EXfULky w==;
X-CSE-ConnectionGUID: TZSWm0OJTmuFTi2YcOejlw==
X-CSE-MsgGUID: HlEDxPwPR5KHCHX4OF01Nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4934281"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4934281"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:25:04 -0800
X-CSE-ConnectionGUID: 1iL7iuqaRMymvhgIr0ip/g==
X-CSE-MsgGUID: vmiFYLqiQrqXKkR8MM8GjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13259059"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:25:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:25:02 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:25:02 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.40) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:25:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x20ydPhxjvJGLsp7o2Kp663rzGfqSTPIGxr5sHR6JR8XhxFoMqBr6UDhr0JfZa36X4edzE/g5guffjUboOJYsUlEEf6L9yOZHou8PXH2nltyDYR7HVTou882GLbFnf9VyzKCqHkX4+yq9ghCnJ5AbKSocs29t2w2mDrNtzy2eh7DRW3WRXMFrBe0BB5+fKhpbY4+9Dc0aW99falKtQfsrNSEjtOwFKVGOjphyqvB6BDCMdtAABZ+lS+Iq9cYMzOSm2TWUEP8gVaDn6NVEj6wyAEifXRy7OeWcWZYaqmHOhhCPDvLG77bZ1U18XKc6Kqyc3txt4VUG0Px0mpI8HsjDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rOT019SpBpZVwyh3E3oBIDz+WDO+ZOnC+8YEGcPJg+M=;
 b=TypDr19jP3kgUG2Rv0G5hiLcUFMG3w+4G4aEFX+QObmggSbKhcttAE1t4XLcGFyMwtLCzu1cR2XyvhhoKolxqrxTN44cogBsanKJAkFriwcSMnmYgLQmmEyL50MPrhVVOE6/pzOggWL+BNdNsib77xNjhSlvfVz4701Bpkjs0BToT6FA5jFpKsvGu1gf0gzs99EiYKv3BLG4sxj5TbhilRo8t+4Q3KtOfZlMgdurfjtqLSCVIU7CW4lcJRpNesj6TROvgR6z95kPRRKgy5SNaqr2p04Dvj6gfR6+A2QLefsQboT624dOBuEx8w5gvq477mfE7nbNDIKNIcE6d4EYMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 (2603:10b6:610:408::12) by SA1PR11MB6663.namprd11.prod.outlook.com
 (2603:10b6:806:257::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:24:58 +0000
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd]) by CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:24:58 +0000
From: "Gupta, Anshuman" <anshuman.gupta@intel.com>
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Jadav, Raag"
 <raag.jadav@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>, "Koujalagi,
 Mallesh" <mallesh.koujalagi@intel.com>, "Iddamsetty, Aravind"
 <aravind.iddamsetty@intel.com>, "heikki.krogerus@linux.intel.com"
 <heikki.krogerus@linux.intel.com>, "Ghimiray, Himal Prasad"
 <himal.prasad.ghimiray@intel.com>
Subject: RE: [PATCH v2 5/5] drm/xe: Request vendor recovery for AMC firmware
 download alert
Thread-Topic: [PATCH v2 5/5] drm/xe: Request vendor recovery for AMC firmware
 download alert
Thread-Index: AQHdgXP6MzcQhQoLi0aTur1QyFJsg7dIXceg
Date: Tue, 1 Dec 2026 16:24:58 +0000
Message-ID: <CHBPR11MB250747D7C94F783DA74E5AFCB9954D2@CHBPR11MB250747.namprd11.prod.outlook.com>
References: <20261201091109.1343470-7-badal.nilawar@intel.com>
 <20261201091109.1343470-12-badal.nilawar@intel.com>
In-Reply-To: <20261201091109.1343470-12-badal.nilawar@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHBPR11MB250747:EE_|SA1PR11MB6663:EE_
x-ms-office365-filtering-correlation-id: 947ff1bb-80a3-444e-49a7-08df4fc7a423
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|6133799003|18002099003|22082099003|3023799007|38070700021|10067099003|56012099006|11063799006|261009223027099003|261102123227099003|261022113327099003|261022075727099003|261021121427099003|261026121527099003;
x-microsoft-antispam-message-info: pkMIBf/xJ+l0sEJ3X72S4Np/OVf1XOPdeaKPBCkPsF1kBs6DbdYU6P1d6bXqpqNZyHw11AkXYJPgMKb61vaDH+6kBSq5EMnC8W9KnZK9S+r1xgr+ZenWPDMiiktoYu27NRoO8+NXfdcwr+Hg/+ILkapPEgdjLFHqYB9uhcFzUk88iXmvPnZZpMHPE3Xgf+CNnuYOvqoj9kiGCN43DEEuVET8meVBGETkZfwvHTJ8bbXI8YeZ6ORqD9Fs9zzfi0BRbT2g5VJZIgFuB4XmzbgtNw+SReSXdHM1cvMlgUykgMumOgspeUD691rLgrFm87aYksqu1B/ntW8tx/ltjqZJ0kbYetkLier5Vn3ypJuzdH/E8bSdnwyeLJQhUQZYp1yOpQeNLkkGgVjaMToatEkYWrolnzCFeIkPX1gXnytdTeTSqKjeOy8luK7CsdBySp8y3WIsp88PEI4CgOhrO7XxytVf0dmI/Nteq2ZvBkBW6szs0MNEgVM8q95QkKsIas5itKU38t1/UDq8yVBcPO1SkRhSswtk7wqQdjs3UuweI3zC2e+cputcmEtr2ma9eawAx/9SU6BJgwsMREXpnFT37nDzXkaEJ/oWVWd1EAcb3R6G5WuuQ5bYpazx2cvO55sZgRGn10KflfOOnXjDP7pUUIYvt4L9S1SWM8jMwfy04JaIwtoIaSZSZblJUx90Zhfn1ewpkzm7kE1uuZxL1xSXMYPyxFHMocNUIG1+KVlVzw4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHBPR11MB250747.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(38070700021)(10067099003)(56012099006)(11063799006)(261009223027099003)(261102123227099003)(261022113327099003)(261022075727099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?EJRjlzIqgp0LQ6vQ6mZMCSdK69YglB34TwtLAjzS9XpWRBQsVyP71OLn6Gm4?=
 =?us-ascii?Q?DArEVXrnv8rl6ND2UiPthQP0ugfq8XsTOQTQxI/nafaI+WV/lbkSSM6qXan7?=
 =?us-ascii?Q?fsmaSZuwRmY/vSTziiDqje2myov+8TOqrYZ3IDN93NU1BIIPE6Xqxb525nXZ?=
 =?us-ascii?Q?xUSkTVOZdEZLalU9Hd3EqzJorhDMv6laizFUSBvxBWjn2r3yZcxn5nBl2SGw?=
 =?us-ascii?Q?2dyn79K6SvMa+zUwrOFtZknqR9PxIq0rJ0K1Ogxff9vlbSwWj0dGzDjBVSbg?=
 =?us-ascii?Q?WMkWmpcrxKPdNAyUl/2THQDFBgLvzrWs3e9at5651DM+HLK/XcaKdUpdNuMH?=
 =?us-ascii?Q?+OBTvoxSt0BbLQ6/poEi47P0MdgUulfEccZwqoHq4Asm4K2ElTT+aT76zcYv?=
 =?us-ascii?Q?iKINNNOm9plc3Qkcb6u8amWyPfdmr0mOQEuOzPZo3/doPz+/+/bK/aCOweUF?=
 =?us-ascii?Q?fwRk/sEwYsSed1rBZ4qgTvynpOO/udXMZ1fvg7eIHO0Jf7GDNfu/Q2i2VClK?=
 =?us-ascii?Q?0Ltb5LtAR2z3HUW7bgPwfAIKiDPWqpNF6lTUaOpO7nbPLw51mbtLHjiQ1IO9?=
 =?us-ascii?Q?rnV6SzqWUON7abzgfYY80HKCCRAzf3Pce+SNsDua/1MD04eDlV91EffWnwT2?=
 =?us-ascii?Q?r48eSA2e9lgQag2JNCu7+2+5O7S8d7NeBXwwW4F9D5MeFKk+91n1qOZF2GzW?=
 =?us-ascii?Q?X1yPnBoFSreWc6pLYGB+XD7d7Vjjl5SGP6gohfVMSBNEDcSe0EjF5sRwMgJz?=
 =?us-ascii?Q?9y6liJixz+vLHPnDCxnTjL9+n/UCOxqxvru87LfG4SqrXlTudPtxZ9MZbsmC?=
 =?us-ascii?Q?0z+hsHqyrj7H/GvjTETTnR+D4clWgudfpZu6PwkVGcRF788yDJIycTOi6VLW?=
 =?us-ascii?Q?xgYbBKhltN3nAOLVixXyVBMEN5vT6o8OWKOG3XBhTHh2xipoYp9OXfttbITk?=
 =?us-ascii?Q?Q1dJhB+8RIdOXsuc0P/V21f/ZvNMCwCEROSyC8dW8IV4N3rW5CONSr5ymZOi?=
 =?us-ascii?Q?k393Vn0XgJzDKfco5CEbp4ZJVSppLZ4dFYWtFRlxhYBz3Hp10OOWY6n+mxVC?=
 =?us-ascii?Q?CtuPxaNMEBQmTmo++xa7V4u9E/BBXoZZdLASqrWECT2BcX0MJmWaxyZuFMdb?=
 =?us-ascii?Q?vf+G5FjVKTNHEERlegHPWkMmVCMSbfUUUa9xv1G0EL6iWre2ItdhtFaoG+5m?=
 =?us-ascii?Q?3M1LLsm68Acu8bdSdYd7upWDQr0rUaFJAlKiWZJ7k1pz1YxxyoIDWbtk9j1x?=
 =?us-ascii?Q?4qUKem0+X3A2byjBXIQ8ve1iHJjfG23O4aEijlNg2mOs7j6JWnrL23JsTYDa?=
 =?us-ascii?Q?N4rN6EudZi8yEhe7j1ghdofQJw6WpFTV7o+wNNfm7A0YoE4a5fdfY70UYk+B?=
 =?us-ascii?Q?R8p4IScTB5kiHCdYsLoXe2yKtf3lc3JxpcT065eg1m+dHLv3DhNW+WpFCFzn?=
 =?us-ascii?Q?sLs2Q/WBGSQdMdYPtyGORALPAIIC8gvqyeWxrf7C0/P3eFdDY6L6lkzmJOD8?=
 =?us-ascii?Q?C72yPGmWVkQIwCnUUX1NZ0RebxM+H3ZqA602sPTW1u/407DutoTYUyfSR1Au?=
 =?us-ascii?Q?Ro8k572+qktuV0ceTo03wfz1U5LOkkOZvqoRdzyRUlydyDkICcAAbbw/wI/p?=
 =?us-ascii?Q?iS1JvcncA3KIMpT0wnoFcA2ETbIYzRNT6uCNXE9hU+k+BX59QOMXkhe+r1Ik?=
 =?us-ascii?Q?ATyMvkqL8IbsVSUM7FKpXXoiJrqBl2OIPsxaPNUIiV7LcwP1OWliB89XgEKC?=
 =?us-ascii?Q?EkG4kKpL3A=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: KYUdLDjOViWmTK77mdFRFAnuKuZ5vWesHDJ87KG7JOpeuKt4xpzRuOllx3yk5aV1wjlE/hLItDpT6QTX2Wc8uCxlYb/sbcnHIBwYgVihCvhJ3gughYmpeAFr20EbycAQjUWNiKp/cGuv13czFk7Yy9AnvtUhK2+nQG4vTqsCUff8O/LduhgwM5Y85gKoHakaLG4Jkpc7sQ1Uwabr1L9Lsp/RNpwGZXA7mSIFz4u4AaWBA46lkW9DrU+T3Tc4DdzpR8MMtfbDZ5FHrDH48Uy1L/jRBXy9rxswZtbmypW/9hBA/Ba52Qtbx3H2u8vsmzm7Rs4lqTZcu4e6AcekVOTn8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHBPR11MB250747.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 947ff1bb-80a3-444e-49a7-08df4fc7a423
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 16:24:58.0387 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: G3YKkUIsHeBOUzosbUYWQUaxnRwe7/qS9WGQKCGBjBTgfre5d7QjshtvbrGVfjQKlK90RzRe1wApqyRlbuf1lqIi6gATQXGjHo+QAVy5BOM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6663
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Nilawar, Badal <badal.nilawar@intel.com>
> Sent: Tuesday, December 1, 2026 2:41 PM
> To: intel-xe@lists.freedesktop.org
> Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Vivi, Rodrigo
> <rodrigo.vivi@intel.com>; Jadav, Raag <raag.jadav@intel.com>; Tauro, Rian=
a
> <riana.tauro@intel.com>; Koujalagi, Mallesh <mallesh.koujalagi@intel.com>=
;
> Iddamsetty, Aravind <aravind.iddamsetty@intel.com>;
> heikki.krogerus@linux.intel.com; Ghimiray, Himal Prasad
> <himal.prasad.ghimiray@intel.com>
> Subject: [PATCH v2 5/5] drm/xe: Request vendor recovery for AMC firmware
> download alert
>=20
> AMC reports a firmware download alert when a device firmware update is in
> progress. Request vendor-specific recovery so userspace can identify the =
alert
> reason and perform the documented recovery.
>=20
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
LGTM
Reviewed-by: Anshuman Gupta <anshuman.gupta@intel.com>
> ---
> v2:
>   - Rephrase recovery procedure (Rodrigo)
> ---
>  drivers/gpu/drm/xe/xe_amc.c   |  3 +++
>  drivers/gpu/drm/xe/xe_wedge.c | 19 +++++++++++++++++++
>  2 files changed, 22 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
> index f23abee5eb5c..e0ff01b1d0a5 100644
> --- a/drivers/gpu/drm/xe/xe_amc.c
> +++ b/drivers/gpu/drm/xe/xe_amc.c
> @@ -217,6 +217,9 @@ static void xe_amc_work(struct work_struct *work)
>=20
>  	switch (alert_reason) {
>  	case AMC_ALERT_FW_DOWNLOAD:
> +		alert_str =3D amc_alert[alert_reason];
> +		recovery =3D DRM_WEDGE_RECOVERY_VENDOR;
> +		break;
>  	case AMC_ALERT_OOB_RESET:
>  		alert_str =3D amc_alert[alert_reason];
>  		recovery =3D DRM_WEDGE_RECOVERY_REBIND |
> DRM_WEDGE_RECOVERY_BUS_RESET; diff --git
> a/drivers/gpu/drm/xe/xe_wedge.c b/drivers/gpu/drm/xe/xe_wedge.c index
> e48cca34d660..7d58ca3b2f4b 100644
> --- a/drivers/gpu/drm/xe/xe_wedge.c
> +++ b/drivers/gpu/drm/xe/xe_wedge.c
> @@ -54,6 +54,25 @@
>   *
>   * - Admin/userspace consumer can use firmware flashing tools like fwupd=
 to
> flash
>   *   firmware and restore device to normal operation.
> + *
> + * Case: Firmware Download (AMC alert)
> + * -----------------------------------
> + *
> + * Identification Hint
> + * +++++++++++++++++++
> + *
> + * ``WEDGED=3Dvendor-specific`` drm device wedged uevent with
> + * ``/sys/bus/pci/devices/<device>/amc_alert_reason`` reporting
> + * ``Firmware Download`` indicates that a firmware download is in progre=
ss.
> + *
> + * Recovery Procedure
> + * ++++++++++++++++++
> + *
> + * Once ``WEDGED=3Dvendor-specific`` drm device wedged uevent is
> + received, follow
> + * the below steps
> + *
> + * - Check the AMC alert reason sysfs. If it reports ``Firmware Download=
``,
> + *   ensure device reset completes and re-enumerate the device.
>   */
>=20
>  /**
> --
> 2.56.0

