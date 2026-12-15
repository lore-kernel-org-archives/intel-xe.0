Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30F2606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 09:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yj8uEYnI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A76610FCC5;
	Tue, 15 Dec 2026 09:23:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C749810FCC5;
 Tue, 15 Dec 2026 09:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797326587; x=1828862587;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=OMnxMhXGoyZAHtTOuUAe7+zQ0HJ2gYkFwnAZuCmGFSU=;
 b=Yj8uEYnIU4QcJ95SuxRwcegsBL0/T+fOp54sRnMPQGztznu9m0YVGN7Y
 9uXPrMCfTakqgSzMfJSTLvA/4sjBUMSUnqmrMJTRD3Kpq+FGdYzXwMnwC
 7rsOiDbCgRGAv2bGMZVoUbLccK+Y2/9jSWUjkPKgD7zRLKudTql/YT28p
 mRHBtoT8ttLXkA7q62v1B8jjA3vqXCsBggNdbmG0BiyIvOI64CQZhU8VA
 X8UwIkBNtdmqWS+8RfI0vbeLfU7BHUVPAXI8g1oLveb95h+MP4wjatGVV
 YK0qAOU/FPLo3K1gxpFaAenfDho1co/hIYebVQRrhp8I8Sudh7F1z9fzO A==;
X-CSE-ConnectionGUID: T9vCYZRxSfK9EhK+pcfyfg==
X-CSE-MsgGUID: LaxlYTxwQr2yQpDYl9VxaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6387119"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6387119"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:23:07 -0800
X-CSE-ConnectionGUID: gI5iIAqqSJ+/je3Vc0OIyA==
X-CSE-MsgGUID: JcbwC+fjRcibXrpCDuk/5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17550813"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:23:07 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:23:05 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 01:23:05 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.56) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:23:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zTuu/YPnsBvSmZzDQubUxL9ri6teMnGHqGl0qnUv3iRIOX/KKYILIMK2Pjpzp7UKo3HaUzgS6BbcvT8iZOkBs87w74FIVnd1FmBZfVYnOti8GmMTmRezVjLEwrHxodv8ovFqkqwac9GNBZ2vFUZd9ozvU20VaDrGDvdqCgELU45awE80+JoU/iJsclnTI1AtK0U6xf5Zj4PUCFSlrUHC4NK33yGXaI+1vQQh3CqrYKNy0gFikf8QHVmcean0cgKYDy4jtqM6zvWyVWNEWfxhJ9Pb7Ppb/madJ+df7sbb+pBSf8jg3DuXGsgGKnhv7Vr4mlVCOhU1DsSUrbFnt4WyAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OMnxMhXGoyZAHtTOuUAe7+zQ0HJ2gYkFwnAZuCmGFSU=;
 b=QrwGHXf+gmgQ/ilb6jV0ZNQEK0Zd6wFAgysXHc2ycaq5q+MOf6e2lLTAWNnLH7duvCWKZFXFBTDNTQ4j+3mZIl3Bw9//UTf0fm6LgrbjoRPcLcgq3uXJlIX7GCq9OrTi/kzASLuMHjmgDOkSwwuv0GfgutHMwludeEY0F/7ptuIkzjy+u5TfSb0lfX/o/mqzjBdwpaU1ym/NaAHj78lN6oNJTqaA6J/sl5JO4uF0j8GqI3RCRDuFtfMl0yd9rj6kjwx+v8g8KRJm2shU4lZPhz0YJuWGswBoLLzQllUYym0evEQPWMoPosd2j2OsfcYsfhVAzvSMinMFNzImklPbRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by DS6PR11MB622039.namprd11.prod.outlook.com
 (2603:10b6:8:52b::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 09:22:57 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Tue, 15 Dec 2026
 09:22:57 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: Jani Nikula <jani.nikula@linux.intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>, "Shankar, Uma"
 <uma.shankar@intel.com>
Subject: RE: [PATCH v10 00/18] drm/i915/display: Sync tiled displays with
 pipelock
Thread-Topic: [PATCH v10 00/18] drm/i915/display: Sync tiled displays with
 pipelock
Thread-Index: AQHdjEOuNnPPE1PHPEmtXyjsVPKSDbddv3CAgAATjcA=
Date: Tue, 15 Dec 2026 09:22:57 +0000
Message-ID: <DS4PPFE901A304F9CFDEA70D9B06C2A90FCE35F2@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <2fc1e1e05e80c79931d07d9d3a3a6d81950a614d@intel.com>
In-Reply-To: <2fc1e1e05e80c79931d07d9d3a3a6d81950a614d@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|DS6PR11MB622039:EE_
x-ms-office365-filtering-correlation-id: b87fa862-31a2-45e0-6221-08df5a8d0173
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261009223027099003|261009221227099003|261022075727099003|261021121427099003|6133799003|4143699003|11063799006;
x-microsoft-antispam-message-info: 4adsAowWoz0WvtfGmIRiG6I7CsFVlaw9aBzpV49JnFrNnrtJVM6vgJE+kBGvLwG3LB+F5JACDmZ+WSO2tUGZfNZELO5Igt3iwntfpEcmT4sjzlrU3jPNhcRJel4k3zcVBkvOW52WIkZ10sNot2EFqQJwCGIUMlyQa4OSR6X9dQhIPps6iKfxuJB7jBw9FjuJwYzqNLerGFR1foynJ106WIOUB+717yHLdC+fwYXkbizIzYveeVlLoir4NiVtl2tjE9gaGvG7X8WOTimE9iSFbxzQvRvAUQcQ2iSFgGNRXfXPxUEG8ons+CVugpUhy2UKPSIfjz1J+A6Ba6abvhMch4kYozLjBqY6AafWYIXldI5cgigp0WY+t2zOXRvXhR5FPW6ObJeOY695l3AwpgC90n1lDunl9SdXUi9mgM1LW2+5Ud4jZX8EMTShecOrA+ulEt4lQp7i81ls2xUa+tv4UIzVmEQNZNEdY6/1PEahB2SNgngvS8uP5hNml3xjx8n3AZZSHmuve5dirstyQug2TzmvTvrXxtyPi3MNnoVstvaDO5pEWS3gr+ViC7m+A3o2xtA59GYHwDJeA2f8B+/UVCvRsyYKcrdMiKDNsHNaxBbYH3SZCCmTrK7meEcBT8N28E+YY9nJwIM5m8eY+qaCNSdAx7fZSz/WjzdPuqeUvMk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261009223027099003)(261009221227099003)(261022075727099003)(261021121427099003)(6133799003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?qx2Z7iMAcWiPqp5AN1TlEsmWGoCdAZUaKuL5VlzWvJ4wN5EE3Cfbd4ZHj6go?=
 =?us-ascii?Q?cRs6YjnKeZEuXE7KIjwmJApp/6VxkvVgxgt1fTXOjyaAekDZTuvV8oIEslDR?=
 =?us-ascii?Q?unRPM0rmFl8n7UXKWvOwQakGOWS3qQyePbVPtCU9oi0eYnEMTjgbZHVjnB5j?=
 =?us-ascii?Q?7pr877OowbDlKLAomZd7vdu3Tcd6xWe/EQ3zS53JDwLdbGT/Llh4wG/U3oDW?=
 =?us-ascii?Q?z8S3oNEtV84Pm0glyW4+TxLeG3KJ/qdRZgnprGkaWDciZNQIEzIXTy9fVAf3?=
 =?us-ascii?Q?5IcLnkmq8A0f8qRH4F6PXFQtvk3xZMwk6vVTu2jHMsVmGJiZGywwxY7ACrkh?=
 =?us-ascii?Q?6pOhyG6Lz497KzGPN+eNMqLAe2o3IBBqH5Dcrn/r/3sdSgPxuWOJYNRbRtEv?=
 =?us-ascii?Q?rFqBvUTg0jVyO6vjArVnyMn8VMT0PCdcNhJ/l191eUIfnnZloxx+tqQ0V9dx?=
 =?us-ascii?Q?s/GqWxbJYYFxNsjW1nqhjDzfkROxI+wreUIwxWUpUpUAj4vMEg5Nn6eDyeLY?=
 =?us-ascii?Q?1CLIIXEzTo9arscJqOhIsgu3ld8IIy7HI70TOEVgUzh40Uya6lU2xiQU9TaN?=
 =?us-ascii?Q?Pbu9DNOyxTsENMVqa1/++uqpftyqdRs1wF+lKbgz1Hd5nMt17NpRhJtZlDFP?=
 =?us-ascii?Q?sS7FISVhDNX0E2IWZGCkMu6CNvd4YHVP812Mq3fmtiB3ZUliuNicW1WU+pQa?=
 =?us-ascii?Q?NN7o9tFmoocs1dEbS7HZf+tJiqGMRz7dIuC9zxnRpKj46B20HDFQK8QGe0kS?=
 =?us-ascii?Q?WucgkSjC3xKgyMTkgwVZYI17sXzNdWdeOoiSdOamczHu0jpp7D0AyfZJmCTG?=
 =?us-ascii?Q?wYqtAMz3dmQmxZwh7Aua9MCfNdSN1QnlbU24Gypbe7OOKd5K8C5RVxDodf8z?=
 =?us-ascii?Q?yGrBjE7uJpmHxTZ7khG0ZJZe+EFqYpUcxPbPhyNIMq5ndveK1Wah8ZyJNZJx?=
 =?us-ascii?Q?rd89ux1MqueNiy+38EEbb3iZk8sssmZ2VtVGHO1DjjMA7Nlj2SzasOfSDBz6?=
 =?us-ascii?Q?NgLBSJKb9J2qh5ze0tQdLHWKvxwl78JHgGp4Y1nnAu+7Wyq2hF8cwPUASDXB?=
 =?us-ascii?Q?mDbIm6ziSUIEmXQIil9KgbqjaXRJ1O0RrZfGvHvIoYG6HsFt9jw32XzmR2Bk?=
 =?us-ascii?Q?96REL+apk3CmiogFITVO2nwvXz6MVdfrxwEpCq/W86R1rG5VOoT7hG8Qq+8t?=
 =?us-ascii?Q?SJ5XEoC+/WlDjNNtCO7JMdAzdW8XYPXqJINVM5v6qLX4YFHeVADIoh5jakr2?=
 =?us-ascii?Q?UCiQ75jwhE4SeMvrb/vq/rOJ8ikebwDoXcpJKioKSx3mHUXPDxxB/+IakjC8?=
 =?us-ascii?Q?NxmLhpY879K3CcGQ5rKR++DoEfwhUmb6YjUnNzRl+1uQu2t24pnd0pJ6dRk0?=
 =?us-ascii?Q?ufn2B9foG/+HwmIVOd9GTxTBWmnxWRpqV7q097SusCWqRfHbIyL3N7ErhQc1?=
 =?us-ascii?Q?on/v024wEuQsQG1VltyN75jH1lJi7GPXrZ9N6Aw9eyeVjgXeUT+6UFb1p8gV?=
 =?us-ascii?Q?C8FTojEUjTEooZUDq7PsHDEx6DOYvY3R3xr7GIWVOSW2BXsu3Um/2st0klUh?=
 =?us-ascii?Q?3lOOHkuWivUwv2aNE/Bv4F0m6xxOeRJGbYvAr3lM/mDcwZTR7Uucmf7eo1cT?=
 =?us-ascii?Q?RL/UqTL6HCpeGD39DK5mXzMXmSSt/OAFsYW2jlXA9wFTNwI/9frsw/QK3Dej?=
 =?us-ascii?Q?oPNqpahiEYYw9RsqjXqjHf0ioWq2/cEUvgfjufNYI+ck6KhNP/PpVYRXicrv?=
 =?us-ascii?Q?5OpQZ9kbYA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: EZNsYmQa9L2l8QwmDEkXtOfq2LWSlzSirqXWfgKP/Do1ZG488gCpOZs68rr4fyNIA40bB1aogVK4PrPRo1lYOL9qzcZ1PfGFJEzrNyA23JU2vLfP3+jbmYnqLxN75i1EMwb0DPYSp/qkYjFgyyHbKhXnm+HD8kV39Q0ZE9NWDgtjdUwFs7YZUW27fMYosJn/f1I99FlyQMcmFEcrHs/M8X8n0mkStTzM6JgidKQmqpJ/bISYun+VmI7XLFv+VF2CKoEdilZyRES7ivWgP0SC4uIe/a12p4WTs+LORqYuIcgvygq5dFERpFmDErzC+73ZuThheZ5NB0FEyqH5N3sRsQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b87fa862-31a2-45e0-6221-08df5a8d0173
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 09:22:57.0929 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: d5S5Skfi6rpIUmctsfRh1BMG3vlKI7m+Hdtd3ZM16sw0SSpnLVTsqsXkl/W0JkCIC4H1P/msEz9IkvIeyArtIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB622039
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Jani Nikula <jani.nikula@linux.intel.com>
> Sent: 15 December 2026 13:42
> To: Kandpal, Suraj <suraj.kandpal@intel.com>; intel-gfx@lists.freedesktop=
.org;
> intel-xe@lists.freedesktop.org
> Cc: Nautiyal, Ankit K <ankit.k.nautiyal@intel.com>; Kandpal, Suraj
> <suraj.kandpal@intel.com>; Shankar, Uma <uma.shankar@intel.com>
> Subject: Re: [PATCH v10 00/18] drm/i915/display: Sync tiled displays with
> pipelock
>=20
> On Tue, 15 Dec 2026, Suraj Kandpal <suraj.kandpal@intel.com> wrote:
> > Port sync is deprecated from Xe3p onwards and replaced by pipelock, so
> > the tiles of a DP tiled display currently run unsynchronized on NVL.
> > This series syncs them with pipelock instead.
>=20
> Did you not see [1]?
>=20
> Daily resends are still not useful. Let people actually review the series=
 before
> posting new versions. Make sure the new versions are actually ready for
> merging instead of wishful thinking.
>=20
> If a patch series reaches v5 or so, you're doing it wrong.
>=20
>=20
> BR,
> Jani.
>=20
>=20
> [1]
> https://lore.kernel.org/r/b365b2a9c713892f74aacbf12e9a62e4ad565ef8@inte
> l.com


Seems like I ended up missing this comments sure will give enough time in b=
etween the revisions

Regards,
Suraj Kandpal
>=20
>=20
> >
> > The port sync topology is reused, renamed to primary/secondary. With
> > pipelock the secondary is set up as a local genlock secondary of the
> > primary in TRANS_DDI_FUNC_CTL2, the primary is enabled before its
> > secondaries, and the DP link is no longer held in idle. The tiles need
> > the same PLL, timings and SDPs, SSC, PSR and CMRR are kept off on
> > them, and the guardband is raised to the largest one in the group. A
> > link training fallback on one tile is applied to all of them, so they
> > stay in sync.
> >
> > Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> >
> > Suraj Kandpal (18):
> >   drm/i915/display: Rename port sync master/slave to primary/secondary
> >   drm/i915/display: Add HAS_PIPELOCK()
> >   drm/i915/display: Add pipelock bits to TRANS_DDI_FUNC_CTL2
> >   drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
> >   drm/i915/ddi: Don't hold the DP link in idle with pipelock
> >   drm/i915/display: Enable the pipelock primary before its secondaries
> >   drm/i915/display: Read out and verify pipelock state
> >   drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles
> >   drm/i915/pipelock: Document pipelock
> >   drm/i915/display: Add HAS_PORT_SYNC()
> >   drm/i915/ddi: Rename the port sync transcoders to transcoder_mask
> >   drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked
> >     CRTCs
> >   drm/i915/pipelock: Compute pipelock groups for DP tiled displays
> >   drm/i915/pipelock: Allow pipelock on Type-C ports
> >   drm/i915/vrr: Split out setting the guardband
> >   drm/i915/pipelock: Equalize the guardband across a pipelock group
> >   drm/i915/dp: Apply link training fallback to the whole tile group
> >   drm/i915/display: Show transcoder sync state in i915_display_info
> >
> >  Documentation/gpu/intel-display/index.rst     |   1 +
> >  Documentation/gpu/intel-display/pipelock.rst  |   8 +
> >  drivers/gpu/drm/i915/Makefile                 |   1 +
> >  drivers/gpu/drm/i915/display/intel_alpm.c     |   2 +
> >  drivers/gpu/drm/i915/display/intel_crtc.c     |   2 +-
> >  .../drm/i915/display/intel_crtc_state_dump.c  |  12 +-
> >  drivers/gpu/drm/i915/display/intel_ddi.c      | 168 +++++++++----
> >  drivers/gpu/drm/i915/display/intel_display.c  |  60 +++--
> >  drivers/gpu/drm/i915/display/intel_display.h  |   5 +-
> >  .../drm/i915/display/intel_display_debugfs.c  |  22 ++
> >  .../drm/i915/display/intel_display_device.h   |   2 +
> >  .../gpu/drm/i915/display/intel_display_regs.h |   6 +
> >  .../drm/i915/display/intel_display_types.h    |  18 +-
> >  drivers/gpu/drm/i915/display/intel_dp.c       |   6 +-
> >  .../drm/i915/display/intel_dp_link_training.c | 112 ++++++++-
> >  .../drm/i915/display/intel_dp_link_training.h |   1 +
> >  drivers/gpu/drm/i915/display/intel_lt_phy.c   |   5 +
> >  .../drm/i915/display/intel_modeset_setup.c    |  57 ++---
> >  drivers/gpu/drm/i915/display/intel_pipelock.c | 224
> > ++++++++++++++++++  drivers/gpu/drm/i915/display/intel_pipelock.h |  25
> ++
> >  drivers/gpu/drm/i915/display/intel_psr.c      |  11 +
> >  drivers/gpu/drm/i915/display/intel_tc.c       |  23 ++
> >  drivers/gpu/drm/i915/display/intel_tc.h       |   1 +
> >  drivers/gpu/drm/i915/display/intel_vrr.c      |  42 +++-
> >  drivers/gpu/drm/i915/display/intel_vrr.h      |   1 +
> >  drivers/gpu/drm/xe/Makefile                   |   1 +
> >  26 files changed, 686 insertions(+), 130 deletions(-)  create mode
> > 100644 Documentation/gpu/intel-display/pipelock.rst
> >  create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.c
> >  create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.h
>=20
> --
> Jani Nikula, Intel
