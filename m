Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88C3606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 12:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cSsART2c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9367F10E1DB;
	Mon, 14 Dec 2026 12:52:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEFC510E1DB;
 Mon, 14 Dec 2026 12:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797252727; x=1828788727;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=otLTnYk5NT9xboCSKVVnExjcLpBA9GMIF8j/5jZaHlk=;
 b=cSsART2ccw0QEECYJ9EktYjPK0Z0si+1T06eeraYYZJx8c7LRNPsBBlg
 TGCF6+DgU5ABGi2KsI4Rni8Kb9Dti7JlBWBlQDt0VXN+3hThUMjyHTu/V
 OTjjj1DJSXr85+fOC7Hn/Lpxug6tYnsBoaO8XVRU6DBfpcCR3BuGepdeJ
 iRZ2K34++9P+IGK3aP4QJfycf/JLUd9ixShITovWAoVgkFXYEVo0sBpkx
 THv71Vl+bByYTGwkcZHlP4PSFuDART2ht0npjp/cwvYE7qu1ZcOhBC7rL
 QwhduiD+O/SlPph5c/TqOZRHAosMBrK5dmNDcImQwbcYS3r40VMbPmtfB g==;
X-CSE-ConnectionGUID: PBDmpSB2QeO3HOxMKGR5fQ==
X-CSE-MsgGUID: n4S5os6TRDyjJMtUTm4tkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6288339"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6288339"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:52:06 -0800
X-CSE-ConnectionGUID: zcaU756LRn2wNO2WzfyaQg==
X-CSE-MsgGUID: 1BLT3RosTbWpZMZWIxt3xQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16389741"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:52:07 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 04:52:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 04:52:05 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.24) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 04:52:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XTvJFfUcn86FFiww0k69ZFmeGQ1vKV1rSEjLLHsWypKBZpPIdNMVvZVkAwydloyW7hGJOZNcfx+h186P4DNLkW9PG4zv4AD8dOxDcPFmf8TZY9YuS9m5V/2lMvFTRLe9yrCBCm5uDVhwvqtXSzcor7mnOOfRqnmncwTEb+Ogh4WzQsl/z89wYo9ebv2b8oQ+689ZP1PRMVKW1yDlXLbw7uz+fd+7xaOmMtsFWa3VETqOdjn/2zueLBFNk3J0+iPbjjxYVZzfEd2rPEOh0pterzthoInTw1/u2Kh3XDXB2VfBH+jWPeQY+hvgXYMJHfXu2GGwx8iWY/ANBhnWFXbiSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=otLTnYk5NT9xboCSKVVnExjcLpBA9GMIF8j/5jZaHlk=;
 b=SENnlMxLlwiLxdyrOvEK/nnC5dY49zmRDnwLTgNGDWb8eO3j07fZfxsa1M3PMkwWl+TX6snuk9g8HVr+VacFyGskVJFTWZoFCSpWscCdy3OQD/P3HmcuuFpDb6acLlwRZam54D0RmDf23vjY7LhyEasRJMR7VXYbc8T8LGW4q/ImdZuKgZGcWg/RAmAq0UeKe2hskTd3oG/9Y52cjA8cimk1CxTf3gf7EatER9CY1hZMC0VaDO+baBN2lx3jE7e59fu0HpkGFROFyr1ieJm0M3T7RBicIQ1njZyCZz7S4kUmYdQRZGh7/BuDKMi51Jqdf1i2hMQzGsrr7/mjQyKFbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 PH7PR11MB6772.namprd11.prod.outlook.com (2603:10b6:510:1b6::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 12:52:02 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 12:52:02 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "qianywu@gmail.com" <qianywu@gmail.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "jani.nikula@linux.intel.com"
 <jani.nikula@linux.intel.com>, "Coelho, Luciano" <luciano.coelho@intel.com>
Subject: Re: [PATCH] drm/i915/wa: Fix logical operator for Wa_16025596647
Thread-Topic: [PATCH] drm/i915/wa: Fix logical operator for Wa_16025596647
Thread-Index: AQHdixVjg0pxZZfACk6U25Gw6qnlibdcfaWA
Date: Mon, 14 Dec 2026 12:52:02 +0000
Message-ID: <1055b8d5e0c6c497bf113f19eaff94ceb4dc567a.camel@intel.com>
References: <CAFJmquDxDvGjjvcFbq=pqECqqYcGD-GyPchmXETBVwL5MAoCLg@mail.gmail.com>
In-Reply-To: <CAFJmquDxDvGjjvcFbq=pqECqqYcGD-GyPchmXETBVwL5MAoCLg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|PH7PR11MB6772:EE_
x-ms-office365-filtering-correlation-id: ea580b5e-41ce-4ff2-9f4b-08df59e10caa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|56012099006|11063799006|38070700021|22082099003|18002099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261021121427099003|261009223027099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: VhGJkXe2aIMKZPaXSqh9STZNB0oI9Jl4K1Uw/VAmPHejr1GUT6uoBGgR+vEwhEfrjLrBhxaXvov3VOXcxnathow+KNqtAfqBgzHh2K0F8J3RR5yiz9qyesefIcyDYZ3izz7ikIivPoezhaSX3vljVuYbwz07F8KFWw8kH2d9WUzQzPKJWM1y4UFcF52UGlp68cGim0lHwI++kyYDChG3pnjK3PTsK227tGDFG24r8g+Pf3onokJgsk9x7r6jH9L7StU6GYkLl27DnnCwajCsWPjQAor6i2EK+PTHIi3GvhQaygdbYuY5RRkiYYlh9AY6dajFGwndp+nJ78qOb3IX6KRBzad6pezuT2p8qDmt9S+Mzlg1uDeJMihrdqN4Vj3ECxsxZhnGZGNeGcXvl23lnxpWM4gRR0MPxNMmGHUP/HEGYGjpaf2cfImY5FuIapNjrw2z7kU6wlPdh5C/eT4MD0mHtd75VDb/lIJEU1OQR4K76k0+fVVYLUwc7FhCmxbv6/UIxV3MWXTtLOf2PEjEQg6+dtad8/MzP6N5f6DCwpFZrSA9YEBJRWdx4Adu+MSgxHAhZOTQ2iw3TP8qB49MVtjnuTLgTQecwcvl9NwY5SnNgWjKH9bv73b9JZWBnQ1+rQ8u0sON4wXmTrY959qRe2tyPFvulnSPCLDuGy1ZghMEMEzYze1ltLSrNwjkhMz3Sf6Q+jNAzlt3ypHuXWuM1/wv9ugNpLLf66g8xJImbFI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NW9nY1BrMnQ3UDFBbmVYVnJRNU00OUdPeWRudHpyK25ZVFhJdENlWWQzRlAw?=
 =?utf-8?B?T09jc0thWXBuL2gxa0xEWjJPaGdIdzZRRkUxcXdlUCtJbGZUOVpNa3c2cTJp?=
 =?utf-8?B?bUNQQnR3WWdBZ0lVYUx4U0U4cEk0Sy9ydE5mSkJ1Y0dUWGcxZkNCdms3aUNk?=
 =?utf-8?B?RURpYjkwNjdpdCt1UHFnMWdQbGUxSGdxM2g2anptd1Zza3RLSUFzMHF1bmYw?=
 =?utf-8?B?T0M4MVZpKzh3YzF3bFphNUhUNjI5U3BwYXFyRGFIZ3lvSXdDdi9hMnNWejBy?=
 =?utf-8?B?dUVXWWREdnkzZFBQcEtadnJvYW1KbHNEK0R5cFRwbFd5UGdyR1Vha0cxNUNF?=
 =?utf-8?B?MklKekx0NlZkd3NvbEFBWlNibXNEdmY5ek1NTXJ5ZjhlM0Ura0hxc0NoN3FV?=
 =?utf-8?B?aXZFZmZwaloyTDBjZUhERTBjcCtjWHVBaGd1QlJCc21FTmQ5QWFSeStqM3Ry?=
 =?utf-8?B?cWxSbUtpNmhiRmd6bjFoYTZOZGtQQklnTjhqSkMzQm80WVhiZlk5ZzhhVTV4?=
 =?utf-8?B?ZEoyTzhOd2VaM3pQdWNQRW5ncDU2TjVWNmlUL3pwZ0JSZVdCUnJVVC9nVWtB?=
 =?utf-8?B?c0J4Sjk1eERTTVFrV0ZxU2NBejV4RHJGNFMvZFppaHVaNDlnWmdwVTgzMVNJ?=
 =?utf-8?B?UTVMc0NCSEFYNVFmYndzeUFwT1hNNUcyamJkc25nRUZpOENTOHJkdHN4QjFj?=
 =?utf-8?B?NHF4Skhhb1l3UCtUYVRrb09OS0NsTUR6a1BxSmppRlpJUjZXTjZpTmJtNkx6?=
 =?utf-8?B?QmxBOGxDcWJib3pwcjFwSE13Q08va3NtWEdvSjFhWmgwTGoyc0VPeno4Rkhq?=
 =?utf-8?B?OEhndlhlTk1TdkZyMXgvOFArd1NuN05nektCQ3hsNTU4R21YNTQ2OStqRFUz?=
 =?utf-8?B?dkVWSVRCMHkyMWttMm5LcnZhM1ZETnBHV211cUdmcG5GaVdjdXBRdUg3Vmkw?=
 =?utf-8?B?Tzg2LzJwY0xkZk12WkpBN0RIYkcxQmlocTV4clc1TVN2aUdIT20reitFYlBs?=
 =?utf-8?B?WGpSOThDY1FjSjRXeU40WUF6ME53aHYvZVpjaW1VaklTeDJoUEVKeFV2eGV1?=
 =?utf-8?B?bU5UWldNSDh5TnVKd2NjZzN1SWtkaWlGYk82V0Rzdkx2RmJQT2I2TmhrQlpY?=
 =?utf-8?B?ZE1Edm1ZaHVpMkNLRmw1MUl4WVEzYnVnaGFwbjIwWnZhM3diTExobWpFeGxG?=
 =?utf-8?B?NWplcmZIWStjTWpKemFoUHRNRHpoU1lKNGdNY0pvMVZMR0RUaS8zZ0VLV2lo?=
 =?utf-8?B?YjRGQk5lQzdBRE5KMGoyUXUrb3UrcE5FRHdxOUt4VHNaNy9FMVVFQkEyRnBC?=
 =?utf-8?B?UkpJT1lQZ0o3dUNjNjZaWnpRdjU3WjJmMDJFOFF4MU1odVFaWWxmK3VBV1di?=
 =?utf-8?B?TSsxTkpVckRBZmNKVEpxUG1yN2Y2U3A4Rll0ZHVROWgzcGtXeGt3RFM0aDU2?=
 =?utf-8?B?Z1VKR0tINENHcXdHZVVaUFAwV3lXTFRXUERtM1ZCNUpNVFlCclI2RDUxQUdl?=
 =?utf-8?B?Tkc1K2lYRTZUUnY3alZFNTg4V3BBK0Y1aG5rT3R1ZnczcUc4VzFCUEd6UUtM?=
 =?utf-8?B?MEVVK2pSS1lHdkVMWTdJMUJQYy9FTlZMbndKbHpldDJDSk42UHVZandrSmVP?=
 =?utf-8?B?aHIwNzQ4bEhKR3UyM0duOEJMcmQ3K0J5WWsvNXhQVGl5UWduVHhBelIyck9Q?=
 =?utf-8?B?YlQxSjRaTVpxWHlzTWZjc0Q4Z0FYWnRSd3p1SUx0c2s5WHhVRTN5d2Q5WU5Y?=
 =?utf-8?B?a1lFQ0NBblZOV21DUW81S2xzSHZJeHB0QkhTYVl6SWxldWdJM2h1aE03clFx?=
 =?utf-8?B?emM3MXErYlBURTZRcTREVXJiV09LYStmemJONXpqZnp6Z0NDR04vNmFid2xX?=
 =?utf-8?B?STF6L3dVRFBrcXBlQ0hxZmtsajhUNkRQZS80UkJYL0tBRzhUaTdtZjZXcFhY?=
 =?utf-8?B?MHFpdW9NdHROeEVZNjZXMElYNnZhQXVpVFJpdWhOSGd6S2lmSEFRYTh1VEpD?=
 =?utf-8?B?MG9pYXZPOFlORVdzL2hPZlJGTjdSaXdFeEtFOFJBY2x6VWV4S0tYbW9tV1Jt?=
 =?utf-8?B?ZXdPNWVIbityUG5JOWtaZWYyRUV5dTRMbjBWRjFTYzNvT3lPTU15RDc0ZFFD?=
 =?utf-8?B?c2J5a2VMQlpsS1p1V1pSNHgzVVZKTjB5aE5laUhjTGNSL0swN2RPVVd4N1RU?=
 =?utf-8?B?ckk0SnZrOTZoRDJZM1k1eEJEMW44WmNCZ09JWm9TYzVsNFdkc0tTRTFSTzhv?=
 =?utf-8?B?VE1DcWQyUFFvV1o2WmZ0Slo0Q0MwNlM0OFh6a0R1OERkRThPSEVSb0ZGRERV?=
 =?utf-8?B?b2I2QmdiR0s5ZjE3bjJNSVl1ZWNGa1liNFhQRWpLaDlrcVZCaUExRG1EV3ow?=
 =?utf-8?Q?zPgQZl9HIyesa3Pg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2E9CEA547C2D5A489F81EFC09A121FD1@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: C5o039UdzdkRM1dVfAYRTW9vN9ix7E+IoSuyqer81rnVrAgSD/civ7zSxnNdYfIV99i2Un/NF/1crCwlXh1L9AfrU7Du1ayH0ZqzBjCV963/SM1WCOFVIl9Ozk6jSV2dZ+MnjIUlGzgEbNcRPO5aX3mUTSlkR5DcQRUF/mYqzzio3NcFEmTBLcopxs11PUMhOpdw4TJyCFs9Hudi4iQTXd/fvq5/zvbq2wMPjV5fgbEjQEkn19VHq0i/yefbljqlMRBeaGYUWtxY7hdgiegNZlkhQjqmhtURT30u67BEeYiB7hGgHRyWGDgITtyyWrKhaw0QB8wQwgjNNF6M7ij15Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea580b5e-41ce-4ff2-9f4b-08df59e10caa
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 12:52:02.4503 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fDOeot/wf/6Sj67tp9/lRkobe0YYsSlu/1B0PrVL1us0XupFhaSAhzpb4CUHf+OOUBQ+T7xs13ToWtZyWZz44sa/QILEKh9voW4QHgL/eb4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6772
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

T24gU3VuLCAyMDI2LTEyLTEzIGF0IDA3OjE5IC0wODAwLCB3dSBxaWFueW91IHdyb3RlOg0KPiBG
cm9tOiBRaWFueW91IFd1IDxxaWFueXd1QGdtYWlsLmNvbT4NCj4gDQo+IENvbW1pdCBiYmNmN2Vm
YmQxYjYgKCJkcm0vaTkxNS9kaXNwbGF5OiBjb252ZXJ0IFcvQXMgaW4gaW50ZWxfcHNyLmMNCj4g
dG8NCj4gbmV3IGZyYW1ld29yayIpIGludmVydGVkIHRoZSBuZWdhdGl2ZSBndWFyZDoNCj4gDQo+
IMKgIGlmIChESVNQTEFZX1ZFUihkaXNwbGF5KSAhPSAyMCAmJg0KPiDCoMKgwqDCoMKgICFJU19E
SVNQTEFZX1ZFUngxMDBfU1RFUChkaXNwbGF5LCAzMDAwLCBTVEVQX0EwLCBTVEVQX0IwKSkNCj4g
wqDCoMKgwqDCoCByZXR1cm47DQo+IA0KPiBpbnRvOg0KPiANCj4gwqAgcmV0dXJuIERJU1BMQVlf
VkVSKGRpc3BsYXkpID09IDIwICYmDQo+IMKgwqDCoMKgwqDCoMKgwqAgSVNfRElTUExBWV9WRVJ4
MTAwX1NURVAoZGlzcGxheSwgMzAwMCwgU1RFUF9BMCwgU1RFUF9CMCk7DQo+IA0KPiBCZWNhdXNl
IERJU1BMQVlfVkVSKGRpc3BsYXkpIGNhbm5vdCBzaW11bHRhbmVvdXNseSBiZSAyMCBhbmQgMzAs
DQo+IElOVEVMX0RJU1BMQVlfV0FfMTYwMjU1OTY2NDcgYWx3YXlzIGV2YWx1YXRlcyB0byBmYWxz
ZSwgbGVhdmluZyB0aGUNCj4gd29ya2Fyb3VuZCBoYWxmLWFwcGxpZWQgb24gTHVuYXIgTGFrZSBh
bmQgUGFudGhlciBMYWtlIEEwIChlLmcuLA0KPiBpbnRlbF9wc3JfZGM1X2RjNl93YV9pbml0KCkg
c2tpcHMgSU5JVF9XT1JLKCkgd2hpbGUgaW5saW5lIGNoZWNrcyBpbg0KPiBpbnRlbF9wc3IuYyBz
dGlsbCB1c2UgfHwpLg0KPiANCj4gRml4IHRoZSBvcGVyYXRvciB0byB8fC4NCg0KVGhhbmsgeW91
IGZvciB0aGlzIHBhdGNoIGFzIHdlbGwuIENvbnRlbnQgbG9va3Mgb2ssIGJ1dCBwbGVhc2UgdHJ5
IHRvDQpnZXQgaXQgc2VudCBjb3JyZWN0bHkuDQoNCkJSLA0KSm91bmkgSMO2Z2FuZGVyDQoNCj4g
DQo+IEZpeGVzOiBiYmNmN2VmYmQxYjYgKCJkcm0vaTkxNS9kaXNwbGF5OiBjb252ZXJ0IFcvQXMg
aW4gaW50ZWxfcHNyLmMNCj4gdG8NCj4gbmV3IGZyYW1ld29yayIpDQo+IENjOiBMdWNhIENvZWxo
byA8bHVjaWFuby5jb2VsaG9AaW50ZWwuY29tPg0KPiBDYzogSm91bmkgSMO2Z2FuZGVyIDxqb3Vu
aS5ob2dhbmRlckBpbnRlbC5jb20+DQo+IENjOiBKYW5pIE5pa3VsYSA8amFuaS5uaWt1bGFAbGlu
dXguaW50ZWwuY29tPg0KPiBDYzogUm9kcmlnbyBWaXZpIDxyb2RyaWdvLnZpdmlAaW50ZWwuY29t
Pg0KPiBDYzogPHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+ICMgdjcuMSsNCj4gU2lnbmVkLW9mZi1i
eTogUWlhbnlvdSBXdSA8cWlhbnl3dUBnbWFpbC5jb20+DQo+IC0tLQ0KPiDCoGRyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV93YS5jIHwgMiArLQ0KPiDCoDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV93YS5jDQo+IGIvZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X3dhLmMNCj4gaW5kZXggY2Mw
YjI4ZC4uMmI4NWRjMSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxh
eS9pbnRlbF9kaXNwbGF5X3dhLmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxh
eS9pbnRlbF9kaXNwbGF5X3dhLmMNCj4gQEAgLTEzNyw3ICsxMzcsNyBAQCBib29sIF9faW50ZWxf
ZGlzcGxheV93YShzdHJ1Y3QgaW50ZWxfZGlzcGxheQ0KPiAqZGlzcGxheSwgZW51bSBpbnRlbF9k
aXNwbGF5X3dhIHdhLA0KPiDCoAkJLyogVGhpcyBpcyBhIEdUIHdvcmthcm91bmQuICovDQo+IMKg
CQlyZXR1cm4gZGlzcGxheS0+cGFyZW50LT53YSAmJg0KPiBkaXNwbGF5LT5wYXJlbnQtPndhLT53
YV8xNjAyMzU4ODM0MChkaXNwbGF5LT5kcm0pOw0KPiDCoAljYXNlIElOVEVMX0RJU1BMQVlfV0Ff
MTYwMjU1OTY2NDc6DQo+IC0JCXJldHVybiBESVNQTEFZX1ZFUihkaXNwbGF5KSA9PSAyMCAmJg0K
PiArCQlyZXR1cm4gRElTUExBWV9WRVIoZGlzcGxheSkgPT0gMjAgfHwNCj4gwqAJCQlJU19ESVNQ
TEFZX1ZFUngxMDBfU1RFUChkaXNwbGF5LCAzMDAwLA0KPiDCoAkJCQkJCVNURVBfQTAsIFNURVBf
QjApOw0KPiDCoAljYXNlIElOVEVMX0RJU1BMQVlfV0FfMTYwMjkwMjQwODg6DQo=
