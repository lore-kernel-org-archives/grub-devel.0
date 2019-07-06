Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hjgj4-0001JM-IQ
	for mharc-grub-devel@gnu.org; Sat, 06 Jul 2019 05:11:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50685)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <xypron.glpk@gmx.de>) id 1hjgj1-0001Hq-8F
 for grub-devel@gnu.org; Sat, 06 Jul 2019 05:11:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <xypron.glpk@gmx.de>) id 1hjgj0-0005zl-9X
 for grub-devel@gnu.org; Sat, 06 Jul 2019 05:11:19 -0400
Received: from mout.gmx.net ([212.227.17.22]:56329)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <xypron.glpk@gmx.de>) id 1hjgiz-0005yW-TL
 for grub-devel@gnu.org; Sat, 06 Jul 2019 05:11:18 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1562404267;
 bh=oEYUgk21zdbMtXtmOjuTh4Go9HUkfe9vGouwCqcW4+o=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date;
 b=cUaQo5RX/eiczKfu9INqMMkLifG/yrUlu62y2lL4BMbPhz5IiVM5/xTRf7bnJtlE1
 +6QGqRZhuN8D4gIxiK+ic6OOrVfzq7h4Ml0pMdn5MCvpUwIPQtfYKlkYtYu71okX6Z
 RYBbFbgoAP38Kqpq8KXIsw/3aXF5+u0oJAHNmHSU=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from LT02.fritz.box ([84.118.159.3]) by mail.gmx.com (mrgmx101
 [212.227.17.174]) with ESMTPSA (Nemesis) id 0MF9WR-1hiJ0K21oh-00GJzC; Sat, 06
 Jul 2019 11:11:07 +0200
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH 1/1] lsefisystab: support device tree
Date: Sat,  6 Jul 2019 11:11:02 +0200
Message-Id: <20190706091102.12127-1-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:IVacLXL0pAVnDY0mGUd/w5d492aV4YtlsM7ils9mmKQ6PFi7r8h
 YAvxpVX6XqOLMTxHUyJy+jwTWYCIeFXEvR3dpoolZ+WXw7g1n+gUzCL9pOYIu6vMwxEmqak
 UMN0VFCQnQnhr+Ma7vQbtd4pLAGo122/zvg9rQ4WxfQuVPOGm0HfS14BfFwYfiFUgRtuyZX
 iVb+xxIZUiNz/l+wngf1w==
X-UI-Out-Filterresults: notjunk:1;V03:K0:E6aKnBcNQOA=:KUfPynYWjwKoiJjWgaZfu9
 RM5yKukdLhWuKOpAbPfEOu0sqovBRDDauq9gFT5bDUWPhTlytcEhA1awGSRs+EFhnjcvyJTUo
 yKBX0BxB3tGJiWQUqpVhNe3ZnhzODiCDfh66ksqVFNXvn3D/E27GOj/A0/66eDdOX3mRJHIJj
 g4b3fI7xgoupehrHlEN8ZMAsfoVfjh15KyM04w7QLHqj8HmX4zoeYsSjqE5KmuPzwFGfMjY+g
 SO/zkiD3AwDD/plywNCbGbZcbCpVXSIwoe09hMRyN+MkiLh1G4y1MVT4Fh7+2dsQ0xaxYcA1n
 neGg47HxHDUB2KbCfyfzw57Ep/Y8h0+NLDDmbmmjHdoTYFOyGZl1vruNZVl3hmKzOVV7Tqbwc
 5kPcNa/3Rw5KTo5dFayTtW3vXU5O0UjmLN10Modav75bg5dt+IT0qr0thMcuFdOmHuu7ogNeo
 DctTvxSrAu7qWxzSDR6GlgywiUkHzlnSfq15U7djDFDDv8EHol6S/zlE29RZb+WsKPJFJYy0F
 lBO2unG77fPRba3ZXEmIdt3kT9xP7BNUQv/nG7FcZ4kNLEHXkX2dAAt7n7xXy0i7zo96CqdU9
 8A34Ui+AUuyzdPxvI/pLHP5cHFFSe+hB+aowRwJM4tixqk7fBVpZrKruFfFwQNjykx5wQoaz/
 UeaYQFKBCRVZNsZ1PxltpG3ehS6vqG2c5Cl+KmYYvXTvyLLYai5is5l6krHlaqyB7/NOAuXMd
 h3Lf8VdJkWkU1vDOKDTdf9tDhEnrZO+DxVAWJrUsI3zMc2oECdkFZYLIv1oh8fgWiJgMUVSF9
 kC690o6EDIuSIbpJa/floNzvMMqPx4k2yMWjBvjZmjXa5GJBR+Zm3gtg3xrePtF9kSBQKGm/z
 6rUmMJP5UHLQZMQ1tXJizmZUUfrjC3+OelXsHRtdUWh+rCCHlshqS3MSWeWKolHzCcusxFu1O
 P/ycJv7agMyTli2TlZ3yCK3dSpUJuXv9SV99SPV7MjbxVHk45L6S60FuXdoEcf5uUN/ScLl8Y
 xNSzngyQPjHhOCk1l2tVl8vTTPDSZIrgLOxYu2CjToL+Xzkpjcu7mnj8N4mPt3/QeqwB/ImAn
 ZegHn+Gs8rJmNk=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.22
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
X-List-Received-Date: Sat, 06 Jul 2019 09:11:21 -0000

The device tree may passed by the firmware as UEFI configuration table.

Let lsefisystab display a short text and not only the GUID for the device
tree.

Here is an example output:

grub> lsefisystab
Address: 0xbff694d8
Signature: 5453595320494249 revision: 00020046
Vendor: Das U-Boot, Version=3D20190700
2 tables:
0xbe741000  eb9d2d31-2d88-11d3-9a160090273fc14d   SMBIOS
0x87f00000  b1b621d5-f19c-41a5-830bd9152c69aae0   DEVICE TREE

Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
=2D--
 grub-core/commands/efi/lsefisystab.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/commands/efi/lsefisystab.c b/grub-core/commands/efi=
/lsefisystab.c
index df1030221..97a838541 100644
=2D-- a/grub-core/commands/efi/lsefisystab.c
+++ b/grub-core/commands/efi/lsefisystab.c
@@ -40,6 +40,7 @@ static const struct guid_mapping guid_mappings[] =3D
     { GRUB_EFI_CRC32_GUIDED_SECTION_EXTRACTION_GUID,
       "CRC32 GUIDED SECTION EXTRACTION"},
     { GRUB_EFI_DEBUG_IMAGE_INFO_TABLE_GUID, "DEBUG IMAGE INFO"},
+    { GRUB_EFI_DEVICE_TREE_GUID, "DEVICE TREE"},
     { GRUB_EFI_DXE_SERVICES_TABLE_GUID, "DXE SERVICES"},
     { GRUB_EFI_HCDP_TABLE_GUID, "HCDP"},
     { GRUB_EFI_HOB_LIST_GUID, "HOB LIST"},
=2D-
2.20.1


