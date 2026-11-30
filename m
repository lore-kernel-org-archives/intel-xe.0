Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD7D606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 15:27:21 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1659A10F1EB;
	Mon, 30 Nov 2026 15:27:21 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B273610E92A;
 Mon, 30 Nov 2026 15:27:19 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============0959641368670341730=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/i915/psr=3A_Add_quirk_t?=
 =?utf-8?q?o_ignore_PSR_setup_time_on_Dell_XPS_15_9520?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Ani Aggarwal via B4 Relay" <devnull+antiani100.gmail.com@kernel.org>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 15:27:19 -0000
Message-ID: <179605243972.11620.3083321701941554368@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
In-Reply-To: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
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

--===============0959641368670341730==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/psr: Add quirk to ignore PSR setup time on Dell XPS 15 9520
URL   : https://patchwork.freedesktop.org/series/180023/
State : success

== Summary ==

CI Bug Log - changes from xe-6261-95435a9353b61ba8ad7e45c9a813766364042100_BAT -> xe-pw-180023v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 14)
------------------------------

  Missing    (1): bat-bmg-vm 

Known issues
------------

  Here are the changes found in xe-pw-180023v1_BAT that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@core_hotunplug@unbind-rebind:
    - bat-bmg-2:          [PASS][1] -> [ABORT][2] ([Intel XE#9841])
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6261-95435a9353b61ba8ad7e45c9a813766364042100/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180023v1/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html

  
  [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841


Build changes
-------------

  * IGT: IGT_9216 -> IGT_9217
  * Linux: xe-6261-95435a9353b61ba8ad7e45c9a813766364042100 -> xe-pw-180023v1

  IGT_9216: 9216
  IGT_9217: 9217
  xe-6261-95435a9353b61ba8ad7e45c9a813766364042100: 95435a9353b61ba8ad7e45c9a813766364042100
  xe-pw-180023v1: 180023v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180023v1/index.html

--===============0959641368670341730==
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
<tr><td><b>Series:</b></td><td>drm/i915/psr: Add quirk to ignore PSR setup time on Dell XPS 15 9520</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180023/">https://patchwork.freedesktop.org/series/180023/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180023v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180023v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6261-95435a9353b61ba8ad7e45c9a813766364042100_BAT -&gt; xe-pw-180023v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 14)</h2>
<p>Missing    (1): bat-bmg-vm </p>
<h2>Known issues</h2>
<p>Here are the changes found in xe-pw-180023v1_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>igt@core_hotunplug@unbind-rebind:<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6261-95435a9353b61ba8ad7e45c9a813766364042100/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180023v1/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841">Intel XE#9841</a>)</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9216 -&gt; IGT_9217</li>
<li>Linux: xe-6261-95435a9353b61ba8ad7e45c9a813766364042100 -&gt; xe-pw-180023v1</li>
</ul>
<p>IGT_9216: 9216<br />
  IGT_9217: 9217<br />
  xe-6261-95435a9353b61ba8ad7e45c9a813766364042100: 95435a9353b61ba8ad7e45c9a813766364042100<br />
  xe-pw-180023v1: 180023v1</p>

</body>
</html>

--===============0959641368670341730==--
