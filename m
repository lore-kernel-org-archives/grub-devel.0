Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iQ7py-0001F6-Db
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2019 06:37:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42698)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iQ7pt-0000r3-I6
 for grub-devel@gnu.org; Thu, 31 Oct 2019 06:37:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iQ7pr-0003YS-Q4
 for grub-devel@gnu.org; Thu, 31 Oct 2019 06:37:48 -0400
Received: from mx1.redhat.com ([209.132.183.28]:38056)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iQ7pr-0003T5-Hw
 for grub-devel@gnu.org; Thu, 31 Oct 2019 06:37:47 -0400
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 1903383F3B
 for <grub-devel@gnu.org>; Thu, 31 Oct 2019 10:37:46 +0000 (UTC)
Received: by mail-wm1-f69.google.com with SMTP id t203so2230381wmt.7
 for <grub-devel@gnu.org>; Thu, 31 Oct 2019 03:37:46 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=UDbb5OFNxJLvPPw/pvraEYehasBI0NFpaCSnOt+PLjA=;
 b=LbEG+Fis49NAxQ90HphOu32uqCESHm5YeAvyeQLwc8S2dK/ChgbHt9X0wjYSBx0z5b
 CWkP57LaPySRp5QIHuOla1OLoYUYGAmCq09mkYLk79MrZxpz49KKuaepSXbAJgxn3Vn+
 bl2XQSWgll4EINUE788/1uh4eQCTyJFg+io7A3/hunsJtc0ZeMIoYsmEOlHmfABNndXy
 NGL2FMCIBLHZ/kwpg+NZw2adPp2dOQOgiYdAp1RSG8uvQEJog2gt5oGnSgwcQJk6Dm5W
 W1KMF7CmhwvkOrBzgq5MSyQxMeuJAzCQ6tBArkRyfoA7PaymgErmxf9Q4liE9ETZ2HX5
 ADZw==
X-Gm-Message-State: APjAAAXoYZDjJBr+jNMJwPYYiLJkdypvrNDNar7bn6JGzonEF++6vX/E
 qtSKkKgfcjN5o38vmh5LHi50PVjdqGwYXudSR0WvGhRRLYw72Yj2SEMiowbyIFGUiTdHq8vnm5b
 bFDb5hVnYpuA=
X-Received: by 2002:a5d:6b0e:: with SMTP id v14mr4773798wrw.280.1572518264545; 
 Thu, 31 Oct 2019 03:37:44 -0700 (PDT)
X-Google-Smtp-Source: APXvYqzuVyUBHVpzcvQY6b1y8sNTxMATaTnQ5VY5VvTR6LnmMgLuG9pKlhsoFgLGgxUJ2BgqjyMfsA==
X-Received: by 2002:a5d:6b0e:: with SMTP id v14mr4773782wrw.280.1572518264363; 
 Thu, 31 Oct 2019 03:37:44 -0700 (PDT)
Received: from minerva.redhat.com ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id d11sm390727wrn.28.2019.10.31.03.37.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Oct 2019 03:37:43 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Mark Salter <msalter@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH] arm64: make sure fdt has #address-cells and #size-cells
 properties
Date: Thu, 31 Oct 2019 11:37:40 +0100
Message-Id: <20191031103740.5400-1-javierm@redhat.com>
X-Mailer: git-send-email 2.21.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.132.183.28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 31 Oct 2019 10:37:53 -0000

From: Mark Salter <msalter@redhat.com>

Recent upstream changes to kexec-tools relies on #address-cells
and #size-cells properties in the FDT. If grub2 needs to create
a chosen node, it is likely because firmware did not provide one.
In that case, set #address-cells and #size-cells properties to
make sure they exist.

Signed-off-by: Mark Salter <msalter@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 grub-core/loader/arm64/linux.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git grub-core/loader/arm64/linux.c grub-core/loader/arm64/linux.c
index ef3e9f9444c..24d73732d89 100644
--- grub-core/loader/arm64/linux.c
+++ grub-core/loader/arm64/linux.c
@@ -78,7 +78,21 @@ finalize_params_linux (void)
=20
   node =3D grub_fdt_find_subnode (fdt, 0, "chosen");
   if (node < 0)
-    node =3D grub_fdt_add_subnode (fdt, 0, "chosen");
+    {
+      /*
+       * If we have to create a chosen node, Make sure we
+       * have #address-cells and #size-cells properties.
+       */
+      retval =3D grub_fdt_set_prop32(fdt, 0, "#address-cells", 2);
+      if (retval)
+        goto failure;
+
+      retval =3D grub_fdt_set_prop32(fdt, 0, "#size-cells", 2);
+      if (retval)
+        goto failure;
+
+      node =3D grub_fdt_add_subnode (fdt, 0, "chosen");
+    }
=20
   if (node < 1)
     goto failure;
--=20
2.21.0


