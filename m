Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l5ViC-0007XZ-8i
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2021 10:29:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56536)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l5ViA-0007WL-Oc
 for grub-devel@gnu.org; Fri, 29 Jan 2021 10:29:26 -0500
Received: from mout.gmx.net ([212.227.15.19]:57585)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l5Vi8-0003ju-4Q
 for grub-devel@gnu.org; Fri, 29 Jan 2021 10:29:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1611934155;
 bh=/5KLMfd7hcmWL+/is1CqbpztX+OskQ/oEGQQWmhrdc8=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date;
 b=KeGmHnc4W3nhBjPyrvxcs1G687MR8nKK5lzaOAnDPE70ck/6HI0drgVQKVqPklTU0
 BREsRMXgU6hkWejzOJGnqwy66L79p6M/aGs+gAF/ptFvM/kxPuUXMx0erCuH7GFzsO
 7m81gRXpi+0k7lE0XccNMAARyXGRJGQg3Fg9LlGA=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from localhost.localdomain ([62.143.246.89]) by mail.gmx.net
 (mrgmx005 [212.227.17.184]) with ESMTPSA (Nemesis) id
 1Mv31W-1lwVpr2VcW-00qxEF; Fri, 29 Jan 2021 16:29:15 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH 1/1] efi: device-tree must be in EfiACPIReclaimMemory
Date: Fri, 29 Jan 2021 16:28:53 +0100
Message-Id: <20210129152853.776-1-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.29.2
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:z8h0cANv8vzul0Xh5tNmKxQ3DOFff771fV1KtjjpKqM5Qgjcd33
 HL4lMu81/um5QpN4Dm9+fu3HrqGcJO1mOEuofW3vE07LlvsugY8xxwmKNwmakYxepJXZbaB
 5hq51NnCimy0jtD5fdAxfailjpkbpLTbjM6abkoT6iErTFk47wqqRc3Bh3JcIzmA0h4HR/i
 Zy2GkSKPd69hZnlASsMSw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:LKsk2cfiP9c=:NjDyqAtt6WA1GHf39tAXaI
 crnXeBCjgwuct+QosKevW9reLQ49xsbn2LyJQKRy9L8hpkVu5l/6pHaU5aQgBY5CJ3vTbLSjZ
 IlQOHm0zdOqkK7AtvYRBYYp0da9MzQfbPgPK8JKcnSnmfBuMoeuRUEmwO7jakY9AX3RAP6VP3
 iNuS8xatnqcMrTmnmRJstziSjpcaobke8iPI2cgnUiD1pnjRiuvXuUbFO7WTULFXLUDwptFQK
 egpgHXAK1OsM5aqGwiTmYaced2JYNW3y2BERsQDYXvYDW3Ev4vNnMRNam+XcuWd+waHuJsCB6
 BemXH/5sIbs/vhc/TsYGKr033JHB8lUW9roXb74pmzrTCxPhlOrxMdoi7evFWxDrWsHVxMXiY
 BohM4z6TyHPc6y/ph+A12qzfg4Jaf8jYdIwt46N3MFRm5OlVc4BnCEQZqGfyQ6OZUjzefnuLe
 t/gosv58pSYGQOZxd4CzouC2EXgUWiYm+kHY4hPHv+qx5sZkHqOftdbYKyEQYQZSmMOYRxl1r
 teaeGYtZkzdyqY3itOYBFr1Aj6YvGczElwHLP2MNd1wlQbTsJsZpMdniT04OHipffawPYWiFk
 QKBmKNAZtVRN7M1UP4ApoD09PbQ2KGjEUQuIZOzYvMeRZlwlOG76L667c6OMh5IjkmnDhWjHc
 DJbMGfHLSGvFWp/S8kZ4lKZooW1lXN4y5TYpPZPjCVIi8TXLSd8yeUxJkrWWku7fA0k6PR8Up
 OWfPDBSdhGsouHwlMa+rB9qtNbEhWMDNKmhfXpepxS50CzgusNgDIfB5K265zgk6LgUE1RHED
 a0Ue3Qa2JxC0dIGCIcGcMCLwQg7NeTeesmjoQrEAAn6RKs+hbF3DjgoO2kOAxza+KNe76QLbH
 qraVAltPSC4mNYpopcqA==
Received-SPF: pass client-ip=212.227.15.19; envelope-from=xypron.glpk@gmx.de;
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
X-List-Received-Date: Fri, 29 Jan 2021 15:29:27 -0000

According to the Embedded Base Boot Requirements (EBBR) specification the
device-tree passed to Linux as a configuration table must reside in
EfiACPIReclaimMemory.

Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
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


