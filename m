Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFF3606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 06:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=htrvU7l7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3DFB10E0C4;
	Fri, 18 Dec 2026 06:37:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDBCC10E0C4
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 06:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797575833; x=1829111833;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=+1DB1mDwLXSLdfbAS9uKMTcQ9f4XkjMfTWUrwWkOFbs=;
 b=htrvU7l7v/vxF+3Z2TH2EO5p1cISb6ofU39A44bsV8RYB2U6c4GKdN+R
 VBL+cvxeKf+4q7cjcZefYoAIoAhdPPI7otKE4PRHkeLhP8ALxddwKhsJD
 DmZxLycIeGYcHqEtIgBl/gjN+HSFBCsFLjYoGjVZc3UGsolhBNTleqtWS
 SqPEDu1+pE4ukZ+AWSQASuX0wPMp08QL5PyQov8rcy47ZuZ0U7ibVgb+w
 s1Bm5D5+kCDwSLuNQWDK8XRj8U2K1K9X8TaRCAuU54/x7nrp/cM1nqeYd
 YheSAVYSzbvKhW349SCtVor2efljIsRhdZVyugtGeP2w/P2Nu0Xt4t4UM A==;
X-CSE-ConnectionGUID: d2A+k/rbSpe7XyEhojo8kg==
X-CSE-MsgGUID: 5ymNl1IMTsmeEzSKsqm1lg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6740967"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6740967"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 22:37:12 -0800
X-CSE-ConnectionGUID: fndCFaURSfW9OYbQqdQE1w==
X-CSE-MsgGUID: CnCYg2EPQJmPJFkJm5hlMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17920641"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 22:37:13 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 22:37:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 22:37:12 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 22:37:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t7iDh6I5hkZB8jkVszm0jrrCSV+ERk5/tsD+IjKeeK2vx4XadL1WF2eXGsRzeS6Cjk65ZaANzox7xY2Ga0awL8c1TTLTkNQb9eO39zy05u59eCIZw4Hypv5ZRVcijDy5R0DxVa2PA/uOKftpBOGsTTBCxr6+d10grdHjPlyw5XsvQA/85z8qnbBmvjNDSPx0ZfhAaa4BqFusm659LyY9VSujo7cAihhDjMvNITWF1A2hVx5Cek8VmfTA4dETUbmXPyypRoPzUNyeucb5oKZj4iM70uC/HNL+2A7ekYn7wj+mwe/NL/eSA4NufwYZh7JZXVnz9WitHq8vo23PvRSrPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+1DB1mDwLXSLdfbAS9uKMTcQ9f4XkjMfTWUrwWkOFbs=;
 b=KTjW94dWcbQpgiWBnzc9/Hi0YggW4PkfSUMn6tB0Gw58zvmTqK4mzO+X5Y6j4fuoottn6DHsHm59HsCagNwgTHFxV+fefTiKGQm5jQrg+1wBLEB5nLYs2WW33Ck93sRCN90kjCoGDRd1sokTSxQc2Jpflmnpau0zBBSIeaO32P0UwCtJTh+NHQ5nWJ3Ec+Q7rCmENy+PDFARLsh/MD8bD68HnXYy6ZonBvzjYdEM8NO1Ssk0E+1z1Ok0tLUxO/ECJllri+XRiQNqsrhlfVHTpbhCUQchyS53Ol41hE8QGaSpN4x6OryGGqbUjj24WhpGDaeGJ6eAVtg+IJbdZ/MrOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by DS0PR11MB6373.namprd11.prod.outlook.com
 (2603:10b6:8:cb::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 06:37:09 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 06:37:09 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Winiarski, Michal" <michal.winiarski@intel.com>, "Piorkowski, Piotr"
 <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v2 9/9] drm/xe/vf: Report page retirement status to the PF
