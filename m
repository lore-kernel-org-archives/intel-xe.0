Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD607606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c6XVWMC2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 901F410EE9F;
	Tue, 22 Dec 2026 15:53:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3488D10E9CC
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797954790; x=1829490790;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=E/8IlVcrytLGwhEm6D31/LepiqHQG5REfqCPw+OvN8I=;
 b=c6XVWMC2rK5CW0H6Qh/JYB+TXJf9DdiKKoZbcjQmC0oS20R7D6Rn517Z
 StmaxzePGJszz1uxnLE9iz7ltUMN+UaXlzRktDNp385fbZbGoW3deU+Vw
 tRlAUhMgFh29PnRiX4MQYfZY88BCQ4XX2Ov8aukawW4A0mWVhvnr9WQ6Q
 LVUvNfmxZ4DWDI3A4VCAqoifkwQgUR5Bty/ECleg5cc8AShTxD4glhsbU
 M/1zJrNNGI5MpeDt2rZAx1Zf4safY0NEzM0j2UbAaSaVGzEMWZHD/3q6+
 WfrrmjhRp7rI1YDpC/ulvSti4WtDSSpqb4H2T+UW8mgXtkOgsHruOHX7Z g==;
X-CSE-ConnectionGUID: UhUGMrJkSOS3Lmha+19j7Q==
X-CSE-MsgGUID: QIWnWnkQQqeX9o8UG/Tqlw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6981182"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6981182"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:53:08 -0800
X-CSE-ConnectionGUID: WK0MAkR5RYK5jxCc5kX6Gw==
X-CSE-MsgGUID: H/SWDIseSoikAlR66GMCdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19783981"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:53:05 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:53:04 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 07:53:04 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.61) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:52:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vRB1tO+PxPqUyRee1WDqb3mnLsANYh4iQVU5rWaQhIl5nokXWRGPF8YJbMV6vEzSOh9M4xWgoflxuryl5/Ocj174jvfgTiDbNPxzoHTFhO1cxbQhPOJcE/jhhrtKU70+Ka+S1r3UrFH/efh+ed26GCwwc7zfAsURxezB+i/NKC4kSL6zN+2J3a+ZLQLYbHqthHdslI99kpMcyEEi0aWuGBQ6wpyBemASDrzmR6u8U8ey2W3ebTO01DQ2/SPEAuEzsyVwHIQwc9ARuog0E5w8zfLZ1lbcmyNeA2nDSe19JC+6WHy1nE1M1n+CJZznQ022818ZqBYkEip215xVwdWsZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E/8IlVcrytLGwhEm6D31/LepiqHQG5REfqCPw+OvN8I=;
 b=TX/J3ossjgv5WreZwlkU5jMT1IbbV1GXRwchcgnwFjuHWHQdh8Ux7XHilrM1vvQKhzmfwzc9Xc9OGpcP53fEnpfXt8Z27j4bO2ZOqVyT6QsHV9ry7Kp3Y2opU3NtixV7RbPNeLz9bHzFrQAsjKn7PqKa8/uCmKgQZLIPr+n5rp/A0XhChJVG/jytg2w00iqhq1fpzaeJjWdz8CJRR9SmZ42ptILJoQyKPik/aukLaBC9poSn7hVgYHmq3mGX8DHV5CNGN2yDgMuIZUxr0x6J6UOLY2uQoCW3qGIZRrdBBXH4KbTciVe+PjN8gTa1qguHKghXIksFB5I1Zli03hgrDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH0PR11MB5395.namprd11.prod.outlook.com (2603:10b6:610:ba::6)
 by IA1PR11MB6396.namprd11.prod.outlook.com (2603:10b6:208:3ab::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 15:52:24 +0000
Received: from CH0PR11MB5395.namprd11.prod.outlook.com
 ([fe80::2e5f:eb:b663:a490]) by CH0PR11MB5395.namprd11.prod.outlook.com
 ([fe80::2e5f:eb:b663:a490%5]) with mapi id 15.21.0688.018; Tue, 22 Dec 2026
 15:52:24 +0000
From: "Cavitt, Jonathan" <jonathan.cavitt@intel.com>
To: "Charles, Daniel" <daniel.charles@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Cavitt,
 Jonathan" <jonathan.cavitt@intel.com>
CC: "Wang, X" <x.wang@intel.com>, "Yao, Jia" <jia.yao@intel.com>, "Brost,
 Matthew" <matthew.brost@intel.com>
Subject: RE: [PATCH v7 2/3] drm/xe: Disable scheduling early on FD close to
 avoid CAT error cascade
Thread-Topic: [PATCH v7 2/3] drm/xe: Disable scheduling early on FD close to
 avoid CAT error cascade
Thread-Index: AQHdh4GH9E5i6jwD6UGO51C5QGfVf7dpSGTQ
Date: Tue, 22 Dec 2026 15:52:24 +0000
Message-ID: <CH0PR11MB5395A5D5111708AE22A51A6DE558A@CH0PR11MB5395.namprd11.prod.outlook.com>
References: <20261209015854.144585-1-daniel.charles@intel.com>
 <20261209015854.144585-3-daniel.charles@intel.com>
In-Reply-To: <20261209015854.144585-3-daniel.charles@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR11MB5395:EE_|IA1PR11MB6396:EE_
x-ms-office365-filtering-correlation-id: 7003443e-ba9c-4d8e-9513-08df6043926e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: DY4LNgED+nhsO/Ix1iVIwot8/tGPewOSIabu7gaWoSGTbHdesIWzW6Tw8OGdjCTjODwcGPiTfec05QtX+Mx3vd0BKpDMqQRsV1qSZXETYFkz1/ba75TAyId0ssvgRvau94PMp8/mMq00LUT2Gw2dsYDn2h9L7DpzIuqRHAo65uQf8yC1laDgMFoNWSxwrTxJV9raq/PxgqKAvdkfnJW0kM0YYHIggZSzBbagm2ARr9cgQ4jux1mQ22OX9uH8yEEHdhA6L79UWSV+6i4+MaLt7Q/do0KrmUiqnHC1KGP1QSBmDailuHtGY9mE/eoNtUqWqivz19eNRbTPISidF4Y/DWXT8BZuEavS4wTWk+k3auda7McoyMzxRODZ4kWgi6xS1WUMjZsVw/HSHgfh2oi+KDyZHeDHoCwxGRAghqP3KJY0JQWhZyjG2z8CCmuOGGUDGOooIgm2aM4F2CUn6uWV9R9YlT0GrYlXWaMT6Pj/zpvjZTTdPzLOqda085Vi2lq0Kw7346Fs6LlIDVXasAuOTHhHASvT+sgcg6KUWW3C/Lu5bU3WXzyGXp01T8s8RiRckZdMmSTI+YeDpWUst+SCXsjoV7Zo53Kbe4mF45vU7CLD4yZQLP1K7K73e42v+D1JZ3arYoaApJqBjYhhbL1agv20+F+q0UqBAesq1Uuc8QvZrkj/cs7LRqcV5MiLlVa/EFNOAGmlQr3P8Gi2gOkBy2UfUReJKtLBx1HnGsFQp8M=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5395.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?nLZg5773TDLXWV17crBj0lVZLDTtXNoZ7rcNrolxEe72S/gQxYJXIZcan6rv?=
 =?us-ascii?Q?7+q8ql9qqB/ZgHDiGC4C1orS15zLPZx08CvFs5dxSu85RbghcjNYKWnxBZaz?=
 =?us-ascii?Q?DRubaw26SIzWLlUNKPsAJ+jY9vb6cUwYOluMWGkUCltlOECSipuckN3it3u1?=
 =?us-ascii?Q?z2A/Ya1q3W2vqdRd3QAKGvOIiIfMcjmt0BcL/X2kbH4CVFjGLNhvxMDNCzBs?=
 =?us-ascii?Q?DpOX76YrQDdZWZxjY/iKi6nIIFEG+ANcSMzGxPNdGPFDWhfzRZhlKc414sR0?=
 =?us-ascii?Q?B/AK8ebKN0GLYA+6EsOwp9NoV7Cov3YksiYje2/KFbMUhmED+FWnndOUrjMN?=
 =?us-ascii?Q?yqFl1R2wu448/8bwmSBnwO5L0inwsIWk8ODH+MVR6B1jc3JN+5meS4M87A0C?=
 =?us-ascii?Q?XzIpY4SidXnUzCwzgpEJ9/OGtwpIQSvpz2hHIIMUg5y9R1zUnCkF311V3jO0?=
 =?us-ascii?Q?tftmDj5LwWU4NB3aeVGFjkutcHcy72Qa6dQTlNKynV1uSUDnA2pzJe/sbQ9k?=
 =?us-ascii?Q?hQAY8UUUaZ1EkOtisuEINaC4kJcnSDDmCchsF6oPgNjp5asBUfvCAQNpK6HQ?=
 =?us-ascii?Q?b7+LWPXhag+bkKRWZ5QOOUoLjnTN8Ly3LaSPqAwps3u4tUFSMBuM5Ccnl4RM?=
 =?us-ascii?Q?r+xYATYlE9MOmcS7mXXYnIpW1WcIHiJ+nGac5wFS22p2XLKtPaDf+vth7gO0?=
 =?us-ascii?Q?Ja4zlsNFFLB+/LTh7u47XgpvVcIXUUu9tEIH81mMa2CfBVgd33NBdaKLlAU+?=
 =?us-ascii?Q?i+QFQDe53Jw/DW9bD+HC6fIzP6scmsQgGHYqL23coogntdDYIK87dEOLYxsA?=
 =?us-ascii?Q?4rETtW1jC7zGqTPjdwLotE2/1nlkbLwEr3cBkcJDhxvokeACbYXmhyVpCcxJ?=
 =?us-ascii?Q?iqc/gcD8qBj07LypnX/iYaz/xBbcDW9zcAyPY2oPlAoA2domYksDzTuOeRFM?=
 =?us-ascii?Q?DIyik/hwxVfS50+4v+trUbfDKZN1LzasHOjMGMUOPSCKwr4eCm2DP5VUSs4/?=
 =?us-ascii?Q?3QETDu7FycBBkHvSNU8on/inCEDckZUF3WtRXnNHNIbryxdvFLkMdZWZVYSt?=
 =?us-ascii?Q?Tdtyg7/vqAfcuqogH4xSbMsbt/ttiTb7TAmIl9C0jqbPjSCzN+SGhC6y4W6A?=
 =?us-ascii?Q?OMmhukWcIhYhwBONkWKuXzKOtZ8V8+BeAzN9HOGi+FZJ2AsEXxh2VCdogKoS?=
 =?us-ascii?Q?spnQ8Lyo4f166mh1BfsK203Q63YxB6VCgVBccKUM2HlZUalAuk/8KbdhH3Zc?=
 =?us-ascii?Q?9uLfSu+ixjngUWFr9SljXQUVdCu9J0D2zoCQDKptAAZbD2ot0Eg7TiCImKfz?=
 =?us-ascii?Q?1TRMFNRGbqwt6eBdiO/Vhz1ylhxjGXI1FK0mX/v4UT2sZxQttJMzhW+stsuN?=
 =?us-ascii?Q?fpveYx742er4jFAdc80TDR6VjtrukEjvKjbAQmrVJoHckIPgC7KUkhSPU7uX?=
 =?us-ascii?Q?VBq/8hP6nA4uhlcfDzn1W7lKQfnBJCgZjEPnvkp2YuZvvjx1V85V5VMLHwPP?=
 =?us-ascii?Q?XrrB0lrxj+I8MhQt/qQiNUmLmCZ0CxKdyX8rCaY/fbCJE0V+EYm6hiHUnRH+?=
 =?us-ascii?Q?sro6mLdliH/IYGR7geY+U2Ou3ljx0oQKuu3cSya9XxxTwt47K05x8WjRwKMX?=
 =?us-ascii?Q?Mc7Nm5vSxsmE89/L9rPQvGvGt62cujjVdlWlKV41FuQDWGhHY9JkRGRkzlvi?=
 =?us-ascii?Q?WXSD4vswev+NqEs0AA5MAj+WujdIRQKq6JVbXa5nEooDhFF5auCi3iTdHSQZ?=
 =?us-ascii?Q?lRmNTtU7Kg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: EDmzw69EKZiRJpPZyL19xAj2Q5SGdfWVreHzjig5ESk2X4XR92U74e9XCM7CiUm+XzYhC8nXQo/DUGWRnT++HUIMKhjHEy47EICvfa6pOz3ePPU1OzBLKjPK9MOFh+unqKDb3ojyCqmMSXVpjzS7UoNqx9r4+fKcEOT/wQi5njC2kiY2uyp3fLqMGINJvOJEPChvqgmMXPk48rr7TDN3zjg+rFrhxwJC3q5lyH/vNhoGrT9eaidDeyKJXV/Y8KwQWDpzj269kQACauh/VLDjLkznGCJH6oOV/RbNVq66jIW/dm50PVsZ310elWuG1O6zeNUX5BMqdJXPOHlxgXRFnw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5395.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7003443e-ba9c-4d8e-9513-08df6043926e
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 15:52:24.5090 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eOfwAh5yqQwqnK88plRUQSZBrQQYYPS1ywPC2Ri3IS6euQKoxTnowrckbGd+qVieT/B6zBredXsOVD5Na+v2QJx5UbXDvQ+VBRVGmgfOL9I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6396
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

-----Original Message-----
From: Charles, Daniel <daniel.charles@intel.com>=20
Sent: Tuesday, December 8, 2026 5:59 PM
To: intel-xe@lists.freedesktop.org
Cc: Wang, X <x.wang@intel.com>; Yao, Jia <jia.yao@intel.com>; Brost, Matthe=
w <matthew.brost@intel.com>; Cavitt, Jonathan <jonathan.cavitt@intel.com>; =
Charles, Daniel <daniel.charles@intel.com>
Subject: [PATCH v7 2/3] drm/xe: Disable scheduling early on FD close to avo=
id CAT error cascade
>=20
> From: Matthew Brost <matthew.brost@intel.com>
>=20
> When an FD is closed with many exec queues, teardown relies on the TDR
> path to clean up scheduling. However, the TDR handling is serialized
> (i.e., only one exec queue is processed at a time), which can make it
> too slow compared to GuC scheduling activity.
>=20
> In this window, GuC may continue to schedule contexts backed by invalid
> page tables, leading to a cascade of CAT errors and repeated engine
> resets. This significantly increases recovery time and can degrade
> system stability.
>=20
> To mitigate this, eagerly disable scheduling by sending a self-message
> outside of the TDR path. This prevents further scheduling of invalid
> contexts and avoids the CAT error/reset cascade.
>=20
> Wait for pending enable/disable operations to complete before sending
> the early disable. If the queue has no references when the KILL message
> is processed, let the following CLEANUP message handle teardown. Assert
> that the queue is referenced when kill is entered.
>=20
> Allow a killed queue in the run_job state assertion: early KILL can
> leave a disable pending before TDR stops the submission worker. The
> existing killed check prevents normal job submission. This also allows
> a killed queue that is marked destroyed to pass the assertion.
>=20
> v7: Allow killed queues in the run_job state assertion.
>=20
> Assisted-by: LLM
> Cc: Wang Xin <x.wang@intel.com>
> Cc: Jia Yao <jia.yao@intel.com>
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Daniel Charles <daniel.charles@intel.com>

These patches are causing Sashiko to have a fit, but given how little tract=
ion
this series has gotten, and given the clean CI results, I think we can safe=
ly
land this patch series and monitor the situation after the fact to apply an=
y
potential necessary fixes.
Reviewed-by: Jonathan Cavitt <jonathan.cavitt@intel.com>
-Jonathan Cavitt

> ---
>  drivers/gpu/drm/xe/xe_guc_exec_queue_types.h |  2 +-
>  drivers/gpu/drm/xe/xe_guc_submit.c           | 73 ++++++++++++++++++--
>  2 files changed, 69 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_guc_exec_queue_types.h b/drivers/gpu/d=
rm/xe/xe_guc_exec_queue_types.h
> index 74b711abe257..89397e1e6546 100644
> --- a/drivers/gpu/drm/xe/xe_guc_exec_queue_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_exec_queue_types.h
> @@ -36,7 +36,7 @@ struct xe_guc_exec_queue {
>  	 * a message needs to sent through the GPU scheduler but memory
>  	 * allocations are not allowed.
>  	 */
> -#define MAX_STATIC_MSG_TYPE	4
> +#define MAX_STATIC_MSG_TYPE	5
>  	struct xe_sched_msg static_msgs[MAX_STATIC_MSG_TYPE];
>  	/** @destroy_async: do final destroy async from this worker */
>  	struct work_struct destroy_async;
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index bf04a6b186d1..6c938aa4e154 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -1312,7 +1312,8 @@ guc_exec_queue_run_job(struct drm_sched_job *drm_jo=
b)
>  		xe_sched_job_is_error(job);
> =20
>  	xe_gt_assert(guc_to_gt(guc), !(exec_queue_destroyed(q) || exec_queue_pe=
nding_disable(q)) ||
> -		     exec_queue_banned(q) || exec_queue_suspended(q));
> +		     exec_queue_banned(q) || exec_queue_suspended(q) ||
> +		     exec_queue_killed(q));
> =20
>  	trace_xe_sched_job_run(job);
> =20
> @@ -2092,12 +2093,45 @@ static void __guc_exec_queue_process_msg_cgp_sync=
(struct xe_sched_msg *msg,
>  		guc_exec_queue_send_cgp_sync(q, 0);
>  }
> =20
> +static void __guc_exec_queue_process_msg_kill(struct xe_sched_msg *msg,
> +					      bool bound)
> +{
> +	struct xe_exec_queue *q =3D msg->private_data;
> +	struct xe_exec_queue *primary =3D xe_exec_queue_multi_queue_primary(q);
> +	struct xe_guc *guc =3D exec_queue_to_guc(primary);
> +	int ret;
> +
> +	/* At zero references, the queued CLEANUP message handles disabling. */
> +	if (!kref_read(&q->refcount) || !bound || exec_queue_wedged(q))
> +		return;
> +
> +	ret =3D wait_event_timeout(guc->ct.wq,
> +				 (!exec_queue_pending_enable(primary) &&
> +				  !exec_queue_pending_disable(primary)) ||
> +				 xe_guc_read_stopped(guc) ||
> +				 vf_recovery(guc), HZ * 5);
> +	if (!ret && !vf_recovery(guc)) {
> +		xe_gt_warn(primary->gt, "Pending enable/disable failed to respond on k=
ill, guc_id=3D%d\n",
> +			   primary->guc->id);
> +		xe_gt_reset_async(primary->gt);
> +		xe_sched_tdr_queue_imm(&q->guc->sched);
> +		return;
> +	}
> +
> +	if (xe_guc_read_stopped(guc) || vf_recovery(guc))
> +		return;
> +
> +	if (exec_queue_enabled(primary))
> +		disable_scheduling(primary, true);
> +}
> +
>  #define CLEANUP				1	/* Non-zero values to catch uninitialized msg */
>  #define SET_SCHED_PROPS			2
>  #define SUSPEND				3
>  #define RESUME				4
>  #define SET_MULTI_QUEUE_PRIORITY	5
>  #define CGP_SYNC_MSG			6
> +#define KILL				7
>  #define OPCODE_MASK	0xf
>  #define MSG_LOCKED	BIT(8)
>  #define MSG_HEAD	BIT(9)
> @@ -2132,6 +2166,9 @@ static void guc_exec_queue_process_msg(struct xe_sc=
hed_msg *msg,
>  	case CGP_SYNC_MSG:
>  		__guc_exec_queue_process_msg_cgp_sync(msg, bound);
>  		break;
> +	case KILL:
> +		__guc_exec_queue_process_msg_kill(msg, bound);
> +		break;
>  	default:
>  		XE_WARN_ON("Unknown message type");
>  	}
> @@ -2266,8 +2303,21 @@ static void guc_exec_queue_reinit_kernel(struct xe=
_exec_queue *q)
>  	xe_sched_reinit(&q->guc->sched);
>  }
> =20
> +static bool guc_exec_queue_try_add_msg(struct xe_exec_queue *q,
> +				       struct xe_sched_msg *msg,
> +				       u32 opcode);
> +
> +#define STATIC_MSG_CLEANUP	0
> +#define STATIC_MSG_SUSPEND	1
> +#define STATIC_MSG_RESUME	2
> +#define STATIC_MSG_CGP_SYNC	3
> +#define STATIC_MSG_KILL		4
>  static void guc_exec_queue_kill(struct xe_exec_queue *q)
>  {
> +	struct xe_sched_msg *msg =3D q->guc->static_msgs + STATIC_MSG_KILL;
> +
> +	xe_gt_assert(q->gt, kref_read(&q->refcount));
> +
>  	trace_xe_exec_queue_kill(q);
>  	set_exec_queue_killed(q);
>  	/*
> @@ -2277,6 +2327,23 @@ static void guc_exec_queue_kill(struct xe_exec_que=
ue *q)
>  	 * stays set until the queue is torn down.
>  	 */
>  	suspend_wait_wake(q);
> +
> +	/*
> +	 * We eagerly send a message to ourselves to disable scheduling, as the
> +	 * TDR is serialized (i.e., only one exec queue is processed at a time)=
.
> +	 * If an FD is closed with many exec queues, the TDR can be slower than
> +	 * the GuC scheduling contexts with invalid page tables, creating a
> +	 * cascade of CAT errors and engine resets, which is quite slow. Avoid
> +	 * this by immediately disabling scheduling outside of the TDR.
> +	 */
> +	if (!exec_queue_wedged(q)) {
> +		struct xe_gpu_scheduler *sched =3D &q->guc->sched;
> +
> +		xe_sched_msg_lock(sched);
> +		guc_exec_queue_try_add_msg(q, msg, KILL);
> +		xe_sched_msg_unlock(sched);
> +	}
> +
>  	xe_guc_exec_queue_trigger_cleanup(q);
>  }
> =20
> @@ -2329,10 +2396,6 @@ static bool guc_exec_queue_try_add_msg(struct xe_e=
xec_queue *q,
>  	return true;
>  }
> =20
> -#define STATIC_MSG_CLEANUP	0
> -#define STATIC_MSG_SUSPEND	1
> -#define STATIC_MSG_RESUME	2
> -#define STATIC_MSG_CGP_SYNC	3
>  static void guc_exec_queue_destroy(struct xe_exec_queue *q)
>  {
>  	struct xe_sched_msg *msg =3D q->guc->static_msgs + STATIC_MSG_CLEANUP;
> --=20
> 2.43.0
>=20
>=20
