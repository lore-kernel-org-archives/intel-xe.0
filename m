Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D19A606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 06:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MUlKQs3p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8E9010E1E9;
	Thu,  3 Dec 2026 06:04:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82D6510E31C;
 Thu,  3 Dec 2026 06:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796277858; x=1827813858;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=A0whe+7+El/qGORePfKHTr/zlHywho8ZdfIYukbQ5VI=;
 b=MUlKQs3pglWfwGm9Fc5OxamDQJ5oNEBgJaQsWIf5HzlIOHFGhO2OJo9E
 kWZE7JBULmyNU5/511XUINxKHTl0kvEVN5ByKxPV6Y9I6iUUbzU1gm6AB
 iV4PQ5MCjyA/Ex5zdphbiz0WNhbu+a7AbgNVYDbl34VscpEsgivFCWjhH
 9tBWsdiDdtqClXKw78dBlkgUqyfGgB/XTBmshEBiwTPWqL/Jmk09rHDMO
 nPB6WZCH0THKi5pkHWW/9YLUtunSSvhpjqj11ru++utJgPkm2GwxycECF
 RfKaW4BfPdKYbJKppVuzUzR/iC33X/OUNX7LXrZ/KmRn0odzc3fuLNueZ Q==;
X-CSE-ConnectionGUID: JsfTGB0ZRfy6jmco+Dah9g==
X-CSE-MsgGUID: 4J1D6MLcQh6NNWvb54zggw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5127168"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5127168"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:04:04 -0800
X-CSE-ConnectionGUID: EB/kE9QARh6FJsY4h/WpkQ==
X-CSE-MsgGUID: wIt3JYAlS8aXu0BibKW2yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13705852"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:04:04 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:04:03 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:04:03 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:04:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eta6kJYu5iuhKKmpJtUQkH1rCFaBj+EJTwNBQoCQ9LncDbBEBH4a8+DmJHes6Srg6OiqVlj7qNL7wYtVKHu7Rk3uvZqH+LOhEgKVigBWhoMl4H5ivf/SYtADKcpePQdtfmopOdgPSbIlIkRFoWAkQYGwcX87DpKew8kwBgQWspbOcegsmLQDSba1IMc5oh/xTLicOkoruN/AyNqPHN6iwyuEI4BFAPXS/lCrqM2uK3MchB/7R8UlLzuOsDhWC43c7xvTslcmimoobektEyfyMefmbUb83V2Ddl6N32PmnYb3DR3P4aNP6B55B3qY2xb86LaoJIO+eGXzWuwmIg5nhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A0whe+7+El/qGORePfKHTr/zlHywho8ZdfIYukbQ5VI=;
 b=Pb8oP7+fX0GQV2CGs7wMH4vcADckbSh66K3BFAoapu39+entm7bX5dUwyBqkvYo8xDaDerp84FOhj3ed/i4yizKOF4C1tsIeLsIPDC3j/eRAaiW67HVvCwwfaCiLt3sFl/8MThYGH9djlj/WYOUvy7e2YG2A08kUmbhgP21l5JpqJUghxX9fR5QcKU37t0HIeVvlEZhnsD9a3TB1NRz3YCQfc0+hulRa4ewZpsGyI10nkJ+RDd0DAE0wcZm2PxwLR7akLK2yFr35OHzyaxxygP6ct+TFy+pEEtc6ykLsfRlcbUERbjqcHhZpQEXqlEi67tUkiJ06TzUIdp0n+MJSfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PR11MB131308.namprd11.prod.outlook.com (2603:10b6:8:502::7)
 by DS4PR11MB455855.namprd11.prod.outlook.com (2603:10b6:8:507::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 06:03:54 +0000
Received: from DS4PR11MB131308.namprd11.prod.outlook.com
 ([fe80::40c0:7a50:a98c:8920]) by DS4PR11MB131308.namprd11.prod.outlook.com
 ([fe80::40c0:7a50:a98c:8920%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:03:54 +0000
From: "Tangudu, Tilak Tirumalesh" <tilak.tirumalesh.tangudu@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Sousa, 
 Gustavo" <gustavo.sousa@intel.com>, "Atwood, Matthew S"
 <matthew.s.atwood@intel.com>
Subject: RE: [PATCH i-g-t v2 3/3] tests/intel/xe_pat: Use MI_SEMAPHORE_WAIT_64
 when needed
Thread-Topic: [PATCH i-g-t v2 3/3] tests/intel/xe_pat: Use
 MI_SEMAPHORE_WAIT_64 when needed
Thread-Index: AQHdgtYkbGJNqq3ViUWmFXwb/Eww3rdK0m1w
Date: Thu, 3 Dec 2026 06:03:54 +0000
Message-ID: <DS4PR11MB131308E0F504B136D2F884E3BEC84B2@DS4PR11MB131308.namprd11.prod.outlook.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
 <20261203032636.1383656-5-rodrigo.vivi@intel.com>
 <20261203032636.1383656-8-rodrigo.vivi@intel.com>
In-Reply-To: <20261203032636.1383656-8-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR11MB131308:EE_|DS4PR11MB455855:EE_
x-ms-office365-filtering-correlation-id: 0b36c6e2-2ddd-4f36-639a-08df51033613
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: OchLyXy58mwRZWaUhHUzDm6bGeuXAfjzT/K+Ou16CqzL8XkUeqBF2sTBH2vWbr21BUPq4JQZvAP1OwciOjP1GdAdorGD5ePuKVxQArfnnu9xFLTNDeeJyKwFL9ZIvARkCLgul5D6hVt1g7idDsmqAGyx5c5+97XpATHT6wFIZIyzHW2bfqpVmyY7nJs+dYEJ+nKgbykQzqEP7yNO1M7btbL4ExNavqJ0mvmuvey9adpJNeLsqzplxORFnGef4ubvl20KSWfM4k0Yc7DOltN5MeIj5BW3Nj4c3HB/UWoLcS/CTgr4RJxAr4trFVxC7pJwdYPU8qf0qamfrxx7VwfvGWVSMPVftoe+oWTwcryxZ25BuAWzcE/Zj8LLmmUovOk5NVEObPjJYcYA+Ks2AK3R1HNne5b71xpnI2eXRkWJ7oiEVuEkYpUvBn+hJ7HjZcAl2ytP2tPzshl1Pby0ohBbPPmDIBxTZDZ3W5lpYmpTN7TUCS00jCa6Rn1Pxf2uXyrtJIKwADOprvOL5ZAp6UcFLdaPBAO0DMS7IO1/iq1vl1Nkg90l48EeH5tyYJK5MItSWDSdZXDG1mXjckfy2oLikX1s1SY54+WZU7StcewfrOlGCYQoJzxoZM4HGcfR7wUZUVVfF3GaL1512PJo4qSgBNB7EaNpwSCr0EiUCUs8I53h4p9K5mhdylKoSGzSG2sOx/kX/ogYGPJaFlb6Hcs6uukWq1y7xmp8W+BPlWY/eu4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB131308.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?6N9vB38WY72ErgpAQUlxXwhQDpyyJ2u3FgB/HxggxPeUfbWrHcdUEJAi7cnR?=
 =?us-ascii?Q?UfD+fk+BZ+2x5TKHCy8zjVraguNLs1FlhJpESpg4a9OnXAJM5lKpyWNp9Vgh?=
 =?us-ascii?Q?Qn8i9GYW4ziH5VLYSQI1OofDzGlI+/OsygobSqpGPTjw2DFswgH5N0sUSFmo?=
 =?us-ascii?Q?yux5yJcLEd/Kh2kDzbGeCI/Ic8VyUYuDpo/KhM72FCjMm7L4XXSfiKbicZTD?=
 =?us-ascii?Q?/wJEpwGI3IL7slzec3c7+fHUgtqkQYL3KX0aIxB3BOdG7qNvOi8QVNIFxTLp?=
 =?us-ascii?Q?kMYil4QAUcpAD7gqzVVt1sGFApZ6p2hNjhAtU/JxHmU0Bou0IDm71FCzz0Ey?=
 =?us-ascii?Q?p3D8FYPnbi3kLLOfhwpzmK5mNvOkWWM4iPdUZdhE3rMrRSIhO6grglH1UYhU?=
 =?us-ascii?Q?YBnPvR4wXXOWwnXpRyR14TNjSNDKDk0XeJ5L0zamCpaI17xkvUwG9s3mcIWD?=
 =?us-ascii?Q?zeMVVyTF1dMEAP1T/areS10UJWOXZ26gEDcmNLHERe64PPKIZQjFCn8Y85KD?=
 =?us-ascii?Q?XK6AZkUQryjy2VdrNlUzgs+lCKIfiSSTrVq7/cqPL05ui/GjWxWUEHF5QVk1?=
 =?us-ascii?Q?VhiKS35Ic8lGubhot8Qce5qwaahnmX1STVTGJaP0i7/MympGA1z/sV3lTQwK?=
 =?us-ascii?Q?1L8JS30uj+Y6VlIZKKR5rtkbXxkvwcdQXL4HWXbT3cd7igQmcqfKUO7LjXnL?=
 =?us-ascii?Q?rSQUvp8xuAoUudH5f8rBOsplOHYDDTkhNd/EONBPFSjgUoZRRTITuh6+f9Mp?=
 =?us-ascii?Q?iuHEBRsKD2DpFwpUKMav4qv2/yszUvOPxDuVxyYAYcPSFPd2QSBzUtC2kMY6?=
 =?us-ascii?Q?L/yVcbOSsZRVj3Bg5QejgS4j3KZ+PVtWswS+/VtWyzFXRlbEuhpAkzuVZG6P?=
 =?us-ascii?Q?HXEv0+7ToTlZ9GvgFSCn1/aUnd/G7EEz3veZajjvyNqhWL/kxlTQRWwf5Vbq?=
 =?us-ascii?Q?TUHIGA+YK75hyxYnej7QTtx37C8xQshY34JVLw9qYNEivrqs/xtS277zgWOm?=
 =?us-ascii?Q?IE/fqJJ4d5BFAhGnNuh+aDdOAMheJdmtOAUK1l7GGGn+sBgKZ6c7dmQwtwNl?=
 =?us-ascii?Q?nqDb6hf6A/5lzJ5e39Xw0cKwx2JHqG2ztLG/V8SAFYSMm4PWfgciW8xBy3fq?=
 =?us-ascii?Q?l855lovoxAtGiANqL4QpsjRrw3is4P9w6/CY8TH8pQEaRqwtaKBiBnYrzqaK?=
 =?us-ascii?Q?IfGqUR3b2qeGaN9lu96CC96j8tl8SQei0YyaGoWl/PGgFMj5i9+fOUpiIwCM?=
 =?us-ascii?Q?6wlapmztkAoP8r8r+XBqoasvGlukQMyB6BQr/F79pSiZN+ObrGdx5lJKpfAz?=
 =?us-ascii?Q?OWiVGQu77hKmvFCXxlvmRWBSL02JRlvRTDwBxv6ZLSwydMb2s/7nYh1Oqj2f?=
 =?us-ascii?Q?Yoa64fa1uSor/wndz5gW+OB/Y+biqiePh0811YmPHHVx/z3zxmpDwan89ITP?=
 =?us-ascii?Q?Z7/4GYdTGhsVXBjHfv2qURynr6YkebtkopjRY3jY6eNFPyuCObs7UEZjF5I9?=
 =?us-ascii?Q?NcDduS3s+Y4cz5VGSRaB+xM71paAc7YXDZgNlfDnLiEe1Zyyw+FIxUg2bGII?=
 =?us-ascii?Q?sLYPmR0xymoXdKHIm+cXPsrxH9rNqyTQmWNhJRYPO9nzzhhA6uE5H+60VNjS?=
 =?us-ascii?Q?Sl3jDWTjVTEgqv3unddc3OeDCRYo7E6G8ecNgJXS42gIKIMfpVsasx8meMjX?=
 =?us-ascii?Q?gYiArOCt8PtYQh/kHIIgfk4VSumNULDGExwqxoKkblYnNVJQw3jfI60uVhRY?=
 =?us-ascii?Q?nK3z7bdAdgSZrL+uEo5fYDoJjDB4Sek=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: bkJ+1ZPOIcGuDOTRdgJR/exLdm2KX6ikYqglSnYtQFNDpJ2y77O//J+52TKS1FPd2AH133CnYRRPrAmucW8wdtV9vV3tP+2lejhiVHs0uk8Z/4G8FXdSeYIQsXOyr3bz0fChoBK2s7Bz3GtkmKfkDB6jLXjSrr26ag0LNXPl1SOKjo3VNQSNk/6SzC0ueqj74f43xxwdevQ00gg13USFE1ElNa7NUMIzxyUyuNyluoFGJzdqrq9SJ4nkK+4FBs4AzMsZSWN6A7Wahgv5ZYxGtX/Vwh7sW4BsrMZPpKM1B8ZQFsRDQeUNfwBZdZ6zlOycFfXUdf+PcmPoLvSIM33aUw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB131308.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b36c6e2-2ddd-4f36-639a-08df51033613
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:03:54.3241 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dYtTuiLl9c8W2xRFHPCI6//Lu3dAmEE+X0TVO0M3sVC92eHzWj9tMEVK5fwcX/3J4dFojDW1xPJCz1TlJTb4HtoxOxn6TTmwYWBqaBLwPDdAG43YxrDMZK+jGAXDyhw9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB455855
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
> From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
> Sent: 03 December 2026 08:57
> To: igt-dev@lists.freedesktop.org
> Cc: intel-xe@lists.freedesktop.org; Tangudu, Tilak Tirumalesh
> <tilak.tirumalesh.tangudu@intel.com>; Sousa, Gustavo
> <gustavo.sousa@intel.com>; Atwood, Matthew S
> <matthew.s.atwood@intel.com>; Vivi, Rodrigo <rodrigo.vivi@intel.com>
> Subject: [PATCH i-g-t v2 3/3] tests/intel/xe_pat: Use
> MI_SEMAPHORE_WAIT_64 when needed
>=20
> Use xe_emit_semaphore_wait() for the wait on the CPU counter, so it is
> MI_SEMAPHORE_WAIT_64 on the platforms that need it.
>=20
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>  tests/intel/xe_pat.c | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)
>=20
> diff --git a/tests/intel/xe_pat.c b/tests/intel/xe_pat.c index
> 6c3432f90..d81f3b3f5 100644
> --- a/tests/intel/xe_pat.c
> +++ b/tests/intel/xe_pat.c
> @@ -1796,12 +1796,8 @@ static void __false_sharing(int fd, const struct
> fs_pat_entry *fs_entry)
>  	batch[i++] =3D READY_VAL;
>=20
>  	/* Unblock after cpu started to spin */
> -	batch[i++] =3D MI_SEMAPHORE_WAIT_CMD | MI_SEMAPHORE_POLL |
> -		     MI_SEMAPHORE_SAD_NEQ_SDD | 3;
> -	batch[i++] =3D 0;
> -	batch[i++] =3D addr + CPUDW_INC;
> -	batch[i++] =3D addr >> 32;
> -	batch[i++] =3D 0;
> +	i +=3D xe_emit_semaphore_wait(&batch[i], xe_has_sem64(fd),
> MI_SEMAPHORE_SAD_NEQ_SDD,
> +				    true, 0, addr + CPUDW_INC);

LGTM
Reviewed-by: Tangudu, Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
>=20
>  	loop_addr =3D i;
>  	batch[i++] =3D MI_STORE_DWORD_IMM_GEN4;
> --
> 2.56.0

