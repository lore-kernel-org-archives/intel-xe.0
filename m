Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199E9606A33A
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 09:35:19 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D89C010EE2C;
	Mon, 30 Nov 2026 09:35:18 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0DAE10EE32;
 Mon, 30 Nov 2026 09:35:17 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============8665537061046307068=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe/xe=5Fras=3A_Hint_at_?=
 =?utf-8?q?application_page_fault_for_local_compute_errors_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Ravi Kishore Koppuravuri" <ravi.kishore.koppuravuri@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 09:35:17 -0000
Message-ID: <179603131791.9209.16801249195209489629@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261123091356.1877750-1-ravi.kishore.koppuravuri@intel.com>
In-Reply-To: <20261123091356.1877750-1-ravi.kishore.koppuravuri@intel.com>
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

--===============8665537061046307068==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe/xe_ras: Hint at application page fault for local compute errors (rev2)
URL   : https://patchwork.freedesktop.org/series/179361/
State : success

== Summary ==

CI Bug Log - changes from xe-6252-e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138_BAT -> xe-pw-179361v2_BAT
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

  Here are the changes found in xe-pw-179361v2_BAT that come from known issues:

### IGT changes ###

#### Possible fixes ####

  * igt@core_hotunplug@unbind-rebind:
    - bat-bmg-1:          [ABORT][1] ([Intel XE#9841]) -> [PASS][2]
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6252-e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179361v2/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html

  
  [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841


Build changes
-------------

  * IGT: IGT_9210 -> IGT_9213
  * Linux: xe-6252-e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138 -> xe-pw-179361v2

  IGT_9210: 9210
  IGT_9213: 9213
  xe-6252-e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138: e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138
  xe-pw-179361v2: 179361v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179361v2/index.html

--===============8665537061046307068==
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
<tr><td><b>Series:</b></td><td>drm/xe/xe_ras: Hint at application page fault for local compute errors (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/179361/">https://patchwork.freedesktop.org/series/179361/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179361v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179361v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6252-e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138_BAT -&gt; xe-pw-179361v2_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Known issues</h2>
<p>Here are the changes found in xe-pw-179361v2_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Possible fixes</h4>
<ul>
<li>igt@core_hotunplug@unbind-rebind:<ul>
<li>bat-bmg-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6252-e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841">Intel XE#9841</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179361v2/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html">PASS</a></li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9210 -&gt; IGT_9213</li>
<li>Linux: xe-6252-e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138 -&gt; xe-pw-179361v2</li>
</ul>
<p>IGT_9210: 9210<br />
  IGT_9213: 9213<br />
  xe-6252-e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138: e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138<br />
  xe-pw-179361v2: 179361v2</p>

</body>
</html>

--===============8665537061046307068==--
