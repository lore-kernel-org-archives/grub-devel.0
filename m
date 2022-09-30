Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oeHNf-0002Zs-Jq
	for mharc-grub-devel@gnu.org; Fri, 30 Sep 2022 10:52:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58330)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1oeHNT-0002Wx-PY
 for grub-devel@gnu.org; Fri, 30 Sep 2022 10:52:42 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:48102)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1oeHNR-00035z-BO
 for grub-devel@gnu.org; Fri, 30 Sep 2022 10:52:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1664549550;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=R+4D9DEM25oM2EIpECLjirb6abv/9XABSZYFmupbrTE=;
 b=Q8dnW19QeLEoSTAYdBsD3P/KJwD6Y5EaE4CKMlPNUBP/ypqxTr+YJMEVvjUAFRlo4CYv8N
 /G5tWQA15i+4Yj2GysmEMcIXVvDKfM6nZZV2Ew5lx6jDXs4anGIPFG/d+o94XoOigCUn7K
 RddkEJIfTztZoOzWm3xi/AGO9gjVLlk=
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-287-8Ua2MlcSOkWUJb6rlJQODQ-1; Fri, 30 Sep 2022 10:51:19 -0400
X-MC-Unique: 8Ua2MlcSOkWUJb6rlJQODQ-1
Received: by mail-lj1-f199.google.com with SMTP id
 o22-20020a2e90d6000000b0026b8a746a9dso1367400ljg.6
 for <grub-devel@gnu.org>; Fri, 30 Sep 2022 07:51:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:mime-version:from:x-gm-message-state
 :from:to:cc:subject:date;
 bh=R+4D9DEM25oM2EIpECLjirb6abv/9XABSZYFmupbrTE=;
 b=4fdIhvVmo9XwOpy4IB8y3C8eCZrSlnB1Pkrzv5KXnOci/Qq1JKWh+LM2G/zrNvZ9Kl
 evvNbFYb9xqwge258qhd4Hb4NjLzitggWM/gaziiSOPDShH8ae8PWaQ86RSCT4i8Y2kT
 P8YG5stAPa9ge5+DhqfYpGKFe7q3ZUZwp3fYaAYmMbQdxna4YHhNxl51PqZQOg9gdOQU
 PYCkX/YLWeIc1KdjwuvcHlUCmsTZ7w4b5SI0jee3XxwBjkzP9pUzF4VCpHLUdqbcN+qz
 +MK5rJheP0pmLl4JJUM67cmC1QqcbmagbRR1RJX6GEBusZJWGUWe7mmPXg48o+1FGh5o
 l5iA==
X-Gm-Message-State: ACrzQf2o6cGI6LFomHoM5A5aXDPK92tEwzRD62YTvA7TeSbd3V7Jyqm2
 YlOWQIyCKrr4WEYuSow5phwaKrvcbsiaffTvSdodc+3ODisz9bNp8HJwqu/3qwxBoFeQnCo5bex
 ygyTco7IGc/+XEIAwy+CqB3vy7Hg=
X-Received: by 2002:a05:6512:4023:b0:4a2:dec:36ec with SMTP id
 br35-20020a056512402300b004a20dec36ecmr2266332lfb.400.1664549477091; 
 Fri, 30 Sep 2022 07:51:17 -0700 (PDT)
X-Google-Smtp-Source: AMsMyM5880zRrQn+k6+w/lEiYgKWwZfXDHLfs2BXzUQRKrp89Nqpufae0EWiTdyIcEJcPIAvCfKxNtPHhcn/ZU8Puf0=
X-Received: by 2002:a05:6512:4023:b0:4a2:dec:36ec with SMTP id
 br35-20020a056512402300b004a20dec36ecmr2266324lfb.400.1664549476807; Fri, 30
 Sep 2022 07:51:16 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 30 Sep 2022 07:51:15 -0700
From: Oliver Steffen <osteffen@redhat.com>
X-Mailer: git-send-email 2.37.3
MIME-Version: 1.0
Date: Fri, 30 Sep 2022 07:51:15 -0700
Message-ID: <CA+bRGFrwT4nBvghC9J2=iua8LH6d=pfqjfCkfMNSEtDsgPvGyw@mail.gmail.com>
Subject: [PATCH] efi/chainloader: fix device path handed to loaded image
To: grub-devel@gnu.org
Cc: Oliver Steffen <osteffen@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 30 Sep 2022 14:52:42 -0000

Do not split the path on the filesystem into directory
and filename, and do not add them as two separate device
path nodes.  Instead add one node for the full path.

When chain loading an efi binary the path constructed
currently is, for example:
/ACPI(a0341d0,0)/PCI(2,1f)/Sata(0,ffff,0)/File(\efi\Linux)/File(vmlinuz.efi)/EndEntire
This is interpreted by the firmware as:
PciRoot(0x0)/Pci(0x1F,0x2)/Sata(0x0,0xFFFF,0x0)/\efi\Linux/vmlinuz.efi
Which is invalid because it contains a / where a \ belongs.
This / is in fact the device path node separator, and is not part of
any File() path node.
Using one node for the full path on the filesystem results in:
PciRoot(0x0)/Pci(0x1F,0x2)/Sata(0x0,0xFFFF,0x0)/\efi\Linux\vmlinuz.efi

Signed-off-by: Oliver Steffen <osteffen@redhat.com>
---
 grub-core/loader/efi/chainloader.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/grub-core/loader/efi/chainloader.c
b/grub-core/loader/efi/chainloader.c
index 7557eb269..6276cf491 100644
--- a/grub-core/loader/efi/chainloader.c
+++ b/grub-core/loader/efi/chainloader.c
@@ -170,7 +170,6 @@ make_file_path (grub_efi_device_path_t *dp, const
char *filename)
     }

   /* File Path is NULL terminated. Allocate space for 2 extra characters */
-  /* FIXME why we split path in two components? */
   file_path = grub_malloc (size
 			   + ((grub_strlen (dir_start) + 2)
 			      * GRUB_MAX_UTF16_PER_UTF8
@@ -186,19 +185,12 @@ make_file_path (grub_efi_device_path_t *dp,
const char *filename)
 				  + ((char *) d - (char *) dp));
   grub_efi_print_device_path (d);
   if (copy_file_path ((grub_efi_file_path_device_path_t *) d,
-		      dir_start, dir_end - dir_start) != GRUB_ERR_NONE)
+		      dir_start, grub_strlen(dir_start)) != GRUB_ERR_NONE)
     {
- fail:
       grub_free (file_path);
       return 0;
     }

-  /* Fill the file path for the file.  */
-  d = GRUB_EFI_NEXT_DEVICE_PATH (d);
-  if (copy_file_path ((grub_efi_file_path_device_path_t *) d,
-		      dir_end + 1, grub_strlen (dir_end + 1)) != GRUB_ERR_NONE)
-    goto fail;
-
   /* Fill the end of device path nodes.  */
   d = GRUB_EFI_NEXT_DEVICE_PATH (d);
   d->type = GRUB_EFI_END_DEVICE_PATH_TYPE;
-- 
2.37.3


