Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9E6606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kgHYyTvZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C656210F6E8;
	Mon, 21 Dec 2026 14:49:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A47B10F6F2
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797864543; x=1829400543;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=fqisPjflHYnj3LErO3CK0OCi3z8PyFQ2JPsZQoNf+5g=;
 b=kgHYyTvZkwm/RcBp9FOFJ4/Ab/NBP835y/x40zYcTR3PVrZebS0u3NTf
 ICWLSgIIuFvWGhJyCX7s8XUwvuK9ZTQYKAC0Vpx+O5yVkgx9T26Lr56yP
 DPZMv33DnzKGsyh6Pfh6C48/sDiRKgCLY01K+kPWODNmeR/GtkIDhiYdC
 NaPlE3i4s3Fp8eTW3VPhMzEjpAAh6u+g92chI3lQ1xVfK4Cw0NMZATUok
 24r1vx8fNkOJ7LZWA1p//7b3iod8y0qmEX4AYv8JTXVpbm3PA6zKQaITe
 koLOPd4Zm2dPjGACLt0e0Tl9JDJnQC/RlcYqSClNPqkOPhUhQOCftj4v+ w==;
X-CSE-ConnectionGUID: cadgMvDZSIGM0BjtTWyqow==
X-CSE-MsgGUID: jQf0mnmaTnCJnkb1VBujMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7088169"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7088169"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:49:02 -0800
X-CSE-ConnectionGUID: FZxBd1p+TcWqfswQkdL5uQ==
X-CSE-MsgGUID: XNd469TeRSetIR/r5cCsNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19484145"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:49:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:49:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:49:01 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.66) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:49:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ohlCnpRxr0luAHaDknkSA8jUpsc7XEOeR3WnE6ulUfOxIYWq431h/OgesKpxpkqLaV/qqB2Tct1WCRPv0fLLB/9eYoe99ggM3/Tfuxl2VIqV4oY0aFo0ybuA4pzkMdTxB2fQOFW7M9Bi8SJZG71FSjCIlsqNANpcTlZgDEK3nj9MA8oDytTHoCJl+2ki2lIkxQejjw+dAEJv8rwCZCavnnJBNlt5b6pwD6E1r1AMGGyE/qxZpl5P3hkHnuR3MaTv4F/AgQNPXNVmDPmPteA1YPSf7f4ugqakfvQ3S4Npfngmil+4FtC8W0uS+vuhpK9/8x3iJjOzjkcgiO01pI0KMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fqisPjflHYnj3LErO3CK0OCi3z8PyFQ2JPsZQoNf+5g=;
 b=xgPemIn/opUyNr/+McPeo2nR739hL+4Pl5eiYPwFA+26ZZ9jBwE9LnPQiErrsNsFyht2UMFoeN3S18lHNQVrIIrpdcUYFZ9+MclTzG60tT0f8VGEDXc37qjxM+7BYsnLqAVxNanLWXbJdFWJSwuEsV/GBcZte6DecXyiu0PIUUiDhBc/QW7rZBV6zcLrbBB+Q/AZwio9wDi5d/7Sb78jaMqIGfwzlUS8If8Nz9wGzjKgTR0YFnNVze9Elv7Tq1GFQloNKZCXpzZeEc0RgxOddZi1KhFAnd1sAZuFdkNJ9CJe+6h+rR41uBO1FQp5mxnO3cRJuSBeAXu7mt2lmy2MVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5080.namprd11.prod.outlook.com (2603:10b6:510:3f::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:48:58 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 14:48:58 +0000
Date: Mon, 21 Dec 2026 15:48:53 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v3 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
Message-ID: <20261221144853.onqflaaklvbxaska@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-11-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219153903.359273-11-lukasz.laguna@intel.com>
X-ClientProxiedBy: TL2P290CA0027.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::11) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5080:EE_
X-MS-Office365-Filtering-Correlation-Id: 681680ee-f643-4914-414b-08df5f718b20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|261028144727099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261009221227099003|261009223027099003|261102123227099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: J+xh/dx/gvlENSRkix4pduc/oxv+OgGT4zQ4SUoZ7M9JDxTzqcYa+m5I5MGYkLniZ18US+TCUHZHSBT9oiNpn3QX5Qcu7tw3p8lVfHUxQwHsQIPHCeFuqIyQtP6NWLZBmelep/8je5TUldvejH5QLaq6o9ecdOlmV37ZQo8GNAostFhMk02w8z8qOqDgYHdNbFa1UP9jpbvXhjELFIta4CC+Vhusr8rbiosA7QsOMHHyrB6Bm60M/Su1di/DNxCP+nWA4S5ZRukosnGSLa3qNQS/ZNj4zDWmBRTqZzzuKvrxPDLZ/lwMBVixRI9QpPbUjIINvVUiL4/t5yRSCL7jXens/y5snEozAdGqYsRmkgQD1ohEJdzZT7+FHcSp3WTlf5m2ADpvn7W0HGcrJ3O9xgT5uEffGWeG05eOIxxuTX/xP6af4Y5gMuX3+WBOKYGB9FtLK2ue7DpFpaMyLoTDS7E88ldOfxrmfYx+x66vR8Cd7uxj6PfFO52lnPQejl2ihBAWdoHya9e0lCONsQKbUK0BtK5Tl6oC27minFHOdlruM5sTJBMc+/HdusYj4353IvCr47yMWi0/+dxKBFu1FeLQ1FXoSU/c+PkP22iFaOtSDyVPOZUZq/aMu9WmLG/ru7vZbdh+Ikj4T9bmtfeyC9/0N66T4Yxkmyn0oZ5Yw0c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261009221227099003)(261009223027099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NzF5ODZLUTZLZXhsQmpyQ2QzK09NeUlXM1A0dUpHU2I4aTdvV2xITklMK3VE?=
 =?utf-8?B?Mm83USs0d1JiZW8rNkpxWWN1dVRjaUVQYkk2ZS85Q2NSVm0rRmRRTlpLUmVT?=
 =?utf-8?B?ZUM0NXpBMXVOcVRDbjZuTk1uTzR1VmRFYmtzTXdTZ0RmbzVjc1cyV21JYjJW?=
 =?utf-8?B?L3orbWV4eHZsenRlaVZOYzVEbHBlQkxwdzlCWUZ3T0EvbDF2bEthUDRZZ2lK?=
 =?utf-8?B?dXVzZTNwWDZQeGNMVnRleGZKRFRsMDg5bFY5S2gwZGdBVDUzcTFxWjlxQXFE?=
 =?utf-8?B?b0dPMDB3Mk95WjIwRUJvVVdNNmRlVHpwTDE5Q3R1NUo2TjdqVkcxdk9zVmZ1?=
 =?utf-8?B?S0Z3bzdsWDgrR1QyTWF6ZGx3dUEwbTc4STlUaTlZRjROaG56dGJ3NnlweVEw?=
 =?utf-8?B?SDZJUEMrbDJmR3EyRFovTzd5TWY5N3VEcWE5K3Z1dVd3WFc1SWtlMzJqR2or?=
 =?utf-8?B?TEZIMFRDaUxvN3c0T3NCVCtCRGl5MElSTUxEejR2S0E5Z3ZqWXBCRjhaZVlF?=
 =?utf-8?B?UE9XWm5nY2ltV244aktsaXhUYS9WdXBzak54YWdkUTJzc0Y1NzNIKzhRWHEz?=
 =?utf-8?B?TExQQzk4blpYZjhTS0VBMXFtR00ydVVUSW1wZ212elhpZmUwUFYvdmlGWWdq?=
 =?utf-8?B?VDMyQ2srZUl3SlUyWm5Mc09OL2xoVUdDZVByS2xCTXFMN1UyVGVlUHJRdTNB?=
 =?utf-8?B?QUhFOVpEdDBCdEdIamptaytzN3BtWE5VdDB1cWRyVHVCZkhKTkxVQktiYWVG?=
 =?utf-8?B?QmdNa1VBS2hwL3licjJldXc2dlE1bU0xSGhnK2NjZ1ZTUHlMdm5vT1lYZEg5?=
 =?utf-8?B?YkhmK0ZMRERHYXkzY0RyVFE1NStDU3RJOWo4OVVJZmV5M0c1Yjc3cWNjZE9X?=
 =?utf-8?B?cGNNMGRSY2p0ZXBXQ2hudXF0QjRuOFIxQnRzTEtCZUd3Zk1zTEhVT0V4d0wz?=
 =?utf-8?B?QUZnOFJ6aS9PNTBQQmgxZ0VoRlpLTjBSWFQ2V3c3b1hDWHVyZFR6RXlNZVlt?=
 =?utf-8?B?ZG11RUhmMFk0WERxbVZhM0FHUlh0R3cvcHh4Q2hETmY2WUUxMmZNMVVjMlRh?=
 =?utf-8?B?NWhiWkVXQ2E2NWZuUEcyL09lVGdtMGVUQUFXVUhwUGJSa0JPZStXUktFRzV6?=
 =?utf-8?B?K09DdUNZUWhzNUdQU2ZFRXloNUdKNTFGcW53UkpoVFc5MThtVkQ0VmdsVFBM?=
 =?utf-8?B?Vk55SVg4MWhKNWh3ZUJDTTF5VHlHNWpRNHVPODdwVGNTZldyQXdESHlTRXc2?=
 =?utf-8?B?dlpaTHJaRTlLdFYzdlh2M0diemRkL2NWMUVPcVJoay9NaTdsNDYvVkdzVTI1?=
 =?utf-8?B?U0pGSThSckhkcmRibTdjYmI4eTFFRG9PR082cCtuNCtCMytKL1kxelJWOXB2?=
 =?utf-8?B?QXZ1NW1jV1hLVExNWU13WnkwWkM1dXZMcGhubTZYU2ZFbEVteXFPWUlWb2ha?=
 =?utf-8?B?am0xOXRTdEY4YS9KRUJiem40MFMwMDFDaXB5bmVXV3kvN1lEODRSVmZQL2lX?=
 =?utf-8?B?UGFNZEhFSXUvcVFnanBmdm53eTFQdm1KV0VVOWFUdTM5NU8zMC95d21NQkhO?=
 =?utf-8?B?NG5JK0t6N3N3MlN3OWg0SWp2MHJ1MXZJRm50cEVQVEYwc0VWS0pYbnIrTEF4?=
 =?utf-8?B?U2FsVzdPVlhmYTBJNUFvUkt0aklEUDU3MmREVlVrakJsckdmWGkvK2Q1WnJU?=
 =?utf-8?B?VDNsRGVXRnVVZzJiNmpDZEM1VWpSTHhYZVFxS093NEttcllEWWlVdlp4WGFh?=
 =?utf-8?B?S3MwU1g3VmZ2R05Da0VONmJiOHFaMVI0OXgxYkVqZUFCNG1vZXZQMmF5Smpl?=
 =?utf-8?B?VEZBa0NnSzg0MnJ0VG9aT2UxTmh4aUNnZDlJSGZDVlZmN0htS3lwS05lSGVS?=
 =?utf-8?B?dmNWSEZDLzdXYlNHbVVxWitXWkswb3VzeXRBQ3dIWitFWW9uYmpWOUl0K3ZR?=
 =?utf-8?B?STNqL1QxWExHRDYva0JKdXRYMER5QXEraGdZVHcyUUNsMGc0em1vanEzdU5j?=
 =?utf-8?B?ZUVtYTNvZzdFbVBMb1VXT0NNckNYaUJHWEZBVm41cnJsRThvK0NzSVRxT3Mz?=
 =?utf-8?B?QkJqN2NqQU1IQWRNRWZwMUVvOXN1YTVGTWZNWnR3SmNVYlZORUhJcjl2d1p0?=
 =?utf-8?B?OUROSFEvK21QY0Z3RERxeEFZM2gweEFNd1BTQXRmMjM0NGc3bkFzYmluZ29W?=
 =?utf-8?B?eTVGM3dyZ28yMy9FUHV2c000WXR1TE8zWG1TZnJMRk1YQXZ5S2NpbnhTTWNZ?=
 =?utf-8?B?a045YU52Z2pnZG5jYWRHNXExRWhEM2l0Y1dlb2QwYW5ZcFdPNXFpVk8wZnhM?=
 =?utf-8?B?TkZ0NU93Y0Y4Ni9hbkdiZm12L0Ezam8yc3drTmR0Z1VJSHlJSTdCditJaWp6?=
 =?utf-8?Q?uGCnipMoMdoHkBbY=3D?=
X-Exchange-RoutingPolicyChecked: bPNbL/GLJOF5Fk6xOvhxcjnAjBEkpIvao50SNS1FOg78T4j9fUx31/Ubo0zq8KHgZ/2IhWL6in0TLb4/nVat7SMF2gxhIXxYYB2lyD1S01RzgAswg4C2ICGvu2sYOvtpZ90o0i8D6ths4Koa/YKjG2WlSYQbgAAjqSojp83sWLMGUritAl49whHIMFwgriNJ4XDxrstyElVi0jlsHCG+ljLLP9btSYqrOjjkfBIiJxo/t2OjhKB5mhQbCetPb4aMd3LaRlGLH46LYZin3Kd3qCGAsDQgHGJvRNoexbm4gqsBxfRay5KOZIQhkFtdMFBx2jtyjJpgR/Gukw0iy5bR+A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 681680ee-f643-4914-414b-08df5f718b20
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:48:58.1788 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u5IOUz+fHylIB6VlmPhvl1Bi+loZqz6/06n/HIw+M3MbtscAG9bpSnb3ich4kSZg0r7l2EnUioB0oRh44FwrcTcY5OTSxC/IY22VV3IhXDs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5080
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on sob [2026-gru-19 16:38:57 +0100]:
> So far the VF rejected all relay requests sent by the PF. Add a VF
> service that processes them, and use it to handle PF2VF_OFFLINE_PAGE.
> 
> On PF2VF_OFFLINE_PAGE with the RESERVE flag, reserve the reported page
> and reply with the retirement status: RETIRED if the page was reserved,
> FAILED otherwise.
> 
> Reporting PENDING is not supported. The page reservation helper returns
> success both when the page is reserved immediately and when its
> reservation is deferred, so the caller has no way to identify the
> deferred case and the existing flow treats both as retired. Follow the
> same approach on the VF.
> 
> On PF2VF_OFFLINE_PAGE with the RESTORE flag, release the page reserved
> in the VRAM manager, or cancel its reservation if it's still pending.
> Reply with RESTORED, also if the page was not reserved, FAILED
> otherwise.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Clarify in the commit message why PENDING is not reported (Piotr)
>     Add explicit IS_SRIOV_VF() check in relay_action_handler (Piotr)
> v3: Handle restoring pages
>     Reject requests sent to the non-primary GT (Piotr)
>     Treat wrong PFN as a malformed requests (Piotr)
> ---
>  drivers/gpu/drm/xe/Makefile                   |  1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 89 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  4 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 ++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 ++++
>  drivers/gpu/drm/xe/xe_guc_relay.c             |  7 +-
>  6 files changed, 171 insertions(+), 2 deletions(-)
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index b669cdb4c976..a0533d1c4583 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>  xe-y += \
>  	xe_gt_sriov_vf.o \
>  	xe_gt_sriov_vf_bad_pages.o \
> +	xe_gt_sriov_vf_service.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> index fadde0fa1eca..f5ea5b4e42d4 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -50,6 +50,24 @@ static int vf_reserve_bad_page(struct xe_tile *tile, u32 pfn)
>  	return err;
>  }
>  
> +/* Return: 0 on success, also if the page was not reserved, or a negative error code. */
> +static int vf_restore_bad_page(struct xe_tile *tile, u32 pfn)
> +{
> +	struct xe_vram_region *vram = tile->mem.vram;
> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
> +	int err;
> +
> +	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
> +	xe_tile_sriov_dbg_verbose(tile, "Restoring bad page %#x\n", pfn);
> +
> +	err = xe_ttm_vram_restore_page(tile_to_xe(tile),
> +				       vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE));
> +	if (unlikely(err))
> +		xe_tile_sriov_notice(tile, "Failed to restore bad page %#x (%pe)\n",
> +				     pfn, ERR_PTR(err));
> +	return err;
> +}
> +
>  /* Return: 0 on success or a negative error code on failure. */
>  static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>  {
> @@ -143,3 +161,74 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>  		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
>  				ERR_PTR(err));
>  }
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_process_request() - Handle PF2VF_OFFLINE_PAGE.
> + * @gt: the &xe_gt that received the request
> + * @msg: the PF2VF_OFFLINE_PAGE request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * Depending on the request flags, either reserve the bad page reported by the
> + * PF and reply with the page retirement status, or release the page and reply
> + * with the page restore status.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	u32 status;
> +	u32 flags;
> +	u32 pfn;
> +	int err;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
> +		return -EACCES;
> +
> +	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EMSGSIZE;
> +	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EPROTO;
> +	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
> +		return -EINVAL;
> +
> +	flags = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, msg[0]);
> +	if (unlikely(flags & ~(PF2VF_OFFLINE_PAGE_FLAG_RESERVE |
> +			       PF2VF_OFFLINE_PAGE_FLAG_RESTORE)))
> +		return -EPFNOSUPPORT;
> +	if (unlikely(flags != PF2VF_OFFLINE_PAGE_FLAG_RESERVE &&
> +		     flags != PF2VF_OFFLINE_PAGE_FLAG_RESTORE))
> +		return -EPROTO;
> +
> +	if (unlikely(!xe_gt_is_main_type(gt)))
> +		return -EPROTO;
> +
> +	if (unlikely(!IS_DGFX(xe)))
> +		return -EOPNOTSUPP;