Thread-Topic: [PATCH v2 9/9] drm/xe/vf: Report page retirement status to the PF
Thread-Index: AQHdjkYoDOAqtCKmyEKfhTeLRlH/D7diV2Gg
Date: Fri, 18 Dec 2026 06:37:09 +0000
Message-ID: <DM3PPF4C59643280B05272815608C8734C3815C2@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-10-lukasz.laguna@intel.com>
In-Reply-To: <20261217164428.4126895-10-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|DS0PR11MB6373:EE_
x-ms-office365-filtering-correlation-id: 7b65d479-f5ca-4277-baba-08df5cd1575b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|38070700021|261026121527099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: 1vB13rEUHow/iajUdyyyK/KWAC3+rtXR11uoUnmCUhmCawuhZXIJtKHWWyOrtyUXD8SEY0Unzz86vC7K6vKNgQpqZ5SaXp276q+lmB2PXa9PzdA6ZiuvwjfjJwEyEXOEjypTW8ZfIjbCckvPmon2Mm7F3RkYpxxcuHSnhpDcpK2BEnjoGqCDp1dUX7qzId3cli0uVoQf8+XprR8HM0hiBZ1/9wAAouGq11Ftlm5UlPX9Davo9SxJo8oKii2JsIBNOl2U9lQzNdF6FF2logNOMfQKbLXPKj9Ik3z0ecNxPrlozh36tLI8Qhn6ve99ocEPHR4GsCms9sYZ8ekALJeWwa769vLnBZxil4EBFgoIlFhIPoYEQxn9XL/0Ef1XHIiqFkOosZvEjZP5Mv/llIkc7sZXKe++4xsTc8lgwvKq1mJh3zdw7yRWAPtp+RZooo+UOHuaPPVGLXFi6rBX/6N9NLzWjui2tV+906FKuPu5Lv7bRheUcIi1OFcWfnQM0+v4/GrTb0JmQhZwRKTY9SUWmw6RgqhINvcIduSvfh48qLWo5SMQWXyQugVojnWNHoY/CynyKCfM07tbbx0/7PuRiBeIOJrkGIjRbac/OgcePj6mOjnM3g5iSi6Yqw/9JfXy47s89sEFYaYAIFS7N6tJ9XAXlZW3hPpZPKjksGlMFaUcr6Z0CQOqlutI93dasn0AQIrmHhHf0nyZHMwfH1AkR1oR2o6nk1p3db4eN6dpFpE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(38070700021)(261026121527099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?sQceZIOIG7IEUXm/qDevfBtaDWqd5EXBEflAqxBpdMHwILgqSLzAczEJ15EW?=
 =?us-ascii?Q?toI7M+icBEOGQCZ/1ymhacwEfHpFDpQFMELwDUBriB60Q+mzUmbvyNUtvUvN?=
 =?us-ascii?Q?DHEChStEgB1NDvtA1Krm30lH8fMaz48WNgB80px6O7kiaXQ8ZG0JDHIy71kS?=
 =?us-ascii?Q?R9Des9ZBTNynHqWQiyjP8LFCFyfXimL4Cgu3K2obVlr35rsgryGeAZEEvjlE?=
 =?us-ascii?Q?Dvp8yCEtlcgcQEXXcQCdhNqkmdCPhgruj0p/JAuH7GAsLpEvYFLd32F3eGP6?=
 =?us-ascii?Q?bvu5fMve9OOwcfauCYVVI2uvWbY6WtEYoVNcdZnEDSRUNyKx/pi4C/ZiTyHa?=
 =?us-ascii?Q?vBShIitawyv4O+ssQ/OjyyWSIcTbjxH0auY9S6ugrNaNyp1Ti168KTa4sd6v?=
 =?us-ascii?Q?WppPpDzlesxtuxEyRouqMg0dTUxzd7MY7Ui0lC4MG8A/BE45t2zyu6KBZa1n?=
 =?us-ascii?Q?M6DgChb6xI37sb7Pbagg30wpqQ+pVQeK958jP9q+EQAebkCRr24rjj0fYHgE?=
 =?us-ascii?Q?1/QUKeotcDopB1OZg9I021/JkHe1uyJXOB0QW6z8nreZvABhfuyUCxMk8Vat?=
 =?us-ascii?Q?g33R4zzZy8iC1mG52gpdOshAjWcHHgVM3yqTJWOpMB4ZgwGgn7KMXaKE/65J?=
 =?us-ascii?Q?mMKeI3YqmsHvhz3wf2VLfDQV9AZjTeAIPNMw0DuKEQ+pSQRt75RdoqKh62o+?=
 =?us-ascii?Q?dyWRnqw2jIcK+TTPLcrH3gBO0YU0oGHm7spZ0jxcQVYx3VXfXGtSD9Cz1pdY?=
 =?us-ascii?Q?yehMqp22HwST2MibAfDSEMAG/EdKVzwwhLzES17aMsIhitLuNUDjh5px2PEs?=
 =?us-ascii?Q?NC/9QVZ1W/sLUwk4ilTtla3YLhDaq4ZKaVO+moDVXAUkl7H1DKmKtYhccRus?=
 =?us-ascii?Q?lp9Qq4wAmY+vq9doq4FwhNYP6hcB7coNWH5oVPq6Kux8fwvRDr5SqkSgDt7j?=
 =?us-ascii?Q?/cngpiXzj8Ughx47WFIkN5SvtJOD7EOiTQbKykccPSL2iZuKH2ORCbXQatHA?=
 =?us-ascii?Q?cEtIWjU8LhAj77xHoNCvqxf35uo1z5cPmSA0r/Jq+SaRAd8PI9hwkTbz2Td5?=
 =?us-ascii?Q?/gtniGno5RS4NM3GNN16RUVfinTbdWrmhEsYFD0u67lHwkF4fXRiexN3HfyZ?=
 =?us-ascii?Q?4CI+ubi4Md6VIL2uQBr+PoNGO1vOnwRz+48PRwrDYz4HrP1gDFOGV4/7k+nw?=
 =?us-ascii?Q?rB/t3RbZibz2I5zqeSlKiCnkzACNcD6aFw/+gLXZavF8SRnPxTFgu5DYaqBA?=
 =?us-ascii?Q?3TJ3kCi1ppb/VCV5cnI3/Y/t0uTYx8eXZbQgVYpp/nXdE578YXHcQS9jl28F?=
 =?us-ascii?Q?4vErD2ScaWbXigluv/bLDddHuwMtagqG517EeqJgDMBYvlov0+Ntn87nM++z?=
 =?us-ascii?Q?sVmaOVfgxogwNkSpXSwwQEGL4gfQ3YYCTlaEW9Cfh6P7gat52faHOV0gDNYE?=
 =?us-ascii?Q?SOrlcIumSuqgyVkw2RFLdMqlMzn/9nkU6gg9vjndB3ntyHlyw94pCuv+Xm4/?=
 =?us-ascii?Q?4+Rd1WQBjZ0k29ZC2nJ85OVtdkiIPHEsZyjk+iTzSnxOFB77f+RQlHRVPRI1?=
 =?us-ascii?Q?EmVlPhu4qV3SXa9XLEue3+8dAqKlejci6qU3cs3JYkDsiklgiHuhMtgIwTC5?=
 =?us-ascii?Q?fA77hbcPgCd7PQuxcJJNEhPPu8eNFdvgbYH5NmOyYKoEJmJy/wAgl9QUqvv0?=
 =?us-ascii?Q?sci/803Yp/L/u5pxLuis6ctHavVt7cX6fSPQ6smxIo965LcllGunrNb5xYHt?=
 =?us-ascii?Q?KYaJW3uTcQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gzxF08ZBNvIVwrFaem2Ru+fRWMhsL2kSuRnbQb5ymqu32Dy6+pPKibcwafUu7Ups+kOX62AJIhGbqc4XCiIUYQEaf7UAX0riU4VT3jXWyUwh2wLXAI/YalpoMcFkuSEjl86+8zNBjN2VTtWFjasdKr54SOc28/eivtLDem5IE0p8dSJ/bv/vZsDNBXy8xTSTOasnsJL69924cbhshrgghlW4NV26LuEOjVM5depUOasdjbTU2CAdhckW27Ghofh5gvcJfyeADy7BPGWnMYMoJk+heztsbOMmoEI7zPGoJeHHIhUzPG0Vd5+3XkaAHC8McY7TYmZ8qhnmo5oe8Pc7XA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b65d479-f5ca-4277-baba-08df5cd1575b
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 06:37:09.3400 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NhY+9gNCNrnjcNiwj8lfmTEw6oFS1TKBcB9u516tvg+3hDz+XFCHDpiVlRo0tYd9mFAoZ8TGGtpCgtpg0jtTNs5u/a/A6zFSWGz7L6xmFyY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6373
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
> Subject: [PATCH v2 9/9] drm/xe/vf: Report page retirement status to the P=
F
>=20
> At init, the VF reserves the bad pages received from the PF, but the PF n=
ever
> learns which of them could not be reserved.
>=20
> Add a helper to send VF2PF_PAGE_OFFLINE_DONE and use it after the query
> to report each page that failed to be retired. Pages that were reserved a=
re not
> reported, as the PF treats them as retired unless told otherwise.
>=20
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 43 +++++++++++++++++-
> -
>  1 file changed, 40 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> index cf8817e8ca2d..975ae7f246c4 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -49,6 +49,39 @@ static int vf_reserve_bad_page(struct xe_tile *tile, u=
32
> pfn)
>  	return err;
>  }
>=20
> +/* Return: 0 on success or a negative error code on failure. */ static
> +int vf_send_page_offline_done(struct xe_gt *gt, u32 pfn, u32 status) {
> +	u32 msg[VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN];
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	/* this is part of the 1.1 PF/VF ABI */
> +	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 1))
> +		return -ENOPKG;
> +
> +	msg[0] =3D FIELD_PREP(GUC_HXG_MSG_0_ORIGIN,
> GUC_HXG_ORIGIN_HOST) |
> +		 FIELD_PREP(GUC_HXG_MSG_0_TYPE,
> GUC_HXG_TYPE_EVENT) |
> +		 FIELD_PREP(GUC_HXG_EVENT_MSG_0_ACTION,
> +
> GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE) |
> +
> FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS, status);
> +	msg[1] =3D
> FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN, pfn);
> +
> +	return xe_guc_relay_send_to_pf(&gt->uc.guc.relay, msg,
> +ARRAY_SIZE(msg), NULL, 0); }
> +
> +static void vf_report_page_offline_done(struct xe_gt *gt, u32 pfn, u32
> +status) {
> +	int err;
> +
> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
> +
> +	err =3D vf_send_page_offline_done(gt, pfn, status);
> +	if (unlikely(err))
> +		xe_gt_sriov_notice(gt, "Failed to report page %#x status %u
> (%pe)\n",
> +				   pfn, status, ERR_PTR(err));
> +}
> +

