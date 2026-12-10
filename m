Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD70C606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 15:50:35 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95D4A112C25;
	Thu, 10 Dec 2026 15:50:35 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C89710ED4D;
 Thu, 10 Dec 2026 15:50:20 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============3561923870088481203=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_Handle_the_device_reaching_?=
 =?utf-8?q?its_offline_capacity_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Soham Purkait" <soham.purkait@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 10 Dec 2026 15:50:20 -0000
Message-ID: <179691782056.1543.6338668530968842394@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261210104933.2728172-4-soham.purkait@intel.com>
In-Reply-To: <20261210104933.2728172-4-soham.purkait@intel.com>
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

--===============3561923870088481203==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: Handle the device reaching its offline capacity (rev2)
URL   : https://patchwork.freedesktop.org/series/181047/
State : success

== Summary ==

CI Bug Log - changes from xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7_BAT -> xe-pw-181047v2_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts

New tests
---------

  New tests have been introduced between xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7_BAT and xe-pw-181047v2_BAT:

### New IGT tests (3) ###

  * igt@xe_gt_freq@freq_basic_api:
    - Statuses : 12 pass(s)
    - Exec time: [0.01, 0.07] s

  * igt@xe_gt_freq@freq_fixed_idle:
    - Statuses : 12 pass(s)
    - Exec time: [0.34, 0.69] s

  * igt@xe_gt_freq@freq_range_idle:
    - Statuses : 12 pass(s)
    - Exec time: [0.13, 0.30] s

  


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9232 -> IGT_9234
  * Linux: xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7 -> xe-pw-181047v2

  IGT_9232: 9232
  IGT_9234: 9234
  xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7: d283e0ec022a6dc9456e77b3319ff6d2bd1121b7
  xe-pw-181047v2: 181047v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181047v2/index.html

--===============3561923870088481203==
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
<tr><td><b>Series:</b></td><td>Handle the device reaching its offline capacity (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181047/">https://patchwork.freedesktop.org/series/181047/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181047v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181047v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7_BAT -&gt; xe-pw-181047v2_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>New tests</h2>
<p>New tests have been introduced between xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7_BAT and xe-pw-181047v2_BAT:</p>
<h3>New IGT tests (3)</h3>
<ul>
<li>
<p>igt@xe_gt_freq@freq_basic_api:</p>
<ul>
<li>Statuses : 12 pass(s)</li>
<li>Exec time: [0.01, 0.07] s</li>
</ul>
</li>
<li>
<p>igt@xe_gt_freq@freq_fixed_idle:</p>
<ul>
<li>Statuses : 12 pass(s)</li>
<li>Exec time: [0.34, 0.69] s</li>
</ul>
</li>
<li>
<p>igt@xe_gt_freq@freq_range_idle:</p>
<ul>
<li>Statuses : 12 pass(s)</li>
<li>Exec time: [0.13, 0.30] s</li>
</ul>
</li>
</ul>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9232 -&gt; IGT_9234</li>
<li>Linux: xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7 -&gt; xe-pw-181047v2</li>
</ul>
<p>IGT_9232: 9232<br />
  IGT_9234: 9234<br />
  xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7: d283e0ec022a6dc9456e77b3319ff6d2bd1121b7<br />
  xe-pw-181047v2: 181047v2</p>

</body>
</html>

--===============3561923870088481203==--
