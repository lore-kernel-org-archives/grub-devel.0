Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oT8u4-00022A-KA
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2022 17:36:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49280)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1oT8u2-00021o-MR
 for grub-devel@gnu.org; Tue, 30 Aug 2022 17:36:10 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:31716)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1oT8tw-00087N-Lj
 for grub-devel@gnu.org; Tue, 30 Aug 2022 17:36:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1661895361;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=J6LiHYlMSflRU+hAqOAadkjG44Fj0orfhB9ZRJmLoqo=;
 b=d9eCXD6NW/PhKMQe8H+h+ke36q3yyqlZA+fGX4jqZyBLCH1TzrsO6ioOeWfZXUMBAvTqv0
 5zTm7RF0MRKX47SGjWkFXE4MaDKMLaiEUKzWvjTFQE0g1uDd2Bj1tVVE2vDQgB1Cq4WeZC
 qJ+ecGtM2zpz6hM9aXspVgsLR0XlUEo=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-28-aSEIjKsYPhG7yOzkCMUgKg-1; Tue, 30 Aug 2022 17:34:13 -0400
X-MC-Unique: aSEIjKsYPhG7yOzkCMUgKg-1
Received: by mail-wm1-f72.google.com with SMTP id
 c66-20020a1c3545000000b003a5f6dd6a25so10690420wma.1
 for <grub-devel@gnu.org>; Tue, 30 Aug 2022 14:34:13 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc;
 bh=J6LiHYlMSflRU+hAqOAadkjG44Fj0orfhB9ZRJmLoqo=;
 b=W22J1zSO4LG/V+GQ14DNIA3I7A37S17lYMWEgY2DLBl+bIhPvqfed6sI2NqngmkX76
 0jnZb1R0h1gkTAg9EtTq8mWjTL5WaTimxZpNxXsXVFreSsyS96W+V+mI2hEyDbRqmdi4
 cQIKwn8OrT5O/YXEgOy7As74czAKyc/zSnWJxcxK9J2gQMwP4PJ+6p47k7o4hlsCi/H6
 psWYLXcTozsa0of6WSvr0URsCcYKPz+09ehXVagl6HAufKJUpbkR7a4NktcDifCabPZs
 GGiRWiEsOgi0OBrjm+UoDB41/reD0OAAdEUnKfzj2zGZPk4GnAmAlEozKZubaJwUM3DD
 OVng==
X-Gm-Message-State: ACgBeo1fRdSHmUnMZNRI8+bIpHZrMQVUddux7rdaFAgxN+MLrn5Xd/Ug
 /4hTo+0XiqpXRJakX+1OtpbTQ/5xGqSxuk7SKxwm93qxgrAt5KHizePpkayBugdKdH7qsG40fAx
 5tBO4DaxEEHOJSaumHedsSJo/gJYm323zPP2Ntxf3j2cAbq/rPo9+kSafBU4X3w==
X-Received: by 2002:adf:aa81:0:b0:225:2f16:177f with SMTP id
 h1-20020adfaa81000000b002252f16177fmr10300284wrc.433.1661895251998; 
 Tue, 30 Aug 2022 14:34:11 -0700 (PDT)
X-Google-Smtp-Source: AA6agR7jqUR3AmRi6fK2rPc697oJDjuC6jYEyT45dxQdae3jUB7TfHrhI6nig+NNKx/jElcLrO4Yjg==
X-Received: by 2002:adf:aa81:0:b0:225:2f16:177f with SMTP id
 h1-20020adfaa81000000b002252f16177fmr10300271wrc.433.1661895251694; 
 Tue, 30 Aug 2022 14:34:11 -0700 (PDT)
Received: from [192.168.1.130] (205.pool92-176-231.dynamic.orange.es.
 [92.176.231.205]) by smtp.gmail.com with ESMTPSA id
 o5-20020a5d6705000000b00225285b8136sm10172611wru.38.2022.08.30.14.34.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 30 Aug 2022 14:34:11 -0700 (PDT)
Message-ID: <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
Date: Tue, 30 Aug 2022 23:34:10 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
Cc: =?UTF-8?Q?Philip_M=c3=bcller?= <philm@manjaro.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>,
 Robbie Harwood <rharwood@redhat.com>
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
From: Javier Martinez Canillas <javierm@redhat.com>
In-Reply-To: <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 30 Aug 2022 21:36:11 -0000

On 8/30/22 23:14, Mike Gilbert wrote:> On Tue, Aug 30, 2022 at 4:16 PM Robbie Harwood <rharwood@redhat.com> wrote:
>> Why doesn't grub on the MBR get updated when you install a new grub
>> package?  That seems like the real issue here - what am I missing?
> 
> I think the grub project tries to maintain config file compatibility
> with older versions so that users can use new config files even if an
> older grub version is still installed in /boot/grub.
>

In my opinion the grub configuration scheme is already too complex (a script
that executes a set of scripts that generate sections of a script executed
on boot) to also throw backward compatibility in the mix.

I agree with Robbie here, either don't re-generate your GRUB config file in
a installed system or update the GRUB core image in the embedding gap too.

Anything but that feels like an uphill battle to me and would just add much
more complexity.
 
>> Regardless, if we can't count on fwsetup being updated, then I think we
>> need to go back to the original version of my patch which doesn't have
>> --is-supported.
>

Indeed. The original patch didn't use that option, it was added to address
some feedback that Robbie had on an earlier version.
 
> You could add a feature flag, which causes grub-core to set an
> environment variable when a new feature is supported. See the features
> array in grub-core/normal/main.c.
>
> You would then check for this feature flag in the grub.d snippet
> before calling fwsetup --is-supported.
>

Please don't. As mentioned, I think we should aim to simplify the grub.cfg
instead of making it more complicated.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat


