Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C71C606A684
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 04:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KiEoAmGG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BF4110E1A9;
	Tue, 22 Dec 2026 04:24:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC32710E1A9;
 Tue, 22 Dec 2026 04:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797913437; x=1829449437;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=kQRTyU88gsYj74YihnoUJeakpf+QpYA/VIZ4xuufFqU=;
 b=KiEoAmGGMDOJYkh1vJKqEKeEikDVXTvxxsRF3eJMIRcuWvKx3FDqXqj6
 JfB0iDQcAPvGr1FM76r0PXia+FkuWqnTHNDmgqyQkVy6ChmDjA0vkLIjR
 4ax6XNWQ3M7mtlxB2EjNxYKvO1QbdSPvAQKo8ohIPjC/3JLJ69idCE2Dy
 +id8v4IHWHaVB+uYe+zJnOw/rajasayXGZy3V0QJ30c43QIXlypVFCNhb
 1X5vZyKhGhE96P58ghmisn3LRwTqsE5QzSbkA2Ylk1EzTop70TmQhKhxk
 Y1+Uip0T2H0utykZ94hPjHUZkO64bSoXAac5e5pdD9S2s6U/YK9k7vFvs g==;
X-CSE-ConnectionGUID: Ppk1YqhXSsiuHm7tKDyE2g==
X-CSE-MsgGUID: qAHkXRKYQHOh30rGWEwZWA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6935056"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6935056"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 20:23:56 -0800
X-CSE-ConnectionGUID: 8YyJu0oSSDuBLTiLKrhCWw==
X-CSE-MsgGUID: B8iSl9DJSnC3QAE2bFtrhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10509345"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 20:23:56 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 20:23:56 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 20:23:56 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.13) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 20:23:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZQjBsp/73EmGs59IvCh80njBxPlYAUfn3+O2mIG04EQl1WyWy5IBN0hBvck9itPFw/75RFl/LP4CwOR9Jw+oGR5pAKwhPfBTFVoC45Tc3pKBYxRCDUoBawAFE37rdFQNBteGDzGdLKf+juYL2I2uOb1LaZeKtFDnuN2iol5CoRpN56+9hJGLNRjWHF9YHKxeYdX2/qE/q1ZGKLPnu7GACc6xgU1NaY7AUF3ihrVkYovsJfPXhYwfr31ApscVHERZdhtET8ooQ2mSfBDM4jI4TqIXF6VGgP+klu7N4rJ+RY9vfwmDEBFT4cPi4oLKOeju629E1zWNqf/g1nLOjRoAjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kQRTyU88gsYj74YihnoUJeakpf+QpYA/VIZ4xuufFqU=;
 b=ITZiVVmz7rrWZXN3b/btdE6LUq7/6hBDv88a3etUIgt0XqWa+FOGGPFZ5kdyN8ubp8wVwaqq4qLZyKfclmpo7gIlSYNloaVcUfqepvGvNbCsB5Ev0iR8EXzwOInWV5fJq9UVH+LrwACD4XXYoPk/fBvDG36AzcqLIQZ7/b/iO+NJH0Ldu2KIEVIjA73eQ9Qm/buxj5Behn52/6tc1sHBJpS9QaVw1xOSWu59n2aTb+w4FXlIvmtvS9kio+JMqc72D2ILbieqEyY0cbGY1mcDt7mfcbbVxLNu0U6r/3S5GluC2G6FjWgD6qstvuN2k2xSJfqYzdG7zXszCG7zyz1hLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SJ1PR11MB6108.namprd11.prod.outlook.com
 (2603:10b6:a03:489::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:23:52 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:23:52 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: RE: [PATCH v11 00/18] drm/i915/display: Sync tiled displays with
 pipelock
Thread-Topic: [PATCH v11 00/18] drm/i915/display: Sync tiled displays with
 pipelock
Thread-Index: AQHdjsi5G6E69jOaqEiICRMmcNDFubdoerUg
Date: Tue, 22 Dec 2026 04:23:52 +0000
Message-ID: <DS4PPFE901A304F2CA7AA5EAA73074F9CF0E358A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
In-Reply-To: <20261218082039.3337621-1-suraj.kandpal@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SJ1PR11MB6108:EE_
x-ms-office365-filtering-correlation-id: 8a3297df-746e-4ab5-8644-08df5fe36259
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261021121427099003|261021123027099003|261009223027099003|10067099003|261009221227099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|11063799006|56012099006|6133799003|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info: qkvXuz4FoUWhmyv7T5v3x3JIxrA+ugFGzM/31QLM/5WBoif/SP+AfAehBG0sZOKNvpX6mcQIeuYMGkcHQ9ZDXf9h1UXaHs2d9HDwm2AP1Wu2QW0cUTFvgwL6qkPR0V7ljnuO4NvLZjl75aRrhqPweu8wvPn5XNGm/VfbOy9Cq0nTdP23cz2HZEzPIsmB7Y/kJazfvw7CJUdGgQZzMkPp/jGDVIIZPVV0KWRRroK7RzHw9Qb6fRcJ060KQfu1G6gXGouLsO+/B2ueo+bcbsahb27O+gE4AOh9pUcgifRZtZPFQh+YORYSsQ4a66JRY/pivTZROJMRZw/Z/WFzh7NG6KxaVi87UVRHgVy4Vdi0/5joAp5sdobepoBfHFYlToDPnXmWtc8VXcgLjWmfS63MEffZQy1B25F+AW9bcorPPU1fsDrxKS5gL8628/ChSI6rF4FhuWdcFocPDFrtiXrkV7kYcBYUiBymkzNQ/Je7EhPswnRuqri53yJ2LrOgMbeE/we3D77fEto4rc8kohqLedoRqJbshNiYkaiBAcuahrvS01r+38r1zsI8jbDLGBqJ2lc3vBdCRI+u++Mp4w9FKbTFdDwEBICiblqD2yPXpFoBuHO37Hcy59slktMUphI+JyVCXgmI8eT0vWZ2wKuIhP6ZD9vWeOmZAkE9A7eb0UTrVvF2U/0Iafi92wHJsk0sjc4Z3ctzNVaGc9/aQCkEMmS1/ja+PoruxT8ghvXk/TE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003)(261009221227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(6133799003)(38070700021)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?mCbJ6ERgPf8u8660R+QYprXB12WKa0+R2yLwz0UB+iBA4aHPf3UkxCkdEZny?=
 =?us-ascii?Q?IVndlBYLlB3r1ZTE+723JRVFOWfzusmiAwniSpUBgkomaHrp8WNcQWg70HlA?=
 =?us-ascii?Q?oQ+5+q4SmUho3JPP84zwI9a0mBiHZ3Bgc3r4mlWgM+SzLHbCp0gwd2vXL1oW?=
 =?us-ascii?Q?h7vIEOWJ99Pycn9VJez7BaK8UqOF8MTfxQbWduj4ULQuvdzpCmjmPRgDV38I?=
 =?us-ascii?Q?Fr59X8EUrT01U0+NxaM4fTf9xFUNHsv/O+l+1FPqOVv4RKXHSJ+vOgtIeCo1?=
 =?us-ascii?Q?djH8zpMKOdmUNuty5eONDslefMXbWNh3iPVtA2GeLV0JdJW+JPuXN4Gj+DAY?=
 =?us-ascii?Q?HX88pHI6rZqlUx4eGTioxS3E7OSxr3nuMxgvZ3zI11fcZPPqbyai47oi9c40?=
 =?us-ascii?Q?nDrgo47tMbqFei3cEmR+xxvjfUAchJRGakqtQSRNx1CeWNP2z9nupuvNwMAP?=
 =?us-ascii?Q?rsaC074AvqgXPx8m0XePylCI9VGo4SIbUuFOLYzsTtngGbs1XMxB5CQGlzOJ?=
 =?us-ascii?Q?c6aJQMSf3a2NHO6NTPiH3jXWVbIkA4ZV5IpAF4CtrphB1R1XsZxp0iAt1d2D?=
 =?us-ascii?Q?GHb1HwvA9YjFoiferj2jIuXMYi9ZnQ7L+sZkHr0E6CTLXCi9Qiv/RtwQ6evj?=
 =?us-ascii?Q?hzndCTqZim2Pt8SPb6kym9VqmISB7cBGgQYTsakVQ3D58FTtKWyXHUgaBLSa?=
 =?us-ascii?Q?L7vbkbvtSMbpjk0DpwPNWbAi4zPNqlUkPnD/+RnJpba/3yORcfuJdvyoQ45M?=
 =?us-ascii?Q?fQCB5S8UesE/VsrLaUDWIv8/o4nF7AWK58ZiUzHGjMZ9jxeJMO9qy91e5FE+?=
 =?us-ascii?Q?NYq1oCygmTJb6lrXZgq8Rbw5bqIFcgqbi7g16ZONNgkBOU8INwh677GA2tq/?=
 =?us-ascii?Q?5mCdivTvYfKEU5M8KdTHkbkDt28i3yxcTQZ35d2yrpXwMqKvw0lGILFPF8/C?=
 =?us-ascii?Q?LvEd7bT5aOs4iGjIbRLfWQqCYo1ndCoOW7OEqZ/kql9Y5Ou8WNKt3h27hOo/?=
 =?us-ascii?Q?v7WqE90WeIi9+k70n01vDAl8MbjI6Bu5sY7PVMKoUsFRhbgwo0RLmt1sbXLY?=
 =?us-ascii?Q?hmnTWkzBAWsDnUhdtG/5wSUWcr8GyfczpcuI6IJvGURxIWChIH2eAqGgzfpe?=
 =?us-ascii?Q?KQPy4enwsSg92khImg7NpbxMsDWXa3QtzMMd/0WWAptMw8rMYyzIWw+c37Ek?=
 =?us-ascii?Q?F9UIiEkEZ6ZV+UroQdBYsiiPNHjg6r1rIooWgIkG1GegavtMQioaLfDI6mr5?=
 =?us-ascii?Q?FMPL7h6bpuUXgGkH7GzKwO1+oNSYY+b00VIm3zOIhASDMyfFFJ1F4aQRb0wn?=
 =?us-ascii?Q?gHjCwFCkC4fZU4QUS4BxXubpShLcY5G3M0bzmoevDZ2aSrO5c8+ijVSA/WDr?=
 =?us-ascii?Q?8CzMN3iuvSJhLpQhLJEsxmbh4NenMlirCekgZ5G4W01ZmMA9zns2e1iRSmFn?=
 =?us-ascii?Q?MlIJkv/v+ZPPiKtN0SreejDGs04cRmzYBW3AqrhTWicClJjxjXTQIs6WKC1p?=
 =?us-ascii?Q?bXKDKeAHGwv5eINYH489PDqSM6halVrR2l6QrTG4f50QirwUOWdwIz/pC/oe?=
 =?us-ascii?Q?fHY6TSASswKBhYIlk0ClGsL056ycKTzVwOUPvqqO8h+6PmuT/x56WH9zky6M?=
 =?us-ascii?Q?FKGeAP/DDr8TdoHaHAOpdMmVbFUpsNAFL8iFfqm3cWh0uBo0GLZOVSnbR2KC?=
 =?us-ascii?Q?NRiflC4fWgO2GGJ5Bio2RxZhE1/UW6lqhrcJxV4uh4FRFyDoIJER41J7u/is?=
 =?us-ascii?Q?LjdKPtyJfQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XG+zeqcJjSRdguZajFx3UpZpkSb97fB6Gs1TEhtxLmMdwAAEY/weGtT3LLbik7wtEes2+5SHYl+p3JBCbg9xulncQY12J2xd1Cq9HtZe7e4DHyf4o5N0GU0D+4L3yfdBxNQ+cd/9ThwcvgT2lC9fK2v731XkrD7hJJ0IiuBxAkH/2CnZK16C8roFuurFN4wPiDtzvL2Qd9Ye8QXvQCCFbWkTzyiEWJUVgvPoSLJOOBg4y+dSLsztqDBwHiG5yYH7uex4qSbRHu9fEGF6VsASXgBiu4H9j16bsARkkGk3hCPuW5dw8wvni5z4e8KBbfaVmnL9YNFDm6/vZukgPtKFAg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a3297df-746e-4ab5-8644-08df5fe36259
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 04:23:52.1636 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rW7p03Uw7HBkw2RzVdfn441n6vHk9jqvn9hz9qsMIY8XEDeyBbotNbB8asXKeJFC42rBEqZM8ccuNa9U4j3fQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6108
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Subject: [PATCH v11 00/18] drm/i915/display: Sync tiled displays with pip=
elock
>=20
> Port sync is deprecated from Xe3p onwards and replaced by pipelock, so th=
e
> tiles of a DP tiled display currently run unsynchronized on NVL.
> This series syncs them with pipelock instead.
>=20
> The port sync topology is reused, renamed to primary/secondary. With
> pipelock the secondary is set up as a local genlock secondary of the prim=
ary in
> TRANS_DDI_FUNC_CTL2, the primary is enabled before its secondaries, and
> the DP link is no longer held in idle. The tiles need the same PLL, timin=
gs and
> SDPs, SSC, PSR and CMRR are kept off on them, and the guardband is raised=
 to
> the largest one in the group. A link training fallback on one tile is app=
lied to all
> of them, so they stay in sync.
>=20
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
>=20

Thanks for all the reviews,
Pushed to drm-intel-next

Regards,
Suraj Kandpal

> Suraj Kandpal (18):
>   drm/i915/display: Rename port sync master/slave to primary/secondary
>   drm/i915/display: Add HAS_PIPELOCK()
>   drm/i915/display: Add pipelock bits to TRANS_DDI_FUNC_CTL2
>   drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
>   drm/i915/ddi: Don't hold the DP link in idle with pipelock
>   drm/i915/display: Enable the pipelock primary before its secondaries
>   drm/i915/display: Read out and verify pipelock state
>   drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles
>   drm/i915/pipelock: Document pipelock
>   drm/i915/display: Add HAS_PORT_SYNC()
>   drm/i915/ddi: Rename the port sync transcoders to transcoder_mask
>   drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked
>     CRTCs
>   drm/i915/pipelock: Compute pipelock groups for DP tiled displays
>   drm/i915/pipelock: Allow pipelock on Type-C ports
>   drm/i915/vrr: Split out setting the guardband
>   drm/i915/pipelock: Equalize the guardband across a pipelock group
>   drm/i915/dp: Apply link training fallback to the whole tile group
>   drm/i915/display: Show transcoder sync state in i915_display_info
>=20
>  Documentation/gpu/intel-display/index.rst     |   1 +
>  Documentation/gpu/intel-display/pipelock.rst  |   8 +
>  drivers/gpu/drm/i915/Makefile                 |   1 +
>  drivers/gpu/drm/i915/display/intel_alpm.c     |   2 +
>  drivers/gpu/drm/i915/display/intel_crtc.c     |   2 +-
>  .../drm/i915/display/intel_crtc_state_dump.c  |  12 +-
>  drivers/gpu/drm/i915/display/intel_ddi.c      | 171 +++++++++----
>  drivers/gpu/drm/i915/display/intel_display.c  |  60 +++--
>  drivers/gpu/drm/i915/display/intel_display.h  |   5 +-
>  .../drm/i915/display/intel_display_debugfs.c  |  22 ++
>  .../drm/i915/display/intel_display_device.h   |   2 +
>  .../gpu/drm/i915/display/intel_display_regs.h |   6 +
>  .../drm/i915/display/intel_display_types.h    |  18 +-
>  drivers/gpu/drm/i915/display/intel_dp.c       |   6 +-
>  .../drm/i915/display/intel_dp_link_training.c | 112 ++++++++-
>  .../drm/i915/display/intel_dp_link_training.h |   1 +
>  drivers/gpu/drm/i915/display/intel_lt_phy.c   |   5 +
>  .../drm/i915/display/intel_modeset_setup.c    |  57 ++---
>  drivers/gpu/drm/i915/display/intel_pipelock.c | 226 ++++++++++++++++++
> drivers/gpu/drm/i915/display/intel_pipelock.h |  25 ++
>  drivers/gpu/drm/i915/display/intel_psr.c      |  11 +
>  drivers/gpu/drm/i915/display/intel_tc.c       |  23 ++
>  drivers/gpu/drm/i915/display/intel_tc.h       |   1 +
>  drivers/gpu/drm/i915/display/intel_vrr.c      |  42 +++-
>  drivers/gpu/drm/i915/display/intel_vrr.h      |   1 +
>  drivers/gpu/drm/xe/Makefile                   |   1 +
>  26 files changed, 689 insertions(+), 132 deletions(-)  create mode 10064=
4
> Documentation/gpu/intel-display/pipelock.rst
>  create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.c
>  create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.h
>=20
> --
> 2.34.1

