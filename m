Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83793606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 14:02:11 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4592D10EFC4;
	Tue, 22 Dec 2026 14:02:11 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FCB410EFC4;
 Tue, 22 Dec 2026 14:02:10 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============5005927542437431069=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/ttm=2C_drm/xe=3A_Rework?=
 =?utf-8?q?_shrinker_backup_and_fix_TTM_partial_backups_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 22 Dec 2026 14:02:10 -0000
Message-ID: <179794813032.48377.8691292267145650350@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
In-Reply-To: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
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

--===============5005927542437431069==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/ttm, drm/xe: Rework shrinker backup and fix TTM partial backups (rev2)
URL   : https://patchwork.freedesktop.org/series/182017/
State : success

== Summary ==

CI Bug Log - changes from xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b_BAT -> xe-pw-182017v2_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 14)
------------------------------

  Missing    (1): bat-ptl-1 


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b -> xe-pw-182017v2

  IGT_9260: 9260
  xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b: ffab2645526f3da8ceadfe6d7bc43830411fce2b
  xe-pw-182017v2: 182017v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182017v2/index.html

--===============5005927542437431069==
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
<tr><td><b>Series:</b></td><td>drm/ttm, drm/xe: Rework shrinker backup and fix TTM partial backups (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182017/">https://patchwork.freedesktop.org/series/182017/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182017v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182017v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b_BAT -&gt; xe-pw-182017v2_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 14)</h2>
<p>Missing    (1): bat-ptl-1 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b -&gt; xe-pw-182017v2</li>
</ul>
<p>IGT_9260: 9260<br />
  xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b: ffab2645526f3da8ceadfe6d7bc43830411fce2b<br />
  xe-pw-182017v2: 182017v2</p>

</body>
</html>

--===============5005927542437431069==--
