Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mwaiK-0004aj-TY
	for mharc-grub-devel@gnu.org; Sun, 12 Dec 2021 21:05:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51118)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wangyouwan@uniontech.com>)
 id 1mwaiJ-0004aa-7I
 for grub-devel@gnu.org; Sun, 12 Dec 2021 21:05:15 -0500
Received: from smtpbgau1.qq.com ([54.206.16.166]:35880)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wangyouwan@uniontech.com>)
 id 1mwaiE-0000Zn-Gj
 for grub-devel@gnu.org; Sun, 12 Dec 2021 21:05:13 -0500
X-QQ-mid: bizesmtp36t1639361086teo4x2r6
Received: from localhost.localdomain (unknown [113.57.152.160])
 by esmtp6.qq.com (ESMTP) with 
 id ; Mon, 13 Dec 2021 10:04:41 +0800 (CST)
X-QQ-SSF: 01400000000000B0B000B00A0000000
X-QQ-FEAT: jfdGVjI73+RB1Ew7SwMLJtuM30vQH9OmsnFEDuqo0IKXapCngOIbsC0xFAfZk
 77RBeEC+h7MZQbjyy4PVB7vKAijVruLj6aH7eesShYJo3bdVxqff9ivGhoStsPJvkas+UFa
 gN0B/h5fJmR+d3ilbuZUpfN6hzDeBE5GZo1KRZSuZGvax+OqUzP6niQsAABRL3GSGZRmwNi
 lW/6Fte+tP1djT/xxk318Ip9YzzspaGmGo836jsVnipqny24ihg5cQybXvTKfaTMO0Y8rNm
 RuAOiB1tQX3ggkR6wCnRwnmg2p7d0BHpNSzRPSF6NZ0IDxwYYa0am/2RfQwpxdgjwCMPfvX
 qkrKPb/CpJfRHUuL5hK3yFk+2G4QvH7D/NHO03U
X-QQ-GoodBg: 2
From: ut000745 <wangyouwan@uniontech.com>
To: grub-devel@gnu.org
Cc: ut000745 <wangyouwan@uniontech.com>
Subject: [PATCH] add cpumodelname mod for in grub.cfg to get cpu_mode_name,
 load different versions of the kernel through the path composed of
 names. like this: linux /cpu_mode_name/vmlinuz-5.7.7-amd64-desktop
Date: Mon, 13 Dec 2021 10:04:40 +0800
Message-Id: <20211213020440.22618-1-wangyouwan@uniontech.com>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: bizesmtp:uniontech.com:qybgforeign:qybgforeign1
X-QQ-Bgrelay: 1
Received-SPF: pass client-ip=54.206.16.166;
 envelope-from=wangyouwan@uniontech.com; helo=smtpbgau1.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 13 Dec 2021 02:05:15 -0000

Signed-off-by: ut000745 <wangyouwan@uniontech.com>
---
 grub-core/Makefile.core.def            |  5 +++
 grub-core/commands/i386/cpumodelname.c | 60 ++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 grub-core/commands/i386/cpumodelname.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 8022e1c0a..063a59063 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -2527,3 +2527,8 @@ module = {
   common = commands/i386/wrmsr.c;
   enable = x86;
 };
+module = {
+  name = cpu_model_name;
+  common = commands/i386/cpumodelname.c;
+  enable = x86;
+};
\ No newline at end of file
diff --git a/grub-core/commands/i386/cpumodelname.c b/grub-core/commands/i386/cpumodelname.c
new file mode 100644
index 000000000..dc63be6d0
--- /dev/null
+++ b/grub-core/commands/i386/cpumodelname.c
@@ -0,0 +1,60 @@
+#include <grub/mm.h>
+#include <grub/dl.h>
+#include <grub/env.h>
+#include <grub/command.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+static void
+grub_cpuid_model(unsigned int op, grub_uint32_t *a, grub_uint32_t *b, grub_uint32_t *c, grub_uint32_t *d)
+{
+    __asm__ __volatile__ (".byte 0x53\n\tcpuid\n\t"
+    "movl %%ebx, %%esi\n\t.byte 0x5b"
+    : "=a" (*a),
+    "=S" (*b),
+    "=c" (*c),
+    "=d" (*d)
+    : "a" (op));
+}
+
+static grub_err_t grub_get_model_name(struct grub_command *cmd __attribute__((unused)),
+    int argc __attribute__((unused)),
+    char *argv[] __attribute__((unused))) 
+{
+    char *ret = NULL;
+    grub_uint32_t x86_model_id[12];
+
+    char cpumodelname[6] = {0};
+    const char *list[] = {"Intel","AMD","zhaoxin"};
+    unsigned i;
+
+    grub_cpuid_model(0x80000002, &x86_model_id[0], &x86_model_id[1], &x86_model_id[2], &x86_model_id[3]);
+    grub_cpuid_model(0x80000003, &x86_model_id[4], &x86_model_id[5], &x86_model_id[6], &x86_model_id[7]);
+    grub_cpuid_model(0x80000004, &x86_model_id[8], &x86_model_id[9], &x86_model_id[10], &x86_model_id[11]);
+ 
+    for (i = 0; i < sizeof(list)/sizeof(list[0]); i++)
+    {
+        ret = grub_strstr ((char *)x86_model_id, list[i]);
+        if (ret != NULL)
+        {
+            grub_strncpy(cpumodelname, list[i], grub_strlen(list[i]) + 1);
+            break;
+        }
+    }
+
+    grub_env_set ("cpu_model_name", cpumodelname);
+    grub_env_export("cpu_model_name");
+
+    return 0;
+}
+
+static grub_command_t cmd_cpu_model_name;
+
+GRUB_MOD_INIT(cpu_model_name) {
+    cmd_cpu_model_name = grub_register_command("cpu_model_name", grub_get_model_name,
+        0, "cpu model name");
+}
+
+GRUB_MOD_FINI(cpu_model_name) {
+    grub_unregister_command(cmd_cpu_model_name);
+}
\ No newline at end of file
-- 
2.20.1




