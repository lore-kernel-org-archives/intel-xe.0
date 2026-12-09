Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F448606A329
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 20:53:43 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27EF910E828;
	Wed,  9 Dec 2026 20:53:43 +0000 (UTC)
Received: from a7b790ad6564 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83C7E10E828;
 Wed,  9 Dec 2026 20:53:41 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1492621946623689469=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/i915/ddi=5Fmgr=3A_Add_s?=
 =?utf-8?q?upport_for_dynamic_DDI_allocation_=28rev6=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Imre Deak" <imre.deak@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 09 Dec 2026 20:53:41 -0000
Message-ID: <179684962153.3456.9766725017575229142@a7b790ad6564>
X-Patchwork-Hint: ignore
References: <20261207192418.1584765-1-imre.deak@intel.com>
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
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

--===============1492621946623689469==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/ddi_mgr: Add support for dynamic DDI allocation (rev6)
URL   : https://patchwork.freedesktop.org/series/179738/
State : success

== Summary ==

CI Bug Log - changes from xe-6331-b841fa3ee2ecdcd28da10327e886c22058464112_BAT -> xe-pw-179738v6_BAT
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

  * IGT: IGT_9231 -> IGT_9232
  * Linux: xe-6331-b841fa3ee2ecdcd28da10327e886c22058464112 -> xe-pw-179738v6

  IGT_9231: 9231
  IGT_9232: 9232
  xe-6331-b841fa3ee2ecdcd28da10327e886c22058464112: b841fa3ee2ecdcd28da10327e886c22058464112
  xe-pw-179738v6: 179738v6

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179738v6/index.html

--===============1492621946623689469==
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
<tr><td><b>Series:</b></td><td>drm/i915/ddi_mgr: Add support for dynamic DDI allocation (rev6)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/179738/">https://patchwork.freedesktop.org/series/179738/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179738v6/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179738v6/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6331-b841fa3ee2ecdcd28da10327e886c22058464112_BAT -&gt; xe-pw-179738v6_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9231 -&gt; IGT_9232</li>
<li>Linux: xe-6331-b841fa3ee2ecdcd28da10327e886c22058464112 -&gt; xe-pw-179738v6</li>
</ul>
<p>IGT_9231: 9231<br />
  IGT_9232: 9232<br />
  xe-6331-b841fa3ee2ecdcd28da10327e886c22058464112: b841fa3ee2ecdcd28da10327e886c22058464112<br />
  xe-pw-179738v6: 179738v6</p>

</body>
</html>

--===============1492621946623689469==--
