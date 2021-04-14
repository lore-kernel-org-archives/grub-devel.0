Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lWbUu-0001od-Cj
	for mharc-grub-devel@gnu.org; Wed, 14 Apr 2021 05:07:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lWbUs-0001mf-7e
 for grub-devel@gnu.org; Wed, 14 Apr 2021 05:07:42 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:27406)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lWbUl-0007IT-9E
 for grub-devel@gnu.org; Wed, 14 Apr 2021 05:07:41 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1618391252;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=v4if1e3AYGe1fd7l6J6eIYdipcK12L/wnE5GhoEmaKA=;
 b=BLwXovdP7YCI6vo4sY94WAmNJMXqDZj+xjxccv8CDyx3CK9b2nzRa+Pmk7OX7ELy1WFgI4
 KMS/FuYosxA/iqXTF7b+BqBw2FlEhFe7NEB2ZoZyR+kikh3njdMOjLgMZgAnMo2hXkvfhc
 qEUiC0Q7PsjUfRm96SgLQCUjyFA6BKU=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-8-nMNkR3chP0qUbJwtAA7dKA-1; Wed, 14 Apr 2021 05:07:31 -0400
X-MC-Unique: nMNkR3chP0qUbJwtAA7dKA-1
Received: from smtp.corp.redhat.com (int-mx05.intmail.prod.int.phx2.redhat.com
 [10.5.11.15])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id 5F8EA8189C7;
 Wed, 14 Apr 2021 09:07:30 +0000 (UTC)
Received: from omega.redhat.com (unknown [10.40.195.198])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 5102562499;
 Wed, 14 Apr 2021 09:07:25 +0000 (UTC)
From: Carlos Maiolino <cmaiolino@redhat.com>
To: grub-devel@gnu.org
Cc: javierm@redhat.com,
	daniel.kiper@oracle.com
Subject: [PATCH V2 0/2] Enable bigtime feature for xfs driver
Date: Wed, 14 Apr 2021 11:07:19 +0200
Message-Id: <20210414090721.79862-1-cmaiolino@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.15
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=cmaiolino@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=cmaiolino@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 14 Apr 2021 09:07:43 -0000

Hello.

This is the V2 of the series to enable bigtime feature for XFS driver.

This is exactly the same patches as before, just the patches's subjects had been
changed according to Javier'r review on the original version. By adding the
proper prefixes to both patches.


This series enable grub's xfs driver to recognize new xfs's feature bigtime,
which aims to fix the y2038 timestamps problems.

The first patch in the series is the xfs driver implementation to read the new
timestamp format from disk (or the old one if that's the case) and convert it to
epoch seconds before passing it back to grub's core. It's self contained and the
result, it larger than INT_MAX, is implicitly truncated when passing it back to
grub core, so it will overflow the timestamps anyway.

The second patch (and this is more like a RFC since I am very new to grub's
code), aims to update grub itself to support 64bit timestamps by converting its
filesystems drivers to pass a 64bit value back to grub's core and convert
grub_unixtime2datetime() to support 64bit timestamp handling.

I tested these patches on both x86_64 and x86_32 and I tried to cover most
corner cases I could remember, in my testing they worked as expected, but
again, I am new to grub code, so I might have missed some other corner cases.

Carlos Maiolino (2):
  fs/xfs: Add bigtime support for xfs driver
  fs: Use 64bit type for filesystem timestamp

 grub-core/fs/affs.c          |  2 +-
 grub-core/fs/ext2.c          |  2 +-
 grub-core/fs/fat.c           |  4 +--
 grub-core/fs/hfs.c           |  2 +-
 grub-core/fs/hfsplus.c       |  2 +-
 grub-core/fs/iso9660.c       |  6 ++--
 grub-core/fs/nilfs2.c        |  2 +-
 grub-core/fs/squash4.c       |  2 +-
 grub-core/fs/ufs.c           |  2 +-
 grub-core/fs/xfs.c           | 69 ++++++++++++++++++++++++++++--------
 grub-core/fs/zfs/zfs.c       |  2 +-
 grub-core/lib/datetime.c     | 15 ++++++--
 grub-core/net/bootp.c        |  2 +-
 grub-core/normal/misc.c      |  2 +-
 grub-core/tests/sleep_test.c |  4 +--
 include/grub/datetime.h      |  4 +--
 include/grub/fs.h            |  4 +--
 17 files changed, 87 insertions(+), 39 deletions(-)

-- 
2.30.2


