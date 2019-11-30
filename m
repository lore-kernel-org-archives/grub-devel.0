Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ib9Ym-0003Z6-KJ
	for mharc-grub-devel@gnu.org; Sat, 30 Nov 2019 15:41:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60848)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <chris@colorremedies.com>) id 1ib9Yk-0003WM-0u
 for grub-devel@gnu.org; Sat, 30 Nov 2019 15:41:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <chris@colorremedies.com>) id 1ib9Yi-00027z-TV
 for grub-devel@gnu.org; Sat, 30 Nov 2019 15:41:41 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430]:44020)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <chris@colorremedies.com>)
 id 1ib9Yi-00024p-FU
 for grub-devel@gnu.org; Sat, 30 Nov 2019 15:41:40 -0500
Received: by mail-wr1-x430.google.com with SMTP id n1so39182069wra.10
 for <grub-devel@gnu.org>; Sat, 30 Nov 2019 12:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=1vZmv0OZyWsHN7J1fmt2CRakKqywkuwAV1sSP+3kPB8=;
 b=uKVXXCCAsZmF5mNU9+9ZHdxpDT3LEapPZkAf6Soi75l8UEyOgMEVTyBVvTGMqOxbvY
 D6pl3jhGQ/fLy0KfXAmhcx6Ejaicbc2pPJ3nD65gsUpuFF0wj6+6jWdChf2d+VAGxikI
 p2VX/u0zRyfDnSDLZIm0ab0kAN14rtZ7Zzb1EkzkETCFEsLEA49Jt2jPiW64Cxo451G0
 tGI5F77PyKzVHVL48W+usae6WkX3VrB+xAWfGS692aSBmYfQv3L2zGsX7+Dylt7Jh3ZH
 LWV3LAqO5/EZssb1fl2SDLOAWFt9mBUdIL7Vq1OQ2ct0N6cQ8AOqYmR4FJvckSiIzG6P
 gSKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=1vZmv0OZyWsHN7J1fmt2CRakKqywkuwAV1sSP+3kPB8=;
 b=o6Scnxx+bSRfReyg6Y9tamX0JDiEPe3PAXI61YCNpmyOq6mtu+GWQ59okXjHDp3hYB
 nltbIkdNRk/qtZL5c9Aod4ygWinOb831coU/11Y9iBy+QtlbjTVyUzvDB99Z5Yic1iXh
 IcgZFddaq7FjwMQo4VrSP5nIcg6Z53qwE8nI1KzEkkm/oe0gtdmqsucJbZdjMg1SslJb
 /d5PoLp9IYHkZru5TJg81Ha7IS3ps2bLHYa31ZuN5VtlMy1VAyTqQAVtJUsQjSb642iX
 KwSr4y878VsN6Dkbl2vuBn4+nSvmdVETuzVZWUC5tRem8AwHuJnGctEgK8OPLl80ZGTZ
 I2mg==
X-Gm-Message-State: APjAAAXKIDfnt1dZ+5H8uMBlvk6r6shg8T24jK0cUfnvwc09S2hgi/1A
 K5t7LO60zu4BTCfg1ekx5Q6pDiSfGsy1ahVrBxmKssRa8jF2Iw==
X-Google-Smtp-Source: APXvYqy3uUNMp2wNRj6vyGSmtk7RfY0S2eskzuO93maXWFyppmMTpX0iMGyJB0h5eAAqi/X9Kh9hOEYzZ0a7Iyiu6+4=
X-Received: by 2002:adf:f108:: with SMTP id r8mr30766508wro.390.1575146498938; 
 Sat, 30 Nov 2019 12:41:38 -0800 (PST)
MIME-Version: 1.0
References: <CAJCQCtQEgmhSmxgfZMjo0DrKVMPbqEyMisxM1gHuNHVPLfSNDA@mail.gmail.com>
 <AA09FA44-2CDB-4B34-A827-4777E3BCA8D0@me.com>
In-Reply-To: <AA09FA44-2CDB-4B34-A827-4777E3BCA8D0@me.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Sat, 30 Nov 2019 13:41:22 -0700
Message-ID: <CAJCQCtR5_M0pHvW6DM1yK6Gq2QS9Jw4JZU3JcgfyzN0sX3N=Rw@mail.gmail.com>
Subject: Re: phantom drives in GRUB on Apple Macbook Pro
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Toomas Soome <tsoome@me.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::430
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
X-List-Received-Date: Sat, 30 Nov 2019 20:41:43 -0000

On Sat, Nov 30, 2019 at 11:47 AM Toomas Soome via Grub-devel
<grub-devel@gnu.org> wrote:

> APFS is not just stand alone partition, APFS is container for subvolumes =
(vendor media paths) - like having partition table inside the partition. It=
 sounds like grub is sorting them out wrong.

Perhaps. But I'd expect the firmware pre-boot environment can become
aware of the container nature of APFS only if an APFS driver is
loaded. Based on the "EFI jumpstart" description in the Apple File
System Reference, I'm not sure if it is:

"A partition formatted using the Apple File System contains an
embedded EFI driver that=CA=BCs used to boot a machine from
that partition."

That section describes the minimal steps needed to locate and load
Apple's APFS EFI driver from within an APFS formatted partition. It's
plausible that this jumpstart is skipped if the first boot entry in
NVRAM is not APFS, and the referenced EFI file is found and loadable -
which is the case in this situation. NVRAM first boot entry points to
grubx64.efi. And even if an APFS EFI driver is loaded, I'm not sure if
GRUB's ls command is expected to be able to read APFS volumes and
subvolumes?

When I do 'ls (hdX)/' I consistently get an error from
efidisk.c:602:failure reading sector 0x80 for each of hd0, hd1, hd2,
hd3. For hd4 I get a different error which is fs.c:120:unknown file
system.



--=20
Chris Murphy

