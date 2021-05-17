Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1liePU-0003tR-R5
	for mharc-grub-devel@gnu.org; Mon, 17 May 2021 10:39:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59812)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1liePT-0003op-Pa
 for grub-devel@gnu.org; Mon, 17 May 2021 10:39:55 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:51277)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1liePP-0005j9-30
 for grub-devel@gnu.org; Mon, 17 May 2021 10:39:55 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1621262389;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wZS/GrsBmIysfhfLmwGCBZUEm8XeSuHOJf3Eic0TepU=;
 b=c5rg7QfVhOTDaep6tQjdBTtIPK8PSrF25ve72dYHV9Er39d6tUBTfkI5CMBWYRwv0TLrwb
 N/g9DtLjuezvQxBvHsq6aHs3hkZCqITEaXP9XtUt1YetL9HucbGtrWNUefleoN2/Ev+/vU
 9XNPQrZDwDwL6ulgETwqyB/O+Ing2fo=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-428-5VTzo-5iPEeU5gm-gFYf3g-1; Mon, 17 May 2021 10:39:47 -0400
X-MC-Unique: 5VTzo-5iPEeU5gm-gFYf3g-1
Received: by mail-wr1-f69.google.com with SMTP id
 4-20020adf80040000b029010cab735fdeso3895275wrk.14
 for <grub-devel@gnu.org>; Mon, 17 May 2021 07:39:46 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=lJAX/qReG5Lquw0OB0F9092glBVCOlszpQP8Arb3H3E=;
 b=mmL0pAHKayKStDQkYWWVnLKaxjX2bkT3vxZ4JYfKADER26aIg8fh3ghxYGz3jUqCnG
 CSyok1N709nPuAFkPTw4BPTlpsHzhKUWijGcEdrTl8nkqJPf0n21Xw2v7jsTSF+wKyiE
 POCuC7FNThEn18XrIqYkabz3Lhw5ZtjAD2y2D8ichcUzu5z+BRLrRdzXemWtCyNZeuz5
 r5i1D5vyMPGl3i/YEHNGrsM0IlZOYQWqnDm4BY6Fu3CVgyrTLNnAD1zE3aUMYuta4Cnw
 C/5IRfYiDFg9QoOvK9M+81ac2vXkXWx+X+xcbAa4QOJ/lYt5P3lRY9b9aPcNFzZTWTI2
 29MA==
X-Gm-Message-State: AOAM533lyHyyOalEupeDIea9byKMgoADWac50jIWcOytcNtWIcZ7Pciq
 MhiXeWSdadi8YT25r5oQuMB/s/aEx7Os5cHFDP++UPNzw31Uy3h1+o0Bk3yJsD6yAcdC1LLqeph
 AMTRdE4jzdfo=
X-Received: by 2002:a05:6000:108f:: with SMTP id
 y15mr20450wrw.115.1621262385848; 
 Mon, 17 May 2021 07:39:45 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJy0EQFFDs4bbhiSCH1aQM0P9VrsoLErZgL+de6KkKwYNPX56Z/XV5Hpdf/F0hL3IbJXuLgsgQ==
X-Received: by 2002:a05:6000:108f:: with SMTP id
 y15mr20441wrw.115.1621262385614; 
 Mon, 17 May 2021 07:39:45 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id f20sm17037117wmh.41.2021.05.17.07.39.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 17 May 2021 07:39:44 -0700 (PDT)
Subject: Re: [2.06 RELEASE PATCH v2 3/4] fs/xfs: Add bigtime incompat feature
 support
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Carlos Maiolino <cmaiolino@redhat.com>,
 Eric Sandeen <esandeen@redhat.com>
References: <20210512154616.998242-1-javierm@redhat.com>
 <20210512154616.998242-4-javierm@redhat.com>
 <20210517140952.6fqyjzikhkmneshr@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <58925a49-ee30-ce8b-2803-260481772c54@redhat.com>
Date: Mon, 17 May 2021 16:39:44 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.10.1
MIME-Version: 1.0
In-Reply-To: <20210517140952.6fqyjzikhkmneshr@tomti.i.net-space.pl>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 17 May 2021 14:39:56 -0000

Hello Daniel,

On 5/17/21 4:09 PM, Daniel Kiper wrote:
> On Wed, May 12, 2021 at 05:46:15PM +0200, Javier Martinez Canillas wrote:
>> From: Carlos Maiolino <cmaiolino@redhat.com>
>>
>> The XFS filesystem supports a bigtime feature to overcome y2038 problem.
>> This patch makes the GRUB able to support the XFS filesystems with this
>> feature enabled.
>>
>> The XFS counter for the bigtime enabled timestamps starts on 0, which
>> translates to GRUB_INT32_MIN (Dec 31 20:45:52 UTC 1901) in the legacy
>> timestamps. The conversion to unix timestamps is made before passing the
>> value to other GRUB functions.
>>
>> For this to work properly, GRUB requires to access flags2 field in the
>> XFS ondisk inode. So, the grub_xfs_inode structure has been updated to
>> the full ondisk inode size.
> 
> s/the full ondisk inode size/cover full ondisk inode/?
>

Ok.
 
>> This patch is enough to make the GRUB work properly with files that have
>> timestamps with values up to GRUB_INT32_MAX (Jan 19 03:14:07 UTC 2038).
> 
> This paragraph contradicts a bit what was said in the first paragraph...
>
>> Any file with a timestamps bigger than this will overflow the counter,
>> causing GRUB to show wrong timestamps. This is not really different than
>> the current situation, since the timestamps in GRUB are 32-bit values.
> 
> Err... I think this is incorrect right now because the patch before this
> one fixed the issue. So, this paragraph should be dropped. There is only
> one question: are the changes here sufficient to have full XFS bigtime
> support in the GRUB? I think they are...
>

Yes, sorry about that. Originally Carlos' series had this patch before 1/4
and I re-arranged them in the series because made more sense to first add
the 64-bit support in GRUB core and then the XFS support. I'll drop this.

[snip]

>>
>>  static grub_dl_t my_mod;
>>
>> -
>> -
>

Ok.
 
> Could you drop this change?
> 
>>  static int grub_xfs_sb_hascrc(struct grub_xfs_data *data)
>>  {
>>    return (data->sblock.version & grub_cpu_to_be16_compile_time(XFS_SB_VERSION_NUMBITS)) ==
>> @@ -950,7 +957,6 @@ grub_xfs_mount (grub_disk_t disk)
>>    return 0;
>>  }
>>
>> -
> 
> Ditto...
>

Ok.
 
>>  /* Context for grub_xfs_dir.  */
>>  struct grub_xfs_dir_ctx
>>  {
>> @@ -958,6 +964,39 @@ struct grub_xfs_dir_ctx
>>    void *hook_data;
>>  };
>>
>> +/* Bigtime inodes helpers */
>> +
>> +#define NSEC_PER_SEC 1000000000L
>> +#define XFS_BIGTIME_EPOCH_OFFSET (-(grub_int64_t)GRUB_INT32_MIN)
> 
> I think starting from here you forgot to take into account my comments...
>

Oh, I did indeed miss these comments... sorry, I'll fix them in v3.

Best regards, -- 
Javier Martinez Canillas
Software Engineer
New Platform Technologies Enablement team
RHEL Engineering


