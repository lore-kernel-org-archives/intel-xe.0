Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F95606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 15:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a0AXGdeO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BFED10F6AB;
	Tue, 29 Dec 2026 15:49:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 192A410F769
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559359; x=1830095359;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=WOIuqpCTT7BKPWqwu3SmSE5NVqw7eeQ//iKMNtmsv0c=;
 b=a0AXGdeO8lL1J9R2nt1TuDBj/Y+orsikgjJ89HSHnOMZnCvwGywxjyOd
 GnTZSQ8vM189bCv3nAaQet1Hunc0UfbbMLH6hXk1FdNlezFZglqTTBP3p
 AbkrT+LKId5V0Y2JDmxvtJbUYDuMKm4AmP4SVQApwG3EV6UUDb3iXn78j
 qpgqjQ+xChRn3ycLsM9ZBB13JRcWHZQgbfinNpPe4SrDUlK+my2JM5ADi
 hV7j1V9HsCxTheqmIzf53ZihuKGH20hdB/ZmWWewqcmDwxGBzoYg5Bp51
 Ndc4Qi3X+8W7SgTYIu7HtRt5hj+7yQiADnQInylbpIja6r1g26vZLsv2K Q==;
X-CSE-ConnectionGUID: dHaBYj2WRs+4q9l2tDEdrQ==
X-CSE-MsgGUID: PSvVXVtkS6mYEJlcKc7TWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7493229"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7493229"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:49:19 -0800
X-CSE-ConnectionGUID: oIUFDVCDSB69/cr22NRong==
X-CSE-MsgGUID: uhXIH6S2RkS/zFmVWUYbhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="17294885"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:49:19 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 07:49:17 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 07:49:17 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.25) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 07:49:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=krZJUAdeIh4asT5CArpYAsHiunb8Y/BnnLeSopMObu7B37IF7u8yd6D8MlrOxnmWGWMfJWeNHoBOD/tbywY4crfGDZvGLILZ8nV4biHJtUOZQIaz3FIUJmFkgpta/hqQFTVhcEheHbIRyr/9mPptVRJnlzrWPDIm0DwpRovtkHSSq/AvRx0C0HBmH2l3U0o0cVZsDRGaG/P9SOHvNp/tl7q7U46Z4hSPhS6jqeBf/FTmkqaPdRp85Sswh+Sv2svd5QycaURy2MFjCJJ44R3SwbTcHue3VnNAtWka5XHZ93UdhMfWkieAH4+rZr2ysX9yYOwA5HohaiIbdww+HdfmTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WOIuqpCTT7BKPWqwu3SmSE5NVqw7eeQ//iKMNtmsv0c=;
 b=SE1ulR9F2DxO9IgF7d+5l4vMLJCjv6E0w0ycQvCdA5yCF6CHrTkQQXvSd6piPvSX+rKLBTPxt9yDSFq3C0oy3qn8Zw/0KSDh4/oq8nvTLvBswvly7YTUD8LE2Sjq7tcTCOEsheR82rtfgH+z3yFsABZVWhtA6oNCG9sSoMwOytYdirxw1OVxGdgz53wxxQuikJq/Nty5tV2I4g4x0et3/IDnt05tVrHC8q/uJNFb4I8KbloTreYOt/1YToDnDkDiK3xg+u8Mdm41GwZbnE7CITuIp5ttxL16oLQvM4XFynJN6PmgygGSxqjoI5om1JT42kH0Gx+Q+YXAzz0QcYyr5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DM4PR11MB6310.namprd11.prod.outlook.com (2603:10b6:8:a7::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 15:49:13 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 15:49:13 +0000
Date: Tue, 29 Dec 2026 16:49:08 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>
Subject: Re: [RFC v3 04/11] drm/xe/vf: Query and register VF GuC log buffer
Message-ID: <20261229154908.fldd2qgikh5nzjri@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-17-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-17-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: TL2P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::19) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DM4PR11MB6310:EE_
X-MS-Office365-Filtering-Correlation-Id: 99a52033-1c8b-4565-adce-08df65c34923
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261022115727099003|261026121527099003|261026140227099003|261021123027099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: ZYzEEiXjEUAdjAgwscaCxvFKBX62s6qKPDveeX1K/qgBjFdzG4NoEqqrP2b6PRh/FB7rv3iz074IO+1Cvp8LNfMaC9Huh9vvjCEkG673NP5lIOAD9ta91h++leY5LDzl3RA5vuj3ZAyuCNPaEwZnlG+GOJsN1Zy5KSQEtmRfrAcat0zXrgCFKMBPysQ65h/V4ZZKbnZo5zS4eqUjYl8jjeZvyrFKWBbtBw1RIceoab3m7T/d7SxYAJA4b4OLs7E3ZLhGtk+cj0kWshBx5DEyEfjfWdmp7cEXOXi1tctj4q6u4hClU53tkXGJfPtMR45cxTqWVmou677jVWozamn7YGLhOSzJdmUgwfteKu/Lq1hdh5mmNbasBBPrQxnoza4Pa6yGClmqQ5YsOo7bi5Itj+fXSxtR1HvYQZNjD/uxkIr4nOLWSDXGTWFBQdDj2mvn4jtEY62cMgiXCGbwfg+8BGl5WteIYxRKLf7qz9MBKdUxGhBDdcBauqnuCRo7KmR/jULqKNSIOXiVQenjN85D/7RUun5g34Cg/+z5OhVDeAseK6l7E1YC3nAuRZhNESiJvw2dHVDoDOIdJY6+3prKzdGWBej1IQuXbxbEHxduUSD0v1CRdV9VRz9BOxWtxqas8LAWO/bfYkxWGYqsSYfdIxFLSyeFNQz9NqvWdGtX7T0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VG1GMmxjcW9MNFNJV3lSaG82b2VxQjFGK0puR2hGSldXQ1hHUWNCdWZhcDdQ?=
 =?utf-8?B?a09lSU9GaklLWEYrYkd2UWY2cm1uYWNsOUIremgzaFpCa0xrQUVERFVoQ2c5?=
 =?utf-8?B?ZXp5MHYrOERLYmJlZE5FWXVMWFBVV3lxL0hxelZldmEzK0JHUHVNRFBlVkI2?=
 =?utf-8?B?emIxTll1Vk1GUSs1bEZQQXR3RlRseGdMeXNzNHk4RzRNYW5vRDFSSjZwNEZG?=
 =?utf-8?B?ZHByYUZWNW1iNlBsWVFsVlduV0FuYWpDUXB5V01VNytwaFpoYTk4bE9reGRr?=
 =?utf-8?B?UTgvRVNGVHdGWGpNL3ZMWWxYbTMwNFZBTzdneUwySHJIZkFLb25GMVl3NXFW?=
 =?utf-8?B?M0pNSFE0cGZ1OG0yeUxJbHdUMjI3dFNBVGU1amlkRVZCOG5rbVV3WFFXRDBj?=
 =?utf-8?B?NG5kRXFVRXQ3N2VyOFF3SStLVWMxWW9XdlZtb3VjZlBWdVF4L3dtb0Fna0xP?=
 =?utf-8?B?YnZqVk5pUE1PbE04cFhLQ1JuV2ovOG9hUUxoYVp1RW41aE0xQU15cjBkckpX?=
 =?utf-8?B?OW93TEYxVWtGdUJ2WWNRZ25TanQvQWtwR0FyVGNQVnFMbkgwdm9qc1Q3UStI?=
 =?utf-8?B?OS91V0hmdUM5S0VKblZkSlNNcWlQRWtlbzVxSEdSVDJkWHFwWmJHYVRVRURZ?=
 =?utf-8?B?a2dNdTVjcWJ6ckwwTlp0RXhRYnB3Wks4dnpjZEN4aW00d0dSMFlYNTNMTnRp?=
 =?utf-8?B?MEFjS0pZQzlqcnZqVkU5akNjamoyd2c2aW5sOXZmWGw4ZjNGTUJodTAwUlJo?=
 =?utf-8?B?ejd3NEdoSmNSLytDVWpHS3hISlZ4aFUzS09xZGZzNlRMMFdTSzBZZkRRZ2R1?=
 =?utf-8?B?SW1JNFJTclUwcHZVQXVPN2tCbzFQdGdqYkh6QldCWGdBZmpBaDZyYW50MTlY?=
 =?utf-8?B?K2U0ZlljNmtpTDZrV0QrUnBIY2VBcnJRMmFiT3h6UVN4MHVuQjluT3hKSmQ2?=
 =?utf-8?B?dHlIK3crc201cVV6dFQ2dWhyaVVCWTlLSXZTeHFNcXRwbzVVQXRaMnVwYjNz?=
 =?utf-8?B?M203WmprZndsdmdvdWJpRVNkdXlta2ZGd21IaWNnUU5PMHM4QWxtQ2FZU2Q2?=
 =?utf-8?B?Qm1yVlp2dmJhS1BWYnhYT0VwYUZ2a1NtRkNDNG9aSmVwaHhiWDJVbTJJMmxJ?=
 =?utf-8?B?WUVDcTFPeFM5RjdiUVZJdzBrVGVxM3dWS1VuRW9wcEFmWFpEZ3lIaTI2L1JY?=
 =?utf-8?B?T3NwOWlWMEcyODVBMXg3dkl1THh5Rm13aUw4VDRUa0tjd3l4MWtmTTdFb1hs?=
 =?utf-8?B?cTREczVUbTNRUCtJUmZzQVhvK1hjR0pKMGNVWGdLRnQzTTFaV2FCdmJUdWRS?=
 =?utf-8?B?cHE5MnI1S04zeUU0b0h6aFc4d1VoTmhCT1VBeEpWbGM4WHNOekFBd0lpbWpF?=
 =?utf-8?B?SzNGenRhemZQdnBhQkxkWm1PeXBBWENwTmorTGpQUS9tUUxiajBjOHBDb1lD?=
 =?utf-8?B?dE8rZ3pkR1Z1bUJ1dlFjUHA4QWNWN2FZVGdvb0NVMXdJdkIzL0c2YVdqanEw?=
 =?utf-8?B?UUg1OWZzcGRxSmZwR2I5cEtEMFZJOE1YZVpvekhFTlJydTZiUVVYTC82RnJu?=
 =?utf-8?B?YWE5SWtIL2RHOTFKNnNBWWUrRFBWMldYQXUrbjlJVVI1N2g5ZnBuV3BFUWZ3?=
 =?utf-8?B?b294OFgySUhjMjRiY0U4NnM2SHZINzZ6VHlMSzlkREdxakZITVFwa05PYUJM?=
 =?utf-8?B?OFZhL1ZLV3pkV2M3UGNvVnlmV1I5b3lSbERXL2Nzblp0REw5MDRDOTY1V0Z2?=
 =?utf-8?B?dy9jMHk2eC92Qmkyc1ArQjdlS0ZuWEtUeGJDSk5hUzJRWHFmMm11bENWNzZy?=
 =?utf-8?B?WG1yQm5BR1pQVWUzdHNmOGpjSHdnUWJOQ3ZwVzZXZVl5Q0p6RG11Nit4RTRo?=
 =?utf-8?B?RFBrUHJzUm1sOW8wM2hMNmJFZm1RamdJZTJqWG1rYmpET2w5ZlZ4TzZVaHE4?=
 =?utf-8?B?WjlrQjB0eG9ONXJSa2NpZlVHS1UrelVrdmQxcnBqNFBQL0VUWmR1b29VWDA3?=
 =?utf-8?B?bHhtNFJ0S0lDejNnOC9tcnlXZnRDTFMzNW1pa0N4WTVxUm9qcWYrWmhlMytr?=
 =?utf-8?B?eStuVlNhanI2Zk1yQW1uNEphRXNBakFUL2s2dW5Ua1FSM0FsNWw3OVVGOEtD?=
 =?utf-8?B?ck05WmhCVWlNRVJVczA1aVV4cUtmSlMydmcvdkRHbGlWYXUzYi9ITHFuMjRH?=
 =?utf-8?B?ZnB3OXFOMVlPd01qRUU4UE5PUVNYV3BJMnY5Y1RiMGorUnFRY1QzamVTYU9R?=
 =?utf-8?B?RnlPTmlUbVZOY2pVVExCUldqM1A3aGh4cEtyVVpJbkNGVFF4NzFmYmNPR2hk?=
 =?utf-8?B?M0ZxQlpEMDVobWlMUU1ZUGpsUkg0WU5VYjBwc3c4MUZKOWpnRE50K3lhbysy?=
 =?utf-8?Q?5QjJ+4LrkxhRSoJU=3D?=
