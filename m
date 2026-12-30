Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE13606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HMdM3/+f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1F2810E501;
	Wed, 30 Dec 2026 09:38:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C262B10E501
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 09:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798623513; x=1830159513;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=43Xpj5acDZGb1mUkH5oGVYw+ZrI+ST4MRinNzIDwyyU=;
 b=HMdM3/+fJCu3bGIzgdI65g5pg5szmS3B7Lq1YMfx9VWhX3MUGIQc7FKK
 sZ+aFwut7pzKXGPTY7g3uwrsUAqU2wYtxJaHLqmFwHZZ0gF7eHNszfk0Z
 ug2/FPH9SMsmzJUC/u4tBNGSr4kNNTpmJ5hPlVLK4FMDKg/z3DUQjU9sv
 0IuKCnIHEaV0YicETLTGMoVelc+D1dMFNvuB2jUL+qy3V5a4QWyTka7Y9
 +OE12gRhfmnciw+OmneOBrsWJCasCxSCIfuWZ5cOX4O3K5dsvtgIo3jJ6
 K3lVYa2Cl58/QOJolbpo/JI0ELL/yEmQRZ2w9wz9BJ6XNQe7xQ9jnYVVe w==;
X-CSE-ConnectionGUID: LpIkS6rXTteM7f56KQ+WIw==
X-CSE-MsgGUID: vdU1SuHxQo6xhg+Kr4Walg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7614445"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7614445"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:38:32 -0800
X-CSE-ConnectionGUID: AFAxPAVfSVySAJMN9GgCMQ==
X-CSE-MsgGUID: S00kS99hR167M5XQaNT9aA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20319632"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:38:32 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:38:32 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:38:32 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.20)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:38:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MOwAawlrUmueUZPQueO5qs6vCBTzYtoKFn5guBWjqXggyR3ESVRY3XhjVqMeB1oczJhyW6Y4pkxKFnIutP36g8Ip7rB4FxMocpEzdJRzkgBaQ2Lptu3rt84PMbEXF49Qsims7k8rflT2BVpjAZJ2HUJYbD6lWrFCIzA5P8u9ZTBv0qBHR5PGgKmC6iaFQeMnEGuS1pLpYrlf93/HITIacXTEN8ArEczzgOoHbvyP6VzNKeG+1hXv3ymQy8CVQq7XDM569Rd469H20C1lftBEiyOzJzAsW6JBNgpR1IGzGpGUoGoS9tKcg+LTJTVd6aKhabk8lcDdfkSXrbmJi6FM5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=43Xpj5acDZGb1mUkH5oGVYw+ZrI+ST4MRinNzIDwyyU=;
 b=erk9veL26nNLqmg0f63e+tEZ3ScKnCwfwBrX1IR94rsC4SrJrguj4TFeD2a8SptgzpcmabIN1BnnuMrUO6JFm51GL3olO8Ufbq1Kexf1JcgBq7SvaQdfbd/8TOh+jPPiEem2Vs+zWop3/5UmcJMFntXj9NPnEHnpttMUwOIvfiUud3ok08vPp8boHpypJ0BeWRcSdtMYdIDOFj9GFKKBkmsRm35Hzs3Ds6E7uNPG59MSTLn9wY2c+c89uOCszj5FY6x18WtcCZG4Lri/hZb/gaP50Aol2YnGgqmCYtkzE7B1lEKBA7/NY1n2HCEW9bpPAnI4mBbciKhSnQtXtAkDRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV0PR11MB826123.namprd11.prod.outlook.com (2603:10b6:408:3ef::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 09:38:26 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 09:38:26 +0000
Date: Wed, 30 Dec 2026 10:38:21 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>
Subject: Re: [RFC v3 09/11] drm/xe/guc: Handle debug state capture
 notifications for VFs
Message-ID: <20261230093821.3uw4cfbf2x2p4vqe@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-22-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-22-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: TL2P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::16) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV0PR11MB826123:EE_
X-MS-Office365-Filtering-Correlation-Id: f92e7d2c-3c3e-4c6f-3ada-08df6658a793
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022115727099003|261022113327099003|261026140227099003|261026121527099003|261026135527099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261021130227099003|261026130827099003|261021133027099003|261021135927099003|261102123227099003|261009221227099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|6133799003|4143699003|11063799006|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: 4A1z1HAcKOfx5sS95x3ugkq+Wpi1ysGI0YZwhnNFkN5UfgUjTscJoK3aGXD3Li/JjNrneNiGCaVLN1YQSNebyonY4Eumhb0fwynskEyOP2ryp6rfi7bQBG27kLQBdAP936ZltGLfStALaTln/O4oKIapiqkEpAMsf1JrlWbFGs2vMLQpa86M/hEJGr2O88ZOK36RG0hKj6MkQg5KTUcddXVLILF51Z15d9S+gFlosjyZWPo4/4I3srRm83nFHwxmUFjQIFvZ29paEAv1DNee0lzH7iGX3UutuFFSCK5xnDK/zS4uuhOuIOGhhTozYfg9sd/7lTCM8y79r+JtKqUkuPEBBUL7TuEFhGrEV0Z/6QfGrJyVf/JLg5rLgnfr//sit2iEfDBUIstg4BYQ162bRCqRHpBfJZdbUPE55A9UVsjzT0pUoRB/GBCwmeXVfnkf1123uH+CrmM3aTkPDTqZ+8OkNmu4rMdrBDov2ppj4yH56ftj6ahNGSCrgjsl9GifTC3UX340M4cmi2MJzlB6qAqdHZt/tmGcA3iCIodyldrGiEPiD8GxeSqZEaRJDG2VxXKgtXWogn+E5TC+YYvWW/XQGzSGPq7BYb36lf53u3zrU6vqGnBxCJLDbJkeNxCGuqUllZROFt+OAKSTiAH57eo3QKHNQ3wD4AI9ZzgqXRI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022115727099003)(261022113327099003)(261026140227099003)(261026121527099003)(261026135527099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261021130227099003)(261026130827099003)(261021133027099003)(261021135927099003)(261102123227099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q1ova2RqL0RaSFhHVEpsUjN3R0c4bWJydHZQWnFVbmpOVWxaQkVyS01GRW5P?=
 =?utf-8?B?Nks0Mm9lcG1yZlJjWFoxSmtxWThsRlI0bmRmdUdCVy9HalZ1dXFUUGI3ZVRt?=
 =?utf-8?B?am9RWnVQaVozZFNldUVrV0FqTmJBUUVPOEYxcFVBRGorcFFwNGtwRFVPNUQx?=
 =?utf-8?B?SGhMejZ0QkUzbDZRN2ZWdU4yclpYaWM4M1F2Q09JYWJLeTFITHlPVXorOVJJ?=
 =?utf-8?B?WnQwYW9Ba3k2VUNWTDRmU2hRQ3c1aFpPRG5DeTIzS1BWY01DSXBiYXpNb0N6?=
 =?utf-8?B?bjkyRWhFKzJQSG5XNmo2bUZLYzNNeHJvSGNtUEtKb1dUclprd0F0V3RsRTRU?=
 =?utf-8?B?M0tPbmkweUhMK3VhNUVpQWFzcGsvdmI0UlpaeFM3Q1NPeWtSYlJKUE1hNFVk?=
 =?utf-8?B?T09HMWRLRmN4Tmh1NlIvZGdLVTlGaWpNV05UVnlwRlFZYTl4czZFemZkWS9s?=
 =?utf-8?B?Y3hGRmRBWGd2bFlUTyttM1F6a0VBYUVUUFM3NjFKSlBhS0JVOGdzTzlJRzJu?=
 =?utf-8?B?VUcrdHFRcE5WVXc3WGJQaGQybkZ4SFdJck9rQlJFdVlZWnBLaXBDak4zT3Rs?=
 =?utf-8?B?UXNtK0ppdmtQNGhxZUExYkk2Vm4rTThVeFhBTVhWRTdqYThUZzdZeWZDajhZ?=
 =?utf-8?B?bm5ueDRaTm5TTGxia1NKdVpLellQOE5ZdnNadTRrcU9QRWdNMUxzZytsNXVt?=
 =?utf-8?B?dXloSjZHcjlJZEJ4d3YwWEVGekl2OUlWM3BreXZHUlFCa1ZldmEvTmtkTElX?=
 =?utf-8?B?c1A2TUZpb0VISnpYY20ySmVtR0p3enFwUGlDZ2Vxc1hoTlg4aEROUHlMZzd1?=
 =?utf-8?B?Tnlla3NoSTdCOElHN1J4U0JYYjExazZpZWh3V2NsYk5DdUJSRzhlNUZFdExN?=
 =?utf-8?B?VjJFTlpEQ2s5Qm1qWTJlaTNFVm45N0k4Q0hFZmQ0ay9BVDl2bFJsM0RxcXRl?=
 =?utf-8?B?ZThnV2UySWJPblQ4cE5hcE9uaVBzaEVENDIvYndOajJFcWp2YUxWSTJiS3Nl?=
 =?utf-8?B?YVVPQUJiejRYWGpPV1ZWR1QzdkVCQklJUnM3djZCZDJObncyK0FqSlZjT0Zj?=
 =?utf-8?B?SHNKMXdQaDA5d1RxYWltZnFtcXYxTVpJUFd5QkQzZGQ5MVZQOHNkN1dCZzRm?=
 =?utf-8?B?cUZaTU91VkhmL25Qdng4S3BpWkdmK0sydU1UVjZkMWNTNDRFb3prZERuM3lV?=
 =?utf-8?B?QTNESTBMaFpIOWFUV0pWREZGUEg5eUNaaW9KUzdhVEJwL1YvWE5QbHJZQWNo?=
 =?utf-8?B?N0VEVlR3QmkwVUMzUzA2TS9QOWtTUkx4QlFKd0JrNkR1Q3FJaE41UFhBZTNJ?=
 =?utf-8?B?bDZnb21uUndXRk5jRzlweU51OXZzNkpXcE15TFRuZDREdjJQazlQOXpqZXZi?=
 =?utf-8?B?aWhpTnBGZmdiUjBreS9NUWdsY2M5dWYvcnBVRlpEZUozUTZ6dXQ4L2ZJRmth?=
 =?utf-8?B?anRDbmdlT2lUWksvZVMrbU9QMjRncS9iaUlIakdoY0E1RGRlcDZDMVlYRUps?=
 =?utf-8?B?L0czQUo5QXdvZUxpOHc2Z2FkOG5PMGZ6RUdKdEp2a2lpdC9Gd2NZNGRRcENx?=
 =?utf-8?B?RmFsajA5eHhIWDZqN2J3YzRnemRUSjRCdjR4WHozcERvM2FHRmFFUUF3UWhC?=
 =?utf-8?B?a1VOYUk2bFJXdzZBMjZMVUJZUXRSVkFIamJnV1R4bmFnNnkzL2c5eGxzcTJ0?=
 =?utf-8?B?bkNtWE9yeVF5LzM3eHBjZDRIM0ZnSTFGajBkVU53N012MVVCVjE3cDAzQWxJ?=
 =?utf-8?B?UDlmREszVHRjaDRVd3NORDBSK2tvZUlFZUVHcHJoMnJYTGE0cHoyTGpGdDRD?=
 =?utf-8?B?eVRqS2Y2Snd5N3pPUUtyRkV0SUJrNERUYVBPSmo3R1g3cTlqaXVkUkRyMFY5?=
 =?utf-8?B?Z0dDSjJFbFpDc3F0R3JtbTRYd0ZmUnNtNC8vYklFU3RDVkhoV0hOUnh5L0VB?=
 =?utf-8?B?QzNxZUJoT2lrRTcwa1grejJpdFNFb1dtQmpHVi8xT3l5QXh0Zk5jT25MRFZt?=
 =?utf-8?B?QlRuQ0tPRFBmaXJCemhHN2Z4eGZkRE8zN0twakphczJEOG9nYnAzZEMzVGsx?=
 =?utf-8?B?d2VWODlNWXZQS29PQitOZkwwRm1tb2lPME82SUxBQWxGRVYwcGJmQ1lUenVB?=
 =?utf-8?B?M1pQMnMvbUIyN2NyUi82ckZncjU5TmIwSlNUM2ZHcWtzdTFzQmJnUThDMmhl?=
 =?utf-8?B?a3N3ZDh6OFBVSktiK2Y1SlFQVFJUMXJuZWJKckJaZmJrUDZPUTVQVXhEZFNL?=
 =?utf-8?B?dHJ5VWhidVlYZTlPOHFSZHhLNng3TWRDbW44UldheWFOamVPbUNqMUZNR2FP?=
 =?utf-8?B?NEVOc05obTNtdHFoWjg4eDV0S0lBV2FVVjRkSHNXT3RRUlFnMVJjd3pWM3JF?=
 =?utf-8?Q?+MkOXGCO1ZQQo80M=3D?=
