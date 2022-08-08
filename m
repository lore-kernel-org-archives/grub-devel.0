Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oLBP0-0006JJ-0J
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2022 18:39:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oLBOy-0006HX-S7
 for grub-devel@gnu.org; Mon, 08 Aug 2022 18:39:12 -0400
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734]:46047)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oLBOw-0001rv-4R
 for grub-devel@gnu.org; Mon, 08 Aug 2022 18:39:12 -0400
Received: by mail-qk1-x734.google.com with SMTP id m22so7544972qkm.12
 for <grub-devel@gnu.org>; Mon, 08 Aug 2022 15:39:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=bmKIqbEv83/ZhQUd8YOROC9CZWehHxCiEaJLQDZ/T0g=;
 b=La5K9YASbh5VVHBC2UO/uT90inxVvphaweWE+IU71wykuDXbJW8QH/IxSfw4NSBEKT
 dEPrftc4yVjASY8L7VF0Afet/lU9r/8/MVOHIc+ZsLin8nG7YzM8Yk1vjpC1QFhL5inD
 SRaREpnKI6SLbGK6mzlmkjWEf4g6Bbq2M326Co2gfseotAWnVTL/8sCMKJ0Zgl0wudve
 oUz1TsWnK6qnQeoY5VX9cWGM+OiNIDnU+olsyEqFeI+TEJ4OGeV8b9rNfUwmA66zdg6T
 G34ayi+eXPq1I8f4OmlsQYxvyE+3gwA+WuIaOVJQGAm8/KDXJIJE5JqlU8NVF2mlisso
 cnrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=bmKIqbEv83/ZhQUd8YOROC9CZWehHxCiEaJLQDZ/T0g=;
 b=mVPCQ6aQIQAObZE5jVptgBN1nLS3ZbiHErRfWYXQBlpyAYiDP6jck4ww+qYVHm9TFp
 Hdn42QdEE/ZRB6TQBRNfYuOze9/y9o9WRWgWPXEZPt1rZnrA1Gx3CvapHhn0S8BNddG9
 CkhqdgCL2dKSiyFpt9O9/Wtu82KZTW8sykKDWhJOdmOmzEygXLaNHVTZPOblSLM9AWOg
 7ezYzZxOuJtuMBWO1+OOMNMJkbrpofCDFm5AJuHYROAiuIZzMRuDvCH2Ev/lSnQbC/wL
 xvg9odhI610rRDa9u8TMDvr1klAogHXGssThWBfgfwuO5TqRHY2wcSc0+EnokQH5mreM
 mGCg==
X-Gm-Message-State: ACgBeo2Xaeiq/4kO1zMAWistCWs2I5kxqjmvh9q+FhjP1ObjM4F7VS5T
 3FYsZ73dP3s/t9eYVB2+qsX9ig==
X-Google-Smtp-Source: AA6agR6MxITsWBPJDP/us496RcdxsF5MAZVB02/dCHMcF9BEsQLfyTpEv0tQrffoavRaA2jjhummaw==
X-Received: by 2002:a05:620a:4046:b0:6b5:f68a:bb7f with SMTP id
 i6-20020a05620a404600b006b5f68abb7fmr15743821qko.62.1659998348538; 
 Mon, 08 Aug 2022 15:39:08 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 v11-20020a05622a014b00b0033b30e8e7a5sm9270706qtw.58.2022.08.08.15.39.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 08 Aug 2022 15:39:08 -0700 (PDT)
Date: Mon, 8 Aug 2022 17:39:03 -0500
From: Glenn Washburn <development@efficientek.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, daniel.kiper@oracle.com
Subject: Re: [PATCH v7 10/10] tests: add support for LoongArch
Message-ID: <20220808173903.2b17113f@crass-HP-ZBook-15-G2>
In-Reply-To: <81ecc6ac-11bf-a2d6-77b3-fc2ffa87f59a@loongson.cn>
References: <20220804130143.9406-1-wuxiaotian@loongson.cn>
 <20220804130143.9406-11-wuxiaotian@loongson.cn>
 <20220804235829.7de86e1c@crass-HP-ZBook-15-G2>
 <81ecc6ac-11bf-a2d6-77b3-fc2ffa87f59a@loongson.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 08 Aug 2022 22:39:13 -0000

On Mon, 8 Aug 2022 16:08:55 +0800
Xiaotian Wu <wuxiaotian@loongson.cn> wrote:

