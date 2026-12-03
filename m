Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A65606A32D
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G2DkPh0k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DECB112A84;
	Thu,  3 Dec 2026 17:15:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71BB110E538
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 17:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796318113; x=1827854113;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=hyqV/CjZLefKf51aevUxQ0111nB36BHsmv7oAEUz0Xc=;
 b=G2DkPh0krxsZO+TGp1l+muPhI6sqWZNpJCaTq40wYgOi2dpQNM5s5s2d
 G4k+7zyeo4uaPnfo13vuRymVo6FwIZjlbEK3dED+DuaHRrDRrtfnlI0+8
 Fd0uq6BvSBP4eqWHIvy/YDec3ObewrT1S+qhxQMlI+R+vGSjPoZi4Ebc7
 tH8ajB5RJTRzSGCEh/PHUQPkK5ol5ArnCHfDW5ytXCONRheJyEJ1EDct+
 MSWa5ph6d2ppS1BwmNh7LLnGA61xUeatngqT1btp/hMGopMiUXLqZBKxd
 XD61HhMRrSsqrDxbVZuOc7/+/N26oajwkwtiCozv/jcfwK4eYQKPbjrEN g==;
X-CSE-ConnectionGUID: SjnIyy3UQhC/MIxdV6/Jkg==
X-CSE-MsgGUID: U0mmzW5cTtGnILH9edMR+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5199045"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5199045"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:15:13 -0800
X-CSE-ConnectionGUID: irLGNoRRTqGXS3pqK3U3iQ==
X-CSE-MsgGUID: JXDLoZWcRzSqe3xYtrF5WQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13654994"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:15:12 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:15:12 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 09:15:12 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.30) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:15:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O5Quz/DSxPipkd1/CTyqV3IboH2L5djuVq7zCzlpa7cwPBFhAIycHrX49LOTJuYS/PsBnC86sPg3xlApSXq/rqNBnLPkPGLVW5tuh7HdfQcTqR1gSbUImxlSWRgI9qdFCkFYmkHc6hZhdaKKSXnh7nKyxYz6dCLd9o3nkT3c4kWTA7w90d46sbcxuE5vaHFH0weoMBfwTQlmU/3s7y9WSJgwLWf78T6G8/0AUgsEmxpaViS0L9Dm6VW8gbb6phqpg6K4EZtLTs71IzOjlCBOniJEFcOfsmmAuTkS1PABeBIWikbou4pn0IPHs5dF0abnK1Z029awJ4tqe8McjRJxEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hyqV/CjZLefKf51aevUxQ0111nB36BHsmv7oAEUz0Xc=;
 b=n3/zxVaywcrNtZvdQ0WlXYRKPGrLoF+frOIq4oQBIbVx6GS5aHnhv0qorTAVernETt8eIyVSpgoYpT+LUWzkl7o/29SPKAUeGtn5YfXcg41bcE7yv9xr+Pacpz4pXG/4U8Ft7XMgvIrc6h3zprB+DODoOkk0o4RBDAPYx74F7fuO2gkfb7Wjj/+msoftFGxy6nvWYmKG4i0b5F2ydm0wvy4uqRIzoJDndPCVpq8hlgHj9NM+x3aD0PzqY9mCOcesjd3rJBjDX9nKvY9fCsnQPEklU5ygtY2jukywWc1GkyOYvezTozK4cgRLvu8XljUEzh2I5IoU4Rpt2VpaqDq8ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB9276.namprd11.prod.outlook.com (2603:10b6:208:572::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:14:47 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:14:46 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Varun Gupta <varun.gupta@intel.com>, Matt Atwood
 <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Tomasz Lis <tomasz.lis@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v1 5/5] drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV VF