X-Exchange-RoutingPolicyChecked: eQHJFRbroyP1/lo0xxgKLv7zJ2eqMCAQV2dYTNSZY50l/efe9I6JcvURB1V/qBYhVoNGWlGaPpltf030gLeh4XW7zVSbxYm0slBMUS5cVfYFw7MpxRceplbLSdYS0ldns4SNSlNDniBe/7NpvGl3hKfwEdIEVCQ5zdZ5XpEhAjq9kKuf+o/IVy3y+af9u1oYbxmy1YahCzXpo3eUQ2zH7eDMXcEeFd1zVog5Qz4XXSw+c+myEY3kAI26mNLSd8iLcJcKTMfVb3CFfjDiHxdd8Y/ECiXOrpZbHWDnadBE7TGVJ91y8q+7F2HeIaZUu1cjOtq2/3REi9Q7aPlleRkMQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 99a52033-1c8b-4565-adce-08df65c34923
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 15:49:13.3195 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n0DG5lNi2pIjh+WO1KbMQI1Tym0bF3XD0+qqpdj/XcolcWFDkFBkj0fV3s0Fpz1yTSIa55BdVBAELuCowh2leXvBH/05sC/WWegL8EKIX80=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6310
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:50 +0530]:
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
>  drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 79 +++++++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  4 ++
>  drivers/gpu/drm/xe/xe_guc.c         | 25 +++++++--
>  drivers/gpu/drm/xe/xe_guc_log.c     | 67 +++++++++++++++++++++++-
>  drivers/gpu/drm/xe/xe_guc_log.h     |  4 ++
>  drivers/gpu/drm/xe/xe_uc.c          |  5 ++
>  6 files changed, 179 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> index f28af714e784..8a202845441e 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -19,6 +19,7 @@
>  #include "regs/xe_gt_regs.h"
>  
>  #include "xe_assert.h"
> +#include "xe_bo.h"
>  #include "xe_device.h"
>  #include "xe_ggtt.h"
>  #include "xe_gt.h"
> @@ -27,6 +28,7 @@
>  #include "xe_gt_sriov_vf_types.h"
>  #include "xe_guc.h"
>  #include "xe_guc_ct.h"
> +#include "xe_guc_log.h"
>  #include "xe_guc_hxg_helpers.h"
>  #include "xe_guc_relay.h"
>  #include "xe_guc_submit.h"
> @@ -1412,6 +1414,29 @@ static int vf_post_migration_fixups(struct xe_gt *gt)
>  	return 0;
>  }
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
>  static void vf_post_migration_rearm(struct xe_gt *gt)
>  {
>  	VF_MIGRATION_INJECT_WAIT(gt, RESTART_JOBS);
> @@ -1527,6 +1552,7 @@ static void vf_post_migration_recovery(struct xe_gt *gt)
>  	}
>  
>  	vf_post_migration_kickstart(gt);
> +	vf_post_migration_debug_logs(gt);


