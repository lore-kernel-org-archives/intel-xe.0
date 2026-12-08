Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14214606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 07:35:58 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE6F210E385;
	Tue,  8 Dec 2026 07:35:57 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 744AF10E385;
 Tue,  8 Dec 2026 07:35:56 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============9024311274440907338=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/i915/tc=3A_Ignore_a_leg?=
 =?utf-8?q?acy_TC_port_whose_PHY_never_becomes_ready?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arun R Murthy" <arun.r.murthy@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 08 Dec 2026 07:35:56 -0000
Message-ID: <179671535646.1944.10004763036460471321@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
In-Reply-To: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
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

--===============9024311274440907338==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/tc: Ignore a legacy TC port whose PHY never becomes ready
URL   : https://patchwork.freedesktop.org/series/180764/
State : success

== Summary ==

CI Bug Log - changes from xe-6314-7564712b474768644ae158b3379cfab6ab376e0e_BAT -> xe-pw-180764v1_BAT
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

  * Linux: xe-6314-7564712b474768644ae158b3379cfab6ab376e0e -> xe-pw-180764v1

  IGT_9229: 9229
  xe-6314-7564712b474768644ae158b3379cfab6ab376e0e: 7564712b474768644ae158b3379cfab6ab376e0e
  xe-pw-180764v1: 180764v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180764v1/index.html

--===============9024311274440907338==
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
<tr><td><b>Series:</b></td><td>drm/i915/tc: Ignore a legacy TC port whose PHY never becomes ready</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180764/">https://patchwork.freedesktop.org/series/180764/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180764v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180764v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6314-7564712b474768644ae158b3379cfab6ab376e0e_BAT -&gt; xe-pw-180764v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 13)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6314-7564712b474768644ae158b3379cfab6ab376e0e -&gt; xe-pw-180764v1</li>
</ul>
<p>IGT_9229: 9229<br />
  xe-6314-7564712b474768644ae158b3379cfab6ab376e0e: 7564712b474768644ae158b3379cfab6ab376e0e<br />
  xe-pw-180764v1: 180764v1</p>

</body>
</html>

--===============9024311274440907338==--
