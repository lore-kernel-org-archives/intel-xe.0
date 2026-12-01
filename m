Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30204606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 15:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxRlbm3x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C5A210E3DB;
	Tue,  1 Dec 2026 15:54:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4007C10E3DB
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 15:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140473; x=1827676473;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=SsuVE5FqZ/9pn8+0eNn9wgz9R6nMnsLjs5/Jj6Fr3fY=;
 b=fxRlbm3x2l1FlSNvmvILAlk5r+DksBSCUq8vR6U39n0Jo8u+fhVHCmJN
 9976au7SmMxfUpi1gZ9VeHeshJqWwuot80b1ZUU3wTcTzdY2zOBvBi9au
 LfdCved6e+iG/9WG6au0iNuUOCsnOESCuSTHemXZU5bWpODAHxxg/HNXR
 jRFqZcKEuGpp/diMPoFDDM3Q7FgDhRqX64472pAIy/dJnqlPf+hoJmEyA
 ibuzvMbL50xPDGo0tPIWxEr1SyGMvRhVNdg8hBLuMgoasyVcv6gHJOPAN
 DQfBYG8ZKdC0+FWIlXmrqmAjZRNDB4cgb8Ma74iHDJmGi78/IQaEegJ5e g==;
X-CSE-ConnectionGUID: KlLJWHzMT72XKb7K3FkcLw==
X-CSE-MsgGUID: Un/mawkWS0O5NOU2hz1e8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4935116"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4935116"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:54:25 -0800
X-CSE-ConnectionGUID: YIcnHcQWTne5iPgnr484cg==
X-CSE-MsgGUID: NBKjz61uQ7u7TQqkEOpwwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13598686"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:54:25 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 07:54:24 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 07:54:24 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.56)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 07:54:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QNdzISQVaVgwL7vtdgnoQaNxyO/Pj0RhY8Z2gjBJAI0hqTHU8xW1NaeSEXmxR+x+96Y5Y5K4DHE/ujieI4LCZtJBclgYc6+vt5D8n5eCqE5TbKTk5w9IlNVvXHM9HZgcEGVk4f9Uh5hs49Z8DaSIM6E8ggXDU6kjhEXag6KpjYFD16FgmRN0BP6Nm0VsEC26lbIVdZsgNEwDJ2FJB2YH+S4hDu3vFBwCOVAvtsnGeq+Wb9srvqR0K0SIqnrl3Q+j6m5HvP6SCnAsSoiYD/W+FQn3KLBeG16NDjNbLm2ovkjNFbrMLpeKIJixVZAzJxNvZVrS+lBVATctAdzhc2Zy0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SsuVE5FqZ/9pn8+0eNn9wgz9R6nMnsLjs5/Jj6Fr3fY=;
 b=S0CnQi685ofcPMmIo1xs5pLWq57OqNOMNQRBDUOKc5q0uuv8qbTMMcXJV0LmI7cvI7VJaoucY1Dj3cs27v27DxqMMPvkR/v2DGlLYdjuW0nWwqZ8u9hEE+ssRmyf5BvAMyNOGNKOezEAdEAJTLhAj98E7H4RoDLnZhUzkuiOcbAU7bAbXBY3qpKI49FwEk67muLIIvy64YAe6uP+suhIeljd5RGUzYU2M2dix92d9ly7tS3/aGgwa2f00aSV84BkQutfks772r4smR+V+FGFO0yBpiyX0HBHvyJUotE1vDOgdgdsR2YMKXB15YO6vfrPksCcqobfaxzBxNJZ/Neh0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 (2603:10b6:610:408::12) by IA4PR11MB9251.namprd11.prod.outlook.com
 (2603:10b6:208:56f::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 15:54:13 +0000
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd]) by CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:54:13 +0000
From: "Gupta, Anshuman" <anshuman.gupta@intel.com>
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Jadav, Raag"
 <raag.jadav@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>, "Koujalagi,
 Mallesh" <mallesh.koujalagi@intel.com>, "Iddamsetty, Aravind"
 <aravind.iddamsetty@intel.com>, "heikki.krogerus@linux.intel.com"
 <heikki.krogerus@linux.intel.com>, "Ghimiray, Himal Prasad"
 <himal.prasad.ghimiray@intel.com>
