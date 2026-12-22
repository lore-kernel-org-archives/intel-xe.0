Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8714606A334
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PU9ltzru
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9258B10FB5A;
	Tue, 22 Dec 2026 15:53:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6567410E9DD
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797954790; x=1829490790;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=VaUpHNcUC1+uD60FEPP1xji28O+8ZpW/+uwMxUbJLl0=;
 b=PU9ltzruPzNW66F+GcUBQfJ0BZ/uh/Nc06egGmf1H3zjHfhS9pPwORi+
 deO+2fOGgt3ixSkoMsqtxyokTomRZfVN3rYn9Gx6x45RHL4Aqy4eNBJit
 6a3RAyiZ2X1GbKWSOcr/hmr5OatAFaQ/yxUeDL3sUARDPxPvCOFRNkKwu
 tkKotXXE757MVArui/o+k28qU84CFuHwvGMSuw/wOnntIvKrcK/8UaT8E
 +cw6oFOkAAikyKABhnnUBHiOBdukCSUMJeQ8va5+3c/DNMpmNhZjCRWA6
 WaGDX2Rw3huAbteRm7AUDzDs3QV9rBDUtKp9qqCZXQqQZPK6vNyjC/fd9 Q==;
X-CSE-ConnectionGUID: DQBr8aIqR6e+Af5Nud9otg==
X-CSE-MsgGUID: 0ayGcgEEQLC9MDgPbARQvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6988472"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6988472"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:53:09 -0800
X-CSE-ConnectionGUID: mfkYDuOITUyxV5mVlMFvXg==
X-CSE-MsgGUID: XG8YjMtmThCTMXfhjtzxAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19172115"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:53:09 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:53:07 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 07:53:07 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.31) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:52:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Itc4SdWS+tOuNR+K4CR9pfi0bTWowtx9SY5MoRreaHOnwmamY03wwv9dhkyg9Tbc68PAEBb3J/75KamqotRUbRk4ZPpVrACpeDrYB6RsNdbb4kpzI+bJMSRQi/OBT+qey9Kzrzlj9eBzZznTjmSaGvKTac9h3T0Gwoc8ytL8cfTSVuH4wlypeMc4WIiRVO1/HHFo/lLRmUO0hgS8/phcgd+iHE9i8KdsZxH8aZ1FKCd7erDuxM1qJtHZmaBoMidXEiL8+9aonJbv7S7ye9WR0AalfcYd+p1gGHrrtnKKjD/KgeCbMuqm7Q9UttE56ybjE8NwOu2S2Bn82QxsT0pIYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VaUpHNcUC1+uD60FEPP1xji28O+8ZpW/+uwMxUbJLl0=;
 b=Yp8kPF8fWj8Mo4lNyhi15GMFPqa7p1K+Bngvgb3Y0V5uJNNRTEnN/bI7bBRaJ3COMcjO1txlgJaZSbbfFXUa8HYankw85rItIn9zWN1/NBs94X0uDKDdgybxjyrhyOCqhZ5STwDP5+pohkjU3nKzfUPYUwH1Io8o44iSunweL3m0xkMkitrHPMGEbw1qgAwrVLy4REObBudMsG7hlNP4AwOPlcWIStXyMzWeXcLNubgXx+jBZtS3U+fdTu9gJjtD0se5gJnvFYfhTxMjeu8M17e95WTfgoiGwTODqXMtt5trPBG0/ECi5JCcFSdFAFoKUs/oBdWjT14yqp7No45qsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH0PR11MB5395.namprd11.prod.outlook.com (2603:10b6:610:ba::6)
 by IA1PR11MB6396.namprd11.prod.outlook.com (2603:10b6:208:3ab::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 15:52:56 +0000
Received: from CH0PR11MB5395.namprd11.prod.outlook.com
 ([fe80::2e5f:eb:b663:a490]) by CH0PR11MB5395.namprd11.prod.outlook.com
 ([fe80::2e5f:eb:b663:a490%5]) with mapi id 15.21.0688.018; Tue, 22 Dec 2026
 15:52:56 +0000
From: "Cavitt, Jonathan" <jonathan.cavitt@intel.com>
To: "Charles, Daniel" <daniel.charles@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Wang, X" <x.wang@intel.com>, "Yao, Jia" <jia.yao@intel.com>, "Brost,
 Matthew" <matthew.brost@intel.com>, "Cavitt, Jonathan"
 <jonathan.cavitt@intel.com>
Subject: RE: [PATCH v7 3/3] drm/xe: Synchronously wait for queue kill on FD
 close
Thread-Topic: [PATCH v7 3/3] drm/xe: Synchronously wait for queue kill on FD
 close
Thread-Index: AQHdh4GKP0pFRsue0UaEJ1gPWol2krdpSdmg
Date: Tue, 22 Dec 2026 15:52:56 +0000
Message-ID: <CH0PR11MB5395E884DA5A20BB53531172E558A@CH0PR11MB5395.namprd11.prod.outlook.com>
References: <20261209015854.144585-1-daniel.charles@intel.com>
 <20261209015854.144585-4-daniel.charles@intel.com>
In-Reply-To: <20261209015854.144585-4-daniel.charles@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR11MB5395:EE_|IA1PR11MB6396:EE_
x-ms-office365-filtering-correlation-id: 50397203-fa59-4e48-146a-08df6043a55f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: 1wNEGQ9KGNKPRPzwC/VJl1sJB8zoTDXNRaw/mup7oL6s8Joy+p647rsvKvcW8BqyefkVemsaKAkx0j5//44zTlynDMaO4qNPV1u6ggzzOeKO7lBb1KyJ0CnvllJ746VF8224pA0W1ih9McvrgHWyltU+HrUe3iNzXrBs6qhAyK+Ha0FYgm0BdWMIA7jQ2SijWwrzP/Ttlmj0OVjq7kvzyZuR85iy7KGPCGAaKB7pXvNYsFYYcMyq7eco1Nql/hHNvXSZCXKRTE6YAZX6cg1WfZlFx9UoqfR12AkejsbIuEowBavOPQlxE7gTmr7wCGsJYLOSsrRhNvbkKmndZ+j4JhXQURZFcgI3bZI9WbP/W+x9bLYgDyJfrE7dqPFBOdOCM2simsHj5Ly8Cp0eEo5RT2cTiR4Osg2TPDtwiJs8vEPKvF5Qz6ewR8F/eTgdAShWn0iCWTmMBc/p2qhTHb2nf9H227tgOenabAMsigmnQ+1rvA5qaFgXQXH8xnY9gGVvITwB1f3Q2J1MUB78T3vU/oKNuMEsrckEgF7Z+0huKm9rTA9QBlimeyD8bt1Hl7tMAwu2miMXWP5smNwqE6JBxYJyJ3Tfb27yHfoi+7eecLugPF+uhmRmvLRtkAwqD7QOCs1DSxJ7nCG8yd6ZJ/rybCE4epbqhUcqQST0V7QpgKwGKp9FmCz47DwWkKm7s1Tcghs72GqYUJYQyBQ92jZ3ya6BMoPgYSwONekzHnBDxas=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5395.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?U7Vev5l7i0VbG/0T49V4fth16YGUso5gPH5eJ9582GnSurDgboH7WUf2EOIF?=
 =?us-ascii?Q?Nt21wmHZPpuRoEv03MnqP8W9otzTg8/pZgWl/WKfixdWUJBfVNTf2dzle/IE?=
 =?us-ascii?Q?euZCG11k4z/9UzhOlguGb3g0OuZ9j4pFlRmpKAkgy2hXrp3I5+9Lz2I/yP+k?=
 =?us-ascii?Q?Yv5Y6wEjfSeD/FkxksltYFhGN2iLOHyh1GRtfcIHzbQPvD0uf6x6XUUhj954?=
 =?us-ascii?Q?iGUnZUezCpDDW8QyfcyFH8nL0JVA1nTjPRicmFjvLS8VPa6XyFSyhkWzguAo?=
 =?us-ascii?Q?4yEN9vEwL/78/ppk0WxVGTK6OW2j0TDNo0m1HUWkMkFSmXJVmcBHFb+wVDDw?=
 =?us-ascii?Q?HKtsxJg5MfWItWpshwr1JSAFQM4lZTNfhxbx8/xE6VJc4657x4b5DmF74YZx?=
 =?us-ascii?Q?CfENRk9lXgBnptypfrat+slRZogi8MYHQCOqC28W5Di1b0+BTrSKryJQK14b?=
 =?us-ascii?Q?pvIgnPoyHY+32ly3kKTMxNyBpSizvh+V9XsviveulaGTN9Q+krLFBlazZ7Mh?=
 =?us-ascii?Q?740YVL6cJMqT/5/yY2hU/HlIbnmpNX+PxXloMb/Yoh6rjtJ11QbOzkicDiIe?=
 =?us-ascii?Q?IZZgdIZlWr2WFzx+td4NNstfjQBr6zVTtkpsnHaz6UcU/tVqondB1hOUiDca?=
 =?us-ascii?Q?W7KlTfs9D/xgosMBN9GU/TzJnpAju3t0psPnK202Bflz8GakYQ+YCIfc04p7?=
 =?us-ascii?Q?lq/S1pef5L0vZj4+Z+S3QV5HqTSbZ1IZ76Wc+Xeptyg1ePUUQQY65ExO/w0j?=
 =?us-ascii?Q?QiFIg3Q3LfD+lhTIo2QtvHk6HIgwJ3ZNaQ98FF1DCuGo6FXeA/JRrcWi/Zko?=
 =?us-ascii?Q?UqYlh5aaqRnE4PMlQ/T8HDbCVJn734zaRb4iqJU6I18EEASLl6Ai0sVfk+k/?=
 =?us-ascii?Q?DWY0C8ZR2XVHTXVdQtkfLCsTg1FE4rPuKzW00kxjgBvqDhnT2xmUJozFeAC8?=
 =?us-ascii?Q?N7PNIQctSPB1Q95+b9Beo9TJ1FDlVygE+F+jcE1xiVop45zyYjc4GSFM6WiE?=
 =?us-ascii?Q?/wcll0PxJ4AlHtqNoc7oonx2DCaccXJdagPSDT4jYm24aYYP7LHTE+8VMJaM?=
 =?us-ascii?Q?IsduJzfGGav9PCEYPemLbCK84AszT00IL5UMAkDEQxTukbpQ+V9BJgFIqKU7?=
 =?us-ascii?Q?SUeMUy9meG0KxMuhRLbwYl3p6rsRMk0b1oPBjja9f2j7Cp0o65ZRy5R73TmX?=
 =?us-ascii?Q?3kZItLVpIIZ7E38Si1F0qf436CV6cSSHTXQw1k1qAyZHR48gm48EGNAU+vuK?=
 =?us-ascii?Q?ESj5pBHTQ3r8QGGZLGav6zJ12QuJkvubdR7fuQhzXgvqQHVKtdJrgDsoao15?=
 =?us-ascii?Q?Wnoj52j1Jj1pw+0QKOzRjnhmnea/xXqFJZn+u7hwB4FbV1r0q3K6IoFhU/SW?=
 =?us-ascii?Q?dTu3zefbZLyCFsTo3KMOQOTzp6C+4Oj+IOYo04LdSiStLltKheU1/50QsAV5?=
 =?us-ascii?Q?6V6o4JowsPBoXcsCt2pDM0AQb4lJnffiN5mVmtsWBTKCrUR/fq6jzuBZT6ji?=
 =?us-ascii?Q?msAYTU4M4mtVyw6PehDDWKf1Ugy3IeRph9U1ok0lQ6UJK0TxXm9OBypHWQVi?=
 =?us-ascii?Q?y9vVXa4oGbf28usirVAjK6uoJwPGNuhdpHFQJZXGpcYWktRUsenb/EuemSqI?=
 =?us-ascii?Q?lDFpYDFuTjOGJSdzzgM4pcdR4CPLvRE+rrG7U5EdRS0Dk7BP3vm8cTIgSLlv?=
 =?us-ascii?Q?CpckZ3W6YVhWvkN84RuCZaQYYXLCUglFc6M0H64tGg5fvZoL0/1S0Fhq4/+P?=
 =?us-ascii?Q?8urhMWJRfQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: av1h9wZvMyIS6E809OpJjnHjkyZ+g17h0eqq9wp3kl7GmJkQLsWz9xTWgApEj4CXY+nV4Wfc/+8rO+yO/xmoK0MxDnY4Kiry20dvgRAjqiQYw+YhIADliobf6jhO5UkOrcA2+e/diGoQCqaXcY+blJPkJ2tcWHFEmVlm8AcuxdHV0pHr14bagX9X9z5BYn9YSvYlAbzhc+1GF5PVvIY6T0fdpp8qoldZWdyPRzcqhIgtjV24TuelDWCHTq0rby4x4BEJcEJFD3t0bLrNXXbA2hkM3VPSkJNH7xQqkG3VCKVbOTBLqqrzCjHTD5ofjBUwUk7W8OGZ7hbpO/hEaOqfNA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5395.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50397203-fa59-4e48-146a-08df6043a55f
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 15:52:56.3398 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RL8nV2KgsSBPnAkOXx4uHcWzyeLarNSwWbhRfmpJb8df+AomboxoBrZ7cV0exL11i7eXT1Rs08baR8v0/bBhNZpWGedSHHeyVYNwnXr/ULY=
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
Subject: [PATCH v7 3/3] drm/xe: Synchronously wait for queue kill on FD clo=
se
>=20
> The early KILL message disables GuC scheduling outside the serialized
> TDR path, but xe_file_close() does not wait for it to complete before
> dropping queue references. GuC may still schedule contexts whose page
> tables are being torn down, producing CAT errors and engine resets.
>=20
> Split FD close teardown into two passes: first kill every queue so all
> KILL messages are queued in parallel, then call the new
> xe_exec_queue_kill_sync() and drop the reference for each queue.
>=20
> The GuC backend implementation waits, with a timeout, for scheduling to
> be disabled with no pending enable/disable. The wait also completes when
> GuC submission is stopped, VF recovery is in progress, or the queue is
> wedged. If GuC does not respond within the timeout, a GT reset is
> triggered to stop GuC scheduling.
>=20
> The kill_sync waiters use a dedicated kill_wq instead of sharing ct.wq
> with other GuC waiters. SCHED_DONE handling wakes kill_wq after updating
> scheduling state; submission stop, wedge and VF migration recovery also
> wake it when there are sleepers. The existing ct.wq wakeups are retained
> for their other users, including after a scheduling-disable response.
>=20
> v2:
>  - Bound the wait with a timeout, GT reset on timeout (Sashiko, Matt B)
>  - Drop the flush_work() loop (Matt B)
>  - Use xe_assert() for the killed-queue check (Matt B)
>  - Merge the put loop into the kill_sync loop (Matt B)
> v3:
>  - Wait on a dedicated kill_wq instead of waking ct.wq on every
>    scheduling-disable SCHED_DONE (CI)
>=20
> v7:
>  - Update the waitqueue description for existing ct.wq wakeups.
>=20
> Assisted-by: LLM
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
>  drivers/gpu/drm/xe/xe_device.c           |  5 +++
>  drivers/gpu/drm/xe/xe_exec_queue.c       | 13 +++++++
>  drivers/gpu/drm/xe/xe_exec_queue.h       |  1 +
>  drivers/gpu/drm/xe/xe_exec_queue_types.h |  2 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf.c      |  1 +
>  drivers/gpu/drm/xe/xe_guc_submit.c       | 48 ++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_guc_submit.h       |  1 +
>  drivers/gpu/drm/xe/xe_guc_types.h        |  6 +++
>  8 files changed, 77 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index d1a6ed2d1500..ad1d16757a3b 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -196,8 +196,13 @@ static void xe_file_close(struct drm_device *dev, st=
ruct drm_file *file)
>  		if (q->vm && q->hwe->hw_engine_group)
>  			xe_hw_engine_group_del_exec_queue(q->hwe->hw_engine_group, q);
>  		xe_exec_queue_kill(q);
> +	}
> +
> +	xa_for_each(&xef->exec_queue.xa, idx, q) {
> +		xe_exec_queue_kill_sync(q);
>  		xe_exec_queue_put(q);
>  	}
> +
>  	xa_for_each(&xef->vm.xa, idx, vm)
>  		xe_vm_close_and_put(vm);
> =20
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_e=
xec_queue.c
> index b1a8ef66ea47..3489b26c403b 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> @@ -1662,6 +1662,19 @@ void xe_exec_queue_kill(struct xe_exec_queue *q)
>  	xe_vm_remove_compute_exec_queue(q->vm, q);
>  }
> =20
> +/**
> + * xe_exec_queue_kill_sync() - Wait for queue scheduling to stop
> + * @q: The exec queue
> + *
> + * This function waits for the backend to finish stopping the queue afte=
r
> + * xe_exec_queue_kill(). It is safe to call multiple times.
> + */
> +void xe_exec_queue_kill_sync(struct xe_exec_queue *q)
> +{
> +	if (q->ops->kill_sync)
> +		q->ops->kill_sync(q);
> +}
> +
>  /**
>   * xe_exec_queue_destroy_ioctl() - Destroy an exec queue via IOCTL
>   * @dev: DRM device
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.h b/drivers/gpu/drm/xe/xe_e=
xec_queue.h
> index d48775ef6baf..b7079c35e822 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.h
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.h
> @@ -120,6 +120,7 @@ bool xe_exec_queue_is_lr(struct xe_exec_queue *q);
>  bool xe_exec_queue_is_idle(struct xe_exec_queue *q, int extra_jobs);
> =20
>  void xe_exec_queue_kill(struct xe_exec_queue *q);
> +void xe_exec_queue_kill_sync(struct xe_exec_queue *q);
> =20
>  int xe_exec_queue_create_ioctl(struct drm_device *dev, void *data,
>  			       struct drm_file *file);
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/x=
e/xe_exec_queue_types.h
> index 44a41ddc7a05..611d348145a6 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
> +++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
> @@ -296,6 +296,8 @@ struct xe_exec_queue_ops {
>  	void (*reinit_kernel)(struct xe_exec_queue *q);
>  	/** @kill: Kill inflight submissions for backend */
>  	void (*kill)(struct xe_exec_queue *q);
> +	/** @kill_sync: Wait for the backend to stop queue scheduling */
> +	void (*kill_sync)(struct xe_exec_queue *q);
>  	/** @fini: Undoes the init() for submission backend */
>  	void (*fini)(struct xe_exec_queue *q);
>  	/**
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_=
gt_sriov_vf.c
> index f28af714e784..3241a7e26100 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -981,6 +981,7 @@ static void vf_start_migration_recovery(struct xe_gt =
*gt)
>  		smp_wmb();	/* Ensure above writes visible before wake */
> =20
>  		xe_guc_ct_wake_waiters(&gt->uc.guc.ct);
> +		xe_guc_submit_wake_kill_waiters(&gt->uc.guc);
> =20
>  		started =3D queue_work(gt->ordered_wq, &gt->sriov.vf.migration.worker)=
;
>  		xe_gt_sriov_info(gt, "VF migration recovery %s\n", started ?
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 6c938aa4e154..bf220b98c26f 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -326,6 +326,7 @@ int xe_guc_submit_init(struct xe_guc *guc)
>  	gt->exec_queue_ops =3D &guc_exec_queue_ops;
> =20
>  	xa_init(&guc->submission_state.exec_queue_lookup);
> +	init_waitqueue_head(&guc->submission_state.kill_wq);
> =20
>  	primelockdep(guc);
> =20
> @@ -560,6 +561,26 @@ static bool vf_recovery(struct xe_guc *guc)
>  	return xe_gt_recovery_pending(guc_to_gt(guc));
>  }
> =20
> +static void guc_wake_kill_waiters(struct xe_guc *guc)
> +{
> +	/* wq_has_sleeper() implies a full barrier, pairing with the waiter */
> +	if (wq_has_sleeper(&guc->submission_state.kill_wq))
> +		wake_up_all(&guc->submission_state.kill_wq);
> +}
> +
> +/**
> + * xe_guc_submit_wake_kill_waiters() - Wake exec queue kill_sync waiters
> + * @guc: the &xe_guc
> + *
> + * Wake any exec queue kill_sync waiters so they re-evaluate their wait
> + * condition, e.g. after VF migration recovery has started.
> + */
> +void xe_guc_submit_wake_kill_waiters(struct xe_guc *guc)
> +{
> +	if (guc->submission_state.initialized)
> +		guc_wake_kill_waiters(guc);
> +}
> +
>  static void xe_guc_exec_queue_trigger_cleanup(struct xe_exec_queue *q)
>  {
>  	struct xe_guc *guc =3D exec_queue_to_guc(q);
> @@ -1446,6 +1467,7 @@ void xe_guc_submit_wedge(struct xe_guc *guc)
>  			if (xe_exec_queue_get_unless_zero(q))
>  				set_exec_queue_wedged(q);
>  		mutex_unlock(&guc->submission_state.lock);
> +		guc_wake_kill_waiters(guc);
>  	} else {
>  		/* Forcefully kill any remaining exec queues, signal fences */
>  		guc_submit_reset_prepare(guc);
> @@ -2347,6 +2369,28 @@ static void guc_exec_queue_kill(struct xe_exec_que=
ue *q)
>  	xe_guc_exec_queue_trigger_cleanup(q);
>  }
> =20
> +static void guc_exec_queue_kill_sync(struct xe_exec_queue *q)
> +{
> +	struct xe_exec_queue *primary =3D xe_exec_queue_multi_queue_primary(q);
> +	struct xe_guc *guc =3D exec_queue_to_guc(primary);
> +	long ret;
> +
> +	xe_assert(guc_to_xe(guc), exec_queue_killed(q));
> +
> +	ret =3D wait_event_timeout(guc->submission_state.kill_wq,
> +				 (!exec_queue_enabled(primary) &&
> +				  !exec_queue_pending_disable(primary) &&
> +				  !exec_queue_pending_enable(primary)) ||
> +				 xe_guc_read_stopped(guc) ||
> +				 vf_recovery(guc) ||
> +				 exec_queue_wedged(primary), HZ * 5);
> +	if (!ret) {
> +		xe_gt_warn(q->gt, "Queue kill failed to respond, guc_id=3D%d\n",
> +			   primary->guc->id);
> +		xe_gt_reset_async(q->gt);
> +	}
> +}
> +
>  static void guc_exec_queue_add_msg(struct xe_exec_queue *q, struct xe_sc=
hed_msg *msg,
>  				   u32 opcode)
>  {
> @@ -2838,6 +2882,7 @@ static const struct xe_exec_queue_ops guc_exec_queu=
e_ops =3D {
>  	.init =3D guc_exec_queue_init,
>  	.reinit_kernel =3D guc_exec_queue_reinit_kernel,
>  	.kill =3D guc_exec_queue_kill,
> +	.kill_sync =3D guc_exec_queue_kill_sync,
>  	.fini =3D guc_exec_queue_fini,
>  	.destroy =3D guc_exec_queue_destroy,
>  	.set_priority =3D guc_exec_queue_set_priority,
> @@ -2919,6 +2964,7 @@ static int guc_submit_reset_prepare(struct xe_guc *=
guc)
>  	ret =3D atomic_fetch_or(1, &guc->submission_state.stopped);
>  	smp_wmb();
>  	wake_up_all(&guc->ct.wq);
> +	guc_wake_kill_waiters(guc);
> =20
>  	return ret;
>  }
> @@ -3482,6 +3528,7 @@ static void handle_sched_done(struct xe_guc *guc, s=
truct xe_exec_queue *q,
>  		clear_exec_queue_pending_enable(q);
>  		smp_wmb();
>  		wake_up_all(&guc->ct.wq);
> +		guc_wake_kill_waiters(guc);
>  	} else {
>  		bool was_pending;
> =20
> @@ -3527,6 +3574,7 @@ static void handle_sched_done(struct xe_guc *guc, s=
truct xe_exec_queue *q,
>  		 */
>  		smp_wmb();
>  		wake_up_all(&guc->ct.wq);
> +		guc_wake_kill_waiters(guc);
>  	}
>  }
> =20
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.h b/drivers/gpu/drm/xe/xe_g=
uc_submit.h
> index 3739215dfb0b..6505a44a6913 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.h
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.h
> @@ -28,6 +28,7 @@ void xe_guc_submit_unpause(struct xe_guc *guc);
>  void xe_guc_submit_unpause_vf(struct xe_guc *guc);
>  void xe_guc_submit_unpause_prepare_vf(struct xe_guc *guc);
>  void xe_guc_submit_wedge(struct xe_guc *guc);
> +void xe_guc_submit_wake_kill_waiters(struct xe_guc *guc);
> =20
>  int xe_guc_read_stopped(struct xe_guc *guc);
>  int xe_guc_sched_done_handler(struct xe_guc *guc, u32 *msg, u32 len);
> diff --git a/drivers/gpu/drm/xe/xe_guc_types.h b/drivers/gpu/drm/xe/xe_gu=
c_types.h
> index 6da43691e54c..0f8d1a5e3aea 100644
> --- a/drivers/gpu/drm/xe/xe_guc_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_types.h
> @@ -93,6 +93,12 @@ struct xe_guc {
>  		atomic_t reset_blocked;
>  		/** @submission_state.lock: protects submission state */
>  		struct mutex lock;
> +		/**
> +		 * @submission_state.kill_wq: wait queue for exec queue kill_sync
> +		 * waiters, kept separate from &xe_guc_ct.wq so that waking them
> +		 * from the G2H handler does not wake every CT waiter.
> +		 */
> +		wait_queue_head_t kill_wq;
>  		/** @submission_state.enabled: submission is enabled */
>  		bool enabled;
>  		/**
> --=20
> 2.43.0
>=20
>=20
