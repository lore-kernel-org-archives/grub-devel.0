Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oJ9pK-0002Ey-4G
	for mharc-grub-devel@gnu.org; Wed, 03 Aug 2022 04:34:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42802)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fabio.ornellas@gmail.com>)
 id 1oJ9ow-0002Dd-UL
 for grub-devel@gnu.org; Wed, 03 Aug 2022 04:33:41 -0400
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236]:44684)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fabio.ornellas@gmail.com>)
 id 1oJ9ov-0007MW-1F
 for grub-devel@gnu.org; Wed, 03 Aug 2022 04:33:38 -0400
Received: by mail-oi1-x236.google.com with SMTP id bb16so19178241oib.11
 for <grub-devel@gnu.org>; Wed, 03 Aug 2022 01:33:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=fZj7h32tS0grO9NmXp7RV4jK3Vro384FBeurs8edPdA=;
 b=cxo9BZ1jOqwXdCyGVvp6i4reIG52Goyw/IBeU2AibL58sJUbCZgR6kqGiH7W8Dt5h7
 cGfSjCi2/YbsehBmoHQaXStrN3fHcp0tThzO9o5yavMEHP1TVjcmmuSgF68kg9l+f7xj
 KuneMhMe15QP2JpcMyGzq8PvAU9+Rj1h0zBqapQlwcm5eCDjR1TH1TY0ZeyBqzl0lgCE
 XKKvgir9IOaF2NhjKBBEY20uToqRUwNOWq2/46oAinXa1HhvieCy0IVKn23ZUucE7HlT
 O6vfQ7ZeFDly7gGlmVfYQiJH7INZmsI32QTxZkNYp06ure205FQ4M19ae0mtQ6q5CWbg
 JnUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=fZj7h32tS0grO9NmXp7RV4jK3Vro384FBeurs8edPdA=;
 b=69zvzkuwW76FpPK4Bzb2oWJBATEiawi5Yr8AmJ8K4DKlkzFzwGvJvW46NVZbQbdctw
 P86k4cPp2x8la5B6G/1HBM5VHTTpGzHMtXR+yRHv7npCCwF18y5w28hQDy32JcrnvZ76
 ggf5696eqW4/xh/xIlZrHCXeB2C1Z4emQgY2F6VF5f9NwI323Crr623uJrzr1+puav7k
 w7qlBS5NdC6FQZtzuPq1qkdiUI6eSuzXD4xDwBUBBm4qm8skOvTZqRdX4KQIjD7oM/4R
 bVNQs+abdQQWKohoUHlvkI6M1HkDp6rBbd6jBe7uXilL4CSacbW9roXQmI/KFUntbo8k
 pIGA==
X-Gm-Message-State: ACgBeo2Yhf/XBvur5voH4eLSq9T1gNJ72REr7SO7MEInBtOk6+1SOeEj
 m3y47mj5Fhxp3O5VSb4/yB0b/h5Nd7CKsAp2xemZLZ3VN0Y=
X-Google-Smtp-Source: AA6agR6rrS8Ho08422QnUmgA2uDCFojx4EGfKRgkP86PkkJixtKTXBSTRdXCOIl6WeZMb+gwMu1Oyw1Y8bVD72SCh3g=
X-Received: by 2002:a05:6808:1446:b0:33a:c7e0:e88d with SMTP id
 x6-20020a056808144600b0033ac7e0e88dmr1240553oiv.123.1659515613533; Wed, 03
 Aug 2022 01:33:33 -0700 (PDT)
MIME-Version: 1.0
References: <CADgii4Oz=xDAvZ0RmTOy8XsLeOkBVDrnuVEenSDhAg+N3i_Y3Q@mail.gmail.com>
 <CAEaD8JOfuB8wbKfda1pJCkQcoyzdTujZ-eB9RQkG7yHR0GMZUQ@mail.gmail.com>
In-Reply-To: <CAEaD8JOfuB8wbKfda1pJCkQcoyzdTujZ-eB9RQkG7yHR0GMZUQ@mail.gmail.com>
From: Fabio Pugliese Ornellas <fabio.ornellas@gmail.com>
Date: Wed, 3 Aug 2022 09:32:57 +0100
Message-ID: <CADgii4PdkdJQnfg6HbYUtSQQFCoqhZrWWrb2nVvJBG54M7X8yw@mail.gmail.com>
Subject: Re: Fix keyboard layouts other than us
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::236;
 envelope-from=fabio.ornellas@gmail.com; helo=mail-oi1-x236.google.com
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
X-List-Received-Date: Wed, 03 Aug 2022 08:33:43 -0000

Vladmir, not sure I get your point. Eg: I use Dvorak, which merely
requires translation of "regular" keys. For this case (and many other
similar layouts), the patch I suggested simply applies translation on
TOP of whatever the console driver gave back. If you check for USB
keyboard drivers for example, there's already code that should be able
to handle keyboard mapping in place.

Wouldn't it make sense to push for keyboard layout for console driver,
even if it means that a subset of keyboard layouts would work? It
certainly would beat 100% of non-us keyboards not working :-P

Fabio Pugliese Ornellas

On Sun, Jul 31, 2022 at 1:07 PM Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
>
> Le dim. 31 juil. 2022, 12:41, Fabio Pugliese Ornellas <fabio.ornellas@gma=
il.com> a =C3=A9crit :
>>
>> Hi there,
>>
>> I've been trying to set up my grub for my Dvorak keyboard. It seems
>> that everywhere I look points to something like:
>>
>> insmod keylayouts
>> keymap /boot/grub/bepo.gkb
>>
>> In practice however, this does NOT work at all.
>>
>> After some debugging, here's what I've found:
>>
>> - grub-core/commands/keylayouts.c has grub_term_map_key() which does
>> the actual mapping.
>> - This function is only referred by
>>   - grub-core/term/at_keyboard.c (via ps2.c)
>>   - grub-core/term/usb_keyboard.c
>>
>> In my case, at GRUB command prompt, terminal_input tells:
>>
>> - Current terminal is console.
>> - Neither at_keyboard nor usb_keyboard are available.
>>
>> So no wonder the keymap does not work...
>>
>> I drafted the attached patch to grub-core/term/efi/console.c and
>> grub-core/i386/pc/console.c, which should make use of
>> grub_term_map_key() and fix the problem. I unfortunately can't test it
>> because of this Ubuntu build issue
>> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1914953/comments/7
>> ... separate issue though.
>>
>> Anyhow, any advice on whether this patch would / would not work?
>>
>> It seems reasonable to me that keyboard mapping should happen at
>> grub-core/kern/term.c at grub_getkey_noblock() instead though, as
>> fixing it there (immediately after term->getkey (term) call), in
>> theory, would fix things for all cases.
>>
>> WDYT?
>
> Mostly doesn't work. Firmware services and (even more) serial terminal la=
ck information like Right Alt press and 102nd key. Without them many layout=
s are unusable
>>
>>
>> Thanks.
>>
>> Fabio Pugliese Ornellas
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

