Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gS0Jt-0005D7-Df
	for mharc-grub-devel@gnu.org; Wed, 28 Nov 2018 08:56:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37666)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1gS0Jl-00057h-V0
	for grub-devel@gnu.org; Wed, 28 Nov 2018 08:55:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1gS0Jk-0001lT-OZ
	for grub-devel@gnu.org; Wed, 28 Nov 2018 08:55:53 -0500
Received: from mx2.suse.de ([195.135.220.15]:59032 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jgross@suse.com>) id 1gS0Jk-0001LW-Fl
	for grub-devel@gnu.org; Wed, 28 Nov 2018 08:55:52 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id F33BAB0C8;
	Wed, 28 Nov 2018 13:55:36 +0000 (UTC)
From: Juergen Gross <jgross@suse.com>
To: grub-devel@gnu.org
Cc: xen-devel@lists.xen.org, phcoder@gmail.com, daniel.kiper@oracle.com,
	roger.pau@citrix.com, hans@knorrie.org, Juergen Gross <jgross@suse.com>
Subject: [PATCH v6 16/20] grub-module-verifier: Ignore all_video for xenpvh
Date: Wed, 28 Nov 2018 14:55:26 +0100
Message-Id: <20181128135530.32545-17-jgross@suse.com>
X-Mailer: git-send-email 2.16.4
In-Reply-To: <20181128135530.32545-1-jgross@suse.com>
References: <20181128135530.32545-1-jgross@suse.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Nov 2018 13:55:57 -0000

From: Hans van Kranenburg <hans@knorrie.org>

This solves the build failing with "Error: no symbol table and no
.moddeps section"

Also see:
- 6371e9c10433578bb236a8284ddb9ce9e201eb59
- https://savannah.gnu.org/bugs/?49012

Signed-off-by: Hans van Kranenburg <hans@knorrie.org>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
V2: new patch
Signed-off-by: Juergen Gross <jgross@suse.com>
---
 util/grub-module-verifier.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/util/grub-module-verifier.c b/util/grub-module-verifier.c
index 03ba1ab43..979999cb9 100644
--- a/util/grub-module-verifier.c
+++ b/util/grub-module-verifier.c
@@ -129,6 +129,7 @@ struct platform_whitelist {
 
 static struct platform_whitelist whitelists[] = {
   {"i386", "xen", (const char *[]) {"all_video", 0}},
+  {"i386", "xen_pvh", (const char *[]) {"all_video", 0}},
   {"x86_64", "xen", (const char *[]) {"all_video", 0}},
   {"sparc64", "ieee1275", (const char *[]) {"all_video", 0}},
 
-- 
2.16.4


