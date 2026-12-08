Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F06606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fShUahYX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B9C910E497;
	Tue,  8 Dec 2026 10:07:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E949A10E497
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724451; x=1828260451;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=BSia9nfcHqpJAo3Kyj9n2ncTUrlrxIRQOOMKdrVoopQ=;
 b=fShUahYXTjPyNw4dKVccDfDTmtzSPOwPPVnD42agrKXGILrT41vfoOgi
 6Z1hJg3HcLH7cS760Q/sNIY/a6uikBzcup2yYNS/xSD3oct2JK/49sUXR
 z8GphbUEM296afAGSHagPf/nWqqsVXYE8lFqysQH/BF+2O93W9HNwXRI3
 rzvvJ1heImigFNpbOP5wzBHqNq1fbS4aaFhunvTTZugx7eGkl9qmlYRIK
 8HSIwhpVhY+MPdZXWcwy5dIQ7fTAgtDAb1ANXURycbcJDeHKswUyb4YbB
 FPhmihxcVRbHO0WUUGlJJBRTH3mya6Q6A6WidJQeSBnC3l5yUpxGq3gJF A==;
X-CSE-ConnectionGUID: iUCTYINgRd2QTE/JxEg2Ig==
X-CSE-MsgGUID: mP8jbX4bSdCouqA6uqJL4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5739257"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5739257"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:31 -0800
X-CSE-ConnectionGUID: AF6aoV5zSxCYKQDVjKEWiQ==
X-CSE-MsgGUID: U/StVLF+TwmVeYthlM8xeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6406217"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:30 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:07:30 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.46) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CG0svQhARH4+swF/g0nYKfKpWWQE9t2te64Od0MEy9MqhEjvphbtCwcdEc5gBI1baaZZQaaziH4Dlz+eH0IgsWuy1b44tvbX+qIuVcHf751YewQG31QK17ezwpl5ieLYps9D2ufexo9V/Z1cub69pMPRQyn+sCCN/VZ40boqf/SrsIwTi/Mf2B/zdc+PhYKpHhZkQWnU57n/qppMM7XBC3SX0w+HXTCT//KKBZ8avtmEk18uBRZ271794pJPu5wJltR+F3nfzfemAF6HemrZVBxux/JK4gDftq2wIxORgGmjH89vBU26t8uMf5+PxJ4Lc8c/9+HKdERmOuBG8BemYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BSia9nfcHqpJAo3Kyj9n2ncTUrlrxIRQOOMKdrVoopQ=;
 b=vkbNHZisFPfr4Kw7wtQaJE8C9NdmwM6kRuCDVKQAgSqSTLEJc4SZIE2G8QeSM4vZGz/PdWk492LlSlwSv40OXAi6U5IqHpdf5h4TrcXBeGW3YC8Y8t+R9bWYji4GGAMpH7Ae/rGx9Ok+Gw+D5sHikMrSDvibWeqJ51q6F+pX3Pdh27/93IdqZhx3OG89pRIz9YSATBIWjrWmhtACNFpQB5n/3Gior/33PZj6nDPSU85LwgVb+DB7Ow0lcsje7RGxmSqPEvzuRImTH8AfAGjbpVNv0GzFNhfyDyyG7MncqWsMzxOkKoi99jW5qInFFVK6vlinMuKSNnHzlkMR5zjYxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:07:28 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:27 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v2 00/12] Add support for VGPU profiles
