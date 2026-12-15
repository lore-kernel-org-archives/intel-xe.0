Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16E1606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 21:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H5gXnJC7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 633CE112319;
	Tue, 15 Dec 2026 21:44:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E154112306;
 Tue, 15 Dec 2026 21:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797371065; x=1828907065;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=rVwAmY8JssxdJW70z1CCspXfjhJQazCZkROP/ILXTuU=;
 b=H5gXnJC7TL7ND+wMAn0L0giITT9fjEHj25Ba33Tha2TlOnRtE2dg5lkb
 JX8H1wT2F74OpZ9+iFPKt+WWWFSegnXP+I1e4gss8WEplBhM/pwXkWL/G
 JSn/hMoNiN/A4/UiCUKzicPnTKikI8NiRtsT2gcBBlbB5rUBOKKfjbXTS
 m6RvxkPBM+h0JtJE/6NOaMPN+Hpy8uRh8+SUHVRsXR0cWAibdXRw7bsa2
 nAQslOM4Sb3TAG3wEa9b9frnCl+FJeHl7DqXo6ybnrxEPqtK8zZHd9x0D
 mQfS4hkUzXH6dR2gibzyP2HhlUwviHdtkXLXmP4x+dfnuixVPGVVPC82g Q==;
X-CSE-ConnectionGUID: fO2jKMehQH2HZasoQaOSWw==
X-CSE-MsgGUID: cyzO5rUCT+mq5UCnPBYH/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6367374"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6367374"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:44:25 -0800
X-CSE-ConnectionGUID: St3jzwekQzSfJ1UcJe/rvw==
X-CSE-MsgGUID: KuF1ftpBSem/HcUiY30S3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="18862553"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:44:20 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:44:19 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:44:19 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.11)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:44:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i8UkNpwTZjby675jveGV42eSneeHoT7YvnOFfh0OAJTjNiMh+BW22bxOIbHRk8LBq1844TQa9MHckamNIkdgibL0M1/KdC2Ek8dv1cO7RywWLJ/5BP+awYarFHvlTU9J9Q9x9OydehNc0bXP8j/H7/PiZMxp1Az0EuZgfL+WVwh5P+BipK3Uyhp+KHyKMS0D49sW55zH7QBI9N+MdQD4YnGJErwPwettcHHNPNkGmZgTrGKkmzIAa4G3xFCZ1eMB3/wHd4AfBYXYX1W7HhP6J37m2N5Q8xhZi7JMpuRgMLC5ryHjzwB81mGTOnFAlHcrLqcC7JqFPMX38nqsn1ExaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rVwAmY8JssxdJW70z1CCspXfjhJQazCZkROP/ILXTuU=;
 b=Ku2exvtfX5G3mVLeYMiq4Rk89l26t8eUfVyzSOm9ZQMscIM7Zank7kptRz6UlWCNpvIfB4nkLC/nBBFEKI6DyzHds3S8pa2GSyFQLcSVwEybonZcQTCbS3cryvUkr0nD2RPefzFHePebL9vXiXi8TfhadxdpMC0Mr5AhDha/8jhWV4jTBLdr6JUx0vnfUnE/0H8x81mbNBciqrsv2hdJthx0UzINDqrcWgv6OT2L9EHARBxYkkP0ngGlNBefmn8Hmm9j01wXcVWD2EqogkthtWVdF1YNGzOsD9dVZbnXn3yKi0/8x5bYHjFB+6ErNMZh8DBFD81o9/omSZqmPSabeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by PH0PR11MB5111.namprd11.prod.outlook.com (2603:10b6:510:3c::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:44:17 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 21:44:17 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>, "Samala, 
 Pranay" <pranay.samala@intel.com>, "Sharma,
 Swati2" <swati2.sharma@intel.com>
Subject: RE: [PATCH v1 8/8] drm/i915/color: Skip plane color pipeline
 programming when unchanged
Thread-Topic: [PATCH v1 8/8] drm/i915/color: Skip plane color pipeline
 programming when unchanged
Thread-Index: AQHdiIoDLkSIS5RWQkeZqPKendWzordep3hw
Date: Tue, 15 Dec 2026 21:44:17 +0000
Message-ID: <BL1PR11MB53830DECEB4D22D21DCA2628F45F2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-9-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210091340.1257377-9-chaitanya.kumar.borah@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|PH0PR11MB5111:EE_
x-ms-office365-filtering-correlation-id: 14a86e5c-f043-4b6d-fc33-08df5af491a8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|10067099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261022105027099003|261028144727099003|261022115727099003|261102123227099003|11063799006|4143699003|56012099006|3023799007;
x-microsoft-antispam-message-info: ocs2O/ESb9Yf+ZmERx3wA8gj/aHBYpyS4rgcpZhPXHpGAoeFhVkyDcgBUnMNGz2+VreJl4lB9zZlzSjaSFVbPNdGil3ru85GSLpiyKsXsg+suQ1zWLOutmn4RIo8sO7aT7TMQ/JSRgYs4KDN7R3sCXL0oAEqmtTDbDzrkG2m/3Mid54KqCy3Tlnjs0kVtSM0LEd98057BHBssWJjGqgP3x4OQ0QHn//mgP5Vg3a94fppqQyzS66Ihxl1uIHBuwdB+VYBO3pPbuqD33mdPyGL0qWVArS0Re8kvx2qf+rRxYPrL9M3GwmEJT6V9ISzxU9bDG/jVS6E5yKeCDyT5nzkJlq/Nm+6KB31yp/QzzxRo3c4jk/t31lZLEZYcQqRffQfjVi/TxXr71+s7iQFeKV5PLrqfiqYOg5McTOanzgQKquGJqqlikUGe2y4NZ6nE8fiFf6FZokQ2ZVaobgnw5pAfqxmJVfjKYBmXXB8CRUjwfL+YecVUIzxqjGStttODd+PdeOWOH3wTP/l7XMnHxQXMlyMC6UdRaUij/ITOyJDAcEybREKEOEZfKcDnjIucHuLDfPOFmfIucxTzQbfD6BRE7mVivH6qZ9xKy3S8HH/r6uJImwZYfAqiUqYWkg1zYsyL+n1xNYUZhlkObbPLfhINN5r5kzJai237WAD+7VQ4dgi+vcF31GITEPnA1EApO9SvSk8cvsI8QFE9RdZrVM1VqyuP0HEUsOhfvmPtWWXQ4o=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5383.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022115727099003)(261102123227099003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?rVk3gswF7yyyQCM79/DB5yGY2axEBlWyoaSCV8ILMFeHoDiOf8jKT2VjZKB7?=
 =?us-ascii?Q?0IkmqxNL/yQIbanj6DTMuJ3uOwJ/nsc4FXzykTOOajqvDJLUYr/T0ctykYLT?=
 =?us-ascii?Q?GtY4gX3TaMj7ym70tIOEgqkU2lVX7F7ApW6lyOL3Y++A2ozgM+dnSLO6wtS2?=
 =?us-ascii?Q?c4MmDHwHchZxnMA5ImmJJPofMffxBHU4fVaq8HYP24SsPcJYmXx+H9eLYwF/?=
 =?us-ascii?Q?zPtgAD3qS6x7sG1+Dvejh+RxfUS5nSU/TCutKWzil9q+k26Bin5C58z7EBCV?=
 =?us-ascii?Q?YcX9oothXkADA6pBlNBAEcda1fubSqEoB7scUZDf+VEHUfECST1JJLqEIpTN?=
 =?us-ascii?Q?jlfsUJD1V/OHbH+PwSPwQ2ygRhhSE+Yoy5uOgeVALu/OoPyvtQ1UJFeWNxoU?=
 =?us-ascii?Q?Kh+XauAC0pNdilyTS1kRIj4QPTkVci2+UvKWiOjjIEgI5m6aPVAiUJiXJQS3?=
 =?us-ascii?Q?VMmWiQOSc5W+TYrsvDAUwz5aQfppEzqZjSl4DRqkfKCT8SKvJ5n5SQqJI0WF?=
 =?us-ascii?Q?Nnel9vPIbeNy73Snt9YYDxjuH7EXQr5lbRgbt2QZ50dIVzUw7wqur+JKbIKZ?=
 =?us-ascii?Q?pW6ZCPXZtb1VTJDpwVd158j4diuM3VIhl1w2YSFnXEFWBUdMzALW3HlgRMWG?=
 =?us-ascii?Q?n23Xe76gpqCeyLq8qaqnLVga+MD98qh0x+Z1QJe/4G9bTtdP8r0qNMCFXv1v?=
 =?us-ascii?Q?qIeGwjpJ8SVKOE5aJq/VJNoFSNkW5bbDuYfNBO7EZF9sGov9Tz9wHqW0Z7sa?=
 =?us-ascii?Q?ZN9sU6gujNa8xL8TGfwNDMHYRcfmHP0eiBVB0MeX4yuFjXOPoe8LH3aD6cSL?=
 =?us-ascii?Q?A+0UugafMnLBw6ROJtIvLwaFm2KCXBJ/uoydix9paSChIR0vCSdDwY/Q69g4?=
 =?us-ascii?Q?zFkkDznq1kG67JlfbARYVw+M8ftnAIlxhRzDGqsF6gt95PNmCyHC4+620abZ?=
 =?us-ascii?Q?UEfKAfX1ydn0Zo163+e0XW/2N6foojW5D7lIMYSK+bMkp4XfZ8OndnwWu3UL?=
 =?us-ascii?Q?G2Dpf+kZKNZzKz5/GwoodSKa27gbcb29Tv/kTUTQCzw/9c9dod+YfuCn7HjI?=
 =?us-ascii?Q?uEGceFtb+KPExpdfckc13y627Vyhzhd1AtVHh6wq/nVWh+uKBYO5haVnjlok?=
 =?us-ascii?Q?NLKo6roKWApN7/j/J+Fpid4rBbSFVNuBjOmEI1EEsqYbE4OkRIDApMG/gz2N?=
 =?us-ascii?Q?SDQhTbl9fHWiDgySXDnxdpB9WkTNpine+T0LfBncpr2KoL1sJ3a9uwD8YXt4?=
 =?us-ascii?Q?I5WoheyRuwQb4Mc/5gBqBvk9ay/jRtsrcMa/0vg4BsO1DcLhUDa3KrANKwiA?=
 =?us-ascii?Q?mMVGKVsmwxdqFIpSWS0rXh0poelZRS5vjB/gzXxt0p6Ez9Gge8hk5oaK9Xcq?=
 =?us-ascii?Q?MyeAtkMd9wj9GFUT7amhP3T7vRr/K0FLlhRXFjdebTiBqiqQ9hG8ef7WkTFK?=
 =?us-ascii?Q?N0bnW2V1/bS8aESAi5janCJJuvBDQDRltsRmUPHgV0zo6q8yh/pOVoXN8NNu?=
 =?us-ascii?Q?m/Byg7h153kM0cIbJy4bIqDInBKxk0V/+XPHOXt0wx4lLQXqYOHhfGlzc04v?=
 =?us-ascii?Q?DdU693zZaYSo1K2VZ1zNEzOS2h0zQ9BLbq1/gpk3YwUn0rgwfzWdEDhv9Dhk?=
 =?us-ascii?Q?wq7yr/RY8qrgml2AxaVJgrnn4YZCBDxA3ggBqwRdy9qKQ7r+qC/RP1pSoX+3?=
 =?us-ascii?Q?zKBNBo/+zcNJDahsTwSb9fBk440X2irnS57ob3cW8oGoW6AwpwLiwJ5VDSdy?=
 =?us-ascii?Q?97lQj0U3pw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JYa1m9aWb5pVdLlRcvdK3EnIXQqS0c6WKzAXhYImGJQjuOfFWHF9gs1jq2qiYzpJ9v8eD5QIWMlvP9qY8YZcz22ShYjboNhhTdjIliXUy3P9wiWs1lhhD185B+kzNjTLVC//us/6VNiNPxHYGuvWrVjlkgGefn1OP/aamJnEYc/wIYTIXHck7QYlDyeTF6ztpX0YB6dOvRdApCf2Ec7vNKdzXxBMaCjVqCE6YQD1nArzBV5HLvAlNs7CfYUe5Ml++ZfsiZRbf+YC4DJVwUYs6ggkLHO/cR2FuVf/GB+SAiLlx7PFyT0nvuK0WsfF+MYBIoTp2RwnUFz67vMkbeHZ6g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14a86e5c-f043-4b6d-fc33-08df5af491a8
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 21:44:17.1328 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XHo+07ybDPau0L6V48p3BwPawBqKwPjWw1VoRNVOyavgUN+zHN8xlLkvwnKriQq98f3Fuk1ooGebixqwjL1/Zw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5111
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>
> Sent: Thursday, December 10, 2026 2:44 PM
> To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> Cc: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Gil Dekel
> <gildekel@google.com>; Sean Paul <seanpaul@google.com>; Shankar, Uma
> <uma.shankar@intel.com>; Samala, Pranay <pranay.samala@intel.com>;
> Sharma, Swati2 <swati2.sharma@intel.com>
> Subject: [PATCH v1 8/8] drm/i915/color: Skip plane color pipeline program=
ming
> when unchanged
>=20
> The plane LUTs, CSC and 3D LUT are written on every plane update, even wh=
en
> the color didn't change. That is a lot of register writes (about
> 4900 for the 3D LUT alone) and makes the commit DSB larger than needed.
>=20
> Program them only when the plane's color_mgmt_changed is set, which also
> covers the plane turning on and force_black changing, or when the pipe is=
 in a
