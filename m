Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9Sga-0003h0-JO
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50899)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1j9SgY-0003c3-AI
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1j9SgX-0003Jd-BL
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:34 -0500
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:60253
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1j9SgX-0003JL-7e
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1583323172;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+xvlxY6BUzJlVaDFD31A6ziYgwWItBeC5eFdUjWSl3I=;
 b=Nnxmg8ud9WyRVrSbBc4aHZzSR3ZwuPJGf027cgzFJz5yOxXQ2InxTCK7z+Nh6lEM36ntm4
 DYHdD8VWoM7wBKJAX5MYt5p5MTHH/Evaw8fEkLBa5e+V+kITh/ZKREd288RwlcipA2EDLj
 ZAmZp5qeGdY+ZsEeVIr2wETbvrbyoNk=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-272-h1S6TXk8Ppyj4m7Pe3ZWFA-1; Wed, 04 Mar 2020 06:59:31 -0500
X-MC-Unique: h1S6TXk8Ppyj4m7Pe3ZWFA-1
Received: by mail-wm1-f70.google.com with SMTP id r19so762411wmh.1
 for <grub-devel@gnu.org>; Wed, 04 Mar 2020 03:59:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=FffcEcbIVaXe04/TVmZqWPCcNanfBRhs3pr6wtxE310=;
 b=H7lalGVrtWW3RkOqJVZIKkqLIPLUjdEjZZekvtHE46nvnEY60F1WCg7L0D2ioE901X
 Z4cHR1MXIeU6/0jcMlzkuWsU3sPx4X89yNrzYToFSLE7yww/y+JJNJQGJSm+ileWqSBN
 D2KoHL7iV54g9CvQ1evwlrWLZ3CdoWz83nCNDp6gzhlJBvmCJ7vKKSTan0EvTWMK4tyC
 JSS2j3LqBLLoqd4p3F0kmLQRWPRW86lfW18bT4OU8pVcDIYGptHsjxP369xne5oRqyt+
 9qRA7aIyvKvm/0+X0G6GzH3IzxT8+J8RkFWwYFb2M5VHE/F15eKCqM+UYoxJ4xMiCTQJ
 uM7g==
X-Gm-Message-State: ANhLgQ3NHUSLx5QlyMuip8Jsx/enCqZCxNTFl6d5gEwFCkyQ5lHAxgKs
 qn4/rrWw72FhHCwxcCX1iaYidrkQZKjEZYTYZuZ3IWAv4Bxgcrotxva0u0jzwELIraC+cG057nf
 xwO0DiW094vs=
X-Received: by 2002:a7b:cc69:: with SMTP id n9mr3478314wmj.175.1583323170198; 
 Wed, 04 Mar 2020 03:59:30 -0800 (PST)
X-Google-Smtp-Source: ADFU+vsQtPU74mNDlDLVkap+nAp2rsNHUMVFqkjO1IyM4MAMYjutvnjF8Qbf83EUVbvBa+QEGtIxJg==
X-Received: by 2002:a7b:cc69:: with SMTP id n9mr3478299wmj.175.1583323169965; 
 Wed, 04 Mar 2020 03:59:29 -0800 (PST)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 t14sm5911207wrp.63.2020.03.04.03.59.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 04 Mar 2020 03:59:28 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v2 11/12] efi/gop: Add debug output on GOP probing
Date: Wed,  4 Mar 2020 12:58:50 +0100
Message-Id: <20200304115851.3474263-12-javierm@redhat.com>
X-Mailer: git-send-email 2.24.1
In-Reply-To: <20200304115851.3474263-1-javierm@redhat.com>
References: <20200304115851.3474263-1-javierm@redhat.com>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.61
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
X-List-Received-Date: Wed, 04 Mar 2020 11:59:35 -0000

From: Peter Jones <pjones@redhat.com>

Add debug information to EFI GOP video driver probing function.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 grub-core/video/efi_gop.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/grub-core/video/efi_gop.c b/grub-core/video/efi_gop.c
index c9e40e8d4e9..be446f8d291 100644
--- a/grub-core/video/efi_gop.c
+++ b/grub-core/video/efi_gop.c
@@ -71,7 +71,10 @@ check_protocol (void)
   handles =3D grub_efi_locate_handle (GRUB_EFI_BY_PROTOCOL,
 =09=09=09=09    &graphics_output_guid, NULL, &num_handles);
   if (!handles || num_handles =3D=3D 0)
-    return 0;
+    {
+      grub_dprintf ("video", "GOP: no handles\n");
+      return 0;
+    }
=20
   for (i =3D 0; i < num_handles; i++)
     {
@@ -81,6 +84,7 @@ check_protocol (void)
       grub_video_gop_iterate (check_protocol_hook, &have_usable_mode);
       if (have_usable_mode)
 =09{
+=09  grub_dprintf ("video", "GOP: found usable mode\n");
 =09  grub_free (handles);
 =09  return 1;
 =09}
@@ -89,6 +93,8 @@ check_protocol (void)
   gop =3D 0;
   gop_handle =3D 0;
=20
+  grub_dprintf ("video", "GOP: no usable mode\n");
+
   return 0;
 }
=20
--=20
2.24.1


