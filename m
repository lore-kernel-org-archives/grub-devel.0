Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9SgL-0003CL-SQ
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50716)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1j9SgJ-0003C2-FI
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1j9SgI-00038G-Cs
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:19 -0500
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:30254
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1j9SgI-00037I-90
 for grub-devel@gnu.org; Wed, 04 Mar 2020 06:59:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1583323157;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=XADRbV+yelZ2+4PfnBM266S88gUVBn2CWqJMbR2dfb8=;
 b=Rp4V37TyL+jF1b5J7FP25DVaE/2UOHvy6SoPnxf/4vYxNwP5QKBDZDanC9gil2l9bXiqLl
 4Q+FWOIvRnnnThrgaCuLEbITnRWbVMuZAlx4WAT9atDvc87Gbj/tw9Ck64T0OpQD/OziX4
 MwjwIr5rjzLVERI117PiNQNbXejxf9k=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-106-peghJ4PrNTu6xLNUu59IKg-1; Wed, 04 Mar 2020 06:59:14 -0500
X-MC-Unique: peghJ4PrNTu6xLNUu59IKg-1
Received: by mail-wr1-f71.google.com with SMTP id o9so745371wrw.14
 for <grub-devel@gnu.org>; Wed, 04 Mar 2020 03:59:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=pGeooqr0HCZZxsM5tgRSSZ5Vopv4aKsjxNdoU+uA+KY=;
 b=VlRsFicg4C+pNeyn5Ak451mEG3cBL125e2PQ/Dhnnf4p8rgO37NUoS2d/DcPaHBulI
 uWrmIUXtEkWRwyK41MppXmaICFBnVNvkoZX2ZRddTPHz6PUV6iV7ddGAZIaJ0872cUUI
 Tq9c9fgx0MFwJs6cq//77tBjHcn1WmUD9iHzvHemC4KSHHcNfsiMGfUIPSY7LBSgvzD9
 e3d6TxjDh2BV8kSMdP2V27fqktWiVmKAQeWv96wqfmGcxiL5vJlg4XroHqAHI3IosVy4
 SONfC/F+4jIKISlX9IrNHSQaQzVKGqO4oC0ncCCcA2ehkmr4ePsJ8wsKg3IrnZYsfyMt
 j18Q==
X-Gm-Message-State: ANhLgQ1kf4AJNCnYVvjU7nWpn4zWV3IyVpHzWPJtT5LAWHFsq9NnqtxD
 fNynSgGrQbjPh7NJLZkr/uwQeGg25VNImD2dacI92MDak6FFCpygqpTOA56yy6umnY7bVtW0D38
 a3D9M4fQd91c=
X-Received: by 2002:a1c:6541:: with SMTP id z62mr3444716wmb.21.1583323152816; 
 Wed, 04 Mar 2020 03:59:12 -0800 (PST)
X-Google-Smtp-Source: ADFU+vsPKjQdUg/raxlgOoRLEKU4WoWX0UGDTY8HkiYs6BtKhwv9ksYjK9utohS37maeHOCa1lMknA==
X-Received: by 2002:a1c:6541:: with SMTP id z62mr3444702wmb.21.1583323152582; 
 Wed, 04 Mar 2020 03:59:12 -0800 (PST)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 t14sm5911207wrp.63.2020.03.04.03.59.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 04 Mar 2020 03:59:11 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v2 00/12] A set of trivial patches from the Fedora package
Date: Wed,  4 Mar 2020 12:58:39 +0100
Message-Id: <20200304115851.3474263-1-javierm@redhat.com>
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
X-List-Received-Date: Wed, 04 Mar 2020 11:59:20 -0000

Hello,

This is a v2 a of patch-set consisting of mostly trivial patches that we
are carrying in the Fedora package for some time. This version addresses
some issues pointed out by Daniel Kiper.

Best regards,
Javier

Changes since v1:
- Split patches #8 and #9 since were doing more than one change.
- Add Reviewed-by tag from Daniel Kiper to reviewed patches.


Alexander Graf (1):
  efi/gop: Add support for BLT_ONLY adapters

Andrei Borzenkov (1):
  efi/uga: Use 64 bit for fb_base

Peter Jones (10):
  linux/getroot: Handle rssd storage device names
  efi: Print more debug info in our module loader
  Makefile: Make libgrub.pp depend on config-util.h
  kern: Add grub_debug_enabled()
  normal/completion: Fix possible NULL pointer dereference
  kern: Make grub_error() more verbose
  efi: Print error messages to grub_efi_allocate_pages_real()
  efi/uga: Use video instead of fb as debug condition
  efi/gop: Add debug output on GOP probing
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


