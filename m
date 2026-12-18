Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6097606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 05:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TSkY+W41
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F9EE10F1E5;
	Fri, 18 Dec 2026 05:19:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CB9E10F1E5
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 05:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797571180; x=1829107180;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=HdK7XAryuk8dpSyBzl80kSNpGNs+Qn0x05l76za4bW4=;
 b=TSkY+W41zVInBklfr4Pel4zW3BOKwtmDvW7krVCTJ+zghiB/WcA6sjYv
 4j2SLKGK+P9M8Kk95FPJFUwKaFWUXUQgwIFxGDDgOMTPrhwYzM2k0Gpkh
 VdIsqTFIv3npEset1OAp0dTi4PSTxMZUy2YW/bZ5q7MSiabq5LaZ4tAQk
 Gf9VrH/GKBbEm/FBkGC18gcgs90Mg6IrgGAkMEdMHcV8ulAWpMeCDcxX7
 Gr2wRdBdrhFtogZi5fTUA5qBwtGVbcBAag+ydccv3vNdarNbancS5YrJy
 1jLcJY5Ve+Rlfr6DyAMZeSX56LFHABmAy1Hi6xPaV7zdju2nfXXb2puq9 A==;
X-CSE-ConnectionGUID: NTMH/u2NQgiI6cWXLcdPGA==
X-CSE-MsgGUID: lTaEVKPOT5uEIMIsQBNi5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6713025"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6713025"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:19:40 -0800
X-CSE-ConnectionGUID: t+kebpDGTHKJblNvNRix/w==
X-CSE-MsgGUID: OnMggjejRUKITXJ4j16i4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17816701"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:19:40 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 21:19:39 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 21:19:39 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.46) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 21:19:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qz3NpWH3SyAovc0iHfpTxtkwlhcSHsCvf8310smnMc0kkHoAaLp3im9VpdgJ+CAF4Pt/6MIcxBkt0ulX3o532uIB09TftjD6YclpUI6b+wTiib/tnIO6NHCKU5ZORzDKabpeGQVlxzc88WORrxfjpWZ9hFQ4MMpg25RZgXZup0U6EDWnSMoALjiGzAnlind/eNMTOive6bN/7BCCbUJG+nb9BLK3nMpAimOqBSVY7THjXliRbzHtucyhOgvGAdMqrmEwiIGOHjLRlFtEdKZnb/eU/rkbRD5ppgcsFgQDAOKo1ZiwTiAGBzDkxkaH7g13iT0/Yzs7mujnz3hC/oEzpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HdK7XAryuk8dpSyBzl80kSNpGNs+Qn0x05l76za4bW4=;
 b=RtOP+CH8b8Bk9dGzhd9m9VbmA5ZF8Xzvas3J/bbgAp0Z4GQA5Y54j4b91Chctgp4vQVCDfTXXh+3xZCEc0yulb+XfeCEC82AqvVUPBBTNIO3WoU5R/5tZKyAe78/Y56+lon1/klXq7CEvnjUkEjneczsbQujGW8/Njnab8qoNi7ox9Zxo+YIbdtrYKBkPvOomzH7MPSHW/j5aDYuTiWIaCYPWsbuATxMlJvAnEfJed4OFIYTtcVxjvZdfoWDscFLk+ZtESWPcJIIRLPJsdSEB529eQdFMmEJ8BLbYl7TumBEQ3Gb51n9cPiVEqy4YhEQ+HK4MdoPGWMCfXAEi69Yqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by CY5PR11MB6281.namprd11.prod.outlook.com
 (2603:10b6:930:23::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 05:19:34 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 05:19:34 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Winiarski, Michal" <michal.winiarski@intel.com>, "Piorkowski, Piotr"
 <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v2 7/9] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
