Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DF0606A320
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 12:03:48 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A791510EF3D;
	Mon, 30 Nov 2026 12:03:48 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDAD010EF3D;
 Mon, 30 Nov 2026 12:03:46 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============3581910419732523879=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/migrate=3A_fix_pte?=
 =?utf-8?q?=5Fupdate=5Fcmd=5Fsize=28=29_for_non-4K_PAGE=5FSIZE?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Matthew Auld" <matthew.auld@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 12:03:46 -0000
Message-ID: <179604022696.10127.11248753284611204975@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130-migrate-sram-pt-size-v1-1-ab3ff81590b1@intel.com>
In-Reply-To: <20261130-migrate-sram-pt-size-v1-1-ab3ff81590b1@intel.com>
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

--===============3581910419732523879==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
URL   : https://patchwork.freedesktop.org/series/179999/
State : success

== Summary ==

CI Bug Log - changes from xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0_BAT -> xe-pw-179999v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts

Known issues
------------

  Here are the changes found in xe-pw-179999v1_BAT that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@core_hotunplug@unbind-rebind:
    - bat-bmg-2:          [PASS][1] -> [ABORT][2] ([Intel XE#9841])
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179999v1/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html

  
  [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841


Build changes
-------------

  * IGT: IGT_9213 -> IGT_9215
  * Linux: xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0 -> xe-pw-179999v1

  IGT_9213: 9213
  IGT_9215: 9215
  xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0: 0b5346358f32a8db281b9cb68e953dda79c9c1b0
  xe-pw-179999v1: 179999v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179999v1/index.html

--===============3581910419732523879==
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
<tr><td><b>Series:</b></td><td>drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/179999/">https://patchwork.freedesktop.org/series/179999/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179999v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179999v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0_BAT -&gt; xe-pw-179999v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Known issues</h2>
<p>Here are the changes found in xe-pw-179999v1_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>igt@core_hotunplug@unbind-rebind:<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179999v1/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841">Intel XE#9841</a>)</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9213 -&gt; IGT_9215</li>
<li>Linux: xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0 -&gt; xe-pw-179999v1</li>
</ul>
<p>IGT_9213: 9213<br />
  IGT_9215: 9215<br />
  xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0: 0b5346358f32a8db281b9cb68e953dda79c9c1b0<br />
  xe-pw-179999v1: 179999v1</p>

</body>
</html>

--===============3581910419732523879==--