Date: Tue,  8 Dec 2026 11:07:03 +0100
Message-Id: <20261208100715.967706-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU7PR01CA0007.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::7) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ffa8c35-d31b-41c7-1ed9-08df55131020
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|6133799003|261009221227099003|261009223027099003|3023799007|18092099006|18002099003|56012099006|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: dpD0lv+Wmx71mRaCGFmYMWt3shGbVKGO4Her/I81EQmRBGBSWZcDoZZsZXaQ+cb/waKBkDlulvkEvq5MhA9GxM/r9tYTKGX+lWxroOje7ywSkVeMF1waC32JbOqN0uq9HnhMkZTxYHC8y3JWW9b81UTrFRxzQ0lFW5REwRVvf8b9AihgKwr//CGz7mso6UQNObwxYkTyPviqMqZ+a8g6u4xa1oAXfmAWiVdRHHG7Cy1zIFlDJsq/JC/GGXBXio58dHaJi1FcFdUZaS47RAJDVFR+iASdiSCA2IzlkLamdorRDIr5C8dnRlbcFp/kcyHY2rNzcGqNPVoM3DfKD6d8ymtrj3PLyizyoAsN/zLwBtEk889aJac8v5IrUExu520rEjYh6K8t+6H10l37Gd+V8U/CpxRlEkFo+Dy+zyZxqeuuoVkafH/3eqP5B+ajUJ4EUXi6b4iir8A74Esl3NxewFuZI45aarpAg7oHEDdzk0jgI76TIW31iyPN+7a2912uxawjr7hKMJtXV4yBPNJfjw3Uy0IYWGRjUjkC5ZxcQWWFoBHZo+VN9+zI7v5b1+uwYUBQ/HzHB+sIvXovCG3ddt28Pfp59x6nW+xs0it03ayXdE0mvKrqTbeqp5DzrDw0b6FvkyNyjXxCRYxey7qIJJgH9sdBpl6Y0UOcAf/EgYg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009221227099003)(261009223027099003)(3023799007)(18092099006)(18002099003)(56012099006)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U1BORUYvdDRrK1p6KzdMRmkzamE5MXlnSEZ5bzYvNG53ZmozTjBQOThkQTZX?=
 =?utf-8?B?TmZnRWNJU0E3S2xnWG8zVXMvVkhzTzNXVWhkbVhkRlBrTzk2b1g0UkN6aTl4?=
 =?utf-8?B?aGlUOFdVOXp6TTFaTnA2YXBsZjhpd3NhS21HdU5pSDUzRitRMkw5RjVwdG9P?=
 =?utf-8?B?UzFGWFRxRm9tV08vOVRRUWMrWkJsT1N6aUpndjZwaWdwS3c3UlhQcjRKd1hC?=
 =?utf-8?B?bWpvME16eDJ2cE1Xa0RDMWNqeWIvNjlGdGw1QVZJbWNJQVVZNmNpR2dqUWdN?=
 =?utf-8?B?eXc4YTNuWDZ6UEJjdUlzV2V1UFdJNVVCOTk3RDRqdHlyWGluNVgwQ25Hb1Zt?=
 =?utf-8?B?NlBaay8ydElxcU0zY2R2c1lHUllIOVpIYTN1QUFtVE45UVRsZ1lhVUY0MGFY?=
 =?utf-8?B?OGt4YlgweUk2Qk9mNWhBa21HbDZFT2NScE9nSkx2YTY4VXhRL3JPbmR1TlhC?=
 =?utf-8?B?S0laMytySzQrYlREUFVQbzBkcE93S1Nhd0RGdkRHVzhTRCt6L3ZCVU1lNWNV?=
 =?utf-8?B?YUMxZkFYUHRDSTFDakQ3TStEYXgxYVBJdGZJVEJzbWRRVXg0c3dnQ2doSXpL?=
 =?utf-8?B?M2lkWm14RXFLOHZ0NGNVR1FPdnlGNXZQNjRFZmJNeXZHZ0IvLzFVNk91WFNn?=
 =?utf-8?B?UHFyZWpQMDljR2g5Q2ZWS1I5T1d5ZzJjS2szTGtBNm8xSUpuVUh3WG4vMTBQ?=
 =?utf-8?B?bEp2dmw0U2xQZHZkeDhobkNDRHE0NjdnanZOS25DNUhWNHlkbGVNMzZmNi8y?=
 =?utf-8?B?Mk9RQ0xTcjVGdGl2SGNYMkdwRzQxbVVtc2xjcHgwMThaNFdCWnFpdG9yYTJ6?=
 =?utf-8?B?M2pPTFhCQmxKSXJlMm1PTDRmVDBWUlRFUS9BZXplUVM2QnhwY0htdHFrRkt2?=
 =?utf-8?B?YVJ5dkVOMG1kUUowTnprQTVldElkZGhqOEhJWmRJNzdEU2xreTREMnNFSXB4?=
 =?utf-8?B?aFBnR3hhZjFsdXl6anEzUUhnN2lxVjM1Y1hTSXlHTnFEQWFQRGZuSVJyVjFa?=
 =?utf-8?B?U3V0YkZaNzZteUhaYnREL00xUHFPTDNZZkFxR2txOWtQSC8wVTU1VnZxVFNw?=
 =?utf-8?B?YllqZ24zT2kyWU1SWW1lR1RvT1hrbEFUU1QvdHVDUlBVdXlKUUpHLzlSd05X?=
 =?utf-8?B?ZTJPcGIranZsQk9ielVjeTlnSksvNFVUNkRSWm1oZHJ3L1VCSCs4dUd1cDdt?=
 =?utf-8?B?OHNNdW1Bc1ZwemNWNlpITFkrRSt1dk9tQVYyVC9Qdm9CTlpzSk5sVCtMSzhB?=
 =?utf-8?B?OWM4Vm1RMlNpOUg5UktDd0h3eDNvOWZPU21DOXhxdG50N3pFR00yMWgwOGJ1?=
 =?utf-8?B?MFBVWllLUUhLd0NQK1JDa3N0YVhMS0JnT281RTU1UW0xeE40Z25xSTczdUJQ?=
 =?utf-8?B?azFIbGxaNzI1bldySHU3R0VrYzhtd3VTdm5OckUyR0VHMUkxYjJ4RVIyTm5D?=
 =?utf-8?B?NW9NRUtHMFVtL0tOeFJ1cy82cDErK2picEN5ZnoxN081U0NHa01zN3pnWVJy?=
 =?utf-8?B?cmhkNVB2b21zY0x5N1NTOG53bVBMd2FPeEVWSkJvOGxUTzAva2Uwd1ppNVhJ?=
 =?utf-8?B?UDU4bU9JRDFQajBlRlpYK1V5TWg0ZXpnSEo5STVrUEN5NFc1Y2J3b2RVZ1lC?=
 =?utf-8?B?WVVkRHRxaHpyaFMyUDBnVm4yMDZTbHZMQWJKTFFqUEhGWlJCSUcyMnc0b1ps?=
 =?utf-8?B?eENDUXpIVk1LUFo5dHpINmlTdVM3dDAvZDdLZnlvQ0xCR0luVW9VSWR1c2Rv?=
 =?utf-8?B?em9ZRnlGNERUWkhCZU9mR1hIblZGQkZSbW9VUG4yRWNYUDJlUlpNQzZCV2E3?=
 =?utf-8?B?YXg5eldZWWltMUtLZmVIbjhLS0JzMlJ3cmRIc0hWem56cHlvb0RWRFI2OC9q?=
 =?utf-8?B?aXhaMUI4SjFFZ1NmekUyYy8zaTVaTWU1SWtBdmxTUFFMNU1JYS9VdkY1akpF?=
 =?utf-8?B?dGxFbGd1eS81ZmMwSEpDbW1tZ3N2emZGbjFLeWhNUUhkbnFKcnRZcjFUV05s?=
 =?utf-8?B?YjRnOWJQNkJhSXQ0cVd1UGc3Z0NUUWVNcEM1U1hORUxxTVBCMGh4d0FFd0sw?=
 =?utf-8?B?Ylk2UVViTGlwVDNDbHpWdHJrZFFxVVRiK3dUaEZBNUNDWHNSM2NVM005NHQ5?=
 =?utf-8?B?Ynhxb01lWWJhblBmR3ozemlIcWhaZlUvRUZkMHEyK1Z4Y1VyT0J1c20zZzVz?=
 =?utf-8?B?WWZhMCt1ZW9adFRLWHJCNXZSRG1FSTVHdi9JKzVwdHo5SFpYUTdtbjljSy9K?=
 =?utf-8?B?UzdzaUFkZlZ5UlI4d0ZnMnNiU3p2akI5VEtEeGZ4RlplcXViMXVpT0tmTVZ3?=
 =?utf-8?B?VnlyMUJzc3hvRlJydG01TTZzUE43Kys2TUpuNEVlM1hFS1ZDS0ttMjJWaWtM?=
 =?utf-8?Q?fa0/pl9FOi0jMuNE=3D?=
