Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPT3S-0008Bj-KL
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2022 12:46:31 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52696)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nPT3O-00087E-Ij
 for grub-devel@gnu.org; Wed, 02 Mar 2022 12:46:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:40082)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nPT3M-00076y-6t
 for grub-devel@gnu.org; Wed, 02 Mar 2022 12:46:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1646243179;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=3zay8q8s5oTuVOi2mfmRhOsNFWZW5ejBWS8X6aGdQNs=;
 b=AaNG0jMHYGJnlk2bDXzEvZjg4wopw9JO0dUxVV5NE/i2WqYuXisa8GmS2Lo5sXVSN7WPER
 HLYeOA6kLXyE/5cq+A2ucA/Y3tx65JGRQU4ezxcKOdXv9sGpbGl3OXOUPQMb8j2IKSXEig
 Ty2mSuy4crvQV5PqiE/FxR570Eqmr3U=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-656-mfEvjufuP4Wjataf3IRMaQ-1; Wed, 02 Mar 2022 12:46:04 -0500
X-MC-Unique: mfEvjufuP4Wjataf3IRMaQ-1
Received: from smtp.corp.redhat.com (int-mx06.intmail.prod.int.phx2.redhat.com
 [10.5.11.16])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id 13BBB1006AA6;
 Wed,  2 Mar 2022 17:46:03 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.48.23])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 47E4E84778;
 Wed,  2 Mar 2022 17:46:00 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v7 0/6] Update gnulib version and drop most gnulib patches
Date: Wed,  2 Mar 2022 12:45:51 -0500
Message-Id: <20220302174557.99410-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.16
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Mar 2022 17:46:23 -0000

This version attempts to address dkiper's review of v6.  As such, the only
code change is to replace __builtin_unreachable with __builtin_trap (and
surrounding comments).  The patchset also, as requseted, grows another commit
to handle warnings that would be introduced by updating gnulib.  Conceptually,
I could also see it being three patches, if that's preferred.

Be well,
--Robbie

Robbie Harwood (6):
  Use visual indentation in config.h.in
  Where present, ensure config-util.h precedes config.h
  Drop gnulib fix-base64.patch
  Drop gnulib no-abort.patch
  Handle warnings introduced by updated gnulib
  Update gnulib version and drop most gnulib patches

 INSTALL                                       |   4 +-
 bootstrap                                     | 319 ++++++++++--------
 bootstrap.conf                                |  23 +-
 conf/Makefile.extra-dist                      |   8 -
 config.h.in                                   | 134 ++++++--
 configure.ac                                  |   2 +-
 grub-core/Makefile.core.def                   |   3 +
 grub-core/disk/host.c                         |   2 +-
 grub-core/disk/luks2.c                        |   4 +-
 grub-core/gensymlist.sh                       |   1 +
 grub-core/kern/emu/argp_common.c              |   2 +-
 grub-core/kern/emu/main.c                     |   2 +-
 grub-core/lib/gnulib-patches/fix-base64.patch |  21 --
 .../lib/gnulib-patches/fix-null-deref.patch   |  13 -
 .../gnulib-patches/fix-null-state-deref.patch |  12 -
 .../fix-regcomp-uninit-token.patch            |  15 -
 .../fix-regexec-null-deref.patch              |  12 -
 .../gnulib-patches/fix-uninit-structure.patch |  11 -
 .../lib/gnulib-patches/fix-unused-value.patch |  14 -
 grub-core/lib/gnulib-patches/no-abort.patch   |  26 --
 grub-core/lib/posix_wrap/limits.h             |   6 +-
 grub-core/lib/posix_wrap/sys/types.h          |   7 +-
 grub-core/lib/xzembed/xz.h                    |   5 +-
 grub-core/osdep/aros/config.c                 |   2 +-
 grub-core/osdep/basic/emunet.c                |   2 +-
 grub-core/osdep/basic/init.c                  |   2 +-
 grub-core/osdep/haiku/getroot.c               |   2 +-
 grub-core/osdep/linux/emunet.c                |   2 +-
 grub-core/osdep/unix/config.c                 |   2 +-
 grub-core/osdep/unix/cputime.c                |   2 +-
 grub-core/osdep/unix/dl.c                     |   2 +-
 grub-core/osdep/unix/emuconsole.c             |   2 +-
 grub-core/osdep/unix/getroot.c                |   2 +-
 grub-core/osdep/windows/config.c              |   2 +-
 grub-core/osdep/windows/cputime.c             |   2 +-
 grub-core/osdep/windows/dl.c                  |   2 +-
 grub-core/osdep/windows/emuconsole.c          |   2 +-
 grub-core/osdep/windows/init.c                |   2 +-
 include/grub/compiler.h                       |   4 +-
 include/grub/list.h                           |   2 +-
 40 files changed, 339 insertions(+), 343 deletions(-)
 delete mode 100644 grub-core/lib/gnulib-patches/fix-base64.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-null-deref.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-null-state-deref.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-regcomp-uninit-token.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-uninit-structure.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-unused-value.patch
 delete mode 100644 grub-core/lib/gnulib-patches/no-abort.patch

-- 
2.34.1


