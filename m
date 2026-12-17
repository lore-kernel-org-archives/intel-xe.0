Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E32C606A32C
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 17:19:46 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01D0A113265;
	Thu, 17 Dec 2026 17:19:44 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5783113269;
 Thu, 17 Dec 2026 17:19:39 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2840028876423138422=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/i915/psr=3A_Quirk_SU_Y_?=
 =?utf-8?q?granularity_to_8_on_Xiaomi_Book_Pro_14_2026_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "wu qianyou" <qianywu@gmail.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 17:19:39 -0000
Message-ID: <179752797981.23427.16833107518976743672@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217-xiaomi-psr2-su-gran-resend-1-1797493497@gmail.com>
In-Reply-To: <20261217-xiaomi-psr2-su-gran-resend-1-1797493497@gmail.com>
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

--===============2840028876423138422==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/psr: Quirk SU Y granularity to 8 on Xiaomi Book Pro 14 2026 (rev2)
URL   : https://patchwork.freedesktop.org/series/181390/
State : success

== Summary ==

CI Bug Log - changes from xe-6402-a4d433ae70690fdc1be66dd2191e58a45fbfa9fe_BAT -> xe-pw-181390v2_BAT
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

  * Linux: xe-6402-a4d433ae70690fdc1be66dd2191e58a45fbfa9fe -> xe-pw-181390v2

  IGT_9249: 9249
  xe-6402-a4d433ae70690fdc1be66dd2191e58a45fbfa9fe: a4d433ae70690fdc1be66dd2191e58a45fbfa9fe
  xe-pw-181390v2: 181390v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181390v2/index.html

--===============2840028876423138422==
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
<tr><td><b>Series:</b></td><td>drm/i915/psr: Quirk SU Y granularity to 8 on Xiaomi Book Pro 14 2026 (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181390/">https://patchwork.freedesktop.org/series/181390/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181390v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181390v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6402-a4d433ae70690fdc1be66dd2191e58a45fbfa9fe_BAT -&gt; xe-pw-181390v2_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6402-a4d433ae70690fdc1be66dd2191e58a45fbfa9fe -&gt; xe-pw-181390v2</li>
</ul>
<p>IGT_9249: 9249<br />
  xe-6402-a4d433ae70690fdc1be66dd2191e58a45fbfa9fe: a4d433ae70690fdc1be66dd2191e58a45fbfa9fe<br />
  xe-pw-181390v2: 181390v2</p>

</body>
</html>

--===============2840028876423138422==--
