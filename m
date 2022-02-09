Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHqe2-0007YR-FE
	for mharc-grub-devel@gnu.org; Wed, 09 Feb 2022 12:20:42 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42972)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nHqdj-0007X8-PA
 for grub-devel@gnu.org; Wed, 09 Feb 2022 12:20:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:24558)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nHqdh-0004Wn-1C
 for grub-devel@gnu.org; Wed, 09 Feb 2022 12:20:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1644427220;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0we9+5gp3oX2ygZtDSko3s/kIZbFVMMJOtcxtZsrckQ=;
 b=hB7EkRPbT0w8irWrJ738jOysh0h4E2VtBqcz/FfhD+ztwmgELp0aSqMQlE/ZJEwwRhe6u/
 HD/SX548KvnKsAxNqI7FVIbC6xtPbjbpQZt6GIzhbVsCVsqb86VFfcrgqjOFb6n+lCqRr5
 nqHM89Gpf3Gv4OGZsbYgUpAD+21w9Dw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-421-hfcAOzZPNFqAHGJ7S4mlvg-1; Wed, 09 Feb 2022 12:20:16 -0500
X-MC-Unique: hfcAOzZPNFqAHGJ7S4mlvg-1
Received: by mail-wr1-f71.google.com with SMTP id
 e1-20020adfa741000000b001e2e74c3d4eso1351036wrd.12
 for <grub-devel@gnu.org>; Wed, 09 Feb 2022 09:20:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=0we9+5gp3oX2ygZtDSko3s/kIZbFVMMJOtcxtZsrckQ=;
 b=uyrYe/ncEyVWqZhpaInwfDRzAmSmLp7kdM/tNPx92xOmcN9LrF/fRBvlQtFQ4Bi+5p
 iCROaju3IFrFdq6PtrRybpDmtM9C2wVyGtfllyFcG9QL8Vw2iGbOlDsEghfs5MAZHc0M
 9kzGEEcuHTjQfjhqwj8M3pfe8lzMv52YWyIlW88avIb+JYrTmrwbDvyXM4crlx2y0qP7
 uNXTnXOHoh+Cqj7UYEOy5GfwBXEQ6t5ugsGRUS1mONDZL1u814KsI9SUP4meBb5vjD+j
 KCIs0isNw4BTlUZNBDVNporlFct0E8TFQMLffJ2GsjKIjl2kXUvjiIxUbRRVGJnhdMwg
 T81A==
X-Gm-Message-State: AOAM532R4Unttm+kFyXuL5RwdytqwvV35lAuNQ40RbxUrzrXynYvfMMH
 AWNjkdga/zNU0ZyR4u1NT+eC4+NS4h0mX1RfuhEXQpEHPnmT2I9hidJvA15qGx1qhZDbEdl+rtR
 zWb/vUV7RIzo=
X-Received: by 2002:a05:6000:186e:: with SMTP id
 d14mr132372wri.106.1644427215794; 
 Wed, 09 Feb 2022 09:20:15 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzmSu/Rpbb0wtDet4BQZwFiMjLt5NmV2UNZsFtHZTa+e1yC9PERn9FoWkSBBQu7jtvp62Rhag==
X-Received: by 2002:a05:6000:186e:: with SMTP id
 d14mr132352wri.106.1644427215470; 
 Wed, 09 Feb 2022 09:20:15 -0800 (PST)
Received: from [192.168.1.40] (82-64-217-13.subs.proxad.net. [82.64.217.13])
 by smtp.gmail.com with ESMTPSA id u12sm2271854wrw.32.2022.02.09.09.20.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Feb 2022 09:20:14 -0800 (PST)
Message-ID: <38f96fe4-f846-e2d6-8b44-90444cab3e61@redhat.com>
Date: Wed, 9 Feb 2022 18:20:14 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.4.0
Subject: Re: [PATCH v1] efi: make sure EFI disk controllers are connected when
 discovering devices
To: Alexander Graf <agraf@csgraf.de>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Benjamin Herrenschmidt <benh@kernel.crashing.org>
References: <20220208105615.97192-1-rmetrich@redhat.com>
 <2be34079-a56d-0e9b-b406-608fb63e77ac@csgraf.de>
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
In-Reply-To: <2be34079-a56d-0e9b-b406-608fb63e77ac@csgraf.de>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rmetrich@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: fr-FR
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 09 Feb 2022 17:20:37 -0000

Hi,

I observed no slowdown at all with the new code.

I was thinking of the same, i.e. trying to find the device and perform a 
discovery if not found but there is some sort of caching mechanism 
inside Grub regarding devices which prevents Grub from working at all if 
the device list already have been initialized. So in the end, this would 
require modifying the code too much.