X-Exchange-RoutingPolicyChecked: aXxsXg0Z1N5w03GFDY86qE0ZY5+qXMTon7NX5+qPsW57R01MHbQsVEOses+KypT/xkFkOT6RklEmDB25fVPL/4a9lb6bNRhz3sFbYVN0dLAYX8bAA4Xk1F6Qk0qZ4N7QUhpK5MiUqPhWzsIYhVhokM1EpOnV/Jjd1yGnJizVjEfc1AMdNKYRIRFAjClrnvX/rsiZ+Ao351EkrLQIiXGYB+hFV5UC06NYOnDPmw9YOfhpfyXLLv07mFmSlX2swzHpiuRocBjO062pT+K5izi/j/C1h7IrKCtGoBwL9/jZ1iUUEvHkqAD7+omTn4qh7fPDN6cp5AID7EGgeoTcN4wSvw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ffa8c35-d31b-41c7-1ed9-08df55131020
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:07:27.6878 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l8IdIeA6LR3fdrfDL0srJyJLO1aDn/VBFdiARl+7arNRN0pBNvzZM6iASr6H3WlKDNHGARzHaTY0EKEMKXGqILfndGKrZlG6xHz7B/HNMO0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB452602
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

The VGPU profile is a predefined configuration of the PF and VFs,
which declares how the SR-IOV capable device can be partitioned to
meet the expected performance of the specific workloads. Instead of
tweaking each VF resource and scheduling parameter separately, the
administrator can just select the profile, and the PF driver will
provision the PF and VFs using the profile and enable as many VFs
as the profile defines.

