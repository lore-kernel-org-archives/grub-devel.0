Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l5Vlb-00004y-NE
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2021 10:33:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57058)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l5VlZ-0008WS-QA
 for grub-devel@gnu.org; Fri, 29 Jan 2021 10:32:57 -0500
Received: from mout.gmx.net ([212.227.15.18]:41067)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l5VlX-0005Ev-Rh
 for grub-devel@gnu.org; Fri, 29 Jan 2021 10:32:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1611934368;
 bh=l3J5a0IwbKZe8W+z+f1AMvdjm5JgW/tpiXvi0vU5dIU=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date;
 b=Sbxg842MPTpRhCJ41++svMLwcgjoMcSRlnCVFvYr8e1cIvztbOaa/JNPE3XWxPOBP
 fDrgpBBuAznj5Lwft23xHhsRh/EqyDLr9o88yuTfIUJhaE+5iocVC4zEQUsJeMbCMH
 I8nLKgiqoiaIvlA2kIRsh+AtitXozvJKfC77sIi8=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from localhost.localdomain ([62.143.246.89]) by mail.gmx.net
 (mrgmx004 [212.227.17.184]) with ESMTPSA (Nemesis) id
 1MfpSl-1lcvlW4By5-00gIyZ; Fri, 29 Jan 2021 16:32:48 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif@nuviainc.com>, grub-devel@gnu.org,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [RESEND PATCH 1/1] efi: device-tree must be in EfiACPIReclaimMemory
Date: Fri, 29 Jan 2021 16:32:29 +0100
Message-Id: <20210129153229.843-1-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.29.2
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:jAoYouBnDHB9XJI+cFnFiLzOCWfU1QABf8FJwrfPjcpoEF1DUxz
 iir9Sb0g1BkAubi8mHUb68xcA9WcNOuE/kukXXohaMKPEydvwrKdh2kcn2Osty0GlNzax55
 9pW2OflPc76lFCAFVjAnAtfFU+tUlGBObCA8FjJQsydfP9L+e2cw2RAI0WKW545FIIQYSwh
 7bEtXXz6CKBgJLyNrDvVA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:m9rGw06Cx0A=:yl/AYdoaRZ1ix7Jgi1n+cG
 JdAYz/EkKYkN9uPyRUnK6IdY0FSskAy65mHDQQr1SywM5ykrT1kM2jRCjLcFbbQFtOW1OfHQH
 X0IXY2Ex/xm4iqg1Q/ImpKCynvD3iBR4bZxQYBdGL0Imvnq0l0fUbIGambnJDryQzrFE3hsmf
 iUwlAFihTCsotgDVLz00+MGrG6P/L62M/NLgLGpxt13XQpzFRem2P0bMbWR+m1arSQVHMPLzb
 NmMMM1+h1DX28UygX63eGjeUQcIBPUTVKt1jWQOgdLFbcfr4Ay9aSQ/Bl9ZUtqLtqixW8j88U
 1guCvZf1242z8+VliyoUiqmCNqWgbNCtGZL1olZj9k7M1B/sNUigPAQfHYBphqwNtBwavk6nd
 e03dRzg/hxieTnV9+XUcAmd48acAQlEQgtAFETcrCqjY7p2BuMT5u3wDCT24BWeJobUCZuHD/
 LHz1fQ/18Dlay3zls/DPS3De3045r/fr0aHBIcPstegnaC/y1c2oadpAvrgmzDDYLb/fGPKwr
 HqlSaHDFfj4jamRWS/MOCuE7DiGYcBfP8T7/5BdOkfad/CAgmETu0nwO62KefNl/fHQ/4HL4t
 +eH+YP0OHbDn7OTcL3Vt0FJ3zk1u4wxBrhUbiIL/VDkvnJQY5miBjYcOBrt6Rh/PsQo+zOAxq
 BPxR8/2Ux4bDDzt/kE53qzo4cu1akh32W4ofKjQyaHpQmrS53ycdOA+dyh0FABdjWq/etQt+i
 o72/tBKt4yYcuPy3CmlnA/nGNvCY0hHSc5goE0KJneF2hFbl2tEjPm1DHb9CBpXGergBrmS/a
 P5f1b/cXXmL8Y3V8AA9xJ5BUz6Maxqfq/UXKOddTIcG96yeqa36GhgGKCTgrc8KiBnm5WNqZY
 exjbRPEUelHDSTc+270w==
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Fri, 29 Jan 2021 15:32:58 -0000

According to the Embedded Base Boot Requirements (EBBR) specification the
device-tree passed to Linux as a configuration table must reside in
EfiACPIReclaimMemory.

Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
=2D--
Resend due to Leif's changed email address
=2D--
 grub-core/loader/efi/fdt.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
index ee9c5592c..57ee81686 100644
=2D-- a/grub-core/loader/efi/fdt.c
+++ b/grub-core/loader/efi/fdt.c
@@ -25,6 +25,7 @@
 #include <grub/efi/efi.h>
 #include <grub/efi/fdtload.h>
 #include <grub/efi/memory.h>
+#include <grub/cpu/efi/memory.h>

 static void *loaded_fdt;
 static void *fdt;
@@ -60,7 +61,10 @@ grub_fdt_load (grub_size_t additional_size)
   size +=3D additional_size;

   grub_dprintf ("linux", "allocating %d bytes for fdt\n", size);
-  fdt =3D grub_efi_allocate_any_pages (GRUB_EFI_BYTES_TO_PAGES (size));
+  fdt =3D grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,
+				      GRUB_EFI_BYTES_TO_PAGES (size),
+				      GRUB_EFI_ALLOCATE_MAX_ADDRESS,
+				      GRUB_EFI_ACPI_RECLAIM_MEMORY);
   if (!fdt)
     return NULL;

=2D-
2.29.2


