Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lZy5T-0003Xa-V3
	for mharc-grub-devel@gnu.org; Fri, 23 Apr 2021 11:51:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49076)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lZy5R-0003WW-Ue
 for grub-devel@gnu.org; Fri, 23 Apr 2021 11:51:21 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:29631)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lZy5M-0008PG-0Z
 for grub-devel@gnu.org; Fri, 23 Apr 2021 11:51:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1619193075;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FPiYjMzlbbQRntWknlZKcLR8n2Pe8wbxet65IQ9setc=;
 b=R0r69L2Ev0JKr8cZlaWydQ67wsVG1hXYVxhrTeYtOLLa5cvO3/4sp77xp2yWYHL6pp+EOe
 5Cjx2XEOtSaQMrZssCpltOiO/PKFEMFDmhsVUlEDGDuVRQ8VBiimqeokXDRrfPmDIB/aMk
 QuyESstqCR0i4bbxojopWkdlsSLGP2Q=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-156-wi92ApThPiiA1C9zBnoWwA-1; Fri, 23 Apr 2021 11:51:13 -0400
X-MC-Unique: wi92ApThPiiA1C9zBnoWwA-1
Received: by mail-wr1-f72.google.com with SMTP id
 d15-20020a5d538f0000b02901027c18c581so15117570wrv.3
 for <grub-devel@gnu.org>; Fri, 23 Apr 2021 08:51:13 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=FPiYjMzlbbQRntWknlZKcLR8n2Pe8wbxet65IQ9setc=;
 b=Z2eRoKp7riGMihWCt4waTmZJGNed3GY5NQCgodDOQ6uDLDJITlpcJP8zHTkdPUE/MR
 G6dcpNo4gUA5DT6eDjBXlkrWuH/Rw2ksWKgbjqWVaYnjFrIEk3k7dbhd/aH06PWwtaOI
 iym1omha9G5w6PybohYUsB2vkXKMpCRdf9CAA48pC7YAm3xqCS/hOGL8iwasg0wDm9K3
 dgbjava3cDVVYyyG7UEdI7dLzAfQwx81NFASPL/9+bYxANoZSWCW11Hwf6y8nO/zgkhZ
 pnSweFk5I6wtONbl7v7jrQjyQGgpu8kAVKHmJKfNnynMxfitazFF+MfyvbH1tZjuWFJb
 BJAA==
X-Gm-Message-State: AOAM5314myV9MEJOXr9v0MC0Y81NROTioZt5a3H4vBxoVAwqLwC9u/s3
 /2BP/tjwgwqUJzGPD4mRrOCSr/6Qmh+LHb8ERAjJQjyQRPZIz7BBksVHyWucrP6nkKja6qiLTII
 tIbQAlfJqMp0=
X-Received: by 2002:a5d:6a89:: with SMTP id s9mr5588791wru.157.1619193072395; 
 Fri, 23 Apr 2021 08:51:12 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJwl9fb3rHo6CQ38wBveTjXNMx/5m0Zu01wAdA7iNwceqE4U9Q/mVAvLuqw64MEVZsWQevb22Q==
X-Received: by 2002:a5d:6a89:: with SMTP id s9mr5588782wru.157.1619193072267; 
 Fri, 23 Apr 2021 08:51:12 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id p13sm10863661wrt.0.2021.04.23.08.51.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 23 Apr 2021 08:51:11 -0700 (PDT)
Subject: Re: [PATCH 2.06 RELEASE 3/3] term/terminfo: Fix the terminfo command
 help and documentation
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: phcoder@gmail.com
References: <20210414154813.11103-1-daniel.kiper@oracle.com>
 <20210414154813.11103-4-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <b1c41340-a704-2e2b-c815-86ab4a991080@redhat.com>
Date: Fri, 23 Apr 2021 17:51:11 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <20210414154813.11103-4-daniel.kiper@oracle.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=javierm@redhat.com;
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
X-List-Received-Date: Fri, 23 Apr 2021 15:51:22 -0000

On 4/14/21 5:48 PM, Daniel Kiper wrote:
> Additionally, fix the terminfo spelling mistake in
> the GRUB development documentation.
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


