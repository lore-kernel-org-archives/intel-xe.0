Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0D0606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=liWQonyz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB74B10EC97;
	Mon, 14 Dec 2026 22:38:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D121410EC97
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797287913; x=1828823913;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=/jWq1K2zD0kIJhoXCuWEk5pookGSbwA38xgI9c8RbDA=;
 b=liWQonyzgD9+jhYQuX62ag6JIuNFH3kl/tnJeq9zGcX2o3RN9+t024ZA
 JbJpLLjs9YP3bhwmdL8QmyMt54JwhjBgRj/sttmOZ8F4Tak3DyQHGGAIi
 48VE2BYYPwSZqblQH8vfdzIUL0eVKlDiLWMZf13k7bGJ47rc1X5L9QXZP
 OSaWOcMUWl8BrEkQVi885e5nQPVSdmjT2DzZDE3T+9zkXUOmBH6n9/4sf
 W7A3M9zYThyavhQJrTEZKEByGuWSJOSqdfJ8sOXpcCT9KwUt7NmvZW7PV
 viECQRDVHOnsWYnqZXjgIA4z4qwmD3HXmqpyCrdAJDZ8vt3bXh7ucKes1 A==;
X-CSE-ConnectionGUID: +K71wU/NQCG+41DXve7skg==
X-CSE-MsgGUID: 6Y/4x7OGRh6f8V484XxtKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6361609"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6361609"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:38:33 -0800
X-CSE-ConnectionGUID: fHLJYpf2S+yxe9RKh+w4FA==
X-CSE-MsgGUID: Iuc8xNEbRQOT1oT0KLq/4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16567972"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:38:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:38:33 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:38:33 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.3) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:38:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a8o3dZ5IALWxPiIBhB0wrFgbGJtlO+DrTPAVllB3DLtaaWIvr0LJkoEUlqmH1resQHP+MwQa9DZLzE6+b6Baf0grxtVtT85AEOgwp1nlcPwTbWMEvt7TILgybd+AB3fwIDJZeW/qxW6DFe29t9jsD8omO9YlMdZ8u6tgphmho1mSUElCFIYhEpqEhvcovnW5m3fn5BLllAVjJpQVaSnIeS9BWKvRZ0c4z8Vkqg531NDKvXoydqMw+g3DRKt/EMZZsHZBMhi7OXjSpoK0Pk/tZF1dFNSBTZ96K+fwkF/oNcdBJgp9bxOQcdDtYFnpVDTVYgPsJb1fWtPr25hkopd6wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/jWq1K2zD0kIJhoXCuWEk5pookGSbwA38xgI9c8RbDA=;
 b=ZB6Q/DR8bhsduS4JlycfLNs+Z+G8u0Oic14WavQrwJ8c8SQCvJb6jdRn5OZFjMZq/agKDDCCkR4+D+C1D947Q0Mi27zCj6fb+ZWLDqyGvzzEJalbfiCl7Qj2eKOov4iyyej9I9uYrAkCPbdasqLqu6JuCesmBMjK4cCT6Pd2+/Vu8WunvHMEFU6qYs5iLULZEQxdVWzxGc5nvuyW0WmIgUuG0k0GRJx3jEmtjiRCbzeprTCrwgIVhideS3fLt5hVeK/8RCVdIaF+OHZ78wN9cj5bqLTdcqt+WeSh1wSbvkX8unLp0UUUTEJ76Y+oP20+M3iuakLmJ9LkrXImoaA+tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by IA0PR11MB8420.namprd11.prod.outlook.com
 (2603:10b6:208:482::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 22:38:27 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:38:27 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 12/13] drm/xe/hwmon: Do not read the BMG energy where
 the PMT telemetry has none
Thread-Topic: [PATCH v4 12/13] drm/xe/hwmon: Do not read the BMG energy where
 the PMT telemetry has none