X-Exchange-RoutingPolicyChecked: Y5SGiaI9igLNnnSII7gt0brVapgCo4M+KhiQl/EB9+W6QqAlzR4T6t/+w0gAx2YwQJN2hWJNn3FO5ArO8HF3D6ek1xFlqPuyBVlu416KWSodd/bKdxQ7CcgAYN332s079HR1h+rGFImKFlxuGlWyRfL86K8rfS/ilxCxgoTG2e15bCw9Xolt0Bq4IL9XBKfH8vtErMAGELkIVKy0mrr0TLzKrTYDheYaZ3ySz0HRHYBG49BrKZ7xAzRCUVjUCVC3wIvK3jcazUuNS/TOSrPEBaZephvNosBg781hARAyQilDPTFazYoUWjIDW9BoBuz0EZ3Fnvbmzubi2hf1j9+KFg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f92e7d2c-3c3e-4c6f-3ada-08df6658a793
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:38:26.6003 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CToTwpYesGI1SQj7e3yOnTXxFz7g0RI0aDv4oFJL0A7x0iceCD+zTG9Dcq1XrjPBEoRLKnC1SF4GSsfqu0zLJZiUmsWiXpKTv3JUiYj4J+M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB826123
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

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:55 +0530]:
> GuC firmware sends GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE
> notification when debug state capture data is available to a VF. Route
> this notification through the existing GuC error capture handler and
> process the VF-specific capture snapshot.
> 
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
> V2 -> V3:
> - Fixed review comments (Daniele & Sashiko).
> - Updated commit message.
> 
> V1 -> V2:
> - Used the same guc handler for both PF and VF (Daniele).
> ---
>  drivers/gpu/drm/xe/abi/guc_log_abi.h |  97 ++++++++++++++++++++++-
>  drivers/gpu/drm/xe/xe_guc_capture.c  | 114 ++++++++++++++++++++++++++-
>  drivers/gpu/drm/xe/xe_guc_ct.c       |   1 +
>  3 files changed, 210 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_log_abi.h b/drivers/gpu/drm/xe/abi/guc_log_abi.h
> index fbf212d59a40..f47e52881718 100644
> --- a/drivers/gpu/drm/xe/abi/guc_log_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_log_abi.h
> @@ -9,7 +9,7 @@
>  #include <linux/types.h>
>  
>  /**
> - * DOC: GuC Log buffer Layout
> + * DOC: GuC Log buffer Layout for native / PF
>   *
>   * The in-memory log buffer layout is as follows::
>   *
> @@ -42,6 +42,44 @@
>   *  +===============================+ Total: GUC_LOG_SIZE
>   */
>  
> +/**
> + * DOC: GuC Log buffer and capture dump state Layout for VF
> + *
> + * The in-memory log buffer layout is as follows::
> + *
> + *  +===============================+         0000h
> + *  |       Debug state header      |           ^
> + *  +-------------------------------+ 32B       |
> + *  |                               |           |
> + *  |           Reserved            |           4KB
> + *  |                               |           |
> + *  |                               |           v
> + *  +===============================+ <--- EVENT_DATA_OFFSET
> + *  |                               |           ^
> + *  |                               |           |
> + *  |                               |           |
> + *  |     Event logs(raw data)      | EVENT_DATA_BUFFER_SIZE
> + *  |                               |           |
> + *  |                               |           |
> + *  |                               |           v
> + *  +===============================+ Total: GUC_LOG_SIZE
> + *
> + *  +===============================+         0000h
> + *  |    Crash dump state header    |           ^
> + *  +-------------------------------+ 36B       |
> + *  |                               |           |
> + *  |            Reserved           |           4KB
> + *  |                               |           |
> + *  |                               |           v
> + *  +===============================+ <--- STATE_CAPTURE_OFFSET
> + *  |                               |           ^
> + *  |                               |           |
> + *  | Error state capture(raw data) | STATE_CAPTURE_BUFFER_SIZE
> + *  |                               |           |
> + *  |                               |           v
> + *  +===============================+ Total: STATE_CAPTURE_SIZE
> + */
> +

