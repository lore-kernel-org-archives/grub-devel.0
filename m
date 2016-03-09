Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1adVrf-0003dB-Af
	for mharc-grub-devel@gnu.org; Tue, 08 Mar 2016 23:36:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42565)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1adVrd-0003c7-Ax
	for grub-devel@gnu.org; Tue, 08 Mar 2016 23:36:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1adVrc-0000tg-Fm
	for grub-devel@gnu.org; Tue, 08 Mar 2016 23:36:49 -0500
Received: from mail-qk0-x242.google.com ([2607:f8b0:400d:c09::242]:36342)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1adVrc-0000tY-BU
	for grub-devel@gnu.org; Tue, 08 Mar 2016 23:36:48 -0500
Received: by mail-qk0-x242.google.com with SMTP id e124so1206421qkc.3
	for <grub-devel@gnu.org>; Tue, 08 Mar 2016 20:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:cc:subject:date:message-id:mime-version;
	bh=BtzP75WNJVYR4SNdLMc8iOskFs8djLM3RKK5i/qH/qo=;
	b=X9Hz0dG8G88DBNk6k5S7rADVqyvR52Dns+IArwhuBjMPeKXb1nUus084IIY//t5ku4
	OMDOfzhLDz8UlH7CaKZFMjOlG3HaMUiMl6GayYu4uCPv7ZbI9jq/3I+Ja3SeceEzheC2
	LXBVUCaKtEDoiQqrIeDvfAoAZkOEfxbtGIvtNYQl7LYVB02dyiSmGm/km0Tte72mmvbs
	HPsYpQc7s1JURg7DLf+mGiCmRO8TwqrNMyJuA36W8Ocd/FuYpe2p0M02TB0I26jn2vQa
	8tdm+QE3z1NM/oLQWzi+sejmW9mLzaIYnOIR/aDIl6yoXnOkozTJf2apWUkFszB6lP2e
	5vhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version;
	bh=BtzP75WNJVYR4SNdLMc8iOskFs8djLM3RKK5i/qH/qo=;
	b=OHr8/ioP1n5B5SK5LUa7uUP4OvJAXgx/RmBG5Kf/6kTDBZUWhewE+PYZO2rMaOVTzi
	zndPzu8jjZ5Elwy4fpju080ODS7EXwDvFoz7YYUBMfbzlXGeZ593YztkWgN4EweeltOQ
	JiALY1yblxxUTz1K/2xO9W0XTQTn3rBaPDwl7bgooScxt6NDVMujDPOFAR2gr79Mauj2
	olY+tjhAEOtBRwGqitUanSvn0WOns8iIP0e6cV9RsI8TqyBQyrX8Gpaj276+7qLbkQiq
	lcAjK17sPvHkI2JsT8Tw8pzpj4sQr9DMIcZcvVrYrcZkiyEoalaSSfxSDklOermedAYX
	OhFQ==
X-Gm-Message-State: AD7BkJKtIOjPvKG0mUFLBVuOS7ei7ujYScMzxYEcDj1vI3naC4PNenN0WChOCFVCevdjgw==
X-Received: by 10.55.71.135 with SMTP id u129mr41212232qka.26.1457498207794;
	Tue, 08 Mar 2016 20:36:47 -0800 (PST)
Received: from callisto ([2601:47:4001:be5e:9afe:94ff:fe42:121e])
	by smtp.gmail.com with ESMTPSA id
	a12sm2860673qkj.32.2016.03.08.20.36.46
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 08 Mar 2016 20:36:47 -0800 (PST)
From: David Michael <fedora.dm0@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v6 1/2] Define SMBIOS3 entry point structures for EFI
Date: Tue, 08 Mar 2016 23:36:05 -0500
Message-ID: <87y49suv2i.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::242
Cc: phcoder@gmail.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Mar 2016 04:36:50 -0000

This adds the GUID, and includes it in lsefisystab output.
---

No changes since v5

 grub-core/commands/efi/lsefisystab.c | 1 +
 include/grub/efi/api.h               | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/grub-core/commands/efi/lsefisystab.c b/grub-core/commands/efi/lsefisystab.c
index df10302..7c039c5 100644
--- a/grub-core/commands/efi/lsefisystab.c
+++ b/grub-core/commands/efi/lsefisystab.c
@@ -48,6 +48,7 @@ static const struct guid_mapping guid_mappings[] =
     { GRUB_EFI_MPS_TABLE_GUID, "MPS"},
     { GRUB_EFI_SAL_TABLE_GUID, "SAL"},
     { GRUB_EFI_SMBIOS_TABLE_GUID, "SMBIOS"},
+    { GRUB_EFI_SMBIOS3_TABLE_GUID, "SMBIOS3"},
     { GRUB_EFI_SYSTEM_RESOURCE_TABLE_GUID, "SYSTEM RESOURCE TABLE"},
     { GRUB_EFI_TIANO_CUSTOM_DECOMPRESS_GUID, "TIANO CUSTOM DECOMPRESS"},
     { GRUB_EFI_TSC_FREQUENCY_GUID, "TSC FREQUENCY"},
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index c7c9f0e..356d855 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -314,6 +314,11 @@
     { 0x9a, 0x16, 0x0, 0x90, 0x27, 0x3f, 0xc1, 0x4d } \
   }
 
+#define GRUB_EFI_SMBIOS3_TABLE_GUID	\
+  { 0xf2fd1544, 0x9794, 0x4a2c, \
+    { 0x99, 0x2e, 0xe5, 0xbb, 0xcf, 0x20, 0xe3, 0x94 } \
+  }
+
 #define GRUB_EFI_SAL_TABLE_GUID \
   { 0xeb9d2d32, 0x2d88, 0x11d3, \
       { 0x9a, 0x16, 0x0, 0x90, 0x27, 0x3f, 0xc1, 0x4d } \
-- 
2.5.0


