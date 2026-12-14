Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5322606A6BA
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:18:55 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7244310F50C;
	Mon, 14 Dec 2026 11:18:55 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 575E510F50A;
 Mon, 14 Dec 2026 11:18:54 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7056102261462842206=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_series_starting_with_=5Bv2?=
 =?utf-8?q?=2C1/2=5D_gpu/buddy=3A_track_the_dirty_ranges_of_partially_clear_?=
 =?utf-8?q?blocks?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arunpravin Paneer Selvam" <arunpravin.paneerselvam@amd.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 11:18:54 -0000
Message-ID: <179724713434.6488.14478169692167913381@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
In-Reply-To: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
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

--===============7056102261462842206==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: series starting with [v2,1/2] gpu/buddy: track the dirty ranges of partially clear blocks
URL   : https://patchwork.freedesktop.org/series/181443/
State : success

== Summary ==

CI Bug Log - changes from xe-6359-665e64cff0eb670a13c6e2d967b4db5770939273_BAT -> xe-pw-181443v1_BAT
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

  * Linux: xe-6359-665e64cff0eb670a13c6e2d967b4db5770939273 -> xe-pw-181443v1

  IGT_9240: 9240
  xe-6359-665e64cff0eb670a13c6e2d967b4db5770939273: 665e64cff0eb670a13c6e2d967b4db5770939273
  xe-pw-181443v1: 181443v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181443v1/index.html

--===============7056102261462842206==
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
<tr><td><b>Series:</b></td><td>series starting with [v2,1/2] gpu/buddy: track the dirty ranges of partially clear blocks</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181443/">https://patchwork.freedesktop.org/series/181443/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181443v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181443v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6359-665e64cff0eb670a13c6e2d967b4db5770939273_BAT -&gt; xe-pw-181443v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6359-665e64cff0eb670a13c6e2d967b4db5770939273 -&gt; xe-pw-181443v1</li>
</ul>
<p>IGT_9240: 9240<br />
  xe-6359-665e64cff0eb670a13c6e2d967b4db5770939273: 665e64cff0eb670a13c6e2d967b4db5770939273<br />
  xe-pw-181443v1: 181443v1</p>

</body>
</html>

--===============7056102261462842206==--