The profiles are not hardcoded in the driver. They are imported from
a binary blob, encoded as KLVs, as almost all parameters are already
defined as GuC VF config KLVs. The blob format is versioned and a
single blob can describe profiles for many devices. For now, the blob
can be imported using the debugfs:

	# cat profiles.bin > /sys/kernel/debug/dri/0000:03:00.0/sriov/profiles_import

The available profiles are listed, and can be selected, using the new
provisioning_mode debugfs file, together with the existing auto and
custom provisioning modes:

	# cat /sys/kernel/debug/dri/0000:03:00.0/sriov/provisioning_mode
	[auto] custom VGPU_1 VGPU_2
	# echo VGPU_2 > /sys/kernel/debug/dri/0000:03:00.0/sriov/provisioning_mode

Selecting the profile disables any enabled VFs, unless any of them is
assigned, provisions the PF and VFs using the profile and enables the
VFs. Once the VFs are disabled, the mode changes back to auto.

The blob format and the profile import are documented in the new
Documentation/gpu/xe/xe_sriov_profiles.rst, and the import is covered
by the KUnit tests.

A follow-up series will allow to provide the profiles using configfs
and to select them using sysfs, so it will also work on production
systems without debugfs.

v1 -> v2:
 - update kernel-doc of xe_sriov_pf_unprovision_vfs() and
   xe_sriov_pf_reprovision_default() to mention the profile mode (Sashiko)
 - set the profile mode only after successful provisioning and always
   fall back to the auto mode on failure (Sashiko)
 - don't allow switching to the auto mode while VFs are being enabled,
   as it would release just provisioned VFs resources (Sashiko)
 - don't mix goto with scoped_guard() in xe_pci_sriov_reconfigure() (Sashiko)
 - comment that the locking is the same as in sriov_numvfs_store() (Sashiko)
 - validate the profile also when it is skipped due to the max_vfs
   limit (Sashiko)
 - don't import anything if any write fails (Sashiko)
 - don't import on release if the file was never flushed, like after
   a failed open() (Sashiko)
 - check that profiles over the max_vfs limit are still validated, and
   that too long description is rejected (Sashiko)

Michal Wajdeczko (11):
  drm/xe/pf: Introduce VGPU Profile
  drm/xe/pf: Show VGPU profiles details in debugfs
  drm/xe/pf: Add new provisioning mode
  drm/xe/pf: Enumerate provisioning modes
  drm/xe/pf: Provision VFs using VGPU profile
  drm/xe/pf: Reconfigure VFs using VGPU profile
  drm/xe/pf: Define VGPU profile KLVs
  drm/xe/guc: Update KLV helpers with driver KLVs
  drm/xe/pf: Prepare to import VGPU Profiles
  drm/xe/pf: Import VGPU profiles using debugfs
  drm/xe/pf: Allow to select VGPU profile using debugfs

Piotr Piórkowski (1):
  drm/xe/kunit: Test VGPU profiles import

 Documentation/gpu/xe/index.rst                |   1 +
 Documentation/gpu/xe/xe_sriov_profiles.rst    |  26 +
 drivers/gpu/drm/xe/Makefile                   |   1 +
 drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h   |  48 +-
 .../drm/xe/tests/xe_guc_klv_helpers_kunit.c   |  19 +
 .../drm/xe/tests/xe_sriov_pf_profiles_kunit.c | 968 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_klv_helpers.c       |  90 +-
 drivers/gpu/drm/xe/xe_pci_sriov.c             | 102 ++
 drivers/gpu/drm/xe/xe_pci_sriov.h             |   8 +
 drivers/gpu/drm/xe/xe_sriov_pf.c              |   5 +
 drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c      | 308 ++++++
 drivers/gpu/drm/xe/xe_sriov_pf_helpers.h      |  14 +
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     | 916 +++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h     |  34 +
 .../gpu/drm/xe/xe_sriov_pf_profiles_types.h   |  76 ++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 299 +++++-
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |   2 +
 .../gpu/drm/xe/xe_sriov_pf_provision_types.h  |   8 +
 drivers/gpu/drm/xe/xe_sriov_pf_types.h        |   4 +
 19 files changed, 2893 insertions(+), 36 deletions(-)
 create mode 100644 Documentation/gpu/xe/xe_sriov_profiles.rst
 create mode 100644 drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h

-- 
2.34.1