> modeset. The modeset is checked at commit time as it can still be flagged=
 after
> intel_plane_atomic_check(), e.g. for a cdclk change. The 3D LUT control r=
egister
> is still written on every update, only the table writes are skipped.

glk_lut_3d_commit() writes LUT_3D_ENABLE | LUT_3D_READY | BIND every time.
Per the 3D LUT series (4/5), READY is only cleared by hardware when a load =
completes,
so setting it presumably starts a load. With this patch we'd set READY on e=
very update
with no new data written. Could you check what the hardware loads from in t=
hat case
Maybe it's better if we write READY only on commits that loaded the table, =
and keep
ENABLE/BIND otherwise.

> Request the extra DSB space from the same flag, so it is requested exactl=
y when
> the color gets programmed. Modeset and fastset commits write by MMIO, not
> through the DSB, so the flag has no effect on them.
> This replaces the blob comparison in the colorop copy, which reported a c=
hange
> for every blob as the hw state is cleared first. The blob is still replac=
ed to take a
> reference, its result is no longer needed.
>=20
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_plane.c    | 34 ++++++++-----------
>  .../drm/i915/display/skl_universal_plane.c    |  4 ++-
>  2 files changed, 18 insertions(+), 20 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c
> b/drivers/gpu/drm/i915/display/intel_plane.c
> index e08be893cff6..d323fe4c40f4 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> @@ -458,21 +458,19 @@ intel_plane_copy_uapi_plane_damage(struct
> intel_plane_state *new_plane_state,
>  		*damage =3D drm_plane_state_src(&new_uapi_plane_state-
> >uapi);
>  }
>=20
> -static bool
> +static void
>  intel_plane_colorop_replace_blob(struct intel_plane_state *plane_state,
>  				 struct intel_colorop *intel_colorop,
>  				 struct drm_property_blob *blob)
>  {
>  	if (intel_colorop->id =3D=3D INTEL_PLANE_CB_CSC)
> -		return drm_property_replace_blob(&plane_state->hw.ctm,
> blob);
> +		drm_property_replace_blob(&plane_state->hw.ctm, blob);
>  	else if (intel_colorop->id =3D=3D INTEL_PLANE_CB_PRE_CSC_LUT)
> -		return	drm_property_replace_blob(&plane_state-
> >hw.degamma_lut, blob);
> +		drm_property_replace_blob(&plane_state->hw.degamma_lut,
> blob);
>  	else if (intel_colorop->id =3D=3D INTEL_PLANE_CB_POST_CSC_LUT)
> -		return drm_property_replace_blob(&plane_state-
> >hw.gamma_lut, blob);
> +		drm_property_replace_blob(&plane_state->hw.gamma_lut,
> blob);
>  	else if (intel_colorop->id =3D=3D INTEL_PLANE_CB_3DLUT)
> -		return	drm_property_replace_blob(&plane_state->hw.lut_3d,
> blob);
> -
> -	return false;
> +		drm_property_replace_blob(&plane_state->hw.lut_3d, blob);
>  }
>=20
>  static u32
> @@ -514,17 +512,13 @@ fixedmatrix_colorop_to_range(enum
> drm_colorop_fixed_matrix_type fm_type)  static void
> intel_plane_color_copy_uapi_to_hw_state(struct intel_atomic_state *state,
>  					struct intel_plane_state *plane_state,
> -					const struct intel_plane_state
> *from_plane_state,
> -					struct intel_crtc *crtc)
> +					const struct intel_plane_state
> *from_plane_state)
>  {
>  	struct drm_colorop *iter_colorop, *colorop;
>  	struct drm_colorop_state *new_colorop_state;
>  	struct intel_colorop *intel_colorop;
>  	struct drm_property_blob *blob;
> -	struct intel_crtc_state *new_crtc_state =3D state ?
> -		intel_atomic_get_new_crtc_state(state, crtc) : NULL;
>  	enum drm_colorop_fixed_matrix_type fm_type;
> -	bool changed =3D false;
>  	int i =3D 0;
>=20
>  	if (!state)
> @@ -548,17 +542,14 @@ intel_plane_color_copy_uapi_to_hw_state(struct
> intel_atomic_state *state,
>  				} else {
>  					blob =3D new_colorop_state->bypass ?
>  						NULL : new_colorop_state-
> >data;
> -					changed |=3D
> intel_plane_colorop_replace_blob(plane_state,
> -
> intel_colorop,
> -
> blob);
> +
> 	intel_plane_colorop_replace_blob(plane_state,
> +
> intel_colorop,
> +									 blob);
>  				}
>  			}
>  		}
>  		iter_colorop =3D iter_colorop->next;
>  	}
> -
> -	if (new_crtc_state && changed)
> -		new_crtc_state->need_plane_color_dsb_space =3D true;
>  }
>=20
>  void intel_plane_copy_uapi_to_hw_state(struct intel_atomic_state *state,=
 @@ -
> 591,7 +582,7 @@ void intel_plane_copy_uapi_to_hw_state(struct
> intel_atomic_state *state,
>  	plane_state->uapi.src =3D drm_plane_state_src(&from_plane_state->uapi);
>  	plane_state->uapi.dst =3D drm_plane_state_dest(&from_plane_state-
> >uapi);
>=20
> -	intel_plane_color_copy_uapi_to_hw_state(state, plane_state,
> from_plane_state, crtc);
> +	intel_plane_color_copy_uapi_to_hw_state(state, plane_state,
> +from_plane_state);
>  }
>=20
>  static void intel_plane_y_copy_hw_state(struct intel_plane_state
> *y_plane_state, @@ -843,6 +834,11 @@ static int
> intel_plane_atomic_calc_changes(const struct intel_crtc_state *old_cr
>  	    new_plane_state->force_black !=3D old_plane_state->force_black)
>  		new_plane_state->uapi.color_mgmt_changed =3D true;
>=20
> +	if (new_plane_state->uapi.color_mgmt_changed &&
> +	    (new_plane_state->hw.degamma_lut || new_plane_state-
> >hw.gamma_lut ||
> +	     new_plane_state->hw.ctm || new_plane_state->hw.lut_3d))
> +		new_crtc_state->need_plane_color_dsb_space =3D true;
> +
>  	drm_dbg_atomic(display->drm,
>  		       "[CRTC:%d:%s] with [PLANE:%d:%s] visible %i -> %i, off %i,
> on %i, ms %i\n",
>  		       crtc->base.base.id, crtc->base.name, diff --git
> a/drivers/gpu/drm/i915/display/skl_universal_plane.c
> b/drivers/gpu/drm/i915/display/skl_universal_plane.c
> index 9fe9c6e213fc..aa8e0f8cda97 100644
> --- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
> +++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
> @@ -1580,7 +1580,9 @@ icl_plane_update_noarm(struct intel_dsb *dsb,
>  	plane_color_ctl =3D plane_state->color_ctl |
>  		glk_plane_color_ctl_crtc(crtc_state);
>=20
> -	intel_color_plane_program_pipeline(dsb, plane_state);
> +	if (plane_state->uapi.color_mgmt_changed ||
> +	    intel_crtc_needs_modeset(crtc_state))
> +		intel_color_plane_program_pipeline(dsb, plane_state);

The programming condition (here) and the sizing condition (calc_changes) di=
ffer and are
only equivalent because modeset/fastset commits use MMIO (intel_atomic_comm=
it_type()).
Suggest a single helper (e.g. intel_plane_needs_color_update() on top of th=
e private flag)
 plus a drm_WARN_ON when programming the pipeline into a DSB without
 need_plane_color_dsb_space. A future mismatch would then show up as a clea=
r warning
instead of a DSB overflow and flip_done timeouts (Suggested By: LLM)

Also agree with not adding intel_crtc_needs_fastset() here; the inherited h=
andling in 6/8 is the right place.
And it will be good to validate:
plane LUT / CSC / 3D LUT retention across PSR2 / Panel Replay + DC5/DC6 (wi=
thout pipe CRC,
which forces PSR exit).

Regards,
Uma Shankar

>  	/* The scaler will handle the output position */
>  	if (plane_state->scaler_id >=3D 0) {
> --
> 2.50.1