Date: Thu,  3 Dec 2026 18:13:55 +0100
Message-Id: <20261203171355.335807-6-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203171355.335807-1-piotr.piorkowski@intel.com>
References: <20261203171355.335807-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZP191CA0031.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::23) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB9276:EE_
X-MS-Office365-Filtering-Correlation-Id: f96c9516-10cb-4df1-bbca-08df5160ed9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: Vppo0Qrhj4hf3j7SuSC3jq/VzTIwYyuof1jND1NJ1XPoUS4O/xTRX93UyQ9o+czkZ6kNeUrIKhvGNg5CBqDmwA1xJvCCUcdEaS5puwGMfRfUFbuo0aqVl6ly8a9fECP/cpp2Iw/pp1b3e01HnmvDVqcT75nC7Q8PIu4XDIntJxB/bknF/QNVWh3RUCgt+IPolm6DHBdGqhe17RwoSb3l9XYuC3qlDsuFf1Bz1V7lusN6xXZrfZdkh6kQL33of79MzXaxpO4poJ80bAZ2kzjHSGjinKkbaujYM31aWvM5+cAR9BGw05QnGbWqNbB5YcQ1Ax7UX1thrpcjaABX3E+RIjJyO4UiVHbrLjpNe1ct8SAE/NtNtQsgAK9Z+NFKfezdszOWUTEPoKxdq6DHDIGbTvfVy5dFpjFkG57qoTeeohhkVGwA6fqtyb27dfmH9MBScCUSWdbfdvXT0zlLHGxxMbB1b9TPuqCfiv0bhMQb1zVXm9iDat+4vDf0ZLgELBYCsPdp8F20THjC2EgKNv7K5c7bXkz16MOOGWnsz/7+DM2TJdKbm4tWXdotKpNFAGfEtaHzmAt0wEUy2ubkgdbPRlG6D/BciEMWMOCQU3lNSQgxx7FT95vmGe/PyVN7AMqQVdX3NoO2lib3zAFsVymqqU0SLUUuo5peTCdfuOfIbaw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UWRSMzBYaml4Wk5BWklDRzZvUWRtTzNVY2c4dUpKZDhiSHN4NC9ROHQwTmhi?=
 =?utf-8?B?Z05Xd3plUEpNOUNhRlRsOEVpL3hEOVF2d3lZRzllNjZnVGZGeXNFQUtsRWhY?=
 =?utf-8?B?bjZEVGVNKytvSE1GY2drWVhyZmpiRTdmamdUb3lwa1dGQUxFdEVhUDYzMHIv?=
 =?utf-8?B?RHBkdVZzSERnVEdSZ3J6blBBdytvNnlwT0ZRbFJVdnJxd2c3WEhyNkoxU0d3?=
 =?utf-8?B?R2NEYklNWnBVd1oyMS9pbjM5NVdRZmMyc2Zhc0ovVi9oVGdwUnJITWhPR2dO?=
 =?utf-8?B?cnhNM3pmZXMvZlJjTGNrUTlpb1ZpZ0UrSDI4MGhweXFPMEk0Z2RBUW55bGdL?=
 =?utf-8?B?Zk90SUR5RlE1SGVQZ3BVTkZZWGdlcmdJOTlmME9sdjZ3L1pVa2g2Z2tTdTl1?=
 =?utf-8?B?SnZQZmRCZVdjT0N3N2NCN3JVbFE3YjQ0dGlwUGJ3OWlxM0NRWTMvdWZia0t4?=
 =?utf-8?B?cXM5VnEwcEVubTROZDZhYlhLNWpSTGRPVGY0MFNGU3NBbXZaTTBPWnpOOVl1?=
 =?utf-8?B?YW5JcDBta2pzNFNQT1owVnlodFcrWjhNUklaQmNVakw0OEtTUXh1d0YrOFVT?=
 =?utf-8?B?QzhhTk5qS1hRUmVwMWtyVStTblBiWWl6WXV1OFhUbjJhUmdGSjVQQ3B4RGRi?=
 =?utf-8?B?eGU4dmxJNUNMNWhwZTJSbHVpTVZuSjN1b1lzMThsYkpMVWg0NWo2b0VvZlBV?=
 =?utf-8?B?dFpDRWVReFdwZHo3T3k4MUNadGJrSzBDWmhyK3dYcWs5SzcwSlYxdCtOd3Jl?=
 =?utf-8?B?SHQyZXVBc3IxQ0p0dFd1TzNrMHMzcEVxRnZ1NUFxVWJFdWpSK0dLVXVJY2FB?=
 =?utf-8?B?ajdHcE9SUzc5MnU0c2xmaXhhL1BRd1pkdGNaSkVyU25FQ09NOFhFbW5UK3pq?=
 =?utf-8?B?MFU5Z29BYW4wVUpNSzVFNW1EWGRnV2hTd3hJSkZzV0dRYUlGYnVBZjBHN3hH?=
 =?utf-8?B?SXk2OHJBbE9IRTlmSC8rdmRwdVRIekJHMmh6RmJ6WUdiRzF6L2J6OEhaZUJQ?=
 =?utf-8?B?WkpOeCs3QXNaTXB0eTRzQUx4aXN3N1htODNYd1VBdlNFaFhkMjFsTUVwNUtv?=
 =?utf-8?B?dnRyUHJQY2ZGOEkzUVVwZ3phZWRoeGFKTDdQLzJnZTZZRlRha3RvNHVpeGhV?=
 =?utf-8?B?U1UvYTNZU1B1cHQ0WWdOaVUya3Y2NkdLVUlOM1V1dDN1SWUvcDdXM1VPejFn?=
 =?utf-8?B?Y0J2Vzk2T0s4a0Yzd1ZpYjBsWk9oTXlvQ2JoK09RZ3hjNEdRYUYwNGpSZnp5?=
 =?utf-8?B?ZGxFZE1kSUFmTEw0MzNqL04rMExvUGtpdzh3Sy9EMUFEWDZxNmVkd0tDMWxO?=
 =?utf-8?B?MC81VnBYRnFSdmxpMU1ucHgrY3BOWTlvOVBidEdKTWRhbXhtOFBTSU9LbXpL?=
 =?utf-8?B?T3pxdWthNXJQV0F5ekhiQWI2MzJUQWtneFpJQnBLNCsvMFFLSjRTM3lINXlU?=
 =?utf-8?B?eDlPbUJQOEVDekdUZDRubEk2UEQzeHk1NzM3b3VVWUZxbHFFQUo3M3hQVW0w?=
 =?utf-8?B?b1RFTS9JL1cxejAyZUErUWUvNHBVd1FBQ3pwMS9zd1VSaVZSa0o3bHFlL3FU?=
 =?utf-8?B?bmpFYVFlTjllTTl5NUVlSzBIZms5QjA3ZjJwQWlWOXY0ZnRITWpZM3FoeHM4?=
 =?utf-8?B?TVgvY1pWb05JSmczdFgxY3g5OFo1S1k0MWp3T1dEZmNCQzRpUFVxbzFyM2hs?=
 =?utf-8?B?bHpuUmtxQm1DOFpEeUJ2ZE5uU1llbzVkb2ZIcFFHWmpNUzNHNE1MRm9MVFlB?=
 =?utf-8?B?eEdrR0I2K1dSakY3ekwrSElJbUNDYSttclovNWVkKzE4VUhCb2VKbFF4ekk1?=
 =?utf-8?B?UHFqVCtSUFFOQnZSZEJoNzBFVlY3Njlydkc1VjJlWm85akFBZ0R5UDdIaG80?=
 =?utf-8?B?TWR5MmFMUVB1YUJNOWw3QU5LVEhKOGU3d2VwZ1Z2ckVjMHpKVGNKdW9YQlFh?=
 =?utf-8?B?c0MwSWhPV2tsdjl5V3Jjcjl2RUtUa21vendzenAyYzlSdFFHOXJEQWU3RXc4?=
 =?utf-8?B?Um5ZV29zcThQZXdYclhHMUtya2FTNnJyWkVUcTZMUmNzVFg2aFhQWTNxelFH?=
 =?utf-8?B?L25STkgxa2dONmxrWWJldEEwZkd4RVZDMDdydFdpTGFZdGd5UllCQ2dST1VP?=
 =?utf-8?B?NXRuTFlsdGtuNjJqOFA5TlVIWVlZV0g4R1RWbTVzL3RKUGlMS3N6d2xSS0p4?=
 =?utf-8?B?ZkRDR0tMczFBNzRBVS80RkpnUkFpajN3U0ozNlkzSDhEUjdPNStyeWh3emRz?=
 =?utf-8?B?L3BtN1JFTFlueDIzU1o0YW1neWhIVVFnVVpGa2JpR3RHM1F0K2plYllIQWln?=
 =?utf-8?B?L05XVG03dWFpdWU3bmZkblJNcXBCRU9vWFVhbjJkYVRPWTV6Vkc1dzJ1d1hm?=
 =?utf-8?Q?5jF5ddPliWQpH5CY=3D?=
