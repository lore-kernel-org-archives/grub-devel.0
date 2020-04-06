Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLO77-000367-Ea
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2020 05:32:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42896)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jLO73-00035k-5T
 for grub-devel@gnu.org; Mon, 06 Apr 2020 05:32:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jLO70-0004wo-Dj
 for grub-devel@gnu.org; Mon, 06 Apr 2020 05:32:12 -0400
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:32361
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jLO6z-0004vF-V7
 for grub-devel@gnu.org; Mon, 06 Apr 2020 05:32:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1586165527;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=k3hBqKeKK2GyIrYpUEXZjdLWDXEPgyV59Tf8smyPZUA=;
 b=C/bPmm6J81Za8U+tFikOHKEeDv8hwjbaWVBY7SRg4cobIWfaj0eli/iX4RyZR649YePccf
 CNjJ2dlBtRmh07VszuDkrOVtXmrIlLt+gL9JU9jvqEJmHmqKsOVU8Wd1GWQmBde7zUlFZY
 YmSdu+53N2odXSC4a2DZWMBwdN6J9F4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-62-RKuUQHTyMuCxs2PQdtcFZw-1; Mon, 06 Apr 2020 05:32:04 -0400
X-MC-Unique: RKuUQHTyMuCxs2PQdtcFZw-1
Received: by mail-wm1-f69.google.com with SMTP id l13so4690089wme.7
 for <grub-devel@gnu.org>; Mon, 06 Apr 2020 02:32:03 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=k3hBqKeKK2GyIrYpUEXZjdLWDXEPgyV59Tf8smyPZUA=;
 b=kRAFLqf59LzxvpUB7JFTGRoN/pC3VpcbLgT6Gxfkdz7WfHqyIYQUPCjsA4yHfbVm7F
 AieBxkCxJIAsjBDnMMyU88/63hKtfME7rXa4bCM9qvkrOz+U9hSe4xpjedNSkyHJJLB/
 Too/C5853cEF3EdiI5DRy8Nl1fsj9T8AKbGeKkNunqymTWZ0fTn7m5pb+BtsrR8j5e1v
 xUWNJc7HdiHBwVoZJkLGx4UDHvcwxvwPcR3F+ByCtOuQyZqbDvU1mbnrdRjUWVlHN059
 a3hGWtpSrbUXovYs6tmS1NGJXQkWwto5Zsc0wNhsZcs38u/g9Pn4Rn8di4FwkwTgHgcZ
 SbYw==
X-Gm-Message-State: AGi0PuZI886P2+3ved60VzJdLKqlMfvoydoYpOT2YyY+KquXsl1Nkn7J
 7L7MN3aRsIhoAz1oHG1Z70TGwSEPF/JxAkaYHBgc5gVkk6fsr04FuCZ4m0nt4h8VvwDNHAPzqD4
 3sxhc0mThPk8=
X-Received: by 2002:a05:600c:2046:: with SMTP id
 p6mr8681990wmg.177.1586165522940; 
 Mon, 06 Apr 2020 02:32:02 -0700 (PDT)
X-Google-Smtp-Source: APiQypJ4jjvpnjhV4eEZaAsgHv8J7BMu80eiRiNsfWJ1vbN/isQT/8hkfYAemE8YXr+or1rvrQNTqw==
X-Received: by 2002:a05:600c:2046:: with SMTP id
 p6mr8681970wmg.177.1586165522692; 
 Mon, 06 Apr 2020 02:32:02 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id 91sm20070930wrf.79.2020.04.06.02.32.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 06 Apr 2020 02:32:02 -0700 (PDT)
Subject: Re: [PATCH 01/10] i386: Make pmtimer tsc calibration not take 51
 seconds to fail
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>
References: <20200313190642.822157-1-javierm@redhat.com>
 <20200313190642.822157-2-javierm@redhat.com>
 <20200403164018.anx6lb2coqiieoem@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <32cb54f9-a0b9-9c77-46c0-92807cdcd32b@redhat.com>
Date: Mon, 6 Apr 2020 11:32:01 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200403164018.anx6lb2coqiieoem@tomti.i.net-space.pl>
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
X-List-Received-Date: Mon, 06 Apr 2020 09:32:17 -0000

Hello Daniel,

On 4/3/20 6:40 PM, Daniel Kiper wrote:

[snip]

>>
>> I've also tested this outcome on a real Intel Xeon E3-1275v3 on an Intel
>> Server Board S1200V3RPS using the SDV.RP.B8 "Release" build here:
>> https://firmware.intel.com/sites/default/files/UEFIDevKit_S1200RP_vB8.zip
>>
>> Signed-off-by: Peter Jones <pjones@redhat.com>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> 
> It seems to me that this is very similar or even the same patch to
>   https://lists.gnu.org/archive/html/grub-devel/2018-02/msg00067.html
>

Yes. Since we have been carrying our patches for a long time, before
posting any patch I search in the mailing list if it was previously
proposed and try to address any issues that were pointed out there.

In the future I'll explicit mention this and refer to the old thread
if that's the case.
 
> If yes I had some comments which were never resolved:
>   https://lists.gnu.org/archive/html/grub-devel/2018-02/msg00078.html
>
> If you take my comments into account I am happy to get it into 2.06.
>

I think that addressed most of them. I noticed now that I forgot to add
some comments that you asked to explain why some values were chosen. I
don't know the answer so I'll ask Peter about it and post a new version.
 
> Daniel
> 
Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