Thread-Index: AQHdjAoNOIY1hxPuU0GzY0TZlYBFc7ddH4aQ
Date: Mon, 14 Dec 2026 22:38:27 +0000
Message-ID: <CH3PR11MB046149EA03EA04ED3B34006FF5C1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-27-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-27-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|IA0PR11MB8420:EE_
x-ms-office365-filtering-correlation-id: fd08ec04-fc84-4ffd-12ba-08df5a32f861
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|261021121427099003|10067099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261009223027099003|4143699003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info: cutRTjH+OIWGtBInuoOzRL+wm1cIoFySNKHMvjkrZOmfTl/bL6843qangH1zIE7c7R7P1l/lI7UrxhR2VfaqZPzn49hC9Tc4Vdan16C1EQgg7PKWGGa3I39h3n6xFUq2q6LtO69BPMG3z32aDNV9gkH019OHMi3EC8SNLTm0BvX+yiPs2Teuec9CAIX3WqNrbuC0CnYjdwx8VeQfPpdRLu1V1axcbCRqvOZ/0nlDUnyr3Gn7hbdq9PAhuU1OiJpZPhws2j1Ok0P6gZXpc3L7RPwEYSMb9Fl7LDLBCpQCNP3U+IXGTCk0JtEWjLogB3P8B1Q2N6+noVB8il0gBamWM0fiKUl/1c6BvQcEp9bbzZWteSohcPt3vPtMIUorek6+EK026rq+8IIuT/C89VWi4O/m/YuQCD7oT9/l31T+ckDOfOSj0q/iffl+/BXuRpKKgA6wUc5BHdz3037LuZ3rTPKqcEjM/uqVelCweEcFzxFztLcoayYp816Pxd8yCag0WeGuHo0f0B/seRFmgf1RR92XXYt0ZfpGDv/vsvUundLZTHS6jAH+OLbZ3xFuK2RtxGsBN/7XBa3NS+Oi2VsWtw+dat4si84Oa1qC/wW57BsVJd8bOgAKN9gj+R2+7tofff7YvY4XivqoeyN4RiOcGJmcXq0Tlo4zwZFy7jQufy6pRejIrbndQSLI5knhav5/5c/7h37GNruNWE3Ai6+ZPZneowe0/9lDcHHLYD+cORg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(261021121427099003)(10067099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261009223027099003)(4143699003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ROYOrvzw9KMEm49zOv1X12knMhsHJ4VjY4lseoU07TGdIfDVeqWOfw5VRVFz?=
 =?us-ascii?Q?fc88bVmVyf5Jk1bPJJEPRa1O/QLNoAGm7LxVrZTfJ1VQzu8AlsC0EIyipSiV?=
 =?us-ascii?Q?wYlH0rNI0ghoQcTG4Vdx6RN3BNr8/S7f0jkPuFQcWGWUp1shEEMFMDP71dHo?=
 =?us-ascii?Q?ebZRvVEPToJY4Iz0/P3DjNIhfLs8hqoSqE6c5QTsw2tjr8d1/PCYTq3pvUyM?=
 =?us-ascii?Q?WlgHAdg16uYZowkshhQb8Rk3NLrDOIa5EYM9w8Ua6dCXef6Wb+Jk/sgsCUeS?=
 =?us-ascii?Q?ZEXXQ9KJHbo+TbkDlebUPB/yvUC1xATOh/sfhkd0BARWcMaigzDTQelPTEL/?=
 =?us-ascii?Q?DjQuOp+SnVCOskAGNfeAUZKuHlT9n7C5R2BuQuN1VxsXekQW/5iF0m7rzi8Z?=
 =?us-ascii?Q?uT96+RgN8XWR0+bL/YFX/kK7X5l+g9Hdy+VsD3VZmZZ3frRFpw/l0Hs9KtZA?=
 =?us-ascii?Q?xobQ9cYf/vIe4QlRWOgkXm8DIlnGFFllm1kV8agnCQ4GhDOu63xhV2LV2l74?=
 =?us-ascii?Q?rAo0cOXO0W40HlPfTHB2stfM4EtLb7uIiuyVSChWzn+1+ov/ikY63GFrMe1o?=
 =?us-ascii?Q?OZC6LyQhrXxjaOD6+EF/Vjv/kjc5b1j2ryGmL57K4ZQzld0yhjmsViaBpiN5?=
 =?us-ascii?Q?VyOcQXvMZrN+LNoIQRDGHYZ+Vil+tU53V93MZE582LgZWIOJ2FZ6IeKEvNcl?=
 =?us-ascii?Q?lvKv5K5xwof3pcVqgsnibcCNgR/igfqbT9lcLJI/XrtvI35S0ucXFhHIYM0S?=
 =?us-ascii?Q?+gocKZekzpBKda764jvMLSI5FljYPdhVTgMICo/2k1kRj7qfC/Ns21pQPCza?=
 =?us-ascii?Q?sjwItyOZooqDs5Fp/ycWt/o+yzs22O0uBe2AgK+N0BxQ2ZznVKIKVGMlzROT?=
 =?us-ascii?Q?wGy3MaEsayBHJheuOSGhVqKykBbI7xXPaEajfn2VNq/zlds+UTEUImrQhDWR?=
 =?us-ascii?Q?rDRDGV1eRyV7A4WtYRzJvMVCjp0VyKLpuI6sf8WTAKrrwTQi1CpN33ouij6m?=
 =?us-ascii?Q?K+odepGAeuGP/kBQKZ1Z0+QbbPeWyUViFIcl6goGB8/eQAfImn24IL/JmiEn?=
 =?us-ascii?Q?NqLRP6wggv3IVMnuzZIp4upeHW4JpFDrTmxTIHeYozuS7+YlbJvRPrOEl4KW?=
 =?us-ascii?Q?ggvIH9fk5dlQ9YRJYXfAcMM/lBLFexhHO+5gj5HJj3u1vgQ/Emcvh2stv940?=
 =?us-ascii?Q?Xp1Z9+JqL+oD5vB2qBUzal9vQxogPpuW9qM2hTPR9UhJP+RhQTuqPonsea0D?=
 =?us-ascii?Q?XlUfsi8gXq3uvkQo0aOBjOpiOwdgTny0AimLZW45oCgAulDGUW7GGQ+qZONu?=
 =?us-ascii?Q?vtSvDmM9BAtEbQvLLDxhAMx6eF9/9seElLsSUbBdQOSdE9UfLsJjwmEcmZWF?=
 =?us-ascii?Q?PAKHYaWgpwViVIaxXi87cCy9mYfqnKL0nVljlZVCCvAde+jUXOCBbnJwBV2Q?=
 =?us-ascii?Q?/8sL32rE8kLkdcnsOijiEVM+ww8LBvrjhcB+nSWPchkMyH/H+0N/u3RX9HAy?=
 =?us-ascii?Q?RNCemQ4oFTiBlCePb0unf3wi4cWzeWT7ZcqFRwIZhngSO77yH4BHTwG2FrTn?=
 =?us-ascii?Q?E/znjVKUzGNbQmGiLEhHM8FKwuZeQI7YXlhr4c2RNIctMP7ybWMXDfZvUUub?=
 =?us-ascii?Q?UUnmCX+/nZTAog4iInRZMYnh+lSgY6Rpt/Ud2s3/BiElkRaZUruLh9OeF47D?=
 =?us-ascii?Q?9NY1T0Ue7b/lMkQUmkRSg/fTnfRtZPUTCgmgBqNcJAMU2kJ8WYqdz+7jWeVc?=
 =?us-ascii?Q?Zuu3M2HsbQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: lgk9SCan3wpnJ7XKF8hHLPv0cBKso2Q1QCcmHHYPW4i0RLnqkn1UVgP3mkEWL44UH7SeLoVgtTtWqdWx4G9hpjrN02uMdeSP7u8BVFP1zfOASO+b38SN8nShcWZcmMYOKu7aFBwEH2aZvFpk/o6Kko73kbso4xt/1l6e1WsMNzfY3OqnI9q4IPoE0uKg5ps4KhIUlik//DnSd1TeARNdCPS0T3+diB1LEIPHldpWMEGcoPl8VYHtK48C1fWwhGtrULjzUfRMtTxlzg45LEaT/L2IW6pGRnNNBIdiT0OspjU+MOKLCzMAlEIlDpyH5fbCRb5ZMwgNUJCbuwnqA1NtaA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd08ec04-fc84-4ffd-12ba-08df5a32f861
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:38:27.1843 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: woGUaYSbN/hsAKCUzRWabssMJQAdceoF8t70M3TRJmzi82Tq739JfhehIQZv1XMBsMa60CDWXJMaX/nYkZNHeRkEdYqQ8EFmqLpznsG5uPs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB8420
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
>Subject: [PATCH v4 12/13] drm/xe/hwmon: Do not read the BMG energy
>where the PMT telemetry has none
>
>The first BMG PUNIT telemetry, GUIDs 0x1e2f8200 and 0x1e2f8300, has no
>energy samples: where the energy is read, it has ADM_FREQUENCY and other
>ADM samples. The energy attributes are only hidden there because those
>samples happen to read as 0 at probe, and would show them otherwise.
>
>Leave the energy out of the definition of that telemetry, so the energy
>read returns -ENOENT there, and do not warn about it.
>
>Behavior change: on BMG with the first PUNIT telemetry, the energy
>attributes are never shown, instead of being shown if the ADM samples
>read as other than 0 at probe. Nothing changes on the other BMG GUIDs,
>where the energy is defined.
>
>v2 (Rodrigo+LLM):
> - Log at debug level when the telemetry has no energy (Karthik).
>
>v3 (Rodrigo+LLM):
> - Add the Fixes tag (Sashiko).

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>


>Fixes: 0c5405d3aa4a ("drm/xe/hwmon: Read energy status from PMT")
>Cc: Karthik Poosa <karthik.poosa@intel.com>
>Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_hwmon.c | 6 +++++-
> drivers/gpu/drm/xe/xe_vsec.c  | 3 ---
> 2 files changed, 5 insertions(+), 4 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_hwmon.c
>b/drivers/gpu/drm/xe/xe_hwmon.c
>index 767c6b29e114..4fecb479a7e1 100644
>--- a/drivers/gpu/drm/xe/xe_hwmon.c
>+++ b/drivers/gpu/drm/xe/xe_hwmon.c
>@@ -809,7 +809,11 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon,
>int channel, long *energy)
> 					 XE_PMT_ACCUM_PACKAGE_ENERGY :
> 					 XE_PMT_ACCUM_PSYS_ENERGY,
>&pmt_val);
> 		if (ret) {
>-			drm_warn(&hwmon->xe->drm, "energy read from pmt
>failed, ret %d\n", ret);
>+			if (ret =3D=3D -ENOENT)
>+				drm_dbg(&hwmon->xe->drm, "PMT telemetry
>of the device has no energy\n");
>+			else
>+				drm_warn(&hwmon->xe->drm, "energy read
>from pmt failed, ret %d\n",
>+					 ret);
> 			*energy =3D 0;
> 			return ret;
> 		}
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index 20cc26ef7929..c6001eafefa4 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -778,9 +778,6 @@ struct xe_pmt_sample_def {
>
> /* BMG G21 and G31 PUNIT rev1:
>BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
> static const struct xe_pmt_sample_def
>bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] =3D {
>-	/* Not in this revision, which has the ADM_* samples there */
>-	[XE_PMT_ACCUM_PACKAGE_ENERGY]		=3D XE_PMT_SAMPLE(6,
>32, 0, 31),
>-	[XE_PMT_ACCUM_PSYS_ENERGY]		=3D XE_PMT_SAMPLE(6,
>32, 32, 63),
> 	[XE_PMT_FAN1_PWM]			=3D XE_PMT_SAMPLE(11, 16, 0,
>15),
> 	[XE_PMT_FAN2_PWM]			=3D XE_PMT_SAMPLE(11, 16, 16,
>31),
> 	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
>--
>2.56.0

