Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E70606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 16:32:09 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D90E10E259;
	Wed,  2 Dec 2026 16:32:09 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23DEA10E259;
 Wed,  2 Dec 2026 16:32:08 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============3286335690063292053=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/i915/dsi=3A_improve_VBT?=
 =?utf-8?q?_sequence_block_parsing_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jani Nikula" <jani.nikula@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 02 Dec 2026 16:32:08 -0000
Message-ID: <179622912813.27590.1702018665332089923@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <cover.1796223381.git.jani.nikula@intel.com>
In-Reply-To: <cover.1796223381.git.jani.nikula@intel.com>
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

--===============3286335690063292053==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/dsi: improve VBT sequence block parsing (rev3)
URL   : https://patchwork.freedesktop.org/series/180309/
State : success

== Summary ==

CI Bug Log - changes from xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af_BAT -> xe-pw-180309v3_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (12 -> 12)
------------------------------

  No changes in participating hosts

Known issues
------------

  Here are the changes found in xe-pw-180309v3_BAT that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@core_hotunplug@unbind-rebind:
    - bat-bmg-2:          [PASS][1] -> [ABORT][2] ([Intel XE#9841])
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180309v3/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html

  
  [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841


Build changes
-------------

  * IGT: IGT_9221 -> IGT_9222
  * Linux: xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af -> xe-pw-180309v3

  IGT_9221: 9221
  IGT_9222: 9222
  xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af: f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af
  xe-pw-180309v3: 180309v3

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180309v3/index.html

--===============3286335690063292053==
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
<tr><td><b>Series:</b></td><td>drm/i915/dsi: improve VBT sequence block parsing (rev3)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180309/">https://patchwork.freedesktop.org/series/180309/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180309v3/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180309v3/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af_BAT -&gt; xe-pw-180309v3_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (12 -&gt; 12)</h2>
<p>No changes in participating hosts</p>
<h2>Known issues</h2>
<p>Here are the changes found in xe-pw-180309v3_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>igt@core_hotunplug@unbind-rebind:<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180309v3/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841">Intel XE#9841</a>)</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9221 -&gt; IGT_9222</li>
<li>Linux: xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af -&gt; xe-pw-180309v3</li>
</ul>
<p>IGT_9221: 9221<br />
  IGT_9222: 9222<br />
  xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af: f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af<br />
  xe-pw-180309v3: 180309v3</p>

</body>
</html>

--===============3286335690063292053==--
