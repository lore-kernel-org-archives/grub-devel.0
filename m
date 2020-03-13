Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCpe8-0004gH-8n
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 15:07:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59062)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jCpe5-0004fY-Fo
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:06:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jCpe3-00017N-Up
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:06:56 -0400
Received: from us-smtp-1.mimecast.com ([207.211.31.81]:47424
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jCpe3-00011u-Qr
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:06:55 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1584126414;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=L1LH5uvNTmNc2uPqK6n2lR07eREkrkLXXapL8aLO3c4=;
 b=KbMDCXDzCT47/JSd2041wRj/427Rp1rI5ZLFgtNNFIyMgcWuEiBdEkV8ldZHA16JDDGD0r
 psz2soCzHsekej9N9RfFbwahc6Lh6/OW2Ko1zwVn57vCrXaM13Rm9j+Yy97ucbnumhI2rE
 Lh/Fy49D+axmY59EBLS8w3V7Ks5Bzf0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-493-xDyh5EJvPJCG9Kik3RuS4w-1; Fri, 13 Mar 2020 15:06:52 -0400
X-MC-Unique: xDyh5EJvPJCG9Kik3RuS4w-1
Received: by mail-wr1-f70.google.com with SMTP id h14so4051136wrv.12
 for <grub-devel@gnu.org>; Fri, 13 Mar 2020 12:06:52 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=7nbG7FUPUyuWiAD6MGYBXV44yUHGOmIY+egUP87XwPg=;
 b=mBLBURAVfNpfVK5csY/MkgvcB49vPNtnLlcQAlD2ElVqd8ngeagNKZ/a6OZacMaSv0
 JGcUWPNOWmyBXpyiWICVnkaEiosz/cTokPAIDlbKReuQPdQm8R7ReEzR/UzaGkTWRd4V
 eLolxYFRBEhuP5dl2jxjTi/iiX6Xn6mW4D8TiwL7xdxjasUpSIoJJ3kM3lYZmOyYFaJ0
 FrSKYP22lfnfs+2jmAa1v/nOFYg4vWgok7xVtVgbIqwMkxQ1FVO1R9at/We0F6JCT4j9
 q5xC1mw4JsmOyFGYa0hwTYzJHLLPokk9tsVYhbBqvq6oDViBzUJ42Fka1wPWs5fwlhGI
 twmQ==
X-Gm-Message-State: ANhLgQ0qDfFFkWENluQcUZlJa5aCIq+tNUi6PhR3dQgL2bSI+5UKGznN
 WxXNCdAhA6wHRzcjqbNtZjc3bpFbUZAEjp+Q4Qo2/5i8Qks9hICqFKBpyKZ4ivCf5FVpm765BZu
 e4sNcl2AeaS0=
X-Received: by 2002:a1c:7f10:: with SMTP id a16mr7328702wmd.1.1584126410856;
 Fri, 13 Mar 2020 12:06:50 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vvtUhagiceDU7qfGZFMDAUQ6DDmLKz9YWHBbMa8HzKxj2suzDV9izKLJdj1Nekb0yHdq5rRSg==
X-Received: by 2002:a1c:7f10:: with SMTP id a16mr7328681wmd.1.1584126410527;
 Fri, 13 Mar 2020 12:06:50 -0700 (PDT)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 z11sm1919763wmc.30.2020.03.13.12.06.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Mar 2020 12:06:49 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Hans de Goede <hdegoede@redhat.com>,
 "Patch-cc: Peter Jones" <pjones@redhat.com>,
 Steve Langasek <steve.langasek@ubuntu.com>
Subject: [PATCH 00/10] Another set of patches from Fedora
Date: Fri, 13 Mar 2020 20:06:32 +0100
Message-Id: <20200313190642.822157-1-javierm@redhat.com>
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
X-List-Received-Date: Fri, 13 Mar 2020 19:06:58 -0000

Hello,

This is another set of somewhat small patches that we have been carrying in=
 the
Fedora package. I found that some of them have already been posted to the l=
ist,
so for those patches I tried to address the issues pointed out in that vers=
ion.

I'm including all patches in the same set because I think that will make re=
view
easier but I can split in smaller patch series if that is preferred.

Best regards,
Javier


Hans de Goede (5):
  efi/console: Do not set text-mode until we actually need it
  efi/console: Add grub_console_read_key_stroke() helper function
  efi/console: Implement getkeystatus() support
  kern/term: Make grub_getkeystatus helper funtion available everywhere
  kern/term: Accept ESC, F4 and holding SHIFT as user interrupt keys

Javier Martinez Canillas (1):
  efi/console: Move grub_console_set{colorstate,cursor} higher in the
    file

Peter Jones (3):
  i386: Make pmtimer tsc calibration not take 51 seconds to fail
  kern: Make it possible to subtract conditions from debug=3D
  module-verifier: make it possible to run checkers on
    grub-module-verifierxx.c

Steve Langasek (1):
  templates: Output a menu entry for firmware setup on UEFI FastBoot
    systems

 Makefile.util.def                 |   6 +
 grub-core/commands/keystatus.c    |  18 ---
 grub-core/commands/sleep.c        |   2 +-
 grub-core/kern/i386/tsc_pmtimer.c | 109 +++++++++++---
 grub-core/kern/misc.c             |  14 +-
 grub-core/kern/term.c             |  34 +++++
 grub-core/normal/menu.c           |   2 +-
 grub-core/term/efi/console.c      | 241 ++++++++++++++++++++----------
 include/grub/term.h               |   6 +-
 util/grub-module-verifier32.c     |   2 +
 util/grub-module-verifier64.c     |   2 +
 util/grub-module-verifierXX.c     |   9 ++
 util/grub.d/30_uefi-firmware.in   |  46 ++++++
 13 files changed, 371 insertions(+), 120 deletions(-)
 create mode 100644 util/grub.d/30_uefi-firmware.in

--=20
2.24.1