>=20
> =E5=9C=A8 2022/8/5 =E4=B8=8B=E5=8D=8812:58, Glenn Washburn =E5=86=99=E9=
=81=93:
> > On Thu,  4 Aug 2022 21:01:44 +0800
> > Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
> >
> >> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> >> ---
> >>   tests/ahci_test.in       |  2 +-
> >>   tests/ehci_test.in       |  2 +-
> >>   tests/ohci_test.in       |  2 +-
> >>   tests/pata_test.in       |  2 +-
> >>   tests/uhci_test.in       |  2 +-
> >>   tests/util/grub-shell.in | 14 ++++++++++++++
> >>   6 files changed, 19 insertions(+), 5 deletions(-)
> >>
> >> diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> >> index 6d2e61d4e..70646a24e 100644
> >> --- a/tests/ahci_test.in
> >> +++ b/tests/ahci_test.in
> >> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_plat=
form}" in
> >>       mips*-arc | mips*-qemu_mips)
> >>   	exit 77;;
> >>       # FIXME: No native drivers are available for those
> >> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> >> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
> >>   	exit 77;;
> >>   esac
> >>  =20
> >> diff --git a/tests/ehci_test.in b/tests/ehci_test.in
> >> index df671b4b6..bf823a5de 100644
> >> --- a/tests/ehci_test.in
> >> +++ b/tests/ehci_test.in
> >> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_plat=
form}" in
> >>       mips*-arc | mips*-qemu_mips)
> >>   	exit 77;;
> >>       # FIXME: No native drivers are available for those
> >> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> >> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
> >>   	exit 77;;
> >>   esac
> >>  =20
> >> diff --git a/tests/ohci_test.in b/tests/ohci_test.in
> >> index 741ad881f..a40d3bc0a 100644
> >> --- a/tests/ohci_test.in
> >> +++ b/tests/ohci_test.in
> >> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_plat=
form}" in
> >>       mips*-arc | mips*-qemu_mips)
> >>   	exit 77;;
> >>       # FIXME: No native drivers are available for those
> >> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> >> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
> >>   	exit 77;;
> >>   esac
> >>  =20
> >> diff --git a/tests/pata_test.in b/tests/pata_test.in
> >> index 31144a8fd..4d0e7d573 100644
> >> --- a/tests/pata_test.in
> >> +++ b/tests/pata_test.in
> >> @@ -33,7 +33,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_plat=
form}" in
> >>       i386-efi)
> >>   	exit 77;;
> >>       # FIXME: No native drivers are available for those
> >> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> >> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
> >>   	exit 77;;
> >>       i386-ieee1275)
> >>   	disk=3Dhdb
> >> diff --git a/tests/uhci_test.in b/tests/uhci_test.in
> >> index 5aa5eb726..de199a281 100644
> >> --- a/tests/uhci_test.in
> >> +++ b/tests/uhci_test.in
> >> @@ -30,7 +30,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_plat=
form}" in
> >>       mips*-arc | mips*-qemu_mips)
> >>   	exit 77;;
> >>       # FIXME: No native drivers are available for those
> >> -    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi)
> >> +    powerpc-ieee1275 | sparc64-ieee1275 | arm*-efi | loongarch64-efi)
> >>   	exit 77;;
> >>   esac
> >>  =20
> >> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> >> index 4828afb7c..edf738c2a 100644
> >> --- a/tests/util/grub-shell.in
> >> +++ b/tests/util/grub-shell.in
> >> @@ -194,6 +194,16 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_p=
latform}" in
> >>   	disk=3D"device virtio-blk-device,drive=3Dhd1 -drive if=3Dnone,id=3D=
hd1,file=3D"
> >>   	serial_port=3Defi0
> >>   	;;
> >> +    loongarch64-efi)
> >> +	qemu=3Dqemu-system-loongarch64
> >> +	boot=3Dhd
> >> +	console=3Dconsole
> >> +	trim=3D1
> >> +	qemuopts=3D"-machine virt -cpu la464 -smp 2 -nographic -L ${srcdir} \
> >> +		  -bios edk2-loongarch64-code.fd $qemuopts"
> >> +	disk=3D"device virtio-blk-pci,drive=3Dhd1 -drive if=3Dnone,id=3Dhd1,=
file=3D"
> >> +	serial_port=3D
> >> +	;;
> >>       *)
> >>   	boot=3Dhd
> >>   	qemu=3Dqemu-system-i386
> >> @@ -395,6 +405,8 @@ fi
> >>   if [ x$boot =3D xhd ]; then
> >>       if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D a=
rm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D a=
rm-efi ]; then
> >>   	device=3D"device virtio-blk-device,drive=3Dhd0 -drive if=3Dnone,id=
=3Dhd0,file=3D"
> >> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D =
loongarch64-efi ]; then
> >> +	device=3D"device virtio-blk-pci,drive=3Dhd0 -drive if=3Dnone,id=3Dhd=
0,file=3D"
> > I thought you were going to change hd0 to "grubdisk" (I actually
> > suggested grubdev, but I think grubdisk is better).
> OK, maybe in this patch, I should change the "hd0" to "grubdisk0", "hd1"=
=20
> to "grubdisk1", and change the "cd0" to "grubcd"?

Not exactly, "hd0" should be "grubdisk" and "cd0" should be "grubcd".
This is to signify that that is where GRUB is being booted from. We do
not want "hd1" to be "grubdisk1" because GRUB will not be on that disk.

I think I'm seeing a problem with this (and the arm* targets) if --disk
is given more than once. This in case, there will be multiple drives
with id=3Dhd1, does qemu get confused by this? The disk handling code in
grub-shell needs to be updated (not necessarily by you though).

Glenn

> >
> >>       elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D=
 mips-arc ]; then
> >>   	device=3D"hdb "
> >>       else
> >> @@ -405,6 +417,8 @@ fi
> >>   if [ x$boot =3D xcd ]; then
> >>       if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D a=
rm64-efi ] || [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D a=
rm-efi ]; then
> >>   	device=3D"device virtio-blk-device,drive=3Dcd0 -drive if=3Dnone,id=
=3Dcd0,media=3Dcdrom,file=3D"
> >> +    elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D =
loongarch64-efi ]; then
> >> +	device=3D"device virtio-blk-pci,drive=3Dcd0 -drive if=3Dnone,id=3Dcd=
0,media=3Dcdrom,file=3D"
> > Would be nice to change cd0 to "grubcd" also.
> >
> > Glenn
> >
> >>       elif [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" =3D=
 powerpc-ieee1275 ] && [ x$pseries !=3D xy ] ; then
> >>   	device=3D"-drive if=3Dide,media=3Dcdrom,file=3D"
> >>       else
>=20

