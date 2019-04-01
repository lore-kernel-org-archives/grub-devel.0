Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hAwoE-00052O-OX
	for mharc-grub-devel@gnu.org; Mon, 01 Apr 2019 09:17:07 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47940)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <milo@xiaomi-vm.localdomain>) id 1hAtQA-0001Hd-A4
	for grub-devel@gnu.org; Mon, 01 Apr 2019 05:40:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <milo@xiaomi-vm.localdomain>) id 1hAtQ7-00056c-9u
	for grub-devel@gnu.org; Mon, 01 Apr 2019 05:40:01 -0400
Received: from [124.204.49.82] (port=18676 helo=xiaomi-vm.localdomain)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <milo@xiaomi-vm.localdomain>) id 1hAtQ5-00054i-CA
	for grub-devel@gnu.org; Mon, 01 Apr 2019 05:39:59 -0400
Received: by xiaomi-vm.localdomain (Postfix, from userid 1000)
	id 999C6607A1F0; Mon,  1 Apr 2019 05:31:59 -0400 (EDT)
From: Milo Wenxiang Niu <niuwenxiang@gxos.com.cn>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?=E2=80=98Milo=20Wenxiang=20Niu?= <niuwenxiang@gxos.com.cn>
Subject: [PATCH] 	Optimization calculation expression of Macro
Date: Mon,  1 Apr 2019 05:31:07 -0400
Message-Id: <1554111067-57611-1-git-send-email-niuwenxiang@gxos.com.cn>
X-Mailer: git-send-email 1.8.3.1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 124.204.49.82
X-Mailman-Approved-At: Mon, 01 Apr 2019 09:17:03 -0400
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
X-List-Received-Date: Mon, 01 Apr 2019 09:40:04 -0000

From: =E2=80=98Milo Wenxiang Niu <niuwenxiang@gxos.com.cn>

	    * include/grub/kernel.h: <FOR_MODULES(var)>:
			optimization expression that caculate next var.
---
 include/grub/kernel.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/grub/kernel.h b/include/grub/kernel.h
index 133a37c..fee7f66 100644
--- a/include/grub/kernel.h
+++ b/include/grub/kernel.h
@@ -104,7 +104,7 @@ extern grub_addr_t EXPORT_VAR (grub_modbase);
   var && (grub_addr_t) var \
     < (grub_modbase + (((struct grub_module_info *) grub_modbase)->size)=
);    \
   var =3D (struct grub_module_header *)					\
-    (((grub_uint32_t *) var) + ((((struct grub_module_header *) var)->si=
ze + sizeof (grub_addr_t) - 1) / sizeof (grub_addr_t)) * (sizeof (grub_ad=
dr_t) / sizeof (grub_uint32_t))))
+	(((grub_uint32_t *) var) + (((struct grub_module_header *) var)->size +=
 sizeof (grub_addr_t) -1) / sizeof (grub_uint32_t)))
=20
 grub_addr_t grub_modules_get_end (void);
=20
--=20
1.8.3.1


