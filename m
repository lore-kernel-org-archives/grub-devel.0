Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j6ZHy-0003t6-3x
	for mharc-grub-devel@gnu.org; Tue, 25 Feb 2020 07:26:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55561)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1j6ZHv-0003p8-LC
 for grub-devel@gnu.org; Tue, 25 Feb 2020 07:26:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1j6ZHu-0006XC-GY
 for grub-devel@gnu.org; Tue, 25 Feb 2020 07:26:11 -0500
Received: from us-smtp-1.mimecast.com ([207.211.31.81]:25180
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1j6ZHu-0006X0-CX
 for grub-devel@gnu.org; Tue, 25 Feb 2020 07:26:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1582633569;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=lCBt4laey4BGfC70L0vg1kjYpuHrukUZxjaZCHLsHvw=;
 b=fSyRdEGChCJzuQ3ogOkqR7nMeQUL6InJ3owwCxEQTBSj/GXAIDgKcfey3SDucqpFZJ3phX
 HLefcOxD+OnFDrg8kvqskSc7GI1mMTeW/y7C8mXOQeOnnkIB1Rh3HHWP99Q6k9aal+Zkyr
 0ibod2qzz5QzCAn3SkzTmdSfdP77dL4=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-73-tMAXWp76Nf-tmEuCaLtPRA-1; Tue, 25 Feb 2020 07:26:03 -0500
X-MC-Unique: tMAXWp76Nf-tmEuCaLtPRA-1
Received: by mail-wm1-f70.google.com with SMTP id o24so980456wmh.0
 for <grub-devel@gnu.org>; Tue, 25 Feb 2020 04:26:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=9Uc7n2Qg+mfDkGPH1c7REwn/oYxwBfFl9TOmTvECdxQ=;
 b=L4/qGIm0ZFUyMeAX8YArPggJNAZpn7uDEP8gpqDLueCl628274tFK6b/VnGI2bWids
 armtUhthCBpsxOvQ/xlIH7MvsT7vyGd79y7rLZrwZQXbE2dPlE4lx7imLSDPJ5dbxy9I
 nTZghAn8MeJ8K5qUc5fGVpiN+3ywk49jHd7sm64Dq3d2miVSYGHpWlsBXgb18Q21uubK
 R1C5OsVwhmGL6LmWryaPNt5NWjQbb0AVdwuAyHqJaOjQzMpziOB0Tq3jTE1Xh+fxIIQ1
 YikGmPiiOVMWApF4ddDJ1ntbkJoU7HRU7Aj4IpAImwIIxrEkkLW0bYcrtcJtTCmPK35o
 b7Bw==
X-Gm-Message-State: APjAAAVu5onvtuUrQL6U5thhzCc6TEbF5Ox0wzR4FW+RxHBjEn6Zpg5Z
 35ubx1UJGUvj3HpncSCTBcdZCgfd+ZflgQsff5a9yroiYH5kQlN6vWMKijfUlSqNYYVjXna8Drb
 P6QOjTGwi8kU=
X-Received: by 2002:a5d:5007:: with SMTP id e7mr73455092wrt.228.1582633562282; 
 Tue, 25 Feb 2020 04:26:02 -0800 (PST)
X-Google-Smtp-Source: APXvYqwh06qizvOPd4dRl3LM67HDmh4+EFkOp0pf5ji6p4YyelrL1JyFo554pCdPPNwO6eCvqpoQHA==
X-Received: by 2002:a5d:5007:: with SMTP id e7mr73455059wrt.228.1582633561926; 
 Tue, 25 Feb 2020 04:26:01 -0800 (PST)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 q6sm17251653wrf.67.2020.02.25.04.26.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 25 Feb 2020 04:26:01 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 00/10] A set of trivial patches from the Fedora package
Date: Tue, 25 Feb 2020 13:25:43 +0100
Message-Id: <20200225122553.1120216-1-javierm@redhat.com>
X-Mailer: git-send-email 2.24.1
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 207.211.31.81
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
X-List-Received-Date: Tue, 25 Feb 2020 12:26:12 -0000

Hello,

This is another set of patches that we have been carrying in the Fedora
package for some time. The changes are mostly trivial and I guess won't
be that controversial.

The paches don't have dependency with each other and can be independently
applied. I'm posting it as a set because I think that will make the review
easier, but please let me know if you want them to be posted individually.

Best regards,
Javier


Alexander Graf (1):
  efi/gop: Add support for BLT_ONLY adapters

Andrei Borzenkov (1):
  efi/uga: Use 64 bit for fb_base

Peter Jones (8):
  linux/getroot: Handle rssd storage device names
  efi: Print more debug info in our module loader
  Makefile: Make libgrub.pp depend on config-util.h
  kern: Add grub_debug_enabled()
  normal/completion: Fix possible NULL pointer dereference
  kern: Make grub_error() more verbose
  video: Add more debug output on GOP and UGA probing
  efi: Fix the type of grub_efi_status_t

 Makefile.am                        |  2 +-
 grub-core/kern/efi/efi.c           | 16 ++++++++++++---
 grub-core/kern/efi/mm.c            | 17 ++++++++++++---
 grub-core/kern/err.c               | 13 ++++++++++--
 grub-core/kern/misc.c              | 21 ++++++++++++++-----
 grub-core/normal/completion.c      |  3 ++-
 grub-core/osdep/linux/getroot.c    | 13 ++++++++++++
 grub-core/video/efi_gop.c          | 10 ++++++++-
 grub-core/video/efi_uga.c          | 33 +++++++++++++++---------------
 include/grub/efi/api.h             |  2 +-
 include/grub/efi/graphics_output.h |  3 ++-
 include/grub/err.h                 |  5 ++++-
 include/grub/misc.h                |  1 +
 13 files changed, 104 insertions(+), 35 deletions(-)

--=20
2.24.1


