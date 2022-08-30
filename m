Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oT9xi-0000km-2z
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2022 18:44:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53162)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1oT9xg-0000kc-DV
 for grub-devel@gnu.org; Tue, 30 Aug 2022 18:44:00 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:42826)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1oT9xa-0001wi-5m
 for grub-devel@gnu.org; Tue, 30 Aug 2022 18:43:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1661899432;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Sz/alZbdgvCmxkZkyf8JwuDiYbhBcn6pq2sKUIMvUyk=;
 b=Hf0AzA8nmrbeDxqxcT52FLAPffOUPWaFOnQKX7l8VuOrv5vSm7d2BEMLsW1pCl4rWxSc0H
 6Spc32nwL3K9QodtjBHh1VBGPOAyVKgxDnA+6CP1fHU1NW3Z60WXVaFwJytRdVxQuLfL2q
 d9qTEyhSbeDMMQgOVM+HsIUvEnH7s14=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-206-1M-Qu9lfPeqGOBX-enSlHA-1; Tue, 30 Aug 2022 18:43:51 -0400
X-MC-Unique: 1M-Qu9lfPeqGOBX-enSlHA-1
Received: by mail-wm1-f69.google.com with SMTP id
 203-20020a1c02d4000000b003a5f5bce876so10765117wmc.2
 for <grub-devel@gnu.org>; Tue, 30 Aug 2022 15:43:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc;
 bh=Sz/alZbdgvCmxkZkyf8JwuDiYbhBcn6pq2sKUIMvUyk=;
 b=2nq8LigPlMoFdtlOaz/VueyBYvlmqZshbnXE6GeXMPg6Su9297iBSMOjZjAr7T3UoG
 OIYdU3Vg8VG5AyQWiXZ0Xuk2labEcUXQ+Z1xVWQI3KXn3fYpCTuEiBA2RVUDntFKSxxw
 zOA46+AJ+5dc8kxGZaXWAJ/azugl+WnnwAqHtFeqbln2BTW5X+TCBuGWghBSnvDy2nmN
 7PQGgTGnkGwaCgQJHotEJBkMAy3ayHM5ExxMYVBxt5K6KyCgLlT6IjKfRwksXKhd/kIC
 JqjuFlvJ28AZzM+TsSL0j+5oKURBVoKJZgDLOwBbnlHPRHVUPI4kZmLamIZU1qPUHIqC
 yL+A==
X-Gm-Message-State: ACgBeo3GSPRIbhAF+muxvVN0QdcjSbfpubDfSzc0ADSzIJpYeAoh+N1j
 TUGFVInNSwE3sud9BClloL6oJZmJTAJgR8HFwMimrh33eTnDps6IGnoVhGxikZzkPRJhRjX0aIi
 AH+nil7GMTVo=
X-Received: by 2002:a1c:770f:0:b0:3a5:ef7f:2973 with SMTP id
 t15-20020a1c770f000000b003a5ef7f2973mr104245wmi.111.1661899430149; 
 Tue, 30 Aug 2022 15:43:50 -0700 (PDT)
X-Google-Smtp-Source: AA6agR4Xkr8JMcCO2GwvW8ZL+k2g+AYT9q5gMd5w2E7t6aPTy41Vw1nQQ7BaztIFCPJklRPI/kN2IA==
X-Received: by 2002:a1c:770f:0:b0:3a5:ef7f:2973 with SMTP id
 t15-20020a1c770f000000b003a5ef7f2973mr104237wmi.111.1661899429945; 
 Tue, 30 Aug 2022 15:43:49 -0700 (PDT)
Received: from [192.168.1.130] (205.pool92-176-231.dynamic.orange.es.
 [92.176.231.205]) by smtp.gmail.com with ESMTPSA id
 r9-20020a05600c424900b003a61306d79dsm126435wmm.41.2022.08.30.15.43.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 30 Aug 2022 15:43:49 -0700 (PDT)
Message-ID: <1894ac74-5868-f54f-8013-79aaca385f9f@redhat.com>
Date: Wed, 31 Aug 2022 00:43:48 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
To: =?UTF-8?Q?Philip_M=c3=bcller?= <philm@manjaro.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>,
 Robbie Harwood <rharwood@redhat.com>
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
 <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
 <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
