Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lawFv-0003vL-97
	for mharc-grub-devel@gnu.org; Mon, 26 Apr 2021 04:06:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51748)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lawFu-0003uZ-2X
 for grub-devel@gnu.org; Mon, 26 Apr 2021 04:06:10 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:53365)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lawFp-0007hD-Uc
 for grub-devel@gnu.org; Mon, 26 Apr 2021 04:06:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1619424363;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=oqbhw/usyqPrBU2OqERKyoAx5eIB/Ajgl9zW+jhlI9k=;
 b=d3X6X981sTEjlX26Wu6gBLhFApOtcqfn8J4ZbHHtyQVGrgwA5PH8egJwncjevnEA+LxU7/
 mRvkWjFj2BxPnchbbwqgPTDXbr/+zCFBAjl+8eHp/EBNrk3nYIkTSdXFtQn1qp3zV0MjI+
 GzeIPtV2manVhHbQJW8q5ClKlhKC6eg=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-545-u8SUdA8uPSi8zvi90K33NQ-1; Mon, 26 Apr 2021 04:06:01 -0400
X-MC-Unique: u8SUdA8uPSi8zvi90K33NQ-1
Received: by mail-wr1-f69.google.com with SMTP id
 60-20020adf85420000b0290109440de5e9so2866884wrh.10
 for <grub-devel@gnu.org>; Mon, 26 Apr 2021 01:06:01 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=oqbhw/usyqPrBU2OqERKyoAx5eIB/Ajgl9zW+jhlI9k=;
 b=lkVy7wYvj4dnEVrH1BJ0aqBUHcLbeBYZXPc6oLbCd5WNAMrW7d3jk5zi3F9JzUkYof
 ndnItVhS+lY7Kg3LE0VWcVD6b9TzQPmRP+/d9VUWeKqzJGWRBmqGvw2L7ZXD+B3z2EpO
 cYMgdSWf1C5D0J6+VpTMFIY2TsePPRX5uVX6KGvOqoAu8xLWInbmcjyMixVvRlr0Lsqf
 Gqmoqst6g4EUGrSxX9rmtwHwnbC5eL5zXtbwFsNUSgu9HOUgITqQpkuqlg7CyxeKNB/Y
 SXrx19eV6InvUnNtkPMdcguhTEtvgFWJb3pXORDtiIy+KEDPcI4j/Q1qk/fXDX+nN7iW
 Ywew==
X-Gm-Message-State: AOAM532wfgQEXYe6FO/naegOpnO4vgqmtfhUs/ULjddfTPO/wT+/bsI8
 F1vNvaG5I0AiKzcgNRGPuVUAWa2auXj5eGipvu8RxZn51/jFowAHAZmg1kPW97Z7NW7ZlXTWFGx
 vnDvozgsy0tk=
X-Received: by 2002:adf:eb92:: with SMTP id t18mr21876306wrn.409.1619424360558; 
 Mon, 26 Apr 2021 01:06:00 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJy8GV2+RebmMPY0wJeMqkY0agJrrmQiRE0YNcILNhK4xvgjogZzAKVmEfv0A//YEG9DBGVzfw==
X-Received: by 2002:adf:eb92:: with SMTP id t18mr21876286wrn.409.1619424360404; 
 Mon, 26 Apr 2021 01:06:00 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id q20sm46900988wmq.2.2021.04.26.01.05.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 26 Apr 2021 01:05:59 -0700 (PDT)
Subject: Re: [RFC PATCH v2] util/mkimage: Fix wrong PE32+ section sizes for
 some arches
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
References: <20210426072102.1531425-1-javierm@redhat.com>
 <3649d593-bd1b-b6ac-a5db-3fc2eff55f2d@physik.fu-berlin.de>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <9705ee8b-5b40-b063-793a-f9d9f58fbc2f@redhat.com>
Date: Mon, 26 Apr 2021 10:05:59 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <3649d593-bd1b-b6ac-a5db-3fc2eff55f2d@physik.fu-berlin.de>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.219,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 26 Apr 2021 08:06:10 -0000

Hello Adrian,

On 4/26/21 9:52 AM, John Paul Adrian Glaubitz wrote:

[snip]

>> +
>> +      if (image_target->id == IMAGE_EFI)
>> +        layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
>> +                                        image_target->section_align)
>> +          - image_target->vaddr_offset;
>>      }
>>    else
>>      {
>>
> 
> Verified to fix the issue on ia64.
> 
> Tested-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> 

Thanks again for testing this so quickly! I really appreciate it
since don't have access to an Itanium system to verify the patch.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


