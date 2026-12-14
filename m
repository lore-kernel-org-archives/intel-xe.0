Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C75606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbmS2Npl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F33910ECBA;
	Mon, 14 Dec 2026 22:30:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FCA610ECAC
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797287426; x=1828823426;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=HK/3zq8bkFzdgEp1cXODpn6mAgk7q61gleKl5EZRzDk=;
 b=lbmS2NplviwMx1Row4GG/SyygchiMx1IsV2kSYJVjRxPqUMbzr3iKlWp
 GK32YmfLx4/N6/bAOZuPUBoFb6JS2sM3MI9wvL2a1rl9v+qqjN8YYWDlz
 +wEh2zNvwXwP1+uMJgthtH0bAyqIBW81YrL89rhtanvvjx8/3hLYHmj3Y
 TXvzEFejwwwlSejKzRZY0gE0/FIict/Jokr+BDbq4uKm3j9M+y3gpSqJ9
 y/2wSJQ1Rc+uTp0sJq7v/QVejQM025k+55gQAbt+BGOOZuxILFPhPuFH6
 zLbnhQZ91YCawwAYHQAYKLvccuCsCAoZ/FtnTVYVCWNmHQ0bRVUxI4tdz Q==;
X-CSE-ConnectionGUID: arvFyvWjS2O852HQkFXFAQ==
X-CSE-MsgGUID: iG7lQmw6Sre556j6U1RVKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6347188"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6347188"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:30:26 -0800
X-CSE-ConnectionGUID: HSeaLFc/Tei+J2QYtg1sKg==
X-CSE-MsgGUID: /bqbiIVGSuierqyPg8n6Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18511298"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:30:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:30:25 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:30:25 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.53) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:30:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lGt+uvAZXTkyNFQ44bYF8jqbQQHkJ52eJ5LM02M6Z+IpiWU/Xg4ff71lCbCH0x/ynbAYujghlzjzLdzg9DzFWrfWN9z/oxprVktdchsUcLaZEQzOwpccy2mytHu4AzgK1oZYnZrWIRYA3CBssdISzbWbXd3uXmHv9M51eQUUt0fAf2yoPrdX41gWmQwYwV+ln8LOM0Gur6qpEGkdU629S6ybUsE/Tn+Xvgp/nY5uJ3j+ig5qYqj0u9DCtAICSKDuOdvvs+svO3Go67KFPBqwhfHGKKrCGwcOxqD9eTdgT+ljZGcAxNyvDyyIbDEbPbbnwBsJ616oRUzhwhOCSljXQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HK/3zq8bkFzdgEp1cXODpn6mAgk7q61gleKl5EZRzDk=;
 b=HYcCrOeOhktWOfG39oFz3mmVbdhTQn87HWczxy8c11PpN1CSzifyBlYgI9Rq3iuCXsuALyNlHdkhjDPbeJehgJIuMTctwarIUyi819BNk2iDtbw7ep4KS5Di9rfHhv9NBYEOX/OjhHeLDN/593lMW8lNmneB03Gz4B1ZmcBz3qhINRkc1mYihtzVEudvw+Dq2OFp8e1oP4aT74hJcSjlXKJirYd5CQ613nJFD/MaL0+3RCVoaZeth7PJ0H8wmi8HwTfJmI+e8veYdTSolvCALopjK2MK+IL4QopBk1+71ynJnnX6zzXkfZN+YwXnxSM4LN30+HbzbxkPsiDgslpodQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by DSWPR11MB9738.namprd11.prod.outlook.com
 (2603:10b6:8:353::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 22:30:23 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:30:23 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 11/13] drm/xe/vsec: Remove xe_pmt_read()