From: Javier Martinez Canillas <javierm@redhat.com>
In-Reply-To: <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 30 Aug 2022 22:44:00 -0000

On 8/31/22 00:07, Philip Müller wrote:
> On 30.08.22 23:34, Javier Martinez Canillas wrote:
>>> You could add a feature flag, which causes grub-core to set an
>>> environment variable when a new feature is supported. See the features
>>> array in grub-core/normal/main.c.
>>>
>>> You would then check for this feature flag in the grub.d snippet
>>> before calling fwsetup --is-supported.
>>>
>> Please don't. As mentioned, I think we should aim to simplify the grub.cfg
>> instead of making it more complicated.
> 
> Well I think it would be the best approach to add backward compatibility 
> as most users don't even know on how to install grub via grub-install.
> That is done via the graphical installer Calamares on most Arch-based 
> Distributions. Updating the grub menu is common if you install multiple 
> kernels or use snapshots via BTRFS.
> 
> Simply calling 'fwsetup' is a big NO-NO to me and others. The old 
> version runs into the EFI firware or simply turn off the PC during boot, 
> which creates boot loops for some or unbootable systems.
>

I'm OK to not call fwsetup at all, that's what we originally had in the
series posted by Robbie, for example in v2:

https://lists.gnu.org/archive/html/grub-devel/2022-08/msg00169.html

Then they added the fwsetup --is-supported option as mentioned because
other developer asked for that. That patch was included in v3 onward:

https://lists.gnu.org/archive/html/grub-devel/2022-08/msg00196.html
 
> I checked on my end with an older grub in /boot and the updated menu.cfg 
> script. Only when removing the snippet of 30_uefi-firmware the system is 
> bootable again.
>

That's fair. Then probably what we should do is to partially revert
commit 26031d3b1016 ("efi: Don't display a uefi-firmware entry if
it's not supported"). Something like the following patch perhaps ?

From c3edc64687686d9a5a54f769ec03101b2c4cdef1 Mon Sep 17 00:00:00 2001
From: Javier Martinez Canillas <javierm@redhat.com>
Date: Wed, 31 Aug 2022 00:30:31 +0200
Subject: [PATCH] templates: Don't execute fwsetup unconditionally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 26031d3b1016 ("efi: Don't display a uefi-firmware entry if it's not
supported") added a new `fwsetup --is-supported` option that could be used
to check if the firmware allows to enter into a firmware user interface.

That option was then used by /etc/grub.d/30_uefi-firmware script to figure
out whether a `fwsetup` entry should be included or not in the boot menu.

But unfortunately, old GRUB images will fail to boot if are booted with an
updated GRUB config file. Since the `fwsetup --is-supported` call would be
taken as a plan `fwsetup` with no options.

This could either lead to a crash (i.e: on legacy BIOS systems where that
is not supported) or to the machine entering into the firmware settings.

To prevent that, let's partially revert the mentioned commit and keep the
old logic that didn't execute the `fwsetup` command and just included an
entry for it if GRUB is executed in an EFI platform.

Fixes: 26031d3b1016 ("efi: Don't display a uefi-firmware entry if it's not supported")
Reported-by: Philip Müller <philm@manjaro.org>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---
 util/grub.d/30_uefi-firmware.in | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/util/grub.d/30_uefi-firmware.in b/util/grub.d/30_uefi-firmware.in
index c1731e5bbbb3..b6041b55e2a0 100644
--- a/util/grub.d/30_uefi-firmware.in
+++ b/util/grub.d/30_uefi-firmware.in
@@ -31,8 +31,7 @@ LABEL="UEFI Firmware Settings"
 gettext_printf "Adding boot menu entry for UEFI Firmware Settings ...\n" >&2
 
 cat << EOF
-fwsetup --is-supported
-if [ "\$grub_platform" = "efi" -a "\$?" = 0 ]; then
+if [ "\$grub_platform" = "efi" ]; then
 	menuentry '$LABEL' \$menuentry_id_option 'uefi-firmware' {
 		fwsetup
 	}
-- 
2.37.1

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat


