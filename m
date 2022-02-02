Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nFLOG-0001N3-6P
	for mharc-grub-devel@gnu.org; Wed, 02 Feb 2022 14:34:04 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54804)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nFLOC-0001IW-Dc
 for grub-devel@gnu.org; Wed, 02 Feb 2022 14:34:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:43416)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nFLO8-0002Ea-Ny
 for grub-devel@gnu.org; Wed, 02 Feb 2022 14:34:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1643830436;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=m8mN/6Hh6c81nmyRl+mF1kA9cjTx5zzQl4Bf6WuJJAo=;
 b=WmMki1iSi0JCQkH80GVhY3ZicPW67Y9J753XtdvmDbHUOfKSno1DVG+1Y1uefHXH2f035L
 93ApxMLn4Cd22AK/ijvuwQo0QqzlWGbC1+NK0sTwuT72sXbs2K6Rva18c5EkqSEPyltxQy
 Zu6rlYPku+qde+Ww43vg9faWkpCXPnk=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-398-75kurURqPj6RT2K7AL2w5w-1; Wed, 02 Feb 2022 14:33:43 -0500
X-MC-Unique: 75kurURqPj6RT2K7AL2w5w-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.phx2.redhat.com
 [10.5.11.13])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id A065084BA4E;
 Wed,  2 Feb 2022 19:33:42 +0000 (UTC)
Received: from eesha.redhat.com (ovpn-0-26.rdu2.redhat.com [10.22.0.26])
 by smtp.corp.redhat.com (Postfix) with ESMTP id F378213AA5;
 Wed,  2 Feb 2022 19:33:39 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, darren.kenny@oracle.com, development@efficientek.com,
 Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v4 0/4] Update gnulib and drop some patches
Date: Wed,  2 Feb 2022 14:33:29 -0500
Message-Id: <20220202193333.430922-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.13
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
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.086,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 02 Feb 2022 19:34:01 -0000

Changes in this version:

- Address fix several warnings Glenn pointed out.  Note that gnulib isn't
  clean with our default cflags - they prefer different ones.  (I had
  previously missed these because of how much stuff I turn off to build with
  our old gnulib copy.)

- Update gnulib target version again while we're here

Be well,
--Robbie

Robbie Harwood (4):
  Use visual indentation in config.h.in
  Drop gnulib fix-base64.patch
  Drop gnulib no-abort.patch
  Update gnulib version and drop most gnulib patches

 bootstrap                                     | 319 ++++++++++--------
 bootstrap.conf                                |  18 +-
 conf/Makefile.extra-dist                      |   8 -
 config.h.in                                   |  76 +++--
 configure.ac                                  |   2 +-
 grub-core/Makefile.core.def                   |   1 +
 grub-core/disk/luks2.c                        |   4 +-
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
 include/grub/compiler.h                       |   4 +-
 include/grub/list.h                           |   2 +-
 20 files changed, 256 insertions(+), 320 deletions(-)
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


