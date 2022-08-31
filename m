Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTFcU-0003M7-EX
	for mharc-grub-devel@gnu.org; Wed, 31 Aug 2022 00:46:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50204)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <droidbittin@gmail.com>)
 id 1oTFcS-0003Ly-M3
 for grub-devel@gnu.org; Wed, 31 Aug 2022 00:46:28 -0400
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c]:45748)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <droidbittin@gmail.com>)
 id 1oTFcO-00088C-KQ
 for grub-devel@gnu.org; Wed, 31 Aug 2022 00:46:28 -0400
Received: by mail-pf1-x42c.google.com with SMTP id z187so13323852pfb.12
 for <grub-devel@gnu.org>; Tue, 30 Aug 2022 21:46:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :references:in-reply-to:mime-version:from:to:cc;
 bh=uZUE6+2g7ByiNa2dOZuOfbud/fk+4SBgUWao3YgSKpQ=;
 b=grx3kHuEKwx6M0efwncEu8RqXJB7q1fTLjn5J8x7shC6F449MzRAWaef2JBG5qGGn/
 qwf6PCSH0TCdJ9xyw7US/RSH/6i3c5fjaeBDqg/jbKNUqMTXWpPfUOhrMCJMylvJ0NqV
 OcEbYRTOcshJDSIOHP1hRYc6+FZtP0Y0UZ+necDPZWTtSnbizkJxsxETwQE4AMhk5Rvx
 gh/nX2GQFgD+411n37rlzWbBRZIqIBidxVYwtjyHFVwr6ZRNW3bO746104gpkx+9dT8r
 G7JgVamLA378dRKUlni1RStE7EyaK/+tcW1O8n4ClNrw9dqDq/4ykg+uugBR7rVb7N7J
 UJkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :references:in-reply-to:mime-version:x-gm-message-state:from:to:cc;
 bh=uZUE6+2g7ByiNa2dOZuOfbud/fk+4SBgUWao3YgSKpQ=;
 b=FCU7Q/Z9J1YtkgjrtNjbNVJIaIAEXBEvcp90Ey9fFS+mAAj2y/P9/EoUaeuMpDZnwC
 /dsAUxKUGWTqQC6YoFPLEg5/nzs3bnZp/vNkSNsfstS9daTtmfExEf0b6iPfSQFg/sQK
 u3WndNe7d64f6tx7VZLEGMkGIzL1R39S91z9thtUD59UfJyvcChno5ls05fDNlunar2B
 hCTGOJVX+iDaPSMhoM+plpejLafIvI8hl/Gxt2t6BtnKqp3nIEnMiTfYqGrk3qarpzSI
 TAXxIAj26NVGLvUtIBdgnFF/ZKsjSCxZn58n6ZKyWr0X7sOQsnjZxab5t77oqlOkMS89
 Mi5A==
X-Gm-Message-State: ACgBeo041CwuZ7kblCyJwS8VI9KuGRKag5hCryYMrtG89hjai66GmuMH
 9pBx7MKXk860si5w/HfKtlEz+9gyveo8UNy/fvfeB19/ovU=
X-Google-Smtp-Source: AA6agR7YGBzoD5OvSIGJ7/c/bZvejkWP6oiKjx3EufifQd+nURBFVK9Z+KzbstAqQRyCLzIjK6prqNkKbow5fJHIqYU=
X-Received: by 2002:a05:6a00:148c:b0:52e:a630:afc7 with SMTP id
 v12-20020a056a00148c00b0052ea630afc7mr24943238pfu.0.1661921182186; Tue, 30
 Aug 2022 21:46:22 -0700 (PDT)
MIME-Version: 1.0
Received: by 2002:a05:7022:612:b0:43:c853:4cf0 with HTTP; Tue, 30 Aug 2022
 21:46:21 -0700 (PDT)
In-Reply-To: <8ae9bea7-4dee-e389-721e-15d7a9d0dadf@manjaro.org>
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
 <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
 <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
 <1894ac74-5868-f54f-8013-79aaca385f9f@redhat.com>
 <8ae9bea7-4dee-e389-721e-15d7a9d0dadf@manjaro.org>
From: Luna Jernberg <droidbittin@gmail.com>
Date: Wed, 31 Aug 2022 06:46:21 +0200
Message-ID: <CADo9pHgBgU12gupjhD+t4++ZcoZB7bZ+_7hppdyiLge06t7QLA@mail.gmail.com>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Javier Martinez Canillas <javierm@redhat.com>,
 Mike Gilbert <floppym@gentoo.org>, 
 =?UTF-8?Q?Philip_M=C3=BCller?= <philm@manjaro.org>, 
 Daniel Kiper <daniel.kiper@oracle.com>,
 Bernhard Landauer <bernhard@manjaro.org>, 
 Mark Wagie <mark@manjaro.org>, Robbie Harwood <rharwood@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=droidbittin@gmail.com; helo=mail-pf1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 31 Aug 2022 04:46:29 -0000

Had this problem on my Arch Linux and EOS setup had to chroot in and
fiddle with this last week: https://youtu.be/b_KHtK2b5cA

On 8/31/22, Philip M=C3=BCller via Grub-devel <grub-devel@gnu.org> wrote:
> On 31.08.22 00:43, Javier Martinez Canillas wrote:
>> To prevent that, let's partially revert the mentioned commit and keep th=
e
>> old logic that didn't execute the `fwsetup` command and just included an
>> entry for it if GRUB is executed in an EFI platform.
>
> I was about to do the same on my end when we discussed it internally ...
>
> --
> Best, Philip
>
>

