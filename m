Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYY8h-0004Ek-Fx
	for mharc-grub-devel@gnu.org; Mon, 19 Apr 2021 13:56:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59316)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1lYY8f-0004DG-Rk
 for grub-devel@gnu.org; Mon, 19 Apr 2021 13:56:49 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:55356)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1lYY8d-0000Mm-Da
 for grub-devel@gnu.org; Mon, 19 Apr 2021 13:56:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1618855005;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rZqsKm8lR0nkuGn1PkfNzYVM412OBbirgZIVqXcCbko=;
 b=I0Gbt1BGP9djSRPzfeVepYtQKzGC/GZI9NbpnGSzDaFpvjuxMiEAkNACFY/OIXdj0qtFzz
 UijMIaxisQ5Zy/wOdFQaicyDLFZetbL+kBmA0NC6bt0IWPXLygV6WEg6Vzsywf6bYEgHcs
 H9js3mus0sOcM7bTzHZxXBlzLUDB9vY=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-385-xu_Q0LMzOICvKjhYwhn7Sg-1; Mon, 19 Apr 2021 13:56:43 -0400
X-MC-Unique: xu_Q0LMzOICvKjhYwhn7Sg-1
Received: by mail-wr1-f69.google.com with SMTP id
 h3-20020adfa4c30000b02901027da44a81so9357947wrb.19
 for <grub-devel@gnu.org>; Mon, 19 Apr 2021 10:56:43 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=rZqsKm8lR0nkuGn1PkfNzYVM412OBbirgZIVqXcCbko=;
 b=S3Uhwv94vw+4qqt4Ne2aBOxV5yyEs/Jbs1Tco7ktjcr1q2iHCQ00DQ+bfqtK9A93Hc
 WZJUvMGXTWnHqtGP9ujkzLAXPe9J6O+9hUjRo6TRJZ5Vz7eLNMJvtnMKyL3mjPDXJzRp
 JfciZszZtpUWMRkr6mV3T74hOD1V6Vp18NmzGKeouQkbSWYc+9HaiTaK/BHQhgHtPgiV
 tTUsLc7MNMWTMyDHABZC1SHvpHsPPAdikboH2v6txKjee5ZRLYwgiuDqf5hikRRuIiqX
 qo70SGPAh47YeI96R/ULByIJT5PawkzwPAZftxGA44o1t55XaTtBWTcSOkEsBrBmYhVK
 ypsQ==
X-Gm-Message-State: AOAM531svhduoprGv6ZPzS3EcVMzlPw/HEzvoIafc52l6CM03c12EI7r
 PYZy0+i6Tev4qnTYOgMmzs2i5bjVgFxLJWmf6AD/Bq0t9ZD3sWtoAutw8MLhxghOjD8Dr0wT8+Q
 eeaHDRsc2KPs=
X-Received: by 2002:a1c:f608:: with SMTP id w8mr298716wmc.44.1618855002442;
 Mon, 19 Apr 2021 10:56:42 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzYAIwm/1dnmwPjQsx45FZSSJBM8OwVITC5ofy+h9XoRhdqHktf99xxfrCDdesFWlQ87BFqoQ==
X-Received: by 2002:a1c:f608:: with SMTP id w8mr298700wmc.44.1618855002268;
 Mon, 19 Apr 2021 10:56:42 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id f11sm282053wmc.6.2021.04.19.10.56.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 19 Apr 2021 10:56:41 -0700 (PDT)
Subject: Re: GRUB error: unknown filesystem on ia64
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>
References: <c71dabe0-797f-b9bf-72e9-743099923be8@physik.fu-berlin.de>
 <20210326180133.z5qjvtwt7loxvuqt@tomti.i.net-space.pl>
 <db423fc8-2cfd-4485-eff5-a3b725223294@physik.fu-berlin.de>
 <20210326184315.awfdlparysi3hqii@tomti.i.net-space.pl>
 <c13ee7b5-3c32-67de-593a-219bd5653fb9@physik.fu-berlin.de>
 <d4801d36-7f5e-add9-152d-dcc2b4612860@redhat.com>
 <e504dcd3-ea25-41a2-a859-8b5608bc9ad2@physik.fu-berlin.de>
 <5b041746-09e9-0557-9f2a-ac3b37837728@physik.fu-berlin.de>
 <CABxcv=ne-wPeJXsJsAiWO0ZgYNF69XZ+e0qTPFRiPQuoGqWogQ@mail.gmail.com>
 <b9ea9533-f51b-3be3-5032-1da9d232a103@physik.fu-berlin.de>
 <8affe4f2-5e8d-1bd5-35e2-6ef108086009@redhat.com>
 <d34f511e-1108-8047-c73c-cb231c158b04@physik.fu-berlin.de>
 <2b2d1558-ad3b-afe8-3e96-c150533ae59f@physik.fu-berlin.de>
 <35141d37-a745-eaae-5c1d-d23ed2d3ae09@redhat.com>
 <5cea909a-5ea9-1910-2ef1-86472195feb5@physik.fu-berlin.de>
 <fd09266b-2c37-9992-99f2-14c3d58e31ca@redhat.com>
 <6d125e48-ce0e-f6cb-7024-66ef942077ed@physik.fu-berlin.de>
From: Javier Martinez Canillas <fmartine@redhat.com>
Message-ID: <3bfc2c36-c57f-f31b-0279-ca8aa3515e41@redhat.com>
Date: Mon, 19 Apr 2021 19:56:40 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <6d125e48-ce0e-f6cb-7024-66ef942077ed@physik.fu-berlin.de>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=fmartine@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=fmartine@redhat.com;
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
X-List-Received-Date: Mon, 19 Apr 2021 17:56:50 -0000

On 4/19/21 5:33 PM, John Paul Adrian Glaubitz wrote:
> Hi Javier1
> 
> On 4/16/21 11:32 PM, Javier Martinez Canillas wrote:
>>> I can confirm that this fixes the issue and makes GRUB work again on ia64.
>>>
>>> Tested-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
>>>
>>
>> Great, thanks a lot for the quick testing!
> 
> Could you send the patch to the mailing list separately with git send-email
> or so that it doesn't get overlooked in the longer discussion we had?
>

Yes, I was waiting for someone else more familiar with the COFF/PE binary
format to chime in. But I'll post it as a proper patch in a couple of days
if no one complains.
 
> I want to make sure Daniel picks up the fix for the 2.06 release.
>

He is already aware, I've asked about it and said that will take a look.
 
> Thanks,
> Adrian
> 

Best regards,
Javier