X-Exchange-RoutingPolicyChecked: hMAyy9RRGZoZf07nzeD1iVIRcKs7mYvgrPGblFWR0tbAXelD6NNN6oRgT/5q55Xm++oLAYoZMeXtdYIKJYTTbd/AtoPMxIxWVHME+AIyw7kB9y0ZmKSMfXjoBDTUh1aaBhYnwp1332wAkpEOzRS6+D0kAIqXJLG/VdPdDfRbnqr66ZPU6a8iTYrZlvqSQr+AobZ/TT9rGi1GpsT3+0bN5d+tWg2/D83dURioe1aQRH7+oLNww4SfSWf3Um+zEe0+Vcsn2Cm9s70tpjehjtqnjJdPhng5ESLv9qk19hTym1qfxdU+VlZcBojAk3af/5Ar1tc62kSeSmWn0aPfLXN6dg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f96c9516-10cb-4df1-bbca-08df5160ed9d
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:14:46.6326 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ygXA04slTo9uxynkM/VcsspLF6j+UTX54hZ9OIBpVIqFc774pjh6WS9ZNzT1bn1Wvb1Hz7Hm3zM1ZAnmSfVFBukE4yb8WAz3Q2nzqbauDQA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9276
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Varun Gupta <varun.gupta@intel.com>

