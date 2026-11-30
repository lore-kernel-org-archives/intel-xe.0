Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8F4606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 13:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SSqrXh8p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D380B10F00B;
	Mon, 30 Nov 2026 13:41:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBA6A10F035
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 13:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796046075; x=1827582075;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=BbrvGiPVG9LGurBRTJop6mtMvkGj0zaWMTUoG85krx4=;
 b=SSqrXh8psjjIrVdVJrgo62pATmefBuvzpOXo06NVzi+R/sdCBoQAN4QV
 EYl8Z30zfAGT4yrMBHOzB3G9lvctAGAFRH1/aQn1fqAtiaqAGHmCZVMmG
 yHH5i/pSkJ2ZOUczn1tlFgQIukOaLtpR3LIjwTT8zLwdA6LZq40m26BeF
 70w84Z8m7+HTkMKpzwyw3y3zoIAUkmotttlk4UzpT2dySw5qnXt0ctFaN
 ycGJ6zkT8pQ/KAOe4/l6jP5rcD1SL1czKLPR8rbAUJW7YiPWP1Sxrixg0
 GULwX2pNCe4E5YOPKiBVu2KrDzNGFmIGr1ZTP4V/BHjxBjLq5Z4TX4nBu g==;
X-CSE-ConnectionGUID: GSvshjomRNydYLAzhTMaqg==
X-CSE-MsgGUID: cJBylv2XTz6INAxueJNpgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4764249"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4764249"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:41:15 -0800
X-CSE-ConnectionGUID: 3ZUnfbozS4e+v9SZvJh7+g==
X-CSE-MsgGUID: 5WKKymugT8ibvjCNxuxHXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="14942378"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:41:15 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:41:13 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 05:41:13 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.1) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:41:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JApF6BNNmSb/hiikL5V9rDCB2kCgHaRzjYy9ejF1mSx+FtFsTt7kOePXcGTmNx3W3/MSCYZgOp7YUqRvCn5DcKysUQk5mEW3cbTxDDgtM9uxyMUqzzwQgiulh1gAcEM5LApEQ+j1C2irvHlR60NSKkA/5btwsnxBNU6grV6WuFN+cHAdSRcgzVvaJVhKrAM1eiuMbcU01mFOyxmsBrBfK7JUb0rKSWv/57v70VQNu+r532xyISGCPEE8dHkhm1ok2ECPCGLB9n/jgQuufq3EMWztPa3HQqTqkzbAKXHUdzjfiXjSbMWGdu4X7+KOD3XfYRfV+Xpo3e1fUf1Gka2SyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BbrvGiPVG9LGurBRTJop6mtMvkGj0zaWMTUoG85krx4=;
 b=Lbz7PqQ8bVirBTWoZfJcrnV1qkfIWY6HMTJsLx8pa/COidtBYarp6rfBps6hUhAz4Nj/NHo2kPdvubi3MMSwqTKPDvm5IRm9vI2G5/jLk6fv8q+niiSITS/wHpF1fI5PgeXFAIk9KM4DPUS8ax9F81bjoBoBtIP5qL3YhPiWUQz/vXtCcQJfUNicOg7BRI+oGPaVtxIL1MysvhOmc4SIAUneR4xC+xh+2qjFjSzm8tTM71qRN8Vm7mq6xmcdGyW2Z3TJ+ThHIuxKFwQY1WOxROPK3X7dzOWYYFKVB+nHihvza1lnfjXlZ05yMSHJP6KrO7tI9O1nFI1Nw4ePkl0Z7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 (2603:10b6:610:408::12) by CH3PR11MB359463.namprd11.prod.outlook.com
 (2603:10b6:610:347::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:41:06 +0000
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd]) by CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 13:41:06 +0000
From: "Gupta, Anshuman" <anshuman.gupta@intel.com>
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Jadav, Raag"
 <raag.jadav@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>, "Koujalagi,
 Mallesh" <mallesh.koujalagi@intel.com>, "Iddamsetty, Aravind"
 <aravind.iddamsetty@intel.com>, "heikki.krogerus@linux.intel.com"
 <heikki.krogerus@linux.intel.com>, "Ghimiray, Himal Prasad"
 <himal.prasad.ghimiray@intel.com>
