Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUYB9-0007WD-7F
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2021 13:10:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58062)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1lUYB7-0007Si-8i
 for grub-devel@gnu.org; Thu, 08 Apr 2021 13:10:49 -0400
Received: from us-smtp-delivery-124.mimecast.com ([63.128.21.124]:51608)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1lUYB4-0006aC-A3
 for grub-devel@gnu.org; Thu, 08 Apr 2021 13:10:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1617901839;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KKnVf3UL7ZZaWCb8J0UGUL3Q90FM3J61LoYO3A2jCAs=;
 b=ZipCEyiCgydQlUbvo+aICnX4zBLkrcf0NVBvEMBESwcWz+j1A+IPpToYPw9PEqu+eIlasN
 +TgnVNMG1WtscAgHNEhgRNF9/6XjmZmJvlqNqLPDZZeiE6Vh9TTmQiziEBQKfqxwZ2ER3p
 rdPO+AVRvuNUoLz0MM6+JYAHdg3852g=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-488-I04hT3yRNdqAR4wVeN-dKQ-1; Thu, 08 Apr 2021 13:10:34 -0400
X-MC-Unique: I04hT3yRNdqAR4wVeN-dKQ-1
Received: by mail-wr1-f71.google.com with SMTP id z6so1253702wrh.11
 for <grub-devel@gnu.org>; Thu, 08 Apr 2021 10:10:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=KKnVf3UL7ZZaWCb8J0UGUL3Q90FM3J61LoYO3A2jCAs=;
 b=BxAGZNk8cgB6dfceBRtyQDIfmC6mIyEerr+VTFMNtdZchGdK8Y4r9msrRj3QixTfjL
 L/lPfoDDIKOiqws/HN7EDULPuiEjiUW85dnkj5Hb2SEg9Jk3s5wBTqMYjFvb41DZRZGh
 Lzbyk52gvhOTJ8TMlbYpljefLuBeFDp7jUFQxJ1pKOdH6Q+jpxIfFZtOzQR2Vp0Ed3Zz
 YucU675Mc7JDD4YUd8tpbDK0LBz6OfLqkXQmt18gsEKXl7PZ8BoTcG7/yMvUTt1EQv0y
 /PyDI3Nzjg35LWOM+uF2ouTk6JwKiVhGWipjgASPOjGOrDXFam3fwvFB5GTu3wppQ0bj
 VsgA==
X-Gm-Message-State: AOAM533VnVr2N2ASuJP22PBZV0S8znrkTmJHYxIWojJgiKOR1cjwwu0p
 FC7iPP1pmreCeTSpTGHmPndWNtD+jhBZUSDF9x5Z84mIfyblWkgIftRKjl/jgePWUcnPm7c16R7
 UJkqVfKForJQ=
X-Received: by 2002:a5d:610f:: with SMTP id v15mr13100008wrt.236.1617901833320; 
 Thu, 08 Apr 2021 10:10:33 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJxsthn0ffRkweIXoYV9BAsv/gy/OPQsFmfeohTD6NJidwZpybqXFz8NBQDKN1hVqwFL0xJf3A==
X-Received: by 2002:a5d:610f:: with SMTP id v15mr13099964wrt.236.1617901833104; 
 Thu, 08 Apr 2021 10:10:33 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id n6sm16497928wrt.22.2021.04.08.10.10.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 08 Apr 2021 10:10:31 -0700 (PDT)
Subject: Re: GRUB error: unknown filesystem on ia64
To: The development of GNU GRUB <grub-devel@gnu.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Sergei Trofimovich <slyfox@gentoo.org>,
 debian-ia64 <debian-ia64@lists.debian.org>, Peter Jones <pjones@redhat.com>
References: <c71dabe0-797f-b9bf-72e9-743099923be8@physik.fu-berlin.de>
 <20210326180133.z5qjvtwt7loxvuqt@tomti.i.net-space.pl>
 <db423fc8-2cfd-4485-eff5-a3b725223294@physik.fu-berlin.de>
 <20210326184315.awfdlparysi3hqii@tomti.i.net-space.pl>
 <c13ee7b5-3c32-67de-593a-219bd5653fb9@physik.fu-berlin.de>
From: Javier Martinez Canillas <fmartine@redhat.com>
Message-ID: <d4801d36-7f5e-add9-152d-dcc2b4612860@redhat.com>
Date: Thu, 8 Apr 2021 19:10:30 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <c13ee7b5-3c32-67de-593a-219bd5653fb9@physik.fu-berlin.de>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=fmartine@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=63.128.21.124; envelope-from=fmartine@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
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
X-List-Received-Date: Thu, 08 Apr 2021 17:10:49 -0000

[ adding Peter Jones who authored the patch ]

On 4/8/21 6:45 PM, John Paul Adrian Glaubitz wrote:
> Hi Daniel!
> 
> On 3/26/21 7:43 PM, Daniel Kiper wrote:
>>> The address pointing to the modules within the GRUB core.img no longer matches
>>> the actual position of the modules. Hence, GRUB can't load the built-in modules
>>> anymore.
>>
>> Ahhh... OK, great. So, only one bug to fix... :-)
> 
> Any news on this? I assume this should be trivial to fix when considering just the

Not yet, sorry. I discussed a little bit with Peter yesterday but it's strange
that only affects ia64 and not x64. I'll try to take a look at this next week.

> addresses where the modules get loaded to and the pointer is pointing to needs to
> be fixed.
> 
> Adrian
> 

Best regards,
Javier


