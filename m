Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qGhSL-0003IZ-KO
	for mharc-grub-devel@gnu.org; Tue, 04 Jul 2023 10:56:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ghadi.rahme@canonical.com>)
 id 1qGhSJ-0003IP-EM
 for grub-devel@gnu.org; Tue, 04 Jul 2023 10:56:39 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ghadi.rahme@canonical.com>)
 id 1qGhSH-0004qW-A8
 for grub-devel@gnu.org; Tue, 04 Jul 2023 10:56:39 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 012B33F078
 for <grub-devel@gnu.org>; Tue,  4 Jul 2023 14:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1688482593;
 bh=4a2KJKeFTCul1D/Q1mNcBXbXgA6ullOeaShiRnfKPKA=;
 h=Message-ID:Date:MIME-Version:To:From:Subject:Content-Type;
 b=p4WpZvdD0p6WTS1SJnYBvEWIkASgIi+4smW2mYvskwumwen0A19KSmW6ylY1QN8B2
 7Piu9jMBjdA971Fnvn7tb32quW36o0bXB+kqs0Ov/CD4pPAYxLQSPHflSu2lNFZ8EQ
 EUId38LhGuSAL/uOW4mZ5oDKk7xQYjQx+SQjTKopti68u+IfZS3XVMHX0dR6Dt6lh5
 Q1IHQzif9uE/q/e1oU8RyIvFDWRMiXEncpYKfyQygq6xY4B6y5Ov7FWb6oZ9vzYXyJ
 sKt8o1IUmcvze/sGTmOWWa0EodQsaNXuOzmLhw1bSNeQrIkxGFnXtDbS+Or2bI1iix
 sbaRUFqVd2u2g==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-3140030cacfso3034040f8f.0
 for <grub-devel@gnu.org>; Tue, 04 Jul 2023 07:56:32 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688482592; x=1691074592;
 h=content-transfer-encoding:subject:from:content-language:to
 :user-agent:mime-version:date:message-id:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=4a2KJKeFTCul1D/Q1mNcBXbXgA6ullOeaShiRnfKPKA=;
 b=KfBpHmUv/b8B9wphFIlRlsbI25AvFxa8HGpugJEwsvrvRrIDE80YRu/cR3t70mengc
 AmUtnk6Z9WKcaWRK37sjQIqL91we2IdiAcEquT4xbX7uYoFpJAuJDfJ/lOoKvhU155+H
 G47DoLZ2RsLt8gFQyAV0SOKh/ABhtqhLIfcL7HIQKG8g14dSsXCsZGatE+U+D4fuWr7J
 uI++W6exhqrgZbjgAVMw7o3wwQ7xJ+ENwaC0Wfva8Z/e01y0bmTjMYq/tM/mFjBLgDyj
 +0RuqXLy6KbIvpVAkilrRWi6r8+MM0YgBggFrRTZiI7ya+UmurRo0yspsQgQx+Lsyg+R
 BkTw==
X-Gm-Message-State: ABy/qLY/Fmtvv+7VsnRWZj8hoqkS22T3IzajFFpFmOm/gZ7gAbAlwBuZ
 ZMc71+2OQGpJ8nnkTfxIdpyY/8gmuFwSJk5+fqQAc+JzMUsuU8G6FHFh8NCh8Jbf9diVRrWYJRf
 AC/4gZF6MgWnFZvXzBMYeHojoCvu0vZHyCZdm
X-Received: by 2002:adf:f504:0:b0:313:e971:53af with SMTP id
 q4-20020adff504000000b00313e97153afmr11208840wro.32.1688482592358; 
 Tue, 04 Jul 2023 07:56:32 -0700 (PDT)
X-Google-Smtp-Source: APBJJlE+B3X0h2hU0SKhPEcvf+Vw8aWFhwv0EHBboHiXJjBJrrqakL7tywvOm4AMZ+rV6a1fyCuHoQ==
X-Received: by 2002:adf:f504:0:b0:313:e971:53af with SMTP id
 q4-20020adff504000000b00313e97153afmr11208827wro.32.1688482592021; 
 Tue, 04 Jul 2023 07:56:32 -0700 (PDT)
Received: from [192.168.1.100] ([213.204.117.74])
 by smtp.gmail.com with ESMTPSA id
 y7-20020adff147000000b0031438e42599sm4934895wro.82.2023.07.04.07.56.31
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 04 Jul 2023 07:56:31 -0700 (PDT)
Message-ID: <8fff84b2-5f0d-d4a6-4a05-cec8c2d7c9a1@canonical.com>
Date: Tue, 4 Jul 2023 17:56:30 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.11.0
To: grub-devel@gnu.org
Content-Language: en-US
From: Ghadi Rahme <ghadi.rahme@canonical.com>
Subject: Grub takes a long time to start when EFI is slow to respond
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=ghadi.rahme@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 04 Jul 2023 14:56:39 -0000

Hello list,

There is an issue currently impacting the start times of grub. When grub 
is starting in a UEFI environment there are certain scenarios where it 
could take multiple minutes for grub to show the grub menu. The reason 
is that during initialization when invoking the function  
"grub_efidisk_read" in disk/efi/efidisk.c, the EFI read calls take a 
long time to return (sometimes multiple minutes) when trying to read 
sectors from certain disks. In the scenario I've seen I was manually 
triggering a Downstream Port Containment (DPC) from the UEFI shell which 
was disabling one of the drives (The operating system is NOT on this 
drive) and so when grub iterates through the disks during its startup, 
it it would hang waiting for the EFI firmware to respond and eventually 
receives an error from the firmware telling it that the read operation 
failed. Grub eventually is able to get to the grub menu but with a big 
delay (around 10 minutes) and is able to boot the operating system just 
fine.

 From my testing grub is trying to read multiple sectors from the same 
disk with each read operation taking over 2 minutes to complete.

This scenario should be reproducible in any case that would lead the 
firmware to hang on a read operation. In theory it can be a disk that is 
dying, buggy firmware, an NVME drive hit by DPC like in this case, etc.

The question on my mind is if this is something that grub should somehow 
handle (i.e having firmware calls taking a long time to return) or leave 
it as is and put the responsibility on the firmware to be more timely 
and respond sooner with an error code?

Thanks.