Thread-Topic: [PATCH v4 11/13] drm/xe/vsec: Remove xe_pmt_read()
Thread-Index: AQHdjAoNI0tpOvhXY0m2mM/AygxMprddHUXA
Date: Mon, 14 Dec 2026 22:30:23 +0000
Message-ID: <CH3PR11MB046149C10ED839D0D5E1855D25C1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-26-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-26-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|DSWPR11MB9738:EE_
x-ms-office365-filtering-correlation-id: 4bae53f7-a630-48bc-dfa3-08df5a31d80d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|38070700021|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: Vha3V6qx8mexbdZKgMdz9cc1zIjD9zQiMN3E5yP3eRDDHAT6WYGvXqQeOMapbjLk1Ze3yxjq1s+aBZ0HD0DmYSy3s76+E8ylNWQH2/rLCOPEJbz/hbi2ezjK3Y+F+HzrUo+bDn8B3U/1vWWWaSY+S0hKLkOjOcDQ8XPd0sKB+Vb6Ed5ktb3Da3pPw6f07OhM41NiYienVoLNnnt221PP/+90MD8G4zhgYuWoSYRIRHnkeBYp3iCVHMVj4KemjU/xzjc4+oP/9dR3/Nj5d1Ee7z/MARUmexyCaG0gni1mpSRa4jxrfZvfOJm5oLJ2tPwbfrS5DeGq4cUMhq/L8E7pScWqqwE7dIuBAeu+0OHSyRLCduK09I113W0uZ/v6DebqBAxaG2FMbZy9Lc8pXIjHVC9aHw2So4Bpp9to4r+8x49a5ivrtFxsC/RDdjgXeP1j3mMc54s8z6DYTEf8Rd01lk929oulYhujBtLHnF6OLozMJSfbITD19XDZVV9eIV9q99+7sBxYQRshdgwdo7X+CwlhYiCsJzhxcYwWRnLZsvxSCC4utevvR9kfVJv7IgwYLOVUf7a6rM5sCge3j86UnEJrBXphNnd2+Yb5ZadDIWnKBQwMXH//VjSmZoHo/COyNa8WA97iYpe6NxNcgogjIDBkbPbAw2BlYSjvDhixwmueouB72JhAwDe4+PCLFmdYB9zykU9MmGiyBH1LVN/RlQ2+6C/AZJ6WQQRNfg3vz/4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(38070700021)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?RCatOAapqW+z8Hi1YdjYy+xq1Ju58peShEJQj1zSBfn4ljsQ/lMFkyd+Kox4?=
 =?us-ascii?Q?0JIT887Igo/LL8cNOOQD2Ls9LWe0UR+RA7vefDLYEEc/In9FNuJePxprB4Zw?=
 =?us-ascii?Q?pFWxApJmxrh9N3bD1nAnJCrHJKdf9jBJMthkoubIVUfzj2etkY7wAqdJ2rVa?=
 =?us-ascii?Q?AOhjIHfY4oUeoCt9BKRZ08DoTZEbGt6cD8b5MCKyzL8KjvKLib7ieJkViDiH?=
 =?us-ascii?Q?N4jJi0v6dFKrxXHTzAaMb0azudV+NutwoGJaoSm/rQZUIIAx25EDM4Fv/+P7?=
 =?us-ascii?Q?vqgiBZ6YRqLUA1E2R5cjubH+/wo2UyPE9XV4p/W3EqXd3OwgBaNRX6f4wrYs?=
 =?us-ascii?Q?1XN/Z272Onbrwdue6JNSS4gna65TnulsLLuV00GkvX9yzn7rXkwVHMh3ErFd?=
 =?us-ascii?Q?tTBNfdZKi+nbtsewEV7QO2bPyx1enjM4HO4DWXbWFHnVy3EEIecFNVqdTQ10?=
 =?us-ascii?Q?fnTEc4B81Rizgj3blLdt9XqBOPRRtoI4OJIjCpf9UeZHH3NUTUP0c45oWmh/?=
 =?us-ascii?Q?e/3VVFYEAqXJiZJCIpaNUwmts97/cZZcnJWfZ4q/G/4h7oAyoeYXaGqdauCu?=
 =?us-ascii?Q?LaEBH7yfAzQWuEx5kjqdNCRm31ELREqB5bwh1gCx5Ir9ML9GhNTcw/9zk+Xd?=
 =?us-ascii?Q?AzYZepVUXqi9TUnJZIODv49AeRyCLAA8oUfDDI/5PEgqo+u5cvqVMIa+Y4Pc?=
 =?us-ascii?Q?7Dqbo2xiJO3GbPrpuYZyeURulClUdQtHRPDXCPvfpt5oNsNWts/ULlLIPxVY?=
 =?us-ascii?Q?Q6la8NuH/F221DOWzQ/jwsA6Aftwd029Aca4UcmEqFXASfZqM6H0lUmjx+PJ?=
 =?us-ascii?Q?0nQIi5swlGqBqetQAxdxPbCTeKBjyGgJ1M7l60cQ9DdJCopkdKeK6Nyofo5P?=
 =?us-ascii?Q?RYnwW4vWTYLP2A4vPICzAyq+o+z4/ZX04L6ifbN18opwOsrVODaoVt5TKHs0?=
 =?us-ascii?Q?62VQZxSl8aHnrivjSCKWcMY1WynIcQTe+BrZDbuzDNm2uxUoyHoJBY0KeHj4?=
 =?us-ascii?Q?FewT1fTB6qKzXRVU5K343QlKQnx9vIT7pp6arkk0mfpu158NMlWlC13fdtJP?=
 =?us-ascii?Q?cexKZ2BGyTPoyRcalDAi1w0RRjPA0cEcMi1Dp81g96JA9pOjZa9h0bhWKkz9?=
 =?us-ascii?Q?Krzb84ScXoRev/nbSikrjcN6bFvYc6qaLlLUCIYVGT8IPQFcYM0BgeDHrh0j?=
 =?us-ascii?Q?vBk9sUcIKUiM9eoWk9B266sClX/MOQGP5EfSYcOwyvcS2IRJ/HDBBFPhAN5v?=
 =?us-ascii?Q?YO49yRfctWKMNXufjmV46zEoaAUlXvkenCJRzekMdlYWL/bjuqV1qBt3PZPj?=
 =?us-ascii?Q?UFrnTzuQ/TD7Foa99gfPw+XC88HMExjpLZWcS3o1PL6rkDyPeURcXRYSI854?=
 =?us-ascii?Q?Z6EtfY8eXEMacqNneqiDdF2gRxg0JyX0vW2Dr09KC1N5qaeqaN48ZX8kgEen?=
 =?us-ascii?Q?zXxIC9xPKuiYJ+FYjWC21AxIMbSzxxkRB6qa2HhboTpY62Sh2C+Yq6zRZZpC?=
 =?us-ascii?Q?Aev6OksJDBOTLN88mKxn19Z/tlMtW1UeONU05t2+f5tIMiRLdi0DtgIoe50d?=
 =?us-ascii?Q?V4hoqt8c5TC3XBsOcEPRg+ltq4bLE5RfhussLQZ+GmtH/ZVpIgx5giTU6G5/?=
 =?us-ascii?Q?KdPwo41S6wjJ2EHXMYbakHwSxI25QbdcvkC5+iislnC6gP6rZe9pztF1g6eH?=
 =?us-ascii?Q?5Jihr3yXvD1trGvBx88aDUTsltjBqopffOHA/1x90OojIx6L8BE87QbuRXV9?=
 =?us-ascii?Q?YWK/ta3+tg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SPKPCK8OFj+HgWZ/EyEDerPynGqxStSxx1te7rW8i2CXVkQ6ffrxQcTE9SbItsWQKpMgb/jI9mS8UNlzR3HBp8LUpEPr8Jz3mToAzaBra+WupzEIJ9hxgYIUNJ74TBl32K7d0r0Zb6xTAJYW7TR6CLLYH4HzrIfqnCEfpqR6jrkqfxrVdmFWYzifAWuK8H6FhieyrQ77kit/6YW/H02q2pPI/SNWLJ9Ih5/X34Gxlkrkd1r3re47fyA9IRPEuJc4rLNBkp67Da2LTt7dzXW+sSYZhbX3nmBhjNyiUE0NWRsse4Om3dzki4pX5b7r3XGfYPUr6YHPk+a/CJlf6F5G5Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bae53f7-a630-48bc-dfa3-08df5a31d80d
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:30:23.4181 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GSKW999GKV55gFivB5eH+1AEwu2/m8uX8V4mhzy4DE7SQ0i274vLokY/gA63UPB11b/40k6EV00bnX7gfltFZQK9DmCkL9ZYBNn4TI3J+Dc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9738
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
>Subject: [PATCH v4 11/13] drm/xe/vsec: Remove xe_pmt_read()
>
>xe_pmt_read_sample() reads the samples with the GUID it already found, so
>xe_pmt_read() has no user left. Remove it.

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>v3 (Rodrigo+LLM):
> - Remove xe_pmt_read() instead of making it static, since
>   xe_pmt_read_sample() does not use it anymore (Sashiko).
>
>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Cc: Karthik Poosa <karthik.poosa@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_vsec.c | 34 ----------------------------------
> drivers/gpu/drm/xe/xe_vsec.h |  1 -
> 2 files changed, 35 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index 483a5ea60916..20cc26ef7929 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -740,40 +740,6 @@ static int xe_pmt_get_telem_guid(struct xe_device
>*xe, u32 record, u32 *guid)
> 	return ret;
> }
>
>-/**
>- * xe_pmt_read - Read samples from a PMT telemetry region
>- * @xe: valid xe device
>- * @record: PMT record of the region, an enum xe_pmt_bmg_record or
>- *          enum xe_pmt_cri_record value for the platform of @xe
>- * @offset: offset of the first sample in the region
>- * @data: buffer to place the samples in
>- * @count: bytes to read
>- *
>- * Read from the telemetry region of @record, found from the PMT discover=
y
>- * entries of the device. In the aggregator XML of the PMT definition of =
the
>- * region, each SampleGroup is a 64-bit container at its sampleID * 8, wh=
ich
>- * is the @offset to use. The "Groupname" address in its description, and=
 the
>- * sampleID of a sample in the aggregator interface XML, are not the offs=
et.
>- *
>- * Return:
>- * * -ENODATA device is not active, or its firmware is not ready
>- * * -EINVAL unsupported platform, or @record is not one of the platform
>- * * -ENOENT no such region on this device
>- * * count   number of bytes read on success
>- * * or any error from xe_pmt_telem_read()
>- */
>-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, =
u32
>count)
>-{
>-	u32 guid;
>-	int ret;
>-
>-	ret =3D xe_pmt_get_telem_guid(xe, record, &guid);
>-	if (ret)
>-		return ret;
>-
>-	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
>-}
>-
> /*
>  * PMT telemetry samples, as in the aggregator XML of the PMT definition =
of
>  * each GUID: the sampleID of the SampleGroup, and the size, lsb and msb =
of
>the
>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>index a99e62d7c5a1..ed280d22fd50 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.h
>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>@@ -82,7 +82,6 @@ enum xe_pmt_cri_record {
>
> void xe_vsec_init(struct xe_device *xe);
> void xe_vsec_remove(struct xe_device *xe);
>-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, =
u32
>count);
> int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample,
>u64 *val);
>
> #endif
>--
>2.56.0

