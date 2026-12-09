Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE940606A335
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 15:45:09 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A26A510E9BF;
	Wed,  9 Dec 2026 15:45:09 +0000 (UTC)
Received: from a7b790ad6564 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EB8310E8A9;
 Wed,  9 Dec 2026 15:45:08 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============5239471574946290964=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_gpu/buddy=3A_clear_only_the?=
 =?utf-8?q?_dirty_parts_of_mixed_blocks?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arunpravin Paneer Selvam" <arunpravin.paneerselvam@amd.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 09 Dec 2026 15:45:08 -0000
Message-ID: <179683110831.778.5166995836655562421@a7b790ad6564>
X-Patchwork-Hint: ignore
References: <20261209111536.253063-1-Arunpravin.PaneerSelvam@amd.com>
In-Reply-To: <20261209111536.253063-1-Arunpravin.PaneerSelvam@amd.com>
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

--===============5239471574946290964==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: gpu/buddy: clear only the dirty parts of mixed blocks
URL   : https://patchwork.freedesktop.org/series/180979/
State : success

== Summary ==

CI Bug Log - changes from xe-6330-f6ba808c16e4df404be444015ea0f8496c2f749b_BAT -> xe-pw-180979v1_BAT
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

  * IGT: IGT_9230 -> IGT_9231
  * Linux: xe-6330-f6ba808c16e4df404be444015ea0f8496c2f749b -> xe-pw-180979v1

  IGT_9230: 9230
  IGT_9231: 9231
  xe-6330-f6ba808c16e4df404be444015ea0f8496c2f749b: f6ba808c16e4df404be444015ea0f8496c2f749b
  xe-pw-180979v1: 180979v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180979v1/index.html

--===============5239471574946290964==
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
<tr><td><b>Series:</b></td><td>gpu/buddy: clear only the dirty parts of mixed blocks</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180979/">https://patchwork.freedesktop.org/series/180979/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180979v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180979v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6330-f6ba808c16e4df404be444015ea0f8496c2f749b_BAT -&gt; xe-pw-180979v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9230 -&gt; IGT_9231</li>
<li>Linux: xe-6330-f6ba808c16e4df404be444015ea0f8496c2f749b -&gt; xe-pw-180979v1</li>
</ul>
<p>IGT_9230: 9230<br />
  IGT_9231: 9231<br />
  xe-6330-f6ba808c16e4df404be444015ea0f8496c2f749b: f6ba808c16e4df404be444015ea0f8496c2f749b<br />
  xe-pw-180979v1: 180979v1</p>

</body>
</html>

--===============5239471574946290964==--