The second diagram is about the state capture buffer (STATE_CAPTURE_OFFSET,
"Error state capture"), but the header is called "Crash dump state
header". Is that the name from the GuC spec? If not, maybe "State capture
header" would be clearer.

Also, in the first diagram the header is 32B. Shouldn't it be 36B, like
in the second one?

>  /* GuC logging buffer types */
>  enum guc_log_type {
>  	GUC_LOG_TYPE_EVENT_DATA,
> @@ -106,4 +144,61 @@ struct guc_log_buffer_state {
>  	u32 version;
>  } __packed;
>  
> +/**
> + * struct guc_debug_snapshot_buffer_state_vf - guc debug capture snapshot
> + *
> + * Below state structure is used for coordination of retrieval of debug state
> + * capture of debug state from GuC firmware. This is a circular buffer where
> + * start_ptr points to the oldest valid byte and end_ptr points to one past
> + * the newest valid byte. In case if the buffer has wrapped around, wrap_offset
> + * indicates the byte offset one past the last valid byte before the wraparound.
> + * The flags field indicates whether the buffer is full or if an overflow has
> + * occurred. The log_entry_version field indicates the version of the log entry
> + * format.
> + */
> +struct guc_debug_snapshot_buffer_state_vf {
> +	/** @marker: buffer state start marker */
> +	u32 marker[2];
> +	/** @version: The version of the this structure */

typo: of this

> +	struct {
> +		/** @version.minor: Minor version number  */
> +		u32 minor:8;
> +		/** @version.major: Major version number */
> +		u32 major:8;
> +		/** @version.reserved: Reserved for future use */
> +		u32 reserved:16;
> +	} __packed version;
> +	/**
> +	 * @start_ptr: Byte offset of the first (oldest) valid byte of data
> +	 * in the data region.
> +	 */
> +	u32 start_ptr;
> +	/**
> +	 * @end_ptr: Byte offset one past the last (newest) valid byte of data
> +	 * in the data region.
> +	 */
> +	u32 end_ptr;
> +	/** @size: Log buffer size in bytes */
> +	u32 size;
> +	/**
> +	 * @wrap_offset: wraparound offset.
> +	 * Byte offset one past the last valid byte of data before a wraparound.
> +	 * If start_ptr >= end_ptr, the valid data is [start_ptr, wrap_offset)
> +	 * followed by [0, end_ptr).
> +	 */
> +	u32 wrap_offset;
> +	/**
> +	 * @flags: Buffer full or overflow.
> +	 * full: When set, start_ptr == end_ptr means the region is full.
> +	 * When clear, start_ptr == end_ptr means the region is empty.
> +	 * overflow: When set, unread data was overwritten before the snapshot
> +	 * was taken, so data has been lost.
> +	 */
> +	u32 flags;
> +#define        GUC_LOG_BUFFER_STATE_FULL       BIT(0)
> +#define        GUC_LOG_BUFFER_STATE_OVERFLOW   BIT(1)
> +	/** @log_entry_version: The Guc-Log-Entry format version */
> +	u32 log_entry_version;
> +} __packed;
> +
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
> index 66ecd665eeb1..95fad3762090 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -1148,6 +1148,9 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
>  {
>  #define GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX	3
>  
> +	struct iosys_map *src = IS_SRIOV_VF(guc_to_xe(guc)) ?
> +		&guc_to_gt(guc)->sriov.vf.debug.capture.bo->vmap :
> +		&guc->log.bo->vmap;
>  	int fill_size = 0, tries = GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX;
>  	int copy_size, avail;
>  
> @@ -1172,7 +1175,7 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
>  
>  		/* Only copy to u32 aligned data */
>  		copy_size = avail < bytes_needed ? avail - misaligned : bytes_needed;
> -		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, &guc->log.bo->vmap,
> +		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, src,
>  				   buf->data_offset + buf->rd, copy_size);
>  		buf->rd += copy_size;
>  		fill_size += copy_size;
> @@ -1497,6 +1500,102 @@ static int __guc_capture_flushlog_complete(struct xe_guc *guc)
>  	return xe_guc_ct_send_g2h_handler(&guc->ct, action, ARRAY_SIZE(action));
>  }
>  
> +static void guc_capture_process_output_vf(struct xe_guc *guc)
> +{
> +	struct guc_debug_snapshot_buffer_state_vf log_buf_state_local;
> +	struct __guc_capture_bufstate buf;
> +	struct xe_gt *gt = guc_to_gt(guc);
> +	struct xe_bo *bo = gt->sriov.vf.debug.capture.bo;
> +	u32 head_len = 0;
> +	int ret;
> +
> +	xe_gt_assert(gt, xe_gt_sriov_vf_debug_log_supported(gt));
> +
> +	if (!bo)
> +		return;
> +
> +	/*
> +	 * Make a copy of the state structure, inside GuC log buffer
> +	 * (which is uncached mapped), on the stack to avoid reading
> +	 * from it multiple times.
> +	 */
> +	xe_map_memcpy_from(guc_to_xe(guc), &log_buf_state_local, &bo->vmap,
> +			   0, sizeof(log_buf_state_local));
> +
> +	if (log_buf_state_local.flags & GUC_LOG_BUFFER_STATE_OVERFLOW)
> +		xe_gt_sriov_notice(gt, "VF capture buffer overflow, data lost\n");
> +
> +	buf.size = log_buf_state_local.size;
> +	buf.rd = log_buf_state_local.start_ptr;
> +	buf.wr = log_buf_state_local.end_ptr;
> +	buf.data_offset = XE_GUC_LOG_EVENT_DATA_OFFSET;
> +
> +	if (buf.rd == buf.wr &&
> +	    !(log_buf_state_local.flags & GUC_LOG_BUFFER_STATE_FULL)) {
> +		xe_gt_sriov_notice(gt, "State capture was notified with empty state\n");
> +		return;
> +	}
> +
> +	/*
> +	 * VF snapshots wrap between capture groups. The diagrams show the
> +	 * initial offsets. Save end_ptr in head_len, then read two ranges:
> +	 *
> +	 *   (1) Tail: buf.rd = start_ptr, buf.wr = wrap_offset
> +	 *   (2) Head: buf.rd = 0,         buf.wr = head_len (end_ptr)
> +	 *
> +	 *               buf.wr        buf.rd
> +	 * 0             end_ptr       start_ptr     wrap_offset   size
> +	 * +-------------+-------------+-------------+-------------+
> +	 * |  head (2)   |   unused    |  tail (1)   |    stale    |
> +	 * +-------------+-------------+-------------+-------------+
> +	 *
> +	 * With FULL set and equal pointers, there is no gap:
> +	 *
> +	 *               buf.rd == buf.wr
> +	 * 0             start_ptr == end_ptr        wrap_offset   size
> +	 * +-------------+---------------------------+-------------+
> +	 * |  head (2)   |         tail (1)          |    stale    |
> +	 * +-------------+---------------------------+-------------+
> +	 */
> +	if (buf.rd >= buf.wr) {
> +		head_len = buf.wr;
> +		buf.wr = log_buf_state_local.wrap_offset;
> +	}
> +
> +	if (unlikely(!buf.wr || buf.rd > buf.wr || buf.wr > buf.size ||
> +		     buf.size > INT_MAX || (u64)buf.data_offset + buf.size > xe_bo_size(bo))) {
> +		xe_gt_err(gt, "Invalid VF capture buffer: start=%u end=%u wrap=%u size=%u\n",
> +			  buf.rd, log_buf_state_local.end_ptr, log_buf_state_local.wrap_offset,
> +			  buf.size);
> +		return;
> +	}
> +
> +	if (!xe_guc_read_stopped(guc)) {
> +		while (buf.rd < buf.wr || head_len) {
> +			/*
> +			 * Once the tail is exhausted, read [0, end_ptr).
> +			 * Clear head_len to avoid wrapping a second time.
> +			 */
> +			if (buf.rd == buf.wr) {
> +				buf.rd = 0;
> +				buf.wr = head_len;
> +				head_len = 0;
> +			}
> +
> +			ret = guc_capture_extract_reglists(guc, &buf);
> +			if (ret) {
> +				xe_gt_dbg(gt, "Capture extraction failed:%d\n", ret);
> +				break;
> +			}
> +		}
> +	}
> +
> +	/* Make start_ptr same as end_ptr */
> +	xe_map_wr(guc_to_xe(guc), &bo->vmap,
> +		  offsetof(struct guc_debug_snapshot_buffer_state_vf,
> +			   start_ptr), u32, log_buf_state_local.end_ptr);

If the buffer was full, start_ptr == end_ptr already, so this write does
nothing and FULL stays set. Then GuC still thinks it's full, and we may
parse the same data again next time. Who clears FULL/OVERFLOW, GuC or
us? If it's us, we should clear it here. Either way, please document it.

Thanks,
Piotr

> +}
> +
>  static void __guc_capture_process_output(struct xe_guc *guc)
>  {
>  	unsigned int buffer_size, read_offset, write_offset, full_count;
> @@ -1508,6 +1607,11 @@ static void __guc_capture_process_output(struct xe_guc *guc)
>  	u32 log_buf_state_offset;
>  	u32 src_data_offset;
>  
> +	if (IS_SRIOV_VF(guc_to_xe(guc))) {
> +		guc_capture_process_output_vf(guc);
> +		return;
> +	}
> +
>  	log_buf_state_offset = sizeof(struct guc_log_buffer_state) * GUC_LOG_TYPE_STATE_CAPTURE;
>  	src_data_offset = XE_GUC_LOG_STATE_CAPTURE_OFFSET;
>  
> @@ -2039,6 +2143,12 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
>  		u16 guc_id = q->guc->id;
>  		u32 lrca = xe_lrc_ggtt_addr(q->lrc[0]);
>  
> +		/*
> +		 * If capture BO is not populated, do not look for capture nodes.
> +		 */
> +		if (!guc->capture)
> +			goto out_no_capture;
> +
>  		/*
>  		 * Look for a matching GuC reported error capture node from
>  		 * the internal output link-list based on engine, guc id and
> @@ -2053,6 +2163,8 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
>  			}
>  		}
>  	}
> +
> +out_no_capture:
>  	return NULL;
>  }
>  
> diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
> index 7b0f49cc4229..aff6a3ce88be 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ct.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ct.c
> @@ -1858,6 +1858,7 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
>  		/* Selftest only at the moment */
>  		break;
>  	case XE_GUC_ACTION_STATE_CAPTURE_NOTIFICATION:
> +	case GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE:
>  		ret = xe_guc_error_capture_handler(guc, payload, adj_len);
>  		break;
>  	case XE_GUC_ACTION_NOTIFY_FLUSH_LOG_BUFFER_TO_FILE:
> -- 
> 2.53.0
> 

-- 