Subject: RE: [PATCH 3/5] drm/xe: Request cold-reset recovery on AMC CATERR
 alert
Thread-Topic: [PATCH 3/5] drm/xe: Request cold-reset recovery on AMC CATERR
 alert
Thread-Index: AQHdfjZ7rr9UMPoOqkqooDP7hhqMZbdGo3ew
Date: Mon, 30 Nov 2026 13:41:06 +0000
Message-ID: <CHBPR11MB250747B45577F944F4E429C7A4954E2@CHBPR11MB250747.namprd11.prod.outlook.com>
References: <20261127061333.1019047-7-badal.nilawar@intel.com>
 <20261127061333.1019047-10-badal.nilawar@intel.com>
In-Reply-To: <20261127061333.1019047-10-badal.nilawar@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHBPR11MB250747:EE_|CH3PR11MB359463:EE_
x-ms-office365-filtering-correlation-id: c68f4afe-a252-4b2b-1ec6-08df4ee79596
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info: AzRlnID+Z+iKt/k4ZnM5T56CQL23wee7bih3OWnVoYes2hVeFxxbdmGUVSkWJtjR/YVnVdUwcYC8jCYk9aTvfCRS2QFpaN0+vZLqEMCYUaCsD72nV3VpGvud2TlSaTpGttekl6eR5Rvm8AA82SQhav9h3+WYma4lyq2fxQ1Oncj9vUyxynkzV49mKx/4vdpGJnYj73PmRIVW6x+DB7niUwQUeABl/xWwRriPBt6AsooPYHPYxbPZzlqX4gdlLvLSRkrbmbxlhhOMyCKh8GQt26hs5cbkaVZ+1cftsYY+PbPSX7CNODgsceQw4PNaA1jPgzTS4U4CpPZ3hHk10qUuomL3mCyC648K2PT2WcHN+4ljxO7JVsUyFINuwB/Hagd2BKXxRjsY8hpXgViVkwMYYcJWHGk4l8colLiY6/GMFCAn4fJAUfQqSIFDxfuQq4O0wv+vzBJl/jt+wZGvu1C4jJiai8cgLvoH29hYBOhSECTfP9f1rwLNPRS4/NCqbR8KGr2eQIwpzVE78uIsHjGLKsaHEjrR4ohCWV2C+Z4OKFvkzOI1Zt7NmxBUAs9oyOcLVrLNR7J2MaQ0hdh95S3XPE8nfTXDqCLVEFz9jiLXGKJREM305ZzxsZDnlcg4ISEFHJ6qsx8h7+5TVhAvPuLRVa46R3JkA5NeMSMncnkgi102mneSbzjxh5+SFxVMXoyJy096P4h0HwQPBqHwuC7rN7VJZQ3D1Pn9TgeXV/AfGvg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHBPR11MB250747.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?+hQyCobcWU/RutFEB1auPQyYFeFqmhibM1c9NNH+bsQ3h9n73lMSQfiIzBdX?=
 =?us-ascii?Q?mG3XFEMzgheEQrO+wHp5bHwS8lRrWc+FqSXe5fv9L2a/D3n5RsOMM9pdkn46?=
 =?us-ascii?Q?SIFxZHlg345X0gssEYuujP52a1DQuZctFqx+4i/tV5R5qy+s2jv23NF2EP85?=
 =?us-ascii?Q?FV714vEIUdLrenZxTZMIJUmnU3gQeC6ieLgEo+OVyNND7P0ecawEhLaBQalZ?=
 =?us-ascii?Q?OwsTDZgbeEzFkTydjlEaNll+82NpAnpTgYtAgBXtqllM6NaTDq8b2nVPdhZh?=
 =?us-ascii?Q?Dgd0Zwl5EOgw/AkE8RCU91UiQS4ktF4+IYber2lv0zSrc5xP8rPC223YyITf?=
 =?us-ascii?Q?M6if3yUeJ810xEDNftJEGEurqzmVZU78JBpdYskfhDKJmntoJ3fIRk9a1ccF?=
 =?us-ascii?Q?M0F4HZaRZ2xfciHcmG8CXdXLu1IV04kZLRAIkutcxWJW9nynrsM8EavU3oND?=
 =?us-ascii?Q?Ws34o+8BumbG57rz9+nUaSmi5Cu9lN0h7xN2IdM3l7i6uHMGAIWggrd2HU7V?=
 =?us-ascii?Q?mFU2XqpBni0wtbNBEM6i3l7lWajtXM8BBZZBQp6HU7Q+29ez7qk/YjC0e402?=
 =?us-ascii?Q?oY3vQO3dPhqYu0eDsZaLUYOJe9yNVGhoiS22AOIv8PXW19dlKMQc67fH3ZFT?=
 =?us-ascii?Q?5J6Fhp7+VdEnPBo++c56d+BpYbTINf1NrXcB4urCo5v+N8DqeLXYxcuTaQuK?=
 =?us-ascii?Q?HbCgUNsCZ6MYGQ+BTJ3y9NfTHwyxM+J+l8zfEEPNynOt29rwmVQ7mXDrQYFC?=
 =?us-ascii?Q?GJbTGZv5oNUdC14LT8nTZyBeKRyKyTw3O5kWQUC6cn51mR94IsMEwWM4qF6I?=
 =?us-ascii?Q?4aScAKprK2y5lBcYP2KAD3RZqia69FqUa2dCOROnWWp8LMTvhO+T0RBRu3K3?=
 =?us-ascii?Q?9ncFn2xSSH7Bp5qDYG+gGT2Y3KVsr3EFg4lrk+o75LqEOdxao9qcvUBj6soW?=
 =?us-ascii?Q?XI5ZpWJGWdaLP842reRDi+XVyuLQU234OgPcWz9da2fY5cCIg5fRq0jhbdt6?=
 =?us-ascii?Q?LoSPT3GP9zo5hY9FRLBOx5w/bBe05/R0p0wmXLXladnm1hs0trnHS1UCnBXA?=
 =?us-ascii?Q?RsLjDHlGb2m0uLTAifVNlNt+bRhhsp2dG7yeC9WgKfAJi/MhNbXX9jIBLanZ?=
 =?us-ascii?Q?vCZlUxprN9dTARpC5XmilYcFkRFYCjkvH0vRW0t9WjL2yXzd2qUq1Ebb4+sd?=
 =?us-ascii?Q?rrHsSQiJnuDJvIBCgJI/qw103WxLcN8hXmAdnTEadXg+II1EEEflFWN5MycQ?=
 =?us-ascii?Q?vxrL3yOl1NCtBpjFYEbrfOVLUWLamSQ/lDEUF3mBjSnp6y9wN7PgvSNaHnDU?=
 =?us-ascii?Q?d4l8SdtVqBV9K4v6rlTVnSoLeTRXBL0culHeZlFqwwXURmZWsDttVj6pJujy?=
 =?us-ascii?Q?yVl78lYoZ3mP3sLMU+/ddrYSqy0h68ydoyrJryUpxCcfE+SN9mouBjHQXvDr?=
 =?us-ascii?Q?nu2jJ7mzNCHMc+Stcz050la+GneZlR2neohlnsMYFObuMr2kgVyxTEfG8L07?=
 =?us-ascii?Q?rI/dU5CSu//NN6Nn/LyUUbF2aFnqNfkyEdNHoPOfqIT4GkrmTN8VcwVmM1OH?=
 =?us-ascii?Q?wo6PEToZVggEChIgQYyrAzbtlqN/GfiqfUB2Ap2dKA6jG8h7pYHtjKv0iWPb?=
 =?us-ascii?Q?fSKpzOwHPTYd0vlLlUgH8CZAHea25hiSpWpovXLKJmDms22JfPMuZJOZdihY?=
 =?us-ascii?Q?WXfUqiGOi05sS8yOEeqm9/FxPDCCw7j9UtI9VYOAFHeAhG+MzKBTz4p2G4SB?=
 =?us-ascii?Q?I/X6YinEKw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: C4KqgYeZCJzJEUBqzNwUQ/Q731XgET65U1ObQPG4FKhYZQTv+aXUEfAtC19yN6Ii7pfjhHxlg7cJSU+ay7u+qQg/RBkByq3QP9w3uxeYgDX9iOmQxRmZqT8JN1ruwDy6UGg1oxgI+r1YNWthUlW+c+E2ooT0Q9w2TTS/rOaV+aoiz6aX2isON2gTnNDOiaDPfacB82JTl5rpqWJ646ZT/ssse6pBB3K0RdkCuSURraj7CJqcx9+9n1cmejKs9pqG9qaXF0/3WN7ArHzGcQjvvUW9Qcd694ctzAcY2ONDGQtyBaog2PFWfpsFznTO49AOypQnRXEBlBH7bZqOfZR9sQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHBPR11MB250747.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c68f4afe-a252-4b2b-1ec6-08df4ee79596
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 13:41:06.3840 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1WlDdOH3xK3F+/KVZZ/J0Tuvvm6GUDzCmfnwaijDZ5NffV6OeqdQ7cRLj12CLzs035F14P5c5ENP9mQib9YSv/OU+Ytc/PELR4OkJ5Y96PY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB359463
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
> Sent: Friday, November 27, 2026 11:44 AM
> To: intel-xe@lists.freedesktop.org
> Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Vivi, Rodrigo
> <rodrigo.vivi@intel.com>; Jadav, Raag <raag.jadav@intel.com>; Tauro, Rian=
a
> <riana.tauro@intel.com>; Koujalagi, Mallesh <mallesh.koujalagi@intel.com>=
;
> Iddamsetty, Aravind <aravind.iddamsetty@intel.com>;
> heikki.krogerus@linux.intel.com; Ghimiray, Himal Prasad
> <himal.prasad.ghimiray@intel.com>
> Subject: [PATCH 3/5] drm/xe: Request cold-reset recovery on AMC CATERR
> alert
>=20
> When AMC reports a catastrophic error, notify userspace to attempt cold-r=
eset
> recovery.
Please explain with little more info. "Why ?" by providing information abou=
t uevent and recovery.
Thanks,
Anshuman
>=20
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_amc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
> index 346a7a7f8fae..b0e9250fa971 100644
> --- a/drivers/gpu/drm/xe/xe_amc.c
> +++ b/drivers/gpu/drm/xe/xe_amc.c
> @@ -164,10 +164,10 @@ static void xe_amc_work(struct work_struct *work)
>  	switch (alert_reason) {
>  	case AMC_ALERT_FW_DOWNLOAD:
>  	case AMC_ALERT_OOB_RESET:
> -	case AMC_ALERT_CATERR:
>  		alert_str =3D amc_alert[alert_reason];
>  		recovery =3D DRM_WEDGE_RECOVERY_REBIND |
> DRM_WEDGE_RECOVERY_BUS_RESET;
>  		break;
> +	case AMC_ALERT_CATERR:
>  	case AMC_ALERT_OOB_REQUEST:
>  	case AMC_ALERT_THERMAL_TRIP:
>  		alert_str =3D amc_alert[alert_reason];
> --
> 2.56.0