If you fear there is some impact on performances, then I may introduce a 
compilation option instead and not ship the code by default.

Renaud.

Le 2/9/22 à 14:16, Alexander Graf a écrit :
>
> On 08.02.22 11:56, Renaud Métrich wrote:
>> When efi.quickboot is enabled on VMWare (which is the default for
>> hardware release 16 and later), it may happen that not all EFI devices
>> are connected. Due to this, browsing the devices in make_devices() just
>> fails to find devices, in particular partitions for a given disk.
>> This typically happens when network booting, then trying to chainload to
>> local disk (this is used in deployment tools such as Red Hat Satellite).
>>
>> This patch makes sure all controllers are connected before enumerating
>> the disks. It blindly calls the EFI ConnectController function with
>> recursive option and just ignores the result, which is 0 (EFI_SUCCESS)
>> or 14 (EFI_NOT_FOUND) when the handle is not a controller.
>>
>> Signed-off-by: Renaud Métrich <rmetrich@redhat.com>
>
>
> Isn't this going to slow down most normal boots? Is there a way we can 
> only try harder to find devices once the "fast path" is exhausted? 
> This could be useful for other systems as well, where we could delay 
> probing for floppy drives until such a point.
>
> I'm thinking of something akin to udev_settle. You typically search 
> for devices by UUID. If you find the UUID, all is good. If you don't, 
> invoke the "try to find additional devices" path.
>
>
> Alex
>
>
>> ---
>>   grub-core/disk/efi/efidisk.c | 10 ++++++++++
>>   grub-core/kern/efi/efi.c     | 13 +++++++++++++
>>   include/grub/efi/efi.h       |  5 +++++
>>   3 files changed, 28 insertions(+)
>>
>> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
>> index f077b5f55..0b16c3868 100644
>> --- a/grub-core/disk/efi/efidisk.c
>> +++ b/grub-core/disk/efi/efidisk.c
>> @@ -387,6 +387,16 @@ static void
>>   enumerate_disks (void)
>>   {
>>     struct grub_efidisk_data *devices;
>> +  unsigned i;
>> +  grub_efi_handle_t *handles;
>> +  grub_efi_uintn_t num_handles;
>> +
>> +  /* Prior to enumerating, make sure all EFI devices are connected */
>> +
>> +  handles = grub_efi_locate_handle (GRUB_EFI_ALL_HANDLES,
>> +                    NULL, NULL, &num_handles);
>> +  for (i = 0; i < num_handles; i++)
>> +    (void) grub_efi_connect_controller(handles[i], NULL, NULL, 1);
>>       devices = make_devices ();
>>     if (! devices)
>> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
>> index 18858c327..bdfff3dd0 100644
>> --- a/grub-core/kern/efi/efi.c
>> +++ b/grub-core/kern/efi/efi.c
>> @@ -95,6 +95,19 @@ grub_efi_locate_handle 
>> (grub_efi_locate_search_type_t search_type,
>>     return buffer;
>>   }
>>   +grub_efi_status_t
>> +grub_efi_connect_controller (grub_efi_handle_t controller_handle,
>> +                 grub_efi_handle_t *driver_image_handle,
>> +                 grub_efi_device_path_protocol_t 
>> *remaining_device_path,
>> +                 grub_efi_boolean_t recursive)
>> +{
>> +  grub_efi_boot_services_t *b;
>> +
>> +  b = grub_efi_system_table->boot_services;
>> +  return efi_call_4 (b->connect_controller, controller_handle,
>> +             driver_image_handle, remaining_device_path, recursive);
>> +}
>> +
>>   void *
>>   grub_efi_open_protocol (grub_efi_handle_t handle,
>>               grub_efi_guid_t *protocol,
>> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
>> index fc723962d..62dbd9788 100644
>> --- a/include/grub/efi/efi.h
>> +++ b/include/grub/efi/efi.h
>> @@ -32,6 +32,11 @@ EXPORT_FUNC(grub_efi_locate_handle) 
>> (grub_efi_locate_search_type_t search_type,
>>                        grub_efi_guid_t *protocol,
>>                        void *search_key,
>>                        grub_efi_uintn_t *num_handles);
>> +grub_efi_status_t
>> +EXPORT_FUNC(grub_efi_connect_controller) (grub_efi_handle_t 
>> controller_handle,
>> +                      grub_efi_handle_t *driver_image_handle,
>> +                      grub_efi_device_path_protocol_t 
>> *remaining_device_path,
>> +                      grub_efi_boolean_t recursive);
>>   void *EXPORT_FUNC(grub_efi_open_protocol) (grub_efi_handle_t handle,
>>                          grub_efi_guid_t *protocol,
>>                          grub_efi_uint32_t attributes);
>


