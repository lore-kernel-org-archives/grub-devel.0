Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7eVQ-0003Sx-U1
	for mharc-grub-devel@gnu.org; Thu, 04 Feb 2021 08:17:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39644)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l7eVK-0003Ru-LY
 for grub-devel@gnu.org; Thu, 04 Feb 2021 08:17:05 -0500
Received: from mout.gmx.net ([212.227.15.18]:40703)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l7eVA-0005du-Ee
 for grub-devel@gnu.org; Thu, 04 Feb 2021 08:17:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1612444602;
 bh=h6buVFkfbZbiKT21L5sIDXzytKU1Mj2hQ8RcLSOu3YQ=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:In-Reply-To:References;
 b=SsarQC9M6F95dSjE9MGg3dnF0QesUMCnaqZ7XZ2euB4ncFEv2b3isfOEl06HJQ3DR
 QzEnMYpJL/QOmFGYx9a62O2S2mBU7ilq5GLPi/mXLgk+Lev8a01i0eiCOEfjcspkMF
 c8muOW4hTxNCuoLt+cmbL1FB0z/Chlod4erzdHsA=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from localhost.localdomain ([62.143.246.89]) by mail.gmx.net
 (mrgmx004 [212.227.17.184]) with ESMTPSA (Nemesis) id
 1M6llE-1l1b1A1rt0-008Hpt; Thu, 04 Feb 2021 14:16:42 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif@nuviainc.com>, Grant Likely <grant.likely@arm.com>,
 grub-devel@gnu.org, Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH 1/2] efi: EFI Device Tree Fixup Protocol
Date: Thu,  4 Feb 2021 14:15:57 +0100
Message-Id: <20210204131558.1048-2-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.30.0
In-Reply-To: <20210204131558.1048-1-xypron.glpk@gmx.de>
References: <20210204131558.1048-1-xypron.glpk@gmx.de>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:c0jc2EKfj1JTOtWoDOqOG5NGC2Rq8qRFenJ7WkAZFEo2+2Fj7qt
 GlP+RU+ysXndTiAVebpY2mTRaqlwsR0PjvHnPPOzUyusTI+Uwd9pWTc/rjo35vp1Ds0Naym
 PkNndw/I2yKCIqcevMI/X+GrL+Beb5GnMlYlujisHf+py8AQVYO2QjoAdoL2hw04qIe3qF8
 X14mdNuXFg9r14NT7Uf1g==
X-UI-Out-Filterresults: notjunk:1;V03:K0:4lRD/AUQQ7Y=:IempG2krt7B49xiYs6fm7a
 quUKrT6tmG1OUcdWbH8cnLArb7Mpj4/8LzZF4ZLVcXyx/RtiGGvOm26AKhbbcJVRZ1wVyxZq3
 fWjYEYQJiB7h8vBkUxrU3YCIefnZ95QjR4q6+QW6DzVCZepikux0c090tuSJAZibkYUhm6VZc
 vPiQAkS8qukXPprJxlytRkcczaPE6eqLMTAB8rtVFktncRQpm2O6mPfmwtsU+izJ9+kZVSvj0
 WzFxq1PGyZT0OrtG2g+5F4TSkY0hfz2epZXsCEIF/LvjjzOPubopvdlFO/TAvss+J58toBKRQ
 BOltGwuhBONnd9ofDDH28Sq4L530S5hvexxVe9D1qb6D3Nqdzw0NUV1/O1fuIbRXI903XIXp2
 zwnrCNdi+irtwi3Mp9RJv1gKtO/fYR5WIOLqugOjld2q0JWPIdhONYCg1xKbMROXwsEWqoadY
 56eEadD3zAaZ3m6JLCUhbyx4m6gg82hJ8D2GwP63b/rNIqxIJAPCuZMwCxpa3SLM+BEFe4Bf9
 fJH94OkutZLCZ5fBgbVbIWdO6Rcmi+04f8Az45nZybV/6Q8+Xtz2e75gtiZyrwMRmpe6APeuc
 ZZIwlWV0LXT+ub3eDeMcu/7anZ7ml+GYywPFFkEE+4eYvpVofLuckNlBGVIZvDs6d/hP1mqTM
 M+KgR6d0TlauVvQ/DXpDA6PNwJaiS1do8iEL4sUvl6gn/vEbCbQi7aZhXPl5eARMGgnSXk1DI
 czp3YkOD1Ah0kypG7UBG+ewvah9OiKOtbP0TkOgvXzEy2G+7yYFJupc4NwhFwrqVitBP5xVrt
 SruZM7+CFfe+JEAeLFXtUQ+87VBnQllmYRLIuhCiRuUb3M67puP0VWRI/0rykPeOWwnAdcYm+
 voayLlKsOP+jS1AHvEEA==
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_LOW=-0.7,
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
X-List-Received-Date: Thu, 04 Feb 2021 13:17:06 -0000

Device-trees are used to convey information about hardware to the operatin=
g
system. Some of the properties are only known at boot time. (One example o=
f
such a property is the number of the boot hart on RISC-V systems.) Therefo=
re
the firmware applies fix-ups to the original device-tree. Some nodes and
properties are added or altered.

When using GRUB's device-tree command the same fix-ups have to be applied.
The EFI Device Tree Fixup Protocol allows to pass the loaded device tree
to the firmware for this purpose.

