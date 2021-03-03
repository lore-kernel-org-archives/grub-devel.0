Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHVhE-0004B5-1r
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 12:54:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48206)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lHVh9-0004AO-V5
 for grub-devel@gnu.org; Wed, 03 Mar 2021 12:54:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:60630)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lHVh5-0000Ca-Kr
 for grub-devel@gnu.org; Wed, 03 Mar 2021 12:53:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1614794033;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=h9qSAGIbjHIEFHsWgXGJFGTClLbdE3AdeILAHwYFsgE=;
 b=C3e+mENx5JTUV7ckZkh6NgyIdzdOaLHME4feCmiVHqMxKrZR3pVOsBmr6fFFXHBVGxuWAB
 cFhjiHD82sBvi+k2dWgt9/uVek2nBsI/OIRk4bYGUHKIp55bwg1fyxI+4x/TcZvz9NY+Xy
 m9vL2oYOAYN0ThMIWAKAIZSLf/hJNrI=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-223-UQpVNNuZPxSpAiX3Bm7Cyw-1; Wed, 03 Mar 2021 12:53:51 -0500
X-MC-Unique: UQpVNNuZPxSpAiX3Bm7Cyw-1
Received: by mail-wr1-f69.google.com with SMTP id e29so13047690wra.12
 for <grub-devel@gnu.org>; Wed, 03 Mar 2021 09:53:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=h9qSAGIbjHIEFHsWgXGJFGTClLbdE3AdeILAHwYFsgE=;
 b=DAQZGZTvujnpeYwO9jQl9hoNm3NMeZk6hbb4XxCd6hbSYZBTImFOru/TjoyNDqW8AM
 oFmxtwVfgzYUDHkQLDVEf+e3YJUWXi0w7jbyztvXn+BBJIi5g0Au4Qan2jpNavKmGuPZ
 GK/KE27O8Vhe2iQt0Ja3wCPoMPRUz8MXe+PLjdFMp0TJLh/fdsMp6W809lEbF3k7xklg
 7pZqNZ0M6eSkFPyMdTM353C+BED6O4UWr0x46LVNTYdJps7bPeUUNJsxEa0YyH7yNnf3
 8KZPPyOdZl3PFhV4W7k/e40Nc61TIugm8vYGoFPDxvNGgAcvXeppgY5ehlprcZLR403E
 4gWQ==
X-Gm-Message-State: AOAM532iwmmioDvSJAzwseicm3MfUDL4L71ZYsm+jl8R/sCswjtrvXCE
 T1ICDAVVRZ9lxIdoPz7uTrRGqIdKwb3rhuteOph33PjHmth+XAl9PHf+7/9reqv1CWILuEsS+U1
 w1nFdge9Uqvw=
X-Received: by 2002:a05:600c:284:: with SMTP id 4mr207681wmk.24.1614794030610; 
 Wed, 03 Mar 2021 09:53:50 -0800 (PST)
X-Google-Smtp-Source: ABdhPJy9bXaS2wmEH+Ue2AraFv4Nlm1dvGPl9nHmpB4gbyBNRu2LmGXlW9JR52ith2yPi4iKfP7XSg==
X-Received: by 2002:a05:600c:284:: with SMTP id 4mr207663wmk.24.1614794030413; 
 Wed, 03 Mar 2021 09:53:50 -0800 (PST)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id u23sm1238011wmn.26.2021.03.03.09.53.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 03 Mar 2021 09:53:49 -0800 (PST)
Subject: Re: [PATCH] tpm: Don't propagate measurement failures to the
 verifiers layer
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 James Bottomley <James.Bottomley@HansenPartnership.com>
References: <20210227230505.2024714-1-javierm@redhat.com>
 <f4c04090e2a0c9623197f5b23ff03a6ad53a1c96.camel@HansenPartnership.com>
 <93969746-c4e2-15a0-775e-7221043f2c7f@redhat.com>
 <7e7ff4df4f7829787387e18d33b13e0f990eed0f.camel@HansenPartnership.com>
 <f11d046c-816b-33e5-0b16-2741f6e74bbf@redhat.com>
 <83a5b3c5230f5bfce88ee89a3f37bd7d06de3a03.camel@HansenPartnership.com>
 <20210303172814.2vt2rdg6tnwdivhz@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <e7a83b86-f2e6-4b15-dab3-8e9a5badf295@redhat.com>
Date: Wed, 3 Mar 2021 18:53:48 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.0
MIME-Version: 1.0
In-Reply-To: <20210303172814.2vt2rdg6tnwdivhz@tomti.i.net-space.pl>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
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
X-List-Received-Date: Wed, 03 Mar 2021 17:54:01 -0000

Hello Daniel,

On 3/3/21 6:28 PM, Daniel Kiper wrote:
> On Sun, Feb 28, 2021 at 03:25:04PM -0800, James Bottomley wrote:
> 
> [...]
> 
>> How about a more simple solution: you sign two grub unitary EFI
>> binaries, one of which does measured boot and one of which doesn't.
>> Your installer is already config file driven, so by default it would
>> install the measured boot one, but if there's a failure you can tell
>> the user to add the config option to install the unmeasured boot one
>> ... this could also be useful for various other situations where you
>> want secure but not measured boot?  I'm fairly certain you could design
>> a distro installer test for the problem and thus always install a
>> working system.  There's no security issue because anyone who does
>> attested measured boot will instantly detect someone booting via the
>> signed unmeasured boot grub.
>>
>> Note: I'm certainly not presenting this as the optimal solution, merely
>> the least effort solution that looks like it will work with the current
>> grub upstream.
> 
> I think we can do this in much simpler way. Let's use one GRUB Secure
> Boot signed image which contains the tpm module embedded. By default the
> tpm verifier will ignore UEFI errors and always return GRUB_ERR_NONE.
> However, if somebody cares about these errors they can set, e.g.,
> tpm_err_ignore environment variable in grub.cfg to false. Then if the
> TPM UEFI calls fail for any reason machine boot fails. Does it work for
> you guys?
>

That sounds sensible to me. As long as the default is to ignore errors
as you suggested (i.e: leading to an unbootable system is opt-in and not
opt-out), I agree with the approach and can prepare a v2 that does this.
 
> Daniel
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


