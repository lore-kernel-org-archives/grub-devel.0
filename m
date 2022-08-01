Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIemQ-0001lT-KK
	for mharc-grub-devel@gnu.org; Mon, 01 Aug 2022 19:24:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49722)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIemO-0001lH-Jb
 for grub-devel@gnu.org; Mon, 01 Aug 2022 19:24:56 -0400
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e]:46740)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIemM-0000VJ-F4
 for grub-devel@gnu.org; Mon, 01 Aug 2022 19:24:56 -0400
Received: by mail-qt1-x82e.google.com with SMTP id x11so9215401qts.13
 for <grub-devel@gnu.org>; Mon, 01 Aug 2022 16:24:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=kv0Qu2DKLVPOQJBnRli2DWUnIgVLteFgJ91NtOGhE/A=;
 b=y0cVeAVi/Sx+6BHabTDWVm3M7oIYp7dU6CP/Js2WiitmyTotpHSVE21/xJTn26hrCV
 kLCrfONIkd/OOb2LXToSPCybXqy5RIJuTbm0Ll8hL5zneEifcUeVZ0Q0tYqa7bMObOAw
 IrWN4nPPBJMIAo7+FR8rqifWPUp3vPMq2dtnMVfbnbN95DyS9Ak8vhFdSko9rt08tbA0
 SKAPGKdMvooWqtUjKyYh61GBA9qcKUILD1mcnLEYddHZfVSeooMykm0XBx+ovzMBZMDD
 4gzjumvbL9R8o7+vjbHwLM3+Xu2AFlybwx3anPYoyWW88jLS+oLGLofQFwlZEPs2zfy0
 xF7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=kv0Qu2DKLVPOQJBnRli2DWUnIgVLteFgJ91NtOGhE/A=;
 b=t/ztHazVtUrLZCURNQvfkLcdQICzQF9Tga/Y30qcZT3b93QkDammJEdWx0L2gJ+BzA
 GOvysgmR+iW3dGgh2Mo8kcsMTzVxjlY2H/z33ns60JoFpyVugZmRgTe/99gSSJlkwUQW
 Sritr0j5wU6J9JdRCX2f60sli20pXcdH+yGjHAqd4Cdm1BinF2Z5RdhwPgJodpOVJl/5
 SdwGMNQEHje5Ce9BILUedvMHB02rfLVdt06HR8ExlN9eWIt7SuVl5eWAprzUSEnCHuYn
 ouRkzxx35salLtVvtVfaYhbyQo5LmmJDpGlCIrpDdDc/UauYK8UkHAtXKbwPMLvnXhif
 XUww==
X-Gm-Message-State: AJIora9Y67Xy24VBKIGNpI8SCJqiXG9YZMgzFjzRi6gP6L19v5Y9IkuB
 U1+9eLMDvRMhJUhJsxty1VzoVzi+NmNkv5cl
X-Google-Smtp-Source: AGRyM1tGWBfNd/Wfx3DoC9T7jMT5Mhwo6AiIpQQrT1YxxdFPYsQeWsYgjrJomJGxDhtlJXXl7zfgkg==
X-Received: by 2002:a05:622a:15c9:b0:31f:3783:bd0e with SMTP id
 d9-20020a05622a15c900b0031f3783bd0emr16216823qty.507.1659396292864; 
 Mon, 01 Aug 2022 16:24:52 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 do54-20020a05620a2b3600b006b5e833d996sm9434825qkb.22.2022.08.01.16.24.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Aug 2022 16:24:52 -0700 (PDT)
Date: Mon, 1 Aug 2022 18:24:47 -0500
From: Glenn Washburn <development@efficientek.com>
To: brutser--- via Grub-devel <grub-devel@gnu.org>
Cc: brutser@perso.be, dkiper@net-space.pl, ps@pks.im
Subject: Re: [PATCH v3 0/3] Cryptomount detached headers
Message-ID: <20220801182447.2cca083c@crass-HP-ZBook-15-G2>
In-Reply-To: <ea-mime-62e851d5-1e7d-56dd7781@www.mailo.com>
References: <20220801155027.7fc6ee9c@crass-HP-ZBook-15-G2>
 <ea-mime-62e851d5-1e7d-56dd7781@www.mailo.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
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
X-List-Received-Date: Mon, 01 Aug 2022 23:24:57 -0000

On Tue,  2 Aug 2022 00:21:09 +0200 (CEST)
brutser--- via Grub-devel <grub-devel@gnu.org> wrote:

