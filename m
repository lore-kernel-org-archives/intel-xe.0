Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762CB606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 04:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mCpQdlqP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3686B10E0C7;
	Fri, 11 Dec 2026 04:26:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75C3910E0D0
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 04:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796963174; x=1828499174;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TzJsi8+uZoW48BkEAsNW4+F7QgfwnIpG2JyyCZsJTKA=;
 b=mCpQdlqP/4Ag1WivpzI/sYKQMPBBmigOf6FrJD9btl37NdpunKPnPeYV
 c0AgQvF878kZjTUqXqytg8Y2zJEZHjo36IFAcNknHOMU3I8du5g2UbK/l
 vKpjqQ4fyJCqZy6gXI3lEtNuqQuj41FCMmFxGGu56MzMKy7tQu3Q7X5uv
 KyL/T8NBpkegLUsHd0QbbVvf/XTzJKg1sVO3+78b/JL1VLu0VkGTnaONm
 0eDPdOBdRDiQli0Yqqwf1UqayzYCGb1eLmW5I3tMz94vXecrSzDYF3Man
 GfuwaIR1s5tlxr1X6LTUNRK+a9U3Zuw+Lpx1+maZwGNxzdqHugWY4ETPz A==;
X-CSE-ConnectionGUID: rvorroM+SNKfAetVps7hqg==
X-CSE-MsgGUID: iFfzyygTQ4Sc3GjsYsmYZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="101510"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="101510"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 20:26:14 -0800
X-CSE-ConnectionGUID: b6sHNIwDRxagTrGdECP8HA==
X-CSE-MsgGUID: KAeqpVQzTqqRxNNXQUzIXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15646095"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 20:26:14 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 20:26:13 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 20:26:13 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.45) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 20:26:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j5BV2lZ8dszRNwATyVzEGUJKIO9L4I8xV1Esj2x4VUEmbT41qFw4eG4qztgVq6EZpiYmzRe8r0/+O3oBjTMRP4GZefUm33CDBwnrqqdTkZJTa1GxreAzhiOfKMJQKeKysHHMWCwITeStz6IAoQq1bjZ69GQDVv2SgnFuGXvV1jaMJd8mcgdarbAFgTnLMIHyjqRIchDj/qpt0p+u99DiRW5Rpkx65ZpovGtHvasi8dwsew/i0uGb5P+AMl2YwSGlqoRxHtrUQpuPP0+Ewn8hQ/at39UDYpfIKYNLKQ00mbovPRpKSbIQSlQWpKkKVdnYWdmOKUHOQOTGwtUA1QNLcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pCP8oKpPZlIN5WlIZODiP4jvbcYHR/WsIoAtvhoyVdE=;
 b=MPwhkOPLOYR22V6SCE7uuZasz/16rPYa49fi+Mgzph/pIPDFabkqIH/VX0qj6ZTl2G8+5wbeLkJRdy5LbuVfSRUoO0VZhyCPL1isuKJLo04cx/NWnNNr/H4OETQ0xrIgi+YQSbbOXj+YOPz1Ja1gpRFfoK7HgnM3RbDmjR89Vbbu8fUY8F5O3cd6qfqr8dKPxwb8cu7q5/F+LtYG1CwV1kK5XkvNreYSVqMyg//GVycie/5Xljzg58ijTT0NJvk4XdWDzsclHhE+qWGs3DXuL4ORyXGfZ9NL75fFme3mY7MYLLgsqruxv4vBuh6K6ulMOLNJ/7sALKjh2JSncPr64g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0SPRMB0031.namprd11.prod.outlook.com (2603:10b6:a03:3ef::10)
 by SA2PR11MB4812.namprd11.prod.outlook.com (2603:10b6:806:f8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 04:26:10 +0000
Received: from SJ0SPRMB0031.namprd11.prod.outlook.com
 ([fe80::1107:c311:de96:624]) by SJ0SPRMB0031.namprd11.prod.outlook.com
 ([fe80::1107:c311:de96:624%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 04:26:10 +0000
From: "Bommu, Krishnaiah" <krishnaiah.bommu@intel.com>
To: "Brost, Matthew" <matthew.brost@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Vishwanathapura, Niranjana" <niranjana.vishwanathapura@intel.com>
Subject: RE: [PATCH v7] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
Thread-Topic: [PATCH v7] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
Thread-Index: AQHdhvS6syYEkuJUNUmuDMidgeZiRrdVOEsAgAIIDHA=
Date: Fri, 11 Dec 2026 04:26:10 +0000
Message-ID: <SJ0SPRMB0031A67B5D2E2A7C3EF733E29D532@SJ0SPRMB0031.namprd11.prod.outlook.com>
References: <20261208092705.530717-1-krishnaiah.bommu@intel.com>
 <axnGGC+ZbZc3qM5/@gsse-cloud1.jf.intel.com>
In-Reply-To: <axnGGC+ZbZc3qM5/@gsse-cloud1.jf.intel.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0SPRMB0031:EE_|SA2PR11MB4812:EE_
x-ms-office365-filtering-correlation-id: 64c5c32a-2bdc-4d4c-5097-08df573ee22a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261021123027099003|261009223027099003|261021121427099003|22082099003|56012099006|261102123227099003|18002099003|261022105027099003|261028144727099003|261026121527099003|261022115727099003|261026140227099003|261022075727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: wsHnJBWuBoWCkKLryuLf6AesGNE9IUMr6julRm/4tm/LT7hg8xXr9kntqIS9QGX7wuPBaIlREbacocpQN/62Dk9ObsU/c/KY5e8mECIT5Cqeh+JdGYgfIQ9HKFhakF3weyZmR9RIohWK0iYWYGzRClWGDpcGvmUySSKQK5+e7iOjxzrKtd+2NOUggifSdlC6kr0tU6pl0D4B0L94Vh5SaPz1hoD1zBZVwOqJOK9PjeMVpCh9ryKWtMX9d/kHOXaU6kbs+dhZPQQc2HlBm79Gq9SkSmcH+ViOaVnvLwhK8nZ9mRpDAKVpJjn6ADZ672yZK+nfoGhHtX3W+MCxEH5pAHPa52K46PlN1RrzFbRLNtCrSmDQzWXIIfxN38nr5+50cbJJ2unDTlVzx7SE/74tgnLRE3S4PrCeECRWBfmX25X9n+DEXUsYaG5PAOU+Iq1W8CVLdLY2TYvlpF/lIyna8CQcwLisE5A8pf0tmOy4SAk0GgY8THNCZVymd0YwRFGRuo0IKeZVSF6JSXw4j39+5h7fOiH1Qq+pgG41sT5x02w0x21Ph6HTyOXmmy/vtCAzMLRtg81/JtuyXRBkAI0YdLVZiDZluzP35h1z5Lo2H0tiBpbkPQ9z4usYnXZoZfB1hguZz2h63bEFDp3TlT2GUE3xbB9T4RypU6R/7Ul1+u3ZYjKNdxc3OIZPSaW6Fdz4BH2slv3X17qUaPpnkUP53sv16a2Bzpf6IKPCzeNxVz0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0SPRMB0031.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261021123027099003)(261009223027099003)(261021121427099003)(22082099003)(56012099006)(261102123227099003)(18002099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022115727099003)(261026140227099003)(261022075727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?i3w4IW0jgJTAXkbZ1bYjatRAz+PsTBPze5GNjeQ9o5LM3V6FEWwFb2qOzdcH?=
 =?us-ascii?Q?87mSpA2EXwPSB/3WoPYgekHbOD/CsVCGNF2btDC62I4T9BE1t4JRTPQXJUF0?=
 =?us-ascii?Q?3U2Bq4tokQi9D+TqAhMNyqHmtnrJ4K87nJEyKoNDrjNk5iBcid88PjivSNr7?=
 =?us-ascii?Q?RTatYzoYs8dJ2VFeQf4kCTfNE6CRpmF6+giPD7XRGCzKvrtS6NKZXstmy+SQ?=
 =?us-ascii?Q?4YHXM0vr+6NCtUxVo/u0+I46ZftpZAbhBphcdz1HkCLrgqBAox4zJ3NX5maL?=
 =?us-ascii?Q?Oh86tFgdpa4rFPLF4lEsJF9U7ChpsGWGgwUxRI0049nI+/jDKYjCJjn7uE5q?=
 =?us-ascii?Q?/g2kCbZ52SDUtjzLtHdnNeJCTicpE01QwoHiqPb7kis3lhMTwGVIqU24Um0U?=
 =?us-ascii?Q?c5biz9FHNfcd0dGeMU4FUNAYwqy7VGzIFZ1AsmHNdi5RCazkDxWNHmRnpOao?=
 =?us-ascii?Q?JT5MqL2Q/0FZTuLgzmCdcLT91u+bKQtqxH9d9E+Q5PNTaCCdLMBVNArJ/55s?=
 =?us-ascii?Q?Ozvn3RyIcPlrwn474/XZmZB91KuybEulO+IDufGj0M/2HpU4l8oHZSa1MeSi?=
 =?us-ascii?Q?+jlVtQjpGOVVVU+5rC9EL3kbxTiI4ojUnegjfkik0DDRr72JoYJz6D14TMqu?=
 =?us-ascii?Q?yFH6U8xKbkuXezVCa2CZBkRa2ldVl6RnMcSpb1OzyVzC5Ugei+vIzhyLV4NC?=
 =?us-ascii?Q?j6wwrecra59G3WMasRK1K4ez4VZfhLH0utV0Ll3qb5sR2gdQsLjfQFW6mrW7?=
 =?us-ascii?Q?AI7Qp1IJSvGcqukCrrAZzJPTKK27F3DZ6UR0n1tM7P0XgDPvs9IwGfG2p9OK?=
 =?us-ascii?Q?HCQ3f90x3G8h8qaZcnkydvJfu0u86Zn5iDljGi4Cc2rWw2c2UW3W/eEBa455?=
 =?us-ascii?Q?ocNaJ0qjI8kpXuO5b6+vh1g9SvyOzgdtiaY+t+vc2VGucQd8IS09K4HU33rE?=
 =?us-ascii?Q?FVJ24/HlSM2jw82dwnHqvRXpxwFKScchnkql9habcO+y2h1ftZujzouDyQBM?=
 =?us-ascii?Q?55uysS8Nai3+nVrjQ49b0dAT6LrDFUbpNfJFAqsR4Yqz8MQ6fd9yrthSzvxa?=
 =?us-ascii?Q?iIQlZZ3x65LOKBtvFfS+fWuw7eLoBSKz6dMj6+waytX5zPdMmUi/QacWPm3l?=
 =?us-ascii?Q?0ObOrCc55/wZIXvfOp+Mj6RPfTw6ApgL1uhZeMWTZSs2Sp/ho/BTJg7S1gEn?=
 =?us-ascii?Q?hy/fLo8nvWvees9P+JjEcC5LRiYlEh/PflNB4K8wUiCC3JQNdw3DSdeezYJE?=
 =?us-ascii?Q?3siuJ7D7qJ2GNi0WW5BBNaXZJzKHHNciyB3i02wcPkBaSq6xsYyLb42NRxMp?=
 =?us-ascii?Q?l1GF9xROMypkhU7ALxd3weYPf9PT2Z82IYdLrUW3/P0LJl1xeuSYPunwftiw?=
 =?us-ascii?Q?phqHTqa2tRxtTlai8uqdQp4ITmfCf6Ju/k3zmBQdSk/uIN0LLGC72vDsN6Il?=
 =?us-ascii?Q?lcfek2ssVnpfDDIvGe9xet47fiDrtvYbbC5zYS/tyqRM/ZtMp63kVw1SXf1z?=
 =?us-ascii?Q?010F/kTqwWcKWvfhk2mUDABR37tgDekX/YJ7qTC5CNU0HgOjrmsv3Rbtqug7?=
 =?us-ascii?Q?UmEmklXrQbqrOFYElQiLptfr7vaCUfL+4il8eBmd8exOKVlRIAhquRNngTFb?=
 =?us-ascii?Q?hZmtiBONc893ELacLP9n3b5pumn+Ar9/xuBnBVAM3kWnOUXo5WErSPucK1Ds?=
 =?us-ascii?Q?HoJ4Ml2wvCDavzajPidIXIYR65Lti2TYFKRW+alW3Nqc9R+16WsmD1H7GHzy?=
 =?us-ascii?Q?mQwUdl3zeg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: EKzgla65PO50P/+2ZOL2KMJV7lbIeFjhSJW25slhcEampbx3/8uuWtdpHIbonDTaA1rmtRJJshXzQ6CXMt++lNqiW/G1SmrtwVRhI6xJ+6axWXba4sG+c/cSPTAOongKpVu9K1/fGNrkj0vAIeSiF8rYT2Zhvm9m+w7J2sB9v2vJA1oqvxubd1CUH/OjInSprnBUEZTAxGuNKweiStr9z6r3tu09C4NKHWUqar6M8IlA4Vu/c7Dy5K7ufzDns6LhoOMLSWDwBKrR1cLFsg6rBYBT22qH7gGssaAKAGJn68R0reD5ig8YG0uWxe+8Xup8CQZdC4hpXOJaXnYr8ZxGMg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0SPRMB0031.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 64c5c32a-2bdc-4d4c-5097-08df573ee22a
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 04:26:10.3706 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: J+Uz55ubeJYFLwhclzj6yXP+B6r9Pp3q1L6Tjw7GZZ1PvDGoOtJohtnCCPv8YYHy/U4dgVtN6j9JpVnRrMUEZ5vNL9gWWSw5HP7eAm0j+as=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4812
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Brost, Matthew <matthew.brost@intel.com>
> Sent: 10 December 2026 02:50
> To: Bommu, Krishnaiah <krishnaiah.bommu@intel.com>
> Cc: intel-xe@lists.freedesktop.org; Vishwanathapura, Niranjana
> <niranjana.vishwanathapura@intel.com>
> Subject: Re: [PATCH v7] drm/xe/hw_engine_group: Fix resume racing a
> pending suspend
>=20
> On Tue, Dec 08, 2026 at 02:57:05PM +0530, Bommu Krishnaiah wrote:
> > hw_engine_group_resume_lr_jobs_func() calls resume() on every queue
> > with lr.suspended set without checking that the queue's suspend has
> > completed. resume() requires the suspend to be done and asserts that
> > suspend_pending is clear unless the queue is killed, banned or wedged,
> > so a queue that still has a suspend in flight when the worker runs
> > trips
> > it:
> >
> >   Assertion `!ge->suspend_pending ||
> exec_queue_killed_or_banned_or_wedged(q)' failed!
> >   WARNING: drivers/gpu/drm/xe/xe_guc_submit.c at
> __guc_exec_queue_resume
> >   Workqueue: xe-resume-lr-jobs-wq hw_engine_group_resume_lr_jobs_func
> >
> > This is hit around a GT reset: a SUSPEND queued while GuC submission
> > is stopped cannot run, yet the wait for it returns early.
>=20
> I do seee the problem but I don't think 100+ lines is the right fix. How =
about
> this?
>=20
> This should make the 'suspend_wait_*' calls wait for the GT reset to stop=
 the
> queue + remove pending suspend message.
>=20
> Can you give this a try?
>=20
> Matt
>=20
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c
> b/drivers/gpu/drm/xe/xe_guc_submit.c
> index 179e1657a0fe..a45230516e83 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -2549,8 +2549,7 @@ static int
> guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
>          * case and the queue is torn down asynchronously.
>          */
>  #define WAIT_COND \
> -       (!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
> -        xe_guc_read_stopped(guc))
> +       (!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))
>=20
>  retry:
>         if (blocking) {
> @@ -2745,6 +2744,7 @@ static const struct xe_exec_queue_ops
> guc_exec_queue_ops =3D {  static void guc_exec_queue_stop(struct xe_guc *=
guc,
> struct xe_exec_queue *q)  {
>         struct xe_gpu_scheduler *sched =3D &q->guc->sched;
> +       struct xe_sched_msg *msg =3D q->guc->static_msgs +
> + STATIC_MSG_SUSPEND;
>         bool do_destroy =3D false;
>=20
>         /* Stop scheduling + flush any DRM scheduler operations */ @@ -27=
56,6
> +2756,11 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct
> xe_exec_queue *q)
>                         do_destroy =3D true;
>         }
>         xe_sched_msg_lock(sched);
> +       if (!list_empty(&msg->link)) {
> +               list_del_init(&msg->link);
> +               if (msg->opcode & MSG_PM_REF)
> +                       xe_pm_runtime_put(guc_to_xe(guc));
> +       }
>         if (q->guc->suspend_pending) {
>                 set_exec_queue_suspended(q);
>                 suspend_fence_signal(q);
>=20

thank  you for the patch, with suggested changes tests is passing I am not =
seeing below assert and igt@xe_exec_system_allocator@once-new-busy-nomemset=
 test is passing=20
<6> [46.654674] [IGT] xe_exec_system_allocator: starting subtest once-new-b=
usy-nomemset
<4> [46.656069] ------------[ cut here ]------------
<4> [46.656072] xe 0000:03:00.0: Assertion `!ge->suspend_pending || exec_qu=
eue_killed_or_banned_or_wedged(q)` failed!
platform: BATTLEMAGE subplatform: 1

>=20
> >
> > Make the worker wait for the suspend, sitting out the reset with a
> > bounded wait, then always resume. If a reset left an earlier RESUME
> > queued, cancel the SUSPEND that never ran instead of queueing a second
> > RESUME.
> >
> > Fixes: d16ef1a18e39 ("drm/xe/exec: Switch hw engine group execution
> > mode upon job submission")
> > Assisted-by: LLM
> > Cc: Matthew Brost <matthew.brost@intel.com>
> > Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
> > Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_exec_queue_types.h |   4 +
> >  drivers/gpu/drm/xe/xe_guc_submit.c       | 136 ++++++++++++++++++-----
> >  drivers/gpu/drm/xe/xe_guc_types.h        |   7 ++
> >  drivers/gpu/drm/xe/xe_hw_engine_group.c  |  11 +-
> >  4 files changed, 131 insertions(+), 27 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h
> > b/drivers/gpu/drm/xe/xe_exec_queue_types.h
> > index 44a41ddc7a05..601b11617510 100644
> > --- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
> > +++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
> > @@ -337,6 +337,10 @@ struct xe_exec_queue_ops {
> >  	 * different process than the caller: a signal to the caller must not
> >  	 * abandon the wait, which would leave the other process's queue
> >  	 * suspended forever (cross-process DoS). A timeout bans like
> suspend_wait.
> > +	 * Unlike @suspend_wait it does not return early while the GuC is
> stopped
> > +	 * for a GT reset, as the suspend has not run yet in that case. The w=
ait
> > +	 * gives up, banning the queue, if the device is wedged or the GuC
> stays
> > +	 * stopped for too long, and returns once the queue is banned or
> wedged.
> >  	 */
> >  	int (*suspend_wait_blocking)(struct xe_exec_queue *q);
> >  	/**
> > diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c
> > b/drivers/gpu/drm/xe/xe_guc_submit.c
> > index 2eb2e9ca3464..86eccc9f46c5 100644
> > --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> > +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> > @@ -319,6 +319,8 @@ int xe_guc_submit_init(struct xe_guc *guc)
> >  	if (err)
> >  		return err;
> >
> > +	spin_lock_init(&guc->submission_state.stopped_lock);
> > +
> >  	err =3D guc_id_mgr_init(guc);
> >  	if (err)
> >  		return err;
> > @@ -2473,10 +2475,26 @@ static bool __guc_exec_queue_resume(struct
> xe_exec_queue *q)
> >  	xe_gt_assert(guc_to_gt(guc), ge->suspend_count > 0);
> >  	last =3D (--ge->suspend_count =3D=3D 0);
> >  	if (last) {
> > -		bool added =3D guc_exec_queue_try_add_msg(q, msg,
> RESUME);
> > +		struct xe_sched_msg *smsg =3D ge->static_msgs +
> STATIC_MSG_SUSPEND;
> > +		bool cancelled =3D false;
> > +
> > +		/* A SUSPEND trapped by a GT reset stop never ran, so cancel
> it. */
> > +		if (!list_empty(&smsg->link)) {
> > +			list_del_init(&smsg->link);
> > +			if (smsg->opcode & MSG_PM_REF)
> > +				xe_pm_runtime_put(guc_to_xe(guc));
> > +			WRITE_ONCE(ge->suspend_pending, false);
> > +			suspend_wait_wake(q);
> > +			cancelled =3D true;
> > +		}
> > +
> > +		/* The stop left the queue suspended, so a RESUME must still
> run. */
> > +		if (!cancelled || list_empty(&msg->link)) {
> > +			bool added =3D guc_exec_queue_try_add_msg(q, msg,
> RESUME);
> >
> > -		/* slot must be free at 1->0 */
> > -		xe_gt_assert(guc_to_gt(guc), added);
> > +			/* slot must be free at 1->0 */
> > +			xe_gt_assert(guc_to_gt(guc), added);
> > +		}
> >  	}
> >  	xe_sched_msg_unlock(sched);
> >
> > @@ -2544,12 +2562,13 @@ static void
> guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
> >  	 * so suspend_pending stays set until teardown. The waiter that timed
> >  	 * out is the caller, so no wake up is needed either.
> >  	 *
> > -	 * @q is the primary here; it owns the group's GuC context, so a fail=
ure
> > -	 * to suspend it wedges the whole group. Ban and tear down the
> entire
> > -	 * group in the multi-queue case.
> > +	 * A failure to suspend a multi-queue queue wedges the whole group,
> so
> > +	 * ban and tear down the entire group.
> >  	 */
> >  	if (xe_exec_queue_is_multi_queue(q)) {
> >  		set_exec_queue_group_banned(q);
> > +		/* @q may be off the group list while TDR stops its scheduler.
> */
> > +		set_exec_queue_banned(q);
> >  		xe_guc_exec_queue_group_trigger_cleanup(q);
> >  	} else {
> >  		set_exec_queue_banned(q);
> > @@ -2557,11 +2576,81 @@ static void
> guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
> >  	}
> >  }
> >
> > +/*
> > + * A kill does not clear suspend_pending, the queue may still be
> > +running on the
> > + * hardware, so exec_queue_killed() is what ends the wait in that
> > +case and the
> > + * queue is torn down asynchronously.
> > + */
> > +#define WAIT_DONE \
> > +	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))
> > +#define WAIT_COND (WAIT_DONE || xe_guc_read_stopped(guc))
> > +
> > +/*
> > + * A banned or wedged queue is being torn down and resume() tolerates
> > +it with a
> > + * pending suspend, so the blocking wait need not sit on it either.
> > + */
> > +#define WAIT_DONE_BLOCKING \
> > +	(WAIT_DONE || exec_queue_banned(q) || exec_queue_wedged(q))
> > +
> > +/* Longest a blocking suspend wait sits out a GuC stopped for a reset.=
 */
> > +#define GUC_SUSPEND_STOPPED_MAX	(HZ * 30)
> > +
> > +/*
> > + * Blocking wait that rides out GT resets. A SUSPEND queued while GuC
> > +submission
> > + * is stopped cannot run, so a stop must not count as completion, and
> > +the time
> > + * spent stopped is not charged against @timeout. Returns 0, so that
> > +the caller
> > + * bans @q, if the device is wedged or the GuC has been stopped for
> > + * GUC_SUSPEND_STOPPED_MAX since the reset began; that limit is per
> > +reset, not
> > + * per queue.
> > + */
> > +static long guc_exec_queue_wait_suspend_unstopped(struct
> xe_exec_queue *q,
> > +						  long timeout)
> > +{
> > +	struct xe_guc *guc =3D exec_queue_to_guc(q);
> > +	struct xe_device *xe =3D guc_to_xe(guc);
> > +	wait_queue_head_t *wq =3D IS_SRIOV_VF(xe) ? &guc->ct.wq : &q->guc-
> >suspend_wait;
> > +	long slice, ret;
> > +
> > +	while (timeout > 0) {
> > +		unsigned long flags, since =3D 0;
> > +		long left =3D 0;
> > +		bool stopped;
> > +
> > +		/* Don't ban a queue that is already done or being torn down.
> */
> > +		if (WAIT_DONE_BLOCKING)
> > +			return 1;
> > +
> > +		spin_lock_irqsave(&guc->submission_state.stopped_lock,
> flags);
> > +		stopped =3D xe_guc_read_stopped(guc);
> > +		if (stopped)
> > +			since =3D guc->submission_state.stopped_since;
> > +		spin_unlock_irqrestore(&guc-
> >submission_state.stopped_lock, flags);
> > +
> > +		slice =3D min_t(long, timeout, HZ / 4);
> > +		if (stopped) {
> > +			left =3D (long)(since + GUC_SUSPEND_STOPPED_MAX -
> jiffies);
> > +			if (xe_wedged(xe) || left <=3D 0)
> > +				return 0;
> > +			slice =3D min_t(long, slice, left);
> > +		}
> > +
> > +		ret =3D wait_event_timeout(*wq, WAIT_DONE_BLOCKING,
> slice);
> > +		if (ret)
> > +			return ret;
> > +
> > +		if (!stopped)
> > +			timeout -=3D slice;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> >  /*
> >   * Wait for @q's own suspend to complete: suspend_pending cleared, or
> > the queue
> > - * killed / GuC stopped. With @blocking, wait uninterruptibly and do
> > not handle
> > - * VF recovery (for callers that must complete on behalf of a
> > possibly
> > - * cross-process queue); otherwise wait interruptibly.
> > + * killed / GuC stopped. With @blocking, wait uninterruptibly, do not
> > + handle VF
> > + * recovery (for callers that must complete on behalf of a possibly
> > + * cross-process queue) and do not treat a GuC stop as completion,
> > + see
> > + * guc_exec_queue_wait_suspend_unstopped(). Otherwise wait
> interruptibly.
> >   *
> >   * Returns 0 on completion or -ETIME on timeout. Interruptible waits m=
ay
> also
> >   * return -EAGAIN (VF recovery in progress, retry) or -ERESTARTSYS
> > (aborted by a @@ -2587,22 +2676,9 @@ static int
> guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
> >  	if (q->vm)
> >  		timeout +=3D msecs_to_jiffies(q->vm-
> >preempt.min_run_period_ms);
> >
> > -	/*
> > -	 * A kill does not clear suspend_pending, the queue may still be
> running
> > -	 * on the hardware, so exec_queue_killed() is what ends the wait in
> that
> > -	 * case and the queue is torn down asynchronously.
> > -	 */
> > -#define WAIT_COND \
> > -	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q)
> || \
> > -	 xe_guc_read_stopped(guc))
> > -
> >  retry:
> >  	if (blocking) {
> > -		if (IS_SRIOV_VF(xe))
> > -			ret =3D wait_event_timeout(guc->ct.wq, WAIT_COND,
> timeout);
> > -		else
> > -			ret =3D wait_event_timeout(q->guc->suspend_wait,
> WAIT_COND,
> > -						 timeout);
> > +		ret =3D guc_exec_queue_wait_suspend_unstopped(q, timeout);
> >  	} else if (IS_SRIOV_VF(xe)) {
> >  		ret =3D wait_event_interruptible_timeout(guc->ct.wq,
> WAIT_COND ||
> >  						       vf_recovery(guc),
> timeout); @@ -2621,6 +2697,8 @@ static
> > int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool
> blocki
> >  		goto retry;
> >
> >  #undef WAIT_COND
> > +#undef WAIT_DONE
> > +#undef WAIT_DONE_BLOCKING
> >
> >  	return ret < 0 ? ret : 0;
> >  }
> > @@ -2675,7 +2753,8 @@ static int guc_exec_queue_suspend_wait(struct
> xe_exec_queue *q)
> >   * process (e.g. cleanup/undo paths). An interruptible wait could retu=
rn
> >   * -ERESTARTSYS if the calling task is signalled, leaving that queue s=
uspended
> >   * forever (cross-process DoS). VF recovery is deliberately not
> > handled (no
> > - * -EAGAIN) since a blocking caller cannot retry.
> > + * -EAGAIN) since a blocking caller cannot retry. It also keeps
> > + waiting while
> > + * the GuC is stopped, as the suspend has not run yet.
> >   */
> >  static int guc_exec_queue_suspend_wait_blocking(struct xe_exec_queue
> > *q)  { @@ -2843,6 +2922,7 @@ static void guc_exec_queue_stop(struct
> > xe_guc *guc, struct xe_exec_queue *q)
> >
> >  static int guc_submit_reset_prepare(struct xe_guc *guc)  {
> > +	unsigned long flags;
> >  	int ret;
> >
> >  	/*
> > @@ -2852,7 +2932,11 @@ static int guc_submit_reset_prepare(struct
> xe_guc *guc)
> >  	 * Atomic is not ideal, but it works to prevent against concurrent re=
set
> >  	 * and releasing any TDRs waiting on guc->submission_state.stopped.
> >  	 */
> > +	spin_lock_irqsave(&guc->submission_state.stopped_lock, flags);
> >  	ret =3D atomic_fetch_or(1, &guc->submission_state.stopped);
> > +	if (!ret)
> > +		guc->submission_state.stopped_since =3D jiffies;
> > +	spin_unlock_irqrestore(&guc->submission_state.stopped_lock, flags);
> >  	smp_wmb();
> >  	wake_up_all(&guc->ct.wq);
> >
> > @@ -3167,12 +3251,14 @@ static void guc_exec_queue_start(struct
> > xe_exec_queue *q)  int xe_guc_submit_start(struct xe_guc *guc)  {
> >  	struct xe_exec_queue *q;
> > -	unsigned long index;
> > +	unsigned long index, flags;
> >
> >  	xe_gt_assert(guc_to_gt(guc), xe_guc_read_stopped(guc) =3D=3D 1);
> >
> >  	mutex_lock(&guc->submission_state.lock);
> > +	spin_lock_irqsave(&guc->submission_state.stopped_lock, flags);
> >  	atomic_dec(&guc->submission_state.stopped);
> > +	spin_unlock_irqrestore(&guc->submission_state.stopped_lock, flags);
> >  	xa_for_each(&guc->submission_state.exec_queue_lookup, index, q) {
> >  		/* Prevent redundant attempts to start parallel queues */
> >  		if (q->guc->id !=3D index)
> > diff --git a/drivers/gpu/drm/xe/xe_guc_types.h
> > b/drivers/gpu/drm/xe/xe_guc_types.h
> > index 6da43691e54c..9e179f8a4598 100644
> > --- a/drivers/gpu/drm/xe/xe_guc_types.h
> > +++ b/drivers/gpu/drm/xe/xe_guc_types.h
> > @@ -85,6 +85,13 @@ struct xe_guc {
> >  		struct xarray exec_queue_lookup;
> >  		/** @submission_state.stopped: submissions are stopped */
> >  		atomic_t stopped;
> > +		/**
> > +		 * @submission_state.stopped_lock: serializes changes of
> @stopped with
> > +		 * @stopped_since, so that readers see a matching pair
> > +		 */
> > +		spinlock_t stopped_lock;
> > +		/** @submission_state.stopped_since: jiffies when @stopped
> was set */
> > +		unsigned long stopped_since;
> >  		/**
> >  		 * @submission_state.reset_blocked: reset attempts are
> blocked;
> >  		 * blocking reset in order to delay it may be required if running
> > diff --git a/drivers/gpu/drm/xe/xe_hw_engine_group.c
> > b/drivers/gpu/drm/xe/xe_hw_engine_group.c
> > index 418ff427ae30..fdbbd80a16e0 100644
> > --- a/drivers/gpu/drm/xe/xe_hw_engine_group.c
> > +++ b/drivers/gpu/drm/xe/xe_hw_engine_group.c
> > @@ -44,6 +44,13 @@ hw_engine_group_resume_lr_jobs_func(struct
> work_struct *w)
> >  		if (!READ_ONCE(q->lr.suspended))
> >  			continue;
> >
> > +		/*
> > +		 * resume() needs the suspend to have completed. A failed
> wait
> > +		 * bans the queue, which resume() tolerates, so ignore the
> result
> > +		 * and always resume to keep the suspend counts balanced.
> > +		 */
> > +		q->ops->suspend_wait_blocking(q);
> > +
> >  		WRITE_ONCE(q->lr.suspended, false);
> >  		q->ops->resume(q);
> >  	}
> > @@ -293,8 +300,8 @@ static int
> xe_hw_engine_group_suspend_faulting_lr_jobs(struct xe_hw_engine_group
> >  	 *  - suspend_wait_blocking() fails: on a GuC timeout it bans the que=
ue
> >  	 *    and triggers cleanup, so the queue is being torn down; or
> >  	 *  - reset_status() is true: the queue was
> reset/killed/banned/wedged.
> > -	 *    suspend_wait() can return success in this case via its killed/
> > -	 *    stopped wait condition while suspend_pending is still set, and =
the
> > +	 *    suspend_wait_blocking() can return success in this case via its
> > +	 *    killed wait condition while suspend_pending is still set, and t=
he
> >  	 *    queue is being torn down anyway, so its state is resolved by
> >  	 *    teardown rather than by a resume here.
> >  	 * In either case leave the queue marked suspended.
> > --
> > 2.43.0
> >
