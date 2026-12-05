Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5CD606A322
	for <intel-xe@archiver.kernel.org>; Sat,  5 Dec 2026 00:50:13 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E39F113223;
	Sat,  5 Dec 2026 00:50:13 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6756D10ED0D;
 Sat,  5 Dec 2026 00:50:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_PCI=3A_Resource_release_f?=
 =?utf-8?q?ixes_and_improvements_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Sat, 05 Dec 2026 00:50:12 -0000
Message-ID: <179643181241.45455.6350237625634951446@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261205003957.3304-1-ilpo.jarvinen@linux.intel.com>
In-Reply-To: <20261205003957.3304-1-ilpo.jarvinen@linux.intel.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: PCI: Resource release fixes and improvements (rev2)
URL   : https://patchwork.freedesktop.org/series/180184/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
3009867cd31863246e4afc138520a7a8bd37bb11
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 9cfac7ccc4e681f264f033381f1b442bb3879bb0
Author: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Date:   Sat Dec 5 02:39:51 2026 +0200

    PCI: Release only PCI resources when releasing a resource tree
    
    pci_bridge_release_resources() and the BAR resize rollback release
    everything underneath a bridge window using release_child_resources().
    Releasing children does not differentiate between PCI resources and
    other resources, such as regions requested by a driver, so resources
    that are in use can be ripped out. Unlike with pci_release_resource(),
    IORESOURCE_UNSET is not set for the released resources, and the resource
    core logs them only as "release child resource %pR", which gives no hint
    of the PCI device they belong to.
    
    Add pci_release_resource_tree() that releases a PCI resource and,
    recursively, the resources of the devices on the subordinate bus that
    reside underneath it. The resources of the devices behind a transparent
    bridge may also reside directly in the window above the bridge. Walk the
    PCI hierarchy to find those resources and compare their number with the
    number of children in the resource tree. If anything else resides
    underneath, such as a region requested by a driver or the BARs of
    enabled VFs, fail without releasing anything. Also fail if any of the
    resources is IORESOURCE_PCI_FIXED, as it cannot follow the window should
    the window move. Hold resource_lock across the check and the release so
    that no resource can be requested in between.
    
    Update each released resource with pci_resource_post_release(), which
    also logs the release with the PCI device and the resource name.
    
    Use pci_release_resource_tree() in pci_bridge_release_resources() and in
    the BAR resize rollback. All saved resources were released once before
    the BAR resize, so releasing them in the rollback is not expected to
    fail. Warn and skip restoring a resource if it does.
    
    Fixes: 5009b46025ac ("PCI: add pci_bridge_release_resources and pci_bus_release_bridge_resources")
    Link: https://lore.kernel.org/linux-pci/20260727193714.598562-1-anthony.pighin@nokia.com/
    Reported-by: Anthony Pighin <anthony.pighin@nokia.com>
    Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
+ /mt/dim checkpatch 5a3f33f625394c8c075d93226cc6d71c25985615 drm-intel
fe6302df2b90 PCI: Release all resources before restoring them in BAR resize rollback
c4974eb9c8c6 PCI: Set new BAR Size only after releasing the BARs for BAR resize
7fe519449acd PCI: Abort BAR resize only if saving the resized BAR fails
12b259ff95f7 PCI: Consistently use Header Type to detect bridge headers
e81926ae61c1 resource: Check that the resource is in the tree when releasing it
6c503d4853eb resource, kunit: Add test for releasing a resource not in the tree
cfbc204217bb resource: Add release_leaf_resource()
c96ff202d77e resource, kunit: Add test for release_leaf_resource()
163d684546ee PCI: Do not release resources with children in pci_release_resource()
66c8dba4129f resource: Rename next_resource() and for_each_resource()
-:41: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_p' - possible side-effects?
#41: FILE: kernel/resource.c:89:
+#define resource_tree_for_each(_root, _p, _skip_children)			\
 	for (typeof(_root) __root = (_root), __p = _p = __root->child;	\
+	     __p && _p; _p = resource_tree_next(_p, _skip_children, __root))

total: 0 errors, 0 warnings, 1 checks, 69 lines checked
d318e0a312d4 resource: Make resource_lock and resource tree traversal available
-:53: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_p' - possible side-effects?
#53: FILE: include/linux/ioport.h:261:
+#define resource_tree_for_each(_root, _p, _skip_children)			\
+	for (typeof(_root) __root = (_root), __p = _p = __root->child;	\
+	     __p && _p; _p = resource_tree_next(_p, _skip_children, __root))

total: 0 errors, 0 warnings, 1 checks, 74 lines checked
03f8d3299cc7 resource: Add release_resource_locked()
d1a4e0238b6c PCI: Split pci_resource_post_release() out of pci_release_resource()
5b9ef4e46e6e PCI: Add iterators for devices and resources in bus windows
-:91: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'bus' - possible side-effects?
#91: FILE: drivers/pci/pci.h:559:
+#define pci_bus_for_each_window_dev(bus, dev)				\
+	for (dev = pci_bus_next_window_dev(bus, NULL); dev;		\
+	     dev = pci_bus_next_window_dev(bus, dev))

-:91: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'dev' - possible side-effects?
#91: FILE: drivers/pci/pci.h:559:
+#define pci_bus_for_each_window_dev(bus, dev)				\
+	for (dev = pci_bus_next_window_dev(bus, NULL); dev;		\
+	     dev = pci_bus_next_window_dev(bus, dev))

-:99: ERROR:COMPLEX_MACRO: Macros with complex values should be enclosed in parentheses
#99: FILE: drivers/pci/pci.h:567:
+#define pci_bus_for_each_window_resource(bus, win, dev, res)		\
+	pci_bus_for_each_window_dev(bus, dev)				\
+		pci_dev_for_each_resource(dev, res)			\
+			for_each_if((res)->parent == (win))

BUT SEE:

   do {} while (0) advice is over-stated in a few situations:

   The more obvious case is macros, like MODULE_PARM_DESC, invoked at
   file-scope, where C disallows code (it must be in functions).  See
   $exceptions if you have one to add by name.

   More troublesome is declarative macros used at top of new scope,
   like DECLARE_PER_CPU.  These might just compile with a do-while-0
   wrapper, but would be incorrect.  Most of these are handled by
   detecting struct,union,etc declaration primitives in $exceptions.

   Theres also macros called inside an if (block), which "return" an
   expression.  These cannot do-while, and need a ({}) wrapper.

   Enjoy this qualification while we work to improve our heuristics.

-:99: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'dev' - possible side-effects?
#99: FILE: drivers/pci/pci.h:567:
+#define pci_bus_for_each_window_resource(bus, win, dev, res)		\
+	pci_bus_for_each_window_dev(bus, dev)				\
+		pci_dev_for_each_resource(dev, res)			\
+			for_each_if((res)->parent == (win))

-:99: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'res' - possible side-effects?
#99: FILE: drivers/pci/pci.h:567:
+#define pci_bus_for_each_window_resource(bus, win, dev, res)		\
+	pci_bus_for_each_window_dev(bus, dev)				\
+		pci_dev_for_each_resource(dev, res)			\
+			for_each_if((res)->parent == (win))

total: 1 errors, 0 warnings, 4 checks, 73 lines checked
1c4cfdd9cfe5 PCI: Keep the range of fixed resources when releasing them
9cfac7ccc4e6 PCI: Release only PCI resources when releasing a resource tree
-:41: WARNING:BAD_REPORTED_BY_LINK: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
#41: 
Reported-by: Anthony Pighin <anthony.pighin@nokia.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>

total: 0 errors, 1 warnings, 0 checks, 150 lines checked


