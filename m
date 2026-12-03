Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2121F606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:46:02 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA02F10E6CE;
	Thu,  3 Dec 2026 21:46:01 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C765110EB57;
 Thu,  3 Dec 2026 21:46:00 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2707434779798955970=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/ttm=2C_drm/xe=3A_Avoid_?=
 =?utf-8?q?foreground_high-order_reclaim_and_defragment_sub-optimally_backed?=
 =?utf-8?q?_BOs_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Matthew Brost" <matthew.brost@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 21:46:00 -0000
Message-ID: <179633436080.37846.16876588499209843057@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261203202352.4153159-1-matthew.brost@intel.com>
In-Reply-To: <20261203202352.4153159-1-matthew.brost@intel.com>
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

--===============2707434779798955970==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/ttm, drm/xe: Avoid foreground high-order reclaim and defragment sub-optimally backed BOs (rev3)
URL   : https://patchwork.freedesktop.org/series/180217/
State : success

== Summary ==

CI Bug Log - changes from xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5_BAT -> xe-pw-180217v3_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (13 -> 13)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9223 -> IGT_9224
  * Linux: xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5 -> xe-pw-180217v3

  IGT_9223: 9223
  IGT_9224: 9224
  xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5: f360b5218783450630793ca7a462fdcff2dfd2e5
  xe-pw-180217v3: 180217v3

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180217v3/index.html

--===============2707434779798955970==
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
<tr><td><b>Series:</b></td><td>drm/ttm, drm/xe: Avoid foreground high-order reclaim and defragment sub-optimally backed BOs (rev3)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180217/">https://patchwork.freedesktop.org/series/180217/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180217v3/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180217v3/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5_BAT -&gt; xe-pw-180217v3_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 13)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9223 -&gt; IGT_9224</li>
<li>Linux: xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5 -&gt; xe-pw-180217v3</li>
</ul>
<p>IGT_9223: 9223<br />
  IGT_9224: 9224<br />
  xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5: f360b5218783450630793ca7a462fdcff2dfd2e5<br />
  xe-pw-180217v3: 180217v3</p>

</body>
</html>

--===============2707434779798955970==--
