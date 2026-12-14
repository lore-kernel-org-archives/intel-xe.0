Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA419606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 23:31:49 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7982610E040;
	Mon, 14 Dec 2026 23:31:49 +0000 (UTC)
Received: from 795f4a84a88a (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D73110E040;
 Mon, 14 Dec 2026 23:31:47 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1423345244151922260=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe=3A_clear_backup_ERR?=
 =?utf-8?q?=5FPTR_before_retrying_in_xe=5Fbo=5Fevict=5Fpinned=28=29_=28rev2?=
 =?utf-8?q?=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Elkin Cruz" <elkin@google.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 23:31:47 -0000
Message-ID: <179729110757.152.2155466711044489470@795f4a84a88a>
X-Patchwork-Hint: ignore
References: <20261214222734.2474195-1-elkin@google.com>
In-Reply-To: <20261214222734.2474195-1-elkin@google.com>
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

--===============1423345244151922260==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: clear backup ERR_PTR before retrying in xe_bo_evict_pinned() (rev2)
URL   : https://patchwork.freedesktop.org/series/179388/
State : success

== Summary ==

CI Bug Log - changes from xe-6368-68c005f2765caf60eca42b8a2a7c7237218855d9_BAT -> xe-pw-179388v2_BAT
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

  * Linux: xe-6368-68c005f2765caf60eca42b8a2a7c7237218855d9 -> xe-pw-179388v2

  IGT_9243: 9243
  xe-6368-68c005f2765caf60eca42b8a2a7c7237218855d9: 68c005f2765caf60eca42b8a2a7c7237218855d9
  xe-pw-179388v2: 179388v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179388v2/index.html

--===============1423345244151922260==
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
<tr><td><b>Series:</b></td><td>drm/xe: clear backup ERR_PTR before retrying in xe_bo_evict_pinned() (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/179388/">https://patchwork.freedesktop.org/series/179388/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179388v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179388v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6368-68c005f2765caf60eca42b8a2a7c7237218855d9_BAT -&gt; xe-pw-179388v2_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 13)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6368-68c005f2765caf60eca42b8a2a7c7237218855d9 -&gt; xe-pw-179388v2</li>
</ul>
<p>IGT_9243: 9243<br />
  xe-6368-68c005f2765caf60eca42b8a2a7c7237218855d9: 68c005f2765caf60eca42b8a2a7c7237218855d9<br />
  xe-pw-179388v2: 179388v2</p>

</body>
</html>

--===============1423345244151922260==--
