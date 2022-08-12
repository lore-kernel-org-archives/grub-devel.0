Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMLGZ-0004LJ-Pi
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 23:23:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43172)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <btrotter@gmail.com>)
 id 1oMLGV-0004KK-AT
 for grub-devel@gnu.org; Thu, 11 Aug 2022 23:23:17 -0400
Received: from mail-yb1-xb34.google.com ([2607:f8b0:4864:20::b34]:47048)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <btrotter@gmail.com>)
 id 1oMLGT-0002JR-JM
 for grub-devel@gnu.org; Thu, 11 Aug 2022 23:23:15 -0400
Received: by mail-yb1-xb34.google.com with SMTP id b144so4512534yba.13
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 20:23:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc;
 bh=eZSj7ETI+iuiscrTI6+l4FTa1GjyXd9wkrgxBXiniks=;
 b=kmfXn4pWniW5YaVUVmQJRgxp4P0vztk0rDkk1n7MkgohYDbPwkWOylHKvStBaBM9He
 nuWiA3vqkXRP8uAMY0i8pk+iWIMhbQOk30vBCCfvJ5ST57loqYXGamTyzI39CVZ3KNQj
 btt0hmkINxeGbiCJNHUioE2xMhMDpi5dTA0nbtJHOpvZKWL3Q0+kVV31FLZAbb+d7izr
 Jb7YStTIoXHSacjYfBNshQ1s+ovjPWdzLCj9n2LLgwY8VS4G6viqqHDJ53rTGMHkFeDA
 ESQ7NrtFBXOTzWes/2l2LpdXWdxSCpdyBz1RTC1hOOnxVYCqEkImdZDhkAhO9NM8Qml0
 NjNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc;
 bh=eZSj7ETI+iuiscrTI6+l4FTa1GjyXd9wkrgxBXiniks=;
 b=Kl23apOctk2R+fxAwrVN3lnBE7rXsXjMJte369t7sxOLBpgAQmaUymjYp4sVtVYIYj
 RYql6X6Wk5A7b7IdlNli/a/R6z5SlfS1ZgHol4z1nlM8eeoy0ghEUBlP2GUgI7n8F5IX
 obKfYtQFoGaaZvEU66YbUJ9B9DkLVGuKuujKoAmzWe9mL/n3rPAuCDbpTxRve6JjbMAA
 L6tiz2eZ7BFSNID1GHvyU0/OfrCciy7/lcphWt+9auU4RAsomgnkf3tYj6zgxhAKhs6R
 ZexkfKAw7Y4B61UZeEzfax8ptxopWwMJWZTZy7s+J60sWPuNvLI0N5SPi23BEHpNtiFE
 kgIQ==
X-Gm-Message-State: ACgBeo3oraBG/74mNUP2W42yFgqxfAs2VGKA2VJLctH/dwEl9BUksavI
 qX2sKE6geg+813Ptl6977YSVgEzYYAnYR8k0kfY=
X-Google-Smtp-Source: AA6agR6+0FuRGI5TkiB4BlZTULVdxm6BPysYRXCjl1Lvw21aXjGFDJcxkUrwkO1xgExZUY+iSDkf0QG3Iz/sfn/N41A=
X-Received: by 2002:a25:d658:0:b0:67b:37ca:dc04 with SMTP id
 n85-20020a25d658000000b0067b37cadc04mr1944514ybg.431.1660274591570; Thu, 11
 Aug 2022 20:23:11 -0700 (PDT)
MIME-Version: 1.0
References: <7aab2990-9c57-2456-b08d-299ae96ac919@apertussolutions.com>
 <CAELHeEfZ-feZnexp7Gx3VAJPerENcoO1Uccbe3xxUX95jvLUdA@mail.gmail.com>
 <b1e7b545-8e66-5dc0-ff5a-9f69d1751a5f@apertussolutions.com>
 <CAELHeEcEN=4YrPJROvzHoOiqqe5Bk0f8pDCZDnQ6aS=2LdwNow@mail.gmail.com>
 <f09fe749-e139-db6a-b2ad-45db76da04ae@apertussolutions.com>
 <CAELHeEe5H8BNf8K22XRm3hXf=_imHBnf-MHcFYvPCXX7GYkt4w@mail.gmail.com>
 <203110bb-b70b-b4f1-9453-46136659f84c@apertussolutions.com>
 <CAELHeEe2CiTXfMf3OYu3bzc_kH=rs4qzC-4XQL12AM=Nq8Csjw@mail.gmail.com>
 <20220810174638.GA7906@srcf.ucam.org>
 <CAELHeEdNgYCh_kQwWpEc4aXw-YL-KGrAeDCL-VaG3ChFs6LNVw@mail.gmail.com>
 <20220811182502.GA32433@srcf.ucam.org>
