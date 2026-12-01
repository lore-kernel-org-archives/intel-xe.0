Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F399606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 11:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hkm+POaM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1844210F7C3;
	Tue,  1 Dec 2026 11:03:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2613E10F7C3
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 11:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796123031; x=1827659031;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=6fpMQ1AUi+I34qBowjHj7NlIdjbIRj+CGfRyhsgq/3I=;
 b=Hkm+POaMgLAOoOfnwXN7zivqJ42FpuEmtYTi6ebkc4s8j/rvNLn7IGEU
 MvDgiqktyGhQWZDyrpARar7TYe2uZ9viex5Kzypnb0XWwrNt2CU0qlGzd
 La/wDoJItOk1WXuZSfzL6/jF3z9AuqxaMqtY59qL/iYC/a8Lh3qgeX4Jd
 uT8rELwiOehcPCLgorBm5WcZ5Ib6ST7h7wJa7NSivtZxycakVCc15yePh
 cQFV4XgJbefam+mbAmoFCYlPAlxH8NUCYX3O8gD/hg6HSUxovGBnQPR9S
 +ssntjh15rP44iPd/cyBW0RDwnY6Y7rqj/iIAYggxl1cBAbbYBlzo/6IC g==;
X-CSE-ConnectionGUID: BS6xUHEZQROiK+hfsK3CMw==
X-CSE-MsgGUID: v5FxxWxAQRmXumlOZ0TgYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4957873"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4957873"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:03:50 -0800
X-CSE-ConnectionGUID: R1NA8Xx2RJ2QqM+LGuuf3g==
X-CSE-MsgGUID: nvwekqA2SMiLKZqiKjp+aA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13000668"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:03:49 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:03:47 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 03:03:47 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:03:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ha3b+sL/faLRDF+sDTyPrS6ftMQYnkgYGc703BN3NMTf0fS6X7QcwCvP8Cg4qk5WjwcbFwR9ShD6GxLoX6uV+SZ86aD9sy6aKgZDFZdK9sB9Eo2OOwgqi41KEwrFvWcje/sGlo9nR1V0+jGUGYJayrdRIzegyf/Eet1HnMVeaWa+IWFA9HKxVf9m7XVzazkvV+A0ZIz5BGC7JCE4CCvG9NXoKZNgmEIIs7IyBBfpdLLqFKcnDmZ/qHgd27iO7vaNESy3FW3vqSdYGZ19nRNLaIdyL3vxXF5L1TprxqvUsorylKSg6LLk3/o4CDRv3dJ3v6/GyyFex8TFmVhMIyWyyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6fpMQ1AUi+I34qBowjHj7NlIdjbIRj+CGfRyhsgq/3I=;
 b=XPJ8DLGCgr+rIxZB89x45/Ej/0gbcUhd2vYTlifJDOzth4EGMtj7EPu1SEXpk9izirw0ZkCDlrpxv8Mm4QvuxKpt3o7HDHH0ybkpsV92zku6R7WzZFz3DUAXyxIEtrP2A522QW+lPxLKdRxYGwNsNYs36FypOM8q0dISNCI5PDwP7AJ1iVQonIquUcd32BMNZ2MFUihkFXZYQ/CXuW/ivtaHxqSofqAyA5AuqxEBHXtj7p5+G532SHeltYPFTBNDlSBoblJdQmLzuWAkV9E2iURBOtA06uNXuJnhQaurqFeoEnfeRRKxSXV8eW2gJ0HdOaYnl5D0EzTwrbrFCQRbQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 (2603:10b6:610:408::12) by CO1PR11MB5204.namprd11.prod.outlook.com
 (2603:10b6:303:6e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 11:03:44 +0000
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd]) by CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:03:43 +0000
From: "Gupta, Anshuman" <anshuman.gupta@intel.com>
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Jadav, Raag"
 <raag.jadav@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>, "Koujalagi,
 Mallesh" <mallesh.koujalagi@intel.com>, "Iddamsetty, Aravind"
 <aravind.iddamsetty@intel.com>, "heikki.krogerus@linux.intel.com"
 <heikki.krogerus@linux.intel.com>, "Ghimiray, Himal Prasad"
 <himal.prasad.ghimiray@intel.com>
Subject: RE: [PATCH v2 2/5] drm/xe: Request cold-reset recovery on AMC OOB
 request alert
Thread-Topic: [PATCH v2 2/5] drm/xe: Request cold-reset recovery on AMC OOB
 request alert
Thread-Index: AQHdgXP1d5NSkRzS4UGIgWf/PntO5bdIBEeA
Date: Tue, 1 Dec 2026 11:03:43 +0000
Message-ID: <CHBPR11MB250747955AD3DF1E3356C093F9954D2@CHBPR11MB250747.namprd11.prod.outlook.com>
References: <20261201091109.1343470-7-badal.nilawar@intel.com>
 <20261201091109.1343470-9-badal.nilawar@intel.com>