> Glenn,
>=20
>=20
>=20
> Still resorted to screenshots for the debug (with the added dprintf):
>=20
>=20
>=20
> https://imgur.com/a/YkVMdBe

Ok, that confirms that the luks2 module is loaded and that the scan is
happening. Based on the output I think luks2_read_header must be
failing. That means that either disk reads are failing, which doesn't
seem like the case, the disk read hook is failing or the LUKS2 magic
bytes are not what they should be.

Have you verified that after creating the volume and header file that
cryptsetup/dm can open the volume successfully?

What architecture and endianness is the machine you're running
cryptsetup on and what is it for the one GRUB is running on?

To test the read hook, add 'grub_dprintf("luks2", "read hook
successed");' just before the last return statement in the function
cryptodisk_read_hook in grub-core/disk/cryptodisk.c.

Glenn

>=20
>=20
>=20
> Van: Glenn Washburn <development@efficientek.com>
> Aan: brutser--- via Grub-devel <grub-devel@gnu.org>
> Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> Datum: 01/08/2022 22:50:27 Europe/Paris
> Cc: brutser@perso.be;
> =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> =C2=A0=C2=A0=C2=A0ps@pks.im
>=20
> On Sat, 30 Jul 2022 11:54:32 +0200 (CEST)
> brutser--- via Grub-devel <grub-devel@gnu.org> wrote:
>=20
> > Glenn,
> >=20
> >=20
> >=20
> > As I had no idea how to get the debug logs from qemu, I made screenshot=
s, find them attached. As this is probably something I am doing wrong, I ho=
pe it shows from the logs.
> >=20
> > https://imgur.com/a/rAlfZ77
>=20
> Getting the output to go to serial depends on the target. For i386
> using seabios, use "-fw_cfg name=3Detc/sercon-port,string=3D0 -serial
> stdio".
>=20
> Unfortunately, I'm now seeing that there are no debug log messages
> in the luks2 module that would be shown in this case. How about putting
> the line 'grub_dprintf("entering luks_scan");' at the start of the
> function luks2_scan in grub-core/disk/luks2.c and then recompiling and
> getting the output?
>=20
> Glenn
>=20
>=20
> >=20
> > Van: Glenn Washburn <development@efficientek.com>
> > Aan: brutser@perso.be
> > Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
> > Datum: 29/07/2022 21:27:48 Europe/Paris
> > Cc: grub-devel@gnu.org;
> > =C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
> > =C2=A0=C2=A0=C2=A0ps@pks.im
> >=20
> > On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)
> > brutser@perso.be wrote:
> >=20
> > >=20
> > > testing detached header failed:
> > >=20
> > >=20
> > >=20
> > > 1. built grub payload with following modules: ahci usb_keyboard part_=
msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndael gcry_sha=
1 gcry_sha256 gcry_sha512
> > >=20
> > > 2. encrypt a partition: cryptsetup luksFormat --type luks2 -q -h sha5=
12 -s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadata-size=3D1=
6k --luks2-keyslots-size=3D512k /dev/sda1
> > >=20
> > > (where --luks2-metadata-size=3D16k --luks2-keyslots-size=3D512k is op=
tional, this is just to minimize header size, but I also tested without).
> > >=20
> > > 3. from the grub cmd, i try to decrypt this partition using: cryptomo=
unt -H /path/to/header (ahci0,msdos1)
> > >=20
> > >=20
> > >=20
> > > 4. I also tried luks1 encryption with detached header.
> > >=20
> > >=20
> > >=20
> > > whatever I try, I always get the same error:
> > >=20
> > > "no cryptodisk module can handle this device"
> > >=20
> > >=20
> > >=20
> > > Is this feature not 100% implemented yet, I saw people already verify=
ing the patches and would expect this to be working, so if yes, this seems =
like a bug.
> >=20
> > This feature should be working in all cases, and if not there may be a
> > bug. I responded to your off-list email before seeing this one. I'll
> > repeat what I said there and let's continue this discussion on the list.
> >=20
> > I see nothing obviously wrong with what you're doing, given the
> > information above. To further debug this, would you be able to send a
> > log of the serial output when the GRUB envvar debug is set to "all"
> > while running the cryptomount command? If so, please send compressed in
> > a reply to this email on the list.
> >=20
> > If you can't because of hardware issues, would you be able to replicate
> > this in QEMU and grab the serial output from there? If you can boot the
> > system via other means, you should be able to use the raw disks (the
> > one with the LUKS volume and the other with the filesystem containing
> > the header file).
> >=20
> > Glenn
> >=20
> >=20
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20

