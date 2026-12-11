Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B891C606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 02:43:36 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AE0410E0E0;
	Fri, 11 Dec 2026 02:43:36 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D82B010E34A;
 Fri, 11 Dec 2026 02:43:34 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============8062835437918964801=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/ttm=2C_drm/xe=3A_Avoid_?=
 =?utf-8?q?foreground_high-order_reclaim_and_defragment_sub-optimally_backed?=
 =?utf-8?q?_BOs_=28rev4=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Matthew Brost" <matthew.brost@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 11 Dec 2026 02:43:34 -0000
Message-ID: <179695701487.5206.7251228353416992384@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211015728.724000-1-matthew.brost@intel.com>
In-Reply-To: <20261211015728.724000-1-matthew.brost@intel.com>
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: intel-xe@lists.freedesktop.org
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8062835437918964801==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/ttm, drm/xe: Avoid foreground high-order reclaim and defragment sub-optimally backed BOs (rev4)
URL   : https://patchwork.freedesktop.org/series/180217/
State : success

== Summary ==

CI Bug Log - changes from xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac_BAT -> xe-pw-180217v4_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9234 -> IGT_9235
  * Linux: xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac -> xe-pw-180217v4

  IGT_9234: 9234
  IGT_9235: 9235
  xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac: 0147b8c90a9488056aa54a6db9f693bb82012cac
  xe-pw-180217v4: 180217v4

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180217v4/index.html

--===============8062835437918964801==
Content-Type: text/html; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
 <head>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
  <title>Project List - Patchwork</title>
  <style id="css-table-select" type="text/css">
   td { padding: 2pt; }
  </style>
</head>
<body>


<b>Patch Details</b>
<table>
<tr><td><b>Series:</b></td><td>drm/ttm, drm/xe: Avoid foreground high-order reclaim and defragment sub-optimally backed BOs (rev4)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180217/">https://patchwork.freedesktop.org/series/180217/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180217v4/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180217v4/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac_BAT -&gt; xe-pw-180217v4_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9234 -&gt; IGT_9235</li>
<li>Linux: xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac -&gt; xe-pw-180217v4</li>
</ul>
<p>IGT_9234: 9234<br />
  IGT_9235: 9235<br />
  xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac: 0147b8c90a9488056aa54a6db9f693bb82012cac<br />
  xe-pw-180217v4: 180217v4</p>

</body>
</html>

--===============8062835437918964801==--
