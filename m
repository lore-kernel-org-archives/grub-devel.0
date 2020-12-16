Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kpT7P-00037K-V8
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2020 04:29:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33072)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kpT7O-00032I-D2
 for grub-devel@gnu.org; Wed, 16 Dec 2020 04:29:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:37957)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kpT7M-0004mZ-99
 for grub-devel@gnu.org; Wed, 16 Dec 2020 04:29:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1608110946;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/jgW7mivJ8IGp5tebGIAkUJbxpebaFxJfh2ak5MTveg=;
 b=PfTWiyNnt01ywShBMH/toYy1kIay/GdqtUdvqXyxgMMn6VjREKrgxO2SbVf3KkhDUFkRf7
 zC2XPqdhfnH3i9YPqXilG9y2WAqlz4RjmQo6MhMzh+hvwMmdhjiZkUVzrwExNJbQVvSXHn
 JNooli0qAv9Qe3tfFcZio/SKGyTMxOg=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-331-W3za5p87NLCU9tAwSq5UnQ-1; Wed, 16 Dec 2020 04:29:04 -0500
X-MC-Unique: W3za5p87NLCU9tAwSq5UnQ-1
Received: by mail-wm1-f70.google.com with SMTP id s185so545236wme.0
 for <grub-devel@gnu.org>; Wed, 16 Dec 2020 01:29:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=/jgW7mivJ8IGp5tebGIAkUJbxpebaFxJfh2ak5MTveg=;
 b=hmnPpiYecxo+d9L02IuCQWRzmAPh0aQME4s96onnVr8hngyCcYw49kakVNhCxfAr7A
 9/qJnB4ckG1XqS/QmW8OOZHnXBGkSUjl1jP9UeNhUMTnSNNsZgIWS+tLoGpkxm5nJ6p6
 18jKgFzxJNzu6IQ5LJVHhdN24eg5RduJcgAEkZsV94rhryVx9fOuAL+1WUioZYJgB+fP
 fE9/lp8HXLenSZycXybLEnDQEi+dhBSOXSkmO1APZtzw7hrK4wyr5cmM0gSKq/AnLlmW
 hcbSmpnWggHSCS1Xw9EQOnrnmuZYxJjmiSHxfP/qpqDlx47SDCWHjKTj5APNgY4vSREo
 1LEg==
X-Gm-Message-State: AOAM530t+4L4Ps94p6gCv9cihtrjEUsgvCjpb1TMUbtCRm+P4Im1sy4p
 6gaXts8+VZUtJ8m38ygMpmMWq6eQb22dXRQIEtFpkyqyXmhQfwwDG0DY+V+/3QNHrJQvHQ8BV/8
 /N0HCkdSkpiM=
X-Received: by 2002:a5d:678d:: with SMTP id v13mr37423715wru.71.1608110943270; 
 Wed, 16 Dec 2020 01:29:03 -0800 (PST)
X-Google-Smtp-Source: ABdhPJwlST+jm8D9rVLKaHPRWtzxGbKRnqykLdESiqRp69aaki+VJCRuZ8NuhOQ2YNTuUbwT71zVvw==
X-Received: by 2002:a5d:678d:: with SMTP id v13mr37423694wru.71.1608110943098; 
 Wed, 16 Dec 2020 01:29:03 -0800 (PST)
Received: from [192.168.1.58] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id h83sm2077374wmf.9.2020.12.16.01.29.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2020 01:29:02 -0800 (PST)
Subject: Re: [PATCH 8/9] efi: Only register shim_lock verifier if shim_lock
 protocol is found and SB enabled
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, mchang@suse.com
Cc: Leif Lindholm <leif@nuviainc.com>, Marco A Benatto <mbenatto@redhat.com>, 
 Ignat Korchagin <ignat@cloudflare.com>
References: <20201203150151.848077-1-javierm@redhat.com>
 <20201203150151.848077-9-javierm@redhat.com> <20201208022003.GA5427@mercury>
 <20201210165053.mj3bop5uu6pbcjlo@tomti.i.net-space.pl>
 <20201214135045.GA22092@mercury>
 <20201215123654.phdxaayfmi2akhup@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <9631531b-949e-c793-5c89-660426616aa8@redhat.com>
Date: Wed, 16 Dec 2020 10:29:01 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.5.0
MIME-Version: 1.0
In-Reply-To: <20201215123654.phdxaayfmi2akhup@tomti.i.net-space.pl>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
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
X-List-Received-Date: Wed, 16 Dec 2020 09:29:10 -0000

On 12/15/20 1:36 PM, Daniel Kiper wrote:

[snip]

> 
>> the unexpected build error.
>>
>> ../../grub-core/commands/efi/shim_lock.c:121:21: error: implicit declaration of function ‘grub_efi_get_secureboot’; did you mean ‘grub_efi_get_device_path’? [-Werror=implicit-function-declaration]
>>   121 |   if (sl == NULL || grub_efi_get_secureboot () != GRUB_EFI_SECUREBOOT_MODE_ENABLED)
>>
>> FWIW, the trivial patch I use to get around above build error is
>> included.
> 
> Yeah, I spotted the same and fixed it before pushing the patches.
> 

Sorry about that. I did build and test the patches but it may be
that I reordered a little bit before posting and introduced this.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


