Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1leCxo-0007tn-5L
	for mharc-grub-devel@gnu.org; Wed, 05 May 2021 04:33:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1leCxm-0007oo-3y
 for grub-devel@gnu.org; Wed, 05 May 2021 04:32:58 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:45619)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1leCxi-0001YD-Ja
 for grub-devel@gnu.org; Wed, 05 May 2021 04:32:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1620203572;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Z59iVGiPAP0WXVA34eKjZgdkiYzAwedbbaQKSa6c+d4=;
 b=BYg6vGzZdm42gJldZXJ4fW4hUMbCZKPoeO99GAY3esHTxltp5Ksk2/bs3AfU7b5PTShmae
 Xxk1bfNgi+uajus5EBjOpRM9x2ZJ53wbhcZSppqDH964Lyw6ZaSIRIRTimfrkN6rskHXRU
 4JBeRmhDZAg/CNqE2fGSNW9zBEe2NCE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-196-nwUNV2u8MH6T0Lyol_dPUw-1; Wed, 05 May 2021 04:32:50 -0400
X-MC-Unique: nwUNV2u8MH6T0Lyol_dPUw-1
Received: by mail-wm1-f70.google.com with SMTP id
 o10-20020a05600c4fcab029014ae7fdec90so201520wmq.5
 for <grub-devel@gnu.org>; Wed, 05 May 2021 01:32:49 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=Z59iVGiPAP0WXVA34eKjZgdkiYzAwedbbaQKSa6c+d4=;
 b=oI20GBIK/i6tpH7Vi825XD8nv1cCo1qFA2ij+VJGLt4z1GuXpVQEZ+mjcIGaGGn5gV
 wShaJ5RWL+Ju3lAsVAOEP+IZduF7ziz/GKUa3WGyXogG0mkmA+U3qV63DKq6iltCRTfv
 pKUeEBC6keyb97p/bKFwUy2mDTVM93rkNVMMAJl1+lKcwWDCd4z6N91IObujC7gh9RpG
 t1r8YbiJ6jvyAkuLT4R25wb/fXU/A1+Tegjv6Zn7BvSQE98WMpFnRE2J1Mk2olM2muiH
 bO7tPUY7i3DleY1YegfnAJ+5xiYU9UTGuA/+1JI4xEEOeGlVLEekMPyau33K52lI+N6X
 liwQ==
X-Gm-Message-State: AOAM531OE4XNSDldZyejx8jT+mE8ENpy54HgDyGf2jHianhkpnYRTklZ
 So7o7csgOK8bhH6wS+xX20lNncCUb4VVIDYhWHL3DDmMujsd+6fpDsRh/HF7YQHyrObsB14KOyo
 k4n1nMy1HN9ElXe8nYmTmdwGwwNGk9iEhfkx3qkSXJgQorZiTs+Ii+w4JE/STtg==
X-Received: by 2002:a5d:4acd:: with SMTP id y13mr36219163wrs.185.1620203568184; 
 Wed, 05 May 2021 01:32:48 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJw0Pz9m10GLtiYJvIumFLZhEmTifXZEFVkigK9YdMKruTsQgIt/+S7fhwclIdyhQayJZGVjHw==
X-Received: by 2002:a5d:4acd:: with SMTP id y13mr36219132wrs.185.1620203567911; 
 Wed, 05 May 2021 01:32:47 -0700 (PDT)
Received: from minerva.redhat.com ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id d9sm9902441wrp.47.2021.05.05.01.32.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 May 2021 01:32:47 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Eric Sandeen <esandeen@redhat.com>,
 Carlos Maiolino <cmaiolino@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [2.06 RELEASE PATCH 0/3] Add XFS bigtime and needsrepair support
Date: Wed,  5 May 2021 10:32:30 +0200
Message-Id: <20210505083233.332691-1-javierm@redhat.com>
X-Mailer: git-send-email 2.31.1
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.697,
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
X-List-Received-Date: Wed, 05 May 2021 08:32:58 -0000

Hello,

This series contains patches to support incompat feature flags that were
recently added to the XFS filesystem. This is needed because GRUB checks
if the super block .sb_features_incompat field contains incompat feature
flags that are not supported, and if that's the case it considers the SB
invalid and fails to read any data.

Since having a XFS filesystem with the bigtime or needsrepair flag would
lead to GRUB failing to access it, and due the fact that some distros are
going to turn them on by default (i.e: in the mkfs.xfs tool) I think that
these are 2.06 material.

The series is just a collection of patches posted before separately in [0]
and [1], with only changing issues that were pointed out in these patches.

I'm posting them as a single patch-set for convenience and to indicate in
the subject that the patches are meant to be included in the 2.06 release.

[0]: https://www.mail-archive.com/grub-devel@gnu.org/msg32079.html
[1]: https://www.mail-archive.com/grub-devel@gnu.org/msg32158.html

Best regards,
Javier


Carlos Maiolino (2):
  fs: Use 64bit type for filesystem timestamp
  fs/xfs: Add bigtime incompat feature support

Javier Martinez Canillas (1):
  fs/xfs: Add needsrepair incompat feature support

 grub-core/fs/affs.c          |  2 +-
 grub-core/fs/ext2.c          |  2 +-
 grub-core/fs/fat.c           |  4 +-
 grub-core/fs/hfs.c           |  2 +-
 grub-core/fs/hfsplus.c       |  2 +-
 grub-core/fs/iso9660.c       |  6 +--
 grub-core/fs/nilfs2.c        |  2 +-
 grub-core/fs/squash4.c       |  2 +-
 grub-core/fs/ufs.c           |  2 +-
 grub-core/fs/xfs.c           | 84 +++++++++++++++++++++++++++++-------
 grub-core/fs/zfs/zfs.c       |  2 +-
 grub-core/lib/datetime.c     | 15 +++++--
 grub-core/net/bootp.c        |  2 +-
 grub-core/normal/misc.c      |  2 +-
 grub-core/tests/sleep_test.c |  4 +-
 include/grub/datetime.h      |  4 +-
 include/grub/fs.h            |  4 +-
 17 files changed, 102 insertions(+), 39 deletions(-)

-- 
2.31.1


