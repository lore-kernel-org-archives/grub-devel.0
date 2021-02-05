Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7wx7-0007FR-2p
	for mharc-grub-devel@gnu.org; Fri, 05 Feb 2021 03:58:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57116)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1l7wx4-0007FD-Nx
 for grub-devel@gnu.org; Fri, 05 Feb 2021 03:58:54 -0500
Received: from mout.gmx.net ([212.227.15.18]:34503)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1l7wx2-0006yH-5q
 for grub-devel@gnu.org; Fri, 05 Feb 2021 03:58:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1612515530;
 bh=wkApJrHhQGeWxs1+sNrpJCC3u15oVx8OX25ryLoGdaI=;
 h=X-UI-Sender-Class:To:From:Subject:Date;
 b=kSpdCKyKU/YI3HmVhOzRNmn1UH86iDieV36oUojSykGQkXkxOAx6ZTmNMhGAjdz1H
 cFrBXG3t6JZnU9MSPOwDgCLMWGqIdbNhToUZ0BQMnFiocI6NaIzUovzwgj7G+AOQy9
 zTX+sWHDpR5eZXRVWqVoq37qEW4mRxr2f5fVRTzw=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [172.30.9.8] ([131.228.32.168]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MMofW-1lOWOk0QBo-00IjOW for
 <grub-devel@gnu.org>; Fri, 05 Feb 2021 09:58:50 +0100
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Michael Lawnick <ml.lawnick@gmx.de>
Subject: [PATCH v2 1/2] efi: SPI NOR flash support
Message-ID: <dbb0132e-54d1-f1ca-4d42-fbf81d8e9c86@gmx.de>
Date: Fri, 5 Feb 2021 09:58:49 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:NJnnIhN3Pbolc6zBA8q8gfj3Sg5lzZBcP0o5fJ+0HCtEiaTAAAF
 PE0nDeU93WXp0IWAO18NXrsyrVDKfiYdpiqIB4wyRKTkitTyaBGANCKnOZMlEuLZPkSka+U
 5SLVAX46X7dJF4gmVhPT/w2qjvHHywF0oV98a5vXHGIS2UouMcXt6dPBYVo2tHEYMfE2Zix
 mvTejchW26Pa0z0HbBWMg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:kbGBbYoTP5w=:/vgWVQiRtlPCq9Hq4GIR86
 p6Oktt5UJeVfqkKIeWso4T4CHsTMebqStviEdtLez4oMm/kFkrUUa2kAU7tv/XkbJ+H+FrONa
 53JjsqSqMYaL+VKcUekWW1PoSuc8gLUzmUGCBMrETRvaAsSE4E8/TkrbKyEJkWnJAslIjJSLQ
 K5nsWQ42PUTurGVPijZaIe5bd0k2D4NQkWNtvUogY+vXBf1utcALl46r9Z45lMMkzi7dSrbPs
 4jz7ld2s8pcDq3iH1Zfh20TaGqDdYjxA7BSoaM9lNc6RtW28pZXZurjAtJs5Eum0hO0D9B2Zw
 un8OE5mV2IgquGLAWXO5OE7VGk+5UOJyWal7+fIKHZkBCfjwM10HHF+0bTJKqxyJRAyZCSE6A
 edtoXAFE9r+JepMd+W6VW82npZRtPD9giIFDCU9l0Nlo2z6PQ2SlFezK5br+LAitqaG/NTqok
 9GKex+MKCB2pYO98Nmx6vaFrfROgagjrFuhKwN4B1qiCA1a/4tq7ypuOaa/2AR6lkUw8iZkF2
 i1/zQcJWHDMXdEPWsEa3TZ8m2GsVYmHnDxC5ytoji3jH3EjdrB7tFGWmHr5LZW7UvUEGymJP6
 5WEiB1cH/QMofXa1jKS0yHdbOpzziLto50Jm8YKh1gw30pjGfURmxiJZFoOEaFhqcR7ppAueX
 8xv31u7hmTPf0KSSD6AoNOR8hewmflkgzzYrl2W1wGMnbKdZoWhsIyfvXBZMbTUZe+22g4bSO
 PkqODPbMsbdiBN1c/SrzykC/94NRmx/yuK/D6H3AnfzmbQW50/MFzNO1Uj2Y327JVlTDcZKjx
 QhI3f+qlKi/qgADZM+ZMThdUocQB0Jy8z0ZCmdkYw44qWhgkz/jKvom+vG3P/4d75FcJIxcmV
 U9fVogqYaGbq7wjZI9Jw==
Received-SPF: pass client-ip=212.227.15.18; envelope-from=ml.lawnick@gmx.de;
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
X-List-Received-Date: Fri, 05 Feb 2021 08:58:55 -0000

Add EFI SPI NOR driver

Use UEFI interface for accessing SPI NOR flashes.
If supported the implementation of UEFI boot software abstracts
away all those ugly H/W details like SPI controller or protocol.
Provided functions:
grub_efi_spi_nor_
	init
	erase
	write
	read
	flash_size
	flash_id
	erase_block_size

This driver might be used for further abstraction to a common
(SPI) flash interface.

Signed-off-by: Michael Lawnick <michael.lawnick@nokia.com>
=2D--
[Patch v2 1/2] : fix flaw in EFI header, wrong sequence of methods.
=2D--
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 68b9e9f68..4d775e5f6 100644
=2D-- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -446,7 +446,7 @@ image =3D {
    i386_pc =3D boot/i386/pc/boot.S;

    cppflags =3D '-DHYBRID_BOOT=3D1';
-
+
    i386_pc_ldflags =3D '$(TARGET_IMG_LDFLAGS)';
    i386_pc_ldflags =3D '$(TARGET_IMG_BASE_LDOPT),0x7C00';

@@ -656,6 +656,12 @@ module =3D {
    enable =3D i386_multiboot;
  };

+module =3D {
+  name =3D efi_spi_nor;
+  common =3D bus/spi/efi_spi_nor.c;
+  enable =3D efi;
+};
+
  module =3D {
    name =3D nativedisk;
    common =3D commands/nativedisk.c;
diff --git a/grub-core/bus/spi/efi_spi_nor.c
b/grub-core/bus/spi/efi_spi_nor.c
new file mode 100644
index 000000000..0e073b436
=2D-- /dev/null
+++ b/grub-core/bus/spi/efi_spi_nor.c
@@ -0,0 +1,298 @@
+/*  efi_spi_nor.c  - Give access to SPI NOR flash through UEFI interface.
+ *  Copyright 2021 Nokia
+ *  Licensed under the GNU General Public License v3.0 only
+ *  SPDX-License-Identifier: GPL-3.0-only
+ *
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2008  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+#include <grub/command.h>
+#include <grub/misc.h>
+#include <grub/mm.h>
+#include <grub/types.h>
+#include <grub/efi/api.h>
+#include <grub/efi/efi.h>
+#include <grub/efi/efi_spi_nor.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+#define EFI_SPI_NOR_FLASH_PROTOCOL_GUID \
+	{ 0xb57ec3fe, 0xf833, 0x4ba6, \
+		{0x85, 0x78, 0x2a, 0x7d, 0x6a, 0x87, 0x44, 0x4b} \
+	}
+
+#define EFI_FLASHID_LEN 3
+
+struct efi_spi_nor_flash_protocol {
+	struct spi_nor	*spi_peripheral;
+	grub_efi_uint32_t	flash_size;
+	grub_efi_uint8_t	device_id[EFI_FLASHID_LEN];
+	grub_efi_uint32_t	erase_block_size;
+
+	grub_efi_status_t (* get_flash_id)(struct efi_spi_nor_flash_protocol
*this,
+					     grub_uint8_t *buffer);
+	grub_efi_status_t (* read_data)(struct efi_spi_nor_flash_protocol *this,
+					  grub_uint32_t offset, grub_uint32_t len, grub_uint8_t *data);
+	grub_efi_status_t (* lf_read_data)(struct efi_spi_nor_flash_protocol
*this,
+					     grub_uint32_t offset, grub_uint32_t len, grub_uint8_t *data);
+	grub_efi_status_t (* read_status)(struct efi_spi_nor_flash_protocol *thi=
s,
+					    grub_uint32_t num_bytes, grub_uint8_t *status);
+	grub_efi_status_t (* write_status)(struct efi_spi_nor_flash_protocol
*this,
+					     grub_uint32_t num_bytes, grub_uint8_t *status);
+	grub_efi_status_t (* write_data)(struct efi_spi_nor_flash_protocol *this=
,
+					   grub_uint32_t offset, grub_uint32_t len, grub_uint8_t *data);
+	grub_efi_status_t (* erase_blocks)(struct efi_spi_nor_flash_protocol
*this,
+					     grub_uint32_t offset, grub_uint32_t blk_count);
+};
+
+/* grub_efi_spi_nor_init - initialize access to SPI NOR flash device
+ *
+ * Search pool of SPI NOR flash devices known to underlying EFI bootware.
+ * Use <flash_id> and <instance> to filter out devices.
+ *
+ * IN: flash_id     - optional, pointer to max 3 bytes
(EFI_FLASHID_LEN) to match against
+ *                    SPI flash JEDEC ID, use NULL if no filtering.
+ * IN: num_id_bytes - number of bytes in flash_id. Maximum 3 bytes
+ *                    are used for comparison.
+ * IN: instance     - number of device occurances to skip
+ *
+ * returns : pointer to flash device or NULL on failure
+ */
+void *
+grub_efi_spi_nor_init(grub_uint8_t *flash_id, grub_uint32_t
num_id_bytes, grub_uint32_t instance)
+{
+	grub_efi_guid_t efi_guid_spi_nor_flash_protocol =3D
EFI_SPI_NOR_FLASH_PROTOCOL_GUID;
+	grub_efi_status_t ret;
+	grub_efi_uintn_t num_handles;
+	grub_efi_handle_t *handles;
+	grub_uint8_t found_id[EFI_FLASHID_LEN];
+	grub_uint32_t idx, match_cnt=3D0;
+	struct efi_spi_nor_flash_protocol *spi_nor;
+
+	handles =3D grub_efi_locate_handle(GRUB_EFI_BY_PROTOCOL,
+				&efi_guid_spi_nor_flash_protocol, 0,
+				&num_handles);
+	grub_boot_time("found %ld SPI NOR flash devices\n", num_handles);
+
+	if ((num_handles =3D=3D 0) || (num_handles < instance + 1))
+		return NULL;
+
+	for (idx =3D 0; idx < num_handles; idx++) {
+		spi_nor =3D grub_efi_open_protocol(handles[idx],
+						&efi_guid_spi_nor_flash_protocol,
+						GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);
+		if (! spi_nor) {
+			grub_error(GRUB_ERR_UNKNOWN_DEVICE, "Failed to open device protocol\n"=
);
+			grub_free(handles);
+			return NULL;
+		}
+
+		ret =3D spi_nor->get_flash_id(spi_nor, found_id);
+		if (ret !=3D GRUB_EFI_SUCCESS) {
+			grub_error(GRUB_ERR_READ_ERROR, "Failed to read flash_id\n");
+			grub_free(handles);
+			return NULL;
+		}
+
+		/* if caller requests filtering by id */
+		if (flash_id !=3D NULL) {
+			grub_uint32_t id;
+
+			if (num_id_bytes > EFI_FLASHID_LEN)
+				num_id_bytes =3D EFI_FLASHID_LEN;
+
+			for (id =3D 0; id < num_id_bytes; id++)
+				if (flash_id[id] !=3D found_id[id])
+					break;
+
+			if (id !=3D num_id_bytes)
+				continue;
+		}
+
+		if (match_cnt < instance) {
+			match_cnt++;
+			continue;
+		}
+
+		grub_boot_time("Found flash with ID 0x%02x 0x%02x 0x%02x\n",
+						found_id[0], found_id[1], found_id[2]);
+
+		grub_free(handles);
+		return spi_nor;
+	}
+
+	grub_free(handles);
+	return NULL;
+}
+
+/* grub_efi_spi_nor_flash_size - get memory size of SPI NOR flash device
+ *
+ * IN: efi_flash_dev - device identifier returned by grub_efi_spi_nor_ini=
t.
+ *
+ * returns : memory size of flash device or 0 on failure
+ */
+grub_uint32_t
+grub_efi_spi_nor_flash_size(void *efi_flash_dev)
+{
+	struct efi_spi_nor_flash_protocol *spi_nor =3D efi_flash_dev;
+
+	if (spi_nor =3D=3D NULL)
+		return 0;
+
+	return spi_nor->flash_size;
+}
+
+/* grub_efi_spi_nor_device_id - get three byte JEDEC ID of SPI NOR
flash device
+ *
+ * IN: efi_flash_dev - device identifier returned by grub_efi_spi_nor_ini=
t.
+ *
+ * returns : three byte JEDEC ID as a uint32 or 0 on failure
+ */
+grub_uint32_t
+grub_efi_spi_nor_device_id(void *efi_flash_dev)
+{
+	struct efi_spi_nor_flash_protocol *spi_nor =3D efi_flash_dev;
+	grub_uint32_t devId =3D 0;
+	grub_efi_status_t ret;
+	grub_uint8_t device_id[3];
+	int i;
+
+	if (spi_nor =3D=3D NULL)
+		return 0;
+
+	ret =3D spi_nor->get_flash_id(spi_nor, device_id);
+	if (ret !=3D GRUB_EFI_SUCCESS)
+		return 0;
+
+	for(i=3D0; i<3;i++)
+		devId =3D (devId<<8) + device_id[i];
+
+	return devId;
+}
+
+/* grub_efi_spi_nor_erase_block_size - get erase block size of SPI NOR
flash device
+ *
+ * Parameters for calls to grub_efi_spi_nor_erase() need to be erase
block size
+ * aligned.
+ *
+ * IN: efi_flash_dev - device identifier returned by grub_efi_spi_nor_ini=
t.
+ *
+ * returns : size of erase block of flash device or 0 on failure
+ */
+grub_uint32_t
+grub_efi_spi_nor_erase_block_size(void *efi_flash_dev)
+{
+	struct efi_spi_nor_flash_protocol *spi_nor =3D efi_flash_dev;
+
+	if (spi_nor =3D=3D NULL)
+		return 0;
+
+	return spi_nor->erase_block_size;
+}
+
+/* grub_efi_spi_nor_read - read from SPI NOR flash device
+ *
+ * IN:  efi_flash_dev - device identifier returned by
grub_efi_spi_nor_init.
+ * OUT: buffer        - pointer to an preallocated buffer of min. bytes
size
+ * IN:  offset        - starting point where to start to read from
+ * IN:  bytes         - number of bytes to read from flash and write to
buffer
+ *
+ * returns : GRUB_EFI_SUCCESS if all ok
+ *           GRUB_EFI_INVALID_PARAMETER if an argument is bad
+ *
+ */
+grub_err_t
+grub_efi_spi_nor_read(void *efi_flash_dev, grub_uint8_t *buffer,
grub_uint32_t offset, grub_uint32_t bytes)
+{
+	struct efi_spi_nor_flash_protocol *spi_nor =3D efi_flash_dev;
+	grub_efi_status_t ret;
+
+	if (spi_nor =3D=3D NULL || buffer =3D=3D NULL)
+		return GRUB_ERR_BAD_ARGUMENT;
+
+	ret =3D (spi_nor->read_data(spi_nor, offset, bytes, buffer));
+	if (ret !=3D GRUB_EFI_SUCCESS)
+		return grub_error(GRUB_ERR_READ_ERROR, "Failed to read data @0x%x\n",
offset);
+
+	return GRUB_ERR_NONE;
+}
+
+/* grub_efi_spi_nor_write - write to SPI NOR flash device
+ *
+ * IN: efi_flash_dev - device identifier returned by grub_efi_spi_nor_ini=
t.
+ * IN: buffer        - pointer to buffer containig min. bytes size data
to write
+ * IN: offset        - starting point where to start to write to
+ * IN: bytes         - number of bytes to write to buffer
+ *
+ * returns : GRUB_EFI_SUCCESS if all ok
+ *           GRUB_EFI_INVALID_PARAMETER if an argument is bad
+ *
+ */
+grub_err_t
+grub_efi_spi_nor_write(void *efi_flash_dev, grub_uint8_t *buffer,
grub_uint32_t offset, grub_uint32_t bytes)
+{
+	struct efi_spi_nor_flash_protocol *spi_nor =3D efi_flash_dev;
+	grub_efi_status_t ret;
+
+	if (spi_nor =3D=3D NULL || buffer =3D=3D NULL)
+		return GRUB_ERR_BAD_ARGUMENT;
+
+	ret =3D (spi_nor->write_data(spi_nor, offset, bytes, buffer));
+	if (ret !=3D GRUB_EFI_SUCCESS)
+		return grub_error(GRUB_ERR_WRITE_ERROR, "Failed to write data
@0x%x\n", offset);
+
+	return GRUB_ERR_NONE;
+}
+
+/* grub_efi_spi_nor_erase - erase sectors on SPI NOR flash device
+ *
+ * Parameters offset and bytes need to be erase sector aligned, i.e.
+ * multiples of the size returned by function
grub_efi_spi_nor_erase_block_size()
+ *
+ * IN: efi_flash_dev - device identifier returned by grub_efi_spi_nor_ini=
t.
+ * IN: offset        - offset of first sector to erase
+ * IN: bytes         - length of region to erase
+ *
+ * returns : GRUB_EFI_SUCCESS if all ok
+ *           GRUB_EFI_INVALID_PARAMETER if an argument is bad
+ *
+ */
+grub_err_t
+grub_efi_spi_nor_erase(void *efi_flash_dev, grub_uint32_t offset,
grub_uint32_t bytes)
+{
+	struct efi_spi_nor_flash_protocol *spi_nor =3D efi_flash_dev;
+	grub_efi_status_t ret;
+	grub_uint32_t sect_sz;
+	grub_uint32_t sect_mask;
+
+	if (spi_nor =3D=3D NULL || bytes =3D=3D 0)
+		return GRUB_ERR_BAD_ARGUMENT;
+
+	sect_sz =3D grub_efi_spi_nor_erase_block_size(spi_nor);
+	sect_mask =3D sect_sz - 1;
+	if ((offset & sect_mask) !=3D 0)
+		return grub_error(GRUB_ERR_BAD_ARGUMENT, "SPI NOR erase offset not at
sector boundary");
+
+	if (((offset + bytes) & sect_mask) !=3D 0)
+		return grub_error(GRUB_ERR_BAD_ARGUMENT, "SPI NOR erase end not at
sector boundary");
+
+	ret =3D spi_nor->erase_blocks(spi_nor, offset, (bytes-1) / sect_sz + 1);
+
+	if (ret !=3D GRUB_EFI_SUCCESS)
+		return grub_error(GRUB_ERR_WRITE_ERROR, "SPI NOR erase operation
failed");
+
+	return GRUB_ERR_NONE;
+}
diff --git a/include/grub/efi/efi_spi_nor.h b/include/grub/efi/efi_spi_nor=
.h
new file mode 100644
index 000000000..d09f0c9b7
=2D-- /dev/null
+++ b/include/grub/efi/efi_spi_nor.h
@@ -0,0 +1,37 @@
+/*  efi_spi_nor.h  - Give access to SPI NOR flash through UEFI interface.
+ *  Copyright 2021 Nokia
+ *  Licensed under the GNU General Public License v3.0 only
+ *  SPDX-License-Identifier: GPL-3.0-only
+ *
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2008  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+#ifndef GRUB_EFI_SPI_NOR_HEADER
+#define GRUB_EFI_SPI_NOR_HEADER
+
+#include <grub/types.h>
+
+void *grub_efi_spi_nor_init(grub_uint8_t *flash_id, grub_uint32_t
num_id_bytes, grub_uint32_t instance);
+
+grub_uint32_t grub_efi_spi_nor_flash_size(void *efi_flash_dev);
+grub_uint32_t grub_efi_spi_nor_device_id(void *efi_flash_dev);
+grub_uint32_t grub_efi_spi_nor_erase_block_size(void *efi_flash_dev);
+
+grub_err_t grub_efi_spi_nor_read(void *efi_flash_dev, grub_uint8_t
*buffer, grub_uint32_t offset, grub_uint32_t bytes);
+grub_err_t grub_efi_spi_nor_write(void *efi_flash_dev, grub_uint8_t
*buffer, grub_uint32_t offset, grub_uint32_t bytes);
+grub_err_t grub_efi_spi_nor_erase(void *efi_flash_dev, grub_uint32_t
offset, grub_uint32_t bytes);
+
+#endif /*GRUB_EFISPINOR*/

