Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCpm6-0001t4-UO
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 15:15:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41414)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jCpm3-0001rz-NH
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:15:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jCpm1-0000Gh-49
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:15:11 -0400
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:27470
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jCpm1-0000Fy-0I
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:15:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1584126908;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=NhfGJzUlbFg4KX+QY0H42DhD9zQsXmSFlf4Ao3BM6c0=;
 b=SnrMTG3/EDwkJ+829Y6vULu7UAPWuaLikQ4oshhz2wTBbWGTO8+9YExBwqxIkX3S5Im1mI
 Owq0zRg2+hFyNphweMh6DOYxDmzYP60DxphlerLB7L4fZmVy+48CA5uvBmOYhGizk9k0No
 jzogC+SD9NV9b0zuIlT3anfzLiPScOo=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-296-S_qaTSyMNLGHU9tHt3H3Tw-1; Fri, 13 Mar 2020 15:15:07 -0400
X-MC-Unique: S_qaTSyMNLGHU9tHt3H3Tw-1
Received: by mail-wr1-f69.google.com with SMTP id x14so4729092wrv.23
 for <grub-devel@gnu.org>; Fri, 13 Mar 2020 12:15:06 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=WIT0n8k+KNgJZys3NP9XjBqQZDlQr8SaBP+rzlyjnZU=;
 b=SZG6o2swbOeEMMhWvEaTz3ohXCzghNRgl6cQ+m2HmrzvCzCfClwGm06iZGZs+IqKwq
 mVSXR/sAyUiZDPYLoo4og8Ly2IulLd0poQtpKJQZbYeizCgcPb89Jjl6Bqz2oN1k+wNS
 8wvDVIR5TM5XPJxi3S9NsSJAfiy8MhzREoD8+Wfa2G3cCUuARL5s0qKSHz5p9Nrvkv1X
 F4uUk+PZN2w/Zl5ztJpO3vZrXCUHfB1PoylpJlvpfKwHARMRRm8i6+vChONBFD7FhzBq
 vrS8aIuR1zylh4fonvZufpMqQ/YX5gSHrYVIgOFKQ6d0SSdwCgM0GnTSHRKbDiB9oawe
 ChWQ==
X-Gm-Message-State: ANhLgQ0P7fSoSn5GUo04DMOtCFlKDA4mIX3MXDqkeGB30j18Tze1huzM
 bWCaLf+RgzyAm/AMk7Rrq0KOUOzar9kKH6iM3czBOQs8KUVNF8Z5+0zXuIdeyUaV/eM99E9+cej
 88HBFBRXc/N0=
X-Received: by 2002:adf:ef81:: with SMTP id d1mr2564222wro.212.1584126905533; 
 Fri, 13 Mar 2020 12:15:05 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vtsyyywni5C7DQsvFLZVwNry0PQtS4PmPRW1QNKL9onK4ecc5jlDvvv5vWwxEz7RX8UJSstEg==
X-Received: by 2002:adf:ef81:: with SMTP id d1mr2564191wro.212.1584126905270; 
 Fri, 13 Mar 2020 12:15:05 -0700 (PDT)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 w16sm47899321wrp.8.2020.03.13.12.15.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Mar 2020 12:15:04 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Hans de Goede <hdegoede@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 07/10] kern/term: Accept ESC,
 F4 and holding SHIFT as user interrupt keys
Date: Fri, 13 Mar 2020 20:15:02 +0100
Message-Id: <20200313191502.827748-1-javierm@redhat.com>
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
X-List-Received-Date: Fri, 13 Mar 2020 19:15:13 -0000

From: Hans de Goede <hdegoede@redhat.com>

On some devices the ESC key is the hotkey to enter the BIOS/EFI setup
screen, making it really hard to time pressing it right. Besides that
ESC is also pretty hard to discover for a user who does not know it
will unhide the menu.

This commit makes F4, which used to be the hotkey to show the Windows
boot menu during boot for a long long time, also interrupt sleeps /
stop the menu countdown.

This solves the ESC gets into the BIOS setup and also somewhat solves
the discoverability issue, but leaves the timing issue unresolved.

This commit fixes the timing issue by also adding support for keeping
SHIFT pressed during boot to stop the menu countdown. This matches
what Ubuntu is doing, which should also help with discoverability.

Signed-off-by: Hans de Goede <hdegoede@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

---

 grub-core/commands/sleep.c |  2 +-
 grub-core/kern/term.c      | 16 ++++++++++++++++
 grub-core/normal/menu.c    |  2 +-
 include/grub/term.h        |  1 +
 4 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/grub-core/commands/sleep.c b/grub-core/commands/sleep.c
index e77e7900fac..a1370b710c9 100644
--- a/grub-core/commands/sleep.c
+++ b/grub-core/commands/sleep.c
@@ -55,7 +55,7 @@ grub_interruptible_millisleep (grub_uint32_t ms)
   start =3D grub_get_time_ms ();
=20
   while (grub_get_time_ms () - start < ms)
-    if (grub_getkey_noblock () =3D=3D GRUB_TERM_ESC)
+    if (grub_key_is_interrupt (grub_getkey_noblock ()))
       return 1;
=20
   return 0;
diff --git a/grub-core/kern/term.c b/grub-core/kern/term.c
index 93bd3378d18..8b6ef0f3e26 100644
--- a/grub-core/kern/term.c
+++ b/grub-core/kern/term.c
@@ -138,6 +138,22 @@ grub_getkeystatus (void)
   return status;
 }
=20
+int
+grub_key_is_interrupt (int key)
+{
+  /* ESC sometimes is the BIOS setup hotkey and may be hard to discover, a=
lso
+     check F4, which was the key to get the Windows bootmenu for a long ti=
me. */
+  if (key =3D=3D GRUB_TERM_ESC || key =3D=3D GRUB_TERM_KEY_F4)
+    return 1;
+
+  /* Pressing keys at the right time during boot is hard to time, also all=
ow
+     interrupting sleeps / the menu countdown by keeping shift pressed. */
+  if (grub_getkeystatus() & (GRUB_TERM_STATUS_LSHIFT|GRUB_TERM_STATUS_RSHI=
FT))
+    return 1;
+
+  return 0;
+}
+
 void
 grub_refresh (void)
 {
diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
index da66ad89180..8397886fa05 100644
--- a/grub-core/normal/menu.c
+++ b/grub-core/normal/menu.c
@@ -623,7 +623,7 @@ run_menu (grub_menu_t menu, int nested, int *auto_boot)
 =09      if (entry >=3D 0)
 =09=09break;
 =09    }
-=09  if (key =3D=3D GRUB_TERM_ESC)
+=09  if (grub_key_is_interrupt (key))
 =09    {
 =09      timeout =3D -1;
 =09      break;
diff --git a/include/grub/term.h b/include/grub/term.h
index 9da03dc751e..3387cb0527c 100644
--- a/include/grub/term.h
+++ b/include/grub/term.h
@@ -330,6 +330,7 @@ void grub_putcode (grub_uint32_t code, struct grub_term=
_output *term);
 int EXPORT_FUNC(grub_getkey) (void);
 int EXPORT_FUNC(grub_getkey_noblock) (void);
 int EXPORT_FUNC(grub_getkeystatus) (void);
+int EXPORT_FUNC(grub_key_is_interrupt) (int key);
 void grub_cls (void);
 void EXPORT_FUNC(grub_refresh) (void);
 void grub_puts_terminal (const char *str, struct grub_term_output *term);
--=20
2.24.1


