Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p6VuT-00058A-RB
	for mharc-grub-devel@gnu.org; Sat, 17 Dec 2022 07:03:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p6VuO-0004zn-Am
 for grub-devel@gnu.org; Sat, 17 Dec 2022 07:03:16 -0500
Received: from mail-0201.mail-europe.com ([51.77.79.158])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p6VuI-00034R-NG
 for grub-devel@gnu.org; Sat, 17 Dec 2022 07:03:14 -0500
Date: Sat, 17 Dec 2022 12:02:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1671278575; x=1671537775;
 bh=TeewPcaQMwM4OJ8GyegyiltCfrWh3azryGHaQxD8Oow=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=I0PuZ+FoN4JDj/KBlmwXWicncuHzdpYBVK1vurJVFXPO/Y/zwEljEx47YKwiJ7Xmo
 x3kJSUUANnZID9/uuHI84vpT3JsjswkiF64CHK5iSrd+a+ghagWB34ehC9EbV6Hm1o
 BP+bMkU98wXkMDpBmKMBUtUNXHiouh1LYzsmIakkGn89bdM3WADHmgsBeWob+XLusg
 D9aWE1H2Y/bHhw7cEjjaPvpmx+Ocm+1yie9V3p4Y0KD2twTfJPzI9jdMOwiD4Hbp4Z
 6D05JrDaNXgnzw105Pr998qOltt1C/u2gEBXQtSPDPRRIFRCGK4PNXvtwHIz1hQyWI
 T06MmFYvwS68g==
To: development@efficientek.com
From: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "dkiper@net-space.pl" <dkiper@net-space.pl>
Subject: Re: [PATCH] Fix integer overflow at left shift expression
Message-ID: <9iaYmpkfqDzBfIq-v7o6ZzakKEyCtOYPbSsgwZH-i2gdpe_IQCaIp_zJHFQZZ0crc7va9l_fT7i6O4rqImiImwc4otsxZhpfYoKH542p_s4=@fomin.one>
In-Reply-To: <20221216114523.15e98a23@crass-HP-ZBook-15-G2>
References: <OZwDXq_di-WnejPzEu4N0fr216ZgKRGLAJo53Gwa3EXydgHptvSvTrAVQPYD1aysS4G1L8xrOVmTw-eX9UduMKTDFAeIR0Fhz0lbEnKyAJs=@fomin.one>
 <20221216114523.15e98a23@crass-HP-ZBook-15-G2>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=51.77.79.158; envelope-from=maxim@fomin.one;
 helo=mail-0201.mail-europe.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 17 Dec 2022 12:03:16 -0000

------- Original Message -------
On Friday, December 16th, 2022 at 5:45 PM, Glenn Washburn <development@effi=
cientek.com> wrote:
>=20
> On Sun, 04 Dec 2022 13:06:37 +0000
> Maxim Fomin maxim@fomin.one wrote:
>=20
> > From db82faafba5e7eccd9fd6c0b7314f7322c1aecbd Mon Sep 17 00:00:00 2001
> > From: Maxim Fomin maxim@fomin.one
> > Date: Sun, 4 Dec 2022 12:05:34 +0000
> > Subject: [PATCH] Fix integer overflow at left shift expression.
> >=20
> > In case of large partitions (>1TiB) left shift
> > with signed int GRUB_DISK_SECTOR_BITS macro may
> > cause integer overflow which results in wrong
> > partition size.
> > ---
> > grub-core/kern/fs.c | 4 ++--
> > 1 file changed, 2 insertions(+), 2 deletions(-)
> >=20
> > diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
> > index b9508296d..c196f2bf1 100644
> > --- a/grub-core/kern/fs.c
> > +++ b/grub-core/kern/fs.c
> > @@ -130,7 +130,7 @@ grub_fs_probe (grub_device_t device)
> > struct grub_fs_block
> > {
> > grub_disk_addr_t offset;
> > - unsigned long length;
> > + grub_disk_addr_t length;
> > };
> >=20
> > static grub_err_t
> > @@ -195,7 +195,7 @@ grub_fs_blocklist_open (grub_file_t file, const
> > char *name) goto fail;
> > }
> >=20
> > - file->size +=3D (blocks[i].length << GRUB_DISK_SECTOR_BITS);
> > + file->size +=3D (blocks[i].length << (grub_disk_addr_t)
> > GRUB_DISK_SECTOR_BITS);
> > p++;
>=20
>=20
> Is this change actually necessary? You're making sure that
> GRUB_DISK_SECTOR_BITS is treated as a 64-bit integer, but it would be
> crazy for it to even be more than an 8 bit integer. Is there some other
> desirable effect of this?
>=20
> > }
>=20
>=20
> Glenn

Yes, casting GRUB_DISK_SECTOR_BITS is necessary according to my debug
work on this issue. Initially I changed only the type of 'length' struct
member, but it was not enough to fix this bug. Casting is necessary not
only to fit GRUB_DISK_SECTOR_BITS to bigger size integer, but to change
its type from signed to unsigned type. It seems it is necessary because
of integer promotion rules of C.

Best regards,
Maxim Fomin