The protocol can

* add nodes and update properties
* reserve memory according to the /reserved-memory node and the memory
  reservation block
* install the device-tree as configuration table

With the patch GRUB checks if the protocol is installed and invokes it if
available.

Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
=2D--
 grub-core/loader/efi/fdt.c | 35 ++++++++++++++++++++++++++++++++++-
 include/grub/efi/api.h     | 22 ++++++++++++++++++++++
 2 files changed, 56 insertions(+), 1 deletion(-)

diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
index 57ee81686..58e95eb05 100644
=2D-- a/grub-core/loader/efi/fdt.c
+++ b/grub-core/loader/efi/fdt.c
@@ -29,6 +29,7 @@

 static void *loaded_fdt;
 static void *fdt;
+static grub_efi_guid_t dt_fixup_guid =3D GRUB_EFI_DT_FIXUP_PROTOCOL_GUID;

 #define FDT_ADDR_CELLS_STRING "#address-cells"
 #define FDT_SIZE_CELLS_STRING "#size-cells"
@@ -36,6 +37,38 @@ static void *fdt;
                              sizeof (FDT_ADDR_CELLS_STRING) + \
                              sizeof (FDT_SIZE_CELLS_STRING))

+static void *grub_fdt_fixup (void)
+{
+  grub_efi_dt_fixup_t *dt_fixup_prot;
+  grub_efi_uintn_t size =3D 0;
+  grub_efi_status_t status;
+  void *fixup_fdt;
+
+  dt_fixup_prot =3D grub_efi_locate_protocol (&dt_fixup_guid, 0);
+  if (! dt_fixup_prot)
+    return loaded_fdt;
+
+  grub_dprintf ("linux", "EFI_DT_FIXUP_PROTOCOL available\n");
+
+  status =3D efi_call_4 (dt_fixup_prot->fixup, dt_fixup_prot, loaded_fdt,=
 &size,
+		       GRUB_EFI_DT_APPLY_FIXUPS | GRUB_EFI_DT_RESERVE_MEMORY);
+  if (status !=3D GRUB_EFI_BUFFER_TOO_SMALL)
+    return loaded_fdt;
+
+  fixup_fdt =3D grub_realloc (loaded_fdt, size);
+  if (!fixup_fdt)
+    return loaded_fdt;
+  loaded_fdt =3D fixup_fdt;
+
+  status =3D efi_call_4 (dt_fixup_prot->fixup, dt_fixup_prot, loaded_fdt,=
 &size,
+		       GRUB_EFI_DT_APPLY_FIXUPS | GRUB_EFI_DT_RESERVE_MEMORY);
+
+  if (status =3D=3D GRUB_EFI_SUCCESS)
+    grub_dprintf ("linux", "Device tree fixed up via EFI_DT_FIXUP_PROTOCO=
L\n");
+
+  return loaded_fdt;
+}
+
 void *
 grub_fdt_load (grub_size_t additional_size)
 {
@@ -49,7 +82,7 @@ grub_fdt_load (grub_size_t additional_size)
     }

   if (loaded_fdt)
-    raw_fdt =3D loaded_fdt;
+    raw_fdt =3D grub_fdt_fixup();
   else
     raw_fdt =3D grub_efi_get_firmware_fdt();

diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index 34109861a..8101df0df 100644
=2D-- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -334,6 +334,11 @@
     { 0x83, 0x0b, 0xd9, 0x15, 0x2c, 0x69, 0xaa, 0xe0 } \
   }

+#define GRUB_EFI_DT_FIXUP_PROTOCOL_GUID \
+  { 0xe617d64c, 0xfe08, 0x46da, \
+    { 0xf4, 0xdc, 0xbb, 0xd5, 0x87, 0x0c, 0x73, 0x00 } \
+  }
+
 #define GRUB_EFI_VENDOR_APPLE_GUID \
   { 0x2B0585EB, 0xD8B8, 0x49A9,	\
     { 0x8B, 0x8C, 0xE2, 0x1B, 0x01, 0xAE, 0xF2, 0xB7 } \
@@ -1641,6 +1646,13 @@ enum
     GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST =3D 0x10,
   };

+enum
+  {
+    GRUB_EFI_DT_APPLY_FIXUPS		=3D 0x01,
+    GRUB_EFI_DT_RESERVE_MEMORY		=3D 0x02,
+    GRUB_EFI_EFI_DT_INSTALL_TABLE	=3D 0x04,
+  };
+
 struct grub_efi_simple_network
 {
   grub_uint64_t revision;
@@ -1704,6 +1716,16 @@ struct grub_efi_block_io
 };
 typedef struct grub_efi_block_io grub_efi_block_io_t;

+struct grub_efi_dt_fixup
+{
+  grub_efi_uint64_t revision;
+  grub_efi_status_t (*fixup) (struct grub_efi_dt_fixup *this,
+			      void *fdt,
+			      grub_efi_uintn_t *buffer_size,
+			      grub_uint32_t flags);
+};
+typedef struct grub_efi_dt_fixup grub_efi_dt_fixup_t;
+
 struct grub_efi_shim_lock_protocol
 {
   grub_efi_status_t (*verify) (void *buffer, grub_uint32_t size);
=2D-
2.30.0


