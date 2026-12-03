Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349AE606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FkzclB07
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC67D10E6CE;
	Thu,  3 Dec 2026 21:47:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 390E510E6CE
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 21:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796334463; x=1827870463;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=WOYNzpMhU2QARuoDhVRNYR9NQ7qZGjy7zeFuLYGwWBA=;
 b=FkzclB07p1qMTjhF7tV2TW/FttfJmEyU93tn2eEQ1+2YMUAZy0cyQSXs
 iANWtNJh459UYUXYPROjz1xThVTIFNd59kdldHKxr7fPqmz6UtFDnJe1E
 l5Cj36FKzurtPwu/gMJDmGguEuyUJKM89QXZApLfrubol5GV+IkSmRv8U
 jPDOI1QUGEesNE5C7+6yV97ggkDG362h6A90mJAVfDJZrun4Jy8D5/r5s
 4Z7wi9kErBuvYZcMV5ohSo/vnUi9+5fPSjzSaPwmaIR3uL7Ds2+QpUm59
 z7AEGYjD1J75nlMuw6IeJpRzaVqDI2oVbXtqgDxlCQf0hP0n64/rtoK+x w==;
X-CSE-ConnectionGUID: JiUFST+cRqOAZMuYVxEFzA==
X-CSE-MsgGUID: k/Ve4xBeSo2O5BwMCfY00g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5316723"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5316723"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:47:43 -0800
X-CSE-ConnectionGUID: w6MhLznjRx2BdO61S0+ReA==
X-CSE-MsgGUID: HMaOC4j7TmmJwxqsum0OOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13737742"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:47:43 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:47:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:47:42 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.65) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:47:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DcWI6yfrfi+AqMyrO3LoPLyT6lRwy+okxFW7YkEHXNMJSFBpbwBJCXw08OUyZiWxSC/DgvJQdm7jtH1OBgejOLbNf+erOIxswVdx6neNW/1HngRGpdg6S23wORaxJZtwZS8qkFh0Ua12gV/tTd3NCyqGjLKb5rgXehAkmZP6jX7qEVdCGABn0Bmh/irj1rosQGj6Ez6tOAil0BsXJpfH7ZA9AntkUJg375Mevt7S1eCwZG5whZXER9/E4VimQ28bpbudsMqCD9eZXzKXEMmqvHOnVwVoRRdwfvM0/1OIs4getoN/dVI3pBSiWYfD7RIzEaEAWH9tLHzM+UbCY7JYmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WOYNzpMhU2QARuoDhVRNYR9NQ7qZGjy7zeFuLYGwWBA=;
 b=Umx2r4l4bh+FyLXcWitZ1jeOs05vJg3mHoRttvUHTtc4CK7C6fGUNVhnBzPybjFXs2ZwYTo8QPRyZHbsZqd8u+xl653iagXJZV+O2Bw5NVWI4ejRQV6EOJ+ZK9w+3DDp2EdBUP+ciQ64x/C2pF7zMw2IFupQqhmYf4VEh6MWFPw4CGQJKeLamw0NqRwLICuh1FygmleJQF2VT021yG4eFkrxIlggK3sg9d3B5xYW0Y5/sKb/lNJNHZg1L8gnZL90mTNJsrrn5kkWpnCracUzDSE9SADJVl6wOJaoEiscM2pBbL/GILkt2/qAe5RoeSt2xTonSRzpaVd/gd7XFuzXxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by CH8PR11MB743968.namprd11.prod.outlook.com
 (2603:10b6:610:705::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:47:38 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:47:38 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Gupta, Anshuman" <anshuman.gupta@intel.com>, "Poosa, Karthik"
 <karthik.poosa@intel.com>
Subject: RE: [PATCH 01/15] drm/xe/vsec: Move the PMT record IDs to xe_vsec.h
Thread-Topic: [PATCH 01/15] drm/xe/vsec: Move the PMT record IDs to xe_vsec.h
Thread-Index: AQHdg2JRQhOZbZQSl02+4M1Ro5UbZbdL00bQgAAFkYA=
Date: Thu, 3 Dec 2026 21:47:38 +0000
Message-ID: <CH3PR11MB0461496D9212566C6977353E3EC14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-18-rodrigo.vivi@intel.com>
 <CH3PR11MB046149E826F6124582F4827B93C14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
In-Reply-To: <CH3PR11MB046149E826F6124582F4827B93C14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|CH8PR11MB743968:EE_
x-ms-office365-filtering-correlation-id: 5c33ee2d-6ce0-4d74-614c-08df51870cad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261021123027099003|261102123227099003|261021121427099003|261026121527099003|261021135927099003|10067099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: xD5HsUUHgKDblwX5yeiuKlkPBrD77wKQR9QWYGUeinfMtAO2T6RtG1xTptBf/PnzQx2N34vSs1dRao0PlkUKHcqLE7z3U41HUA8pHRtHvBpcMtLdSZfp5HNj0/+DWXmwkfXia2NeNLU1tbMkT3qujJo3ByYfA3j0I93q9vd9lrIJNPbOYHbPMSyVr3KdGDEgRmziud2iZYeQYJKbA2ZYVSWaKMQJcemjtuaTx2tw6wKIOzEy4v3+ocQlQTQ/1LRpwVR3lmENINO1IGHbs5/z9SA7hPobx9z9NSI1bhqRf8CJDZlkYvjlOEkt4CzgqVsHGixOtgzQpfTh9wJ2Ha6Y65X6wg8H+GSetwONU2Hb9WlawEEZZsBIyqL3bw5vT8mhD4Wsibvadd8zqOmOS/fl1tBPaFCSSd263LdmRlXzHfzlb/wT8VRBnTtDJ/j8OM963VMB2CD+g7nlowX1KaQ9ddK8ZuP+FU7DDGxikIBMmy/4cFpyAxUNYYGSXQo9I+sfP9G3oOTcUVD8k+ZpzxvikM76ofTRDRao9cQQf1zqFFDXuz+SyqskmYnpIQ46vOtUkj2oKN7xhHRztvI0t0uzPn/JY4pZPiKhuxuLO64/9Sb5qz8XK6SUxzm+fgFWiDJtFX4Gtlm+0aLnnQgcYzE84MNS1ceTJ2Sn9Ns3r0e9YW1ML/Gb+SAiEkH0ogEI3bSp/2qxQkJYvAWxDcVE6iJo7p0mTM6gGk2bWaJaJR4nN2g=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021135927099003)(10067099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?E4O9ybCdJwYadtyMkPPMvlq+YRIBZ15u5j7jktu2CRn7Qg4+7U9XH351JZ0v?=
 =?us-ascii?Q?EOq5Z0h/TfOo1X2t/twbzab1b/GKk3iZdGP8JNn4Y0/ZV9WG+W8Rox8vLL9Y?=
 =?us-ascii?Q?1tw/5eAsOWsIlJ89LMgN53hils5J0++4ZyAxK4QqyNGKQKMywuArcTxk+qo8?=
 =?us-ascii?Q?LLM6m2Sfob2wxiHvKXiTLsj6uuvJ3OVLkTD6OxLugd3t7x5iByx2WGCTVgCu?=
 =?us-ascii?Q?MC4n59eIbUxj+pVFLDjXY9Oott9AVwIRreG/eaMjHsIuCCZsvsAmXTOF/EwB?=
 =?us-ascii?Q?tu5jGuoovGBKKhAhBLdiVJrYz5Nx4LK9+cV6kF7X/V+/GG9frieBNu6tYgfj?=
 =?us-ascii?Q?vrxJJXdJ/miy7HgHfMvVfHveiZz9+21OliR0cyduTTedFvek8Eh7iuK3PxBh?=
 =?us-ascii?Q?ZqxwXgofIPh2+dm8j7LP48ODUnBFIQjb5958DUD8vZ5tm1rLCXGyGv28gWko?=
 =?us-ascii?Q?/8ff2CdQl95GbDRAa8TshKVKumbueG2jn/BCw/8uaHEbYT70dPoGyexx1yro?=
 =?us-ascii?Q?zYEELNruCt4oqQoNxfgUv27mrbH5GGBxgKrNWJDiGQOl8xk/FZGaWSTMxcAw?=
 =?us-ascii?Q?sBMknCRFWTliMpRL1arPtYjepZOkHuGqbXVKRXh3igUEpPKyu2rCfnR8pQ7r?=
 =?us-ascii?Q?0jFW6NdBKCytJpu1pzSaq+LCs1FPiHlmWp6pQ4wdvoOXD6AHY8+jygNESZqJ?=
 =?us-ascii?Q?fV49O0oqDqYHM7kL7i4sQNpaonYo0wP++V+MrjfSWNDtjppPoRsYNFQnQJAS?=
 =?us-ascii?Q?ynHk/uvd0gIiLVZTmlhPNINvgczZ9xEWY/2SlkzzMUsQJqGXl8Z6UrTbZ8B0?=
 =?us-ascii?Q?sNtrFu5WFnxg7JaScbHT9CbSj9zG49ZcmfoY8NQxubOECVuBJwzT/tSHt/Td?=
 =?us-ascii?Q?3SUhLKvjw5JO2Afz/D8wTmbprbhNwa1YcogDohYYV7ELFLtkjOUhYUMoZZhY?=
 =?us-ascii?Q?gpR2gEvuaZJzYaCvy4xg1xJWZxwzvm/V5ToPQie7ISjaw08eRJ3ueVdSzX4Z?=
 =?us-ascii?Q?fWH6SSderXurlxhQfjyVbuEh4qtePz2W2paiseG3ZrlDZPbSK6EqHKchqNeB?=
 =?us-ascii?Q?ADtPI62Ehzzff6ehesveVpDJVx+juQzIeWngVJbKIQAMcIEKG99CNuCeYjbC?=
 =?us-ascii?Q?YvydCPoYskDzagLMurqJBoW95roYt+Yl74H8BWEaJFztzhhvwBIAdhTjvNYp?=
 =?us-ascii?Q?2BfkA9xH+DnrF6uZ8aqFHJPTmyqZQd9ozspLt+52MJ6WIhlMZw5R7boy4KSL?=
 =?us-ascii?Q?HqWu20gn5vd4gXqiDk0tVeeaSiesM0cAyYPRPehdxeLJv2p45aKZJD5ZNX7y?=
 =?us-ascii?Q?Cy9eLqzTaoDIAjOt5OneUY5Ml14txGPWVzDDrNPW19Da3j59o5kk0Z6f9pbx?=
 =?us-ascii?Q?WQz/0BilpyzBoLvbCf/wqQZ+ixYrUx2jrbU0wk23QUtsmzGeiREQFXJCxdq1?=
 =?us-ascii?Q?+6AaV+uh7LskXaPKzHGLT3zCI5Uzw6RECUrY6RrcocQTYA4h8ceHCCK2LVE/?=
 =?us-ascii?Q?tzedgscjjtdGsmPOXF3yRpSEVdMtmEBgmXrnVqR+aaJpmWgHFAaZ9WZ6ooAB?=
 =?us-ascii?Q?yFA0O2xd0pI2kwzLDB5sVnJkIshK2Z2VRFC6fGxKJmbeYog2/wxY2iQZFqY3?=
 =?us-ascii?Q?WVJKdNRtSTvnqnhFvnKCLi4hSXqNIzkEuVHcEmP/qFi4m2DU3Ym0OzMtzx+5?=
 =?us-ascii?Q?Kn7dFsZH55UDglZHLdjJz9YPyneoLm2grbY0177AHsMK/dL7EYzgZkY1LvfL?=
 =?us-ascii?Q?o2wIqLAwdQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: WsuQp4KV0KMcd4jmx0h9kY8dZQ57WFAfEIkzK5I50C7efc8h+ii5yvVUUI/hhnJvVXeX/T+/YTz3v/s/UH7XDHRuJK6r2+AQaatdyzLRjRsIMig4cZUtqs57J5jfsLqocUaC7u7GKj2LE5UWKHHdrfRX9wBG5wkPLPiYZzU/aZB+70LSHgPTMJ+X43UybjQtMZDHr+ACkzrm75kwTpQP6odRe20aziRYLx1Tr/gxHBmVxlaZftgotYhcnGgOlf3BejVNiv93Y1EzUFWCKCoY1Pm4iyuYtCDXjKSeG1baVZaLT8Cn0Lp3i8iQRMqu8Zujrnup/4wnhNI2M2n9oJYUtg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c33ee2d-6ce0-4d74-614c-08df51870cad
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:47:38.3998 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: x6REKa5Ln3Ujuzb6nQp3PXOU4VmxE4+MBsGlN8D48y60dXpsb9N3rsFthR6/hauxUhLEUMXVIGQoaGERfJAmZcXaQ2lg7aq2AfkCKznNPZA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR11MB743968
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
>From: Ruhl, Michael J
>Sent: Thursday, December 3, 2026 4:33 PM
>To: Vivi, Rodrigo <rodrigo.vivi@intel.com>; intel-xe@lists.freedesktop.org
>Cc: Gupta, Anshuman <Anshuman.Gupta@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>
>Subject: RE: [PATCH 01/15] drm/xe/vsec: Move the PMT record IDs to
>xe_vsec.h
>
>
>
>>-----Original Message-----
>>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>>Sent: Thursday, December 3, 2026 3:10 PM
>>To: intel-xe@lists.freedesktop.org
>>Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Poosa, Karthik
>><karthik.poosa@intel.com>; Ruhl, Michael J <michael.j.ruhl@intel.com>; Vi=
vi,
>>Rodrigo <rodrigo.vivi@intel.com>
>>Subject: [PATCH 01/15] drm/xe/vsec: Move the PMT record IDs to xe_vsec.h
>>
>>Callers of the PMT telemetry need to name the PMT record of the region
>>they read. Move the record IDs to xe_vsec.h, as enum xe_pmt_record, so
>>the callers and xe_vsec use the same names.
>>
>>No functional change.
>>
>>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>>---
>> drivers/gpu/drm/xe/xe_vsec.c | 25 ++++++++++---------------
>> drivers/gpu/drm/xe/xe_vsec.h | 14 ++++++++++++++
>> 2 files changed, 24 insertions(+), 15 deletions(-)
>>
>>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>>index 33a5237cf5b4..f8f10c16b9fd 100644
>>--- a/drivers/gpu/drm/xe/xe_vsec.c
>>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>>@@ -185,12 +185,6 @@ static struct intel_vsec_platform_info xe_vsec_info[=
]
>=3D
>>{
>> #define CRI_OOBMSM_GFSP_TELEMETRY_OFFSET	0x1600
>> #define CRI_PUNIT_CRASHLOG_OFFSET		0x0E60
>>
>>-enum record_id {
>>-	PUNIT,
>>-	OOBMSM_0,
>>-	OOBMSM_1,
>>-};
>>-
>> enum capability {
>> 	CRASHLOG,
>> 	TELEMETRY,
>>@@ -213,12 +207,13 @@ static int bmg_guid_decode(u32 guid, int *index,
>>u32 *offset)
>> 	*offset =3D 0;
>>
>> 	if (cap_type =3D=3D CRASHLOG) {
>>-		*index =3D record_id =3D=3D PUNIT ? BMG_IDX_CRASHLOG_PUNIT :
>>BMG_IDX_CRASHLOG_OOBMSM;
>>+		*index =3D record_id =3D=3D XE_PMT_PUNIT ?
>>BMG_IDX_CRASHLOG_PUNIT :
>>+
>>BMG_IDX_CRASHLOG_OOBMSM;
>> 		return 0;
>> 	}
>>
>> 	switch (record_id) {
>>-	case PUNIT:
>>+	case XE_PMT_PUNIT:
>> 		*index =3D BMG_IDX_TELEM_PUNIT;
>> 		if (cap_type =3D=3D TELEMETRY)
>> 			*offset =3D BMG_PUNIT_TELEMETRY_OFFSET;
>>@@ -226,13 +221,13 @@ static int bmg_guid_decode(u32 guid, int *index,
>>u32 *offset)
>> 			*offset =3D BMG_PUNIT_WATCHER_OFFSET;
>> 		break;
>>
>>-	case OOBMSM_0:
>>+	case XE_PMT_OOBMSM_0:
>> 		*index =3D BMG_IDX_TELEM_OOBMSM;
>> 		if (cap_type =3D=3D WATCHER)
>> 			*offset =3D BMG_OOBMSM_0_WATCHER_OFFSET;
>> 		break;
>>
>>-	case OOBMSM_1:
>>+	case XE_PMT_OOBMSM_1:
>> 		*index =3D BMG_IDX_TELEM_OOBMSM;
>> 		if (cap_type =3D=3D TELEMETRY)
>> 			*offset =3D BMG_OOBMSM_1_TELEMETRY_OFFSET;
>>@@ -253,7 +248,7 @@ static int cri_guid_decode(u32 guid, int *index, u32
>>*offset)
>> 	*offset =3D 0;
>>
>> 	if (cap_type =3D=3D CRASHLOG) {
>>-		if (record_id =3D=3D PUNIT) {
>>+		if (record_id =3D=3D XE_PMT_PUNIT) {
>> 			*index =3D CRI_IDX_CRASHLOG_PUNIT;
>> 			*offset =3D CRI_PUNIT_CRASHLOG_OFFSET;
>> 		} else {
>>@@ -263,13 +258,13 @@ static int cri_guid_decode(u32 guid, int *index,
>u32
>>*offset)
>> 	}
>>
>> 	switch (record_id) {
>>-	case PUNIT:
>>+	case XE_PMT_PUNIT:
>> 		*index =3D CRI_IDX_TELEM_PUNIT;
>> 		if (cap_type =3D=3D WATCHER)
>> 			*offset =3D CRI_PUNIT_WATCHER_OFFSET;
>> 		break;
>>
>>-	case OOBMSM_0:
>>+	case XE_PMT_OOBMSM_0:
>> 		*index =3D CRI_IDX_TELEM_OOBMSM;
>> 		switch (instance) {
>> 		case 0:
>>@@ -553,7 +548,7 @@ static int xe_pmt_read_reg(struct device *dev, u32
>>guid, u32 *reg, u32 offset)
>> 	if (!drm_dev_enter(&xe->drm, &idx))
>> 		return -ENODEV;
>>
>>-	inst =3D FIELD_GET(GUID_RECORD_ID, guid) =3D=3D PUNIT ?
>>+	inst =3D FIELD_GET(GUID_RECORD_ID, guid) =3D=3D XE_PMT_PUNIT ?
>> 		CRI_CRASHLOG_PUNIT_DISC_OFFSET :
>>CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
>> 	disc_addr +=3D inst + offset;
>>
>>@@ -592,7 +587,7 @@ static int xe_pmt_write_reg(struct device *dev, u32
>>guid, u32 reg, u32 offset)
>> 	if (!drm_dev_enter(&xe->drm, &idx))
>> 		return -ENODEV;
>>
>>-	inst =3D FIELD_GET(GUID_RECORD_ID, guid) =3D=3D PUNIT ?
>>+	inst =3D FIELD_GET(GUID_RECORD_ID, guid) =3D=3D XE_PMT_PUNIT ?
>> 		CRI_CRASHLOG_PUNIT_DISC_OFFSET :
>>CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
>> 	disc_addr +=3D inst + offset;
>>
>>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>>index 88e6f6a9e4dd..3715a597b7dd 100644
>>--- a/drivers/gpu/drm/xe/xe_vsec.h
>>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>>@@ -9,6 +9,20 @@
>> struct device;
>> struct xe_device;
>>
>>+/**
>>+ * enum xe_pmt_record - PMT record a region belongs to
>>+ * @XE_PMT_PUNIT: PUNIT
>>+ * @XE_PMT_OOBMSM_0: first OOBMSM
>>+ * @XE_PMT_OOBMSM_1: second OOBMSM
>>+ *
>>+ * The values match the Record-ID field of the PMT GUID.
>>+ */
>>+enum xe_pmt_record {
>>+	XE_PMT_PUNIT,
>>+	XE_PMT_OOBMSM_0,
>>+	XE_PMT_OOBMSM_1,
>
>Just a note.  The OOBMSM_0 and _1 reflect on the BMG features.
>
>CRI does not have the second usage.  So
>
>enum xe_pmt_bmg_record {
>	XE_PMT_BMG_PUNIT,
>	XE_PMT_BMG_OOBMSM_0,
>	XE_PMT_BMG_OOBMSM_1,
>};
>
>enum xe_pmt_cri_record {
>	XE_PMT_CRI_PUNIT,
>	XE_PMT_CRI_OOBMSM,
>};

This should be:

enum xe_pmt_cri_record {
	XE_PMT_CRI_PUNIT,
	XE_PMT_CRI_OOBMSM,
	XE_PMT_CRI_GFSP,
};

M

>would technically be more accurate.
>
>Not sure if this is worth updating...but I wanted to make sure that OOBMSM=
_1
>is not a CRI value.
>
>Other than that,
>
>Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
>
>>+};
>>+
>> void xe_vsec_init(struct xe_device *xe);
>> void xe_vsec_remove(struct xe_device *xe);
>> int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
>>--
>>2.56.0

