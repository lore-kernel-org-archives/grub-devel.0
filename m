Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUBLS-00038P-RT
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 13:57:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pUBLB-00034A-Bl
 for grub-devel@gnu.org; Mon, 20 Feb 2023 13:56:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pUBL9-000795-BX
 for grub-devel@gnu.org; Mon, 20 Feb 2023 13:56:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1676919402;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=4ZpIqDI3WezvRWRFhwk0cebSKClQxIBNRkVZ5BrsfyM=;
 b=YnUnJeVhLzBJNX8HFpThVZo4sfyR+ajLvDP8iooOJkXjGKly4Yc9MQDDB1cfPMIqaHEDBG
 xi2/zjmRGMwIeNAPNYNK2F/zDedrGpDUNs6pIMi9MWV+PF2P5Ybpw1Y9Z1DZdRc6TheN4g
 jjxoowt65BneIhP2CLxWQcVzFPrc3mU=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-648-HSdQD7iqPvK6uQnWQ5wOaA-1; Mon, 20 Feb 2023 13:56:40 -0500
X-MC-Unique: HSdQD7iqPvK6uQnWQ5wOaA-1
Received: from smtp.corp.redhat.com (int-mx06.intmail.prod.int.rdu2.redhat.com
 [10.11.54.6])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 58CFF802D2E
 for <grub-devel@gnu.org>; Mon, 20 Feb 2023 18:56:40 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.192.42])
 by smtp.corp.redhat.com (Postfix) with ESMTP id B6A4C2166B26;
 Mon, 20 Feb 2023 18:56:39 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: kraxel@redhat.com,
	Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v2 0/7] Add basic Boot Loader Interface support
Date: Mon, 20 Feb 2023 19:56:23 +0100
Message-Id: <20230220185630.1404033-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.6
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 20 Feb 2023 18:56:49 -0000


This is a step towards supporting unified kernel images (UKI) in Grub.

Add a new module named bli, which provides a command with the same name.
It implements a small but quite useful part of the Boot Loader Interface
[0].  This interface uses EFI variables for communication between the
boot loader and the operating system.

This module sets two EFI variables under the vendor GUID
4a67b082-0a4c-41cf-b6c7-440b29bb8c4f:

- LoaderInfo: contains GRUB + <version number>.
  This allows the running operating system to identify the boot loader
  used during boot.

- LoaderDevicePartUUID: contains the partition UUID of the
  EFI System Partition (ESP). This is used by
  systemd-gpt-auto-generator [1] to find the root partitions (and
  others too), via partition type IDs [2]. This is especially useful for
  UKIs, where the kernel command line is fixed and usually does not
  contain any information about the root partition.

This module is only available on EFI platforms.

[0] https://systemd.io/BOOT_LOADER_INTERFACE/
[1] https://www.freedesktop.org/software/systemd/man/systemd-gpt-auto-generator.html
[2] https://uapi-group.org/specifications/specs/discoverable_partitions_specification/

v2:
- Addressed comments from Daniel
- Added a print function for gpt guids
- Added integer overflow check in UTF16 conversion
- Added config drop-in file that loads the module on EFI

v1:
https://mail.gnu.org/archive/html/grub-devel/2023-01/msg00104.html

Oliver Steffen (7):
  efi: add grub_efi_set_variable_with_attributes
  efi: check for integer overflow in string conversion
  Add a module for the Boot Loader Interface
  util/grub.d: activate bli module on EFI
  partmap/gpt: add print function for guids
  commands/probe: use grub_gpt_part_guid_snprint
  commands/bli: use grub_gpt_part_guid_snprint

 grub-core/Makefile.core.def             |   6 +
 grub-core/commands/bli.c                | 209 ++++++++++++++++++++++++
 grub-core/commands/probe.c              |  11 +-
 grub-core/kern/efi/efi.c                |  25 ++-
 grub-core/partmap/gpt.c                 |  13 ++
 include/grub/efi/api.h                  |   5 +
 include/grub/efi/efi.h                  |   6 +
 include/grub/gpt_partition.h            |   6 +
 util/grub.d/25_boot_loader_interface.in |  34 ++++
 9 files changed, 300 insertions(+), 15 deletions(-)
 create mode 100644 grub-core/commands/bli.c
 create mode 100644 util/grub.d/25_boot_loader_interface.in

-- 
2.39.2


