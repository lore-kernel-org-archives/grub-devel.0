Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9Sgc-0003kV-0d
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50875)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1j9SgX-0003Zw-4c
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1j9SgW-0003Im-3v
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:33 -0500
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:48464
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1j9SgW-0003Ie-07
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1583323171;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=czWg3vUMtCW/kZBRdx9LJ8Rkku19kPUfUpVBeE8dWcs=;
 b=GH3bPsK4/RO3x0aw0WwZcFg/52um1OsVhMKBKjSVSC862smw4eFaFwDM6k44zRUzbAzndo
 gTRG9aRja0X5APp9WNpsQAGtbH5OuBZurN04ox10yvfSQW7m26BHKRC5/dZZcZ8Kf9skxj
 cYcvXvA93h+XmONHTGDhEy04DCQ4DqI=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-212-s9dwAN_YO_2ttzdbZosI2w-1; Wed, 04 Mar 2020 06:59:30 -0500
X-MC-Unique: s9dwAN_YO_2ttzdbZosI2w-1
Received: by mail-wm1-f71.google.com with SMTP id w3so458119wmg.4
 for <grub-devel@gnu.org>; Wed, 04 Mar 2020 03:59:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Snva88VAgIb8jhvRrMC+gJjie2jUMOqJaAociupwHmw=;
 b=EMswrqfwtQN/DgaCTm5rmvwFnTz3wD7yuNrvbuf992y42RBrXaTB4dPbqGJZBlxOdZ
 eJIfxX7Wdc3TDNkXID9hSWCwU8vMN7sNGRa5psbrrADjSMAZ32yLsOFYkLExOZ7nSZU6
 v+9isssA15aI5Ko6N0pTFrErH4ROHLvwvafu3o53GS4UjfodfaRRvlUArFc9v7DijwY+
 iBS0miQzij+mRQYSigojYjPkmaGyGnse8KinlmZKk0FuiXqtGOnxVpHdOgxsot8EeFnG
 mQhKtZWZkzXNXg357uM+qQkT4HnYzw8jsx/6yooWp+5IxC8igDwJYFXC2IDstFk3piTR
 73Lw==
X-Gm-Message-State: ANhLgQ0Oue5aZL1/MJNu0bCLhP72B2z3enNswvqAF31hhNYevaOhaz0I
 kjZS2yZDP6PK/sz57O9ir6jGXa/o+xlCSSQ4fY92yCqppMBq1lRBXKw9iZgiwI/DI5+0hr7aCU4
 I0GcmK9nKV+c=
X-Received: by 2002:a1c:7f87:: with SMTP id a129mr3501081wmd.156.1583323168692; 
 Wed, 04 Mar 2020 03:59:28 -0800 (PST)
X-Google-Smtp-Source: ADFU+vs4EAwLy5QRHPzSjeRIYzFPLvjEXEE90ZYhbcwWvZ93rmMtb8yg/07mcojBSoc93zmz26lC9A==
X-Received: by 2002:a1c:7f87:: with SMTP id a129mr3501062wmd.156.1583323168499; 
 Wed, 04 Mar 2020 03:59:28 -0800 (PST)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 t14sm5911207wrp.63.2020.03.04.03.59.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 04 Mar 2020 03:59:27 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v2 10/12] efi/uga: Use video instead of fb as debug condition
Date: Wed,  4 Mar 2020 12:58:49 +0100
Message-Id: <20200304115851.3474263-11-javierm@redhat.com>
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
X-List-Received-Date: Wed, 04 Mar 2020 11:59:34 -0000

From: Peter Jones <pjones@redhat.com>

All other video drivers use "video" as the debug condition instead of "fb"
so change this in the efi/uga driver to make it consistent with the others.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 grub-core/video/efi_uga.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/video/efi_uga.c b/grub-core/video/efi_uga.c
index 97a607c01a5..e74d6c23500 100644
--- a/grub-core/video/efi_uga.c
+++ b/grub-core/video/efi_uga.c
@@ -110,7 +110,7 @@ find_card (grub_pci_device_t dev, grub_pci_id_t pciid, =
void *data)
     {
       int i;
=20
-      grub_dprintf ("fb", "Display controller: %d:%d.%d\nDevice id: %x\n",
+      grub_dprintf ("video", "Display controller: %d:%d.%d\nDevice id: %x\=
n",
 =09=09    grub_pci_get_bus (dev), grub_pci_get_device (dev),
 =09=09    grub_pci_get_function (dev), pciid);
       addr +=3D 8;
@@ -140,7 +140,7 @@ find_card (grub_pci_device_t dev, grub_pci_id_t pciid, =
void *data)
 =09  base64 <<=3D 32;
 =09  base64 |=3D (old_bar1 & GRUB_PCI_ADDR_MEM_MASK);
=20
-=09  grub_dprintf ("fb", "%s(%d): 0x%" PRIxGRUB_UINT64_T "\n",
+=09  grub_dprintf ("video", "%s(%d): 0x%" PRIxGRUB_UINT64_T "\n",
 =09=09=09((old_bar1 & GRUB_PCI_ADDR_MEM_PREFETCH) ?
 =09=09=09"VMEM" : "MMIO"), type =3D=3D GRUB_PCI_ADDR_MEM_TYPE_64 ? i - 1 :=
 i,
 =09=09=09base64);
--=20
2.24.1


