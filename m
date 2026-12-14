Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F96606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h8PTsZiN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA02010ECAC;
	Mon, 14 Dec 2026 22:29:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D54C10ECAC
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797287382; x=1828823382;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=0bPpgivww6sQuZcu3woP5faipThNLI7ykh7CEXaztak=;
 b=h8PTsZiNMmKwitdZQFS6QtcL8bmyPPCd3oHUn2TeazmDfESIezQRRGzW
 rOM2ClJQ9BdhGIrpqGv14Al22B/R5C+lVi5p0cKoQGhNndIN9KhgV58Vc
 WqYfu+syOSwm5FCnmkpH6K5VQ47cYN6Au9TjXBOdm9XX+GvRSlPtmoyGj
 TggCg0zVhcqB/zmOJdQ3WIxCACBSpl2q+N8gOFOUivzDVhvr9Oq+1fzYC
 lvIv0jiStaSBzsX6pIibxhoyxyn0hiysiNijhNiOHebEO4h4YV+S5xdbL
 Z0fqkbd9sfzZOjRQx65Mr9RK9UqNrXXy/mWzRFeMhIhsWR0lFcb+DeenK Q==;
X-CSE-ConnectionGUID: iIx3uWewSM27/jTPh9AGFA==
X-CSE-MsgGUID: nbMPdQRlTUy4M9++u/VpzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6347423"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6347423"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:29:42 -0800
X-CSE-ConnectionGUID: iy5cbXlJR+S6a8QRR/G3PA==
X-CSE-MsgGUID: l4vqbZPFSp2gmvghNsA04Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16980159"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:29:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:29:41 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:29:41 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.7) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:29:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pghrfxpgt43OWQca5WHKZx2/+ahi+8Gg/XS+McBAZ1bqCe9BgRZhjjKwTu6O4+mEe43mUg/xyrk4Jn7p9DF7Vn3ozKmULsY2OaD3sjezu3vnTBB8qe2axafP4otVLTEpuAEmNpKZVeGIApBQ4MLVSMhpHJRO1ILadNPdLe2qkTBwPPuQh03tFXZEQSo/sdkqscuO1tNVpPVHtTKqh1awJGjoJBM3tSUI3kJOIBmYQYbHh/dRNV1hLAQK7whSHjr4YiAX4LQFoBaVBrb87TdK9JxTBT0/opsBu1of1wIEypoLTSmPujprqONOSTjSYKX6LvbrCo02Vi5RYakjlYW+Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0bPpgivww6sQuZcu3woP5faipThNLI7ykh7CEXaztak=;
 b=FonOsK2NAHTA6EL9e/ERycJ0YZmeoSDvFeIhrgN+8Uh9YscK/j9NYu1L+wj0kFhLFLiuddUx3yx0Eje/XB9EbXfi9ArgwBGKQhigoPy8KV8dhVW1rCIQP+nOtiqCnpXZX5bQ0fq2L40xHrHfeVeDVF2mjVoxdjdbqgVFN0X3283r+iyHgNHkBloqdUgTdETNohQinIvCjiVBXR16cQrIWNSyLcPvmzuO6GSfGriDt4ca+xHxU4Kh8US0uL0mt1CFqafRr6Gi1aidkGVz0BYku74RFDeW+FMDhvDDVzVPzl8c2R9H3vuK4Mzn0zoj4ZN6wyJ1FtzCAkrGtNzB1jDyYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by DM4PR11MB6118.namprd11.prod.outlook.com
 (2603:10b6:8:b2::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 22:29:37 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:29:37 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 09/13] drm/xe/pcode: Read the pcode version as a PMT
 sample
Thread-Topic: [PATCH v4 09/13] drm/xe/pcode: Read the pcode version as a PMT
 sample
