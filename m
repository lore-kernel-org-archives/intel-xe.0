Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30597606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 01:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrB2tmci
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6B2F10ECD3;
	Tue, 15 Dec 2026 01:21:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C31610ECD3
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 01:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797297663; x=1828833663;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=GGBmTz1jcPQh6bJ7GFpcRzjMIZrBLUwlwbMK+yXwsmk=;
 b=VrB2tmci+xONijtrbKiuxZ+MsCOnvv+3aInLQShA+lXarvdEhIx1ms8R
 zHSt35d393BUb8aBGeO7+/4ep/e8LEOYZi+3IYp7NEjJN1xlWmJtpeAmJ
 9zHDk5zCZwstr7TtKVHuZTwhTuuDMnjefwQwRKD6In7fsW9kca5TbaQnt
 nE5eYrrS//rFYXNp9jvU8gEcXFzegt3eycY91tp70r5BZVBmwaMhEdYsS
 25++bsOFpPHTT2ti9ALKcG6NS7t1cx7sBz0LqRaRNvtpErbh38UTwH35I
 IFlAPG+xdLnv0lDZhtTbmJ+9EpL/4Q7EADy2S5ptpoCEXSf4AzPaWFHmI w==;
X-CSE-ConnectionGUID: bOTZSEb/SyeA9NGC0OAQiQ==
X-CSE-MsgGUID: iv9VqOQcTf6i5Ve25w+pKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6259369"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6259369"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 17:21:02 -0800
X-CSE-ConnectionGUID: 5DB19kl4S0G1nWZxQL0yjA==
X-CSE-MsgGUID: BwAKB16dQueMWcYi71CHrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="8333764"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 17:21:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:21:01 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 17:21:01 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.59) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:21:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aY14IxtmLraOWaUWgAEswhqKY3KpudsdyZNIqm6wU+ANf5PNK7HlXm24tk+FVfpbJ5/V1kfonw+13H1THT2BN8+Hm72xlh8o7sFEfjAizR8SioWmrSxDlTnWHRkhtHnnBWs7fAq9s24JTyVEbP0z/SsfZJyl4VelBNVdDWOBJiynarglXwaBPMBx+URGPvRWysFH4gSFv98EPGek4nBHuPPUsxdE2qs9VyuAwagMxs+H0K4vCdWu5ScQ1ME+wk2vSVxWj9EguczZNGClXSLjKnCyGvLvpfS4aBQH36pKHlE19QRvgMGE9kMzf2Tqn8MK6I5xiwB57uCDUIGLHZu8RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GGBmTz1jcPQh6bJ7GFpcRzjMIZrBLUwlwbMK+yXwsmk=;
 b=LjoD6I54xFT6F05f460E/z7Q2tEbCwF21NFaGbOT2aVHX+bVDUQe2X9OGKhhJMw0jkw5UKkwqkJUt9yMRVm20fjHrPR8JC7tr2lZJr5ZiXPNDsB7rOmoaBXOmgQG79rgRnB+5zPI7ZAtg2aoeXeC4NJZojlJ+HQDwiM6EXZMujqGiNe+KF5Z8L8ofTvBgA5eGqwcWzDnoHJSM6yLFKIBClnaebOUX4OPCs2IwVMTmv5udw7yD2qNaxWxbKl6SydpZPP7TTUycSXTTTVJy2qDZov92KMATIiEt08QzKJwGsJ6+apHhS5kpAeLM7E9qWPBaKf39v/PPj6Aze18/46evQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5447.namprd11.prod.outlook.com (2603:10b6:208:315::17)
 by SA2PR11MB5082.namprd11.prod.outlook.com (2603:10b6:806:115::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 01:20:58 +0000
Received: from BL1PR11MB5447.namprd11.prod.outlook.com
 ([fe80::9f88:5b88:b76b:271e]) by BL1PR11MB5447.namprd11.prod.outlook.com
 ([fe80::9f88:5b88:b76b:271e%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 01:20:58 +0000
From: "Lin, Shuicheng" <shuicheng.lin@intel.com>
To: "Brost, Matthew" <matthew.brost@intel.com>, "Bommu, Krishnaiah"
 <krishnaiah.bommu@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 =?iso-8859-1?Q?Thomas_Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 "Vivi, Rodrigo" <rodrigo.vivi@intel.com>
Subject: RE: [PATCH v2 0/3] drm/xe/guc: Fix suspend wait racing a GT reset
Thread-Topic: [PATCH v2 0/3] drm/xe/guc: Fix suspend wait racing a GT reset
Thread-Index: AQHdi78hNPjg1ryx5USNLGxefOSxlbddP9gAgAAHVJA=
Date: Tue, 15 Dec 2026 01:20:57 +0000
Message-ID: <BL1PR11MB544715824507469330FE02A3EA5F2@BL1PR11MB5447.namprd11.prod.outlook.com>
References: <cover.1797239233.git.shuicheng.lin@intel.com>
 <ayCKdL3OYEivi8gC@gsse-cloud1.jf.intel.com>
In-Reply-To: <ayCKdL3OYEivi8gC@gsse-cloud1.jf.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5447:EE_|SA2PR11MB5082:EE_
x-ms-office365-filtering-correlation-id: 75355566-6ffc-4349-9475-08df5a49ac52
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|5023799004|11063799006|56012099006|4143699003|261009223027099003|38070700021|22082099003|18002099003|260925021311599003|260925021911599003|261022105027099003|260925022911599003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: 2WL9UNUwdGxDc48fiXHq72jAfaKdYHSh/aCle/PvVQeMukt0H+Z3OLYFCT6N/zIJLsN0xVnoJZUx/bMCzY3X8lWLqnxmpgeg/YwSmQ2WgbaYL69Yy4yIfDG0B4caKnqMZHPV9pwR4Bkz8wl+ueJrsuO4VWnukKw9xRPXR0ch81wnf+a2BUCHvxTGnPJPnIpzlcrsZ1BxjPX98oZF41qjslKXTYm0T5eFMILWUgM76U/4QmjDjUBuT+BeuG9IFLAyk3ZlpZ3+5JOxSMKy/qkNLYiensTybVR6VBpngEHryxR2ED3TkPd7Nyu80b580MUkQFTbf79B/62TPDbUHdidMXuTJ9opCk0wP/xQ6BJbilW6Ru+L/qGJPHxstNec2BNfxi0WGJxPRussc94DqF4KM2TuKUldIOn76Co72ns36X9NRDtrPKxuIMiusc709kV3ETsEn6K+h4iFu7tZfdZfoagznqou9Iwgnb/GJNtimFvegTgVqvEKA813LwUzZXXO683a9kfdsCSwLRgJ8q4k3ASbquLpU8iIb3qfLbrs8zpZx0G+NRqAeZDsRmiP68PBHh6B2tFOOnEDZ+kaD/iKoOgDXVIS0bWv2KIkZ7RD4N9XAldT00zMpeWaafK6yFKaMn/ist71R0lvSsGhVSz2RKLJzrW9hKv1Lto++0Dd0G9mXqIMIpiR6uWMD2Qu7Mg/
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5447.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(261009223027099003)(38070700021)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(261022105027099003)(260925022911599003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?rR4GWkRqaV4AQ/CcdXNVYplys64gKMJeto0Qjn+pn3gqw/n8YgtAQkBHEX?=
 =?iso-8859-1?Q?s56r98xS219FdrHQIhfiVNxOL9vxE/soRBemMKOHqg/xG6fEOpns7+k38a?=
 =?iso-8859-1?Q?UdtlMzASoMHsZnwn2WtMik1C+JwmjjTALImxzNlQl5joucz65s9GPiRGrI?=
 =?iso-8859-1?Q?y9LngmzFHvtDaQBavVbCllng+D3jF4k6hu8B22OoWP3qPaGVs7zUsNJ5/y?=
 =?iso-8859-1?Q?zTPI5/jIM1TLFhtZxz/2SnZcAuUrNDSNVKs4m6PLixhkiVwncDMzHnmdnH?=
 =?iso-8859-1?Q?LW5Kh+M4flKls88p/73LHU73Wc5cezoSVKQlD4tCgTWqDsBQLb5C6Tu1eW?=
 =?iso-8859-1?Q?CYa06eYja2H4L/MQSWJ9G15L924j5cGtlwuKl4tJJ20kN+5xeabFJhk3+T?=
 =?iso-8859-1?Q?4ua4H+vKoO/n7s4SNeyUHwIXzVqQblpxEkrsfvUCje1JCFfhCK9bCFRrYe?=
 =?iso-8859-1?Q?YQukHBrJtShcMnWPW5nDqJXAaEl7y/iumVGqXY5Z1+/I5v7Ujn8sqZRIer?=
 =?iso-8859-1?Q?HcysdIFOGFgAp3+Tz03kpKX2df1eBE7/KKdOUTZD1mgdrei3A2W40DlF9H?=
 =?iso-8859-1?Q?Ak+8KvuI+ped5r/Or/VS88oxnignTW4q9bMzx6TlA2wg+nlTlgnVKqrkdl?=
 =?iso-8859-1?Q?1J4pxzvlFcLQY9mfZAa1zluxa3QIP0ZJmsFmgNhHa10lYjl0Os2rHD3+tH?=
 =?iso-8859-1?Q?rKRkGtIhGw+F57nF6vTR4URSVS9W8YQIwVsfq1xgO1gcm0hj3FPzSGtsI6?=
 =?iso-8859-1?Q?O1fkjSxum4jK3OY0Ro0Y7VioNc6JjogqZEq6/NcvvNH8+t1ZqwWYDGUrxZ?=
 =?iso-8859-1?Q?RXUQmrh+L56IDQJmXqvZ+8ts3JZBHdE07BIl4O7NrhJAP5P+LYFc0bskJh?=
 =?iso-8859-1?Q?e2XKOePTT2FzQgT6FyavHitVevz/w5YCWLtdD4RCNq4vNrLI+KH2nHu7cK?=
 =?iso-8859-1?Q?iIOmlFvDH3+tRyL3luxs5kfbvJ+vSVmAsYs8MBrZBd/eKJJioHmsq0zdnh?=
 =?iso-8859-1?Q?8LuZRLajtKdnR3pX++UNWCvqeEVwOqIiFceL6cEtfSuLL4O4Zz3XEX5Yc1?=
 =?iso-8859-1?Q?LWcRojISQ5GNg/bnif9yVQaCvATb5chUUTb9cdt8xNAu0WNILWCm++pr/t?=
 =?iso-8859-1?Q?XJk3J2ksQ9IAeywpIHg3zAvlp0xH+8nAGwzw9PwsZhi9HLKF5lU/N+emuv?=
 =?iso-8859-1?Q?XsvkndmwQlXvovhdUlKQevtybhZfELUjoWxy5nuZEsAIZR6dXMYwHogcJW?=
 =?iso-8859-1?Q?0jQkocb2l4kiBYlcoZpSnJsRTPQaFAHtOHHMoWwMIUcqHXEtJP2aKl8OIl?=
 =?iso-8859-1?Q?lPkF69dD6aoL6fL5709LXlimCN99wRKDI1RwpuGUOe7gGYDX8vdSMyoFyA?=
 =?iso-8859-1?Q?mHcW/bL8qevkdFi8FWDrghDr8MzFvgoVCwAijwL+hCv4vss0E+3bjkvF4Y?=
 =?iso-8859-1?Q?SLbIBZueL68DAfBBq5wI/mNXpvxhM7JPj5wSzfjotnMAFP6esKtgQ0I06s?=
 =?iso-8859-1?Q?j5JY7+6NXSKH0HmYlP8oGyqETpCpDkoCsHnZqlSUq8qCDoFA4XaBGCSQO6?=
 =?iso-8859-1?Q?AHn+c7Wcqx0K8opf5qYQzNQzVpyN78y3dLad79xuO3KROpp+vB/oQT+AoC?=
 =?iso-8859-1?Q?ZEMcUnyM2drj+oMnFiI1wJPnQh1P0IhlemoPvBDQn0WkFcRBY0KnsE+aDT?=
 =?iso-8859-1?Q?tTepGPUCFPZyzZ9iwymg06p/KcopYKzSkb2CwjWMaK3s77h63S3pcX+Zk0?=
 =?iso-8859-1?Q?VCuh4yECa3LcoRyV18vXiyVqL6aQSB4Mbqn7rTN0L40XEzoqtmmxrNGJv8?=
 =?iso-8859-1?Q?LRyWtQBciw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: biFy2zvZ3BMzqwbiR/ydbLHL5H5PNnTzgB0tRzvMOr6dMi5HVOFkwzUuItFyVnjkqH5rvoE9E3vnKQvplK0TEUKV6KVptcRc7eEf0VPyvR8LGExvCXm5EovpMUpyo7NIxe+t1LyunBBHwnUMBNALrbfuNW+WYjTTTZHw5pkxxsZsRqTopjrJdKUuZEuMMldkSJA3+3SjBlUbjRSfaEIeUFU4VdC+SsaotneY9A/bo4m3lSeHhUwGT8NIiLF3DSoKV+/ixaEcOhEwzQS5PQftJ075bYSd2ShUGzHvmCFIpJbEih/kh+Yns6/3rDJ9cp9TaadCktzAwK+UwNWvd9inCA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5447.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75355566-6ffc-4349-9475-08df5a49ac52
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:20:57.9630 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ojoR88oGXKRxVYnodmakfXUUfX4KQXnCswPSUxW1zris/epYKmAP7cYg3H24mOVbyGS88wkmneUOa4PiK5ea8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5082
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 8:32 AM Matthew Brost wrote:
> On Mon, Dec 14, 2026 at 03:34:33AM -0800, Shuicheng Lin wrote:
> > When a GT reset is queued, GuC submission is marked stopped before the
> > reset worker walks the exec queues. guc_exec_queue_wait_suspend_done()
> > treats "stopped" as "suspend done", so a suspend issued in that
> > window, or after the walk, is reported complete while suspend_pending
> > is still set. The hw engine group mode switch then resumes the queue an=
d
> trips:
> >
> >   Assertion `!ge->suspend_pending ||
> exec_queue_killed_or_banned_or_wedged(q)` failed!
> >
> > CI has hit this on BMG (see the Link tags in patch 3). With that
> > assert out of the way, a second one shows up, a stale SUSPEND message
> > left queued by the reset walk:
> >
> >   Assertion `added` failed!
> >
> > Patch 1 fixes a VF busy-loop in the interruptible suspend wait when a
> > signal is pending. It is independent, but patch 3 removes the "stopped"
> > exit that currently ends that loop at a reset, so it goes first.
> >
> > Patch 2 drops the stale SUSPEND (and any RESUME ahead of it) when the
> > reset walk completes a suspend. It does not depend on patch 3, and
> > goes before it so no commit in the series has patch 3 without it.
> >
> > Patch 3 is the main fix. The wait no longer ends on "stopped". If a GT
> > reset is in flight it waits on ct.wq for submission to restart, then
> > restarts the suspend timeout, so a slow reset does not ban the queue.
> > The time spent waiting for resets is bounded by one suspend timeout,
> > so a stuck reset can't block the preempt fence worker or the hw engine
> > group indefinitely. Waiters are also woken when a queue is wedged
> > without a reset, and undoing a failed mode switch no longer waits
> > again for a queue that is already reset or banned.
> >
> > Changes in v2, all for Sashiko's review of v1:
> > - Patch 1: unchanged.
> > - Patch 2: keep a RESUME if the queue has been resumed again since,
> >   which can happen without patch 3.
> > - Patch 3: only allow the extra timeout for a stopped GuC on a device
> >   that is not wedged and with reset budget left; wake the waiters for
> >   the reset once after the reset walk and wedging without a reset
> >   rather than for each queue; fail the creation of a user exec queue
> >   that raced with wedging.
> >
> > v1:
> > https://lore.kernel.org/intel-xe/cover.1797228394.git.shuicheng.lin@in
> > tel.com/
> >
> > Testing, on BMG with fault-mode IGT tests looped with concurrent GT
> > resets (debugfs force_reset and xe_exec_reset stress):
> > - Native, this series: 30 minutes with 921 GT resets: 0 asserts, 0 queu=
e
> >   bans, no lockdep splats, hangs or wedges. Unpatched, the
> >   suspend_pending assert reproduces within a minute.
> > - Native, this series before the last change to the extra timeout (the
> >   same code otherwise): a suspend/resume phase, another 30 minute run
> >   with 937 GT resets, and runs with a 3s debug delay injected before an=
d
> >   after the reset walk to widen the window (220 GT resets): 0 asserts, =
0
> >   bans, no lockdep splats, hangs or wedges.
> > - SR-IOV PF, on an earlier revision with the same reset handling: the
> >   same stress plus VF enable/disable with LMEM provisioning.
> >   Unpatched: 4 suspend_pending and 3 `added` asserts. Patched: none, an=
d
> >   no lockdep splats. This stress eventually hits an existing PF deadloc=
k
> >   (VF LMEM provisioning holding the PF master mutex vs. the GT reset
> >   waiting for the PF restart worker), with or without this series; that
> >   will be reported separately.
> > - checkpatch --strict and W=3D1 build clean for each patch (except the
> >   long quoted assert line).
> >
> > An AI coding assistant was used for the root-cause analysis, drafting
> > the code and commit messages, review iterations and running the tests
> > on the DUTs. All changes were reviewed and tested by the author.
> >
> > Shuicheng Lin (3):
> >   drm/xe/guc: Don't spin in the VF suspend wait when a signal is
> > pending
>=20
> Bommu, Krishnaiah is also looking at this - he has series but patchworks =
is
> down for me atm, so no link. I suggested the below which I believe can re=
place
> the final two patches here...
>=20
> Can you two coordinate together?

+Bommu

Thanks for the heads-up, Matt.

Yes, Bommu's series targets the same failure, and the fix you suggested
there covers my issue as well, so I'll drop this series.

Bommu, please check whether my patches 1 and 2 are still needed on top
of it. If so, feel free to take them into your series.

Thanks,
Shuicheng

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
> #define WAIT_COND \
> -       (!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
> -        xe_guc_read_stopped(guc))
> +       (!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))
>=20
> retry:
>         if (blocking) {
> @@ -2745,6 +2744,7 @@ static const struct xe_exec_queue_ops
> guc_exec_queue_ops =3D { static void guc_exec_queue_stop(struct xe_guc *g=
uc,
> struct xe_exec_queue *q) {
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
> >   drm/xe/guc: Drop a stale SUSPEND when the reset walk completes a
> >     suspend
> >   drm/xe/guc: Don't end a suspend wait while a GT reset is pending
> >
> >  drivers/gpu/drm/xe/xe_exec_queue.c      |  14 ++
> >  drivers/gpu/drm/xe/xe_gt.h              |  12 ++
> >  drivers/gpu/drm/xe/xe_guc_submit.c      | 229
> ++++++++++++++++++++++--
> >  drivers/gpu/drm/xe/xe_hw_engine_group.c |  17 +-
> >  4 files changed, 247 insertions(+), 25 deletions(-)
> >
> >
> > base-commit: 9d9f429ed638b953f817678dda9d258e2283eab7
> > --
> > 2.43.0
> >