In-Reply-To: <20261201091109.1343470-9-badal.nilawar@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHBPR11MB250747:EE_|CO1PR11MB5204:EE_
x-ms-office365-filtering-correlation-id: 321d6ba1-df48-4aa3-ddc8-08df4f9ac3b1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022113327099003|38070700021;
x-microsoft-antispam-message-info: yyLBNNlw99EFMt58JoEAo2Bv9Nr3JV2UAQtdu0ZOnu1E6A1MueQyqDhKLvv/3vDyCovbY2CU0wedFZKI1IMaczmmr32CUzFoHG3unDv0bnCCbDPVUlKGBum6kCMdaGFwsyb7QGHH3pufvvpif+YNSDUQeMrLGr8PwYbBXTnFLBiWIN0eUsWMOhakL/uSHbwov9v0AiIHHGPhFJaUjTn3Rg/e00BTwIX6t7itkA1wlZKOQVJqdB2S97GBJrASnjPs+ou9d6qJv5/3B/XL/dQT/Bownio0FuSU0u2H3AhvTRsbj2u1jSNnSBESfVDBqXRrGtJ/YotKz4Oe9EJ8ursrUdRCjGiQtZ2RfkH3gxwtbTqkYWlo0vs7SeOMthLGxlAb6lKPc4Xy8HU0whRyRVpaYM9OgdEyfC1CAD2UjVcxPBFSZZxb1pInwKggQrlYPRTgMENMJflILFrnduLrNsb0/EpchUOWgjlSHADYpkN1PHFqefedXqX++lWBZ6319IYquYL/+SSWM/Xh2tsY/WNVJ2K8PiRy4IshTvD+IzER89+hKx95V3OTw2DpSRTluvVKAyj1ajlr/o7KjnfSM27sFEaRhE69XpnjM8VxYFUziSzEqDyx6aFP8pjL7URL6bPrlaz6BtAgJXD98LZTmfG3uo1UCAqlJ3gMMkvbmnWeap1WvHEoZu0fA48PVhktKO57J1Zg5CVh6/Ws+YGCXNqAtiy2oLGxOB/tLfApzlrpkC8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHBPR11MB250747.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022113327099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?zWmDZUQnm3g18Opln4Cz/PzrQZD4MVjsPOM8I47udB7kEE5yQokRem0zNiN4?=
 =?us-ascii?Q?38t4RfJ2YFglSN5W/Hpgg4sGdMGOnt6CDnOCRzzdwsHqGjfRQcQipCHuXGDA?=
 =?us-ascii?Q?NpV+bR/9QD2VMPyzv9yKRUUzXqmSLvWJNfAP6t4EEmhTdg6sGMPLGlrGBKlM?=
 =?us-ascii?Q?i3TC6y8h8VyB8I8NVOTSIr/+iiPEoVEpxXDHAUbrKqxOkhp2vPiojdCvdhuS?=
 =?us-ascii?Q?lrNWg3QT7h1dAavKzH1u6dTGbkGjwxZx6/IjwtkvNaB3NgHeTfehKIFuECNe?=
 =?us-ascii?Q?34pKqTuNXDMU5Nu67W8rcZBSAottuEjr6/v/F916ET3ZEcydmFFjcdjcvET9?=
 =?us-ascii?Q?bdAiJOvLl4bbOUaBICjD3v4PHOeAAkANDjupyhMeVJ3otyjRYy2LVVMSj5rx?=
 =?us-ascii?Q?W+nYu++uj8rsx9yKmwKJ69wvLZ1VMQbfv1gudAsDSpX9UmXL6sY6uofFSLPp?=
 =?us-ascii?Q?w4aZZ9M44il60sSC6dtYn4xi+EVmy4EUDmf/mrSWRJU+JNmu34JvKp3BmeV9?=
 =?us-ascii?Q?1IIKg9LrFOYvKX9DbgN2/tLFbxYhPs6ExVtN9K1IucH+/h4c3uUyx33XsgiK?=
 =?us-ascii?Q?avdIhweyWJ/sc+IfZnuKNtG/4+uCbXSno1TCOe4EehrnKCeWuzkFVjODPQOS?=
 =?us-ascii?Q?6geTHLbhPqHNDLDpxVhUYvqdhptCDFqor7B6SA8ZKFd+uJGQf4uy11ArSNrb?=
 =?us-ascii?Q?jLW+nXH1/TGXJaxRs0r9+t0dRjaVsMeI8gLj610SnEcn3bYkmnAqieR31FNJ?=
 =?us-ascii?Q?aFILgL5DaX10XpaDjnPFHUvfpcekEQh38Op13vDy13+8KM+GBf/lbzT/2Bwi?=
 =?us-ascii?Q?q/0+hGfcYKwq0eoQ5corpN6CGvAHAy7UJpHwft8wioAzcxW0kwXfERHHVb9D?=
 =?us-ascii?Q?Yqg8x/Qeq4/BXDt3t1wd8EkQA8gzCZeFxL+hJ+5IcsEwQsyQ86+2KMl45rRU?=
 =?us-ascii?Q?CXGZU0owMVBbL5fvaQC4Vz8ejbN/gsHtRY83VInZW3KTVxSKLNKGnAjy9D3A?=
 =?us-ascii?Q?tqQ38GWeRWGmjEJsM1aaRg2tQmSbM5sNnHf8UvxHxlZggf/HytLNOqVHoRIN?=
 =?us-ascii?Q?iJdp0mlACtDciygwdKKcbq2KSbfHzI1Y6KKchxSjcUk+9wctPxT06qSdBhIq?=
 =?us-ascii?Q?36Glok3T5nr5oFz8AP9Vsn1AL3qZcw61CKSmbcfeAmNUeYiEVDrtLzGz8hmJ?=
 =?us-ascii?Q?se37qYnq2rSun9SvhbIOHnXKo++FPsplwYJOinO+bs5hIbampN6mHkt+I8nc?=
 =?us-ascii?Q?8krv45Q8ymxuWOV+QU+FqI0rz01uDTxowsdobXwTmHyO6mgPlRShiJVnE7vl?=
 =?us-ascii?Q?VU87EqlqbF+ZRqpAAJWAksuSqyuVvmrc6qGkKxlaiOouwq17kd6+5+9nBFGP?=
 =?us-ascii?Q?zZai7KyHTqZvSXbvOc9wUHG6XPfzVS3E/bPBtNCFj2gyX/PLUxIiKQnOV4p3?=
 =?us-ascii?Q?YLKnBm9sXTLdbU6eSXRz2OR00J7ZRnSzVmMTvcbuJRmlB+CHNI6v6jowOVei?=
 =?us-ascii?Q?mRsdf2cxFEC207foi+JuNxO+4g5s9tgPYrJSnjsD5ESugu4w1QTcBqiP/yGE?=
 =?us-ascii?Q?ymIIJQgfiQIJaUM81bAJDfB4ZB9l7QiU6EtdTnX3PY5UUKPoYKw9uslnus18?=
 =?us-ascii?Q?7NHXUp0w8PdJC0Y8kQLR0EOyTUfLuHhJ8n/Ad1YKWLowER5W7uXFAAC+dQHJ?=
 =?us-ascii?Q?p51eiIADsevfreA8IcgBdT1ypWPm01EtkSowKKKmNs3OjUG4ZH1DsVEV0BZ3?=
 =?us-ascii?Q?qKFNQVQFzg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: id9FZ0/VC4fHKgPXcr7g2xY5H6wJk8hrgueexkX3q9hNwNxLnevfzTO7PaaR8coo3c0jueBTKgXFjGDRncaUyfD2odZFcK+6uK1OYvaasKOji4waaDXx5mpjILnw7TGtOFcOHEjJc8HGI+ADFyFbMfruJlP+M44rdjqMDjNfIFhSVBGRRir/B73ccS/YaMMQpprfCo76g4uYmAOr//2fS3KBeqBJR9RAaQD1c0a4DUES6R5LvJbuFIVoqL99KjMY06L6nQngH8p/WUvuWc9Fa1oSiFfML5YxDXP+Mp1yozh0yKEHkAUfeoDR3g7p5z0sUKdlqiYZEK9L71sdHZGfcA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHBPR11MB250747.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 321d6ba1-df48-4aa3-ddc8-08df4f9ac3b1
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 11:03:43.6475 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GJng3ya3bVdYzmWFwbEr+Vz0v7W2+xUcgh9po5Py+jW1CZppM+rXPHmS8E7Cd5C7n4/O2Qj5TNGzP4QL1UvVdA1TILF0xt0kXxeTJv9oNT8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5204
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
> Subject: [PATCH v2 2/5] drm/xe: Request cold-reset recovery on AMC OOB
> request alert
>=20
> AMC sends an OOB power-down request alert to KMD before powering down
> the SoC. Notify userspace through a uevent to request cold-reset recovery=
.
>=20
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_amc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
> index a673d56ad673..2b53c5ff0d2b 100644
> --- a/drivers/gpu/drm/xe/xe_amc.c
> +++ b/drivers/gpu/drm/xe/xe_amc.c
> @@ -164,12 +164,12 @@ static void xe_amc_work(struct work_struct *work)
>=20
>  	switch (alert_reason) {
>  	case AMC_ALERT_FW_DOWNLOAD:
> -	case AMC_ALERT_OOB_REQUEST:
>  	case AMC_ALERT_OOB_RESET:
>  	case AMC_ALERT_CATERR:
>  		alert_str =3D amc_alert[alert_reason];
>  		recovery =3D DRM_WEDGE_RECOVERY_REBIND |
> DRM_WEDGE_RECOVERY_BUS_RESET;
>  		break;
> +	case AMC_ALERT_OOB_REQUEST:
Reviewed-by: Anshuman Gupta <anshuman.gupta@intel.com>
>  	case AMC_ALERT_THERMAL_TRIP:
>  		alert_str =3D amc_alert[alert_reason];
>  		recovery =3D DRM_WEDGE_RECOVERY_COLD_RESET;
> --
> 2.56.0