Subject: RE: [PATCH v2 4/5] drm/xe/i2c: Expose AMC alert reason through sysfs
Thread-Topic: [PATCH v2 4/5] drm/xe/i2c: Expose AMC alert reason through sysfs
Thread-Index: AQHdgXP3wDTU+M3HtEqmI8HGiXohNbdIVOoA
Date: Tue, 1 Dec 2026 15:54:13 +0000
Message-ID: <CHBPR11MB25074791CC7AFAF39AC5FE798F954D2@CHBPR11MB250747.namprd11.prod.outlook.com>
References: <20261201091109.1343470-7-badal.nilawar@intel.com>
 <20261201091109.1343470-11-badal.nilawar@intel.com>
In-Reply-To: <20261201091109.1343470-11-badal.nilawar@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHBPR11MB250747:EE_|IA4PR11MB9251:EE_
x-ms-office365-filtering-correlation-id: ce2d645b-825f-4ec0-c495-08df4fc35889
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|4143699003|6133799003|18002099003|22082099003|11063799006|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021123027099003|261022113327099003|261021121427099003|261022105027099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: h6uzwXT4QpK8mDAkyJpLdmtmS27VJoUY4ZFeMlgnAWnkYckDdD7bWYvZQZBtXXN/sQzKvNle1ZRbWN6frm7NkvS9P30AWC5cpozUYSRHrL5dYYw26GG3f6ef8Z7zfwvsdJVOJH7rg9+QN1NY+OR8xJZ8HwiPAV7gftlpEsszvheMMBRuzowP2dw735f4VFMEammeYgHN1bC94putwfPVMIYg8Zasf+Vl6/T5dJBvR2pr64wFLtcQqgCEL3vF/46IVRwHkQ+lqziApm96eWS+ApXjNNBebzj8mb9Wlh8F506ro3QaH29AkKqDpPhvQLI5jLX/szr1zTbZ8x12zP4Jdng4Zhyfz3EuwEOiqyIIPG4+j7PDFEdSyu1HWQ8FQVfNUFp+Txhtf+LA2mZR7sAq+ACbCPF0Su/vXZHbHs7yhnoAGgqR3mWkB9y3pqU4C6L5JuVCI0q5AlkXuxoziw62RRlMAOPMXu/ZBPc4xZgJw2Q7CvHWl3tYWBlfYANyj6QeE35xq82A/x4lkpl54dP9AJW0gkd4tSx2SDzSrc/4uVZ1/OP7OqzZYT2BZffikAUhUKEVqE+2iMJDLSYMzMA36fSBZkY2JpKUwZrcv/OrMdx/Y5/EDsCWoMRaCrlcy1JUu3vcawP3yOowKUqxK12Y+jszrPzVDwD+Dro4d9Z8s5yyzICoEgMgnK9ocXjBr6UXPMteNWefz2MtS2z9/GQ+ZlEUaBWAQTu3MPY44wbgpnw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHBPR11MB250747.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(6133799003)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022113327099003)(261021121427099003)(261022105027099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Xavh69c+ZbQ+4lODljuSE22A04msRvZlLI7QUOeCdnRqo+KbSzrHGh9AGHIv?=
 =?us-ascii?Q?4eeAkSr9Aw6QxNgud8w4CenfAWExve/21ccN9YhALF1KnndMjlFDv2neODcs?=
 =?us-ascii?Q?i3r9gWkKRLhm4KWYhPbkWnGAApaCrt3HiwP0IMOp/ufVuNvlnL3/Y+5mpgql?=
 =?us-ascii?Q?wwttWNLwCGUEZ5/1/m2l1Njmy/Ar5NEPv1crsFWL9h9gZFO2URJz1qIfi/BZ?=
 =?us-ascii?Q?0/vRVJH7K+egIEYJe2Wpo51S8Jt76noi4bxZKL0ddSIYOt8XR1YG9QkB7gTH?=
 =?us-ascii?Q?FJIJUGTmMVssTSjJK+11SdE2oXSsFa2VRxMCwoC2jwRJZGJH5CUa+KdfAWlH?=
 =?us-ascii?Q?sPIWQpXEM4prm9q/vU+g+ErdcKpfydG6ALZAHgYgGRpK/YqskIzQEiZFjTAm?=
 =?us-ascii?Q?yqC86jwN6hCmoIjkAEgE1Xf0W6XJ/cFymkPf8lmSIlyVEN4zSBIN+kVp7fC7?=
 =?us-ascii?Q?tfhijl+vN1DHqahFicHJOXuCqYtjM0xaXV1oAPhC6a6RvHL73AuALG+inivP?=
 =?us-ascii?Q?IDAu4luFJZ4Tvvf8CWPQPGmjSoELWbqUWtAOk+Oo6BfhroQgifhAbDx6taEB?=
 =?us-ascii?Q?G6WFJYusHr4wRKzrWBrGu4JGlpTI02pQzPYN9j4dkQ5IAL6JXJzRnfW/CcOU?=
 =?us-ascii?Q?+vNR5Ao0Pj1r+nI0h+rPBLzuHhzpAWquYB+0JcqeVVBqB9wkI2WEv0bpJcJT?=
 =?us-ascii?Q?TmJ9KL1OaxYfEHwEGIbNuQx4HAmpXXC+WjiFnRKVt/nvPeC/wQzv2hTgB0Ve?=
 =?us-ascii?Q?aLs28LoGd+hXv4bXRyiyv+RKzAuVdQnKH30cf0VwIgRE6cmD8TjfJ41ibXK8?=
 =?us-ascii?Q?Xj0n6RMScsVevsMMIBWJEZ7zNNlfbgz7dcSLoDxWG2BnDydvWZVdZkl5Rz9B?=
 =?us-ascii?Q?vQ0zAuY+K7incjeJffIKPAsMHI7fEwf/k4PgGMTlnAnEhpCBzm4D+fGvLx5+?=
 =?us-ascii?Q?0ImwhkmQLlDeXJsQ1726Q1asbn3HawYyRkMXk7j/4Kc5CPkrbo5+kZKD8VyC?=
 =?us-ascii?Q?toZ/oTWYsr7oU7jaj9cvtttiMsNsty5ZiUfhHiYjnlSyFW36bNj2q31P2BND?=
 =?us-ascii?Q?d78NhW/wdY5VytFdnSX8qi4UC1XlaeOwf4diBhk0XzZ3qcGZ2Otr8d5UBntW?=
 =?us-ascii?Q?sy4ZJxfDKlG5OC7rMfSbpLNoBzpxCln6n5IING844LFVODQZpf0OVj8GH736?=
 =?us-ascii?Q?pF0mQh5EHXkvHrLAdXIhkY10b6rKxbjNYOIv8pjvVmYhlnN++TYNZm4xV41P?=
 =?us-ascii?Q?LVI7zvITtM/HNCR8WoH69Qk51QI81znVq8MgBTIVnj4T3rypoSbgxGKW2IKD?=
 =?us-ascii?Q?VLW0oi+52+jgQxA5Vc1ouVGnvnMVBBmZ8XZrhAlm4tXNX4gU1sh56Dw482Be?=
 =?us-ascii?Q?aygtwmJXOUpL9mFqvuMwR07sAwK+k6NRQZP08BPMiZUor8z+eW8aB6WDuEmT?=
 =?us-ascii?Q?Ddzao2KcA6GYcXAQ2VnzTEqimEoWhtIYXnso2+uMJh0xCz+wlmhRZIqf8cXd?=
 =?us-ascii?Q?VyjuBzl1eDqnkNCijA9IbfnExiMiytPe/XN10/4wAOkSZrT/5pqaKV77V252?=
 =?us-ascii?Q?oXUxjkY7YjhX5J2Nn4a9havB+9wJnpcxgci+R/2dqjPmn9TSzsc/50MISS56?=
 =?us-ascii?Q?/08IWe13dUSN5J/EEzRbCklCvZUl6ghYcJaLKnTnAj6ivGRqFxGpfWRJ78ua?=
 =?us-ascii?Q?ZEvB/rZ1t7MPnuLlHY0MOSc3+DRMX967HcaR7HlsCgmMPARXGQed5zl2ii7+?=
 =?us-ascii?Q?TpO6n4ltvQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: l/tWZdShitXwYCzrPXmrCjKicD7faCUXmkQSBy/6v0w7s0ZbmvqU8GS6CMVYYRtwS8Oc2kbgx95s54eofNecMaAqk62oOr+ROWu2Rg3OcuWd5ihXmPkIbq76llMmToofPJYDs7wTkXvUuoSfZjcNOS3u8cP+iktkWK6ofiBKV74/Yir5pedm5DKd5opkNmDkWPQyomnRcjLT0ytHCibXapyYnaZTv0Ksq8Y2HyBVE85OWdOjCtmhDQnMo+yKavDSMuKWQCjHdq41MLa9Uq6g90UHpzJpnNeclRxUUfTGZqZQg38WjRNLcbCRXlL1SReOrilBHhUgVj6xPHuzIHYGGQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHBPR11MB250747.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce2d645b-825f-4ec0-c495-08df4fc35889
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 15:54:13.2249 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GFpC16UWAtYBzxSWWkUln6qC+EYpbRNc1hnZnaQzp8LjcQ1XBSvtuqROLkixD58GzseMYTwBghJkfXvnG3QKX2cqp3xCL1gHkRjWR+JSPCs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9251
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
> From: Nilawar, Badal <badal.nilawar@intel.com>
> Sent: Tuesday, December 1, 2026 2:41 PM
> To: intel-xe@lists.freedesktop.org
> Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Vivi, Rodrigo
> <rodrigo.vivi@intel.com>; Jadav, Raag <raag.jadav@intel.com>; Tauro, Rian=
a
> <riana.tauro@intel.com>; Koujalagi, Mallesh <mallesh.koujalagi@intel.com>=
;
> Iddamsetty, Aravind <aravind.iddamsetty@intel.com>;
> heikki.krogerus@linux.intel.com; Ghimiray, Himal Prasad
> <himal.prasad.ghimiray@intel.com>
> Subject: [PATCH v2 4/5] drm/xe/i2c: Expose AMC alert reason through sysfs
>=20
> AMC raises an SMBus alert before a power-removal or power-cycle operation=
.
> The xe driver uses the alert reason to select a recovery method.
>=20
> Expose the reason in a read-only sysfs attribute so userspace can identif=
y the
> appropriate recovery action.
>=20
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> ---
> v2:
>   - Correct the documented sysfs attribute name (Sashiko)
>   - Ensure the alert reason is visible before publishing the
>     alert-seen state (Sashiko)
> ---
>  .../ABI/testing/sysfs-driver-intel-xe-amc     | 24 +++++++
>  drivers/gpu/drm/xe/xe_amc.c                   | 67 ++++++++++++++++++-
>  2 files changed, 89 insertions(+), 2 deletions(-)  create mode 100644
> Documentation/ABI/testing/sysfs-driver-intel-xe-amc
>=20
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
> b/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
> new file mode 100644
> index 000000000000..385b6519a1ca
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
> @@ -0,0 +1,24 @@
> +What:		/sys/bus/pci/drivers/xe/.../amc_alert_reason
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		This file exposes the reason for the most recent Add-In
> +		Management Controller (AMC) alert on supported Intel Xe
> platforms.
> +
> +		An AMC alert is delivered via an SMBus interrupt. The device
> may
> +		be wedged; the required recovery method depends on the
> alert.
> +		The attribute is read-only and available to all users.
> +
> +		Read returns a single line containing one of the following
> +		alert reasons:
> +
> +			"none"
> +				No AMC alert has been received
> +			"unknown"
> +				AMC alert received but with unknown reason
> +			"Firmware Download"
> +			"Thermal Trip"
> +			"OOB Request"
> +			"OOB Reset"
> +			"Catastrophic"
> diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
> index 613f5434d7d8..f23abee5eb5c 100644
> --- a/drivers/gpu/drm/xe/xe_amc.c
> +++ b/drivers/gpu/drm/xe/xe_amc.c
> @@ -50,6 +50,7 @@ enum xe_amc_alert {
>  };
>=20
>  static const char * const amc_alert[] =3D {
> +	[AMC_ALERT_UNKNOWN]		=3D "unknown",
>  	[AMC_ALERT_FW_DOWNLOAD]		=3D "Firmware Download",
>  	[AMC_ALERT_THERMAL_TRIP]	=3D "Thermal Trip",
>  	[AMC_ALERT_OOB_REQUEST]		=3D "OOB Request",
> @@ -60,6 +61,8 @@ static const char * const amc_alert[] =3D {  struct xe_=
amc {
>  	struct xe_i2c *i2c;
>  	struct work_struct work;
> +	enum xe_amc_alert alert_reason;
> +	bool alert_seen;
>  };
>=20
>  struct amc_header {
> @@ -108,6 +111,51 @@ static const struct amc_request
> amc_get_alert_reason =3D {
>  	},
>  };
>=20
> +/**
> + * DOC: AMC Alert Reason
> + *
> + * Expose the most recent AMC alert reason through device sysfs.
> + *
> + * See Documentation/ABI/testing/sysfs-driver-intel-xe-amc for the ABI
> + * specification.
> + */
> +
> +static enum xe_amc_alert amc_alert_reason(struct xe_amc *amc) {
> +	return READ_ONCE(amc->alert_reason);
> +}
> +
> +static ssize_t amc_alert_reason_show(struct device *dev,
> +				     struct device_attribute *attr, char *buf) {
> +	struct xe_device *xe =3D pdev_to_xe_device(to_pci_dev(dev));
> +	struct xe_amc *amc =3D xe->i2c->amc;
> +	enum xe_amc_alert alert_reason;
> +
> +	/* Pairs with smp_store_release() to make alert_reason visible. */
> +	if (!smp_load_acquire(&amc->alert_seen))
> +		return sysfs_emit(buf, "none\n");
> +
> +	alert_reason =3D amc_alert_reason(amc);
> +
> +	return sysfs_emit(buf, "%s\n", amc_alert[alert_reason]); } static
> +DEVICE_ATTR_RO(amc_alert_reason);
> +
> +static void amc_remove_alert_sysfs(struct xe_i2c *i2c) {
> +	struct device *dev =3D i2c->drm_dev;
> +
> +	device_remove_file(dev, &dev_attr_amc_alert_reason); }
> +
> +static int amc_create_alert_sysfs(struct xe_i2c *i2c) {
> +	struct device *dev =3D i2c->drm_dev;
> +
> +	return device_create_file(dev, &dev_attr_amc_alert_reason); }
> +
>  static void xe_amc_work(struct work_struct *work)  {
>  	const struct amc_request *request =3D &amc_get_alert_reason; @@ -
> 162,6 +210,11 @@ static void xe_amc_work(struct work_struct *work)
>  out_reassert_interrupt:
>  	xe_mmio_rmw32(amc->i2c->mmio, I2C_CONFIG_CMD,
> PCI_COMMAND_INTX_DISABLE, 0);
>=20
> +	WRITE_ONCE(amc->alert_reason, alert_reason <
> ARRAY_SIZE(amc_alert) ?
> +		   alert_reason : AMC_ALERT_UNKNOWN);
> +	/* Publish alert_reason to readers using smp_load_acquire(). */
> +	smp_store_release(&amc->alert_seen, true);
> +
>  	switch (alert_reason) {
>  	case AMC_ALERT_FW_DOWNLOAD:
>  	case AMC_ALERT_OOB_RESET:
> @@ -175,11 +228,12 @@ static void xe_amc_work(struct work_struct *work)
>  		recovery =3D DRM_WEDGE_RECOVERY_COLD_RESET;
>  		break;
>  	default:
> -		alert_str =3D "unknown";
> +		alert_str =3D amc_alert[AMC_ALERT_UNKNOWN];
>  		break;
>  	}
>=20
>  	drm_warn(&xe->drm, "AMC Alert: %s (%u)\n", alert_str, alert_reason);
> +
>  	if (recovery)
>  		xe_wedge_declare(xe, recovery);
>=20
> @@ -194,6 +248,7 @@ void xe_amc_handle_alert(struct xe_i2c *i2c)  int
> xe_amc_init(struct xe_i2c *i2c)  {
>  	struct xe_amc *amc;
> +	int ret;
>=20
>  	amc =3D kzalloc_obj(*amc);
>  	if (!amc)
> @@ -203,13 +258,21 @@ int xe_amc_init(struct xe_i2c *i2c)
>  	i2c->amc =3D amc;
>  	amc->i2c =3D i2c;
>=20
> -	return 0;
> +	ret =3D amc_create_alert_sysfs(i2c);
> +	if (ret) {
> +		kfree(i2c->amc);
> +		i2c->amc =3D NULL;
> +	}
> +
> +	return ret;
>  }
>=20
>  void xe_amc_exit(struct xe_i2c *i2c)
>  {
>  	if (i2c->amc) {
> +		amc_remove_alert_sysfs(i2c);
>  		cancel_work_sync(&i2c->amc->work);
>  		kfree(i2c->amc);
> +		i2c->amc =3D NULL;
AFAIU above is unrelated to this patch, please add the required info about =
above change in either commit log or in version logs.
With above
Reviewed-by: Anshuman Gupta <anshuman.gupta@intel.com>=20
>  	}
>  }
> --
> 2.56.0

