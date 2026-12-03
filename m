Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87540606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D22GqmaJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AF5D112C96;
	Thu,  3 Dec 2026 21:32:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFA0C112C9B
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 21:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796333570; x=1827869570;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=nYPi/Rpfbgkf8aXjzReQBskyNk2tCrVuwgoftPGEVSU=;
 b=D22GqmaJqB5sGU6Rvbs0AmjRFZk+uSRY9k3faRsGwdUy4T1sQ+ngYBpL
 QZFkSFPzf3SMFdnGHIP7YYeG+0V0iZtHDfS72lGTjJ7enzeT+jo0PBc57
 GZVK7SXnALQr9fsrtcXd6mjeyZmQ47JwVwKQNmCJ9cH8G//Hjlgc/+Daw
 pIHdFPXhijKgvlkPtOVeszm6B3lc2/JE+CE9h71AUrr2zh+jPvt3fXymm
 BmpHgnab3ZP+dvXoBf8Gq4wNYqkvw0MunkipMDwNVPf97cnWm8xrFaOzf
 oGetDrOZ5Crysq63cFSg4SY6ElGDTL7SB9nPfEuE7Ze7mTqC7N4MFaK8M A==;
X-CSE-ConnectionGUID: 2IFzXRS+RNSRkNkcIKmUvQ==
X-CSE-MsgGUID: kqPE+icOQWuO31p43D/Ing==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5355377"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5355377"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:32:50 -0800
X-CSE-ConnectionGUID: aDeWlB/MRoKPVe7aideY2A==
X-CSE-MsgGUID: 8qo7gI7bTg2h7/CKQBaFuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14419413"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:32:50 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:32:48 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:32:48 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.37)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:32:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bw6ajNWP0vWhMg4Tud/r51tjsBxvAHQNvKt4tb30QEaKh6jB+jRnmZB9EPMv8hONc3hYps0OtqB1nzmn36wg09jWIedXpR+wCdC9Ze7gZuQB3pi6EWBLdPwBXJWu8Qbunx6Y7ICod6po63Zq0zplxXsbbKyanztptHZZOlxpTKXWjDm7fbihUUS00dV5FVKjWJbqk1q68RN8hhUJ7rn3zdtaohdUeg+I8NwyKVMZfTVisjqJ0M1N2U8hERgZtz5NYx8hoJ1oTS9XuZnVPPQQeJrma/V8fctf8sogV5pcAxjBf+JdhsghnBorF1ndrPQ6v7EwRc+rDQs3hz1Ru7PT3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nYPi/Rpfbgkf8aXjzReQBskyNk2tCrVuwgoftPGEVSU=;
 b=V6e4vOJosrQ7FwlYJ85Ux4XIxr62rUlqnLGgxZqf+tvDCO/IPvgDge+NpTqgYoFRkX3bFESD77WOIJyyT+WT7UnWM8fOfPFdsLQ7fQZHYYK1zq8usf1EygBElKSVwx3Od3RHXBdpAC/cvAmXteTW74XRHlDdECmgeL5FFAWTvXaRZGj5mt5y5DlOxsLVifenGbnyvCOvZv8/Lg8B2NcpUsL8qKsJfpiLl6O6n/01Ou4BPD0I/UCscev2L14EcGZEFoUIpB8m/MJyjxPRwEKgBg5q99tqUvkhCoHr5fs/H7IRrFZFwrgXiHKEEIgK1FxsC1LrowyLqztjwu/lR+4yIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by PH0PR11MB4982.namprd11.prod.outlook.com
 (2603:10b6:510:37::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:32:46 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:32:46 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Gupta, Anshuman" <anshuman.gupta@intel.com>, "Poosa, Karthik"
 <karthik.poosa@intel.com>
Subject: RE: [PATCH 01/15] drm/xe/vsec: Move the PMT record IDs to xe_vsec.h
Thread-Topic: [PATCH 01/15] drm/xe/vsec: Move the PMT record IDs to xe_vsec.h
Thread-Index: AQHdg2JRQhOZbZQSl02+4M1Ro5UbZbdL00bQ
Date: Thu, 3 Dec 2026 21:32:46 +0000
Message-ID: <CH3PR11MB046149E826F6124582F4827B93C14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-18-rodrigo.vivi@intel.com>
In-Reply-To: <20261203201003.2301159-18-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|PH0PR11MB4982:EE_
x-ms-office365-filtering-correlation-id: cceaeb26-43fb-4ce8-c72d-08df5184f8e8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261021123027099003|10067099003|261102123227099003|261021121427099003|261021135927099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: +Rm6K0h8I+iCDYul3rUAAfxl8lvKUS/tm+SMWNIEHv9eCC8WJF2bQhQC0FEleMJ+A6VjxmSwNEnhaJpKYv/G8kOFFtz6To/f2mz30LflNo54hZzTiUpMeCyghO+lAztdZNmVi4u2W6/7Sa7uIEQ8LmJwX3b7v0L7vplVTn84WOzbvMX3VBdZOOv24HmHrM892RpAYmRbvitsE5cf38L96nLQJmK1ChjsjRmcfraeqJGadzgH712zh6RdSGCVPS6ubE8P62HsI0CB7kQR1kUyXCbOrmp4dxlXqwT0UwqUpQQXR6JY+Qkk2QREENLzs2em/HsdTUMMvUhzVWk4Xf0Ylxt/l7ynSYPxxXViEnXan3o/xLf3HBURrEUf5TMvEgJ6a5XAdwSP8EJbg9EuIts4kh9M55kp3qblvPmGfWhew2FNIKfZyAZfKEo4JXCK+AelPD+IHzwiQUAUP+WgmDhMdIseUQBzEkh20OjZhQLuAUZOI/yIXRDy6a3O98kXd9KVy1orcmcmt9YT0xSaC+EtIaPQzNV8MLMQpSARKAejB60oTbGRscoFUOyzH44Ebx5V4UsdZAmZyetJ79U056gEvm/oC6d7xkSTixkWwbEcf0CI/hZ4MbBplS1DASi2vZceIw7g4W2VyZKq65nnTxNqA1MbH5P8fjqMjBwdYDD0XIeDqv/kjfVHiwUoki4CmthHda8iUEz101CMcEHI99ZrrfpRNrN4etai+fHW0mwd/8c=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261021123027099003)(10067099003)(261102123227099003)(261021121427099003)(261021135927099003)(261026121527099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?/T/3Xq/WxjtNl+ReyZeltYKvSfDNOcq05vf3EsrNA0Ym7B+9Yc5eE6Ky5qKg?=
 =?us-ascii?Q?/6l6XxfpMWYw0nTXxjSgE9Vrp0GBeg7Mo69VtmZnqMcg88tmFeKI0Bw4f7wI?=
 =?us-ascii?Q?13FZXJeBMUTxzlfmdTBmDteJhgZjPJRioHtKN2kEikOCVyFzc4jG7aoBCGCi?=
 =?us-ascii?Q?d9CO+k7ws0tc/mxuI2UJ3eIqORgsI8xcKH659rVuigy80Tj4y4eVbLbjRC+j?=
 =?us-ascii?Q?hMHdt8M2x1co1uWU+qjvlXbLEJh5JZykHmvPXl85WGrheHHJSjJgQmAjtxpl?=
 =?us-ascii?Q?lh0tz+jtbgie68K83KfClrBl5jGWqDdWgRnZyTci+kkeF13302CoAk28VzDW?=
 =?us-ascii?Q?Fr3HMM1IQq4HVfIIE3QFWoaXzfP2lp0kWQ0oSYlo0J1WUFY0lI+dWBuawQEm?=
 =?us-ascii?Q?UBCaHXrML9hlZ+bcE2haELI6l2MykgbIw1t0HSu0oAMqMR2mdOzO2wdOuT6w?=
 =?us-ascii?Q?n507AZeXmThO8Xj0B07Ktr9KvedRBZs9fk4tPUxJ5Cun9LbI29PWU8WW2Fje?=
 =?us-ascii?Q?4lPD4BwbxOFGce+PR28GNvQ8bJDVO730FxSWL0+95jv0SQOjXPR4j4+e0fVw?=
 =?us-ascii?Q?qALW9/dxcFSeZ43F+/Luf8Wcqism9RzCnaUk4IDyErEpSJ2GY41kQ7qpetNX?=
 =?us-ascii?Q?RuU26vJEbGXEYA1qdwPDorVGbnswpBqIGtdrTcizv5CiJye6MN83w1+Jgkz8?=
 =?us-ascii?Q?/9P/5Y5tOn4mJ48f2GcPbo96ISbcnuTMuoDzcIUxfbBOitQIMnYfcbP2adD9?=
 =?us-ascii?Q?D0ULUuwyOwxRdk5nJjAu0zEnspovdK5k6rRH9SPbh/YHRvnH6z7dWjHysck8?=
 =?us-ascii?Q?StG2az+uWvtmAu+8WFRQkPFNjx1RgQvaPBGa5h6aQAEjoTBXnVd3VqtFrpMc?=
 =?us-ascii?Q?Rch4STkARHAmEJ3Kmi8QOiptvd5DgoYuxpNxaL8k6lVAgLTb7IEsebFqPG73?=
 =?us-ascii?Q?hhrVfHaxOC0LUcL3xTlMNzYYVnHkBFePbaWmrIW7Wv72AP53qB/zr+F1rHfF?=
 =?us-ascii?Q?LNsdO91e35wFf0+RnFZaVjjMl/PxqrU5KlYpJuPCWc4oEwW+cCchXdjLVGiv?=
 =?us-ascii?Q?Vk6kbS8Dn46yKWnzb37VkRHkDJC8omRaRzDki4hSsvC0tGab/TkNGqWh67ye?=
 =?us-ascii?Q?t/NAFnJhXs019y4CtnI8p62/kfLedXCldsfQtl0HRYgt7fw7sF7lFlTdRVXF?=
 =?us-ascii?Q?Jf7NdaSTdWUw6qp59PjBm4z0fGZlSYKZRzoNZnMfKD0ykTh1pQdBD6zJwIX7?=
 =?us-ascii?Q?7gHAId0qN6jJ9fZJiA3ASS92/jUq+6hVDsQi2n/p2BGTOun8TwE79adIUJL9?=
 =?us-ascii?Q?Y7E53Tt5lzVipC1OO4aIakDEoeTOdhsTpHCINQCPzkoov26/u7jMZ9IjrWwY?=
 =?us-ascii?Q?knGafwTwBEPeoqTbuHDjkmfaCBPOOYjI52btc5noRM79mmpAmgAOnO3uhkMn?=
 =?us-ascii?Q?2OsV6SAs/xKMlFg4c0ZhDta9f4E3dw1GbQZ+vP8rbGH08OLwBgftuKWSOtmM?=
 =?us-ascii?Q?2JB3XhHXy6QTjqZLJ/0FANxGCncTRSqBiYP1//qDM4+VVK4IJ5BRC++T56LT?=
 =?us-ascii?Q?fQ49HUqsh+xWfOF+NkJBmpEJYUhTc2tPjPcVz339SVAODUW0zzHL4zcscZ1Y?=
 =?us-ascii?Q?pEVAbCbQT4TsgPvSNx8t/YdqwS+eVQnB8p5KJVKv+1VBn/kQ6i5nP4JvGyxl?=
 =?us-ascii?Q?AO6Ni42YCMDf9wwAniPYQqg7fXVtOcK4+81d72Y7KJvKpWJQb41Ozq83Od25?=
 =?us-ascii?Q?a6cqKLVC/Q=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: lWhzmu37PEcek8bimD8MNillJNjca+Zn4xX4+LQdgt5od1FgbGbua4iBYzLAGEw2KQeoeK2JTzuhbEJm9ozaURu4F9vGJq0l6Ah41fqTu8fa9FiR8FthFb6sQQza4nCGbmjURxC/pSOnXdloM7G97JnDy9UsWddmdjvhc3HKJCM2YGmjYreIL49gdv9YCz3fjAYF3rYdOoenIzLZMHAesAtn6mexyul1a0wdVbGzDcD/4oS+yDZDTdhsx1gXYy6n6R+CQLUETQxXWcHmqemlwiY1oGIjBQ2l66xAcaro2GWeeIqvblWz4a+/AILY5uaJvSwdq8h1xxaL844kvY2Gmw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cceaeb26-43fb-4ce8-c72d-08df5184f8e8
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:32:46.3029 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uNbJZAKLGcR4xCxuXIrOgYMNNuvoUoHNTvqW+tdZqK1UeFLACDWIe5+1IgpJ8a9NCGPEzvJd95p7ywPf0Gcy2tJiDXyWDJ3Os9cs/RqZ34o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4982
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



>-----Original Message-----
>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Sent: Thursday, December 3, 2026 3:10 PM
>To: intel-xe@lists.freedesktop.org
>Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>; Ruhl, Michael J <michael.j.ruhl@intel.com>; Viv=
i,
>Rodrigo <rodrigo.vivi@intel.com>
>Subject: [PATCH 01/15] drm/xe/vsec: Move the PMT record IDs to xe_vsec.h
>
>Callers of the PMT telemetry need to name the PMT record of the region
>they read. Move the record IDs to xe_vsec.h, as enum xe_pmt_record, so
>the callers and xe_vsec use the same names.
>
>No functional change.
>
>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_vsec.c | 25 ++++++++++---------------
> drivers/gpu/drm/xe/xe_vsec.h | 14 ++++++++++++++
> 2 files changed, 24 insertions(+), 15 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index 33a5237cf5b4..f8f10c16b9fd 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -185,12 +185,6 @@ static struct intel_vsec_platform_info xe_vsec_info[]=
 =3D
>{
> #define CRI_OOBMSM_GFSP_TELEMETRY_OFFSET	0x1600
> #define CRI_PUNIT_CRASHLOG_OFFSET		0x0E60
>
>-enum record_id {
>-	PUNIT,
>-	OOBMSM_0,
>-	OOBMSM_1,
>-};
>-
> enum capability {
> 	CRASHLOG,
> 	TELEMETRY,
>@@ -213,12 +207,13 @@ static int bmg_guid_decode(u32 guid, int *index,
>u32 *offset)
> 	*offset =3D 0;
>
> 	if (cap_type =3D=3D CRASHLOG) {
>-		*index =3D record_id =3D=3D PUNIT ? BMG_IDX_CRASHLOG_PUNIT :
>BMG_IDX_CRASHLOG_OOBMSM;
>+		*index =3D record_id =3D=3D XE_PMT_PUNIT ?
>BMG_IDX_CRASHLOG_PUNIT :
>+
>BMG_IDX_CRASHLOG_OOBMSM;
> 		return 0;
> 	}
>
> 	switch (record_id) {
>-	case PUNIT:
>+	case XE_PMT_PUNIT:
> 		*index =3D BMG_IDX_TELEM_PUNIT;
> 		if (cap_type =3D=3D TELEMETRY)
> 			*offset =3D BMG_PUNIT_TELEMETRY_OFFSET;
>@@ -226,13 +221,13 @@ static int bmg_guid_decode(u32 guid, int *index,
>u32 *offset)
> 			*offset =3D BMG_PUNIT_WATCHER_OFFSET;
> 		break;
>
>-	case OOBMSM_0:
>+	case XE_PMT_OOBMSM_0:
> 		*index =3D BMG_IDX_TELEM_OOBMSM;
> 		if (cap_type =3D=3D WATCHER)
> 			*offset =3D BMG_OOBMSM_0_WATCHER_OFFSET;
> 		break;
>
>-	case OOBMSM_1:
>+	case XE_PMT_OOBMSM_1:
> 		*index =3D BMG_IDX_TELEM_OOBMSM;
> 		if (cap_type =3D=3D TELEMETRY)
> 			*offset =3D BMG_OOBMSM_1_TELEMETRY_OFFSET;
>@@ -253,7 +248,7 @@ static int cri_guid_decode(u32 guid, int *index, u32
>*offset)
> 	*offset =3D 0;
>
> 	if (cap_type =3D=3D CRASHLOG) {
>-		if (record_id =3D=3D PUNIT) {
>+		if (record_id =3D=3D XE_PMT_PUNIT) {
> 			*index =3D CRI_IDX_CRASHLOG_PUNIT;
> 			*offset =3D CRI_PUNIT_CRASHLOG_OFFSET;
> 		} else {
>@@ -263,13 +258,13 @@ static int cri_guid_decode(u32 guid, int *index, u32
>*offset)
> 	}
>
> 	switch (record_id) {
>-	case PUNIT:
>+	case XE_PMT_PUNIT:
> 		*index =3D CRI_IDX_TELEM_PUNIT;
> 		if (cap_type =3D=3D WATCHER)
> 			*offset =3D CRI_PUNIT_WATCHER_OFFSET;
> 		break;
>
>-	case OOBMSM_0:
>+	case XE_PMT_OOBMSM_0:
> 		*index =3D CRI_IDX_TELEM_OOBMSM;
> 		switch (instance) {
> 		case 0:
>@@ -553,7 +548,7 @@ static int xe_pmt_read_reg(struct device *dev, u32
>guid, u32 *reg, u32 offset)
> 	if (!drm_dev_enter(&xe->drm, &idx))
> 		return -ENODEV;
>
>-	inst =3D FIELD_GET(GUID_RECORD_ID, guid) =3D=3D PUNIT ?
>+	inst =3D FIELD_GET(GUID_RECORD_ID, guid) =3D=3D XE_PMT_PUNIT ?
> 		CRI_CRASHLOG_PUNIT_DISC_OFFSET :
>CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
> 	disc_addr +=3D inst + offset;
>
>@@ -592,7 +587,7 @@ static int xe_pmt_write_reg(struct device *dev, u32
>guid, u32 reg, u32 offset)
> 	if (!drm_dev_enter(&xe->drm, &idx))
> 		return -ENODEV;
>
>-	inst =3D FIELD_GET(GUID_RECORD_ID, guid) =3D=3D PUNIT ?
>+	inst =3D FIELD_GET(GUID_RECORD_ID, guid) =3D=3D XE_PMT_PUNIT ?
> 		CRI_CRASHLOG_PUNIT_DISC_OFFSET :
>CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
> 	disc_addr +=3D inst + offset;
>
>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>index 88e6f6a9e4dd..3715a597b7dd 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.h
>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>@@ -9,6 +9,20 @@
> struct device;
> struct xe_device;
>
>+/**
>+ * enum xe_pmt_record - PMT record a region belongs to
>+ * @XE_PMT_PUNIT: PUNIT
>+ * @XE_PMT_OOBMSM_0: first OOBMSM
>+ * @XE_PMT_OOBMSM_1: second OOBMSM
>+ *
>+ * The values match the Record-ID field of the PMT GUID.
>+ */
>+enum xe_pmt_record {
>+	XE_PMT_PUNIT,
>+	XE_PMT_OOBMSM_0,
>+	XE_PMT_OOBMSM_1,

Just a note.  The OOBMSM_0 and _1 reflect on the BMG features.

CRI does not have the second usage.  So=20

enum xe_pmt_bmg_record {
	XE_PMT_BMG_PUNIT,
	XE_PMT_BMG_OOBMSM_0,
	XE_PMT_BMG_OOBMSM_1,
};

enum xe_pmt_cri_record {
	XE_PMT_CRI_PUNIT,
	XE_PMT_CRI_OOBMSM,
};

would technically be more accurate.

Not sure if this is worth updating...but I wanted to make sure that OOBMSM_=
1 is not a CRI value.

Other than that,

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>+};
>+
> void xe_vsec_init(struct xe_device *xe);
> void xe_vsec_remove(struct xe_device *xe);
> int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
>--
>2.56.0

