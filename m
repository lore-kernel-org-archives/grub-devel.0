Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9SgL-0003CI-Mk
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50713)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1j9SgJ-0003C1-Hj
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1j9SgI-00037x-AQ
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:19 -0500
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:30514
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1j9SgI-00037L-6E
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1583323157;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=14sb1VN3Q0E2s6izjachy/zCSwrhov3QA8qieJr66/c=;
 b=VtnCpctNyplG1U+EsxDZAyYZ7ckp3ASabXoM47vB+SChc8scYroeseM4Ghlt1usDYlNe2r
 kUJS0rFPnx2gGQ6ObIz8wuJ9znMB5lmKx5J9nIH+EN5ioxQkY2mFO89cqTfrWhGd3+L7FU
 rdXtJ6FV8ltfkTlhnKT8DI11xZr6C3k=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-168-EUJ8NENsP1qLoIgPZlV_-w-1; Wed, 04 Mar 2020 06:59:16 -0500
X-MC-Unique: EUJ8NENsP1qLoIgPZlV_-w-1
Received: by mail-wm1-f69.google.com with SMTP id q20so464433wmg.1
 for <grub-devel@gnu.org>; Wed, 04 Mar 2020 03:59:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=bdt1XF2jvuUs9TDV+deJ9jc+KlHR8ejUU+4v7rQyHls=;
 b=adXx7M6TA1riI5VbqTv1Muz4ruDNwZtSRR24u8e1VdfBm6saip0x5TRCGKE/+lxi7G
 3LCiUZJTrO3aqy4wSv+qjRGeAXgXPJSld218rc2WjZTZMNneoZ+VBB75MNYaTBQLTNUC
 lLofWQluhcR9bL8liea8SGJl9PPe/t79u0fNYCy3iL4kPRgwSAvbDcGnSDSUEVOidpUF
 g2qX5DGvdnhJc3ME405I7MHusUxrl7lm0+xS99zzQEblJ53k4tqA7kR4hcjh+f+WuS1N
 EfN8GENAqB40n6c5l/nR+88dRwOOJ8gXIHlQc/dO22Z085Z8f+vPxlRCc9KkaRZPw73l
 XosQ==
X-Gm-Message-State: ANhLgQ2F1gugJ7X2WiCABpb1hZdp3XwSCzyvyQfoy1QBx1UrY9rwdL8W
 HM1b4EqlD8gWnt14chpXDyZzOUKn8LWU1ZIg6xsFr7J1HLpnsftDxMPmU4xgblOupYkl0LG/68w
 alkB+fmJXkqA=
X-Received: by 2002:a7b:cd8e:: with SMTP id y14mr3380094wmj.150.1583323154397; 
 Wed, 04 Mar 2020 03:59:14 -0800 (PST)
X-Google-Smtp-Source: ADFU+vuQSWuCF8PP0m/+ThhU/y8Hcno7LYRI6YnhYpKoYEwz0oy7ib5VrpK2ugeF+f4UmOK4RkJ1Yw==
X-Received: by 2002:a7b:cd8e:: with SMTP id y14mr3380081wmj.150.1583323154145; 
 Wed, 04 Mar 2020 03:59:14 -0800 (PST)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 t14sm5911207wrp.63.2020.03.04.03.59.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 04 Mar 2020 03:59:13 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v2 01/12] linux/getroot: Handle rssd storage device names
Date: Wed,  4 Mar 2020 12:58:40 +0100
Message-Id: <20200304115851.3474263-2-javierm@redhat.com>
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
X-List-Received-Date: Wed, 04 Mar 2020 11:59:20 -0000

From: Peter Jones <pjones@redhat.com>

The Micron PCIe SSDs Linux driver (mtip32xx) exposes block devices
as /dev/rssd[a-z]+[0-9]*. Add support for these rssd device names.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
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


