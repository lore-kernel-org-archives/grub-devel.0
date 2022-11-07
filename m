Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ort1L-0003t6-CR
	for mharc-grub-devel@gnu.org; Sun, 06 Nov 2022 22:41:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ort1K-0003st-DB
 for grub-devel@gnu.org; Sun, 06 Nov 2022 22:41:58 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ort1I-0007th-3n
 for grub-devel@gnu.org; Sun, 06 Nov 2022 22:41:57 -0500
Received: by mail-ej1-x629.google.com with SMTP id 13so26879962ejn.3
 for <grub-devel@gnu.org>; Sun, 06 Nov 2022 19:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=3Xh+KoAplhs/jINTKep5JQqoAkFn2KUFWkOyAUYMQog=;
 b=kc0TjwnE6fPj7EUtKEDShSl6qeJXbRgZWKQGrGWaZ/iJAlJ5ZV9hzTWSQ9HEH9I3ef
 JnVUhKUUQEW9W7icLeUTJl3ZvRuh+dGOdVAFi3oWOJXfs5Ei+Yya9NvgLv7/GW1Z1MzO
 u6M1OGbJXZzUFYDrB+ZTETvs1LhHGb+f300W0RF0OfYLlbVoixX1zxX+gXke2llls4Q7
 pWEKUXklr27VoRKyMwrfLNvYw28VXsYARAgdys2pksm3EsNhHLnBf+mfaFeoTZMNyw3m
 Y/oPytyjdPiNJfLtGFo55ldEdWvMUbvl3m6jl2lz8hrgf4KnQvlokQOODo4YSSwRC7K5
 p6cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=3Xh+KoAplhs/jINTKep5JQqoAkFn2KUFWkOyAUYMQog=;
 b=3yufMM3JrQhX2D4WSq5ZoJuNRvd5yO/C00uu/xOh4WK/5j/I2OUHMe27xVKf9oJESf
 hyzF3JMDi9/AIl27gswxGdxWraROD9m41x7t8FbbdNy6E+0ehl0esZqnlc+PEOTWa1/T
 QO9OnDpZNTyosDjxBjYeHe0dUzUhU0hpkOEnbdmnzM+Qu7GZgc+xf0WgoZlGF9wFAyP0
 VJRvFzxNGbyDewpEPcjSI2XyU/4dCohy2Mbgcvq7SyVmysMmSfplkj8jw2OyG3GTiAvu
 lWvEazIXoBQ+OcLrFuTGKvCmMkYfw0SK1iqB3f4wXtDZiQRjMuHRKv+JcigUrc8bdtaT
 WAuQ==
X-Gm-Message-State: ACrzQf1cv1EmEdWH1Fqwr3lTca+HrUTbCyT1R8qkQe2g3JcDmnHZW/MI
 v3vYwcETQzI1sByp9ZD6nsx1AUXMmK3A7myPESPkwJbR
X-Google-Smtp-Source: AMsMyM702YWGR2ajDHHodBN/wLLFje/soH8aljPHkNZj31E+Mp20vcHHH+13nZzHmVe7XURm8VEkJrkysQCLo2cY0iM=
X-Received: by 2002:a17:906:4fc3:b0:72e:eab4:d9d7 with SMTP id
 i3-20020a1709064fc300b0072eeab4d9d7mr44778069ejw.599.1667792513312; Sun, 06
 Nov 2022 19:41:53 -0800 (PST)
MIME-Version: 1.0
References: <CA+NG-u489OmWGOfjt8gJs+v4KnV2-8i7JPfAK_ZfPjoesj_vrQ@mail.gmail.com>
 <CAEaD8JM+F4BivGOShb-ujCv0W2ZvLo-hN_HOsWnoKcxoFA6U_Q@mail.gmail.com>
 <CA+NG-u64wQY4c97NKgpS+sXGcs8Gv1uOeF9V4C5iyoASt5k=Gg@mail.gmail.com>
In-Reply-To: <CA+NG-u64wQY4c97NKgpS+sXGcs8Gv1uOeF9V4C5iyoASt5k=Gg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 7 Nov 2022 04:41:40 +0100
Message-ID: <CAEaD8JNpfGTcHFHArjWTWsybpXsXJ7GKcB2R0V+VzQNHTBENaw@mail.gmail.com>
Subject: Re: Grub saved my Laptop, and made it usable. so i wanted to say
 thanks to everybody that worked on it.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 07 Nov 2022 03:41:58 -0000

