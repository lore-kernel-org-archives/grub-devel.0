Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mmsvs-00079Y-Sg
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2021 02:31:08 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53222)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1mmsvr-00077N-Dy
 for grub-devel@gnu.org; Tue, 16 Nov 2021 02:31:07 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:22945)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1mmsvp-0006kl-O0
 for grub-devel@gnu.org; Tue, 16 Nov 2021 02:31:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1637047864;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lBGmdtQGTZYZwlDqlWNfoXyw9ddum9DRaePOF0m7tsk=;
 b=fVVHtTeBgrsglVzq0cxdG0BJF7iXAW0kHL1hQgyxmaU24DwoLSkTTeaCTdX7DY1eyvMEkA
 7h8VLSUyP2nOvHZ/+MPVu88BLSucxYvqGzkt5No9wcEECbBhVzcX5xpJrv5sKRntjP/H1W
 lRLGV2NS6VOHzj+3sHh/mhBAvoxbbQY=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-270-QvcugKp-NqmYlZ56E9_I7Q-1; Tue, 16 Nov 2021 02:29:52 -0500
X-MC-Unique: QvcugKp-NqmYlZ56E9_I7Q-1
Received: by mail-wm1-f72.google.com with SMTP id
 g80-20020a1c2053000000b003331a764709so801910wmg.2
 for <grub-devel@gnu.org>; Mon, 15 Nov 2021 23:29:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to
 :content-transfer-encoding;
 bh=lBGmdtQGTZYZwlDqlWNfoXyw9ddum9DRaePOF0m7tsk=;
 b=T8Jcf995W6ve4j8DHwRii2AG0/e7EUAhrdc7C+t9+/Xc4b3wMIkxWAbHppLDGHv5KU
 sf0A9nbu7ZnJfJAbd0pdf9GHmnSEmJAOZw06aSxUtJ/CkGJIPjuJRTITkSBvMgvoB5f3
 z+KJwg0W61LbGgXj+/9jlAdIbgYZRBfMq3N03pm7HRuLfvVDoucFrjXYrS57rMcyzNO5
 Su8QwRIFP84AjUZ7NfPabqg6FdyA6hWocwK1guhyleLRLcSuzliRhr7xdYG/SE87lJFs
 P05LTTEWTXBBToDCdjkMNmmrQg5p6+fAJEy1wbQlLxJpPgji0yjZj+rqF6u2TMD2iYTo
 3G4A==
X-Gm-Message-State: AOAM5332DVfGnAmyTGrjYwj85i5zoYYbFomoElvGUftRZeZAAtPcG3hm
 H+5HAhU+flbk9ocyL7OWl9XC3Rfro5fBqT5w9q3zk9HAvgJtqh3Zxl3/f+BhXXTIhyFJHQ6HfGs
 WfDzLyq1E1DkToykIVaTZQYdwJlFVtV/ZO5CeB2sD9wxrfIJHzvjIIWa0e/KKEQ==
X-Received: by 2002:a1c:4681:: with SMTP id t123mr66406462wma.83.1637047791178; 
 Mon, 15 Nov 2021 23:29:51 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzwBA4dJqdl9OMq1Ib6WhqxFdjRpquoJTP27rwEL8GAZYqKTVWEfJIs7BKYUHLkPt57T+7kkw==
X-Received: by 2002:a1c:4681:: with SMTP id t123mr66406435wma.83.1637047790884; 
 Mon, 15 Nov 2021 23:29:50 -0800 (PST)
Received: from [192.168.1.102] (91.pool90-171-47.dynamic.orange.es.
 [90.171.47.91])
 by smtp.gmail.com with ESMTPSA id v7sm16180850wrq.25.2021.11.15.23.29.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 15 Nov 2021 23:29:50 -0800 (PST)
Message-ID: <efac8f2f-c7e5-2444-4744-30adcf7b13ac@redhat.com>
Date: Tue, 16 Nov 2021 08:29:49 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH 0/2] ieee1275/powerpc: implement ofpath to enable hint
 feature for FC and dm devices
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Diego Domingos <diegodo@linux.vnet.ibm.com>
References: <20201120184344.9281-1-diegodo@linux.vnet.ibm.com>
From: Javier Martinez Canillas <javierm@redhat.com>
In-Reply-To: <20201120184344.9281-1-diegodo@linux.vnet.ibm.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -48
X-Spam_score: -4.9
X-Spam_bar: ----
X-Spam_report: (-4.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.697,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-1.446, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 16 Nov 2021 07:31:07 -0000

Hello Diego,

On 11/20/20 19:43, Diego Domingos wrote:
> The grub-ofpathname and hint feature for ieee1275 are not working since there is no code implemented to get the information needed about fibre channel devices and device mapper.
> 
> This patch series implements the codes for both groups of devices and with them we can get the --hint-ieee1275 working properly.
> 

We are using these patches in Fedora and RHEL for some time and
it does solve the mentioned issues.

Tested-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Linux Engineering
Red Hat


