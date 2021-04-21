Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lZH3j-0003UV-1q
	for mharc-grub-devel@gnu.org; Wed, 21 Apr 2021 13:54:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53940)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1lZH3h-0003Rl-J2
 for grub-devel@gnu.org; Wed, 21 Apr 2021 13:54:41 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:46046)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1lZH3e-00067P-1f
 for grub-devel@gnu.org; Wed, 21 Apr 2021 13:54:41 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1619027676;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=72lSU5oYA+XTZJm/BeuPj2Bpl1PXVqkkmRO15hAEzLM=;
 b=U986ILDkCqzZZwgKt88CD0ZCH8M1OJI3T4sIOoXOoELF8gECqnhmdwn5YvBdAe8GvOQ2wN
 KrS4bJq3f5/omcdBRPHehQ4mb4x3cikZHRomKEZu4FvZXZiFhvcBIAMYyDzz7jihvnz0Vb
 XYnjF+Zvj+/E81JrkaNT1kfLS/rMxi4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-116-DzGGz-YgO0WAyVy-6wx4SA-1; Wed, 21 Apr 2021 13:54:35 -0400
X-MC-Unique: DzGGz-YgO0WAyVy-6wx4SA-1
Received: by mail-wr1-f72.google.com with SMTP id
 h60-20020adf90420000b029010418c4cd0cso12119057wrh.12
 for <grub-devel@gnu.org>; Wed, 21 Apr 2021 10:54:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:from:to:cc:references:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=72lSU5oYA+XTZJm/BeuPj2Bpl1PXVqkkmRO15hAEzLM=;
 b=W7aY13ldv3NKaKLk6emV9AOtTC1gNCREMEjF5AgyDVMEYQLM8aPJD7sDYcKSPzkAjF
 0nwvdm9e9Yh7uOoYKb4TmycuY/O9D//gCkkICGq+3/x77+uM+jg+zr/s3ItowAGeZSHg
 J4Ot4nT5/jhD65wKniAvHSV5OkOu11ocW0kTi6mdH8zomVOP1GHrocHtDc5rUClvHpbz
 rfmCSKrmuxLgW7cejwiAt6tz3FIItEP+Kwx7d7DDBfvKOlAsyypifx1bXLBTdf35PVsc
 +q9Jt06IqFS/XJS31AxT5a9Y2NJHAcBAkJ7IIav+uJaYQc1J6EnxQEZUJ/vN07LNViSP
 PF9A==
X-Gm-Message-State: AOAM531bOwGHUP+U3fm38RiaQ6zUTZMIM/RwV884aaGmj6VIE9LdIaRO
 +1deIwdPnI9NAvoYBqI+jq1Xd1yAvye+SichkP4S6oZYPrSVtmoJYOPZIRkjWK/Igp6zvwxEBrM
 i819xrOIx9Sg=
X-Received: by 2002:a5d:4010:: with SMTP id n16mr28669104wrp.225.1619027674006; 
 Wed, 21 Apr 2021 10:54:34 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJySOcWuMENcm48eqZfC0sghRT2QJM9DIfACqVUcpXYWY0zyZ8o7YnXspPA1hO/11KQHHodDxw==
X-Received: by 2002:a5d:4010:: with SMTP id n16mr28669089wrp.225.1619027673822; 
 Wed, 21 Apr 2021 10:54:33 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id b15sm2852933wmj.46.2021.04.21.10.54.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 21 Apr 2021 10:54:32 -0700 (PDT)
Subject: Re: GRUB error: unknown filesystem on ia64
From: Javier Martinez Canillas <fmartine@redhat.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>
References: <c71dabe0-797f-b9bf-72e9-743099923be8@physik.fu-berlin.de>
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
 <3bfc2c36-c57f-f31b-0279-ca8aa3515e41@redhat.com>
Message-ID: <da72e60a-8333-46a4-3626-59886760b7b0@redhat.com>
Date: Wed, 21 Apr 2021 19:54:32 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <3bfc2c36-c57f-f31b-0279-ca8aa3515e41@redhat.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=fmartine@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=fmartine@redhat.com;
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
X-List-Received-Date: Wed, 21 Apr 2021 17:54:41 -0000

On 4/19/21 7:56 PM, Javier Martinez Canillas wrote:

[snip]

>>
>> Could you send the patch to the mailing list separately with git send-email
>> or so that it doesn't get overlooked in the longer discussion we had?
>>
> 
> Yes, I was waiting for someone else more familiar with the COFF/PE binary
> format to chime in. But I'll post it as a proper patch in a couple of days
> if no one complains.
>  

Daniel pointed me out that my patch was wrong. Instead proper padding has to
be added by grub-mkimage for the sections in the actual PE32+ binary file.

That indeed makes more sense to me and I'll post a different RFC patch now.

Best regards,
Javier


