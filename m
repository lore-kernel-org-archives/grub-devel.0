Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j6ZHv-0003p9-Nc
	for mharc-grub-devel@gnu.org; Tue, 25 Feb 2020 07:26:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55537)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1j6ZHt-0003kM-0C
 for grub-devel@gnu.org; Tue, 25 Feb 2020 07:26:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1j6ZHr-0006Vb-T9
 for grub-devel@gnu.org; Tue, 25 Feb 2020 07:26:08 -0500
Received: from us-smtp-2.mimecast.com ([205.139.110.61]:56392
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1j6ZHr-0006VP-Ov
 for grub-devel@gnu.org; Tue, 25 Feb 2020 07:26:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1582633567;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7M+SsfsjPSR668IEisMhPjqRj+5hlFaGZO1DIqIKIjg=;
 b=Vn8gpk4Ey9QEVfnaX1xKTm3xm9mVPpcUmT1OR4EcVHXL+d2VwZtHP5DtVtavr5OHjflH4d
 5oO/T9ehaRrncV1M98jouly4pdcr0lf58NCYgwdnqkGkpeNE77gbsoQq8g1cCedKxKLiH3
 8+P6rIiY/8K7O9j7EnjW4HzQuzsxv2Y=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-330-PQw4-xpoMPabwu1yq9wumQ-1; Tue, 25 Feb 2020 07:26:05 -0500
X-MC-Unique: PQw4-xpoMPabwu1yq9wumQ-1
Received: by mail-wr1-f72.google.com with SMTP id o9so7238460wrw.14
 for <grub-devel@gnu.org>; Tue, 25 Feb 2020 04:26:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=qJ9qLGE6e4m4OR+TRlng2E1uBpHjflw+4FMYRaWcFME=;
 b=rXAncaq85Yj6oQZG0vfBpeaYn/zvIUzJ0/R0H/NvcYiC4BxrV+7X5Ih9DvRxIhTwQL
 3y6Id4iav+qs6qgkb0z2MWLRbtRxL3k8FXLFNfQJvNJL406fNL7kfFZbJegcwgA6jI3L
 1uN6B0BngAXQyJZkwlbm58x4e9587/EtF/lCErt6S663sUU7BtrTxYlU54MHOHZJ6yyC
 f1DFMafDsbgmu3FNdmTCHj8NPJQrbYWMDJrLTt69F0l7Rvi7ekezUann+F890pRokBXA
 mVdgbnHrfg9xImAeKbxSBuOjkCiG8uKgLnwZZGEK95fEL8MuKIrcDGcba9byhqeyLmGG
 eYIg==
X-Gm-Message-State: APjAAAXsdZ+NGMYUFQnE66C0o4oYjUj1GWN2Lz26LHcr9h4hHpAGHvhZ
 RwSS57rVU6pcSNU+96eORFDU5+Dmj/KSBTwYLkRHS3L1H9hFZVC9dtPnXiFewjM/XSLETrWhRct
 Z+T+Tod52fTo=
X-Received: by 2002:a5d:4443:: with SMTP id x3mr12886136wrr.379.1582633563642; 
 Tue, 25 Feb 2020 04:26:03 -0800 (PST)
X-Google-Smtp-Source: APXvYqxvrJ2WX9ZjvAgoAkackaCDkZ3LOSNoEfMpQDnYpUmPX96Clgzzw51LN9E+nQpP+dgvKo7YPw==
X-Received: by 2002:a5d:4443:: with SMTP id x3mr12886117wrr.379.1582633563419; 
 Tue, 25 Feb 2020 04:26:03 -0800 (PST)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 q6sm17251653wrf.67.2020.02.25.04.26.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 25 Feb 2020 04:26:02 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 01/10] linux/getroot: Handle rssd storage device names
Date: Tue, 25 Feb 2020 13:25:44 +0100
Message-Id: <20200225122553.1120216-2-javierm@redhat.com>
X-Mailer: git-send-email 2.24.1
In-Reply-To: <20200225122553.1120216-1-javierm@redhat.com>
References: <20200225122553.1120216-1-javierm@redhat.com>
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
X-List-Received-Date: Tue, 25 Feb 2020 12:26:11 -0000

From: Peter Jones <pjones@redhat.com>

The Micron PCIe SSDs Linux driver (mtip32xx) exposes block devices
as /dev/rssd[a-z]+[0-9]*. Add support for these rssd device names.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 grub-core/osdep/linux/getroot.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroo=
t.c
index 90d92d3ad5c..6d9f4e5faa2 100644
--- a/grub-core/osdep/linux/getroot.c
+++ b/grub-core/osdep/linux/getroot.c
@@ -921,6 +921,19 @@ grub_util_part_to_disk (const char *os_dev, struct sta=
t *st,
 =09  return path;
 =09}
=20
+      /* If this is an rssd device. */
+      if ((strncmp ("rssd", p, 4) =3D=3D 0) && p[4] >=3D 'a' && p[4] <=3D =
'z')
+=09{
+=09  char *pp =3D p + 4;
+=09  while (*pp >=3D 'a' && *pp <=3D 'z')
+=09    pp++;
+=09  if (*pp)
+=09    *is_part =3D 1;
+=09  /* /dev/rssd[a-z]+[0-9]* */
+=09  *pp =3D '\0';
+=09  return path;
+=09}
+
       /* If this is a loop device */
       if ((strncmp ("loop", p, 4) =3D=3D 0) && p[4] >=3D '0' && p[4] <=3D =
'9')
 =09{
--=20
2.24.1


