Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCE3606A332
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 06:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XOk9Qy6Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 233E510E1E9;
	Thu,  3 Dec 2026 06:03:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F58410E1E9;
 Thu,  3 Dec 2026 06:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796277782; x=1827813782;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=mdm6hpvESkdkqInHhJxodA4Vqs3xFZJDh4UN3MONQ5I=;
 b=XOk9Qy6Q6lyUvpqAATj8oDguv7dlzjmMR2EgCE28ZcrZOHvYBARrv05F
 +W3X2Z0ruwCH42nS0fAC1EYS0Db2cCzZzqYCcXdxbK7yPy+cYrfJxk/8+
 t1QpIEZb6nnVcOOrSXp/R97EaME00w6hFMW7yLoiiAnCtthRRUbKqlkvk
 HjFlazpHi7jpQ16SuFc8Fh2Yxwcnzfou+6iT/g4xfxmkTNgFOGp6ivO6h
 ukOvidiyHgIDMwx6jVwpa0XAAsyoxTYXYcCaqDvUgQsJD5IkN26EBz/EE
 ZAC1UiMvHOl4Gp9uwkxr23PpqpLnyxY//QfB8E9rRVtIrgZmykoJANbzY w==;
X-CSE-ConnectionGUID: WRF4LIzWToy361VJGDegyA==
X-CSE-MsgGUID: XsOvg1wbQoS4p6QMgwZJzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5325948"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5325948"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:03:02 -0800
X-CSE-ConnectionGUID: WtMPO7M8RFuuGlkDb/jK+A==
X-CSE-MsgGUID: VWK03fI4T8aMgtrbxIqZ3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13970325"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:03:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:03:01 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:03:01 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.2) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:03:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cWOLRSFE0Ny7eHTOjZxeIyGwV0zrUXfHiAqu9D3OozjzhjFkowPFmVQ6LSL7idOgK97aAntzJxyAPJNd1xpNVw4qt6vhJ4vQJdMZKZ+mkiUrCgk3q0d01FX0lbVwf2ZXEhlljbAxQ9LbZ0pmXF4syA/SHfT7MU6m4sLgShiEpK3t67q2GPAMrmDfjy2zLzurGIQsyhqRERTKBeG5ix4RqHY6LfxbW5p3aQCc/dDTLChm6Ov0oSXpljt0cA6Qf96gfwHXGoB6QDjtglrYDV/6EabjSH4HXjcxl/u0J6kBXDFuZPKvqB8CSIi0yrL3Bzj37z6IWqmovKIc3gTekIcHeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mdm6hpvESkdkqInHhJxodA4Vqs3xFZJDh4UN3MONQ5I=;
 b=JhrqM03Wl68RmOOm5hStI645+GdaZvOW8XF5qs0v5wau/QaDajLdBej4aRvTeG+t47jVIXJZTaLZNMr1j21DFc5i/y7mjHN3wv/WsiF5/LNtMiMvosTGeQMp3HR0L3iTgp0sZql+xzXGefZce9cbQEOEw79L94cb0PASuTf2J5vwYbPprB1sZ+tZJycLES7yLqC6lEN/Ozr1kAmXK+v311xVVkiIzOlEwGy6bfYiXOCKrqfvITtOHO2GZIdrJ/16z63fkNkneIeX00Rwp9iffkCGGZQ4qXmNcXleSYlHMxLOYoN7VhbKSFIPiYdFEcGrrudY3bswRWcQld+zgD33nA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PR11MB131308.namprd11.prod.outlook.com (2603:10b6:8:502::7)
 by DS4PR11MB455855.namprd11.prod.outlook.com (2603:10b6:8:507::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 06:02:53 +0000
Received: from DS4PR11MB131308.namprd11.prod.outlook.com
 ([fe80::40c0:7a50:a98c:8920]) by DS4PR11MB131308.namprd11.prod.outlook.com
 ([fe80::40c0:7a50:a98c:8920%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:02:53 +0000
From: "Tangudu, Tilak Tirumalesh" <tilak.tirumalesh.tangudu@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Sousa, 
 Gustavo" <gustavo.sousa@intel.com>, "Atwood, Matthew S"
 <matthew.s.atwood@intel.com>
Subject: RE: [PATCH i-g-t v2 1/3] lib/xe: Add helpers for MI_SEMAPHORE_WAIT_64
Thread-Topic: [PATCH i-g-t v2 1/3] lib/xe: Add helpers for MI_SEMAPHORE_WAIT_64
Thread-Index: AQHdgtYhOrFJ936xO0yA0vgD4jWZRbdK0Yag
Date: Thu, 3 Dec 2026 06:02:53 +0000
Message-ID: <DS4PR11MB131308771D7F2811D1D9AE0CBAC84B2@DS4PR11MB131308.namprd11.prod.outlook.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
 <20261203032636.1383656-5-rodrigo.vivi@intel.com>
 <20261203032636.1383656-6-rodrigo.vivi@intel.com>
In-Reply-To: <20261203032636.1383656-6-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR11MB131308:EE_|DS4PR11MB455855:EE_
x-ms-office365-filtering-correlation-id: 53dec455-2ca3-46e4-f9c5-08df5103118a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261102123227099003|261022105027099003|261022113327099003|261022075727099003|261021135927099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: Li1Vx0+Qra6tNThVtFagFK7h6Th8DmFI/+krjnAMf005BY7ykdx0AO3AQGVaqchHv6OMMvhc3ii13BpIYeNIkWuMBLEx8f+9ITxRiFWDvneGidCCfinmRvI0Ro7srayl1/1lI9MWL5C1zzUE7a7UvZfqvLvhbNGw/IZA2A+7r/W2+HOP1MD1GBCHYoZSWqE7hLceDGj35NHh/nnCWtPA0AflhKe9R051vFNrjinjvP/xf2Ddbo6ajhKl7MB2yxVg9C8IOeFtxn97FVqDMDp4EJwLs3wLIVTmPPLH5BEVh1OotDlC86Un/c+TDwlhJS8g70OcsJFH82DoSu2f5nhQsOINrqsvh202YXcsJS7EuvAZ8ckUeempCcJ8M6p9baW5VccFTGVM1RfZxrh54/Sq2X5wslQPoA9QcYO5q9K3tcFx4NNF2k5z3fu1DkNOBVpbuD8DzfC3D5EKsEYLqjCF3eqU6nIfJ4JUyThlxziOI3NyS2Y2NK1kovyrzKJ+Skoj0w6DxWoV5bm3Ala0gZ7yTB8BRkFLCrIFCehP78sXGKLEGl+lX6wquYifIxRXowd2VZnmdLV6MAKowUMPDowptmrAPZuZIAGLXjiwlOQRQ6dbH1UBGfM9HYYI/d2UFRkrXpU7BuhnItmhh2AZBvqSwVCYMkXZQ97MN0sLbNHa660lme/Zr64uYyN5Ma4h1wiD7j1cY1ZTLos13hg2orrzqQ==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB131308.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021135927099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?D7ZlpFJt+5kzPptKtyTPgF17OW6fKw7GBjNGFZDBtTls5JXzFEWJbBZfEC5J?=
 =?us-ascii?Q?YntUBYRmIyt5FFVdp+y2UwqzbS9oo6BZhfbRiJ15IjEc7XiHKVjjA7mstk6U?=
 =?us-ascii?Q?6PZgwKMNdul6rYRwm/eYBRRET/LLV7qdo+sRI5zFKAiHGp3xsv8AEkqeDFI+?=
 =?us-ascii?Q?5H0CuPAU2AI8NIsTstQjRwexDKkwzKzqDOM1DMB3j6CUqEZEQ2z+CTnQ1uCX?=
 =?us-ascii?Q?e4YsdgeqThWNmuMjv18p1EUm38B95rekmZUauAWdiyCaaBxr/Dr7UR4OnH58?=
 =?us-ascii?Q?gLAnYPwwF3cz4wMOsPX/uWql7qkaXFiPMuK+zE1Ip9BeyMIYhDBZVcDh2w64?=
 =?us-ascii?Q?Z3D/8LqG/o82ESZ/lifnBFsRj7C/poQa+DfhhLaorgZYY0YWLmPA/zR7oLsF?=
 =?us-ascii?Q?2bZzQwPFxv+EIN6/9xgHifI2Cb31kGxJKzB572jiF8r1f6xeJ50thvLdqMO5?=
 =?us-ascii?Q?snePj5i+jfk5KKNkC5U/vSB9SrFEZPfVy6XH5ku5rzyTmqR0ylMP3xuRCJup?=
 =?us-ascii?Q?MJMyZDGa9aNiYXKqz1qeMaFScm56YWfktLhkp2ajj7wXuYB0F0VMRH090P1k?=
 =?us-ascii?Q?hK3vd2xP1Bw/IQD/7rjr0awvVJX6Hj/6+vmCuw/qNmWFhSLT/h/j+IA21/w6?=
 =?us-ascii?Q?fM8I+LbnTRbl8VvyC44CovEYUrrCYeorlq7fTHLeqL0QFuBaHEMjqaBjmUTe?=
 =?us-ascii?Q?5UJhcjBDnFXa6g9Aef+KmdbeUCK5ACJ91TS3I3cNCLodmIY5YsS/0BvpKdbU?=
 =?us-ascii?Q?QeQfTBKhYn7bg6eNUcVyHDKQ5GUOgbr91n0pJ3xHHUQ4zZnK6UGh9R2NiTyU?=
 =?us-ascii?Q?qIrd4pLNWIxG0BQLCifaByPEkDt+fxAQgWViiD+f3sC9dIChP0iKwjCy3y29?=
 =?us-ascii?Q?qySEk+9ujCCKn5AYyIKXNBEVJsHWsP+7r6+jVtpKlEc6CJXqllDeCpAN3bAY?=
 =?us-ascii?Q?z4bCsrrANj510wQqu817s1Pchl54H7traXxWzXdxFkEy6bPnbB206bmXd6vy?=
 =?us-ascii?Q?FuNu/X1hOS+7dE5qcXQVqXNrvWDiy2wAxb3Jk8ylyN8O5Lt8OdQ8twd7TJ44?=
 =?us-ascii?Q?62+m68jcIOIyp0OvxrBmTcSIxI5GPo/gFHRgNoWvW4xGhNXIUrhlEiHKAalZ?=
 =?us-ascii?Q?hchIlYvo9gQCjK079nmZyRc2yKpp/VtHuLfEt8TxbNmmfq61ODnUAZXGatwT?=
 =?us-ascii?Q?ffsybeyNq5lccgxuTE9ShfKUHkfHKX4X/bDGFWjgySicN8m/dLFFMhZxY2jo?=
 =?us-ascii?Q?eMBDiJXwiNIMe+7HnoGbznK2/2D9T0nZRUxORBj0anx8uZza+9BQSNvubg2m?=
 =?us-ascii?Q?5Lr2XcAtEi5EiOlAnApIcH7f0RbopnjMR5DKaEI0w/fV7idFrtN4SEP3AkLQ?=
 =?us-ascii?Q?PXjG2aF9EqB02oowkw/1x/r9+MAFMP/XuzZUGnbaEKHUNQmt6VILfDyUSV0J?=
 =?us-ascii?Q?I6s2qcwLciXiWq3xqRfYt3RE5q82LERYCrTcZ3SSwpRWg5XwN/GtmQGFvjbW?=
 =?us-ascii?Q?zkrQogye8fu3PYHy3BL4Az/ZcIyTRL7vFlisyZ28zXW+lOt8fg9QVjrQIZJj?=
 =?us-ascii?Q?RBM2ooJdKKJGc2sQ2yUfdM2Xdq9WGj+yGzZ497jI/fyiYBDAmvIDImHXh5fo?=
 =?us-ascii?Q?Hp9YWDL4AiaGHZSAU1YloS6D3CHekS/prptTB262xsVDk4LgS8emJGiqthIT?=
 =?us-ascii?Q?cDoZjNRZcDwEH7RvAhmyeLN1BBIgE0+CI0AvOSvKb46ER6JZJSsCNhgzDTlK?=
 =?us-ascii?Q?9yfhM0WFR2CJ4DS8QXoMMwFa8W7y4C0=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QR0u/rPUj3Zst/9FBBr9Jh/6F0wjlpgmkibytqio6T7SgxvzQziQ7cGii7XhnWtZBB9Dr2LEi4c3pC3yuxgdaBRZ69sm/ngw51Pv7pSDE8dJLcEI7P6z1IIfQw2RwTuWC/8XIFAGj1tEtcUaO70mTXPYxmqschY0lAuJvXIfUhX2E3CCuHDI+g2IhldY6+ZlpbPi/NfPK+dI5Qn4ZkFDUhCLVA/Z9jXMFckt2yAD7D1IqYovCSV6BXpkwLt5zYgMuXu+SoWqtgbY8IFMXmglzwN8sFijWcSwrAryHN19NxId0rTEIZUSxqRb02lRGsyo+wpMbC/R/1ZKSGlPktZJDg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB131308.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53dec455-2ca3-46e4-f9c5-08df5103118a
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:02:53.0455 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RNgK0gz5jJ8URpcJLKXt4U6qTuj6OoxfmE+YxnKJAlk/lkH7TjiqqlRlXavfhMH+XiMR6FL13QcI6Qy5BtTyjW9hVc589bv0Lav1Rv1XlkTIgmvmALg2bJ5zFc9mPlPE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB455855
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
> From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
> Sent: 03 December 2026 08:57
> To: igt-dev@lists.freedesktop.org
> Cc: intel-xe@lists.freedesktop.org; Tangudu, Tilak Tirumalesh
> <tilak.tirumalesh.tangudu@intel.com>; Sousa, Gustavo
> <gustavo.sousa@intel.com>; Atwood, Matthew S
> <matthew.s.atwood@intel.com>; Vivi, Rodrigo <rodrigo.vivi@intel.com>
> Subject: [PATCH i-g-t v2 1/3] lib/xe: Add helpers for MI_SEMAPHORE_WAIT_6=
4
>=20
> Xe3p platforms with Wa_16029281913 need MI_SEMAPHORE_WAIT_64
> instead of MI_SEMAPHORE_WAIT, and the two can't be mixed on the same
> device. The kernel uses the 64-bit version on Xe3p_LPG from B0 when the
> media GT is Xe3p_LPM from B0 or Xe3p_HPM, and the UMDs follow the same
> rule.
>=20
> There is no uAPI for it, so add xe_has_sem64() with the same rule, based =
on
> the GMD_ID versions from the GT list query. Also add
> xe_emit_semaphore_wait(), which emits either the legacy command, the
> same dwords as today, or the 64-bit one with a 32-bit compare.
>=20
> v2 (Rodrigo+LLM):
>  - Check for B0 on Xe3p_LPM too, as the kernel does (Tilak).


>=20
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>  include/intel_gpu_commands.h |  4 ++++
>  lib/xe/xe_query.c            | 41 +++++++++++++++++++++++++++++++++
>  lib/xe/xe_query.h            |  1 +
>  lib/xe/xe_util.c             | 44 ++++++++++++++++++++++++++++++++++++
>  lib/xe/xe_util.h             |  3 +++
>  5 files changed, 93 insertions(+)
>=20
> diff --git a/include/intel_gpu_commands.h b/include/intel_gpu_commands.h
> index 1998db479..ad0dd9687 100644
> --- a/include/intel_gpu_commands.h
> +++ b/include/intel_gpu_commands.h
> @@ -132,6 +132,10 @@
>  #define   MI_SEMAPHORE_SAD_NEQ_SDD	(5 << 12)
>  #define   MI_SEMAPHORE_TOKEN_MASK	REG_GENMASK(9, 5)
>  #define   MI_SEMAPHORE_TOKEN_SHIFT	5
> +#define MI_SEMAPHORE_WAIT_64	MI_INSTR(0x3b, 5) /* Xe3p+, poll
> mode only */
> +#define   MI_SEMAPHORE_64_INTERRUPT		(1 << 20)
> +#define   MI_SEMAPHORE_64_32BIT_COMPARE		(1 << 19)
> +#define   MI_SEMAPHORE_64_INHIBIT_CTX_SWITCH	(1 << 15)
>  #define MI_STORE_DATA_IMM	MI_INSTR(0x20, 0)
>  #define MI_STORE_DWORD_IMM	MI_INSTR(0x20, 1)
>  #define MI_STORE_DWORD_IMM_GEN4	MI_INSTR(0x20, 2)
> diff --git a/lib/xe/xe_query.c b/lib/xe/xe_query.c index 2566d02fc..7a930=
f57e
> 100644
> --- a/lib/xe/xe_query.c
> +++ b/lib/xe/xe_query.c
> @@ -1035,6 +1035,47 @@ bool xe_has_media_gt(int fd)
>  	return false;
>  }
>=20
> +static bool xe_gt_has_sem64(const struct drm_xe_gt *gt) {
> +	uint32_t ver =3D gt->ip_ver_major * 100 + gt->ip_ver_minor;
> +
> +	switch (gt->type) {
> +	case DRM_XE_QUERY_GT_TYPE_MAIN:
> +		/* Xe3p_LPG from B0 (GMD_ID revid 4) */
> +		return ver =3D=3D 3510 && gt->ip_ver_rev >=3D 4;
> +	case DRM_XE_QUERY_GT_TYPE_MEDIA:
> +		/* Xe3p_LPM from B0 (GMD_ID revid 4), and Xe3p_HPM */
> +		return (ver =3D=3D 3500 && gt->ip_ver_rev >=3D 4) || ver =3D=3D 3503;
> +	default:
> +		return false;
> +	}
> +}
> +
> +/**
> + * xe_has_sem64:
> + * @fd: xe device fd
> + *
> + * Returns true if batches on device @fd must use
> MI_SEMAPHORE_WAIT_64
> + * instead of MI_SEMAPHORE_WAIT. The two can't be mixed on the same
> +device,
> + * and the kernel uses the 64-bit version only when both the main and
> +the
> + * media GT support it, so follow the same rule.
> + */
> +bool xe_has_sem64(int fd)
> +{
> +	struct xe_device *xe_dev =3D xe_device_get(fd);
> +
> +	igt_assert(xe_dev);
> +
> +	if (!xe_dev->gt_list->num_gt)
> +		return false;
> +
> +	for (int i =3D 0; i < xe_dev->gt_list->num_gt; i++)
> +		if (!xe_gt_has_sem64(&xe_dev->gt_list->gt_list[i]))
> +			return false;
> +
> +	return true;
> +}
> +
>  /**
>   * xe_gt_type:
>   * @fd: xe device fd
> diff --git a/lib/xe/xe_query.h b/lib/xe/xe_query.h index c50df0e34..3f5cc=
1bf1
> 100644
> --- a/lib/xe/xe_query.h
> +++ b/lib/xe/xe_query.h
> @@ -176,6 +176,7 @@ const char *xe_engine_class_short_string(uint32_t
> engine_class);  bool xe_has_engine_class(int fd, uint16_t engine_class);
> struct drm_xe_engine *xe_find_engine_by_class(int fd, uint16_t
> engine_class);  bool xe_has_media_gt(int fd);
> +bool xe_has_sem64(int fd);
>  uint16_t xe_gt_type(int fd, int gt);
>  bool xe_is_media_gt(int fd, int gt);
>  bool xe_is_main_gt(int fd, int gt);
> diff --git a/lib/xe/xe_util.c b/lib/xe/xe_util.c index 6246841e6..93bef6f=
e0
> 100644
> --- a/lib/xe/xe_util.c
> +++ b/lib/xe/xe_util.c
> @@ -360,3 +360,47 @@ void xe_fast_copy(int fd,
>  	put_ahnd(ahnd);
>  	intel_ctx_destroy(fd, ctx);
>  }
> +
> +/**
> + * xe_emit_semaphore_wait:
> + * @cs: batch buffer pointer to write to
> + * @sem64: emit MI_SEMAPHORE_WAIT_64, see xe_has_sem64()
> + * @flags: MI_SEMAPHORE_SAD_* compare operation, optionally with
> + *	   MI_SEMAPHORE_QUEUE_SWITCH_MODE
> + * @token: emit the token dword in the legacy MI_SEMAPHORE_WAIT
> + * @data: 32-bit value to compare with
> + * @addr: ppGTT address of the semaphore
> + *
> + * Emits a semaphore wait in poll mode. The legacy MI_SEMAPHORE_WAIT is
> +used
> + * unless @sem64 is set, in which case MI_SEMAPHORE_WAIT_64 does a
> +32-bit
> + * compare.
> + *
> + * Returns: the number of dwords written.
> + */
> +int xe_emit_semaphore_wait(uint32_t *cs, bool sem64, uint32_t flags, boo=
l
> token,
> +			   uint32_t data, uint64_t addr)
> +{
> +	int i =3D 0;
> +
> +	if (sem64) {
> +		cs[i++] =3D MI_SEMAPHORE_WAIT_64 |
> MI_SEMAPHORE_64_INTERRUPT |
> +			  MI_SEMAPHORE_64_32BIT_COMPARE |
> +			  MI_SEMAPHORE_64_INHIBIT_CTX_SWITCH | flags;
> +		cs[i++] =3D data;
> +		cs[i++] =3D 0;
> +		cs[i++] =3D lower_32_bits(addr);
> +		cs[i++] =3D upper_32_bits(addr);
> +		cs[i++] =3D 0;
> +		cs[i++] =3D 0;
> +	} else {
> +		cs[i++] =3D (token ? MI_SEMAPHORE_WAIT_TOKEN :
> MI_SEMAPHORE_WAIT) |
> +			  MI_SEMAPHORE_POLL | flags;
> +		cs[i++] =3D data;
> +		cs[i++] =3D lower_32_bits(addr);
> +		cs[i++] =3D upper_32_bits(addr);
> +		if (token)
> +			cs[i++] =3D 0;
> +	}
> +
> +	return i;
> +}
> diff --git a/lib/xe/xe_util.h b/lib/xe/xe_util.h index 8dcfd2fb7..d4e5e8b=
03
> 100644
> --- a/lib/xe/xe_util.h
> +++ b/lib/xe/xe_util.h
> @@ -59,4 +59,7 @@ static inline uint64_t xe_canonical_va(int fd, uint64_t
> offset) {
>  	return sign_extend64(offset, xe_va_bits(fd) - 1);  }
>=20
> +int xe_emit_semaphore_wait(uint32_t *cs, bool sem64, uint32_t flags, boo=
l
> token,
> +			   uint32_t data, uint64_t addr);
> +
>  #endif /* XE_UTIL_H */
> --

LGTM
Reviewed-by: Tangudu, Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

> 2.56.0

