Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mGFbq-0007tb-Js
	for mharc-grub-devel@gnu.org; Wed, 18 Aug 2021 03:03:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52898)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javier@dowhile0.org>)
 id 1mGFbo-0007rL-Nc
 for grub-devel@gnu.org; Wed, 18 Aug 2021 03:03:32 -0400
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729]:38489)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <javier@dowhile0.org>)
 id 1mGFbk-0003MZ-Cf
 for grub-devel@gnu.org; Wed, 18 Aug 2021 03:03:31 -0400
Received: by mail-qk1-x729.google.com with SMTP id az7so1900362qkb.5
 for <grub-devel@gnu.org>; Wed, 18 Aug 2021 00:03:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dowhile0-org.20150623.gappssmtp.com; s=20150623;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=Dmnc4v0xHQHWqhk32tGI2Fo+oeEWUfRDT3zprTAahWY=;
 b=sFA7CuYXhIxOO002w+4Kgr/A6y9LJknrgG2IHNVViifm+uKrotlpVKJOzhD2h9qRkX
 YXO6jiZUqSoOs3oBA3wM1HKAMVN4/F5ONII5NJAA9XDiJMfB65o1AgevnTnXbrfRcUkR
 +UkP2y+MgrkwSJzYK5+Ci3r0WV5A+iVHMkY8CVTMp/UEfock64QFZpqr4dTNZh4Ej8Su
 ECvxr4t/vopIJA3VhnR2PFieK8YPUKMVgWg5rJuqJ3g2+CTpGzzmhk6GGhMNayxfIVQB
 JAGpQ/dHoLRojbYVGxKlwSj3BL8gFFN7+1DA7PNvPw9w1fVmFglB41ShxdmLV0958Qp+
 0uwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=Dmnc4v0xHQHWqhk32tGI2Fo+oeEWUfRDT3zprTAahWY=;
 b=ZILGhkSMWFj5LitzEMQow2kFJHazl7QGTcuqp/0ajExv0jxjGVu6lP1PfDZX6CdBQF
 JBVTxEfmI2TsVQyPTP/q6OqJSvtDw+vvlHsiSlnNlOSyTqgqZdBZNYxQBey7vvkjpzus
 rRTcQtDz8XJuxV3Q27kA43R3WIgTHBXYBeepbslAUiGoM994hdBsRinbTDiFYVxFQH4F
 MBRBtN65vPswMaOn3SVJxhwqB2yP6AibYV2XuXYZvuZL1X2xiV4E0GvOAUi/kJJuS6un
 ++P3pi4mOgzBpGiCsUxB8YrhH7tEgQRNdxmt7tDl7ItLC+2guK+7DjvZOMMkOk12nZIQ
 5lQQ==
X-Gm-Message-State: AOAM531RFBB+pw/BA3VgbPNabkjs2iAT2WI5dzBa5whHQMiwR4nFTETq
 SUBruskGT77ixg9Cn9aLZ7yGzWl3av4gSywY5Mfd54LhDLSh8Q==
X-Google-Smtp-Source: ABdhPJzm49VuOzuU/j/Ah9R0Oke6Cd6F0wrSF9HL+B08iBo8dVhIvRbn/FqHp3J7GVvB6dzGvmIODD5n1w/6x84DBM0=
X-Received: by 2002:a05:620a:4016:: with SMTP id
 h22mr5856206qko.115.1629270206103; 
 Wed, 18 Aug 2021 00:03:26 -0700 (PDT)
MIME-Version: 1.0
References: <CAHzAAWSsCVPvijzKkn0iaP5cL3V=q2U2w5RyrwT1Qk_Un=3Djg@mail.gmail.com>
In-Reply-To: <CAHzAAWSsCVPvijzKkn0iaP5cL3V=q2U2w5RyrwT1Qk_Un=3Djg@mail.gmail.com>
From: Javier Martinez Canillas <javier@dowhile0.org>
Date: Wed, 18 Aug 2021 09:03:15 +0200
Message-ID: <CABxcv=nC=Ksei+wACA2Tq-v_-BJ4Z6pPrZ4-ihYA3BeoXu1yPw@mail.gmail.com>
Subject: Re: blscfg module $early_initrd and $default_kernelopts variables
To: The development of GNU GRUB <grub-devel@gnu.org>, mjsbeaton@gmail.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: none client-ip=2607:f8b0:4864:20::729;
 envelope-from=javier@dowhile0.org; helo=mail-qk1-x729.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 18 Aug 2021 07:03:32 -0000

Hello Mike,

On Wed, Aug 11, 2021 at 3:17 PM Mike Beaton <mjsbeaton@gmail.com> wrote:
>
> I was wondering if anybody could possibly help out and clarify, is there any official documentation around the existence, and correct use, of the blscfg $early_initrd and $default_kernelopts variables?
>

The blscfg module is not in upstream GRUB yet and it's only present in
the downstream package of some distros (e.g: Fedora Linux, Endless
OS). The mailing list is not a proper venue to discuss downstream
specific features and instead should be reported for your distribution
(i.e: Fedora's bugzilla).

> https://github.com/rhboot/grub2/blob/fedora-35/grub-core/commands/blscfg.c#L764

This variable is not used anymore and is only there for backward
compatibility. Now in Fedora the kernel command line parameter is
stored in the BLS snippets instead.

> https://github.com/rhboot/grub2/blob/fedora-35/grub-core/commands/blscfg.c#L788
>

The goal of this variable was to support the
GRUB_EARLY_INITRD_LINUX_CUSTOM option in /etc/default/grub, and so the
/etc/grub.d/10_linux script looks at this and sets the early_initrd
variable. So the use should be to set that option and then run
grub2-mkconfig as you would do on a non-BLS setup.

But I believe that instead the correct way should be for the BLS
snippet created to contain two devicetree options, and drop the
$early_initrd variable as well.

Best regards,
Javier

