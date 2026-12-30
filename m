Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F22C606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 00:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ka2pLHan
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F90310E15D;
	Wed, 30 Dec 2026 00:51:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3FE610E15D
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 00:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798591875; x=1830127875;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=PhaJ0uumhoUNu9pCMb28Lr6F/MEeRtcq/MFNESNB+g8=;
 b=Ka2pLHanEln31zBu/4gooM1t0BT65akFUqPXy84wf+/KbcpwSSTTTWUv
 Vr77vbIGb+W9Pq44BOyecRZX/HCOepOEjg/BMFK2XyiZBJU6fq18AnOoC
 4N5P+VWnBX5iZtyNX4lbEQATW2gnBOAoundUJXJVpw+LtUDq3tO2LEy8+
 x67BRVCM1zVm4keQTR5md2P8FH8eT50bBJoTTVbJSBN7MYrWzocrHp7zV
 YQVrszPQCXD2TXOef/NPt0o3VhZn/VNE2m9ZqlOJh1VPNOj8mFe5tm0Pb
 YRRFVYmpD9y8i6w6H/579HT6zzGHLJ0Vuzeb6wtFu82e/cl/asIij2HUu A==;
X-CSE-ConnectionGUID: gn27BBBfRWWmN9waq/a3HA==
X-CSE-MsgGUID: SsTaMmJ1Q8aRY5Hu1ILAzA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7530121"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7530121"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 16:51:14 -0800
X-CSE-ConnectionGUID: NvdB4FRJQoeFX45ITUvkGg==
X-CSE-MsgGUID: 0ZGY2VY3RoKUoPRRvp9JuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="20878214"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 16:51:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 16:51:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 16:51:12 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.34) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 16:51:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P9gWy9iWP0DDR0syyFQm6xxdlt4B5fnyn2c/FBvO6Qy07rAakjgVaDT1QM71BiJXWI6Fq47QW+EGy11lRD8jTb8SkYJus5CGkY0K+NmSUIYTCeYysKPXuJJdrAFciSJdTsDvvdLlov5yt/W4l9FITy+KNbmOJJRT0PJwhmpIc8zGbBVF3ax1tfVaMmmPTgoCYviZusCvuQKKjQ2BcqylMHaEYc8rG8IDhCxmQhqzK7FwfIa3tfZjn4EJg5/tdtUQMjzqd+mYlZI3HzFbOag4HoWq5F68aLIKqJXa/u2gqAoD6vTkWqZnoaFDEqude6ZZFArBXVUcGkNzYk8KFWtDuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PhaJ0uumhoUNu9pCMb28Lr6F/MEeRtcq/MFNESNB+g8=;
 b=D0pBcxd7xYlCNHVkX8qfoATUH7dvVPJ3iZ/HWDhMNJqyqsITWyOtC1VT/FdBThtgw+dpLeOYXCPeFscvI04xTrS58779O+f/6/njzgswESozJ86iLfcoMdLgQR6KVas1uagNeSworyiA0TKPfC+Moa8cNoca9bdE741BYPhbChB2Gd8mXsovLkBGC+MG8Ok3yfYMpAEfgr5uknvvpuGsVQNoCEkmM0+c4Xju9EnAe2Ikv/yckvn5JVuY4dRBwJrOjjrihYO0nY80de0eepRqPYHQn6hbFH8QF3YjpfwuCHZdhz2qD7pru059z3lNnaE+lqVypiUlL/E/ZgKzL597qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by PH0PR11MB9773.namprd11.prod.outlook.com (2603:10b6:510:398::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 00:51:04 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 00:51:04 +0000
Message-ID: <c02a5dfb-c5ee-4c1f-935d-b84d641e733b@intel.com>
Date: Tue, 29 Dec 2026 16:51:03 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3 04/11] drm/xe/vf: Query and register VF GuC log buffer
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-17-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261229112745.3342836-17-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0025.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::30) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|PH0PR11MB9773:EE_
X-MS-Office365-Filtering-Correlation-Id: 73013dfe-9a27-431e-1112-08df660efb7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: jvnhpgD5FNU+E6FXwzWT4Oy3fR0IjfnZcAg/dys1N6Cxco3ho38uksUJ2j7wCN9Fowvm4DBpZJdR940u5DicvhUvlMy3ViPDR/LtL8PHx4feX9QGex+7sj1ZYKmDhVBT9BiZYkgBsE795PCuneE6pGcZNiHSdy/Yt+NV7rUs4AX/QrTE6auygMLMDdani5bUuqDjFpcEpP0kUEyVBA+UIduHeaujvnglspFJH+swXiOk9+bqZ/v6UgyqcvdgZ3GYJyqpTl8xcWoYnj6Orv4jDdVwLhzKxoyukwDiaOuiZCy7mI0FkF0lmHKestpD4eaIXrHVbD7E8Hi7sOj6etIsoZ5MIh7SS6zNvGCnLssfDEiSS0aOC/Zs8vOXvo2KifVOIk09B31zCa24dGVseoKXwPVcl+lGTMBKeFnYyP38uHOqE1OgABjzHepKvSzA8up07knI5dkCQJZZwgefAoCImCMxbW9rY0ccqpEtktihFtj+xSCxN4ht5nlijCtTJ29XDFfY/D+2UXJroISrk/5YcHNTrWDZ5xemLXCPg4ys5WdIJQDC8M+gsC1YDENPEIbHYj69nF4Y2O2hIDKUVfQhlJRG1tHF6f7h10gUwVS6ekLuuaejt/9GN+jXvt3nn32eQU+Ky73+EuknEvYICUMQX5T/iO2lkQiU5X4dtfqSHZY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dHM5MmthUjlwbEFDb25VcWpwQ3dQSDJNdkJLZHRtMnFPZkFTWGk5QzVtYkRm?=
 =?utf-8?B?c3NtYTJ5aHR5QW9yU0tQb3R0N1Zhb1l1WTVhOHZwOUVVOEd1NFEydlBncWYy?=
 =?utf-8?B?TGp4UEpWb1g2NlNTSlVOS3A0c21YN24wdFhyTUVBN3FLV0hSME1vRVhPT3hq?=
 =?utf-8?B?cFNEYnBNYzZoNURraktjYVRvOXBWRnpyamtXSzd5UG9QRzJveERNOG5TVFlk?=
 =?utf-8?B?czJZeUJFclhCTGp4dHk5WlBVR0JCd3AyRWh6emtLRWlqdk5qbS9UMUZkOW13?=
 =?utf-8?B?eEJQUW83SmcwQlg0eWlYaUpNU2owMUF2TDBWcThMWXhtWlNaV1dqYkJOaWpm?=
 =?utf-8?B?QTM0RVFSdlE4TjVEM3hCU24yOVZDUGtHUlpCRkM5TG9zakNHVVRvSTJ6ZzFh?=
 =?utf-8?B?bDhUVUhEMGlCSHJoYU1TVjFKN2ZCQUtabnAxWkNoeDNJank4Y0RwS3hiMHZI?=
 =?utf-8?B?WEp0VzlhV1lnVFdVU1krZGFPdklJeEZIdTRaeVhKaTFhU3ZBSnpudzdnVGp1?=
 =?utf-8?B?c3pXMmRwQnNWUVVEN09Td0dkcUNNRXJBd0RiMGJVdVdPNENUeDRxY0FYemJS?=
 =?utf-8?B?SndUcWw5ajdtRW81YWFqeGlxVVJWbmxGUXVJUmMxcXRBdmJqQ250MFlrNWNZ?=
 =?utf-8?B?dTFLRmtDU01FRlZTUDlSYk9PN1pvckV6ZWlJV0NmQzFCemphcTZPTjRqbkhZ?=
 =?utf-8?B?cWU2cmo3VkhTQUlIQUI3RzlBNUI0a3lUU0tKbHZKYStIcFhrL3NQQ3luTkVB?=
 =?utf-8?B?VGwxQW01UlN5cDYraC8zbURCT0lNdENVN1Vib01TSS82cmkrTElLUGFhY0tz?=
 =?utf-8?B?NFJ3Q3BiZi9WSzlPOE1UN0JJS0o2M0doVDMxUHN5ektBRVlXdXVQaWdMZlc0?=
 =?utf-8?B?c3A0bWxLa2tIZFVVYjF2QjRrenFMZ0N3OEpHdTIvWVZ3Ui82c0U1N2dHVDRP?=
 =?utf-8?B?MjdsdXdpZjZUdVlIc2ZPVXc3SGRpZ1pQcktaM0tIVi9oV0VBYldrNEtzMzhW?=
 =?utf-8?B?d2RncU82VDNMY0N3MVZpanplTGJ5U0x1R0dZUml4Z1YzN00wUys0dW5keWdk?=
 =?utf-8?B?SFZVWVFJaWdubWpjKzRYVGVnT0xRT3hpeWdIMEdrRzMyOWlsNTJoVDh2Y2Yv?=
 =?utf-8?B?Z0dvZ0dKSWRVQlRYZ0czZmh5UnZEYmhQSThneEtrazVBRWVTbVJjQ3lKQjVH?=
 =?utf-8?B?dHk0SkVmc0x2U0haSnh2SzNJMk9IU0IrakVLdGZreVpLVExBalBZVUVGazZm?=
 =?utf-8?B?NmVKVlhEVVFkbHdiNk95QWNneXJaZ3VndnY3NmQ5UUg1Nm14ck9HQWtRNkFF?=
 =?utf-8?B?b1B3cHJ4RDhwNkRPVzhHbzJ4RVVZZGovWkZqdWp5TUcxNXk2U04rTW9sOEFr?=
 =?utf-8?B?V3IyUUlHNEVnTFpXdDl6Nnk5emVDU3JJR3VtcjRhN05hK1ZtZ3cyS3FDNit2?=
 =?utf-8?B?MnNkRmd0QU5XNEoxNllVbkpvYy82N2hrQVNaSE1GWG5mSWpVaFNxTStNOWRp?=
 =?utf-8?B?ZXZ5b1JLVmw2Z3NxOGNoOFpMRis2a21vS2dTYWVEcFFmQTJNVnJQdnc1dkJ6?=
 =?utf-8?B?SUovWDkvRDlqUWlERGlKazl2emRzdEVQQ0pYdGxVY1RDeVF5Z2xldFdvVjE4?=
 =?utf-8?B?TzFXUzN6RGN1Q2YvczcyUE1zUW54czM2aGV5M3dVWk5melh3WUVTWVBReUJH?=
 =?utf-8?B?cHFuTGJGSVdWTHFiL0JOYXlCQ3dZdmlwaTlZSzFtMWUrUUFnTmlWOC9RcG1M?=
 =?utf-8?B?RU50MUpSTVl3NVJSNXYrMTRtU3BIREhhd3psWGdGSXhnbDFMQ1pPZE9oTDdX?=
 =?utf-8?B?UnBXUXgwUkdVTm81SHFJVHdaQlk3R3dJVTVLN3JOYkFvVHpYbS8zd2ZkNnE2?=
 =?utf-8?B?cUtzQm9hNkFmaTdpSHdORThlZmFDQzczeE9HYjBQTjhkM0ZzbXNnb1dHdmM0?=
 =?utf-8?B?TUIrMk40bDVLbys4WktDNld1MXp0Y2lnT2JHK2VrYTdRNkl6Z29XbFpWam1k?=
 =?utf-8?B?UkpVQ3l1REpkQXpHYU9zQUl4K0pvY1JsNGw4dWI3cHNPV0drQTRDeFNDUWh2?=
 =?utf-8?B?b2U5ZE01UVo3aDRZN3VYQWhBMy85NVhDNUQ3czFJWHRNdVNWcDZHUGxPNnc1?=
 =?utf-8?B?ckFkOTBIT1AybnhBZFVrV244Q09HMCtqcnA3V0pKd0w3NFV6NEFBeGJrU0l2?=
 =?utf-8?B?bFhpMnp0bDczZHZQWTlzb3hVU2J5alZGRDRNc0ZCa1kyc3FWMExpdDJ4cWVF?=
 =?utf-8?B?YjVRUWxzSy9VZ29ZaUxhZzYrQjd0MStVR1pFdDhCajlBbGhVVE5EdjhUV0FQ?=
 =?utf-8?B?UUMwakxPVEdhQlZ0d3FYWmxYS1RuSE5QdUEvZ0w3cW53bXIrUUdmZWZUVUhz?=
 =?utf-8?Q?/60we7gbEtrd+D+A=3D?=
