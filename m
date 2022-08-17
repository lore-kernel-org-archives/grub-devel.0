Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oOP3z-0008E2-BT
	for mharc-grub-devel@gnu.org; Wed, 17 Aug 2022 15:50:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55660)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oOP3w-00088N-95
 for grub-devel@gnu.org; Wed, 17 Aug 2022 15:50:48 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:20731)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oOP3s-0002o0-Qa
 for grub-devel@gnu.org; Wed, 17 Aug 2022 15:50:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1660765843;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=x+aHCJYdB6pv3i9YBYdfx4Ac9q+25QOPo+/6Hoywqjg=;
 b=cmcETNoO3WLNq+AWP5g5mWJbuzeJ8HhVhzQAbkYFZqO3vUAcJKIWVBT6+WV3llIuD+BBnx
 Ulf84P+i3tGii4MjpX1ROkyo1OXscvPVLxYn29qE3izHbzjmAQI+QYsyoGmqr0nrALtfFO
 8Ah2XkooB7n5ft7E0mcBpnnhEKTwxgM=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-364-dgAnarHRMWm4UwK6PWVMYw-1; Wed, 17 Aug 2022 15:50:42 -0400
X-MC-Unique: dgAnarHRMWm4UwK6PWVMYw-1
Received: from smtp.corp.redhat.com (int-mx10.intmail.prod.int.rdu2.redhat.com
 [10.11.54.10])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id D6DE6811E80;
 Wed, 17 Aug 2022 19:50:41 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.33.251])
 by smtp.corp.redhat.com (Postfix) with ESMTP id CE2DB492C3B;
 Wed, 17 Aug 2022 19:50:40 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, pmenzel@molgen.mpg.de, javierm@redhat.com,
 Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v2 0/4] Improve logic to check for fwsetup support
Date: Wed, 17 Aug 2022 15:50:30 -0400
Message-Id: <20220817195034.265292-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.85 on 10.11.54.10
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 17 Aug 2022 19:50:49 -0000

Javier's original message for this series:

> The fwsetup command can be used for rebooting to the firmware setup UI but
> this can only be used on machines that have support for this feature.
>
> Curently, this is achieved by checking in the 30_uefi-firmware template if
> OsIndicationsSupported is present and has EFI_OS_INDICATIONS_BOOT_TO_FW_UI
> set. This is again checked in the efifwsetup module init function and the
> fwsetup command is only registered if that condition is meet.
>
> But this logic has a comple of problems, since it assumes that the config
> file is always generated in the same machine than the one that's booted.
>
> If that's not the case, any of the following situations could happen:
>
> * A config file generated on a non-EFI machine, will not have the fwsetup
>   menu entry even when booting with EFI.
> * A config file generated on an EFI machine, will have a fwsetup even when
>   is not booted with EFI.
> * A config file generated on an EFI machine that supports rebooting to the
>   firmware setup, will have the fwsetup even if booting on an EFI machine
>   that does not support that feature.
>
> To prevent these, let's change when the check is done. Instead of doing it
> at config generation time, do it at runtime with grub_platform == "efi" and
> when the command is executed. That way, the 30_uefi-firmware template won't
> make any assumption about the firmware support of the machine that's booted.

In this version, I've made changes to address dkiper's and pmenzel's feedback.
This includes the addition of two new commits.  I have also modified the error
printing commit to hopefully produce a diff that's easier to read.

Be well,
--Robbie

Javier Martinez Canillas (2):
  templates: Check for EFI at runtime instead of config generation time
  efi: Print an error if boot to firmware setup is not supported

Robbie Harwood (2):
  commands/efi/efifwsetup: Add missing grub_free()s
  Make all grub_efi_guid_t variables static

 grub-core/commands/efi/efifwsetup.c  | 27 ++++++++++++++++++---------
 grub-core/efiemu/i386/pc/cfgtables.c |  6 +++---
 grub-core/kern/efi/fdt.c             |  2 +-
 grub-core/loader/efi/fdt.c           |  2 +-
 grub-core/term/efi/console.c         |  2 +-
 util/grub.d/30_uefi-firmware.in      | 21 ++++++++-------------
 6 files changed, 32 insertions(+), 28 deletions(-)

-- 
2.35.1


