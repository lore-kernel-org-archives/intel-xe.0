Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C97A606A334
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 10:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CEj0tInX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC3EA10FA36;
	Tue, 22 Dec 2026 10:07:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA1D110EAFF;
 Tue, 22 Dec 2026 10:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797934045; x=1829470045;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=jDPFqXdbVNhmJmCRAaiGG13IZPXCw9w6RrOjMZ8ezmE=;
 b=CEj0tInXaCJXpfESD/YykIQTu51RE6hLdF355UjZR+Yrl1vPIvYgqS2u
 Ewr6HLV/T/G3eoFwUrhfi2t1Ix3QtOKUVnojoU2CfANSg3AoKSC+87WFS
 8oEHkhDilcqdwoIlXkFzpT3HMI+azIXZ2lM/NCpdqJsp8Qtq+JU+dkwPP
 Rxt90Z+yWTbtHioxOtMS+w13MC8G/Sq4KvcsMItpw0I/4vVMAnqjOav4B
 HAQB7uo78P2HOTN/SZNzcdek5DyH3uOQ6fIod47Y/UQpI7B/V+U5IrktZ
 Ipk5TG9aTxsmrYd0w6Cetlw/zEUKL3AZRHlUuw3NUmyUE1M1xEys/LF83 g==;
X-CSE-ConnectionGUID: 2/xkt5DVQh6nrWgzgppZ1w==
X-CSE-MsgGUID: fgLtZvSVTAuBDfHHTYPPMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7044811"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7044811"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:07:25 -0800
X-CSE-ConnectionGUID: G9eClugRTgS1etc3Ro/qXg==
X-CSE-MsgGUID: E/a2CWMHTeKp3Pj7iHPK2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19096867"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:07:25 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:07:23 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:07:23 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.34) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:07:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hdREUbs1C7hiaEqqDKUkmfVmV6ET9g3gSP4u8UqLrMMR3HSF+R2rIUfp5x8WlnrFRXmnTFvQ/DnHYsumIxyDaBmWl5cvaVXl9AtfVPkG9tIiY3R6OQ/gdkG67J5a74M7VXzQwG+JWynuiLW1+6ajKfmo6UilF2bNLD5cPkpRcItRdHpxvnp3SGJ+rJCYMqSKNZY5txIzTBjEp5fHztb5aw/vPBiBEKpIH5iZlMwIlgHb3BJoMRYyaY494i8aQoHCfeUPvYtKXYKRrq0vigITnw4oq06EeK1aHsieu9iaZX/pCpIWRhSG5CMrJw/syKOQUaXvEgwtg7kO/9cPjOwUxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jDPFqXdbVNhmJmCRAaiGG13IZPXCw9w6RrOjMZ8ezmE=;
 b=SR0t7Nv+444f2djP+G31b/OW7fplcS/QSMi1Wr/A73qj9hnjxa2AQ5tqk1JpD+I0SBm8fGbaqYDOVyQVv1XTxtsCBoHYooXliCWggENZ2siT6tnjFX9h/uthRgqsL8Gga5X/VbLYolib6slSRoVORttIiHXjpI4P4zLVZuJjBM/go3vH9gY4lYjOqrr4MsfMKtaxfup57hdzENxuLVBvOBMb4wvI+Cyo0sefOhD+rO4we4/nE6I8oE5cxCZqtXO6pZxff6kEufLfKMDwsFlOXsZrX7mUo/8mJ6n1Tp9U7LS5WLe/uiC9mT5dm5ymwkzlHMi3Dqlr/NqHkDfbdgpP/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by DM3PPFED6629EA1.namprd11.prod.outlook.com (2603:10b6:f:fc00::f5c)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 10:07:19 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 10:07:18 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Hogander, Jouni" <jouni.hogander@intel.com>
Subject: RE: [PATCH 4/4] drm/i915/psr: Add trace for selective update area
Thread-Topic: [PATCH 4/4] drm/i915/psr: Add trace for selective update area
Thread-Index: AQHdeNVw2zESJo+MxUq0LQhHvLfplLdpBrKA
Date: Tue, 22 Dec 2026 10:07:18 +0000
Message-ID: <MW4PR11MB6570A5B8156F6BC9D74E8856EF58A@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261120095541.1325118-1-jouni.hogander@intel.com>
 <20261120095541.1325118-5-jouni.hogander@intel.com>
