Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09945606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 05:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ckEQmBQo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C33F310E99E;
	Tue, 22 Dec 2026 05:41:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6690610E99E
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 05:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797918111; x=1829454111;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2WBQ73iZpVVxy8YLrjNLNv+5nboqe1+hcbfZ7LxlRuA=;
 b=ckEQmBQoKoP4RshEskYhLnmDdeh3GUXFxfjJjNhh/8JtkbdoU9jyWs7M
 WeqvmZCcPJqyvT1Y/UrRDWs0itLwo9A6TdwtgL803ilUh80RFUexucBww
 NwfFhfQUkpIVP3Y6D3yU2wqEwbz9FGhXTv97bVAvm9ic4AKa3c9GQYvkU
 sPN2Wxi8gvFISZqW7uN+qZoT1MMX/ji7tXihutIiVqvA8RvRJXbSJOhyC
 UnCpleZESl6s5eZ8133EaVU5k2jkkHbf19PL//F1HZDUpKJBszhD7wfCw
 xXA5EyW4/hZDx0GO/Uz98hSx28vnViyb3rvpn6MEYlV94SQWzQ4dqJmlY A==;
X-CSE-ConnectionGUID: kqdSFwolSBybKHuNWiTWzQ==
X-CSE-MsgGUID: 6muPjc8LQMydAYEBijyMXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6934943"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6934943"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:41:50 -0800
X-CSE-ConnectionGUID: S6p6O1diThWfa3bPnTDiAw==
X-CSE-MsgGUID: vT6c3QdUSPy+GvCSlPPC8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18865886"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:41:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:41:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 21:41:49 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.47) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:41:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZHLtUsjo22yZIskDykW9Ghtvs+hQqnVD5CNYwMaMBwoVKm48LFuxZXxKsQZ/R12adgrmfuyH4Qwl48uRd1RDMKONeewhoS/6tuKD0CTLpO21OXkamW1bwXTfeEcUFZqitliiGFsm6sNhWwfgUzpZ5zqeM9KkglVk3YACn1FN/tRW0yJxSp/Xus/3gy/z+VCzckw+JQSRjglJQk/EBKyizPtb7b32Tqxw0MlWoq7up9XiYs9T8KnUsflQF1XRvjSdvMzfBT5F1JiHM8pezZ4WaauvpKlkTItGIp0IyIGycKIu59Je4w/hPHaubTyK55qBxP9kz5cOL6XBvCLgFy9wUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2WBQ73iZpVVxy8YLrjNLNv+5nboqe1+hcbfZ7LxlRuA=;
 b=g3KYZdFIVW4W0Ccn5V6EFHe8I5knC8vv27/c0nZd1S4yWu2njMZAJzN2ybvPJIQSijltiQU9giOf/4FjUu4hDWhKxLkzP90QR5OJoP/wZbUF6q7HJd0zxOfL4c06C5zQv03qvcyQ9zw6z+Bxw7u18Kg/2pogqi3bhdp2a651BqrQKDTcaGXMNlQzp0yKwL3CaN3zfRFIxebw4+LoZVimcYXpffzCn4wgMfkIaNdj/lrSd4krgwzlkK9ATlaWo6YTZ9QH2K6XHJUkO33J1/fXx1UyC23IU1q0+Sr/CdADCgWsP/TjWxWkJRlvT2u6LurSNJYPA2NxXYIUXXimWBI4Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ5PPF33E90C8BE.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::81f) by SA1PR11MB8427.namprd11.prod.outlook.com
 (2603:10b6:806:373::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 05:41:47 +0000
Received: from SJ5PPF33E90C8BE.namprd11.prod.outlook.com
 ([fe80::f97a:f4fe:aa0b:96cd]) by SJ5PPF33E90C8BE.namprd11.prod.outlook.com
 ([fe80::f97a:f4fe:aa0b:96cd%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 05:41:47 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v4 07/13] drm/xe/guc: Stop the relay worker on device
 teardown
Thread-Topic: [PATCH v4 07/13] drm/xe/guc: Stop the relay worker on device
 teardown
Thread-Index: AQHdkYgtMpV9wE+YBEG+May8LGpFsLdoiw7g
Date: Tue, 22 Dec 2026 05:41:47 +0000
Message-ID: <SJ5PPF33E90C8BE969ADCC0648936DEC1958158A@SJ5PPF33E90C8BE.namprd11.prod.outlook.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-8-lukasz.laguna@intel.com>
In-Reply-To: <20261221201453.691515-8-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF33E90C8BE:EE_|SA1PR11MB8427:EE_
x-ms-office365-filtering-correlation-id: 458499ef-eb22-4747-acc0-08df5fee44d0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|261026140227099003|10067099003|38070700021|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|6133799003|56012099006|5023799004|4143699003|11063799006;
x-microsoft-antispam-message-info: 2oxcft9vx7Ql0/chPxnTnrFCTeGolSO7dIbPKeniw5o9PUay1efyiRaoF5TzYf8i490XzEkq+K0hNjvjgYv9xvCKOGs5h9jV3ebHh4ppC/S3rO1ZmY97Rr4IsTb4PuXVWgXEDSWsXE1Hz3pHXjuSSG67WAQeqA8m8PVz/wfMTKGknw/vW1rFoANwN2aO/SvmmNyMKylTwIEeCIGU/85Avoootcej943d4LzdNcoeWODejHj1U6u2W5ltdTmnw1mIAzASnYLg5csVzZeif/Pa1aQndgaG10itNLm4o3OID/FG+P2NcgE9Pp82Ay8TACx1knmbVqCDweM/+4nx7wP4X84qy6a6lV8SSEREMCkn8nHV96uJoWXavkigXxnUsnr2EJPrgtuBZa+yZWpHmaMInYf90S4kY0ugEnLxxHp/O63647MYrLn6DiF1eENo3QigTPOFyZPcS55Q3tuAHistlzKOTiKts6ml+AYib68aCABD48LTYvvr9RgmVbzYZkntM5ZGywNeLqo+LTCM1FJgNkvYPOcIpCCnvDmNYlg6NYdz5y8trORy6qkwKSiIOXDG411cj17WmSZ1CqQ5XoOC724/ECmKkgj9svI4SW8XCZRZ5rOR/oD+XlQy2YVa4I3PRq9rUke+k8HBpQtL7EVdw52WEKf+J6+AV32MW5AoDSVTQ9SMwNza9bZKPbwY0otZFaLDFTQoAzt4TZqwGjr8zBbwB5q5arYFxYIOlmJq5b8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ5PPF33E90C8BE.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(10067099003)(38070700021)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?DEX2xoiHPXgGA0yVJ+8SRpRPmFv70D2+k5I5e35foIZyBOyJNO9w0BHAJtsJ?=
 =?us-ascii?Q?LnRjloO6Jksv3ZD9d6HMvtQUfxUuFzU8CTvDk1EYdbvYW/xJKrjvKv5+PUir?=
 =?us-ascii?Q?gNxAyq6I45MDLkELhKi0+rrLvMmpdSUlocL/uugsEelbC1JOF5UY2Ui+bjap?=
 =?us-ascii?Q?32QEncx3KeTw7hRAJ19K63vmYN/Pcjz54cU1U0DIWPqyBdOEFlRJynp7YVbF?=
 =?us-ascii?Q?Rzx0ggGU7V+bbkprfoXik9VcwDm7ioofLL+mgm4VlGSa/feCDBRa7yakMq51?=
 =?us-ascii?Q?+a0/S/1F/z6PzQtLsq7gupwpHit63RGzBIEPVA0QdYkW6l00g1oNknqBlZP6?=
 =?us-ascii?Q?7kN/RPbOV2OkRjywkeORWNDTKjrEGSV/YTGWPvWthulK5qHy+xN18ulWte0o?=
 =?us-ascii?Q?+EGBq2kboBgTlTWnqZMNC/1tdtFds6QyYEN3ogf9I8LDXQGyB3r6Y/6MoBky?=
 =?us-ascii?Q?cYASBNFPIfejbyOyN5o0z1tUFirjco9+7T/DjtAkePILTBw0EjL+a0ac8kDL?=
 =?us-ascii?Q?ElEcdo/g02RmNh8GL7hqqhzsSrOHRaJOr1pm+REvdlbRkHeaolmSxz1ad2Gx?=
 =?us-ascii?Q?ClXP9mputCQhr/CkgqsRFQ5OgI0qVzhw2FvSVK5Nv8/GUzh0R9PmaLm2wzVu?=
 =?us-ascii?Q?QEPUupg9WQ2RqcPUYvG/dhhJJ23s49OAmjaftkVFE5sOUGtHZKIUYVCzbaza?=
 =?us-ascii?Q?BUrrq0VShpyEJ2gcHsGZnAdJvyuNi20fnofbtnRPy1KttEYFqkwcBiAZmtQK?=
 =?us-ascii?Q?35DBXtc5hkTltjunElgCYDnmZs8bCiHviiAvPiQ9MXHQzQzvTwWhhyI1YZ/u?=
 =?us-ascii?Q?8OZJOn8ivIIKi9CoLPssgperVwV+/LWVd/kRLHvNSMDOR2VIC3GqdxL9AAow?=
 =?us-ascii?Q?9lS/BDEI4nDo/yD9t4j+nFINpWsjoZ4eN2A8+uh/tiBoS3SGh6QTf/sAgVM2?=
 =?us-ascii?Q?8cCdA2rqPZDz0Cfwg/C5VDSrqy1lCsFli0Zt6ZfvxJxx6y4/0I6hqqwu0xHN?=
 =?us-ascii?Q?v7P+DXr2MSvHqB4y/aIP6nCQX0GptxoYvrOD7FgLSNUTC2ERPW/pNnIuQtyq?=
 =?us-ascii?Q?5IiL7onTzUMTp5xEpSuEhrJuVeXR0jqH4X033yxkCc/sekIFeOgnT35l4X6k?=
 =?us-ascii?Q?zZMUbsSgOjTsWWfgoCK8QWMxh6NN0lxBYbEJHKlEbBxo9SRVYCZU26zmFl2P?=
 =?us-ascii?Q?840jfZGOBscR0x+XKvNoC/MFHEGAclwsonzzaWJLP6acxu9uI8/YKDhPjM3l?=
 =?us-ascii?Q?IxWtdZvFZLuk2tw6Izzo096YOcLe/uyvBFPyyWC3Mib89dhVsqhO4JzvMRf9?=
 =?us-ascii?Q?jxrmvtWRq2W7ZSl0QVdxafBQ/thAqhCttyAI5F0OGGW+FOAKWUGns8WoBGVI?=
 =?us-ascii?Q?QlLPpXBJrKsNJTYnl9+LN53XszbiVIWgJSCI2oH41ilSwnBL43GASLFOZtMm?=
 =?us-ascii?Q?AJcq34YyXw8pA9omSHJyizKxPTsGhssoYl7HgDs/TIPCHZO+yCviGhdSJBeA?=
 =?us-ascii?Q?wnDxxmFG3pbmPc5xM2LEPd7UDWdEIeBLXsD/E9vY7sUbXWXCIDepznDcTDlI?=
 =?us-ascii?Q?GgbRTuy6fURPFU+tAi1IQ8P8HNtLr3C5Nc+uYlbwwUHoCp+0z+XnD4rLQ0bJ?=
 =?us-ascii?Q?nbSkJt1ywjPj4DqzqPlHlbbsPPeK6gFPeECbEIu3+w9EcjGxPeE1kivrx88B?=
 =?us-ascii?Q?l7gK+BbDDyxJEKlOJms+GhxxDqvCXKPRkTUn1GAD8FnhUpH4HrZcEs/34hYW?=
 =?us-ascii?Q?rYQ0hYRD2Q=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: kRSBL/j62fdDAN929jtdKF/3yNde6IsNWPBWkiQYXQPsp7haNMxmqV8JoAWZ6rQS1SNMxcVFPEpTe2yyx54fQUAVYsinHOPMlajt2zTT12dyDifPrxs8uDdm11bYiJfS170Gw7J9F6YGDJp0Kf/pucxc0gGbBk2e8Wp0USDRcJ+yLbCaZ95T0076hjvgg4eszNO42dEbXsn5JIZ1hXBCDoWJc18VHvYmFfIeFskDcAreB4G+YH2sy/D7JorcUmc/85V4NguCCYZaH6Ktli3z5QIXxfEZf5OTvdoB12zR7q1ZKvH9sKPQTOK6t2S5M04umD5+UpEN7MlcxgJ84aSBJw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF33E90C8BE.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 458499ef-eb22-4747-acc0-08df5fee44d0
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 05:41:47.1145 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hzeZ8Y+LolRd6MzRwvk9TOdVJLlSRkUQ3bt4SXBdhiFy5qU+AcJJjTFzvSa+44oSxxXttm/jwQQam6mLjlIV+A6/i0JusCXYW1iuHlVUPYg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8427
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



> -----Original Message-----
> From: Laguna, Lukasz <lukasz.laguna@intel.com>
> Sent: 22 December 2026 01:45
> To: intel-xe@lists.freedesktop.org
> Cc: Piorkowski, Piotr <piotr.piorkowski@intel.com>; Upadhyay, Tejas
> <tejas.upadhyay@intel.com>; Laguna, Lukasz <lukasz.laguna@intel.com>
> Subject: [PATCH v4 07/13] drm/xe/guc: Stop the relay worker on device
> teardown
>=20
> Incoming relay actions are handled by the relay worker, but nothing stops=
 it
> during the device teardown. The worker runs on the SR-IOV workqueue,
> which is drained in fini_sriov(), one of the last drmm actions. A queued =
action
> may therefore be handled after resources used by the action handlers were
> already released, either by the devm actions tearing down the GuC, GT and
> VRAM, or by the drmm cleanup.
>=20
> So far this was not a problem in practice. On the PF, all VFs are disable=
d before
> the device teardown, so no new requests can arrive from them. On the VF, =
all
> incoming requests were rejected without touching any resources. This
> changes with the upcoming support for handling PF2VF_OFFLINE_PAGE on
> the VF, which reserves pages in the VRAM manager.
>=20
> Add xe_guc_relay_disable(), which disables the worker and releases all
> pending incoming transactions, and call it for all GTs from a devm action
> registered in the SR-IOV late init, so it runs early in the device teardo=
wn, before
> any of those resources are released. The CT is still enabled at this poin=
t, so any
> new incoming actions are dropped.
>=20
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>

Sashiko comment looks to be valid. Please check

Tejas
> ---
> v4: Handle also the devm-managed window (Piotr)
>     Explain in the commit message why it wasn't a problem so far
> ---
>  drivers/gpu/drm/xe/xe_guc_relay.c       | 32 +++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_guc_relay.h       |  1 +
>  drivers/gpu/drm/xe/xe_guc_relay_types.h |  3 +++
>  drivers/gpu/drm/xe/xe_sriov.c           | 27 +++++++++++++++++----
>  4 files changed, 59 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c
> b/drivers/gpu/drm/xe/xe_guc_relay.c
> index e528d95ba7fe..f12ce6573d99 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -806,6 +806,33 @@ static void relays_worker_fn(struct work_struct *w)
>  		relay_kick_worker(relay);
>  }
>=20
> +/**
> + * xe_guc_relay_disable - Stop handling incoming relay actions
> + * @relay: the &xe_guc_relay
> + *
> + * Disable the relay worker, wait for it to finish, and release all
> +pending
> + * incoming transactions. The worker can't be kicked again, and any new
> + * incoming actions are dropped.
> + *
> + * Must be called before releasing any resources used by the action hand=
lers.
> + */
> +void xe_guc_relay_disable(struct xe_guc_relay *relay) {
> +	struct relay_transaction *txn;
> +
> +	if (!relay_is_ready(relay))
> +		return;
> +
> +	spin_lock(&relay->lock);
> +	relay->drop_incoming =3D true;
> +	spin_unlock(&relay->lock);
> +
> +	disable_work_sync(&relay->worker);
> +
> +	while ((txn =3D relay_dequeue_transaction(relay)))
> +		relay_release_transaction(relay, txn); }
> +
>  static int relay_queue_action_msg(struct xe_guc_relay *relay, u32 origin=
, u32
> rid,
>  				  const u32 *msg, u32 len)
>  {
> @@ -816,6 +843,11 @@ static int relay_queue_action_msg(struct
> xe_guc_relay *relay, u32 origin, u32 ri
>  		return PTR_ERR(txn);
>=20
>  	spin_lock(&relay->lock);
> +	if (unlikely(relay->drop_incoming)) {
> +		spin_unlock(&relay->lock);
> +		relay_release_transaction(relay, txn);
> +		return 0;
> +	}
>  	list_add_tail(&txn->link, &relay->incoming_actions);
>  	spin_unlock(&relay->lock);
>=20
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.h
> b/drivers/gpu/drm/xe/xe_guc_relay.h
> index 385429aa188a..f71a9b92db78 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.h
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.h
> @@ -12,6 +12,7 @@
>  struct xe_guc_relay;
>=20
>  int xe_guc_relay_init(struct xe_guc_relay *relay);
> +void xe_guc_relay_disable(struct xe_guc_relay *relay);
>=20
>  int xe_guc_relay_send_to_pf(struct xe_guc_relay *relay,
>  			    const u32 *msg, u32 len, u32 *buf, u32 buf_size);
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay_types.h
> b/drivers/gpu/drm/xe/xe_guc_relay_types.h
> index b99a6686416b..b422a045a21f 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_relay_types.h
> @@ -27,6 +27,9 @@ struct xe_guc_relay {
>  	/** @incoming_actions: list of incoming relay action messages to
> process. */
>  	struct list_head incoming_actions;
>=20
> +	/** @drop_incoming: if set, incoming action messages are dropped
> instead of queued. */
> +	bool drop_incoming;
> +
>  	/** @pool: pool of the relay message buffers. */
>  	mempool_t pool;
>=20
> diff --git a/drivers/gpu/drm/xe/xe_sriov.c b/drivers/gpu/drm/xe/xe_sriov.=
c
> index 51b683abdb4a..0745a2cae0f4 100644
> --- a/drivers/gpu/drm/xe/xe_sriov.c
> +++ b/drivers/gpu/drm/xe/xe_sriov.c
> @@ -12,6 +12,7 @@
>  #include "xe_assert.h"
>  #include "xe_device.h"
>  #include "xe_gt_sriov_vf.h"
> +#include "xe_guc_relay.h"
>  #include "xe_mmio.h"
>  #include "xe_sriov.h"
>  #include "xe_sriov_pf.h"
> @@ -160,6 +161,16 @@ const char *xe_sriov_function_name(unsigned int n,
> char *buf, size_t size)
>  	return buf;
>  }
>=20
> +static void fini_relays(void *arg)
> +{
> +	struct xe_device *xe =3D arg;
> +	struct xe_gt *gt;
> +	unsigned int id;
> +
> +	for_each_gt(gt, xe, id)
> +		xe_guc_relay_disable(&gt->uc.guc.relay);
> +}
> +
>  /**
>   * xe_sriov_init_late() - SR-IOV late initialization functions.
>   * @xe: the &xe_device to initialize
> @@ -168,12 +179,20 @@ const char *xe_sriov_function_name(unsigned int
> n, char *buf, size_t size)
>   */
>  int xe_sriov_init_late(struct xe_device *xe)  {
> +	int err;
> +
> +	if (!IS_SRIOV(xe))
> +		return 0;
> +
>  	if (IS_SRIOV_PF(xe))
> -		return xe_sriov_pf_init_late(xe);
> -	if (IS_SRIOV_VF(xe))
> -		return xe_sriov_vf_init_late(xe);
> +		err =3D xe_sriov_pf_init_late(xe);
> +	else
> +		err =3D xe_sriov_vf_init_late(xe);
> +	if (err)
> +		return err;
>=20
> -	return 0;
> +	/* Stop handling incoming relay actions before the GuC and GT
> teardown */
> +	return devm_add_action_or_reset(xe->drm.dev, fini_relays, xe);
>  }
>=20
>  /**
> --
> 2.43.0

