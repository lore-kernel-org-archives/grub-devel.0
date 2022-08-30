Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oT8Zx-0004JU-VG
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2022 17:15:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47888)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1oT8Zw-0004JK-OL
 for grub-devel@gnu.org; Tue, 30 Aug 2022 17:15:24 -0400
Received: from dev.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]:35529
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1oT8Zu-00053l-2H
 for grub-devel@gnu.org; Tue, 30 Aug 2022 17:15:23 -0400
Received: by mail-ed1-f50.google.com with SMTP id s11so15842636edd.13
 for <grub-devel@gnu.org>; Tue, 30 Aug 2022 14:15:09 -0700 (PDT)
X-Gm-Message-State: ACgBeo1WrHyrTYiJ3S87OLvj3vTp4+Pi8rhnaBt763eCak6MxYJJAmlX
 cuDXm4M+TGp42inpa1/bIfwQUvNLoEjb99BabWM=
X-Google-Smtp-Source: AA6agR4J9LRGCnAKvWFS0m8zXJhx6+v2tdYyvpy7bjIG4gGCTyUZwOdvWdP8hsqd+goj1kEm8G9qYSmeJRc5lh1do8s=
X-Received: by 2002:a05:6402:268b:b0:446:381d:7b45 with SMTP id
 w11-20020a056402268b00b00446381d7b45mr21942349edd.372.1661894107144; Tue, 30
 Aug 2022 14:15:07 -0700 (PDT)
MIME-Version: 1.0
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
In-Reply-To: <jlgtu5tbi6e.fsf@redhat.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Tue, 30 Aug 2022 17:14:55 -0400
X-Gmail-Original-Message-ID: <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
Message-ID: <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Philip_M=C3=BCller?= <philm@manjaro.org>, 
 Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>, 
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 30 Aug 2022 21:15:24 -0000

On Tue, Aug 30, 2022 at 4:16 PM Robbie Harwood <rharwood@redhat.com> wrote:
> Why doesn't grub on the MBR get updated when you install a new grub
> package?  That seems like the real issue here - what am I missing?

I think the grub project tries to maintain config file compatibility
with older versions so that users can use new config files even if an
older grub version is still installed in /boot/grub.

> Regardless, if we can't count on fwsetup being updated, then I think we
> need to go back to the original version of my patch which doesn't have
> --is-supported.

You could add a feature flag, which causes grub-core to set an
environment variable when a new feature is supported. See the features
array in grub-core/normal/main.c.

You would then check for this feature flag in the grub.d snippet
before calling fwsetup --is-supported.

