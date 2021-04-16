Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lXW4c-0000kS-Bp
	for mharc-grub-devel@gnu.org; Fri, 16 Apr 2021 17:32:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49352)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1lXW4Y-0000iC-84
 for grub-devel@gnu.org; Fri, 16 Apr 2021 17:32:18 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:39201)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1lXW4U-0000Ba-1o
 for grub-devel@gnu.org; Fri, 16 Apr 2021 17:32:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1618608731;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5IkF/3XlzfIjvtvf3ScYTOjzIk6WXwNqNhANDKO3XvY=;
 b=NeeZ/uDb9G+O/+3DlF6XCBPSD34+jikQZqGlk3TB7+N8whHGjA2maskiIPfth0PHUGiRNf
 Xelyi03k5CkxxiGmIHhaIG6GU1WUmQEga8fkJThdq2i1uFpvqv80oxpWiOwSCz104xZXFi
 BNI+nDosZOtJcxkCIOjcSs/wkADCOYM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-220-FeSnEVf5M8q-meQ4Va7Quw-1; Fri, 16 Apr 2021 17:32:07 -0400
X-MC-Unique: FeSnEVf5M8q-meQ4Va7Quw-1
Received: by mail-wr1-f71.google.com with SMTP id
 y13-20020adfdf0d0000b02901029a3bf796so5067501wrl.15
 for <grub-devel@gnu.org>; Fri, 16 Apr 2021 14:32:07 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=5IkF/3XlzfIjvtvf3ScYTOjzIk6WXwNqNhANDKO3XvY=;
 b=AoUxotdb8M3npiApsDe5mNG1l93X7ppnC/DmtUpxQrZEauAJjjCburduRUfXWCvCBV
 71980DdxqqEqr6a5lMi0c65XOayhXZdae2nPk2UtAUhEfEnfHpr2U4PQIzSIFlniGrlK
 LCGGr+Bh3SxfyXWzk7UpDZilJzICeMixj/+Qmwky4IkqFLlQeBG0KjQguN2dr6gEQ/5D
 0kkoMBbqsmGacv2CHOF6hS1pahsTtY4cBMdwwDZnMKmXbS21TSaf3VCRYHyc5yHIatDv
 QTV4LZ4HDpe17RNJDted/avfKMviSYZchzlKd/C4Uw1AKWAscSIqUfZdJqH89NzhMyso
 l4OQ==
X-Gm-Message-State: AOAM531QuVUJKE+hxeRe2qfcY6vPPvydy28RYvwqIVurThBBeBidoq0K
 uaOtW2Th2XO4OFVl8ZH2mPbCBx6MC7WkTZ89cYrDzD89ebTDfR4J9w4wmHza7L7guVonq4kEjcn
 Q/K1r2FsuMIY=
X-Received: by 2002:adf:ec47:: with SMTP id w7mr1111544wrn.178.1618608726600; 
 Fri, 16 Apr 2021 14:32:06 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzdxkVMqivNGp3z6O1R9+JyUsy0dFFuS/Hvhs67gxzBpZQHmic4GWGDQbQNr4r2wph2ZrjqgA==
X-Received: by 2002:adf:ec47:: with SMTP id w7mr1111529wrn.178.1618608726392; 
 Fri, 16 Apr 2021 14:32:06 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id e10sm11194024wrw.14.2021.04.16.14.32.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 16 Apr 2021 14:32:05 -0700 (PDT)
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
From: Javier Martinez Canillas <fmartine@redhat.com>
Message-ID: <fd09266b-2c37-9992-99f2-14c3d58e31ca@redhat.com>
Date: Fri, 16 Apr 2021 23:32:04 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <5cea909a-5ea9-1910-2ef1-86472195feb5@physik.fu-berlin.de>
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
X-List-Received-Date: Fri, 16 Apr 2021 21:32:18 -0000

Hello Adrian,

On 4/16/21 10:32 PM, John Paul Adrian Glaubitz wrote:

[snip]

>>
> 
> I can confirm that this fixes the issue and makes GRUB work again on ia64.
> 
> Tested-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> 

Great, thanks a lot for the quick testing!

Best regards,
Javier


