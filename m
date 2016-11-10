Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4qjO-0005nz-VZ
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2016 09:53:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52663)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joonas.lahtinen@linux.intel.com>) id 1c4pfv-0002od-7F
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:45:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joonas.lahtinen@linux.intel.com>) id 1c4pfq-0005p9-7d
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:45:55 -0500
Received: from mga01.intel.com ([192.55.52.88]:50005)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <joonas.lahtinen@linux.intel.com>)
	id 1c4pfp-0005oc-Uz
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:45:50 -0500
Received: from orsmga002.jf.intel.com ([10.7.209.21])
	by fmsmga101.fm.intel.com with ESMTP; 10 Nov 2016 05:45:43 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.31,619,1473145200"; 
   d="scan'208";a="2353984"
Received: from jlahtine-desk.ger.corp.intel.com ([10.252.26.164])
	by orsmga002.jf.intel.com with ESMTP; 10 Nov 2016 05:45:42 -0800
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: grub-devel@gnu.org
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 1/2] .gitignore: Add grub-core/build-grub-module-verifier
Date: Thu, 10 Nov 2016 15:45:38 +0200
Message-Id: <1478785539-2919-1-git-send-email-joonas.lahtinen@linux.intel.com>
X-Mailer: git-send-email 2.7.4
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.88
X-Mailman-Approved-At: Thu, 10 Nov 2016 09:53:34 -0500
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
X-List-Received-Date: Thu, 10 Nov 2016 13:45:56 -0000

Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
---
 .gitignore | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.gitignore b/.gitignore
index 18ab8e8..32f634c 100644
--- a/.gitignore
+++ b/.gitignore
@@ -246,3 +246,5 @@ build-aux/test-driver
 /garbage-gen
 /garbage-gen.exe
 /grub-fs-tester
+grub-core/build-grub-module-verifier
+
-- 
2.7.4