This is done after the jobs are restarted, so a hang right after
kickstart can't be captured. Can we do it before RESFIX_DONE, together
with the other fixups?
Also, the return value is ignored. If this MMIO fails with -EREMCHG
(migrated again), we should go to the "queue" path like the other steps.


>  
>  	xe_gt_sriov_notice(gt, "migration recovery ended\n");
>  	return;
> @@ -1694,3 +1720,56 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt)
>  
>  	return atomic_read(&gt->sriov.vf.migration.fixups_complete_count);
>  }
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

nit: please add the same asserts as in
xe_gt_sriov_vf_register_debug_state_capt_buff() (IS_SRIOV_VF, 64B alignment).

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> index 89226420884a..f055f6d3d953 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> @@ -44,4 +44,8 @@ int xe_gt_sriov_vf_print_version(struct xe_gt *gt, struct drm_printer *p);
>  int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
>  int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
>  
> +bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
> +int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
> +
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 0c90b5b8a985..83a3c761eaff 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -797,6 +797,26 @@ int xe_guc_init_noalloc(struct xe_guc *guc)
>  	return ret;
>  }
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


devm actions run in reverse order. So on unbind, the log BO (and the
capture BO from patch 8) is freed before vf_guc_fini_hw() resets the VF
in GuC, and GuC can still write to it in that window.
Please register vf_guc_fini_hw after the GuC allocations.