In-Reply-To: <20261120095541.1325118-5-jouni.hogander@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|DM3PPFED6629EA1:EE_
x-ms-office365-filtering-correlation-id: 9bee0861-ee6a-44da-65b4-08df60135cb2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|10067099003|261009223027099003|261021121427099003|261102123227099003|56012099006|38070700021|4143699003|11063799006|22082099003|18002099003;
x-microsoft-antispam-message-info: 9TRnIEGOp4cPSOjepgMy65l7YfKmg4uxcJgDFIROERmOmRsyvlMcSZrWWcOfYL3EYR+aJ2D7P3LN/T1+EkmukxDRx5bwIFjnTbDCU5FBg8CPdcIHoGQlU8Wqaz2VBr0jnQU+yr60NrOLt/9UfYr/pfJmBvd4yU7w0ahIcuWxg68XrRlQ0E3YCzQZDYEOAD2XhVmBDn5qvokyIluw2g+LLR+mvujw5nGxtL2eZH1k3iO1B9waWFBskG4OcufDyUKOYiu10pFfqX67mRD1O/AysEoqNfuSpL4P1OOkAQMLsfpNNhRkCbBZawHVJQ9XIelAZepA2RQtz5jT+1JIe4fWT+7T5EXxaO2OmaQZ0uqfzbmY2Af60qeHN9OsrhFq2SnYlD88kYDlBZlFZl1COXi8cMCzHetIB2bXHHA9R+qg9nTAF8SRZ+VVnZ4tBKqTVj9+qqL1h3nhXLJWgvzSaKKsW5Qx5jA+sFeFZwzI5mdu5prj7ajpiZU38Xot7oxDf/BhFTWhfijdDc/d1g1wnJrSNZ/SZxGv7Rip/7Hb17/8ABKJKF0uDOMlaRWA/bpFjaj74VobPUWbdWU9tuaXCdeX6LzKru3jYBfMbYc/1BvrxHjJg0nngSZtGC/A5LoL1U+Dr7B4GTlTZM2YoLrMkBJZ/cyT6UuwYfH9trDz+F542VkKrD6IRBvTlaQEdzIAn/d9Lw6zUbtmALqeMmZvtJXnPuqGhU88GO1zrPyrbr3Ie7Y=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(38070700021)(4143699003)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SWlzMTR1WndYZDBnRVdOWnE4dTNha1R1WXNPUkpPdksxOWIzakZUcy9DcWlQ?=
 =?utf-8?B?QVFhbHdLYlFLcTFBUUdRZmhraVNHWjBYdzF3bWFmT3paeGUrTVB1S000SWh0?=
 =?utf-8?B?MnpsSTRoZ09Uc3psb2FjNWRXQ0dpcVArbWF1NFNlZnE2MXlTbDZaRVE1aVhi?=
 =?utf-8?B?K0VkSFA0THhwcWkvend2cytOd0ltREEwVGMvQThwRnN5SlcwV0NmbURoSkVi?=
 =?utf-8?B?R2dxOUFSNVZhTVdtL2dPUTlCSVZUM05ScWltUk1tbmY5djFnOXMra2dHUnFX?=
 =?utf-8?B?MHpOTEc0TEVnVldQaEtGbHZ3UHMrZkZrbk1lRmJlNWxlTy9vSnhScldLV0sv?=
 =?utf-8?B?OWlJSUN1STdSdkF3MERBQnRTS3VXWG1Yd20rYU5pcTlJK2tnZEFkNS93VjVU?=
 =?utf-8?B?Vm5KWEtqaXhBQ1ZqTXUybnllQngvQXF6UXh2N2UvNnJGVUdxS1gvRmxMYnVt?=
 =?utf-8?B?OHVRT1hoNTJZL09oUEM0bzk1aFJoeWs2bVJBN2svSG55MXI3L2pibzlFN2hL?=
 =?utf-8?B?bjJ3UHd2UkFodGZTMHk2dkJyRXJ4K0pHSi9RVUhtT0RneXk2MllVbFJYZUFy?=
 =?utf-8?B?NkU1VWs1UTVsSW8rS1Z4Q3UzMkx0U0M4b2JheklRYytzREIzUlJGVS9Wd0xF?=
 =?utf-8?B?VTdDWnJ6bVFJUmo0NnBMZHRtMklKcG5RYVVGeWVxZ0NCWUdsYnBkVzhyWTl1?=
 =?utf-8?B?U3JFMVBaTnI4eTk1dVF5OFhhUGtvWGpkY2VEQUxGQmJBcW5FL3VyMXJBdEli?=
 =?utf-8?B?a3RrRENWM2o2WEs0N0ZCWElnay9xeUd2SXZSUUYrRW16RGdFdytWWlRzZ3Z6?=
 =?utf-8?B?ZVY5S21NZ21mbm8yeUNxbVMvU3RYQXdpcW9VV1ZiNVNHZS9CYm45U0NXMDZU?=
 =?utf-8?B?aURCaE0vTjZocUNtekl0NVRBZDNLN3ZkRFJ5UFE4SW5HRnVNdzkxc0RtMzBy?=
 =?utf-8?B?Nmhtb0JiMG11a0NyQi9hbnZjVzZ6a1hKRTVlNmlaM00wTTc5aGN5RldYZExu?=
 =?utf-8?B?NkxaS0FSdlNtWEVwZGp6NDJqRmlXR0lrcEdXZnlaQzZhVk1kODNxZDlBZkRl?=
 =?utf-8?B?SkkwVUJCZXZDK3BwQ1lHTEtCTGpLbDdIZjBnL2o2VTQwaWtJUHBLYkttQUE3?=
 =?utf-8?B?RHplUThpWHd6WHF4RTRqR2hCSlUzUVNpRXF6Yk5CTzJuQlBmekNITVIyN3lL?=
 =?utf-8?B?cTk3aWR4bnZ6ZmRLaEFiWG1vOCtaSnRGdUxFVThlUjlxZXRqbDlkendsQ2Zp?=
 =?utf-8?B?dmlic3ppZFM3Mm9oV1FzN09GK2FoQmVJQVVPRHAvemhSQ1RTcERuSkc1dW0z?=
 =?utf-8?B?ZWVvaExkVGVhM29aanViZzR1UWFPZEpxQk1LVGluOFo0bnlYZUhNT1VVcFIx?=
 =?utf-8?B?NkJjV09sSW5lMTEzWW9wZzZtWkhRc2xjYVZ0U0YxTjhvc3R6S3NCVnBSb2dn?=
 =?utf-8?B?SHNRNDNha3ZjdHFYTzQ4Uk1QbFFReTBXZXVrTVd4dUVWUVMrenhHVXJyT2xN?=
 =?utf-8?B?dDlNVlUxa1FIN1lVYmVrL0pKSnpDZXNUSTNJSUV5YmY0aEZnaGtOR2ZER0J2?=
 =?utf-8?B?c2R4NGh0ZzUvdE5IRzZlajQwTHd6bVU4cHFZbXZOc1ZKTUxsWmRZalFZdkty?=
 =?utf-8?B?bjY4cmlycU1VajhSMGl5d0h5OC9aOTZlOFMvSHd5QllhQ0RDU3E3LzZiQzBs?=
 =?utf-8?B?eWVtWGpDVnp0cm8zWXZHdGxRU1phdkJsZW1uejQ3RGhxTDRPbWgzM3U0Qlla?=
 =?utf-8?B?L0lUSUFIblVNRGVGSEtrU3pkMEJybHFES1ZGandNbmN4c1F4Q2xjTW40NGdH?=
 =?utf-8?B?WnFaRm5vQmp4cUZJK1AyTWg0b09haCtzWWxSUUlvd0RjK2N1TUt4d0o2ZURL?=
 =?utf-8?B?K1d4UzljYTBtMlJwb0Q0M2VRbFVYUmtYd24rK0xsMSsyZ3BpYVZJWktnUkhw?=
 =?utf-8?B?ZWpMYThJYit4Y1VLQ0tsWG9GOUVsSFM2aUluUytmWkk4ZXFab2dnY0x2R0J3?=
 =?utf-8?B?VGRhTEloUVloNEczVzVOREhVTzd5T0Z0YStRS2pGdmVQbllpbVFtcmNJNXFD?=
 =?utf-8?B?K0dxclIrN0ZZT0k4TE5xTW5mUjlzTi9wZHR5TnZEM2VHMVJQaHJzaDNhYmNS?=
 =?utf-8?B?UFdFNmwrOFVOdUxGRjQ3L211NXVFL0hZd2pnZlk3VlJpcHRobkw0RjNGUUJ4?=
 =?utf-8?B?bHpaV3diOE1nTW80UzVOWlROakRQMTJJRXdhUEwvVXA3eFlRU1hXS1NCTTYy?=
 =?utf-8?B?NFFBK1BxU1JYQWNSWmIrakZzaThYbkhBWU52VjlMV0J6ODZjMm5ES2QzamVr?=
 =?utf-8?B?bllwSzVHVHRqTC9aWGl4NTJWajBPRFA3ZzlqV2tZa3F0MWtSbkpiZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: X30pYKx07Yk9v/fLMjNL5ipZmSONQAP6AgpgOrCsmkJjJGoZaWNTBW+Uc/ayVGqDhwL7FVUa+gY6RrRNWeFr8q44blLC+2dUVgmN8mn8IAszIYLvdixvSC2Dsiiy24+hb+0GJA7PArWulj7Y8dDsA+hEC9DAygzWtDV9RUEtyllkgJIxRQkgS9NjZoTPSm5IZmgEf/HwGlNTsR0544qlj/GQCm1HBfH2VYgp5gKGXcN0LOY5Luh7d5BDmefEPkhVR8wa2M0UTtlg0GMzEP9W54kEN1QR79GRq4jPyHhW8b+0D+VgWxin949b4/VR8lTRy751oAbMGRh+fK467c0NbA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bee0861-ee6a-44da-65b4-08df60135cb2
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 10:07:18.5710 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +wZVJqxUe2QnqwpOXDkx4mkZAYPCkSKXZHRSKmJ0qXUOkIVb4XWAC/cjaQUehYihOi51DZIbklNSJ0fgf7Ku9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFED6629EA1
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC14ZSA8aW50ZWwteGUt
Ym91bmNlc0BsaXN0cy5mcmVlZGVza3RvcC5vcmc+IE9uIEJlaGFsZiBPZiBKb3VuaSBIw7ZnYW5k
ZXINCj4gU2VudDogRnJpZGF5LCAyMCBOb3ZlbWJlciAyMDI2IDExLjU2DQo+IFRvOiBpbnRlbC1n
ZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmcN
Cj4gQ2M6IEhvZ2FuZGVyLCBKb3VuaSA8am91bmkuaG9nYW5kZXJAaW50ZWwuY29tPg0KPiBTdWJq
ZWN0OiBbUEFUQ0ggNC80XSBkcm0vaTkxNS9wc3I6IEFkZCB0cmFjZSBmb3Igc2VsZWN0aXZlIHVw
ZGF0ZSBhcmVhDQo+IA0KPiBBZGQgYSBkaXNwbGF5IHRyYWNlcG9pbnQgZm9yIHRoZSBmaW5hbCBz
ZWxlY3RpdmUgdXBkYXRlIGFyZWEsIGluY2x1ZGluZw0KPiBwaXBlLCBmcmFtZSBhbmQgZnVsbCB1
cGRhdGUgc3RhdHVzLg0KPiANCg0KUmV2aWV3ZWQtYnk6IE1pa2EgS2Fob2xhIDxtaWthLmthaG9s
YUBpbnRlbC5jb20+DQoNCj4gU2lnbmVkLW9mZi1ieTogSm91bmkgSMO2Z2FuZGVyIDxqb3VuaS5o
b2dhbmRlckBpbnRlbC5jb20+DQo+IC0tLQ0KPiAgLi4uL2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
ZGlzcGxheV90cmFjZS5oICAgIHwgMzMgKysrKysrKysrKysrKysrKysrKw0KPiAgZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYyAgICAgIHwgIDUgKysrDQo+ICAyIGZpbGVz
IGNoYW5nZWQsIDM4IGluc2VydGlvbnMoKykNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dw
dS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXlfdHJhY2UuaCBiL2RyaXZlcnMvZ3B1L2Ry
bS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV90cmFjZS5oDQo+IGluZGV4IDk4YmE3ZTIwY2Ez
MGIuLmFlOWIxOTZmMDNlZTAgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfZGlzcGxheV90cmFjZS5oDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV90cmFjZS5oDQo+IEBAIC00NzUsNiArNDc1LDM5IEBAIFRS
QUNFX0VWRU5UKGludGVsX3BsYW5lX3VwZGF0ZV9hcm0sDQo+ICAJCSAgICAgIERSTV9SRUNUX0FS
RygoY29uc3Qgc3RydWN0IGRybV9yZWN0ICopX19lbnRyeS0+ZHN0KSkNCj4gICk7DQo+IA0KPiAr
VFJBQ0VfRVZFTlQoaW50ZWxfcHNyMl9zdV9hcmVhLA0KPiArCSAgICBUUF9QUk9UTyhzdHJ1Y3Qg
aW50ZWxfY3J0YyAqY3J0YywNCj4gKwkJICAgICBjb25zdCBzdHJ1Y3QgaW50ZWxfY3J0Y19zdGF0
ZSAqY3J0Y19zdGF0ZSwgYm9vbCBmdWxsX3VwZGF0ZSksDQo+ICsJICAgIFRQX0FSR1MoY3J0Yywg
Y3J0Y19zdGF0ZSwgZnVsbF91cGRhdGUpLA0KPiArDQo+ICsJICAgIFRQX1NUUlVDVF9fZW50cnko
DQo+ICsJCQkgICAgIF9fc3RyaW5nKGRldiwgX19kZXZfbmFtZV9rbXMoY3J0YykpDQo+ICsJCQkg
ICAgIF9fZmllbGQodTMyLCBwaXBlKQ0KPiArCQkJICAgICBfX2ZpZWxkKHUzMiwgZnJhbWUpDQo+
ICsJCQkgICAgIF9fZmllbGQoaW50LCB4MSkNCj4gKwkJCSAgICAgX19maWVsZChpbnQsIHkxKQ0K
PiArCQkJICAgICBfX2ZpZWxkKGludCwgeDIpDQo+ICsJCQkgICAgIF9fZmllbGQoaW50LCB5MikN
Cj4gKwkJCSAgICAgX19maWVsZCh1MzIsIGZ1bGxfdXBkYXRlKQ0KPiArCQkJICAgICApLA0KPiAr
DQo+ICsJICAgIFRQX2Zhc3RfYXNzaWduKA0KPiArCQkJICAgX19hc3NpZ25fc3RyKGRldik7DQo+
ICsJCQkgICBfX2VudHJ5LT5waXBlID0gY3J0Yy0+cGlwZTsNCj4gKwkJCSAgIF9fZW50cnktPmZy
YW1lID0gaW50ZWxfY3J0Y19nZXRfdmJsYW5rX2NvdW50ZXIoY3J0Yyk7DQo+ICsJCQkgICBfX2Vu
dHJ5LT54MSA9IGNydGNfc3RhdGUtPnBzcjJfc3VfYXJlYS54MTsNCj4gKwkJCSAgIF9fZW50cnkt
PnkxID0gY3J0Y19zdGF0ZS0+cHNyMl9zdV9hcmVhLnkxOw0KPiArCQkJICAgX19lbnRyeS0+eDIg
PSBjcnRjX3N0YXRlLT5wc3IyX3N1X2FyZWEueDI7DQo+ICsJCQkgICBfX2VudHJ5LT55MiA9IGNy
dGNfc3RhdGUtPnBzcjJfc3VfYXJlYS55MjsNCj4gKwkJCSAgIF9fZW50cnktPmZ1bGxfdXBkYXRl
ID0gZnVsbF91cGRhdGU7DQo+ICsJCQkgICApLA0KPiArDQo+ICsJICAgIFRQX3ByaW50aygiZGV2
PSVzIHBpcGU9JXUgZnJhbWU9JXUgc3VfYXJlYT0lZHglZCslZCslZCBmdWxsX3VwZGF0ZT0ldSIs
DQo+ICsJCSAgICAgIF9fZ2V0X3N0cihkZXYpLCBfX2VudHJ5LT5waXBlLCBfX2VudHJ5LT5mcmFt
ZSwNCj4gKwkJICAgICAgX19lbnRyeS0+eDIgLSBfX2VudHJ5LT54MSwgX19lbnRyeS0+eTIgLSBf
X2VudHJ5LT55MSwNCj4gKwkJICAgICAgX19lbnRyeS0+eDEsIF9fZW50cnktPnkxLCBfX2VudHJ5
LT5mdWxsX3VwZGF0ZSkNCj4gKyk7DQo+ICsNCj4gIFRSQUNFX0VWRU5UKGludGVsX3BsYW5lX2Rp
c2FibGVfYXJtLA0KPiAgCSAgICBUUF9QUk9UTyhzdHJ1Y3QgaW50ZWxfcGxhbmUgKnBsYW5lLCBz
dHJ1Y3QgaW50ZWxfY3J0YyAqY3J0YyksDQo+ICAJICAgIFRQX0FSR1MocGxhbmUsIGNydGMpLA0K
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYyBi
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gaW5kZXggZWZjYzVj
ZTFiZmFiMC4uYjE5NmQ0OWM1OGQ2YSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5
MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNw
bGF5L2ludGVsX3Bzci5jDQo+IEBAIC00MCw2ICs0MCw3IEBADQo+ICAjaW5jbHVkZSAiaW50ZWxf
ZGlzcGxheV9pcnEuaCINCj4gICNpbmNsdWRlICJpbnRlbF9kaXNwbGF5X3JlZ3MuaCINCj4gICNp
bmNsdWRlICJpbnRlbF9kaXNwbGF5X3JwbS5oIg0KPiArI2luY2x1ZGUgImludGVsX2Rpc3BsYXlf
dHJhY2UuaCINCj4gICNpbmNsdWRlICJpbnRlbF9kaXNwbGF5X3R5cGVzLmgiDQo+ICAjaW5jbHVk
ZSAiaW50ZWxfZGlzcGxheV91dGlscy5oIg0KPiAgI2luY2x1ZGUgImludGVsX2Rpc3BsYXlfd2Eu
aCINCj4gQEAgLTMzMzIsNiArMzMzMywxMCBAQCBpbnQgaW50ZWxfcHNyMl9zZWxfZmV0Y2hfdXBk
YXRlKHN0cnVjdCBpbnRlbF9hdG9taWNfc3RhdGUgKnN0YXRlLA0KPiAgCQlyZXQgPSBwc3IyX3Nl
bF9mZXRjaF9hcHBseV9zdV9hcmVhKHN0YXRlLCBqb2luZWRfY3J0YywgZnVsbF91cGRhdGUpOw0K
PiAgCQlpZiAocmV0KQ0KPiAgCQkJcmV0dXJuIHJldDsNCj4gKw0KPiArCQl0cmFjZV9pbnRlbF9w
c3IyX3N1X2FyZWEoam9pbmVkX2NydGMsDQo+ICsJCQkJCSBpbnRlbF9hdG9taWNfZ2V0X25ld19j
cnRjX3N0YXRlKHN0YXRlLCBqb2luZWRfY3J0YyksDQo+ICsJCQkJCSBmdWxsX3VwZGF0ZSk7DQo+
ICAJfQ0KPiANCj4gIAlyZXR1cm4gMDsNCj4gLS0NCj4gMi41My4wDQoNCg==