Thread-Topic: [PATCH v2 7/9] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
Thread-Index: AQHdjkYk09Om4vc2IUayh0fp6/U3urdiQSsQ
Date: Fri, 18 Dec 2026 05:19:34 +0000
Message-ID: <DM3PPF4C59643285EF07F47E256C5EAF0C9815C2@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-8-lukasz.laguna@intel.com>
In-Reply-To: <20261217164428.4126895-8-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|CY5PR11MB6281:EE_
x-ms-office365-filtering-correlation-id: e84dff9e-c182-43e1-a7ad-08df5cc680f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|38070700021|10067099003|261028144727099003|261026121527099003|261102123227099003|261022105027099003|261022113327099003|261021123027099003|261026140227099003|261021121427099003|261009223027099003|261009221227099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: 5ytWaH0asO+b9IUDcw/2y6piYH/ep1ipCj7Wthxeyg6hriq2Exuhsuxtjt0XF+YpISW59N6IajuoPAuLM/EF+C/ej0kWnxqhZhsnPq45mEKAyOWS14G2JYbhD22ay+OlhbKT9ACGK5maGhkg4VxWNQqURisWAEqZMQetm8ji1BmxCsWAdYI5UiUgI+jHjtuskv27NO6EPD9cdJ7OCjEdI7aciyhCXP2Q7X7DAjXI3yzhD+QnsX3r5QsUKtG6hj0sEGqLCqGMYO6omO+0AwkswMXBZ50ogfhiEZy99YFhE0YyaEd3XZNunscmkUBVsP0zsC/fqNGMBdG9S04TvujkcGwePq4aZLXduvDTOSHFdZ0jJMjqiaGZjhGFiCCvw1v+PSxvVuRYhSwZtiXxpbPX2JrkO7O0k8T6A+qmEeWuWPjZ4hpeGixGjQ4NlRkgXcQaCP5Np35njfd9ZLuuKpvFauOzIXK4a+R2N8ypDumrbXpsPCreKqBNEPa/gGxKmcfZPNRnPtG8zQ/XS0xb+2QJL5SHgywxgoEb9bxFRSEcP4NOW7VpaOQgoBThYdkRzNKOpesyklvQr29rZvgdtE5ZXggh7YsDYIpB0QbHZPt5Rp4Utt2CsIkNkAY0ZMmX+mfavPRb85unW0EUQTU0DppUsMB+LmhgO1kGN1/1JH4qxbNunTSxKfRx64lJpVuDTEnyOrv00QRVW6wywnluHa92wJNelWMHz5USqT7uftESF1E=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261022113327099003)(261021123027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261009221227099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?Ava3bP8wbvhQ2wOp688jrU3Rd807JEOXQXy4rPBOSkjpowB9ZnDCZ65zDX?=
 =?iso-8859-1?Q?NVzMaQxhYCF7RE6/LQ8R6K72wFG99wRJEC5g7JRFYgISJmiQgWk+qUn2s1?=
 =?iso-8859-1?Q?6QgUfDOxGaQc7uNS6D4INWNhcMPHev8XZabtWI+Gagn+EMXgxls1Igocoy?=
 =?iso-8859-1?Q?QdgGO7b5mBJupBWi83sIEu3xcCjj263x52Kq5S/J82S+GifSayKKwu7nrs?=
 =?iso-8859-1?Q?+SuS9J/gPDjEFubet1NS24xMrmQaEp2ihI0shQ6xTMexEP9f9eGF5nFBOs?=
 =?iso-8859-1?Q?1PWBEnxdNcCI6zRCH42PaY56Vim/1X8/TyKkolPVdGGcNyOaePgCC7RbHa?=
 =?iso-8859-1?Q?RQC/FzbWrhYn+x7bvYvWI1rq3rZTYLC9nrlq9l9rZtdIiTptKsRkRkkPO3?=
 =?iso-8859-1?Q?fu3YRTD5VdBJo9uxYAcofaOazPL1oPNLGmc95QpdHHDshFTkrxbBQBXZG9?=
 =?iso-8859-1?Q?fgLmL80+H/+rgqgfloeSxFB9APQAWBJBadtgiJGB49TpllSEBBZyXulyCh?=
 =?iso-8859-1?Q?YkB9Xzk2lRCXVNxQiQ3c9t2UDqOnHNny59Tmu4Oy8NYhJRQCKy+tLbw1PU?=
 =?iso-8859-1?Q?NxhjRowxTAn110eONYPsC4M+7exHva7O+v6X7zjK4pWfVgloPBolNp3X66?=
 =?iso-8859-1?Q?45VScRjLKxfXBjiuPjmxElVQbNKbcOnWEPD30k4nfFlppFXepbK3mV6x8T?=
 =?iso-8859-1?Q?MRESLcpGfdkBzaabkXBfOKnNFD4UsyTGHbH5AgIV5TlyAjAhRQ9ApbY4wa?=
 =?iso-8859-1?Q?/CKhV3h3sgWngjBazXwlLFy6DvUMU9Wke/oqxbr62I3lTh7Dzeda+Efzj2?=
 =?iso-8859-1?Q?4sNw4qn0Yet1GtisT9w/SO7USnE4Jp1cjPvOph8Xmik6NOaOwOkIzwgbSX?=
 =?iso-8859-1?Q?aXbVncpTx07W9SA4V5kCbt12RgOUmYrrXSbPuKTrfcO8YbIjW2yB3WOD/D?=
 =?iso-8859-1?Q?5NWf64UTxqNnuK+nNz7VXRCoTxsvx5xqinFh4vW7AID54bLre1QJ7WjBVX?=
 =?iso-8859-1?Q?izWp2Znxk7cLuqtW7rfapfLRGvzhL480tb5J2Mc8icZfJuu4vvYi+kjZ/5?=
 =?iso-8859-1?Q?xgAenqw7za4+T6tTOCG4u/ETsXAmNDGfjNI+ICR4XqIoOPjykCD8VtEH+B?=
 =?iso-8859-1?Q?yXzN4kewnXIDZAGzJnjTFWGu4Do5pIMSBabGOg9lOkGM+xjQ8ns/yOSDwD?=
 =?iso-8859-1?Q?LUzztCM4nqckw4xyMO7CFfbFAkCPX4KdcgNh9B0PY6hT/QOzixADVEt8X2?=
 =?iso-8859-1?Q?oTQvmpMHH97H0cXJ/Bpdc3d1cMJsKLU9p67Bkk7GUWPJBIxmH0L4ROX9Im?=
 =?iso-8859-1?Q?quEDtMn+iLwmIvnTuSrJuTvezvTZWZYRCWA1wR6B0RRUfrKUl5n0eCvPS2?=
 =?iso-8859-1?Q?i65LQ6usOuTsgocGtt7EWcDbEni/TDvaf9UMIvmJBeLpgBjAA8YkW9zvgr?=
 =?iso-8859-1?Q?6JUF/3c9iH873IpauJwNFyK6zFZY5EKfmBMeXBjkz7j7LxUjXokOM+ruKO?=
 =?iso-8859-1?Q?4HZlF4XFVmeIsk1KMWvMVrKTlOKSKiII3EfMN8plE1skBQuxc/td+u/mTz?=
 =?iso-8859-1?Q?1lEDOKvoYxc1v4atu1c+g53zk/7x3m5lUKeKx/5K9f+Mxe4oKtFuzFNjjy?=
 =?iso-8859-1?Q?Sr+tsYWrQn5uCv8XefrrmT3dUIleTVYCcyNZKAKk284yTGkdmpJ5z6XFM/?=
 =?iso-8859-1?Q?e/ecfdVoVOAofEaM8MSZN+zIruPk/tFN+PZT37pbA2bNRmfgYsSNUqOOrR?=
 =?iso-8859-1?Q?mnlre7gyGTi4aFBB2k4M8a9VKZRZp6zLu0V64ZhMAZ9RqGQkt7fZ6gsgQi?=
 =?iso-8859-1?Q?GNL+aVTZow=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ndSeooV1Gwl6VYVLpRqn69IBcrNOHsoyo+oxqRvncflpXIQmdA7fAse0PmgJb43dSpATBaNOo6nktDlge2ckwP4Z8osna+WmjQDjG/O0H8LLCZSPw73X2sxa/eVNhLBdX1J7edaINDvm37q6j6TRVcIZ6DdQpgn3IPLJ2wA/fb3Ub9Tanptp9Kz38HercSt+CBdjuxa8EWGCfBHZOrEOt/2EybfGrP8XfUHKprig4qmY/lCMdnnkFOZ2yRtNT7ly47NywQgLxdvXhviQYxczBdZknHZmOsrwJ6wlgaE7Vnej2T0Cc0UaMubiUO7Uwb1iZrz36xdsYaDGf0iyLUN82Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e84dff9e-c182-43e1-a7ad-08df5cc680f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 05:19:34.6695 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zIUVwluKgakOnqHbHqnYsZBgwnR+9Yw7xdhifp89rr+Asq9bw0N4Bqrp4pP3Niv2XNr9rNZwvbfEsSu7ul7aJKZFbpsrRn4Ox4o/7fcgh38=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6281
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Laguna, Lukasz <lukasz.laguna@intel.com>
> Sent: 17 December 2026 22:14
> To: intel-xe@lists.freedesktop.org
> Cc: Winiarski, Michal <michal.winiarski@intel.com>; Piorkowski, Piotr
> <piotr.piorkowski@intel.com>; Upadhyay, Tejas <tejas.upadhyay@intel.com>;
> Laguna, Lukasz <lukasz.laguna@intel.com>
> Subject: [PATCH v2 7/9] drm/xe/vf: Add relay service and handle
> PF2VF_OFFLINE_PAGE
>=20
> So far the VF rejected all relay requests sent by the PF. Add a VF servic=
e that
> processes them, and use it to handle PF2VF_OFFLINE_PAGE.
>=20
> On PF2VF_OFFLINE_PAGE, reserve the reported page and reply with the
> retirement status: RETIRED if the page was reserved, FAILED otherwise.
>=20
> Reporting PENDING is not supported. The page reservation helper returns
> success both when the page is reserved immediately and when its reservati=
on
> is deferred, so the caller has no way to identify the deferred case and t=
he
> existing flow treats both as retired. Follow the same approach on the VF.
>=20
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Clarify in the commit message why PENDING is not reported (Piotr)
>     Add explicit IS_SRIOV_VF() check in relay_action_handler (Piotr)
> ---
>  drivers/gpu/drm/xe/Makefile                   |  1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 53
> ++++++++++++++++++  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  4
> ++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 ++++++
>  drivers/gpu/drm/xe/xe_guc_relay.c             |  7 ++-
>  6 files changed, 135 insertions(+), 2 deletions(-)  create mode 100644
> drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>=20
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile in=
dex
> b669cdb4c976..a0533d1c4583 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) +=3D xe_cper.o \  xe-y +=3D \
>  	xe_gt_sriov_vf.o \
>  	xe_gt_sriov_vf_bad_pages.o \
> +	xe_gt_sriov_vf_service.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> index 8af684caf2fa..cf8817e8ca2d 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -138,3 +138,56 @@ void
> xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>  		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe),
> continuing without it\n",
>  				ERR_PTR(err));
>  }
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_process_request() - Handle
> PF2VF_OFFLINE_PAGE.
> + * @gt: the &xe_gt that received the request
> + * @msg: the PF2VF_OFFLINE_PAGE request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * Reserve the bad page reported by the PF and reply with the page
> +retirement
> + * status.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on fa=
ilure.
> + */
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32
> *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size) {
> +	struct xe_device *xe =3D gt_to_xe(gt);
> +	u32 status;
> +	u32 pfn;
> +	int err;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
> +		return -EACCES;
> +
> +	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EMSGSIZE;
> +	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EPROTO;
> +	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
> +		return -EINVAL;
> +
> +	if
> (unlikely(FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS,
> msg[0])))
> +		return -EPFNOSUPPORT;
> +
> +	if (unlikely(!IS_DGFX(xe)))
> +		return -EOPNOTSUPP;
> +
> +	pfn =3D FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN,
> msg[1]);
> +
> +	err =3D vf_reserve_bad_page(gt_to_tile(gt), pfn);

