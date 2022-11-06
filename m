Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ormsu-000282-5X
	for mharc-grub-devel@gnu.org; Sun, 06 Nov 2022 16:08:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ormss-00027s-68
 for grub-devel@gnu.org; Sun, 06 Nov 2022 16:08:50 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ormsq-0001RZ-7c
 for grub-devel@gnu.org; Sun, 06 Nov 2022 16:08:49 -0500
Received: by mail-ej1-x631.google.com with SMTP id n12so25441546eja.11
 for <grub-devel@gnu.org>; Sun, 06 Nov 2022 13:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7YUHQfIbzwjgK1j9FsFVFTF8tldf4fP2NfXJJPOI1sA=;
 b=Io9y+GUgqQ+0nqOUHoabVB4xySbfUQXsEPSUrXcnc/ksYBzy/6K5pmBdvz/9J+X3mR
 adZbnodUjGubCwABTeYf0jPJLF7LfMs6uQSXO4KHFKWFNQqQA1MM07ksUtACAx473pV/
 /WQpdXmMfqmdfzYAhuzAmtToWRe2g6vCPPUTOI+iOwe6AGyga3kYQAnIgJ58prmcUaCa
 Is7QE2WWJtgAF3VoYizAPNSnqF7ELxNL3k2ONRCfCvYbH+zN6WWqHq9PWB7NurMXF0Ij
 1d5CqQdAGUPEDqL968Sxs6Rm8MPuEt9FnsRUynvgOupOp3IMouE+23R8mVjzvrSM68tl
 zgqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7YUHQfIbzwjgK1j9FsFVFTF8tldf4fP2NfXJJPOI1sA=;
 b=AF+9SbPRs7frQ9ac0Bfmj7rKuF082n61R884k4avpYQxgmth23iSoHNcHoZEY3vDvi
 UzNUeBGTsn87PUPxqM/gdRlJtCTmaBy0/09bpKtwsv7gQRg1LAde4GHrcLKKv4ZXVpW4
 QnXmmW8dL2OqnEhKsu5dxW4Z4vybPuN4Iw5gps9T9SIK6yVucYkc5Grhci30crOSTi6M
 vSv2GWe6N+BZcw7XnJaSUQgw2ZPUaNhoRdlxD030dMqolJyAcZ2dAJJ2QQKtiAkiU/KG
 YszRASTTJK8dmaPjbE5JYTLjO73odIrnk+YkbyMoXZU48tHnOqI8dZljLBQAr8QiSVNk
 UycA==
X-Gm-Message-State: ANoB5pmwDUWLO5m90zHtdBdVvg7Rvzgx6pCDxattBmfyQBxKRH04QouP
 acfoUlHqy3GixyOaPxXk3mi2ZU3AuswGIMIbpogbRsEd
X-Google-Smtp-Source: AA0mqf7UxQv74AmF8Ci3+B/5SNa2mNJY91JohDDCj9ZeRp25DuR0D2xPPrv7FbkStNdDyB8HBDszwsDgxuN7tMnWqcs=
X-Received: by 2002:a17:906:3c1:b0:7ae:6e4b:6c06 with SMTP id
 c1-20020a17090603c100b007ae6e4b6c06mr74025eja.70.1667768925156; Sun, 06 Nov
 2022 13:08:45 -0800 (PST)
MIME-Version: 1.0
References: <CA+NG-u489OmWGOfjt8gJs+v4KnV2-8i7JPfAK_ZfPjoesj_vrQ@mail.gmail.com>
In-Reply-To: <CA+NG-u489OmWGOfjt8gJs+v4KnV2-8i7JPfAK_ZfPjoesj_vrQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 6 Nov 2022 22:08:34 +0100
Message-ID: <CAEaD8JM+F4BivGOShb-ujCv0W2ZvLo-hN_HOsWnoKcxoFA6U_Q@mail.gmail.com>
Subject: Re: Grub saved my Laptop, and made it usable. so i wanted to say
 thanks to everybody that worked on it.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x631.google.com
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
X-List-Received-Date: Sun, 06 Nov 2022 21:08:50 -0000

Thank you a lot for this feedback. For LiveUSB: put original iso as a
file then install GRUB on the USB and put in boot/grub/grub.cfg:
memmap ...

menuentry "My Live USB" {
  iso_path=3D<My ISO>
  export iso_path
  loopback loop $iso_path
  root=3Dloop
  configfile /boog/grub/loopback.cfg
}

The config is of the top of my head, might need some corrections. If
so please let me know and post them back for others

On Sun, Nov 6, 2022 at 9:58 PM James Wabi <imitomx1978@gmail.com> wrote:
>
> Hi.
>
> Thanks you all developers that workd on Grub. With grub and the Badram an=
d Memmap command i was able to fix my Laptop with bad/broken soldered ram m=
emory in the motherboard.
> Actually "memmap" was the one that worked, which reserved specific memory=
 address making the OS bootable and stable.
>
> The catch was to install linux on a good working PC and edit the cfg /etc=
/default/grub  to include some specific memmap lines for the memory address=
es that needed to be blocked, then transfer the hard drive to the broken me=
mory laptop. This fixed everything. and the laptop has been running perfect=
ly.
>
> I have not found a way, and there is no information online, if this is po=
ssible to do with a LIVE linux USB flash drive. As soon as you boot from a =
live USB flashdrive, the machine starts to use bad broken soldered memory. =
And i wish there was a way to edit the live usb boot flash drive so it has =
edited GRUB memmap commands  in order to boot with the USB live linux and b=
locking that memory address.
>
> I have read i should prepare the live-usb flashdrive with rufus, but the =
files are completely different from what you do with a linux that is alread=
y installed on a hard drive  and changing /etc/default/grub cfg
>
> If this can be done in the future it would really help, to most of us tha=
t have bad soldered memory on the motherboard. Would be nice to live boot a=
 linux and block some memory addresses.
>
> thanks!
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

