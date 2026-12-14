Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E202606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 21:11:43 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F358810FA38;
	Mon, 14 Dec 2026 21:11:42 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8131210FA94;
 Mon, 14 Dec 2026 21:11:41 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4338177602616182567=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe=3A_Read_the_PMT_tele?=
 =?utf-8?q?metry_samples_as_defined_per_GUID_=28rev4=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 21:11:41 -0000
Message-ID: <179728270151.11684.7502639691389309807@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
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

--===============4338177602616182567==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: Read the PMT telemetry samples as defined per GUID (rev4)
URL   : https://patchwork.freedesktop.org/series/180463/
State : success

== Summary ==

CI Bug Log - changes from xe-6367-a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f_BAT -> xe-pw-180463v4_BAT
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

  * IGT: IGT_9242 -> IGT_9243
  * Linux: xe-6367-a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f -> xe-pw-180463v4

  IGT_9242: 9242
  IGT_9243: 9243
  xe-6367-a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f: a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f
  xe-pw-180463v4: 180463v4

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180463v4/index.html

--===============4338177602616182567==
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
<tr><td><b>Series:</b></td><td>drm/xe: Read the PMT telemetry samples as defined per GUID (rev4)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180463/">https://patchwork.freedesktop.org/series/180463/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180463v4/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180463v4/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6367-a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f_BAT -&gt; xe-pw-180463v4_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 13)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9242 -&gt; IGT_9243</li>
<li>Linux: xe-6367-a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f -&gt; xe-pw-180463v4</li>
</ul>
<p>IGT_9242: 9242<br />
  IGT_9243: 9243<br />
  xe-6367-a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f: a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f<br />
  xe-pw-180463v4: 180463v4</p>

</body>
</html>

--===============4338177602616182567==--