Thread-Index: AQHdjAoIA+p0+fEpj0OdPEatVhCSVrddHREA
Date: Mon, 14 Dec 2026 22:29:37 +0000
Message-ID: <CH3PR11MB046149DCCEE811148074AD2612C1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-24-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-24-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|DM4PR11MB6118:EE_
x-ms-office365-filtering-correlation-id: cd8763b1-ccc8-476e-25aa-08df5a31bcc9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261022115727099003|261021130227099003|261021123027099003|261021133027099003|261021121427099003|261021135927099003|261022113327099003|261026130827099003|261026121527099003|261026135527099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261009223027099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: 5uIeb5D5AalfrocoN7LTdCDP8Pldz1m3aOi1fhhERYXe33+hqjpypcqMw74cMLSTNyQkaIdnHnMCVYzCw62ngvGLJl/ZKkmuZTKHndp2G9cFIALLHcI+KQh4DbYTmKBKC01jcS0Xtieip+uYWP4RVV81e32huIBZ8MPdc1bwMRrzjrtl5Zw29PrfsQPM2bN1okYTQAMjboc+r/eusbFE9brSdb5fQW3Tv9+xJm/sg76oXIbfTmz34TjpEAkqikV9eP3GMBoL93Di0dYePfZhoV+JEj19x8ifwXr49D/8DfnW4vSSlelmHG6E7kM40UcYmVjCT05m1/r2QwJwJsvvbaOB0XLe1D+Mup30kYN0muMdb19lI6Td0/iYS7YQ7IudaOYykwQKNQ1mYbFx1LyeK+6QjpGxdwoXWdJSQj52uDCL9tFbGZdEzKMxi3UaepixuxpaJd4ytslDtXrrTkxOlKSE5H6C/zbMAx4nttPElJ5sWxLF+bpP4q6ghqbSr8nAmr1ikx/McEWhyM6QyezD4Kho50bLLUsGDxZWO+dNt97CmkJvjPnjHNCU8gzo6QW+UAWOGV7/ijfx5PHdtAHs2yjujEd8n0d+m0yPNkOF22TSnylYS2BJF3zrVJWsrhc/1aAlZgim3TpStdBWfgyfvelVBMm8XExCCg6R4QoIIlSQ4lmM/EMH14IUm4CXFpcqPyTmmrk5bFmtyszC/3b+Zt1klmQNXjC4V5ZwxkmBSEA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022115727099003)(261021130227099003)(261021123027099003)(261021133027099003)(261021121427099003)(261021135927099003)(261022113327099003)(261026130827099003)(261026121527099003)(261026135527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261009223027099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3PZf/tEd9v9aaMppTe1y5T2Y0t74wX3vISNb2fZZt1FYxwX2OGxECSwIwcvL?=
 =?us-ascii?Q?WIBvKt73N42GYK53yKtW/PvUqz/+g6NfqtXApqj8n8ffhBIOXe1SMM4CvjtT?=
 =?us-ascii?Q?A7QYsCvQi6DgYOjdQDOUJ2XRQSZG67b2L5fEbeWE15ghqo0j6lIqhGbcI1Lv?=
 =?us-ascii?Q?Thgxb8giEMlrgL3nHTmh8LI1jTZkW30sxywpgnk/y7SmcgzmXRkDbB/qp673?=
 =?us-ascii?Q?Ty5tjamknvNKAK7Kn4RtDeS9dY6wYKtbDmziIwMuifZHhoBg+461Nz0N6r5+?=
 =?us-ascii?Q?OEn6oKmbmxh54p8lta/O20ubKD7+Yc8OMnkN6HMAoiRB0St0EgOz9U23vdr9?=
 =?us-ascii?Q?YG5gCToiA7h8GJZHcq2agju5sq2ExI/eba66lpz7zxQ4XG2njdRIXv3iCsHR?=
 =?us-ascii?Q?u3BjYCLwocmixkxxvEu3VTlXpYBE+c67aaAi+1fcZAQ6VeCuIXtMrWucrM/M?=
 =?us-ascii?Q?t1jpNKGkG1aSDJITIl8OsagsAw3hEfMtm4PaUwNFj9Jhye+H727F1wqXCv6d?=
 =?us-ascii?Q?wUYUWa3LKL+dTjREUSYPdbD8QzQkKwStSNyHNB/wNXWOcPEtleNkIT5XWWqY?=
 =?us-ascii?Q?OFzJ5WWHbpGtraGGpxLcAFRQUEgzddC7lgIAFyo1vrKwLI2CORSnVk7CX0f7?=
 =?us-ascii?Q?UnG09olVZb20DN35rfI74OIW7I8L/IUt5I8K+jabo235h81M25u/jzakQGxF?=
 =?us-ascii?Q?MK4n3nY2bq9qJBR+1OYC6sfiyhNjWQ7oa5SmRhVZ1IOzRWSPsSqX+ZWS+2Pl?=
 =?us-ascii?Q?EkKyN4rFlN5N1XSNoJ8dOiZIy4wVp0wMtw2spE0Up8+jwpJkFxQ0wZT2xZOM?=
 =?us-ascii?Q?7vRB/dpYzAHQoMT3ySfs9ZDpEFxxHcOxiN3hEZrDV8vVLpMJ8PdbNiqB8H/p?=
 =?us-ascii?Q?fJBkSDmxHHTVuHRlqdbXGpciMr1sxiszB1nzc25hWic/IQZqkcPoGF97aFGU?=
 =?us-ascii?Q?HwLvakcV1LijqYPvKN+/gZsReQcW4GTuV++A0Wk35Rpgy0w1KpVWsGPwFxk4?=
 =?us-ascii?Q?wmn3mqB6RSPqjp6fisHFV8EV1ny5OFEU2V9OzhN+uozxiWtlfMqGy9r1lB0z?=
 =?us-ascii?Q?IfQuwhGsD7lQKtmYiQ/B7gQhwfJAIi5UJFolWezqjcqaucvp3+e4XhQ+tfvd?=
 =?us-ascii?Q?shlpBYCFLvi5G48hCZtWW5UHURlRCaPAdWHaBHmO3YuWhlV2Uw0OoIvQ92T+?=
 =?us-ascii?Q?EfxNuAp8dryoXlHDItX3W1Xt9iviBUODLNuJhchaQeUv6ZhBsp3msMy0yCYE?=
 =?us-ascii?Q?wY8vL+5OoGHlpikZENt5XnteR0zanOALGXclaKXuzWZvuD8A7QR6hKbmds5l?=
 =?us-ascii?Q?Nr0c8QVygBeJMc3lkFob7xpikpx5t+qj0RVsvJBe/VIdg/U5YbwpNxJ5TNXn?=
 =?us-ascii?Q?Mi4q1f3HkmiJBZb1QUz0cOyisH5EhO4Kqd4AxC5+6A8EwoGWpzIJnGmGjuzO?=
 =?us-ascii?Q?a2qagikHQ8OYPMN2szxivvOIsZxdJbkQrNhDFXVt/2D3xtTDvomE+El6db6Y?=
 =?us-ascii?Q?/oypbPdzBXqWP/qxhVQ8s4AyJMxb1kxBffT/UCHojEgUXO8pbFIZRJIB9XfB?=
 =?us-ascii?Q?+z3xnCNx46RfFrD7aNfXfc5Tr03ajaGizKuiis1vl8QLIwrTI74rC56Va26d?=
 =?us-ascii?Q?ba6ld3hmIHr3/Rd/DRMkOm8nAK5sMIe2OHouc5M7qygqJ4p1tZIwGScauNWx?=
 =?us-ascii?Q?X2Kq5J59iSK1Sqr6zSWz+j91OQwH78aav9cpUJpqzU+udOto96JdrsJZMZpa?=
 =?us-ascii?Q?5ELbO0On8Q=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Qy/9ja0KdVzwxqO0Zkv2rHu/WUjdlGhagqxDu4KtBI3/MY5lVVLmjVQ1VfasSJSbYGz4YfDXJh+MjM6w3on+Mfj5mK6FCB4p+sbVNSeQ6Tl4WDt1t6JbcfJacPN4x99UzzFVKz6RbrL0orVGVwQeNzPr1tigCtsNKrTtRZ3bor5BIZns7BHR54reKB9N9MjdsG47PBtIagu5J1YkN6mvZe/SrUlXzLtOGkbEx3w7qRdaEtLU8dEMFxOLenVXN6ax+R3IwECqK/KSTZzQuw1HCw5vhnrfQqwAjyee7sBjjJx8ryUTwCedrKlxw1i9oztnwSHnhdkW5vvZxQBN5/ODZg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd8763b1-ccc8-476e-25aa-08df5a31bcc9
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:29:37.6064 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Apn0GUZxL/v5GaAWumU12Iz260PcoKRBt67EZFR3F4aeL+de4DDL16gYZuZGJo0O+iHH2RTNq31NszpHwqve79XNJira8rPdeRz+Z5UNvh4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6118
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
>Subject: [PATCH v4 09/13] drm/xe/pcode: Read the pcode version as a PMT
>sample
>
>Read the pcode version with xe_pmt_read_sample() instead of reading it at
>a fixed offset. Add its definition to the PUNIT GUIDs, as the whole
>SampleGroup read today, and remove the fixed offset.
>
>No functional change.
>
>v3 (Rodrigo+LLM):
> - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>
>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/regs/xe_pmt.h |  4 +---
> drivers/gpu/drm/xe/xe_pcode.c    | 17 +++++++----------
> drivers/gpu/drm/xe/xe_vsec.c     |  8 ++++++++
> drivers/gpu/drm/xe/xe_vsec.h     |  2 ++
> 4 files changed, 18 insertions(+), 13 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h
>b/drivers/gpu/drm/xe/regs/xe_pmt.h
>index 4e6f659150b1..b9e2edb38a50 100644
>--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
>+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
>@@ -10,9 +10,6 @@
> #define BMG_PMT_BASE_OFFSET		0xDB000
> #define BMG_DISCOVERY_OFFSET		(SOC_BASE +
>BMG_PMT_BASE_OFFSET)
>
>-/* PMT telemetry sample offsets, see xe_pmt_read() */
>-#define PUNIT_VERSION_OFFSET		0xA0
>-
> #define XE_PMT_BASE_OFFSET		0xE0000
>
> #define BMG_TELEMETRY_OFFSET		(SOC_BASE +
>XE_PMT_BASE_OFFSET)
>@@ -20,6 +17,7 @@
> /* for CRI discovery and telemetry are in an indexed window */
> #define CRI_PMT_OFFSET			(SOC_BASE +
>XE_PMT_BASE_OFFSET)
>
>+/* PMT telemetry sample offsets, see xe_pmt_read() */
> #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
> #define BMG_G2_RESIDENCY_OFFSET		(0x530)
> #define BMG_G6_RESIDENCY_OFFSET		(0x538)
>diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
>index 29abe88ccc0a..9ac8a5c31efc 100644
>--- a/drivers/gpu/drm/xe/xe_pcode.c
>+++ b/drivers/gpu/drm/xe/xe_pcode.c
>@@ -11,7 +11,6 @@
>
> #include <drm/drm_managed.h>
>
>-#include "regs/xe_pmt.h"
> #include "xe_assert.h"
> #include "xe_device.h"
> #include "xe_log.h"
>@@ -413,21 +412,19 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early,
>ERRNO); /* See xe_pci_probe */
>  */
> int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version
>*version)
> {
>-	u32 record;
>-	int ret =3D 0;
>+	u64 val;
>+	int ret;
>
>-	guard(xe_pm_runtime)(xe);
>+	BUILD_BUG_ON(sizeof(*version) !=3D sizeof(val));
>
>-	if (xe->info.platform =3D=3D XE_CRESCENTISLAND)
>-		record =3D XE_PMT_CRI_PUNIT;
>-	else
>-		record =3D XE_PMT_BMG_PUNIT;
>+	guard(xe_pm_runtime)(xe);
>
>-	ret =3D xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64
>*)version, sizeof(*version));
>-	if (ret !=3D sizeof(*version)) {
>+	ret =3D xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);
>+	if (ret) {
> 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n",
>ERR_PTR(ret));
> 		return ret;
> 	}
>+	memcpy(version, &val, sizeof(*version));
> 	xe_dbg(xe, "pcode version major %u minor %u engg %u\n", version-
>>major,
> 	       version->minor, version->engg);
> 	return 0;
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index b03cc305beda..ffb092f4b1c1 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -818,6 +818,8 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_FAN1_PWM]			=3D XE_PMT_SAMPLE(11, 16, 0,
>15),
> 	[XE_PMT_FAN2_PWM]			=3D XE_PMT_SAMPLE(11, 16, 16,
>31),
> 	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
>+	/* The whole SampleGroup, MINOR_VERSION to
>ENGINEERING_VERSION */
>+	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
> };
>
> /* BMG G21 and G31 PUNIT rev2:
>BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
>@@ -827,6 +829,8 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_FAN1_PWM]			=3D XE_PMT_SAMPLE(11, 16, 0,
>15),
> 	[XE_PMT_FAN2_PWM]			=3D XE_PMT_SAMPLE(11, 16, 16,
>31),
> 	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
>+	/* The whole SampleGroup, MINOR_VERSION to
>ENGINEERING_VERSION */
>+	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
> };
>
> /* BMG G21 and G31 PUNIT rev3:
>BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
>@@ -836,10 +840,14 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_FAN1_PWM]			=3D XE_PMT_SAMPLE(11, 16, 0,
>15),
> 	[XE_PMT_FAN2_PWM]			=3D XE_PMT_SAMPLE(11, 16, 16,
>31),
> 	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
>+	/* The whole SampleGroup, MINOR_VERSION to
>ENGINEERING_VERSION */
>+	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
> };
>
> /* CRI PUNIT rev0 and rev1:
>CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
> static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] =3D
>{
>+	/* The whole SampleGroup, MINOR_VERSION to
>ENGINEERING_VERSION */
>+	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
> };
>
> static const struct {
>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>index 9f5c0783f1ea..8b87ec959a0e 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.h
>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>@@ -15,6 +15,7 @@ struct xe_device;
>  * @XE_PMT_FAN1_PWM: PWM of fan 1
>  * @XE_PMT_FAN2_PWM: PWM of fan 2
>  * @XE_PMT_FAN3_PWM: PWM of fan 3
>+ * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct
>xe_pcode_version
>  * @XE_PMT_SAMPLE_COUNT: number of samples
>  *
>  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
>@@ -27,6 +28,7 @@ enum xe_pmt_sample {
> 	XE_PMT_FAN1_PWM,
> 	XE_PMT_FAN2_PWM,
> 	XE_PMT_FAN3_PWM,
>+	XE_PMT_PUNIT_VERSION,
> 	XE_PMT_SAMPLE_COUNT,
> };
>
>--
>2.56.0