On Mon, Nov 7, 2022 at 2:54 AM James Wabi <imitomx1978@gmail.com> wrote:
>
> Hi Vladimir
> thank you for your response,
>
> I managed to follow this guide from start to end, and i have a bootable U=
SB flash drive with grub and also with the ubuntu.iso in it, just like you =
explained.
> tutorial:  https://www.pendrivelinux.com/install-grub2-on-usb-from-ubuntu=
-linux/
>
> Inside my usb flash drive, the contents on the boot/grub/grub.cfg are:
> --------------
>
> # This Menu entry brought to you courtesy of https://www.pendrivelinux.co=
m/install-grub2-on-usb-from-ubuntu-linux/
> set timeout=3D10
> set default=3D0
>
> menuentry "Run Ubuntu Live ISO" {
>  loopback loop /ubuntu.iso
>  linux (loop)/casper/vmlinuz boot=3Dcasper iso-scan/filename=3D/ubuntu.is=
o splash --
>  initrd (loop)/casper/initrd
> }
>
> --------------
> Now my quesiton is, where should i add this line?:
> memmap=3D8K\\\$0x00000005A00C000,4K\\\$0x00000005A00E000,8K\\\$0x00000005=
C00C000,4K\\\$0x00000005C00E000
>
>
> That line above is the fix for my memory in grub.cfg but i don=C2=B4t kno=
w where to put it.
>
> On a pc where linux has already been installed into the hard drive, the l=
ine would look something similar to this:
>
> GRUB_CMDLINE_LINUX_DEFAULT=3D"quiet splash memmap=3D8K\\\$0x00000005A00C0=
00,4K\\\$0x00000005A00E000,8K\\\$0x00000005C00C000,4K\\\$0x00000005C00E000"
>

Well this option is not a GRUB command at all and has nothing to do
with similarly named GRUB facility that can be used to achieve the
same result.

This is a linux option that you need to add to the end of linux line
>
> But on bootable live flashdrive in boot/grub/grub.cfg im not sure how i a=
m supposed to add it.
>
> do you know?
> thanks
>
>
> On Sun, Nov 6, 2022 at 6:09 PM Vladimir 'phcoder' Serbinenko <phcoder@gma=
il.com> wrote:
>>
>> Thank you a lot for this feedback. For LiveUSB: put original iso as a
>> file then install GRUB on the USB and put in boot/grub/grub.cfg:
>> memmap ...
>>
>> menuentry "My Live USB" {
>>   iso_path=3D<My ISO>
>>   export iso_path
>>   loopback loop $iso_path
>>   root=3Dloop
>>   configfile /boog/grub/loopback.cfg
>> }
>>
>> The config is of the top of my head, might need some corrections. If
>> so please let me know and post them back for others
>>
>> On Sun, Nov 6, 2022 at 9:58 PM James Wabi <imitomx1978@gmail.com> wrote:
>> >
>> > Hi.
>> >
>> > Thanks you all developers that workd on Grub. With grub and the Badram=
 and Memmap command i was able to fix my Laptop with bad/broken soldered ra=
m memory in the motherboard.
>> > Actually "memmap" was the one that worked, which reserved specific mem=
ory address making the OS bootable and stable.
>> >
>> > The catch was to install linux on a good working PC and edit the cfg /=
etc/default/grub  to include some specific memmap lines for the memory addr=
esses that needed to be blocked, then transfer the hard drive to the broken=
 memory laptop. This fixed everything. and the laptop has been running perf=
ectly.
>> >
>> > I have not found a way, and there is no information online, if this is=
 possible to do with a LIVE linux USB flash drive. As soon as you boot from=
 a live USB flashdrive, the machine starts to use bad broken soldered memor=
y. And i wish there was a way to edit the live usb boot flash drive so it h=
as edited GRUB memmap commands  in order to boot with the USB live linux an=
d blocking that memory address.
>> >
>> > I have read i should prepare the live-usb flashdrive with rufus, but t=
he files are completely different from what you do with a linux that is alr=
eady installed on a hard drive  and changing /etc/default/grub cfg
>> >
>> > If this can be done in the future it would really help, to most of us =
that have bad soldered memory on the motherboard. Would be nice to live boo=
t a linux and block some memory addresses.
>> >
>> > thanks!
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

