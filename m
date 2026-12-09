Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9D4606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:53:54 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 321EE112174;
	Wed,  9 Dec 2026 10:53:54 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7549F112174;
 Wed,  9 Dec 2026 10:53:52 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============6608061078411663605=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/i915/display=3A_Sync_ti?=
 =?utf-8?q?led_displays_with_pipelock_=28rev5=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Suraj Kandpal" <suraj.kandpal@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 09 Dec 2026 10:53:52 -0000
Message-ID: <179681363247.10672.13116186349205325304@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
In-Reply-To: <20261209090645.3316236-1-suraj.kandpal@intel.com>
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

--===============6608061078411663605==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/display: Sync tiled displays with pipelock (rev5)
URL   : https://patchwork.freedesktop.org/series/179688/
State : success

== Summary ==

CI Bug Log - changes from xe-6329-bc7ec1641229ac438a8fdd182c26f538d53b2b0b_BAT -> xe-pw-179688v5_BAT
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

  * Linux: xe-6329-bc7ec1641229ac438a8fdd182c26f538d53b2b0b -> xe-pw-179688v5

  IGT_9230: 9230
  xe-6329-bc7ec1641229ac438a8fdd182c26f538d53b2b0b: bc7ec1641229ac438a8fdd182c26f538d53b2b0b
  xe-pw-179688v5: 179688v5

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179688v5/index.html

--===============6608061078411663605==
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
<tr><td><b>Series:</b></td><td>drm/i915/display: Sync tiled displays with pipelock (rev5)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/179688/">https://patchwork.freedesktop.org/series/179688/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179688v5/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179688v5/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6329-bc7ec1641229ac438a8fdd182c26f538d53b2b0b_BAT -&gt; xe-pw-179688v5_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6329-bc7ec1641229ac438a8fdd182c26f538d53b2b0b -&gt; xe-pw-179688v5</li>
</ul>
<p>IGT_9230: 9230<br />
  xe-6329-bc7ec1641229ac438a8fdd182c26f538d53b2b0b: bc7ec1641229ac438a8fdd182c26f538d53b2b0b<br />
  xe-pw-179688v5: 179688v5</p>

</body>
</html>

--===============6608061078411663605==--
