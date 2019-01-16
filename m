Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjq1j-0005PP-54
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2019 13:34:59 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50317)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prarit@redhat.com>) id 1gjq1g-0005Mf-H9
	for grub-devel@gnu.org; Wed, 16 Jan 2019 13:34:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prarit@redhat.com>) id 1gjq1f-0001iN-HG
	for grub-devel@gnu.org; Wed, 16 Jan 2019 13:34:56 -0500
Received: from mx1.redhat.com ([209.132.183.28]:51448)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prarit@redhat.com>) id 1gjq1f-0001hp-9C
	for grub-devel@gnu.org; Wed, 16 Jan 2019 13:34:55 -0500
Received: from smtp.corp.redhat.com (int-mx04.intmail.prod.int.phx2.redhat.com
	[10.5.11.14])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id 8CDFDA786E;
	Wed, 16 Jan 2019 18:34:54 +0000 (UTC)
Received: from prarit.bos.redhat.com (prarit-guest.khw1.lab.eng.bos.redhat.com
	[10.16.200.63])
	by smtp.corp.redhat.com (Postfix) with ESMTP id B82AE5DF4D;
	Wed, 16 Jan 2019 18:34:53 +0000 (UTC)
From: Prarit Bhargava <prarit@redhat.com>
To: grub-devel@gnu.org
Cc: Prarit Bhargava <prarit@redhat.com>, mleitner@redhat.com,
	pjones@redhat.com, javierm@redhat.com, aruiz@redhat.com,
	Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2 2/3] grub: Make grub_envblk_iterate() return an int
Date: Wed, 16 Jan 2019 13:34:42 -0500
Message-Id: <20190116183443.14978-3-prarit@redhat.com>
In-Reply-To: <20190116183443.14978-1-prarit@redhat.com>
References: <20190116183443.14978-1-prarit@redhat.com>
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.14
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.30]);
	Wed, 16 Jan 2019 18:34:54 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Wed, 16 Jan 2019 18:34:57 -0000

grub_envblk_iterate() is a void.  Future functions will require the
ability to interpret return codes from the iteration, so
grub_envblk_iterate() should be an int.

The value of 0 returned from the hook functions is overloaded and cannot
be parsed by callers to grub_envblk_iterate() for error handling.  To fix
this add GRUB_ERR_ITERATE_STOP and GRUB_ERR_ITERATE_CONTINUE to the error
returns so the iteration can be stopped and continued respectively.

Make grub_envblk_iterate() return an int.

Signed-off-by: Prarit Bhargava <prarit@redhat.com>
Cc: mleitner@redhat.com
Cc: pjones@redhat.com
Cc: javierm@redhat.com
Cc: aruiz@redhat.com
Cc: Daniel Kiper <dkiper@net-space.pl>
---
 grub-core/commands/loadenv.c |  6 +++---
 grub-core/lib/envblk.c       | 17 ++++++++---------
 include/grub/err.h           |  4 +++-
 include/grub/lib/envblk.h    |  6 +++---
 util/grub-editenv.c          |  2 +-
 5 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/grub-core/commands/loadenv.c b/grub-core/commands/loadenv.c
index 3fd664aac331..1bbae5f7f332 100644
--- a/grub-core/commands/loadenv.c
+++ b/grub-core/commands/loadenv.c
@@ -144,14 +144,14 @@ set_var (const char *name, const char *value, void *whitelist)
   if (! whitelist)
     {
       grub_env_set (name, value);
-      return 0;
+      return GRUB_ERR_ITERATE_CONTINUE;
     }
 
   if (test_whitelist_membership (name,
 				 (const grub_env_whitelist_t *) whitelist))
     grub_env_set (name, value);
 
-  return 0;
+  return GRUB_ERR_ITERATE_CONTINUE;
 }
 
 static grub_err_t
@@ -192,7 +192,7 @@ print_var (const char *name, const char *value,
            void *hook_data __attribute__ ((unused)))
 {
   grub_printf ("%s=%s\n", name, value);
-  return 0;
+  return GRUB_ERR_ITERATE_CONTINUE;
 }
 
 static grub_err_t
