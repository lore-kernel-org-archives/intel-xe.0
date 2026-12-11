Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AE5606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:57 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38AB7112998;
	Fri, 11 Dec 2026 07:20:57 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B982B112998;
 Fri, 11 Dec 2026 07:20:55 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============0507626088890752663=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/i915/display=3A_Set_con?=
 =?utf-8?q?n=5Fstate_crtc_during_sanitize_encoder_disable?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Ankit Nautiyal" <ankit.k.nautiyal@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 11 Dec 2026 07:20:55 -0000
Message-ID: <179697365574.6704.14631672445973487047@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211055303.2030126-1-ankit.k.nautiyal@intel.com>
In-Reply-To: <20261211055303.2030126-1-ankit.k.nautiyal@intel.com>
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

--===============0507626088890752663==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/display: Set conn_state crtc during sanitize encoder disable
URL   : https://patchwork.freedesktop.org/series/181209/
State : success

== Summary ==

CI Bug Log - changes from xe-6345-e965c13f328b4d144fe035bf7e0c4ad52955de38_BAT -> xe-pw-181209v1_BAT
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

  * Linux: xe-6345-e965c13f328b4d144fe035bf7e0c4ad52955de38 -> xe-pw-181209v1

  IGT_9235: 9235
  xe-6345-e965c13f328b4d144fe035bf7e0c4ad52955de38: e965c13f328b4d144fe035bf7e0c4ad52955de38
  xe-pw-181209v1: 181209v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181209v1/index.html

--===============0507626088890752663==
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
<tr><td><b>Series:</b></td><td>drm/i915/display: Set conn_state crtc during sanitize encoder disable</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181209/">https://patchwork.freedesktop.org/series/181209/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181209v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181209v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6345-e965c13f328b4d144fe035bf7e0c4ad52955de38_BAT -&gt; xe-pw-181209v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6345-e965c13f328b4d144fe035bf7e0c4ad52955de38 -&gt; xe-pw-181209v1</li>
</ul>
<p>IGT_9235: 9235<br />
  xe-6345-e965c13f328b4d144fe035bf7e0c4ad52955de38: e965c13f328b4d144fe035bf7e0c4ad52955de38<br />
  xe-pw-181209v1: 181209v1</p>

</body>
</html>

--===============0507626088890752663==--
