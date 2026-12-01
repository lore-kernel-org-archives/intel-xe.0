Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DD4606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 18:06:40 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A94C810FB8F;
	Tue,  1 Dec 2026 18:06:40 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8559D10FB8F;
 Tue,  1 Dec 2026 18:06:39 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============0438431659095688961=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe=3A_Delay_preempt_fen?=
 =?utf-8?q?ce_retries_during_VF_migration_recovery?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Tomasz Lis" <tomasz.lis@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 01 Dec 2026 18:06:39 -0000
Message-ID: <179614839953.19829.3263174980701659175@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261201163329.2766164-1-tomasz.lis@intel.com>
In-Reply-To: <20261201163329.2766164-1-tomasz.lis@intel.com>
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

--===============0438431659095688961==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: Delay preempt fence retries during VF migration recovery
URL   : https://patchwork.freedesktop.org/series/180188/
State : success

== Summary ==

CI Bug Log - changes from xe-6273-84c2801ba68c91f613802f666010676d07847116_BAT -> xe-pw-180188v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (14 -> 14)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9220 -> IGT_9221
  * Linux: xe-6273-84c2801ba68c91f613802f666010676d07847116 -> xe-pw-180188v1

  IGT_9220: 9220
  IGT_9221: 9221
  xe-6273-84c2801ba68c91f613802f666010676d07847116: 84c2801ba68c91f613802f666010676d07847116
  xe-pw-180188v1: 180188v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180188v1/index.html

--===============0438431659095688961==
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
<tr><td><b>Series:</b></td><td>drm/xe: Delay preempt fence retries during VF migration recovery</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180188/">https://patchwork.freedesktop.org/series/180188/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180188v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180188v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6273-84c2801ba68c91f613802f666010676d07847116_BAT -&gt; xe-pw-180188v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (14 -&gt; 14)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9220 -&gt; IGT_9221</li>
<li>Linux: xe-6273-84c2801ba68c91f613802f666010676d07847116 -&gt; xe-pw-180188v1</li>
</ul>
<p>IGT_9220: 9220<br />
  IGT_9221: 9221<br />
  xe-6273-84c2801ba68c91f613802f666010676d07847116: 84c2801ba68c91f613802f666010676d07847116<br />
  xe-pw-180188v1: 180188v1</p>

</body>
</html>

--===============0438431659095688961==--
