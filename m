Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l5X4J-0004W8-NO
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2021 11:56:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43420)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l5X48-0004UL-7H
 for grub-devel@gnu.org; Fri, 29 Jan 2021 11:56:14 -0500
Received: from mout.gmx.net ([212.227.17.20]:53417)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l5X46-0000bv-6e
 for grub-devel@gnu.org; Fri, 29 Jan 2021 11:56:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1611939364;
 bh=02RKNh6OFnJqPXIc944vuacZ9oII2o2HASXqR1nkJsk=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date;
 b=Jcg6huk5Q7v3ExpmCHO5usegrsf3E2/igmphmmuvVov18hicOZclyWl9tp6Y8r1rU
 mv6FDp+B0fU2X4tK9QY1wvE3aDluqaJz+pYhtdI35G17bRGwzZ1fKYv1l3AuJqYgCw
 JBcms71esWLwOuo8s/okzPawXD6EOSGCIl8hDyFQ=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from localhost.localdomain ([62.143.246.89]) by mail.gmx.net
 (mrgmx105 [212.227.17.174]) with ESMTPSA (Nemesis) id
 1MhlKy-1laS2N3rBg-00dnX6; Fri, 29 Jan 2021 17:56:04 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH 1/1] lsefisystab: short text for EFI_RT_PROPERTIES_TABLE_GUID
Date: Fri, 29 Jan 2021 17:55:51 +0100
Message-Id: <20210129165551.759-1-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.29.2
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:+wiiz/+rgS9vMrTWbzbBlm+HsdU7Y+heQg67VjvFaUjEumqW4RD
 fsjt8o4q+FE5kSdVG9d0U3r7/EPOy0S5cOycSvg8W9eGcecG/hv/zwowYxZgjmoGcmVefV+
 4PDOUzEVYy8eNpOb/uwASdcY3dYWIZ1//C0UO6nskMuF3uYpZLgCzMfk6Z6BcqUHbhs3gUZ
 xln6b65n0fH2yUL1HGNhw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:JfoLvgPMeuk=:CXs8QC7uiBVJBZIoaiHVzQ
 V4fzVp9UsWRrm4fEVg+q4yYL/oKKwWwvIsjD0YdiIVDgZfQPqSzMl/vpb0UaPymq8kkPuI3SC
 ZW4aChg41WVaJg0I4XAMZ23WdUO+dAAw7AQ7pj4G0xP1VajgRT0pMb9FMu5z/RKxp+eaAfX3k
 wSKDaTUCg0DDLMbcEDv8Cp1Msv4PudMztt9qzkNhfWCSrzv5JPWA9Inaurkwm0TolYBZhx5LQ
 uOl986vPWcJCvxvTsYrWcsM+MXLpNfknXDB/tTcW4X5oDqilTLc/j96xpU+6dLh6jIddPEtbW
 5BNuqb2GwBqa0z06bGjXBUp1el+AfrhH72DLk5X2qzuflSOW+9tdgu/545vS/TlU+hqLQ9GbN
 veKdh10Co4s2pzTG7D/NuIZH7wW9ho9sDQtxl8lq63E1j6Yp6NCZhqV119FAyEpUGpF2T+taf
 0QaaDMbhffdYxvgazDGl6q6dVxOnM7JWnaYAlKUwVnAH9sMIQ7eXXffCJtmQLeZL34HC4f1hM
 hpGaAESAlKzAVE41haZxHDBm8K+Ycvx6vNkVkZSWMPNekENL4JiEewJLxYIey9+AFM63Cc2ev
 UTBhHKQEWAhShmAs2DYMxz2O3zzte2MAWIDa9MggG+WwdfhHv+khqZIaU/BEsMafkAJaT++Iu
 uXnK1mk8Gg/s/vMRy5qu7bkHtn6p/aSnXvWl4AZciaS0PjOrGQi8Bg69x4E5btcfVW2PaM5OY
 r28PbUuHwJXNYrLMgh6dCHAo1UOAMBVKWUxzAntwrfHAPapLoeIwUaT01C/3qDvTBzyTyQPPC
 5ahkvefbsVgKq5flj2bL2MxlYNa8wnFHcElFRVGVIXM+q3jF6K2bkFsVtlVPOaFCyOZ6rDC2Y
 Z5Ff+KlWvQOEFAirQ7oQ==
Received-SPF: pass client-ip=212.227.17.20; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 29 Jan 2021 16:56:17 -0000

UEFI specification 2.8 errata B introduced the EFI_RT_PROPERTIES_TABLE
describing the services available at runtime.

The lsefisystab command is used to display installed EFI configuration
tables. Currently it only shows the GUID but not a short text for the new
table.

Provide a short text for the  EFI_RT_PROPERTIES_TABLE_GUID.

Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
=2D--
 grub-core/commands/efi/lsefisystab.c | 1 +
 include/grub/efi/api.h               | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/grub-core/commands/efi/lsefisystab.c b/grub-core/commands/efi=
/lsefisystab.c
index d29188efa..456198e5f 100644
=2D-- a/grub-core/commands/efi/lsefisystab.c
+++ b/grub-core/commands/efi/lsefisystab.c
@@ -47,6 +47,7 @@ static const struct guid_mapping guid_mappings[] =3D
     { GRUB_EFI_LZMA_CUSTOM_DECOMPRESS_GUID, "LZMA CUSTOM DECOMPRESS"},
     { GRUB_EFI_MEMORY_TYPE_INFORMATION_GUID, "MEMORY TYPE INFO"},
     { GRUB_EFI_MPS_TABLE_GUID, "MPS"},
+    { GRUB_EFI_RT_PROPERTIES_TABLE_GUID, "RT PROPERTIES"},
     { GRUB_EFI_SAL_TABLE_GUID, "SAL"},
     { GRUB_EFI_SMBIOS_TABLE_GUID, "SMBIOS"},
     { GRUB_EFI_SMBIOS3_TABLE_GUID, "SMBIOS3"},
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index 39733585b..34109861a 100644
=2D-- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -344,6 +344,11 @@
     { 0xab, 0xb6, 0x3d, 0xd8, 0x10, 0xdd, 0x8b, 0x23 } \
   }

+#define GRUB_EFI_RT_PROPERTIES_TABLE_GUID \
+  { 0xeb66918a, 0x7eef, 0x402a, \
+    { 0x84, 0x2e, 0x93, 0x1d, 0x21, 0xc3, 0x8a, 0xe9 } \
+  }
+
 struct grub_efi_sal_system_table
 {
   grub_uint32_t signature;
=2D-
2.29.2


