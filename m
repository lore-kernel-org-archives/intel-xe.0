Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA158606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 04:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PHjnkyvK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97EA010E0B7;
	Tue,  1 Dec 2026 04:43:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AB4D10E0B7
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 04:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796100209; x=1827636209;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=FybVfMeH6WPPoffPCiBqVTesZOEumczsORRQiedU2Hc=;
 b=PHjnkyvKvtXUNRf0PQlT6pmGERcQJkbPcmc8J6DSK8UDavXiJ+POGusq
 uv+5Yy312xRX83VqqMj21fVm76XbT+ozyTrNB5GDGpc+05pfgmB694VLy
 W0VcAPv8HM4NJqmPPvaVW3TlDkqdhw78YbDBRwu6JRvGRK5mNy4EQjZCb
 SAYmbIRVbiYD6jIsMgtdBwWgBxKI1ExgVevmvG3tOTpeOTZ/DY2wMfURd
 GzC+5VhE+wruHAk5cYEBq4eczdPTLo5dAIs0gMew4W2NghuVuqMlrvXSU
 M6ZZFzNIZ64FEKrxQUmWX0HbvS0wTXINDw4Ay1G3Ii/FF1Dn4vHjPegF3 Q==;
X-CSE-ConnectionGUID: zuR4b2MjTjGIlTqLtRHyUA==
X-CSE-MsgGUID: 2kLp9VSpQM6SN8PLBw4/Ig==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4960963"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4960963"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 20:43:29 -0800
X-CSE-ConnectionGUID: SX9zMDFPTrqTwQbNm0gHug==
X-CSE-MsgGUID: dSJgNFA5TNKQe1i2Q2gEUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13717763"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 20:43:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 20:43:27 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 20:43:27 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.22) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 20:43:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bCPuI/2/sg1LMkTAjW4s6+gzONkrKoBLhSOoU7DnzOT+AayW/4xvYInMqPM73GVFUE4aGOBxLSsrytbpaGQfc0XWbCKWweAV/WjphHJ2cnIECMJY/n4Qnq5SZzuuJOAUMh7Bvm1YTU3GI/YQGcsihbZLBsko1khko87f39OFr5fGqLQW3KfwAgVJlietrnMEpfZVqS46E9WOJlCeP+bz8pixA6faalLi+qyMOCWIrDBsbCxqFg1y9aJ4vVgiSqxrl/iE3zS9ww63ouubdJ9ihQpF0CV0Zvq/W5tSdZGp2wOChP4dHSUWBgbfFwQpKMedJ6im4DcJcPRPClLq6jfuRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FybVfMeH6WPPoffPCiBqVTesZOEumczsORRQiedU2Hc=;
 b=Ckakksho8LeitUxRODyjTCjQ2gYwfAofwN95kfzkJtqVSYlsqc40M8kmKpT1PPy/UcrENC8aSFOL7uTcissHHkT7HrmrMFxmxqd+0VdETTBDVlvpN4XELWpdVj58aitEgLCScBdg7xqANl9IXMT37cgdqM/k4GxRJQDiKlcdC0ZweA1Ao6p2za2USfr6NyDVsSjwD+32UVPFsJBA7bOrWewzaoyMe8JqLqQA0QUQIbAEY4L6l7EzAtfqmOCB81ZAC2kxWiD5tAIvrX7hWSh3ps82pA2GZsTMnwtbRXI6Zv6q+FH3cYBqFnovuBGnpvxK8taj0ZPG6HSrvK/F/ALkKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by EA3PR11MB406321.namprd11.prod.outlook.com
 (2603:10b6:303:309::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 04:43:25 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d%8]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 04:43:25 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Sousa, Gustavo" <gustavo.sousa@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Gote, Nitin R" <nitin.r.gote@intel.com>