The PF assigns the low-4MB GGTT PTEs matching a VF GGTT range to the VF
together with the range, but it is the VF that has to back them with its
own dummy page for Wa_14028597154.

When the WA is active, map the VF dummy page into the low-4MB PTEs
matching the VF GGTT range at probe, on resume and in
xe_ggtt_shift_nodes(), even if the GGTT base did not change, as these
PTEs are not migrated with the VF. Read them back and fail the probe if
they were not written. Also fail the probe if the VF GGTT range is not
4MB aligned, starts below 4MB or is smaller than 8MB. Keep the top 4MB
chunk of the VF GGTT range out of the usable range.

Let xe_ggtt_shift_nodes() return an error, without moving the nodes, so
the post-migration recovery fails if the low-4MB PTEs of the new GGTT
range can't be mapped.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Tomasz Lis <tomasz.lis@intel.com>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ggtt.c        | 123 ++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_ggtt.h        |   2 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c |  12 ++-
 3 files changed, 116 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index c8525d3352d1..16761685d0c2 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -497,10 +497,16 @@ static void ggtt_init_generic(struct xe_ggtt *ggtt, u64 start, u64 size)
 {
 	struct xe_device *xe = tile_to_xe(ggtt->tile);
 
-	if (!IS_SRIOV_PF(xe))
-		ggtt_init_native(ggtt, start, size);
-	else
+	if (IS_SRIOV_PF(xe))
 		ggtt_init_shared(ggtt, start, size);
+	else if (IS_SRIOV_VF(xe) && ggtt_needs_low_4m_wa(ggtt))
+		/*
+		 * Wa_14028597154: keep the top 4MB chunk of the VF GGTT range
+		 * out of the usable range.
+		 */
+		ggtt_init_ranges(ggtt, start, size, size - SZ_4M, 0);
+	else
+		ggtt_init_native(ggtt, start, size);
 
 	xe_tile_info(ggtt->tile, "GGTT usable %#llx-%#llx = %lluK\n",
 		     ggtt->start, ggtt->start + ggtt->size - 1,
@@ -563,6 +569,20 @@ int xe_ggtt_init_early(struct xe_ggtt *ggtt)
 	else
 		ggtt->pt_ops = &xelp_pt_ops;
 
+	/*
+	 * Wa_14028597154: the PF provisions VF GGTT ranges 4MB aligned, above
+	 * 4MB and of at least 8MB. Refuse any other range, as the WA can't be
+	 * applied to it.
+	 */
+	if (IS_SRIOV_VF(xe) && ggtt_needs_low_4m_wa(ggtt) &&
+	    (ggtt_start < SZ_4M || ggtt_size < SZ_8M ||
+	     !IS_ALIGNED(ggtt_start | ggtt_size, SZ_4M))) {
+		xe_log_err_fatal(ggtt->tile, GGTT, -ERANGE,
+				 "GGTT %#llx-%#llx unusable for Wa_14028597154\n",
+				 ggtt_start, ggtt_start + ggtt_size - 1);
+		return -ERANGE;
+	}
+
 	ggtt->wq = alloc_workqueue("xe-ggtt-wq", WQ_MEM_RECLAIM | WQ_PERCPU, 0);
 	if (!ggtt->wq)
 		return -ENOMEM;
@@ -581,6 +601,14 @@ ALLOW_ERROR_INJECTION(xe_ggtt_init_early, ERRNO); /* See xe_pci_probe() */
 static void xe_ggtt_invalidate(struct xe_ggtt *ggtt);
 static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt);
 
+static u64 ggtt_get_low_4m_pte(struct xe_ggtt *ggtt, u64 addr)
+{
+	xe_tile_assert(ggtt->tile, addr >= XE_PAGE_SIZE && addr < SZ_4M);
+	xe_tile_assert(ggtt->tile, !(addr & XE_PTE_MASK));
+
+	return readq(&ggtt->gsm[addr >> XE_PTE_SHIFT]);
+}
+
 static u64 xe_encode_vfid_pte(u16 vfid)
 {
 	return FIELD_PREP(GGTT_PTE_VFID, vfid) | XE_PAGE_PRESENT;
@@ -660,8 +688,40 @@ static u64 ggtt_low_4m_hole_start(struct xe_ggtt *ggtt, u64 hole_start)
 	return hole_start + SZ_4M;
 }
 
+/*
+ * Map the VF dummy page into the low-4MB PTEs matching the whole VF GGTT
+ * range from @start. The VF can only modify them if the PF has assigned them
+ * to it, so read them back to verify the mapping.
+ */
+static int ggtt_vf_map_low_4m_locked(struct xe_ggtt *ggtt, u64 start)
+{
+	u64 mask = XE_PAGE_ADDR_MASK(XE_PTE_SHIFT) | XE_PAGE_PRESENT;
+	u64 end = start + ggtt->full_size;
+	u64 va;
+
+	xe_tile_assert(ggtt->tile, IS_SRIOV_VF(tile_to_xe(ggtt->tile)));
+	xe_tile_assert(ggtt->tile, ggtt->low_4m_pte);
+	lockdep_assert_held(&ggtt->lock);
+
+	if (start < SZ_4M || !IS_ALIGNED(start | ggtt->full_size, SZ_4M))
+		return -ERANGE;
+
+	for (va = start; va < end; va += SZ_4M)
+		ggtt_set_low_4m_pte(ggtt, va >> 10, ggtt->low_4m_pte);
+
+	for (va = start; va < end; va += SZ_4M) {
+		u64 pte = ggtt_get_low_4m_pte(ggtt, va >> 10);
+
+		if ((pte & mask) != (ggtt->low_4m_pte & mask))
+			return -EPERM;
+	}
+
+	return 0;
+}
+
 static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 {
+	struct xe_device *xe = tile_to_xe(ggtt->tile);
 	u64 low_start = max_t(u64, ALIGN_DOWN(ggtt->start, SZ_4M) >> 10,
 			      XE_PAGE_SIZE);
 	u64 low_end = min_t(u64,
@@ -674,6 +734,14 @@ static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 	if (!ggtt->low_4m_pte)
 		return;
 
+	/* A VF only owns the low-4MB PTEs matching its own GGTT range */
+	if (IS_SRIOV_VF(xe)) {
+		if (ggtt_vf_map_low_4m_locked(ggtt, ggtt->start))
+			xe_tile_err(ggtt->tile,
+				    "Failed to restore low-4MB GGTT PTEs for Wa_14028597154\n");
+		return;
+	}
+
 	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE) {
 		if (test_bit(addr >> XE_PTE_SHIFT, ggtt->vf_chunks))
 			continue;
@@ -692,16 +760,9 @@ static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
 	struct xe_device *xe = tile_to_xe(tile);
 	u16 pat_index = xe_cache_pat_idx(xe, XE_CACHE_WB);
 	struct xe_bo *bo;
+	int err = 0;
 	u64 pte;
 
-	/*
-	 * TODO: SR-IOV VF support for Wa_14028597154 is deferred to a follow-up
-	 * (requires PF 4MB-aligned VF GGTT provisioning, low-4MB VFID PTE
-	 * assignment, and VF dummy-page mapping).
-	 */
-	if (IS_SRIOV_VF(xe))
-		return 0;
-
 	if (!ggtt_needs_low_4m_wa(ggtt))
 		return 0;
 
@@ -714,7 +775,19 @@ static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
 
 	scoped_guard(mutex, &ggtt->lock) {
 		ggtt->low_4m_pte = pte;
-		ggtt_restore_low_4m_locked(ggtt);
+		if (IS_SRIOV_VF(xe))
+			err = ggtt_vf_map_low_4m_locked(ggtt, ggtt->start);
+		else
+			ggtt_restore_low_4m_locked(ggtt);
+	}
+
+	/* The PF has to assign the low-4MB PTEs together with the VF range */
+	if (err) {
+		xe_log_err_fatal(tile, GGTT, err,
+				 "Low-4MB GGTT range %#llx-%#llx not writable, required by Wa_14028597154\n",
+				 ggtt->start >> 10,
+				 ((ggtt->start + ggtt->full_size) >> 10) - 1);
+		return err;
 	}
 
 	return 0;
@@ -943,23 +1016,41 @@ static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt)
  * Ensure that all struct &xe_ggtt_node are moved to the @new_start base address
  * by changing the base offset of the GGTT.
  *
- * This function may be called multiple times during recovery, but if
- * @new_start is unchanged from the current base, it's a noop.
+ * This function may be called multiple times during recovery. If @new_start
+ * is unchanged from the current base, the nodes stay where they are.
+ *
+ * When Wa_14028597154 is applied, the low-4MB PTEs matching the VF GGTT range
+ * are mapped to the VF dummy page again on every call, even if the base is
+ * unchanged, as they are not migrated with the VF.
  *
  * @new_start should be a value between the WOPCM size and #GUC_GGTT_TOP. VFs
  * don't have access to the WOPCM size so we can't test against that.
+ *
+ * Return: 0 on success or a negative error code if @new_start is unusable for
+ * Wa_14028597154 or the low-4MB PTEs can't be mapped.
  */
-void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_start)
+int xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_start)
 {
+	int err;
+
 	guard(mutex)(&ggtt->lock);
 
-	xe_tile_assert(ggtt->tile, new_start + ggtt->size <= GUC_GGTT_TOP);
+	xe_tile_assert(ggtt->tile, new_start + ggtt->full_size <= GUC_GGTT_TOP);
 #ifdef CONFIG_PCI_IOV
 	xe_tile_assert(ggtt->tile, ggtt->shareable_size == 0);
 #endif
 
+	/* Don't move the nodes to a range unusable for Wa_14028597154 */
+	if (ggtt->low_4m_pte) {
+		err = ggtt_vf_map_low_4m_locked(ggtt, new_start);
+		if (err)
+			return err;
+	}
+
 	/* pairs with READ_ONCE in xe_ggtt_node_addr() */
 	WRITE_ONCE(ggtt->start, new_start);
+
+	return 0;
 }
 
 static int ggtt_insert_node_in_range_locked(struct xe_ggtt_node *node, u32 size,
diff --git a/drivers/gpu/drm/xe/xe_ggtt.h b/drivers/gpu/drm/xe/xe_ggtt.h
index 7b5221d6f733..22cf19d2b8eb 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.h
+++ b/drivers/gpu/drm/xe/xe_ggtt.h
@@ -20,7 +20,7 @@ int xe_ggtt_init(struct xe_ggtt *ggtt);
 void xe_ggtt_resume(struct xe_ggtt *ggtt);
 bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt);
 
