Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jhB6Z-0005ae-H2
	for mharc-grub-devel@gnu.org; Fri, 05 Jun 2020 08:05:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57228)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jhB6X-0005Zu-OI
 for grub-devel@gnu.org; Fri, 05 Jun 2020 08:05:45 -0400
Received: from us-smtp-delivery-1.mimecast.com ([207.211.31.120]:20208
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jhB6W-0003EZ-2V
 for grub-devel@gnu.org; Fri, 05 Jun 2020 08:05:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1591358741;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Al9eKaMMqbaURNK+6lcn64gBUqF2l+AcxPEUzf/dO3s=;
 b=KHrM6qy5tATKxSCRX6aVd8WudgkGo1avgcPq9Na1c1Z+n7lSBgaf6usv9XhsEaTw9COb5a
 B5/vhBZEHaOBws7NT2zWQLooH21ZyuSjyBPPxJuPREI/1XwEI2VJuF4E3ESs/3fKglNCh4
 mKb92DUMie8KsaQuiJ/oxW1xpCyyJEY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-149-sN1Cy8EINjikCYRerFlBKA-1; Fri, 05 Jun 2020 08:05:27 -0400
X-MC-Unique: sN1Cy8EINjikCYRerFlBKA-1
Received: by mail-wm1-f70.google.com with SMTP id x6so2937179wmj.9
 for <grub-devel@gnu.org>; Fri, 05 Jun 2020 05:05:27 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=Al9eKaMMqbaURNK+6lcn64gBUqF2l+AcxPEUzf/dO3s=;
 b=kf9U9h+BeA26ses4ZubnZcZrQRSWhQWAEaOkWUQWffJ40UlJ0QhRWfSKDarEfCD/W1
 FxX/rekwoBF4Qli9zjAMnXP0thK4X85S+ZxltLo7nE1hqzYE3xhGdQREW4+dH/Rl7FmD
 Kixl8ySQcP83HOrCD0+bFXzqamSqsVtxw5eW9bYncM9fGytLogxa0hZBiqWk2gNbJFtr
 0LwQ+olnZ+ZG9hwcaej7/NosM2vdqm5LjcyHuEuqrMDf7NXH2KJpdLhkdoFRAe1lM8RZ
 eAEVrUCM0ZFp/0Cw0W15uf8Exw5zLk0VzY7g8f1Y47Rf+n6jZdcwGcsxOiCKyZuq1+pj
 qiOQ==
X-Gm-Message-State: AOAM531BrnnAYK7fHRhysPXPf27JVGhQbZ7sDl2I53jfWsjBLWneqFkF
 kSF0XNU20sbIJoElxuQFZCJtYObnyfeEGukvdY/vjO6cA3ZObUlC4/MOjoJ4v+AV/XZNkuXc4v4
 9hgOiP+r2Nik=
X-Received: by 2002:a05:6000:1083:: with SMTP id
 y3mr8939642wrw.425.1591358726345; 
 Fri, 05 Jun 2020 05:05:26 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzv8bIAA6c5jsyhIFTE/USj4+KQ8YTkTaB+/neNNv7/5xlLtZogUHLVZhoa/5kj5vvMP7IboQ==
X-Received: by 2002:a05:6000:1083:: with SMTP id
 y3mr8939619wrw.425.1591358726103; 
 Fri, 05 Jun 2020 05:05:26 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id s132sm11649250wmf.12.2020.06.05.05.05.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 05 Jun 2020 05:05:25 -0700 (PDT)
Subject: Re: [PATCH 3/4] efinet: UEFI IPv6 PXE support
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Michael Chang <mchang@suse.com>
References: <20200604073326.3255847-1-javierm@redhat.com>
 <20200604073326.3255847-4-javierm@redhat.com>
 <CAChj19OidHbQnfReG2OF-hbo6gCtXut6fBPaJ4kqKDDp3H6GtQ@mail.gmail.com>
 <20200605021552.GA3688@mercury>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <4aa05008-3204-1b41-f7cb-04b565de3f7b@redhat.com>
Date: Fri, 5 Jun 2020 14:05:24 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20200605021552.GA3688@mercury>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=207.211.31.120; envelope-from=javierm@redhat.com;
 helo=us-smtp-1.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/05 03:07:04
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 05 Jun 2020 12:05:46 -0000

[adding Peter Jones as Cc that I forgot when sending the patches]

On 6/5/20 4:15 AM, Michael Chang wrote:
> On Thu, Jun 04, 2020 at 01:37:52PM +0200, Thomas Frauendorfer wrote:
>> Hi,
>>
>> You replace the 'unused[52]' field before dhcp_discover with 51 bytes.
>> While the UEFI spec also defines the EFI_PXE_BASE_CODE_MODE struct in
>> this way it also specifies that an EFI_IP_ADDRESS is 16-byte buffer
>> aligned on a 4-byte boundary.
> 
> True.
> 
>> So there should probably be a grub_efi_uint8_t between tos and
>> station_ip to ensure the correct alignment
>
> You're probably right if the data type for `station_ip` is
> `grub_efi_pxe_ip_address_t`, but here it is `grub_efi_ip_address_t` declared
> as:
> 
>   typedef grub_uint8_t grub_efi_ip_address_t[8] __attribute__ ((aligned(4)));
> 
> So the compiler would have been taking care of the alignment already ...
>

Right, I don't think we need an explicit padding here for that reason.

> By the way, I found the mentioned hunk is different to what was posted on the
> list[1], which had relevant fields like this:
> 
>   grub_uint8_t using_ipv6;
>   grub_uint8_t unused[16];
>   grub_efi_pxe_ip_address_t station_ip;
>   grub_efi_pxe_ip_address_t subnet_mask;
> 
> Maybe Javier could help to shed some light on why the change was made ? Though
> I'm not against it, I'm still interested to know about it if they have any
> other concern or in case anything could be missing here. :)
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2016-08/msg00003.html
>

Yes, I decided to post the patches that we were carrying in our package, even
when they diverge a little bit from your original patches. I did that because
is what we have been testing for years and also contain some fixes for issues
found by Peter.

He was also the one who changed the definitions of these structures. I think
that was to make them more complete and closer to the spec, but he can
comment if I got the intention wrong.

I can post your original patches and then the squashed changes separately as
a follow-up if you prefer it that way.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


