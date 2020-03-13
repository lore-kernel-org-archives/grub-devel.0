Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCplB-0001EV-OW
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 15:14:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40123)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jCpl9-0001D5-Rd
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:14:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jCpl8-0005Y7-P6
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:14:15 -0400
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:21823
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jCpl8-0005Wr-Le
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:14:14 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1584126854;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=z2UA2YpGSj0gmfNMISdNxoavNXHxkBTuK7XHou+qPLg=;
 b=VNCAfKOb7fp4gg+k2yT3sinPCQxirWvgTFn0h5fvn60ddRdjmKXazKm/dHiAHuy2olomOq
 s3PrA8/lKuEksqxpBTz/4KuVzi9e0ynxvaoY+Se9qlHPZeMQN/7iP8aKTnzt/0OIv7rO5r
 ACaGstANBT/eNg6iZ2ZAlFKMvRXC3p8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-410-xTUHMl_rM2G0yx16I71mHw-1; Fri, 13 Mar 2020 15:14:12 -0400
X-MC-Unique: xTUHMl_rM2G0yx16I71mHw-1
Received: by mail-wr1-f71.google.com with SMTP id u12so2315921wrw.10
 for <grub-devel@gnu.org>; Fri, 13 Mar 2020 12:14:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=AAg4z6Acdn+ENhpe1yT3bdPsXZTKlz1WH01cfhPBuv4=;
 b=ZIBJgBlQr+bPhCRaJIwObGtaJyfZnyq+10ekyoOZobI/3vYMFJTZ9ElBeDTrV2Hd8m
 fGEufxyx4s/ZfwSojYP74RKewTNuSVc29afK4NukqxN9yo3Ms7StDiADuAGN066uLamx
 V1pW1yCGqaYoUtnDMG2+aGiQAG+8/lyPonOGPxmLBRzYozK+xnrFNARYhJYfttggTtW4
 m1CA1GLe6HMfWzavbeL2YVrIGWVZBcSMMbHGishbJL2HjhlHToMxNeTugyNUOFxJZgEz
 cyyJ+PhsIcZqF32usB1K7PfjA/wYTVIlVL17wmv+sAX2F/Boj+zjk/9amOXFoCQDTT4r
 L+BQ==
X-Gm-Message-State: ANhLgQ13EVCIrPh2nakb+ymje9+IfAX+UYfX75Yqule6EcyvL33nNEPj
 TNKUF6Rm8vWII28EDWqdTsLcqj37RlnbwrR6/CCef6giIa/D+zXJHR6KypZw4vqA3oaYhrrIvM0
 TqTcO58f89h0=
X-Received: by 2002:adf:a505:: with SMTP id i5mr18047869wrb.33.1584126851217; 
 Fri, 13 Mar 2020 12:14:11 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vucTOn/VlDKiOarI8DFZ6EwqTCgV7r2ZwDaC0j4al6vo26BdkGb3LuNcZez4Hxz4voa4lsxWw==
X-Received: by 2002:adf:a505:: with SMTP id i5mr18047852wrb.33.1584126851015; 
 Fri, 13 Mar 2020 12:14:11 -0700 (PDT)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 s2sm17396153wmj.15.2020.03.13.12.14.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Mar 2020 12:14:10 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Hans de Goede <hdegoede@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 05/10] efi/console: Implement getkeystatus() support
Date: Fri, 13 Mar 2020 20:14:05 +0100
Message-Id: <20200313191405.827005-1-javierm@redhat.com>
X-Mailer: git-send-email 2.24.1
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.120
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
X-List-Received-Date: Fri, 13 Mar 2020 19:14:17 -0000

From: Hans de Goede <hdegoede@redhat.com>

Implement getkeystatus() support.

Note that if a non-modifier key gets pressed and repeated calls to
getkeystatus() are made then it will return the modifier status at the
time of the non-modifier key, until that key-press gets consumed by a
getkey() call.

This is a side-effect of how the EFI simple-text-input protocol works
and cannot be avoided.

Signed-off-by: Hans de Goede <hdegoede@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

---

 grub-core/term/efi/console.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/grub-core/term/efi/console.c b/grub-core/term/efi/console.c
index 11f85e84790..0e909c30ae1 100644
--- a/grub-core/term/efi/console.c
+++ b/grub-core/term/efi/console.c
@@ -293,6 +293,39 @@ grub_console_getkey_ex(struct grub_term_input *term)
   return key;
 }
=20
+static int
+grub_console_getkeystatus(struct grub_term_input *term)
+{
+  grub_efi_key_data_t key_data;
+  grub_efi_uint32_t kss;
+  int key, mods =3D 0;
+
+  if (grub_efi_is_finished)
+    return 0;
+
+  if (grub_console_read_key_stroke (term->data, &key_data, &key, 0))
+    return 0;
+
+  kss =3D key_data.key_state.key_shift_state;
+  if (kss & GRUB_EFI_SHIFT_STATE_VALID)
+    {
+      if (kss & GRUB_EFI_LEFT_SHIFT_PRESSED)
+        mods |=3D GRUB_TERM_STATUS_LSHIFT;
+      if (kss & GRUB_EFI_RIGHT_SHIFT_PRESSED)
+        mods |=3D GRUB_TERM_STATUS_RSHIFT;
+      if (kss & GRUB_EFI_LEFT_ALT_PRESSED)
+        mods |=3D GRUB_TERM_STATUS_LALT;
+      if (kss & GRUB_EFI_RIGHT_ALT_PRESSED)
+        mods |=3D GRUB_TERM_STATUS_RALT;
+      if (kss & GRUB_EFI_LEFT_CONTROL_PRESSED)
+        mods |=3D GRUB_TERM_STATUS_LCTRL;
+      if (kss & GRUB_EFI_RIGHT_CONTROL_PRESSED)
+        mods |=3D GRUB_TERM_STATUS_RCTRL;
+    }
+
+  return mods;
+}
+
 static grub_err_t
 grub_efi_console_input_init (struct grub_term_input *term)
 {
@@ -402,6 +435,7 @@ static struct grub_term_input grub_console_term_input =
=3D
   {
     .name =3D "console",
     .getkey =3D grub_console_getkey,
+    .getkeystatus =3D grub_console_getkeystatus,
     .init =3D grub_efi_console_input_init,
   };
=20
--=20
2.24.1


