Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A310606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 06:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=glI9PR1Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D356610E05C;
	Tue,  1 Dec 2026 06:38:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDBAF10E05C
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 06:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796107125; x=1827643125;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Kk8zysyi//Mkg2kg1Oh8WUmtDccPW2KmfEeDL59CacM=;
 b=glI9PR1ZP/dTLT5FFyLEAUU8qBL+JXCME+HHuB+YqmPM3BiP+f704ex8
 0F6azSaQI6c1WKJ3C/E+g8FSrPVSyQu/i6F8z80Udh06x0L7qTImiWHZN
 67my9ek5lWrTV58dvb4yXugk+pssyqlgDHIYHKTACXHd4KFcHXPAnXK5L
 hKpI9aJlAQLpckqcWe1H31qIIABE28+ySZr1F4aHLt7K1tiouRZaBLUCy
 HsRfM5kZoP4WiSDWfP06k9jZKFWwFmgzUQHJoobA2rS7g5nQeWzWr7XcE
 5iM8V7HBbQVygmLAzSgLKvlcy1b+Jy7J56a0f6n1pqf+rY1cRaHla+Plj g==;
X-CSE-ConnectionGUID: ktcHlKHCR7CtgfJSN77T4w==
X-CSE-MsgGUID: GM5BZeWbQdmc0vk3vxnQTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4975369"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4975369"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 22:38:44 -0800
X-CSE-ConnectionGUID: iCU1hoR6Q+GdHLNkhQXoEA==
X-CSE-MsgGUID: Q9DRM0D+RqSjAczI1zqDJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13454051"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 22:38:44 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 22:38:43 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 22:38:43 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.47) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 22:38:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LCzIohKN2cHc23WuHWU/dvzNst3odMLMwshN1LpV3qHP9hZmvP+N53POwUgJaEMOT4iOmXFvod9t2Q7AlmDUDNXGOqId6+ehOfGl35bWb4mzSEjhlPSutRv1ltcyGBLeF+NHwVpAIo+BkjIFHfDWx3r/6y5YIzNcrXIk2FtYpPYJ3VFbAkIXzaTp8aZa0uY+9FZtYH93F+Wxmu/PTFKLkWLpzt6oNtqIiKYWtBK9toKXbLd8u/YPj8NKbffoitUEf/ftFsZLvhYaYniUJ6Y1Xl4LJF5T5k8/fKNy5xJ2TllSIfYs/2R9sV/sls95rFKpoVUGPS9LRVvQkdjK+V31Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kk8zysyi//Mkg2kg1Oh8WUmtDccPW2KmfEeDL59CacM=;
 b=ARKGdWLsldz3voSPbVHFvMhZ5Or6hZOkp2+YSLbS8Rc+Ct59OFiqB5N5ZkhTteMICJnDxE7h8bhlwKcpCy9SGuyolir7O8sE8yPZuE9Cgrz3YzDp2nzbOM/q9EUmlQyLlbmCObEt9BO0pYJY3ElPM1JG76sE+EQuTfa057nCOGRnhmEGNKC1M0pVnVIQyvLNefLDD4nc8WqPRh/rKY84AxrA5D5kJuKzUjpcqFu7K4HpbkDNifPad1vUtdsxOxIkWUC49Lsgxbkc/W+L/7aGZS2RWS8FEbjOfCEpSdw/t3muX2W7JLmTm7jByR2d5tYMLxC3cpdpdjMgwipiA0j7GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH9PR11MB985771.namprd11.prod.outlook.com
 (2603:10b6:510:427::14) by CY5PR11MB6187.namprd11.prod.outlook.com
 (2603:10b6:930:25::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 06:38:41 +0000
Received: from PH9PR11MB985771.namprd11.prod.outlook.com
 ([fe80::4856:2d52:d991:8dad]) by PH9PR11MB985771.namprd11.prod.outlook.com
 ([fe80::4856:2d52:d991:8dad%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 06:38:41 +0000
From: "Gote, Nitin R" <nitin.r.gote@intel.com>
To: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>, "Sousa, Gustavo"
 <gustavo.sousa@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
Subject: RE: [V3] drm/xe/nvl-p: Add Wa_14028564128
Thread-Topic: [V3] drm/xe/nvl-p: Add Wa_14028564128
Thread-Index: AQHdfnLtvWUi8DP/kUudPno651kojbdCAL8AgAWfW4CAAAypEA==
Date: Tue, 1 Dec 2026 06:38:41 +0000
Message-ID: <PH9PR11MB985771B79D02C8A21017B6D716D04D2@PH9PR11MB985771.namprd11.prod.outlook.com>
References: <20261127132613.3957154-2-tejas.upadhyay@intel.com>
 <87tsl2iayl.fsf@intel.com>
 <DM3PPF4C5964328AECD4954561C6B597062814D2@DM3PPF4C5964328.namprd11.prod.outlook.com>
In-Reply-To: <DM3PPF4C5964328AECD4954561C6B597062814D2@DM3PPF4C5964328.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH9PR11MB985771:EE_|CY5PR11MB6187:EE_
x-ms-office365-filtering-correlation-id: bf212861-71f3-4fc8-c338-08df4f75bd68
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|38070700021|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|11063799006|4143699003|18002099003|6133799003;
x-microsoft-antispam-message-info: ZRxmn3g5BqX1Seo8QB3dOd3iF+0Q6TPB+JKCw9PmYvl2fPfiyDGKKMe+rcWeqKlEDSEg+DKToOmy3NivwXmjM0V/VqGOQm+X3SqCusmsXniYcCNqDvrJjXOw9JFIG25BPyQ+Uk+mp8iByC3PhemyeQn6G7aDHZhJdWCK2cQalRFIkTWOj5JWxZjrkEfk87cXFCD5wGLmaWt0mSJERDhnqsAUC66erewBXef+rdzzvGxemXKrVho6dHCmIsygyY8HPywjNwwMSoxP8U59yYbWizY7nf5pVz47X16sOUfIu1XUcHg40geHsOwKKje/Nyd3FWrY3tnr1zuk4ug+fw7orBOFmIRlueF/QFRFSJq0QrisPHi8vsydM0UqSbdT0ix2PWpszjduym9VuqBBcXBI1A24LGYKYFUZdgVQ+zE6j5v50NUKzAUknhhI4q49sVQ0Ct2J3IA/DPUNzsQ0Bao7W2DbetdYoO8114rk2QZiOpsbQQP8qh8RMRehv5UrkJP/TUnCITljlCT2RUb+bFb4uVYBHaKc0RrTXoZFKzCBHLYJ7E7f2egp7rfitLCCaWMDnS9FddPjdcmhNFzd8by9mC5xEs/H+Mo3n08REdWXoqlhQOutdkSWlGho/GzrkLZY1BB517bKkxK9r9R4FXGMM6W1+NeNRWPBWyP21/AlhBqlsRaFaM7KUWEPQL9TOvhba7ppXQWfhKUPsi2qqa4QFsaxk1IAgjNFKM16qS20COc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH9PR11MB985771.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(38070700021)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?dgX+5vTUo6AwGiCwK1DGwexO1QCVeGOU1+EIPAZTZsUosXpWCEltoutS81lI?=
 =?us-ascii?Q?ibvB15sh4+ni8koEgAvLQqQkqAaqqobwHNys7plFpq0SGoS4CF4J77PdDyvb?=
 =?us-ascii?Q?19gMcocIU3I+Ee5bi+MiRsvckegq3iK33QdjJECVa/tgiVwxBzbjm6gOYzOP?=
 =?us-ascii?Q?D7RjvFvLKzA7e4/QHP+s4dsrJTryL/1KFIwrNPPCUl1X066eI1MQq+Ma6ldh?=
 =?us-ascii?Q?0t0dwthwe4YQ8eHg7g/bvDvPtHm+tU/RvVtY11sxcMgOwypk5sHzMfXZ5qLp?=
 =?us-ascii?Q?UpO+yan1Mtdmp5q9HjeV2jJkP25W2E2eZGI9ulLXJdwwbrh/QXB1QArntCGQ?=
 =?us-ascii?Q?9gVD8jHFxOMA93PBGcG3mPuTIYjbaqo+WK4i6j8WUiTMWGc1GoyGXn88PQ9Z?=
 =?us-ascii?Q?MqTUsgu5zoBxTy7JSDHqjdYgv2mks/51J+FFmLdKBTg2hLsmyJ5zvt6Bb1vZ?=
 =?us-ascii?Q?AFbegGRc/taKKyszBKgt5IU0xloqhaurLJM+8JK/JPUmVXUGkaX75akY6vuo?=
 =?us-ascii?Q?KaxvHzsFZE3Wt7ymHqaFxxLOASJEhftynj994os0gRlhyEn4xclgQAJGO8Cq?=
 =?us-ascii?Q?mx+47sl8xQdyzj99vM5XMXT4RHGUmp7mX/7MfeRQ12sufggH5yHtCPSINXwK?=
 =?us-ascii?Q?GVMz18ksbYV++AxBEYqMEGIm5SJ5KnCZiVFc6cCX5EoL3pHjgKq1wUVZ6FbY?=
 =?us-ascii?Q?KzTIZcps+TCN5pzmQCHmE6uO4ibojRbbQ3H90jaVuLtnZpUKgW9ruLue11Y1?=
 =?us-ascii?Q?j2OHwT/d13jVOW94JbuXf8EPmB3O34w22V+vjxRtqpxHuwBNMrJ2tDSpvHFS?=
 =?us-ascii?Q?iI5Ow0TQWYaVhCy+xHVwkkQ7TLNxajvRQcsBRPWmJobKGBa/4kndYQ3S3TWk?=
 =?us-ascii?Q?35N7RE9mVeAInbEWg/M0IyiylvDmb4Hr7furewmQ4xrKVbA2e4lQBcvj56sh?=
 =?us-ascii?Q?nsx6gunjpigxaUiiYrBq//hB9iS78Qq8ZU0VkFoc4UMRqForRldRQGBvICZM?=
 =?us-ascii?Q?zN0TonbD4hQAlGcWbv3xoSYJ7ztqAvfyaUk5igYQFs3N3kEZYKXobPW0JrHy?=
 =?us-ascii?Q?wdmE9LhEHAdFNyMK4A33juIhx++IW/eii7zoPRdJhX0c+QSmXjGJW+CGAnZ/?=
 =?us-ascii?Q?RrJcoNTz3O7n2NE8AUHWksNN+ohKRXFVkvawaq+3XyAvfJnS+18VgAZrEo3h?=
 =?us-ascii?Q?w5+5mUeoVO9UPcT1XUTAQpkTs8vM1Tzor3kuOmMDoWoVqBifiLly7z4pYZ2u?=
 =?us-ascii?Q?3+keg1+pnjVDVTLqkTebLHQldV4LP6qPfZ1h+oxfmhLdx0nVzCfOz2wcBmhX?=
 =?us-ascii?Q?sPCPX1AJzTJH2vRaX633HMu/d4v8JG7T7mUxjB33R7XY3VQDNaHze4La0ElM?=
 =?us-ascii?Q?/cicZYLUDLAu3dpUruf1Yju91CznUPQyONjRLgvVo/frdrdLfRdeCdWEihiP?=
 =?us-ascii?Q?tknxv5EGIK14PAEEplvXEjY0O+xjP4T3mmonl3vQsz6USwKgGjzJXAwTVMcF?=
 =?us-ascii?Q?wf/OTHmKO0+WzA0iGetHQalnvgiiIqSHgZhzK6wmccgO5GIiWYZ3nKF6ktTd?=
 =?us-ascii?Q?kTGEymcKWDK0wpPvH+4KXY4LIH+Sc0NFxVuzQ8dGi3/X1/Fmcc6dLSy0qzWX?=
 =?us-ascii?Q?rwnvmdWruts/5NGAyE2CMRCpRHCDzeMwN4/Q14f3EmykXNTJiaxQ+h5gc0iJ?=
 =?us-ascii?Q?9LgZnB2c9vlWPn35hRWsJAOqOApL/k2jAewYdJK/2Am/VjgyaVF2fEA7jO8T?=
 =?us-ascii?Q?MketUsk4Ng=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hpF2X5B7fvEV0UnaqB+FUkpX0jvlgsAhyqlq0CwuDHJefPbK2fN6EqDNcY7PeVOEf36wtnq0DkMLmVmy5GdOoLQJIZJsLln/kmoRQ72c4iz7KTAajlm14U678Lj6VpTQiEBr1Lk9N7on4YcHXMAduGeqCz5K8I5MYhDjvrpHHZ1XnNzUpawn8CQhECql6Ja/OzJ8YirHDLzhDNSncPtMmk2J3yDLoeCcswZ9IdDfOI1o+EEj4BtTURwEtJTfjnekxmO/hXgKs89/kdSUDxhtLGS3X1n/oPJIhn1783UliYqySaR9MHRN/C3eOeDplF+zVemfjbanBO+6RF84QKKZ/A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH9PR11MB985771.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf212861-71f3-4fc8-c338-08df4f75bd68
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 06:38:41.7284 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ky6/Kr2N3FHTn9MxrZhWL/oa88j3L1ZF0fXwmm+jbjt+R0ZX6zaX7KaId7gDkgViAUl6mvnX2pmlOWRrS/cAWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6187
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
> From: Upadhyay, Tejas <tejas.upadhyay@intel.com>
> Sent: Tuesday, December 1, 2026 10:13 AM
> To: Sousa, Gustavo <gustavo.sousa@intel.com>; intel-xe@lists.freedesktop.=
org
> Cc: Gote, Nitin R <nitin.r.gote@intel.com>
> Subject: RE: [V3] drm/xe/nvl-p: Add Wa_14028564128
>=20
>=20
>=20
> > -----Original Message-----
> > From: Sousa, Gustavo <gustavo.sousa@intel.com>
> > Sent: 27 November 2026 20:22
> > To: Upadhyay, Tejas <tejas.upadhyay@intel.com>; intel-
> > xe@lists.freedesktop.org
> > Cc: Gote, Nitin R <nitin.r.gote@intel.com>; Upadhyay, Tejas
> > <tejas.upadhyay@intel.com>
> > Subject: Re: [V3] drm/xe/nvl-p: Add Wa_14028564128
> >
> > Tejas Upadhyay <tejas.upadhyay@intel.com> writes:
> >
> > > Wa_14028564128 requires all 2-way coherent PAT entries to be
> > > programmed
> >
> > I would add ", except for PTA modes, " here.
> >
> > > as non-promotable 1-way coherent entries with L3:UC. It applies to
> > > all steppings of graphics version 35.10.
> > >
> > > On Xe3p LPG this affects PAT indices 2, 7, 23, 27 and 31.
> > >
> > > V3:
> > > - Apply Wa_14028564128 before Wa_14026539277 and document the
> > ordering
> > > - Drop xe_pat_wa_14028564128_safe_userptr_index()
> > >
> > > V2:
> > > - Add missing pat indexes to no_promote as asked by WA
> > >
> > > Co-authored-by: Nitin Gote <nitin.r.gote@intel.com>
> >
> > Based on Documentation/process/submitting-patches.rst, I believe the
> > standard trailer for co-authorship is "Co-developed-by" and it also
> > requires a "Signed-off-by" by the same co-author.
> >
> > > Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> >
> > With the above fixed,
> >
> > Reviewed-by: Gustavo Sousa <gustavo.sousa@intel.com>
> >
> > I can apply those changes in the commit message when applying this
> > patch (after checking CI) if you and Nitin are okay with that.

Yes, I am also fine with it.

Thanks,
Nitin

>=20
> Yeah I am fine with that. Please proceed.
>=20
> Tejas
> >
> > --
> > Gustavo Sousa
> >
> > > ---
> > >  drivers/gpu/drm/xe/xe_pat.c        | 29 ++++++++++++++++++++++++++++=
-
> > >  drivers/gpu/drm/xe/xe_wa_oob.rules |  1 +
> > >  2 files changed, 29 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/drivers/gpu/drm/xe/xe_pat.c
> > > b/drivers/gpu/drm/xe/xe_pat.c index 5938fef22579..29062672bf2d
> > > 100644
> > > --- a/drivers/gpu/drm/xe/xe_pat.c
> > > +++ b/drivers/gpu/drm/xe/xe_pat.c
> > > @@ -337,6 +337,11 @@ bool xe_pat_wa_14026539277_reserved(struct
> > xe_device *xe, u16 pat_index)
> > >  		}
> > >  	}
> > >
> > > +	/* Wa_14028564128 also sets NO_PROMOTE, so MOCS can't
> > promote these */
> > > +	for_each_gt(gt, xe, id)
> > > +		if (XE_GT_WA(gt, 14028564128))
> > > +			return false;
> > > +
> > >  	/*
> > >  	 * Disallow 2-way coherency for any L3 cache policy because
> > >  	 * XE_L3_POLICY_UC could still be promoted to a cached policy @@
> > > -358,6 +363,19 @@ static u32 wa_14026539277_fixup_pat_value(struct
> > xe_gt *gt, u32 value)
> > >  	return value;
> > >  }
> > >
> > > +static u32 wa_14028564128_fixup_pat_value(struct xe_gt *gt, u32
> > > +value) {
> > > +	if (XE_GT_WA(gt, 14028564128) &&
> > > +	    REG_FIELD_GET(XE2_COH_MODE, value) =3D=3D XE_COH_2WAY) {
> > > +		value &=3D ~(XE2_L3_POLICY | XE2_COH_MODE);
> > > +		value |=3D XE2_NO_PROMOTE |
> > > +			 REG_FIELD_PREP(XE2_L3_POLICY, XE_L3_POLICY_UC)
> > |
> > > +			 REG_FIELD_PREP(XE2_COH_MODE, XE_COH_1WAY);
> > > +	}
> > > +
> > > +	return value;
> > > +}
> > > +
> > >  static const struct xe_pat_table_entry *gt_pta_entry(struct xe_gt
> > > *gt)  {
> > >  	struct xe_device *xe =3D gt_to_xe(gt); @@ -418,7 +436,15 @@ static
> > > void program_pat_mcr(struct xe_gt *gt, const struct
> > > xe_pat_table_entry ta
> > >
> > >  	for (int i =3D 0; i < n_entries; i++) {
> > >  		struct xe_reg_mcr reg_mcr =3D XE_REG_MCR(_PAT_INDEX(i));
> > > -		u32 pat =3D wa_14026539277_fixup_pat_value(gt,
> > table[i].value);
> > > +		u32 pat =3D table[i].value;
> > > +
> > > +		/*
> > > +		 * Both WAs only act on 2-way coherent entries and turn them
> > > +		 * 1-way, so whichever runs first disables the other.
> > Wa_14028564128
> > > +		 * is a superset of Wa_14026539277 and must be applied
> > first.
> > > +		 */
> > > +		pat =3D wa_14028564128_fixup_pat_value(gt, pat);
> > > +		pat =3D wa_14026539277_fixup_pat_value(gt, pat);
> > >
> > >  		xe_gt_mcr_multicast_write(gt, reg_mcr, pat);
> > >  	}
> > > @@ -809,6 +835,7 @@ int xe_pat_dump_sw_config(struct xe_gt *gt,
> > > struct
> > drm_printer *p)
> > >  	for (u32 i =3D 0; i < xe->pat.n_entries; i++) {
> > >  		u32 pat =3D xe->pat.table[i].value;
> > >
> > > +		pat =3D wa_14028564128_fixup_pat_value(gt, pat);
> > >  		pat =3D wa_14026539277_fixup_pat_value(gt, pat);
> > >
> > >  		if (GRAPHICS_VER(xe) >=3D 20) {
> > > diff --git a/drivers/gpu/drm/xe/xe_wa_oob.rules
> > > b/drivers/gpu/drm/xe/xe_wa_oob.rules
> > > index 03b713f55dfb..908091dd72ab 100644
> > > --- a/drivers/gpu/drm/xe/xe_wa_oob.rules
> > > +++ b/drivers/gpu/drm/xe/xe_wa_oob.rules
> > > @@ -74,6 +74,7 @@
> > >  16029897822	MEDIA_VERSION(3500)
> > >  		GRAPHICS_VERSION(3510)
> > >  14026539277	GRAPHICS_VERSION(3510), GRAPHICS_STEP(A0, B0)
> > > +14028564128	GRAPHICS_VERSION(3510)
> > >  14027054324	GRAPHICS_VERSION(3511)
> > >  14025941587	GRAPHICS_VERSION_RANGE(2001, 3511)
> > >  		MEDIA_VERSION_RANGE(1301, 3503)
> > > --
> > > 2.52.0