diff --git a/grub-core/lib/envblk.c b/grub-core/lib/envblk.c
index 230e0e9d9abe..3e43843c4535 100644
--- a/grub-core/lib/envblk.c
+++ b/grub-core/lib/envblk.c
@@ -223,7 +223,7 @@ grub_envblk_delete (grub_envblk_t envblk, const char *name)
     }
 }
 
-void
+int
 grub_envblk_iterate (grub_envblk_t envblk,
                      void *hook_data,
                      int hook (const char *name, const char *value, void *hook_data))
@@ -247,8 +247,7 @@ grub_envblk_iterate (grub_envblk_t envblk,
           while (p < pend && *p != '=')
             p++;
           if (p == pend)
-            /* Broken.  */
-            return;
+            return GRUB_ERR_OUT_OF_RANGE;
           name_end = p;
 
           p++;
@@ -264,13 +263,11 @@ grub_envblk_iterate (grub_envblk_t envblk,
             }
 
           if (p >= pend)
-            /* Broken.  */
-            return;
+            return GRUB_ERR_OUT_OF_RANGE;
 
           name = grub_malloc (p - name_start + 1);
           if (! name)
-            /* out of memory.  */
-            return;
+            return GRUB_ERR_OUT_OF_MEMORY;
 
           value = name + (value_start - name_start);
 
@@ -288,10 +285,12 @@ grub_envblk_iterate (grub_envblk_t envblk,
 
           ret = hook (name, value, hook_data);
           grub_free (name);
-          if (ret)
-            return;
+          if (ret != GRUB_ERR_ITERATE_CONTINUE)
+            return ret;
         }
 
       p = find_next_line (p, pend);
     }
+
+    return GRUB_ERR_NONE;
 }
diff --git a/include/grub/err.h b/include/grub/err.h
index 1590c688e1d3..75ebb54201e8 100644
--- a/include/grub/err.h
+++ b/include/grub/err.h
@@ -71,7 +71,9 @@ typedef enum
     GRUB_ERR_NET_PACKET_TOO_BIG,
     GRUB_ERR_NET_NO_DOMAIN,
     GRUB_ERR_EOF,
-    GRUB_ERR_BAD_SIGNATURE
+    GRUB_ERR_BAD_SIGNATURE,
+    GRUB_ERR_ITERATE_STOP,
+    GRUB_ERR_ITERATE_CONTINUE
   }
 grub_err_t;
 
diff --git a/include/grub/lib/envblk.h b/include/grub/lib/envblk.h
index c3e655921709..7637791f4228 100644
--- a/include/grub/lib/envblk.h
+++ b/include/grub/lib/envblk.h
@@ -34,9 +34,9 @@ typedef struct grub_envblk *grub_envblk_t;
 grub_envblk_t grub_envblk_open (char *buf, grub_size_t size);
 int grub_envblk_set (grub_envblk_t envblk, const char *name, const char *value);
 void grub_envblk_delete (grub_envblk_t envblk, const char *name);
-void grub_envblk_iterate (grub_envblk_t envblk,
-                          void *hook_data,
-                          int hook (const char *name, const char *value, void *hook_data));
+int grub_envblk_iterate (grub_envblk_t envblk,
+                         void *hook_data,
+                         int hook (const char *name, const char *value, void *hook_data));
 void grub_envblk_close (grub_envblk_t envblk);
 
 static inline char *
diff --git a/util/grub-editenv.c b/util/grub-editenv.c
index 0b6c69b9688c..5f87b09d924a 100644
--- a/util/grub-editenv.c
+++ b/util/grub-editenv.c
@@ -169,7 +169,7 @@ print_var (const char *varname, const char *value,
            void *hook_data __attribute__ ((unused)))
 {
   printf ("%s=%s\n", varname, value);
-  return 0;
+  return GRUB_ERR_ITERATE_CONTINUE;
 }
 
 static void
-- 
2.17.2


