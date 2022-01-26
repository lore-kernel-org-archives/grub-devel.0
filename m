Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nCqUK-0008GK-Ew
	for mharc-grub-devel@gnu.org; Wed, 26 Jan 2022 17:10:00 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52330)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nCqUJ-0008Eq-4X
 for grub-devel@gnu.org; Wed, 26 Jan 2022 17:09:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:35864)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nCqUH-0005Sy-1i
 for grub-devel@gnu.org; Wed, 26 Jan 2022 17:09:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1643234996;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=aU0fJdJNL0z6RQplyu+I/ZwTfcGbhIZMHtNZNysB484=;
 b=ZNy1GOBFEQ+MaXPuQ+HMt//+1zZPTN5GvBOsGap8gfP9cbggGQFfcvupyeib/e3+phZUKY
 uRqh4EDcj0UPIClcEICEglwFDsht9kQ/g9Hehbsspxnb0CxK/5j1iLaMdUJz7fyfRv2lL5
 pvhL6mSKCq0F99RXvFG520kYsoP+BJE=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-213-x5JS95pTNfKQBUF5vvQK5w-1; Wed, 26 Jan 2022 17:09:47 -0500
X-MC-Unique: x5JS95pTNfKQBUF5vvQK5w-1
Received: from smtp.corp.redhat.com (int-mx07.intmail.prod.int.phx2.redhat.com
 [10.5.11.22])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id B8F5A1006AA3;
 Wed, 26 Jan 2022 22:09:45 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.50.11])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 3F7591037F45;
 Wed, 26 Jan 2022 22:09:21 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, darren.kenny@oracle.com, ps@pks.im, dja@axtens.net,
 Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v2 0/4] Update gnulib and drop patches
Date: Wed, 26 Jan 2022 17:09:08 -0500
Message-Id: <20220126220912.84413-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.84 on 10.5.11.22
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.155,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 26 Jan 2022 22:09:59 -0000

This patchset is an expansion of "Drop gnulib fix-base64.patch" and rolls us
forward to current gnulib development head.  Not carrying patches means we
don't have to maintain a gnulib tree (nor do downstream distros).  It also
allows us to pull in static analyzer fixes that gnulib has applied.

I've attempted to address concerns from previous review about _GL_* stuff, but
it's possible I've misunderstood the request there.

fix-width.patch has not merged upstream.  A version has been proposed, but
would need significant rewrite.  It doesn't seem worth the effort to carry,
and once this changeset merges to grub, it becomes easier to increment our
gnulib version if something like it ever does merge there.

Be well,
--Robbie

Robbie Harwood (4):
  Use visual indentation in config.h.in
  Drop gnulib fix-base64.patch
  Drop gnulib no-abort.patch
  Update gnulib version and drop all gnulib patches

 bootstrap                                     | 297 ++++++++++--------
 bootstrap.conf                                |  14 +-
 conf/Makefile.extra-dist                      |  10 -
 config.h.in                                   |  78 +++--
 configure.ac                                  |   2 +-
 grub-core/Makefile.core.def                   |   1 +
 grub-core/lib/gnulib-patches/fix-base64.patch |  21 --
 .../lib/gnulib-patches/fix-null-deref.patch   |  13 -
 .../gnulib-patches/fix-null-state-deref.patch |  12 -
 .../fix-regcomp-uninit-token.patch            |  15 -
 .../fix-regexec-null-deref.patch              |  12 -
 .../gnulib-patches/fix-uninit-structure.patch |  11 -
 .../lib/gnulib-patches/fix-unused-value.patch |  14 -
 grub-core/lib/gnulib-patches/fix-width.patch  | 217 -------------
 grub-core/lib/gnulib-patches/no-abort.patch   |  26 --
 grub-core/lib/posix_wrap/sys/types.h          |   7 +-
 grub-core/lib/xzembed/xz.h                    |   5 +-
 17 files changed, 226 insertions(+), 529 deletions(-)
 delete mode 100644 grub-core/lib/gnulib-patches/fix-base64.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-null-deref.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-null-state-deref.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-regcomp-uninit-token.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-uninit-structure.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-unused-value.patch
 delete mode 100644 grub-core/lib/gnulib-patches/fix-width.patch
 delete mode 100644 grub-core/lib/gnulib-patches/no-abort.patch

-- 
2.34.1