In-Reply-To: <20220811182502.GA32433@srcf.ucam.org>
From: Brendan Trotter <btrotter@gmail.com>
Date: Fri, 12 Aug 2022 12:52:58 +0930
Message-ID: <CAELHeEcfHSXewFCywsYeN_g8Q_BNG+4tP-QENO5QBw8Dj91yMA@mail.gmail.com>
Subject: Re: Linux DRTM on UEFI platforms
To: Matthew Garrett <mjg59@srcf.ucam.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Ard Biesheuvel <ardb@kernel.org>, 
 Daniel Kiper <daniel.kiper@oracle.com>, Alec Brown <alec.r.brown@oracle.com>, 
 Kanth Ghatraju <kanth.ghatraju@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, 
 "piotr.krol@3mdeb.com" <piotr.krol@3mdeb.com>, 
 "krystian.hebel@3mdeb.com" <krystian.hebel@3mdeb.com>,
 "persaur@gmail.com" <persaur@gmail.com>, 
 "Yoder, Stuart" <stuart.yoder@arm.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 "michal.zygowski@3mdeb.com" <michal.zygowski@3mdeb.com>, 
 James Bottomley <James.Bottomley@hansenpartnership.com>, 
 "lukasz@hawrylko.pl" <lukasz@hawrylko.pl>, linux-efi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Morris <jmorris@namei.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b34;
 envelope-from=btrotter@gmail.com; helo=mail-yb1-xb34.google.com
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
X-List-Received-Date: Fri, 12 Aug 2022 03:23:17 -0000

Hi,

On Fri, Aug 12, 2022 at 3:55 AM Matthew Garrett <mjg59@srcf.ucam.org> wrote:
> On Thu, Aug 11, 2022 at 07:25:58PM +0930, Brendan Trotter wrote:
> > On Thu, Aug 11, 2022 at 3:16 AM Matthew Garrett <mjg59@srcf.ucam.org> wrote:
> > > The kernel has no way to know this - *any* code you've run before
> > > performing a measurement could tamper with the kernel such that it
> > > believes it's fine. This is just as true in DRTM as it is in SRTM. But
> > > you know what the expected measurements should be, so you're able to
> > > either seal secrets to those PCR values or rely on remote attestation.
> >
> > In this scenario the kernel has no idea what the measurement should
> > be, it only knows the measurement that a potentially malicious boot
> > loader felt like giving the kernel previously (e.g. when the kernel
> > was installed).
>
> Even if the kernel has an idea of what the measurement should be, it has
> no way to verify that what it believes to be true is true - any
> malicious code could simply have modified the kernel to believe that
> anything it asks the TPM returns the "correct" answer.

Right. To achieve the best possible security; you'd need Secure Boot
to ensure that the kernel itself wasn't modified, and then the kernel
establishes a dynamic root of trust itself.

Anything involving a boot loader (e.g. Secure Boot ensure's boot
loader wasn't modified, then boot loader ensure's kernel wasn't
modified, then ....) increases the attack surface for no benefit.

> > > Measurements are not opaque objects. If you're not able to reconstruct
> > > the expected measurement then you're doing it wrong.
> >
> > OK; so to detect if boot loader has always given kernel a bad/forged
> > measurement; the kernel repeats all of the steps involved in creating
> > the measurement itself exactly the same as the boot loader should have
> > (but might not have) so that kernel can compare a "known
> > good/trustworthy" measurement with the useless measurement that the
> > boot loader created for no sane reason whatsoever?
>
> No, some external agent does. Code running on the local machine can
> never determine whether the machine is trustworthy.

This part of the conversation evolved from "there's no way for kernel
to detect a MiTM boot loader (that provides a bad/forged
measurement)".

I'm not convinced an external agent can detect "bad/forged
measurement" either. E.g. if a MiTM boot loader always provided a
bad/forged measurement the external agent won't detect it (as the
measurement always matches the expected measurement), and then if the
MiTM boot loader is replaced by a good/honest boot loader the external
agent will decide that the good/honest boot loader is malicious
because its measurement doesn't match the expected bad/forged
measurement.

- Brendan