X-Exchange-RoutingPolicyChecked: AIV1XpCY8/QPAtJyj+KuVGDZ3++LNX6XSIc5jooiFQIyVPEJU7XmN2nxZYTmnZl6QABRA+uREg+Ze42qdh7bxETwT2ZGs6BI3RUob5po4b+rTM04yGOq0hrs40Mmh4jFkLIzMagAoq0nDEpZGBiEGOeXBXbqCHXr51MC3cGXIPiXVyy+0H0Id2ORKVwgQ6TXTX8XBXUWQdPbZmqWVGBxjer3ARAZjYiO0GFu9UTD3/yMxf14EmXqS/OJHCtUk7VrZTH0LSUBvZN8cRtWeoWFxVa69Zlg9VFLs/lNSi4W6dsj7E9jHjey0sfunaE4B/KiDA3vfVHKkh/k7/TYlCvG7w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 73013dfe-9a27-431e-1112-08df660efb7c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 00:51:04.5961 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 204RnbGrQgGHZFzkF1KWWZRd4Z3WUeGU+zksmwuq/QR/Uh9IMgQWqknxCvUoWu+Rchx4S6pjWiP7DUPdX0A+gmtI3lCsIiabI8gWeosFZzc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB9773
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/2026 3:27 AM, Satyanarayana K V P wrote:
> Query size of VF Guc log buffer to be allocated from GuC during VF
> initialization and allocate buffer for the same. A zero size
> indicates that the PF did not enable the feature and so skip
> allocation. Register the BO with GuC if allocated.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
> V2 -> V3:
> - Made the debug print as xe_gt_dbg (Daniele).
> - Squash "Enable VF debug logging only on supported GUC versions" into
> this commit (Daniele).
> - Updated xe_guc_log_vf_enabled() function (Sashiko).
> - Registered guc log buffer after VF migration (Sashiko).
>
> V1 -> V2:
> - Merge Query and register of VF GuC log into one commit, separating
> debug capture log registration.
> ---
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 79 +++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  4 ++
>   drivers/gpu/drm/xe/xe_guc.c         | 25 +++++++--
>   drivers/gpu/drm/xe/xe_guc_log.c     | 67 +++++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_guc_log.h     |  4 ++
>   drivers/gpu/drm/xe/xe_uc.c          |  5 ++
>   6 files changed, 179 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> index f28af714e784..8a202845441e 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -19,6 +19,7 @@
>   #include "regs/xe_gt_regs.h"
>   
>   #include "xe_assert.h"
> +#include "xe_bo.h"
>   #include "xe_device.h"
>   #include "xe_ggtt.h"
>   #include "xe_gt.h"
> @@ -27,6 +28,7 @@
>   #include "xe_gt_sriov_vf_types.h"
>   #include "xe_guc.h"
>   #include "xe_guc_ct.h"
> +#include "xe_guc_log.h"
>   #include "xe_guc_hxg_helpers.h"
>   #include "xe_guc_relay.h"
>   #include "xe_guc_submit.h"
> @@ -1412,6 +1414,29 @@ static int vf_post_migration_fixups(struct xe_gt *gt)
>   	return 0;
>   }
>   
> +static int vf_post_migration_debug_logs(struct xe_gt *gt)
> +{
> +	struct xe_guc_log *log = &gt->uc.guc.log;
> +	int err;
> +
> +	if (!log->bo)
> +		return 0;
> +
> +	/*
> +	 * We do not need to worry about xe_guc_log_size(log) == 0 or
> +	 * xe_guc_log_size(log) != xe_bo_size(log->bo), as this is a mismatch
> +	 * of GuC configuration and GuC fails with INCOMPATIBLE_VF_IMAGE_CONFIG
> +	 * error during migration.
> +	 * So, we can just proceed with BO registration at this step.
> +	 */
> +
> +	err = xe_guc_log_vf_register(log);
> +	if (err)
> +		xe_gt_err(gt, "Failed to register VF GuC log buffer\n");
> +
> +	return err;
> +}
> +
>   static void vf_post_migration_rearm(struct xe_gt *gt)
>   {
>   	VF_MIGRATION_INJECT_WAIT(gt, RESTART_JOBS);
> @@ -1527,6 +1552,7 @@ static void vf_post_migration_recovery(struct xe_gt *gt)
>   	}
>   
>   	vf_post_migration_kickstart(gt);
> +	vf_post_migration_debug_logs(gt);
>   
>   	xe_gt_sriov_notice(gt, "migration recovery ended\n");
>   	return;
> @@ -1694,3 +1720,56 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt)
>   
>   	return atomic_read(&gt->sriov.vf.migration.fixups_complete_count);
>   }
> +
> +/**
> + * xe_gt_sriov_vf_debug_log_supported - Check if debug logging is supported for VF
> + * @gt: the &xe_gt instance to check
> + *
> + * VF debug log support is available starting from GuC compatible version 1.48.0.
> + *
> + * Return: true if debug logging is supported, false otherwise.
> + */
> +bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt)
> +{
> +	struct xe_uc_fw_version guc_version;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
> +	return MAKE_GUC_VER_STRUCT(guc_version) >= MAKE_GUC_VER(1, 48, 0);
> +}
> +
> +/**
> + * xe_gt_sriov_vf_guc_log_buff_size() - Get the size of the GuC log buffer.
> + * @gt: the &xe_gt
> + * @size: the &size of the GuC log buffer

@size is actually a return variable, so maybe reword this to "pointer to 
a variable to store the size of the GuC log buffer" or something like 
that. Sorry for missing this in the previous rev.

> + *
> + * With size is zero means either it is not supported or not enabled by PF.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size)
> +{
> +	int key = GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY;
> +
> +	if (!xe_gt_sriov_vf_debug_log_supported(gt)) {
> +		*size = 0;
> +		return 0;
> +	}
> +
> +	return guc_action_query_single_klv32(&gt->uc.guc, key, size);
> +}
> +
> +/**
> + * xe_gt_sriov_vf_register_guc_log_buff() - Register GuC log buffer for VF
> + * @gt: the &xe_gt
> + * @addr: the address of the GuC log buffer
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr)
> +{
> +	return xe_guc_self_cfg64(&gt->uc.guc,
> +				 GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY,
> +				 addr);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> index 89226420884a..f055f6d3d953 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> @@ -44,4 +44,8 @@ int xe_gt_sriov_vf_print_version(struct xe_gt *gt, struct drm_printer *p);
>   int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
>   int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
>   
> +bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
> +int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
> +
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 0c90b5b8a985..83a3c761eaff 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -797,6 +797,26 @@ int xe_guc_init_noalloc(struct xe_guc *guc)
>   	return ret;
>   }
>   
> +static int xe_guc_init_vf(struct xe_guc *guc)
> +{
> +	struct xe_device *xe = guc_to_xe(guc);
> +	int ret;
> +
> +	xe_gt_assert(guc_to_gt(guc), IS_SRIOV_VF(xe));
> +
> +	ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
> +	if (ret)
> +		goto out;
> +
> +	ret = xe_guc_ct_init(&guc->ct);
> +	if (ret)
> +		goto out;
> +
> +	ret = xe_guc_log_init(&guc->log);

You haven't replied to my comment in the previous rev about having the 
call to xe_guc_log_init be in the common section of xe_guc_init() 
(because guc_action_query_single_klv32 goes through mmio and therefore 
shouldn't require the CT to be enabled), right before the IS_SRIOV_VF 
check. Any issue with going that way?

Daniele

> +out:
> +	return ret;
> +}
> +
>   int xe_guc_init(struct xe_guc *guc)
>   {
>   	struct xe_device *xe = guc_to_xe(guc);
> @@ -828,13 +848,10 @@ int xe_guc_init(struct xe_guc *guc)
>   	}
>   
>   	if (IS_SRIOV_VF(xe)) {
> -		ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
> +		ret = xe_guc_init_vf(guc);
>   		if (ret)
>   			goto out;
>   
> -		ret = xe_guc_ct_init(&guc->ct);
> -		if (ret)
> -			goto out;
>   		return 0;
>   	}
>   
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 2e384befcc62..8bff2db9380e 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -21,6 +21,7 @@
>   #include "xe_devcoredump.h"
>   #include "xe_force_wake.h"
>   #include "xe_gt_printk.h"
> +#include "xe_gt_sriov_printk.h"
>   #include "xe_gt_types.h"
>   #include "xe_guc.h"
>   #include "xe_map.h"
> @@ -828,14 +829,59 @@ void xe_guc_log_print_lfd(struct xe_guc_log *log, struct drm_printer *p)
>   	xe_guc_log_snapshot_free(snapshot);
>   }
>   
> +/**
> + * xe_guc_log_vf_enabled() - Check if VF GuC log is enabled
> + * @log: &log
> + *
> + * Returns: true if VF GuC log is enabled, false otherwise.
> + */
> +bool xe_guc_log_vf_enabled(struct xe_guc_log *log)
> +{
> +	struct xe_gt *gt = log_to_gt(log);
> +
> +	return IS_SRIOV_VF(gt_to_xe(gt)) && log->bo;

Do we expect this function to be called for non-VF? because otherwise we 
could make the IS_SRIOV_VF check into an assert.

> +}
> +
> +size_t xe_guc_log_size(struct xe_guc_log *log)
> +{
> +	struct xe_gt *gt = log_to_gt(log);
> +	u32 size = GUC_LOG_SIZE;
> +	char size_str[10];
> +	int err;
> +
> +	if (!IS_SRIOV_VF(gt_to_xe(gt)))
> +		return size;
> +
> +	err = xe_gt_sriov_vf_guc_log_buff_size(gt, &size);
> +	if (err) {
> +		xe_gt_err(gt, "Failed to query Guc log size!\n");
> +		size = 0;
> +		goto out;
> +	}
> +
> +	if (!size) {
> +		xe_gt_dbg(gt, "VF GuC log not enabled by PF\n");
> +		goto out;
> +	}
> +
> +	string_get_size(size, 1, STRING_UNITS_2, size_str, sizeof(size_str));
> +	xe_gt_sriov_info(gt, "VF Guc log size is %s\n", size_str);
> +out:
> +	return PAGE_ALIGN(size);
> +}
> +
>   int xe_guc_log_init(struct xe_guc_log *log)
>   {
>   	struct xe_device *xe = log_to_xe(log);
>   	struct xe_gt *gt = log_to_gt(log);
>   	struct xe_tile *tile = gt_to_tile(gt);
> +	size_t size = xe_guc_log_size(log);
>   	struct xe_bo *bo;
>   
> -	bo = xe_managed_bo_create_pin_map(xe, tile, GUC_LOG_SIZE,
> +	if (!size)
> +		return 0;
> +
> +	bo = xe_managed_bo_create_pin_map(xe, tile, size,
>   					  XE_BO_FLAG_SYSTEM |
>   					  XE_BO_FLAG_GGTT |
>   					  XE_BO_FLAG_GGTT_INVALIDATE |
> @@ -888,6 +934,25 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log, enum guc_log_type typ
>   	return overflow;
>   }
>   
> +/**
> + * xe_guc_log_vf_register() - Register GuC log buffer of the VF.
> + * @log: The log object.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_guc_log_vf_register(struct xe_guc_log *log)
> +{
> +	struct xe_gt *gt = log_to_gt(log);
> +	struct xe_bo *bo = log->bo;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	if (!xe_guc_log_vf_enabled(log))
> +		return 0;
> +
> +	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
> +}
> +
>   #if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
>   #include "tests/xe_guc_log_kunit.c"
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
> index bb6415271e5f..8d3d924b3429 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log.h
> @@ -81,4 +81,8 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
>   				   enum guc_log_type type,
>   				   unsigned int full_cnt);
>   
> +bool xe_guc_log_vf_enabled(struct xe_guc_log *log);
> +int xe_guc_log_vf_register(struct xe_guc_log *log);
> +size_t xe_guc_log_size(struct xe_guc_log *log);
> +
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
> index ff13f6e6ccb6..9c2c5e5b5252 100644
> --- a/drivers/gpu/drm/xe/xe_uc.c
> +++ b/drivers/gpu/drm/xe/xe_uc.c
> @@ -15,6 +15,7 @@
>   #include "xe_gt_sriov_vf.h"
>   #include "xe_guc.h"
>   #include "xe_guc_ct.h"
> +#include "xe_guc_log.h"
>   #include "xe_guc_pc.h"
>   #include "xe_guc_rc.h"
>   #include "xe_guc_engine_activity.h"
> @@ -298,6 +299,10 @@ static int vf_uc_load_hw(struct xe_uc *uc)
>   	if (err)
>   		return err;
>   
> +	err = xe_guc_log_vf_register(&uc->guc.log);
> +	if (err)
> +		return err;
> +
>   	return 0;
>   }
>   

