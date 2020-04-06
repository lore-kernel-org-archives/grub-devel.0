Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLOae-0005Pv-MC
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2020 06:02:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48787)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jLOab-0005NX-H5
 for grub-devel@gnu.org; Mon, 06 Apr 2020 06:02:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jLOaZ-0002bA-0a
 for grub-devel@gnu.org; Mon, 06 Apr 2020 06:02:44 -0400
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:47148
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jLOaY-0002ah-NS
 for grub-devel@gnu.org; Mon, 06 Apr 2020 06:02:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1586167362;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=s2vBCh2HDUykxN6jLRoch3F9YX4YJwCHOm2Yab8f51Q=;
 b=AvcsqSm+8WRWpTg9yLMxq1reG6rkmxUgmvId5mzmMSRdQnZSZVI1nt1kp7HYzuMxvKaaAs
 b/xUZUOdKbaQxMK3Dy3ycqNmdL1ZGZ3oMk2Rglcz0vdp/VEectqOAb8XNh9rOJ6hfrelsw
 Xi6khiEPMTYcWD1J+nqFDkEksfyTJw0=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-400-q78UBL4BMC-RDRRNfcelqQ-1; Mon, 06 Apr 2020 06:02:40 -0400
X-MC-Unique: q78UBL4BMC-RDRRNfcelqQ-1
Received: by mail-wm1-f70.google.com with SMTP id n127so684346wme.4
 for <grub-devel@gnu.org>; Mon, 06 Apr 2020 03:02:40 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=s2vBCh2HDUykxN6jLRoch3F9YX4YJwCHOm2Yab8f51Q=;
 b=VQWMvJ8RU73f+WQ13xYtHkful5o6KczB/y25OdT9FMVk4eg4gMsXPB+1v8apzAIdqd
 35DBAkdWy4PYC5r+H8jOAjln6kFG6r9EG2vUKCQm7taIfOWMXdojVlYfXmJpVechb8r1
 e1RlcFrnnVVEvluvQ4zbZJ3LSQ+Ppi2W5OYKn47x07iAk3ok6PjOHYQziqyPXW6tkz19
 mvI5vh3aeesWK0mTXtY9+aKBYLvvHyd3JL26hFF5dgKGx4XHcNVdq1c0q0g5/31okE+o
 dBzW7refOJCTH8NmIOUIY75TnobzFeRin3+FVhNkjVSleqzXiKaQtxWfM37D5Cds8l+h
 VPDQ==
X-Gm-Message-State: AGi0PuaGic3KRwULZSUd/ZCDEONHeosyqxpY/DpBncZrdAuh6Ug7Gtlg
 TfdYqkof80OqjFFGau9cyd29HBKoWZRCZfjn9JkMizrXiy/wH94b7bY/GoL5jbwKxSJx5UGggh7
 4Zzg1wONiaLQ=
X-Received: by 2002:a1c:cc0a:: with SMTP id h10mr20746508wmb.127.1586167359328; 
 Mon, 06 Apr 2020 03:02:39 -0700 (PDT)
X-Google-Smtp-Source: APiQypKR3OLEJNEt8ZrBbNkWGEFhJTHPmHw4NLhvc5Not5DZcIGPMI2uC7fbyL4R3HEDH+dNHUl/uA==
X-Received: by 2002:a1c:cc0a:: with SMTP id h10mr20746477wmb.127.1586167358994; 
 Mon, 06 Apr 2020 03:02:38 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id c17sm20404271wrp.28.2020.04.06.03.02.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 06 Apr 2020 03:02:38 -0700 (PDT)
Subject: Re: [PATCH 00/10] Another set of patches from Fedora
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Hans de Goede <hdegoede@redhat.com>,
 "Patch-cc: Peter Jones" <pjones@redhat.com>,
 Steve Langasek <steve.langasek@ubuntu.com>
References: <20200313190642.822157-1-javierm@redhat.com>
 <20200403193434.floqlvzlnalfuae6@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <5a3d7333-9928-c207-79a8-50035fa61c7a@redhat.com>
Date: Mon, 6 Apr 2020 12:02:36 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200403193434.floqlvzlnalfuae6@tomti.i.net-space.pl>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.120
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
X-List-Received-Date: Mon, 06 Apr 2020 10:02:47 -0000

On 4/3/20 9:34 PM, Daniel Kiper wrote:
> On Fri, Mar 13, 2020 at 08:06:32PM +0100, Javier Martinez Canillas wrote:
>> Hello,
>>
>> This is another set of somewhat small patches that we have been carrying in the
>> Fedora package. I found that some of them have already been posted to the list,
>> so for those patches I tried to address the issues pointed out in that version.
>>
>> I'm including all patches in the same set because I think that will make review
>> easier but I can split in smaller patch series if that is preferred.
>>
>> Best regards,
>> Javier
>>
>>
>> Hans de Goede (5):
>>   efi/console: Do not set text-mode until we actually need it
>>   efi/console: Add grub_console_read_key_stroke() helper function
>>   efi/console: Implement getkeystatus() support
>>   kern/term: Make grub_getkeystatus helper funtion available everywhere
>>   kern/term: Accept ESC, F4 and holding SHIFT as user interrupt keys
>>
>> Javier Martinez Canillas (1):
>>   efi/console: Move grub_console_set{colorstate,cursor} higher in the
>>     file
> 
> I think these patches should form one patchset.
>

Thanks a lot for your feedback and comments. I'll split this and also make sure
to update the docs besides addressing the issues you pointed out.
 
>> Peter Jones (3):
>>   i386: Make pmtimer tsc calibration not take 51 seconds to fail
>>   kern: Make it possible to subtract conditions from debug=
>>   module-verifier: make it possible to run checkers on
>>     grub-module-verifierxx.c
>>
>> Steve Langasek (1):
>>   templates: Output a menu entry for firmware setup on UEFI FastBoot
>>     systems
> 
> These should be posted separately, not in patchset...
>

Ok.
 
> Please take into account my comments and repost the patches. I am still
> considering all of them as 2.06 material.
>

Great, thanks again.
 
> Daniel
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


