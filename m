Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNdRf-00061h-8a
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 11:27:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54052)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1nNdRY-0005yh-NE
 for grub-devel@gnu.org; Fri, 25 Feb 2022 11:27:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:34970)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1nNdRV-0002aJ-RZ
 for grub-devel@gnu.org; Fri, 25 Feb 2022 11:27:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645806460;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZCTjul2qp42z5JY3Plf6gmpK5OQrCmyh5VUU/951yfo=;
 b=SzYzaBxkT/YaVLBO0XbcaYiz0C8ufGWZ81FKIy6/BxPupXIgeRr+IoGTDFb6XdyuOCqxux
 LPc/U+QEjwMUoABaYSshARFA+lNYwAOy4Iornh7c3GjkVOzyn94BZafBC9d1m6BQYW/ndm
 bhqhfJYrHBO9NTSo8haEdwng76a4HL0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-623-GFOioiaxOlKS0oknP3Zq-w-1; Fri, 25 Feb 2022 11:27:37 -0500
X-MC-Unique: GFOioiaxOlKS0oknP3Zq-w-1
Received: by mail-wr1-f70.google.com with SMTP id
 u9-20020adfae49000000b001e89793bcb0so1057722wrd.17
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 08:27:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=ZCTjul2qp42z5JY3Plf6gmpK5OQrCmyh5VUU/951yfo=;
 b=r1Rqd+RZ0qwtiltf6H+ssW+g1K+I1/KfOvcLUq5zLEP56tuDje67auKg4KvpPupy3R
 q1hhRP+33m56OKa0Lj3MTIdomH9O4XiN2vQcbrKGHlzEfkeD6XUUUxkoLLzCU5UDVAd9
 od7lhBevnmKgep/QU3Up9jumHAmxvfcl6A4/CzMuqvRy7GbVMM5aad13WrsH44lxLssB
 EorZt+0JOkcEEmlhouNRKzEv4J6GGd97+6RQrTRy5w5imv40kHw9lo52Vug1wU5d6PX/
 OoZZxW3qjTSvoyr1vRLa3MVut39amngg/xsOL2V+q0DUcukzlH7pSrOfIEg2RpRwqL1b
 R2nA==
X-Gm-Message-State: AOAM532JX90pd45x0GbN5K2gfkHVFhKIV6azPeSJo7mnaNTYBzP1aov7
 5Sc1H2x6RjNOtNsKLRqLwGcn4v1sg38Rvope3Tfnpm+CYNmRStZ3quOADEGC1PHNXVlexdYBud3
 MUAJg0Ok8pw9e7bvHpT4HieBtLlwBvPBwsTwRKltEgkyedOAflhp3G0upOaTW6w==
X-Received: by 2002:a05:600c:20b:b0:381:263:b5d6 with SMTP id
 11-20020a05600c020b00b003810263b5d6mr3431775wmi.73.1645806455772; 
 Fri, 25 Feb 2022 08:27:35 -0800 (PST)
X-Google-Smtp-Source: ABdhPJx3SVjiTQakS7pi8An/d+sqVbvGkCyF/MPH4GMB2Iwoyqr1A9pDMeXpsZh0IZejPxwpm+JDmA==
X-Received: by 2002:a05:600c:20b:b0:381:263:b5d6 with SMTP id
 11-20020a05600c020b00b003810263b5d6mr3431747wmi.73.1645806455407; 
 Fri, 25 Feb 2022 08:27:35 -0800 (PST)
Received: from [192.168.1.102] ([92.176.231.205])
 by smtp.gmail.com with ESMTPSA id
 h18-20020a5d5052000000b001ee6c0a1743sm2655598wrt.70.2022.02.25.08.27.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Feb 2022 08:27:34 -0800 (PST)
Message-ID: <24ce0d53-c963-96f1-d6d8-68edde69c731@redhat.com>
Date: Fri, 25 Feb 2022 17:27:33 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH] Retire ChangeLog-2015
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: Peter Jones <pjones@redhat.com>, Daniel Axtens <dja@axtens.net>,
 Robbie Harwood <rharwood@redhat.com>
References: <20220224215010.872285-1-pjones@redhat.com>
 <20220224215558.1248126-1-pjones@redhat.com>
 <aad4b76f-d009-8d53-4884-970c0515ec6d@redhat.com>
 <20220225120348.zofuoe4njt4wfrgo@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
In-Reply-To: <20220225120348.zofuoe4njt4wfrgo@tomti.i.net-space.pl>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 25 Feb 2022 16:27:47 -0000

Hello Daniel,

On 2/25/22 13:03, Daniel Kiper wrote:
> On Fri, Feb 25, 2022 at 11:33:09AM +0100, Javier Martinez Canillas wrote:
>> Hello Peter,
>>
>> Thanks a lot for your patch.
>>
>> On 2/24/22 22:55, Peter Jones wrote:
>>> ChangeLog-2015 has been untouched for over 7 years now, and any
>>> information in it is purely for historical purposes.  At the same time,
>>> grepping for code winds up matching this file quite a bit, almost never
>>> accomplishing anything other than cluttering up your grep results.  We
>>> don't need this in the main repo, and "git show" will find it if you're
>>> looking at the old history of commits on some file.
>>>
>>> This patch deletes it.
>>
>> Yes, let's *please* get rid of this ChangeLog. It doesn't add any
>> value AFAICT and makes doing greps over the codebase much harder.
>>
>>> Signed-off-by: Peter Jones <pjones@redhat.com>
>>> Reviewed-by: Daniel Axtens <dja@axtens.net>
>>> Reviewed-by: Robbie Harwood <rharwood@redhat.com>
>>
>> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
> 
> I agree with above but it requires more than just ChangeLog-2015 file
> removal. The file is referenced at least in Makefile.am. Additionally,

Can we do these as follow-ups ? Looking at my bash history most (if not
all) of the grep commands I did on the GRUB codebase are like following:

  $ git grep grub_unixtime2datetime | grep -v ChangeLog

> may we consider addition of a script which generates ChangeLog file
> from the git log? I think we could steal it from here [1][2]. And if we
> do that I think we could drop NEWS file too (it is referenced in README;
> so, it should be dropped from there too).
>

Yes, these sounds good improvements too but out of scope for this patch in
my opinion.
 -- 
Best regards,

Javier Martinez Canillas
Linux Engineering
Red Hat


