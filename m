Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nKS3v-00062H-15
	for mharc-grub-devel@gnu.org; Wed, 16 Feb 2022 16:42:11 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53610)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nKS3k-0005v4-QY
 for grub-devel@gnu.org; Wed, 16 Feb 2022 16:42:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:48050)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nKS3g-0000ZK-Bj
 for grub-devel@gnu.org; Wed, 16 Feb 2022 16:42:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645047715;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=CTITv9hO052/+xY1VUWWiHe5hfqNRW4eac53eodKl90=;
 b=idqS3OF/v5J+wYFfrqy97XVy7kTVQVwxUlNQ1CHFDAejKnmSiqlPRkz3Qtsgt3FG/x9HsL
 Svb4q6NngqYsqY9D8fFh2Hj96BzxuNYCh8ylX7v5OXO1Q6G7CqE8WWnXZ2tsiQRiHT3+qY
 R6Po1dv3jK2+2ToYjTPdKoSm9+Zy23k=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-610-39K-U0njNBagV9Us5mdEJQ-1; Wed, 16 Feb 2022 16:41:49 -0500
X-MC-Unique: 39K-U0njNBagV9Us5mdEJQ-1
Received: from smtp.corp.redhat.com (int-mx05.intmail.prod.int.phx2.redhat.com
 [10.5.11.15])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id 1F4A1801B0D;
 Wed, 16 Feb 2022 21:41:48 +0000 (UTC)
Received: from eesha.redhat.com (ovpn-0-26.rdu2.redhat.com [10.22.0.26])
 by smtp.corp.redhat.com (Postfix) with ESMTP id B2E944CECA;
 Wed, 16 Feb 2022 21:41:46 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, development@efficientek.com,
 Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v5 0/4] Update gnulib and drop some patches
Date: Wed, 16 Feb 2022 16:41:38 -0500
Message-Id: <20220216214142.555294-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.15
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
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.083,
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
X-List-Received-Date: Wed, 16 Feb 2022 21:42:01 -0000

Changes in this version:

- Include most _GL_* defines from gnulib.  Hopefully we do not need all their
  prereq logic as well, but I don't know what the compilers we support are, so
  please correct that if needed.

- Avoid creating empty #defines.

- Fix issues with building gnulib's allocation modules observed by Glenn.  The
  tree now builds warning-free with default cflags for me.

Be well,
--Robbie

Robbie Harwood (4):
  Use visual indentation in config.h.in
  Drop gnulib fix-base64.patch
  Drop gnulib no-abort.patch
  Update gnulib version and drop most gnulib patches

 bootstrap                                     | 319 ++++++++++--------
 bootstrap.conf                                |  21 +-
 conf/Makefile.extra-dist                      |   8 -
 config.h.in                                   | 112 ++++--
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
 20 files changed, 293 insertions(+), 322 deletions(-)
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