> +out:
> +	return ret;
> +}
> +
>  int xe_guc_init(struct xe_guc *guc)
>  {
>  	struct xe_device *xe = guc_to_xe(guc);
> @@ -828,13 +848,10 @@ int xe_guc_init(struct xe_guc *guc)
>  	}
>  
>  	if (IS_SRIOV_VF(xe)) {
> -		ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
> +		ret = xe_guc_init_vf(guc);
>  		if (ret)
>  			goto out;
>  
> -		ret = xe_guc_ct_init(&guc->ct);
> -		if (ret)
> -			goto out;
>  		return 0;
>  	}
>  
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 2e384befcc62..8bff2db9380e 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -21,6 +21,7 @@
>  #include "xe_devcoredump.h"
>  #include "xe_force_wake.h"
>  #include "xe_gt_printk.h"
> +#include "xe_gt_sriov_printk.h"
>  #include "xe_gt_types.h"
>  #include "xe_guc.h"
>  #include "xe_map.h"
> @@ -828,14 +829,59 @@ void xe_guc_log_print_lfd(struct xe_guc_log *log, struct drm_printer *p)
>  	xe_guc_log_snapshot_free(snapshot);
>  }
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
> +}
> +
> +size_t xe_guc_log_size(struct xe_guc_log *log)
> +{


This does an query to GuC on every call and is only used by
xe_guc_log_init(), so please make it static (same as
xe_guc_capture_buff_size()). Maybe also check that the size
from GuC is bigger than the 4K header.

Thanks,
Piotr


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
>  int xe_guc_log_init(struct xe_guc_log *log)
>  {
>  	struct xe_device *xe = log_to_xe(log);
>  	struct xe_gt *gt = log_to_gt(log);
>  	struct xe_tile *tile = gt_to_tile(gt);
> +	size_t size = xe_guc_log_size(log);
>  	struct xe_bo *bo;
>  
> -	bo = xe_managed_bo_create_pin_map(xe, tile, GUC_LOG_SIZE,
> +	if (!size)
> +		return 0;
> +
> +	bo = xe_managed_bo_create_pin_map(xe, tile, size,
>  					  XE_BO_FLAG_SYSTEM |
>  					  XE_BO_FLAG_GGTT |
>  					  XE_BO_FLAG_GGTT_INVALIDATE |
> @@ -888,6 +934,25 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log, enum guc_log_type typ
>  	return overflow;
>  }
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
>  #if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
>  #include "tests/xe_guc_log_kunit.c"
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
> index bb6415271e5f..8d3d924b3429 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log.h
> @@ -81,4 +81,8 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
>  				   enum guc_log_type type,
>  				   unsigned int full_cnt);
>  
> +bool xe_guc_log_vf_enabled(struct xe_guc_log *log);
> +int xe_guc_log_vf_register(struct xe_guc_log *log);
> +size_t xe_guc_log_size(struct xe_guc_log *log);
> +
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
> index ff13f6e6ccb6..9c2c5e5b5252 100644
> --- a/drivers/gpu/drm/xe/xe_uc.c
> +++ b/drivers/gpu/drm/xe/xe_uc.c
> @@ -15,6 +15,7 @@
>  #include "xe_gt_sriov_vf.h"
>  #include "xe_guc.h"
>  #include "xe_guc_ct.h"
> +#include "xe_guc_log.h"
>  #include "xe_guc_pc.h"
>  #include "xe_guc_rc.h"
>  #include "xe_guc_engine_activity.h"
> @@ -298,6 +299,10 @@ static int vf_uc_load_hw(struct xe_uc *uc)
>  	if (err)
>  		return err;
>  
> +	err = xe_guc_log_vf_register(&uc->guc.log);
> +	if (err)
> +		return err;
> +
>  	return 0;
>  }
>  
> -- 
> 2.53.0
> 

-- 