For user layer, reporting stats of VF retired pages then will be handled by=
 PF as clubbed with PF bad pages reporting!

Tejas
>  /* Return: 0 on success or a negative error code on failure. */  static =
int
> vf_query_and_reserve_bad_pages(struct xe_gt *gt)  { @@ -60,7 +93,7 @@
> static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>  	u32 *pfns =3D response +
> VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>  	u32 count, remaining, num, i;
>  	u32 start =3D 0;
> -	int ret;
> +	int ret, err;
>=20
>  	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>  	xe_gt_assert(gt, limit);
> @@ -99,8 +132,12 @@ static int vf_query_and_reserve_bad_pages(struct
> xe_gt *gt)
>  	if (unlikely((u64)start + num + remaining > max_pages))
>  		return -EPROTO;
>=20
> -	for (i =3D 0; i < num; i++)
> -		vf_reserve_bad_page(tile, pfns[i]);
> +	for (i =3D 0; i < num; i++) {
> +		err =3D vf_reserve_bad_page(tile, pfns[i]);
> +		if (err)
> +			vf_report_page_offline_done(gt, pfns[i],
> +
> GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED);
> +	}
>=20
>  	if (remaining) {
>  		/* PF must make progress, otherwise we would loop forever
> */
> --
> 2.43.0