Are you considering handling soft-offline and decay for VF owned pages. Fir=
st time reported address I believe this API will offline, but when second t=
ime same address reported or not reported based on that VF owned addresses =
need to bring back or permanent offline. PF owned address decay worker shou=
ld not handle it as PF is planning to forward all VF owned addresses withou=
t checking if its already addressed or not. Are we agreeing on this?

Tejas
> +	status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +		       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
> +
> +	response[0] =3D FIELD_PREP(GUC_HXG_MSG_0_ORIGIN,
> GUC_HXG_ORIGIN_HOST) |
> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE,
> GUC_HXG_TYPE_RESPONSE_SUCCESS) |
> +
> FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
> +
> +	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> index c62ab3e880ad..b854970a1e54 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -6,8 +6,12 @@
>  #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>=20
> +#include <linux/types.h>
> +
>  struct xe_gt;
>=20
>  void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32
> *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size);
>=20
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> new file mode 100644
> index 000000000000..3a10bf4e061f
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright =C2=A9 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_assert.h"
> +#include "xe_device.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
> +#include "xe_gt_sriov_vf_service.h"
> +#include "xe_sriov.h"
> +
> +/**
> + * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV
> request message from the PF.
> + * @gt: the &xe_gt that received the request
> + * @msg: request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * This function processes `Relay Message`_ request from the PF.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on fa=
ilure.
> + */
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *=
msg,
> u32 msg_len,
> +					   u32 *response, u32 resp_size)
> +{
> +	u32 action, data __maybe_unused;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, msg_len >=3D GUC_HXG_MSG_MIN_LEN);
> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) =3D=3D
> +GUC_HXG_TYPE_REQUEST);
> +
> +	action =3D FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
> +	data =3D FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
> +	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n",
> action,
> +data);
> +
> +	switch (action) {
> +	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
> +		ret =3D xe_gt_sriov_vf_bad_pages_process_request(gt, msg,
> msg_len,
> +							       response,
> resp_size);
> +		break;
> +	default:
> +		ret =3D -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return ret;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> new file mode 100644
> index 000000000000..d2a0864c234e
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright =C2=A9 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
> +#define _XE_GT_SRIOV_VF_SERVICE_H_
> +
> +#include <linux/types.h>
> +
> +struct xe_gt;
> +
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *=
msg,
> u32 msg_len,
> +					   u32 *response, u32 resp_size);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c
> b/drivers/gpu/drm/xe/xe_guc_relay.c
> index b37f71cf4a57..a0d5e484a492 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -21,6 +21,7 @@
>  #include "xe_device_types.h"
>  #include "xe_gt_sriov_printk.h"
>  #include "xe_gt_sriov_pf_service.h"
> +#include "xe_gt_sriov_vf_service.h"
>  #include "xe_guc.h"
>  #include "xe_guc_ct.h"
>  #include "xe_guc_hxg_helpers.h"
> @@ -698,10 +699,12 @@ static int relay_action_handler(struct xe_guc_relay
> *relay, u32 origin,
>  	type =3D FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>  	relay_assert(relay, guc_hxg_type_is_action(type));
>=20
> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
> -		if (type =3D=3D GUC_HXG_TYPE_REQUEST)
> +	if (type =3D=3D GUC_HXG_TYPE_REQUEST) {
> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>  			ret =3D xe_gt_sriov_pf_service_process_request(gt,
> origin, msg, len,
>  								     response,
> size);
> +		else if (IS_SRIOV_VF(relay_to_xe(relay)))
> +			ret =3D xe_gt_sriov_vf_service_process_request(gt, msg,
> len, response,
> +size);
>  		else
>  			ret =3D -EOPNOTSUPP;
>  	} else {
> --
> 2.43.0

