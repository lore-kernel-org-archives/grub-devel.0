Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m4JdC-0001AS-La
	for mharc-grub-devel@gnu.org; Fri, 16 Jul 2021 04:55:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36212)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1m4JdB-000183-2N
 for grub-devel@gnu.org; Fri, 16 Jul 2021 04:55:37 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:59977)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1m4Jd8-00061s-KN
 for grub-devel@gnu.org; Fri, 16 Jul 2021 04:55:36 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1626425733;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=z2zYyll66JRWNaxsVlQfbglHcrofDZNoText9IrsLDY=;
 b=Y/vQiCB8dyQ83/cK0IfIyqA3QB6Ba3s4Xv1vcEexUBLNsNVkdzDM28MFxnxexEiXGmny7S
 QKgYV57/AnIyNfEdM6goAeIs0blmt3Ru65dCDEIIMsTYma+6SX9g/xGJPtdgbil3pASg4i
 kv7PLWup165Crp5qaOVs/KOvMDkj2Ro=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-248-58IWewnsNaiWHEPPT7gz-w-1; Fri, 16 Jul 2021 04:55:32 -0400
X-MC-Unique: 58IWewnsNaiWHEPPT7gz-w-1
Received: by mail-wr1-f69.google.com with SMTP id
 y15-20020a5d614f0000b029013cd60e9baaso4546424wrt.7
 for <grub-devel@gnu.org>; Fri, 16 Jul 2021 01:55:32 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=z2zYyll66JRWNaxsVlQfbglHcrofDZNoText9IrsLDY=;
 b=UXQO2VNzmfnjF/9eoKd9hXrWo2oXKlAMO8rrSGwhgcjO8Cwjqqp6p+5+lZEc1lgmBS
 6OCE/Lx2q7DyXc6jxmxJG69ZolCkpFkf76h9lhBj2/ytULsflE/bQlReg/mCkwXJk3k1
 Eu219sttjIyng/K7nl6Dt2s4nEc6kWnvpXofIq60ROyI/e9x66DqC6+S/GATZVYDJwH5
 Tj2mg/3RlJwXpbVpUHeqORwnvqjSEkMQMG9bG/bKoNG6UB6d4e7SDct/5hsQlh8vqiJg
 zEA6rHAchjT0P1ogxsWSjETB2UW2iTnkOXz021x7tx4SVPlaEqhDegdSa6DalhbGASWL
 BLFg==
X-Gm-Message-State: AOAM532Yby/KkoonzBNDTxcagnJfEoz/a/VWztBiUth7rTC4ZSKtT/OR
 H+Ti0AbfTP9ldEo7cfJ8xvgixb5qDidDRfjGDkLriybcXD+dzCECxQDPVtQBYXp2Y6zI0YkRHzx
 EU8hGKYvEbqQ=
X-Received: by 2002:a05:600c:1d04:: with SMTP id
 l4mr1999474wms.130.1626425731111; 
 Fri, 16 Jul 2021 01:55:31 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJxiT9wT17hVDVxfI8pWOb5s8x9nlCsnQqfI71vAZqzo/NNiwXQS1aDJkQgwbbjUjg9fD6s8tA==
X-Received: by 2002:a05:600c:1d04:: with SMTP id
 l4mr1999454wms.130.1626425730908; 
 Fri, 16 Jul 2021 01:55:30 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id r4sm9628197wre.84.2021.07.16.01.55.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 16 Jul 2021 01:55:30 -0700 (PDT)
Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later version
To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, nd <nd@arm.com>,
 "xnox@ubuntu.com" <xnox@ubuntu.com>, "pjones@redhat.com"
 <pjones@redhat.com>, "leif@nuviainc.com" <leif@nuviainc.com>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210708132754.pknmrmxagargolgn@tomti.i.net-space.pl>
 <VI1PR08MB4477F7CF8BFA37C5C2E143B498159@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210714131439.ktsmyquecahencs6@tomti.i.net-space.pl>
 <VI1PR08MB4477BB2A083EEF9A1EE288DA98129@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <023eb9b2-ac39-46e2-ea98-8daf103a1fcc@redhat.com>
 <VI1PR08MB4477DA99C613EC40D5BE46B998129@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <2f6b9426-43be-8c3d-2b29-9b653ec94e47@redhat.com>
 <VI1PR08MB4477B883CA540B66FD23DD5798129@VI1PR08MB4477.eurprd08.prod.outlook.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <8b22d78e-e265-b4e7-ee24-a5c332409a4c@redhat.com>
Date: Fri, 16 Jul 2021 10:55:29 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <VI1PR08MB4477B883CA540B66FD23DD5798129@VI1PR08MB4477.eurprd08.prod.outlook.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.698,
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
X-List-Received-Date: Fri, 16 Jul 2021 08:55:37 -0000

On 7/15/21 8:11 PM, Sayanta Pattanayak wrote:
> Thanks for your quick response.
> I did try with the latest change, but still observing  "shim_lock protocol not found" error.  For " grub-mkimage", the option " --disable-shim-lock" is used.
>

Thanks for testing.

Dmitry, any idea why header->type == OBJ_TYPE_DISABLE_SHIM_LOCK won't be
true when the for loop happens in shim_lock_verifier_write() ?

But in any case, Daniel does not agree with this approach. We would need
a different solution for this.

Best regards,
-- 
Javier Martinez Canillas
Linux Engineering


