Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E8E606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 05:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g1m40NUt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 966CB10E0C6;
	Wed, 30 Dec 2026 05:34:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAEDB10E040;
 Wed, 30 Dec 2026 05:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798608856; x=1830144856;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=A4NgdAcnb3Qc6IUOVxNIEl74w3ylhHe09kK52dvA/1M=;
 b=g1m40NUtIdAgT0Y7+l9HYJR9WB5Ww8s3H6dMxdh6UUs339QGvwAhJxJ3
 AGbHKl/P2smMJxY+B6eKweXl5qWYLsr0Xtpab4nW5g+XE0htVtzUxKpyF
 +PFkNR1BuSKsKac8sdzdozm+7uCqBsuZgZ6h+XHOcirMU110G8StvBJ5N
 DhAMAy3+EnKg1QlOVla+BQMT1lUWR5g75Sm6hJTjRl3SVJjoyne/+Y/9f
 NMp3uPIZxAgtGgCD1rJfwsj/hydGnZng99Qo+6OhGSaqy8wGfgG7wGHaw
 tahhNerOyGH+y7FDNfXizZzKOPzfJQzES4mgA2S5govcqD1cv5NfmTqsZ g==;
X-CSE-ConnectionGUID: LZd2VOLKSoeEaFqn7MMYAQ==
X-CSE-MsgGUID: yrJpsIutQkKglRlKGraE0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7422598"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7422598"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 21:34:16 -0800
X-CSE-ConnectionGUID: Th0DznGWSJyZFUgs/a6EpA==
X-CSE-MsgGUID: G2tlD1byQnKVYuza+j5j2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="20656839"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 21:34:15 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 21:34:14 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 21:34:14 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.22) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 21:34:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cObO1Q6ovpUfb6TTUAFpun/7cE82VZz3WKLFRoa0MfncLvskIGec+R6qk+I/0oU8WhsJ611R3bWVfyDA0OX394Q1Q8bGSFkrK9nUR6ufXSwzx0B/tSmV7P7LXIQgNP41ujxrRdE6IloIs1OIe2P+v4WSIBhn4cRTEKzh6rRfng/GmeBbZfO4YayKa1q7ZuHf/pzBcGgOARLPp9WCQ4PILbRKt+3F+/Mx6eNxiR5eT0zmWK0HNtMWG5dDP48eow0Msm+T9ElP9NPSp0S7IwPwRsgS+c2GXk+7B5J3BXo4OR5ZBuLd6ByOgdKtku84xUwFe6f4VBD872p7UQEReaUnlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A4NgdAcnb3Qc6IUOVxNIEl74w3ylhHe09kK52dvA/1M=;
 b=IISrT7QqFm/kQqknCqAG3lJUdYEYX998uUGMuijxKWN6cXDF0cpYSvE81Iq1676+wY9BAsXXb6KSsypVs3YHMKtSJNqdZyG+S/Pn0cshGxvHEBBvfe3s9UTCRNoG1FvghSmcOgleb2wxcQ52Z+TVrao7DiC/23W2+J3r59VDvBdYcdnkzHzDDtaDqd3xvV5kSThVUNW4cFIye7QigEkKbW1wRtdE1Zucb9F7h4B3pZkyt7lddgpXcm6BzAWP/QR11CVQMFtA2xjSAgxjcP1BiHbng/3K8dS1OS4EhBAIPPftshdzquCe+08SF34UswYnEExlYIGZOdM5iHBS9gh88g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH3PPFE26A71A1E.namprd11.prod.outlook.com
 (2603:10b6:518:1::d58) by DS7PR11MB6126.namprd11.prod.outlook.com
 (2603:10b6:8:9e::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 05:34:05 +0000
Received: from PH3PPFE26A71A1E.namprd11.prod.outlook.com
 ([fe80::8040:11ce:a4e2:552a]) by PH3PPFE26A71A1E.namprd11.prod.outlook.com
 ([fe80::8040:11ce:a4e2:552a%8]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:34:04 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>, "Murthy, Arun R"
 <arun.r.murthy@intel.com>
Subject: RE: [PATCH v3] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Topic: [PATCH v3] drm/i915/dp: Retry reading the EDID of a connected
 sink
Thread-Index: AQHdl2bwtbVJyg4pw0KCWb40ODGZZrd1D9AA
Date: Wed, 30 Dec 2026 05:34:04 +0000
Message-ID: <PH3PPFE26A71A1E3F6306FBEB94B767003CE320A@PH3PPFE26A71A1E.namprd11.prod.outlook.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
 <20261229073307.9959-1-suraj.kandpal@intel.com>
In-Reply-To: <20261229073307.9959-1-suraj.kandpal@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH3PPFE26A71A1E:EE_|DS7PR11MB6126:EE_
x-ms-office365-filtering-correlation-id: b2a1da9c-9d88-42c9-1695-08df6636849f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|4143699003|5023799004|56012099006|261009223027099003|6133799003|38070700021|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: ny7QwWPNUSLU1IV0bzBf2TU+n9be0yNRfnpoNIY25z9atQyWr8bqLSqQ7Fe/co+Q1TSWS/LoQgTxKkFJ6WDZFsUur2wF96SSyzH8MgtcL9YQtve5Ueia4Klk7WUaoodaH/ArQQlPvSJ+JYz0zJdiutacm0MNVk9H2qXd8kXoieWPg/jMuctxqqPyrafYxqgBoa3YgtvbjU2VESZynPwRvWf1am1vbAPX1f7YbsntNaM+KnZjozz2PRF5kusd5zt8EAm1Iagx3DdcFtkDTkkgTgR+FNMNzQJdyCixRmYw0phXPBAeGdEh7hxDmjYimtfEgf60hXANycdiqPEyG/gRi7rSfAULiHg/SpihPOo+FUBi/KOCyl/Vct13Y8p8pa4GByQqeSwgnOl4z9qOwhqwF6QaPpFI69lUGnMSu9d/WbaIw0Z8XaYgh9mTen+Uik3jneC0yk5YkdQ6A9uE0M1kctWRjU3q78z5QI7PnNb6L5tWQSpmLjIYB+YH98ZrTlrH/hmBdF1L9w4UYflmEu80g9WGwzsNX1O34oJGivvxKtZrz/JFrRPhAW5JRFKp/pemIu7D1O0Wfjn0yxYLufg2/GySfIbwFcs1E9msVgJA7e7jQQNB0cUgH2piHGfhcbhpHoL3srfx9xT0ClQ1rsFXbkzLKhEnO/AP+UaFODNbq7o90DWjq1t3v73LyJE/4ev5lCMJjih8xI5zqZgzwO5gHbK3bTm4p/fjEUH6w89BE3I=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH3PPFE26A71A1E.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(5023799004)(56012099006)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?9VCA3u5RI7PoSQmvWoLwitz88YRItQlx6KySjPBWj9aG06kJLJBwrksgQc3E?=
 =?us-ascii?Q?Iu8OKKuYUT6yN/6pzpi0zWa5rAVPLDlqleEyTe5N9Lc5Q+FlzmaPvro0yENu?=
 =?us-ascii?Q?c4w3MBqUWrQUybrqhk/YB/Ss3p2b7J/ioalRc7/VBr//LvhwKpOiIqQ6wlKN?=
 =?us-ascii?Q?Xi9P3ak5MT+DvWkKqb0tz0bbIihMppHeOnzsYaHq3/H6AxXyP2zPJOcrZUXo?=
 =?us-ascii?Q?tYQzOOd2nrjurdDkh+1et6QO+kawZKffamE8IutPCyzLqi8cJbKDPthkaTUD?=
 =?us-ascii?Q?3a6M40/AdFYmzC33dyNxzV2QE/wGHicbPJ4wxFJmw9Kz7yeDEBcpAOCQK/IC?=
 =?us-ascii?Q?2C9VC4qkyeuNYOWhvtLORslxdK8IWvyQxfnflfBZUJ15e+/Ps57Nw9sLhNwn?=
 =?us-ascii?Q?o+R9JuceVUyLynuhx/4ZZGATbuJWgbPXY+8G3Jc19OTdDAUWBJF/2CrjXlhF?=
 =?us-ascii?Q?IKK3+XAreTPhs6MJiY5bvQVjZE++I+XGWLurDBVqJXEvlVtvbxIyM0Z8vsby?=
 =?us-ascii?Q?26Bzh7rkbgwUkNlRIs6jNXcv1mXRCZQG4Sa6GJkyuyvxC7UsT5X7pdL0cToU?=
 =?us-ascii?Q?pgxNRHhg79Cdhq/RUKnJ3o9wiEcASunVLMFETwZsO4aHqd711xedlCkRrDre?=
 =?us-ascii?Q?B9QUaJs0hdPYpjzaq8U2DTmR/X2otDpsBnOpDW+bg+14zuSt6tvZ9N+cOL3b?=
 =?us-ascii?Q?Ahcs8sYUWggsHZHMSIVLiZ21WjLKYyq930ppIZZdqpVV8XeDWd/3ji/x7DmE?=
 =?us-ascii?Q?eL/YjsYhlOQCPkC+1XsGMY9draAC7XlbOyrBVzO7I7Ippr0p7Tvo1ecmmgeX?=
 =?us-ascii?Q?W3xlKg2TZv5D18MSnVqyBpulbNs2rZ0vRG4f1hCVmmJOUAwugneGEdob4LSj?=
 =?us-ascii?Q?cuVkaPE6pmEfbzqaUp6CKbZwYc3+zOallqj+nFdjt2spjlk00W8mfw5SrQKT?=
 =?us-ascii?Q?Hg+5CDFVEkaXi8/ChA8ztrZr0kQ9/lH5pRHzcLoJlaOBf+nYGW1ZxRzmexvR?=
 =?us-ascii?Q?wCHojo25tmPAk8GEhvC0QJ9qJV9ihjvH0ZoXhUYbriW4PYZlMxHGabrAyIww?=
 =?us-ascii?Q?O61BkZC3Fhy++zoIYCMzvaJa1Xyy9mi5TrfDlg0u0Efk7QpcRizw3+/La/Nr?=
 =?us-ascii?Q?+lWfKpfRuL77VuJF9s33727qtYSuXPzaTfANPvUdPH0mAcBVIL7iOO0A7o1R?=
 =?us-ascii?Q?CJ4M4plH9cR7LciOyqDLVG9ONgjZWRTImYk/GloVr4IkdHaII2YbJ8s3UanD?=
 =?us-ascii?Q?VM99XUNBpeqZAzzBXmbEyUHiqtaU9r3b7V27xUJhwyViV437NfYiYflW3DrP?=
 =?us-ascii?Q?Ua2g85+/3yE1kbc2FuLRb8pnWbA4zMbzg/KlRGb3fqBjRdTy9yo17/9gf0po?=
 =?us-ascii?Q?siDEDHXj+0NbTX+/RA6x9eglmvSawqa4TSKKvs7taqj8VMT/zfiJnnvRuPnj?=
 =?us-ascii?Q?vRaZ3R6I6WXgqtiHqfmMK9r8AKQhmga6H5kyIp6aMiN7fOTH5Ms+W0++rCB7?=
 =?us-ascii?Q?fXD8nmpAev8xxZhEOYl/sdEE65vhNXnxfpTfY83K/b2bEfUcHpVrcBegx9Rh?=
 =?us-ascii?Q?ROF47Z1mj2Mm7w4+qvy7AnCIlXTe95CQxvyz0PyDjZs2J9RmaV6C6gitSXD3?=
 =?us-ascii?Q?XVeG2jsDBjvoZLyMtSIZ+tdv+zRq3WgGMjvh7cM+nshmbkE6HzyQA9q73VUg?=
 =?us-ascii?Q?P4NPlR2BwI3pZYFQNCef3GYPtyagtkOh4AXRGEEN6oGR0Oym+QYk7z2luxiM?=
 =?us-ascii?Q?eOg1iGI5oA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MAWPm6aiCxo+7U4Yfb7FSU3XCQJeBKAKmIWhVGx/WE281CaFfsHcmQczwH8yWrk2c0v17Eks1yDoJbFz+yElgcpyvmNJ13G/H3IM2yb+fQo0Z1oCjHeEx46zdPV8AjFRf3JXfWx4OAy/+wGUYJZg+8ZUlaN4Y0sxeVEAkpMiVZiukELjJdRv37Bczfa/04Mx8vTB6wPmyFRF3i3JqgC0aZQGB89+p/iQt54E0WHYa9eI588R9Ukj/7hN1dem/zPWrYnnc6Evbgw0LNJMjK2h+Ga6n0kQJ+TvvcgSn8K7lMrufkjY/lPR9+6W7J/kfBQFFhu7eS0sIsKvpjJUIt1cUw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH3PPFE26A71A1E.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2a1da9c-9d88-42c9-1695-08df6636849f
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:34:04.8597 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ocXC4HcaAytkaUB432aRxMPkDHonn9mf0jcnvMcJIOgZvQJHt/h1r7opbXg2K6Hym0tqv2GPgCielkHaOKKTsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6126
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

> Subject: [PATCH v3] drm/i915/dp: Retry reading the EDID of a connected si=
nk
>=20
> Some DP sinks, or the LTTPRs in front of them, NACK EDID reads for a whil=
e even
> though DPCD reads already work. On a 4K DP monitor behind an LTTPR on a D=
P-
> alt port, EDID reads get I2C NACKs for up to about 200 ms after the link =
was
> trained, and again after the link has been idle.
> drm_edid_read_ddc() retries the transfers only for a few milliseconds, so=
 the
> connector then only gets the fallback modes, with 640x480 preferred, unti=
l a
> later probe happens to read the EDID.
>=20
> If the sink is detected as connected and the failed read got any I2C NACK=
s, retry
> it up to three times, 100 ms apart, unless the port got disconnected in t=
he
> meantime. DEFERs are part of a normal read, so they don't count. Reset th=
e
> NACK and DEFER counts before each read, so the retry and the DP complianc=
e
> code only see the last read. Don't start a retry later than about 350 ms =
after the
> first read, however long the reads take.
>=20
> Sinks whose EDID can be read right away are not affected, and neither is =
a read
> that fails without any NACK. For a sink that keeps NACKing, the detection=
 takes
> up to about 350 ms longer.
>=20
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> Reviewed-by: Arun R Murthy <arun.r.murthy@intel.com>

Thanks for the reviews merged to din.

Regards,
Suraj Kandpal
> ---
> v2 -> v3:
> - Only retry after I2C NACKs, not DEFERs, and stop once the port is
>   disconnected (Sashiko)
> - Don't start a retry later than about 350 ms after the first read
> - Add a FIXME to keep track of the workaround (Arun)
> - Reword the commit message
>=20
> v1 -> v2:
> - Only retry if the failed read got I2C NACKs or DEFERs, and reset
>   their counts before each read (Sashiko)
>=20
>  drivers/gpu/drm/i915/display/intel_dp.c | 42 +++++++++++++++++++++----
>  1 file changed, 36 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c
> b/drivers/gpu/drm/i915/display/intel_dp.c
> index b643d9d9a663..739c5d74d557 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -6371,11 +6371,21 @@ bool intel_digital_port_connected(struct
> intel_encoder *encoder)
>  	return ret;
>  }
>=20
> +#define INTEL_DP_EDID_READ_TRIES	4
> +#define INTEL_DP_EDID_READ_RETRY_MS	100
> +#define INTEL_DP_EDID_READ_TIMEOUT_MS	350
> +
>  static const struct drm_edid *
> -intel_dp_get_edid(struct intel_dp *intel_dp)
> +intel_dp_get_edid(struct intel_dp *intel_dp, bool retry)
>  {
> +	struct intel_display *display =3D to_intel_display(intel_dp);
>  	struct intel_connector *connector =3D intel_dp->attached_connector;
> +	struct intel_encoder *encoder =3D &dp_to_dig_port(intel_dp)->base;
>  	const struct drm_edid *fixed_edid =3D connector->panel.fixed_edid;
> +	const struct drm_edid *drm_edid;
> +	int tries =3D retry ? INTEL_DP_EDID_READ_TRIES : 1;
> +	unsigned long retry_until =3D jiffies +
> +		msecs_to_jiffies(INTEL_DP_EDID_READ_TIMEOUT_MS -
> +INTEL_DP_EDID_READ_RETRY_MS);
>=20
>  	/* Use panel fixed edid if we have one */
>  	if (fixed_edid) {
> @@ -6386,7 +6396,27 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
>  		return drm_edid_dup(fixed_edid);
>  	}
>=20
> -	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> +	/*
> +	 * FIXME: Workaround for sinks that NACK EDID reads for a while, even
> +	 * though DPCD reads already work. Drop it once the cause is
> understood
> +	 * and handled properly.
> +	 */
> +	while (true) {
> +		if (retry) {
> +			intel_dp->aux.i2c_nack_count =3D 0;
> +			intel_dp->aux.i2c_defer_count =3D 0;
> +		}
> +
> +		drm_edid =3D drm_edid_read_ddc(&connector->base, &intel_dp-
> >aux.ddc);
> +		if (drm_edid || !--tries || !intel_dp->aux.i2c_nack_count ||
> +		    time_after(jiffies, retry_until) ||
> +		    !intel_digital_port_connected(encoder))
> +			return drm_edid;
> +
> +		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read
> failed, retrying\n",
> +			    connector->base.base.id, connector->base.name);
> +		msleep(INTEL_DP_EDID_READ_RETRY_MS);
> +	}
>  }
>=20
>  static void
> @@ -6477,7 +6507,7 @@ intel_dp_update_420(struct intel_dp *intel_dp)  }
>=20
>  static void
> -intel_dp_set_edid(struct intel_dp *intel_dp)
> +intel_dp_set_edid(struct intel_dp *intel_dp, bool retry)
>  {
>  	struct intel_display *display =3D to_intel_display(intel_dp);
>  	struct intel_connector *connector =3D intel_dp->attached_connector;
> @@ -6485,7 +6515,7 @@ intel_dp_set_edid(struct intel_dp *intel_dp)
>  	bool vrr_capable;
>=20
>  	intel_dp_unset_edid(intel_dp);
> -	drm_edid =3D intel_dp_get_edid(intel_dp);
> +	drm_edid =3D intel_dp_get_edid(intel_dp, retry);
>  	connector->detect_edid =3D drm_edid;
>=20
>  	/* Below we depend on display info having been updated */ @@ -
> 6739,7 +6769,7 @@ intel_dp_detect(struct drm_connector *_connector,
>  	intel_dp->aux.i2c_nack_count =3D 0;
>  	intel_dp->aux.i2c_defer_count =3D 0;
>=20
> -	intel_dp_set_edid(intel_dp);
> +	intel_dp_set_edid(intel_dp, status =3D=3D connector_status_connected);
>  	if (intel_dp_is_edp(intel_dp) || connector->detect_edid)
>  		status =3D connector_status_connected;
>=20
> @@ -6781,7 +6811,7 @@ intel_dp_force(struct drm_connector *_connector)
>  	if (connector->base.status !=3D connector_status_connected)
>  		return;
>=20
> -	intel_dp_set_edid(intel_dp);
> +	intel_dp_set_edid(intel_dp, false);
>=20
>  	intel_dp_dpcd_set_probe(intel_dp, false);  }
> --
> 2.34.1