Nit: please check IS_DGFX(xe) and xe_gt_is_main_type(gt) before flags, so we
always return -EOPNOTSUPP / -EPROTO on unsupported platforms or media GT.

> +
> +	pfn = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, msg[1]);
> +	if (unlikely(!vf_is_valid_pfn(gt_to_tile(gt), pfn)))
> +		return -ERANGE;
> +
> +	if (flags == PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
> +		err = vf_reserve_bad_page(gt_to_tile(gt), pfn);
> +		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
> +	} else {
> +		err = vf_restore_bad_page(gt_to_tile(gt), pfn);
> +		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
> +	}
> +

At VF init, PF can send RESTORE for page X right after replying to the
initial bad-pages query. If the relay worker handles RESTORE before the
init thread reserves X, VF replies RESTORED and then reserves X forever.
Maybe we should we protect both paths with a lock?

Piotr


> +	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_RESPONSE_SUCCESS) |
> +		      FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
> +
> +	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> index c62ab3e880ad..b854970a1e54 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -6,8 +6,12 @@
>  #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  
> +#include <linux/types.h>
> +
>  struct xe_gt;
>  
>  void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size);
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> new file mode 100644
> index 000000000000..3a10bf4e061f
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_assert.h"
> +#include "xe_device.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
> +#include "xe_gt_sriov_vf_service.h"
> +#include "xe_sriov.h"
> +
> +/**
> + * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV request message from the PF.
> + * @gt: the &xe_gt that received the request
> + * @msg: request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * This function processes `Relay Message`_ request from the PF.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					   u32 *response, u32 resp_size)
> +{
> +	u32 action, data __maybe_unused;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) == GUC_HXG_TYPE_REQUEST);
> +
> +	action = FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
> +	data = FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
> +	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n", action, data);
> +
> +	switch (action) {
> +	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
> +		ret = xe_gt_sriov_vf_bad_pages_process_request(gt, msg, msg_len,
> +							       response, resp_size);
> +		break;
> +	default:
> +		ret = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return ret;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> new file mode 100644
> index 000000000000..d2a0864c234e
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
> +#define _XE_GT_SRIOV_VF_SERVICE_H_
> +
> +#include <linux/types.h>
> +
> +struct xe_gt;
> +
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					   u32 *response, u32 resp_size);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index 6a1be6f8dd57..3bc051d0d655 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -21,6 +21,7 @@
>  #include "xe_device_types.h"
>  #include "xe_gt_sriov_printk.h"
>  #include "xe_gt_sriov_pf_service.h"
> +#include "xe_gt_sriov_vf_service.h"
>  #include "xe_guc.h"
>  #include "xe_guc_ct.h"
>  #include "xe_guc_hxg_helpers.h"
> @@ -698,10 +699,12 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
>  	type = FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>  	relay_assert(relay, guc_hxg_type_is_action(type));
>  
> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
> -		if (type == GUC_HXG_TYPE_REQUEST)
> +	if (type == GUC_HXG_TYPE_REQUEST) {
> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>  			ret = xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
>  								     response, size);
> +		else if (IS_SRIOV_VF(relay_to_xe(relay)))
> +			ret = xe_gt_sriov_vf_service_process_request(gt, msg, len, response, size);
>  		else
>  			ret = -EOPNOTSUPP;
>  	} else {
> -- 
> 2.43.0
> 

-- 