-void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
+int xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
 u64 xe_ggtt_start(struct xe_ggtt *ggtt);
 u64 xe_ggtt_size(struct xe_ggtt *ggtt);
 
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index 60f1b29358f9..1a5395486327 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -531,12 +531,16 @@ static int vf_get_ggtt_info(struct xe_gt *gt)
 	/*
 	 * This function can be called repeatedly from post migration fixups,
 	 * at which point we inform the GGTT of the new base address.
-	 * xe_ggtt_shift_nodes() may be called multiple times for each migration,
-	 * but will be a noop if the base is unchanged.
+	 * xe_ggtt_shift_nodes() may be called multiple times for each migration.
+	 * The nodes stay in place if the base is unchanged, but the low-4MB PTEs
+	 * of Wa_14028597154 are mapped again, as they are not migrated.
 	 */
-	xe_ggtt_shift_nodes(tile->mem.ggtt, start);
+	err = xe_ggtt_shift_nodes(tile->mem.ggtt, start);
+	if (err)
+		xe_gt_sriov_err(gt, "Failed to apply Wa_14028597154 to GGTT %#llx-%#llx (%pe)\n",
+				start, start + size - 1, ERR_PTR(err));
 
-	return 0;
+	return err;
 }
 
 static int vf_get_lmem_info(struct xe_gt *gt)
-- 
2.34.1

