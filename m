Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNXui-0002A1-OO
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 05:33:28 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50474)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1nNXuf-00028S-TM
 for grub-devel@gnu.org; Fri, 25 Feb 2022 05:33:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:35923)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1nNXua-00081l-My
 for grub-devel@gnu.org; Fri, 25 Feb 2022 05:33:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645785198;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8LKqGAoS9Me9cMYMFZZ4U8difx/yOK+HIUVh3n4Yu5A=;
 b=NnIrgCwPvm1BEeETCy4WtwGbiIRBAyTV2FCZ8QteyKeDw9AjEOjL2Cwsq4RdUozitD7I1H
 /y+Vk+VJ+3DGOr6raLckjfdBq1aD8ndzzUgndFT0i/Zw/z6Ygvyt1AXv86ksqNdfEhT5Tj
 KGSHrJVx51iGk3OS12EIny5YBOKxuKs=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-594-6OQBGmwhOluH6IO52kw_cA-1; Fri, 25 Feb 2022 05:33:17 -0500
X-MC-Unique: 6OQBGmwhOluH6IO52kw_cA-1
Received: by mail-wr1-f72.google.com with SMTP id
 m3-20020adfa3c3000000b001ea95eb48abso741644wrb.3
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 02:33:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=8LKqGAoS9Me9cMYMFZZ4U8difx/yOK+HIUVh3n4Yu5A=;
 b=QdOtNhr9VK9S1350E6CYwGURQtEDdhZYQedTsrCqUnVpl26GamQH3eRqn8H7+CIRbZ
 LlJ2RIFqkkL5uKwxDK+Ur/fzgCqZcT578SrZBqKD7IcHxffhMxG+3xuI4P0nizahwyTh
 akHauOSADnXN+u14vo/sr/UXeFk13nCFopSK41m12beZPYLobyZ43/IygpWyYdjHWVm+
 GaXIVgpqILC+e1XyMasvishFIdGzVRserU+d1Ul6WZCoW8XL4Cbxy7XAHEZaE6uh3Fu+
 gq7euxpVZhyzPd2KsLAO4vTddeb3UbWZYpldfT14m0x6D7n2v8RSCiMCLLVv9lF/pALF
 ZPEQ==
X-Gm-Message-State: AOAM530+PAqPoCNUMzX34KrGnjEiiCLt4IbOn+wR+Pl/rWcBuzrawWQi
 3oBXwM429rTgx7mv1asMBkXQqJach3fQR1dJ1Y+WF+x5wlwtesHdZveZTFBQgrqhDCECcdAwyOX
 QO+V0RhSoOfDbOye0PCjIszfyNyqCuNcpgPQsLnsPwA8+hQ9XfByJbpWPh2VZ4Q==
X-Received: by 2002:a7b:c5d5:0:b0:37b:fda9:a5e2 with SMTP id
 n21-20020a7bc5d5000000b0037bfda9a5e2mr2128814wmk.62.1645785196146; 
 Fri, 25 Feb 2022 02:33:16 -0800 (PST)
X-Google-Smtp-Source: ABdhPJwRC4bXiNutc8sy1VHYUxRihr3b/opWuRmsnQUeU0TNygcLOL7v33tJlXDVzO+uuKR3YQgnxA==
X-Received: by 2002:a7b:c5d5:0:b0:37b:fda9:a5e2 with SMTP id
 n21-20020a7bc5d5000000b0037bfda9a5e2mr2128779wmk.62.1645785195747; 
 Fri, 25 Feb 2022 02:33:15 -0800 (PST)
Received: from [192.168.1.102] ([92.176.231.205])
 by smtp.gmail.com with ESMTPSA id
 l6-20020adfa386000000b001ede14dcd74sm1778728wrb.104.2022.02.25.02.33.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Feb 2022 02:33:15 -0800 (PST)
Message-ID: <aad4b76f-d009-8d53-4884-970c0515ec6d@redhat.com>
Date: Fri, 25 Feb 2022 11:33:09 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH] Retire ChangeLog-2015
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Peter Jones <pjones@redhat.com>
Cc: daniel.kiper@oracle.com, Daniel Axtens <dja@axtens.net>,
 Robbie Harwood <rharwood@redhat.com>
References: <20220224215010.872285-1-pjones@redhat.com>
 <20220224215558.1248126-1-pjones@redhat.com>
From: Javier Martinez Canillas <javierm@redhat.com>
In-Reply-To: <20220224215558.1248126-1-pjones@redhat.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=javierm@redhat.com;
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
X-List-Received-Date: Fri, 25 Feb 2022 10:33:26 -0000

Hello Peter,

Thanks a lot for your patch.

On 2/24/22 22:55, Peter Jones wrote:
> ChangeLog-2015 has been untouched for over 7 years now, and any
> information in it is purely for historical purposes.  At the same time,
> grepping for code winds up matching this file quite a bit, almost never
> accomplishing anything other than cluttering up your grep results.  We
> don't need this in the main repo, and "git show" will find it if you're
> looking at the old history of commits on some file.
> 
> This patch deletes it.
>

Yes, let's *please* get rid of this ChangeLog. It doesn't add any
value AFAICT and makes doing greps over the codebase much harder.

> Signed-off-by: Peter Jones <pjones@redhat.com>
> Reviewed-by: Daniel Axtens <dja@axtens.net>
> Reviewed-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Linux Engineering
Red Hat


