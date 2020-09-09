Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kFxdT-0006sI-1p
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2020 06:47:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43530)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kFxdS-0006s9-7S
 for grub-devel@gnu.org; Wed, 09 Sep 2020 06:47:30 -0400
Received: from us-smtp-delivery-124.mimecast.com ([63.128.21.124]:59125)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kFxdP-0007GA-AY
 for grub-devel@gnu.org; Wed, 09 Sep 2020 06:47:29 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1599648444;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lRjXod1SA6ycwIKlv9yuyGQGlZeUmNSuu9Jo/Yg25uM=;
 b=cOeZ3JUTV2fnTVjdlWFA9NVok4tOLuvWoCUpv82cwk+X66VYoDEBpEh8/MwWRp8LqL2PCk
 NHqxa+m5BG1dr3AxYOAxpAU4IDj3E0TJB9dD+4knK5C9q0KT2PpqhETa/el5OOftbMJ6Qb
 bdzDfuB8KVQe7zzvT/iu9lPqG2I3NAU=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-578-oniYcpoIPzeFRYK4EIdf9w-1; Wed, 09 Sep 2020 06:47:23 -0400
X-MC-Unique: oniYcpoIPzeFRYK4EIdf9w-1
Received: by mail-wr1-f69.google.com with SMTP id 33so810470wrk.12
 for <grub-devel@gnu.org>; Wed, 09 Sep 2020 03:47:23 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=lRjXod1SA6ycwIKlv9yuyGQGlZeUmNSuu9Jo/Yg25uM=;
 b=DWQs4uOyr6nrpZXwRfxJ93VdymUYkCqMnY7N9UyydWBETLgkpKydYvj8fw9YWPcyGp
 DfQ+M5RXvxCCM7jZ2WkpWrQ+cdCUcDEMxcYpKsqZ/kEa/kLo/Q3M/TalULaFn5eqJjuQ
 T5388ohFcWmrLspE2yxLKY34/iGgjx89x5F5SgOYNiNnKE2ZQVp2fZPc7WidfT1nVuea
 aT9G4AQQ2hE2MMb/FAYyE+8OsoakFNJWz4zyoWHmf7Y4y81/+3o1b4AP2A4lpiqNluCF
 gjSZ1mgXqGwc/IBLyb33Rw4njybj8Ct67/n7nT3up65utQ48kp/IDsvfXIxcTUjKEVku
 fj8A==
X-Gm-Message-State: AOAM531Y8MD8LmU2IomfpAVC4oTiiGAGzjAzFELoo3lHGHxI/pRegJsX
 p3T/RD/p2mVHy8zfPmMZwfRueLhtvgn9gpa2fTUpFsCSeJOjZrqnM6nfj3YK9PfWLYW1p5YDTJZ
 k5jpsPQ0rKYU=
X-Received: by 2002:a1c:7514:: with SMTP id o20mr320397wmc.76.1599648442322;
 Wed, 09 Sep 2020 03:47:22 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJxpurJSSP3wKcb0CmVhoLzESmrUF66IzRiEpAt4zrLWYsRgo7xVQ+D8hkeGTgY9XXE8OHCdjA==
X-Received: by 2002:a1c:7514:: with SMTP id o20mr320380wmc.76.1599648442059;
 Wed, 09 Sep 2020 03:47:22 -0700 (PDT)
Received: from [192.168.1.58] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id s17sm3670159wrr.40.2020.09.09.03.47.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Sep 2020 03:47:21 -0700 (PDT)
Subject: Re: [PATCH] tftp: roll-over block counter to prevent data packets
 timeouts
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>, Alexey Makhalov <amakhalov@vmware.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
References: <20200901123035.1048013-1-javierm@redhat.com>
 <20200907193609.vc7otpx73kztropt@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <0d1ae251-dc6b-11b8-d82f-0104663a9acc@redhat.com>
Date: Wed, 9 Sep 2020 12:47:20 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.10.0
MIME-Version: 1.0
In-Reply-To: <20200907193609.vc7otpx73kztropt@tomti.i.net-space.pl>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0.001
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Content-Language: en-US
Received-SPF: pass client-ip=63.128.21.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/09 03:25:02
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-1.626, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 09 Sep 2020 10:47:30 -0000

Hello Daniel,

Thanks for the review.

On 9/7/20 9:36 PM, Daniel Kiper wrote:
> On Tue, Sep 01, 2020 at 02:30:35PM +0200, Javier Martinez Canillas wrote:
>> Commit 781b3e5efc3 ("tftp: Do not use priority queue") caused a regression
> 
> Please drop the quotes.
>

Sure, I can do that but I wonder why you don't want the quotes.
That's the convention used in many other projects.

[snip] 

>>
>> Fixes: 781b3e5efc3 ("tftp: Do not use priority queue")
> 
> Please drop this line.
>

Same question here. I think is important information, specially for
downstream since they could allow people to decide whether they need
to backport this patch or not.

[snip] 

>> +       */
>> +      if (grub_be_to_cpu16 (tftph->u.data.block) < ((data->block + 1) & BLK_MASK))
>>  	ack (data, grub_be_to_cpu16 (tftph->u.data.block));
>>        /* Ignore unexpected block. */
>>        else if (grub_be_to_cpu16 (tftph->u.data.block) > data->block + 1)
> 
> I think the fix is incomplete. You should change the line above too.
>

True, thanks for pointing it out.
 
> However, why do not do "((grub_uint16_t) (data->block + 1))" instead of
> "& BLK_MASK" in general?
> 

Indeed. I'll change that and post a v2.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