Subject: RE: [V3] drm/xe/nvl-p: Add Wa_14028564128
Thread-Topic: [V3] drm/xe/nvl-p: Add Wa_14028564128
Thread-Index: AQHdfnLt9zHiP/Z35Uy97JgNtZGaYLdCAL8AgAWfQMA=
Date: Tue, 1 Dec 2026 04:43:25 +0000
Message-ID: <DM3PPF4C5964328AECD4954561C6B597062814D2@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261127132613.3957154-2-tejas.upadhyay@intel.com>
 <87tsl2iayl.fsf@intel.com>
In-Reply-To: <87tsl2iayl.fsf@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|EA3PR11MB406321:EE_
x-ms-office365-filtering-correlation-id: 7a59ff28-426b-4403-bb3f-08df4f65a2dc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|1800799024|366016|376014|4143699003|6133799003|18002099003|22082099003|260925021311599003|10067099003|260925021911599003|11063799006|56012099006|260925022911599003|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261026140227099003|261022075727099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: myC+XeJzsBGmwjmsJBQ1/DNR0Gm3v6hKTAMSvuKRh82qTfAralP8L+w7FJFR3hkqjsLBr5r94qNFOCJxi9gf/DzDZ0SWMCF3D4vNMVK7iwXWshfO+RbEsVIjrskxXbjWPCFvpDjwU5sG16ChGdTnNe+1NlwS3zBkEwgzc23OnAk47wkCyeu4L4SVlZ22VsrITnKT+4jRrxHfyLKBcUtZ2GcmMHSeaWDSmEF0FEyV/lPxPZfxZVwxvmIRS09Hd4S3INpxq3be7/12XiJ6g+BFImiKjmThWeWF+A/lQPwcCS7ZGRwF1H41prH4R4mjhsPXDNgmi5yrQ9TKwIq5Na2lvwPpYqlXmJ/LsG38A4xcSFIm6jqK4Al9X+fZpF7VJTo0/oiS2+9lEFXSrp4swRhgF3iab8xVwdb7a57e2wuaCg/hkXB+GfaSw7Sc3q00K+FVQHmwrqnTjEcL2gVzUA3p7qJrbpeycbd6ivF9mAkpyhGkCChkbfKTCF4bfyJh05tqppK7rX9oREeVkUVu5G4BWV/TH0mldoVnpkcHowXei1cBdAaKfgEfKXOT0nXByRH3gBIuYsjH5IKWro14h3OlrtzCRybkg+MBLqvkJu13gRcz+X/BA+FYRbhrJIRZguoiUkAIVWVcU0iCjgbMxfqNGByALRKCOfkCLO6LdanHKgBrZhBpQ0SYR83LUty8VMCD9nc5TRxm8gGh/VP7NKHeaVzGKXXYCapLbKrZunp5dnk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(260925021311599003)(10067099003)(260925021911599003)(11063799006)(56012099006)(260925022911599003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?CjjLmLL5WgVpcfKDBQjvR9yDv/KHb4sB0yzK3/c+oJL5YQUAJotW538vq75V?=
 =?us-ascii?Q?bmA4Ayv5tNuIOoOCT2dZRQksca3pnE+tXyGvx/P6GeKNNRPgKJ3PDrCLhjls?=
 =?us-ascii?Q?7Rbajv6k0NT4rJsq0aEfuTnZU3LJLaj3iyQIgU1E6GSZIJswI5n4V9YCFIRd?=
 =?us-ascii?Q?/pMkX74XEsV0hu0o8pwuBoV41ebI4fOHMvuK+btIFnz1kx0mdRsdgNZa9VpQ?=
 =?us-ascii?Q?BL0tRTGBdHLt2kzA5SyJEAxqUN5FK2S8Y9LPPZPu6POfB05qQsULAf0UMIGP?=
 =?us-ascii?Q?cOa8Fu5gOJ3t/kZVM7huvZd4Cv7Kh68IAXRumC82g+zalsn7CNBoyGzB7VfW?=
 =?us-ascii?Q?W5iI4wuTIynDf2C0ICYDiIV/U5GPW4j5U4rhB9cXJKF3OLV+5k9vkWZZxdJz?=
 =?us-ascii?Q?idlBlcOwQSryrvPgJ8Q7cU1Jq1bcw158clKAKKrrA0Z77Tt/hh+bsSJVy9n7?=
 =?us-ascii?Q?9SIJCS+AUW1SCTRZdimx3HdvngvrLfzRIMHS4y8VmefdXgMa/bd4gxtkLppN?=
 =?us-ascii?Q?Arhmcao5MF1WhU3Tdt3dBrhe6vz/ha33CO8j4nm/q/0l2iMTO56Cx4R/hRZ5?=
 =?us-ascii?Q?plkuSNVvamvi/RNUkGP+3aamFv/S7N3vMF5L+3AdMDkuSy304G8M2XnfaTfP?=
 =?us-ascii?Q?GCAmXcRNOe2ke8AyQ8B8Zc8gpaBPbObyTp/bvcm/Xm7HYSAdCffsHepnAqT9?=
 =?us-ascii?Q?Z+8GikvSj+VTaYV3Ksey9ElLGlHQzSJc2vp3lAJSUKJQFfu7F7KedeKU2ebs?=
 =?us-ascii?Q?pTmqEaMdysFvLgctgnuyQ2pVmwg+rPPPlJgL9pFWOxeOIFzMWcwR4YP508HN?=
 =?us-ascii?Q?qtRHRarKlvudaBXiC6TEWfqXpYbGx74AO1ZdlZ+nNKE4sbQgEep7zwsgwPY8?=
 =?us-ascii?Q?KPLSnxRlUaMxSsAHggxEeGODLXnU/IUWuB7gkUVW3thKgpi+dy33W1zbufOv?=
 =?us-ascii?Q?5EFnV6KdOVCnLsS0fyytJ+7gBv2NTN5Cqrxo/ZfZS6CV/S3jv3nU98VkxfSP?=
 =?us-ascii?Q?zApSTFKTjxGCPkQJCvq/RlcSV3hWvVhfWtiJ17bNw81B2OhzXjulDH/pOdlR?=
 =?us-ascii?Q?q6zIMeaiW0u7PDLKdDY2dXxfbLT/JggHIidCPgKMGhhtXGavhMELCt4rfQfH?=
 =?us-ascii?Q?L5ImfG+stAQaJXoooUBmD9nx3JTL3wCHOPc+E0fLCgLTY+DfWu+wQxaV1Bkl?=
 =?us-ascii?Q?p3elWPEaCJk2tzDNLCLZOx5g4z4ig5IVmRneC3mIG90CtuVp0samEU81Qsr7?=
 =?us-ascii?Q?IqH1U8yooUJt1IwB1whlzkEwd+qUMto3iqtO50FdkEGylhlrg3H241InR9Ta?=
 =?us-ascii?Q?6wnFLRAPJX7aJydt118ifVc34RBbBUu/z7gEi+0NfOwbk7NgLp+ZGg7OepnI?=
 =?us-ascii?Q?uFWHHDBDY3vixq5Cl9wNTEvHGxqg9cVI5EmkFkS+k+uQW6SRVv+wCMEgGElm?=
 =?us-ascii?Q?2aVpr+wFTN6pJkfts27lFiUN8nw+p0+mh9rK/LnLbr/4CEaTw640g2tSC3EZ?=
 =?us-ascii?Q?yBEOuazGO6xUAWU8tkMTawMIgQ2z3irs7Vjs0JY5XXMddq5g7+8Myj/vHgeo?=
 =?us-ascii?Q?+eS1EcfEN9PgSQaOFiNEbe5ZjyqeK1CplGXWSjlbxjhsPxRpVSQ36CxLIzbO?=
 =?us-ascii?Q?/54WEbAQs2pj6FGYYSakek1gZpEsyNCSSlVpppILNG0uKeBROlTjExk5o7NW?=
 =?us-ascii?Q?clEUP3XpR44J8paqn5voFvC10P2JMaaNtRSUHfLg2xzIst1dTfUHoifKiHGY?=
 =?us-ascii?Q?rQ46Ql2ovSBuGA4vZTWSkgRb0pkY0dV0GYmUB1fXgbfrac+yCIvOk/ukkdzR?=
x-ms-exchange-antispam-messagedata-1: xv/nM340DjwnCA==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: VUMTqs5Si5hdtqOSvXsQV0ucZkeCLaBbAXAuwhC62oteQi7d3wimpRW0st3uCBEE7F0H8LhiGqFMRAv9s9j+Bxp2oxEoOIyb8NqfxEN24tlwwYJHACYIwWhZ+7oXHXRLBqNoE8QlfkHDXbk+tWzcRL1ouM/5Bj6VcW8L+qSlZx7RaW4w1UFjpu0SnAlw4HEPYF2EnEu+hmMRgJUECIfD5tQJPUNCY1YWliVHkDe+qBN7cRtOohNtdNBVPdsS8qhRczH0m2/fx7QD8O4hcFL2pKATqB+iv9Ki/3Kzn1G2TwxMSUqOawzbxWqUnch1xGJDbf6sHX+301YSYljJWy9W2Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a59ff28-426b-4403-bb3f-08df4f65a2dc
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 04:43:25.2408 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZemzyuVqGczUapov9mwtmQcQ6/0gxMMptwksEyRnEpgn5RZKaDB0lf5/qF049rVP0JySlF4K81WINd7cgNryQI2NxZ3ZWCfepFVLJq+gNZY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR11MB406321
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
> From: Sousa, Gustavo <gustavo.sousa@intel.com>
> Sent: 27 November 2026 20:22
> To: Upadhyay, Tejas <tejas.upadhyay@intel.com>; intel-
> xe@lists.freedesktop.org
> Cc: Gote, Nitin R <nitin.r.gote@intel.com>; Upadhyay, Tejas
> <tejas.upadhyay@intel.com>
> Subject: Re: [V3] drm/xe/nvl-p: Add Wa_14028564128
>=20
> Tejas Upadhyay <tejas.upadhyay@intel.com> writes:
>=20
> > Wa_14028564128 requires all 2-way coherent PAT entries to be
> > programmed
>=20
> I would add ", except for PTA modes, " here.
>=20
> > as non-promotable 1-way coherent entries with L3:UC. It applies to all
> > steppings of graphics version 35.10.
> >
> > On Xe3p LPG this affects PAT indices 2, 7, 23, 27 and 31.
> >
> > V3:
> > - Apply Wa_14028564128 before Wa_14026539277 and document the
> ordering
> > - Drop xe_pat_wa_14028564128_safe_userptr_index()
> >
> > V2:
> > - Add missing pat indexes to no_promote as asked by WA
> >
> > Co-authored-by: Nitin Gote <nitin.r.gote@intel.com>
>=20
> Based on Documentation/process/submitting-patches.rst, I believe the
> standard trailer for co-authorship is "Co-developed-by" and it also requi=
res a
> "Signed-off-by" by the same co-author.
>=20
> > Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
>=20
> With the above fixed,
>=20
> Reviewed-by: Gustavo Sousa <gustavo.sousa@intel.com>
>=20
> I can apply those changes in the commit message when applying this patch
> (after checking CI) if you and Nitin are okay with that.

Yeah I am fine with that. Please proceed.

Tejas
>=20
> --
> Gustavo Sousa
>=20
> > ---
> >  drivers/gpu/drm/xe/xe_pat.c        | 29 ++++++++++++++++++++++++++++-
> >  drivers/gpu/drm/xe/xe_wa_oob.rules |  1 +
> >  2 files changed, 29 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/gpu/drm/xe/xe_pat.c b/drivers/gpu/drm/xe/xe_pat.c
> > index 5938fef22579..29062672bf2d 100644
> > --- a/drivers/gpu/drm/xe/xe_pat.c
> > +++ b/drivers/gpu/drm/xe/xe_pat.c
> > @@ -337,6 +337,11 @@ bool xe_pat_wa_14026539277_reserved(struct
> xe_device *xe, u16 pat_index)
> >  		}
> >  	}
> >
> > +	/* Wa_14028564128 also sets NO_PROMOTE, so MOCS can't
> promote these */
> > +	for_each_gt(gt, xe, id)
> > +		if (XE_GT_WA(gt, 14028564128))
> > +			return false;
> > +
> >  	/*
> >  	 * Disallow 2-way coherency for any L3 cache policy because
> >  	 * XE_L3_POLICY_UC could still be promoted to a cached policy @@
> > -358,6 +363,19 @@ static u32 wa_14026539277_fixup_pat_value(struct
> xe_gt *gt, u32 value)
> >  	return value;
> >  }
> >
> > +static u32 wa_14028564128_fixup_pat_value(struct xe_gt *gt, u32
> > +value) {
> > +	if (XE_GT_WA(gt, 14028564128) &&
> > +	    REG_FIELD_GET(XE2_COH_MODE, value) =3D=3D XE_COH_2WAY) {
> > +		value &=3D ~(XE2_L3_POLICY | XE2_COH_MODE);
> > +		value |=3D XE2_NO_PROMOTE |
> > +			 REG_FIELD_PREP(XE2_L3_POLICY, XE_L3_POLICY_UC)
> |
> > +			 REG_FIELD_PREP(XE2_COH_MODE, XE_COH_1WAY);
> > +	}
> > +
> > +	return value;
> > +}
> > +
> >  static const struct xe_pat_table_entry *gt_pta_entry(struct xe_gt
> > *gt)  {
> >  	struct xe_device *xe =3D gt_to_xe(gt); @@ -418,7 +436,15 @@ static
> > void program_pat_mcr(struct xe_gt *gt, const struct xe_pat_table_entry
> > ta
> >
> >  	for (int i =3D 0; i < n_entries; i++) {
> >  		struct xe_reg_mcr reg_mcr =3D XE_REG_MCR(_PAT_INDEX(i));
> > -		u32 pat =3D wa_14026539277_fixup_pat_value(gt,
> table[i].value);
> > +		u32 pat =3D table[i].value;
> > +
> > +		/*
> > +		 * Both WAs only act on 2-way coherent entries and turn them
> > +		 * 1-way, so whichever runs first disables the other.
> Wa_14028564128
> > +		 * is a superset of Wa_14026539277 and must be applied
> first.
> > +		 */
> > +		pat =3D wa_14028564128_fixup_pat_value(gt, pat);
> > +		pat =3D wa_14026539277_fixup_pat_value(gt, pat);
> >
> >  		xe_gt_mcr_multicast_write(gt, reg_mcr, pat);
> >  	}
> > @@ -809,6 +835,7 @@ int xe_pat_dump_sw_config(struct xe_gt *gt, struct
> drm_printer *p)
> >  	for (u32 i =3D 0; i < xe->pat.n_entries; i++) {
> >  		u32 pat =3D xe->pat.table[i].value;
> >
> > +		pat =3D wa_14028564128_fixup_pat_value(gt, pat);
> >  		pat =3D wa_14026539277_fixup_pat_value(gt, pat);
> >
> >  		if (GRAPHICS_VER(xe) >=3D 20) {
> > diff --git a/drivers/gpu/drm/xe/xe_wa_oob.rules
> > b/drivers/gpu/drm/xe/xe_wa_oob.rules
> > index 03b713f55dfb..908091dd72ab 100644
> > --- a/drivers/gpu/drm/xe/xe_wa_oob.rules
> > +++ b/drivers/gpu/drm/xe/xe_wa_oob.rules
> > @@ -74,6 +74,7 @@
> >  16029897822	MEDIA_VERSION(3500)
> >  		GRAPHICS_VERSION(3510)
> >  14026539277	GRAPHICS_VERSION(3510), GRAPHICS_STEP(A0, B0)
> > +14028564128	GRAPHICS_VERSION(3510)
> >  14027054324	GRAPHICS_VERSION(3511)
> >  14025941587	GRAPHICS_VERSION_RANGE(2001, 3511)
> >  		MEDIA_VERSION_RANGE(1301, 3503)
> > --
> > 2.52.0
