Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WtAzh-0004of-JF
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2014 03:24:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52880)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WtAza-0004nv-E0
	for grub-devel@gnu.org; Sat, 07 Jun 2014 03:24:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WtAzU-0003JR-Fd
	for grub-devel@gnu.org; Sat, 07 Jun 2014 03:24:42 -0400
Received: from mail-la0-x22a.google.com ([2a00:1450:4010:c03::22a]:40552)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WtAzU-0003Io-7L
	for grub-devel@gnu.org; Sat, 07 Jun 2014 03:24:36 -0400
Received: by mail-la0-f42.google.com with SMTP id el20so2072203lab.29
	for <grub-devel@gnu.org>; Sat, 07 Jun 2014 00:24:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=vYZH3WRaulW+jot1/7r8z7I+/OfCwLNZF5NLkfYaGe4=;
	b=v6/v3DyOaxOnZSjCIeoE8FrXX5tHPuOBpE8oglws9ZkKDgY3mm80t+uyDkFGyDHZXs
	XeuWH8hwCbMAXki41NsClu031dvLzj/bsXTIKHP91GWKnhyDWk5h8CVeNjjAUxsOwZhp
	wc4vb3DjIZ3Rt/vVWrsxo8+7OnkmR1jkEqcHQ2k7xS76b5t3C9te19mRoamMU5SE7RdC
	ZiLny522MCM7X+4O0czC4xIg0KQ3NXoJdQcWnNHQZFaQmRDynajXvsf9aFtk5VF+bGPi
	Wtcuq5punBzyXNWIojJ+QRiqn8HUxKeSnAkMfelLojp529iCkRah9hD64b8GNo7SELNm
	ZyjA==
X-Received: by 10.152.28.99 with SMTP id a3mr7648586lah.22.1402125875182;
	Sat, 07 Jun 2014 00:24:35 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id
	vq4sm11215936lbb.14.2014.06.07.00.24.34 for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 07 Jun 2014 00:24:34 -0700 (PDT)
Date: Sat, 7 Jun 2014 11:24:32 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: zaphod@berentweb.com
Subject: Re: PXE boot over NFS please
Message-ID: <20140607112432.4b230759@opensuse.site>
In-Reply-To: <CAPSTsktxqXEOmH_BB1gfX7gsZ4cqg6dP+7C66567X1U--NCkLQ@mail.gmail.com>
References: <CAPSTsks1k2vCP5Nq6doz5_cRV4H2_MRXi30PDNiOHDrQLDiHJg@mail.gmail.com>
	<20140602091519.11933ca5@opensuse.site>
	<CAPSTsks08ZpatiVm9Xvf67CdrV=MekR-pwC2K0e9p-rxPKfm7g@mail.gmail.com>
	<C84542C2-3C58-4D75-8B8F-C9AF895FB394@gmail.com>
	<CAPSTskukWX7kYMMXj+fdb5xKHbN3ZC+jXvJE4QqHNF==HjU6ug@mail.gmail.com>
	<20140602195031.5cdd6497@opensuse.site>
	<CAPSTskvHJx-ArBDuiSMit3WYmMB1hgN8uQwpYetaxP16jzC4Yg@mail.gmail.com>
	<CAPSTsksFBbKSKn4a+akDzmMTvpyLt_pBXop4YsvTyQGGrbhNpw@mail.gmail.com>
	<20140607085931.6e540749@opensuse.site>
	<CAPSTsktxqXEOmH_BB1gfX7gsZ4cqg6dP+7C66567X1U--NCkLQ@mail.gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22a
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 07 Jun 2014 07:24:48 -0000

В Sat, 7 Jun 2014 09:15:51 +0300
Beeblebrox <zaphod@berentweb.com> пишет:

> >
> > Did you try pxechainloader instead? It should leave working PXE
> > environment.
> >
> 
> Ah, very interesting. I have that file in the grub folder, but how / where
> is it invoked from? dhcp.conf has:
> {next-server 192.168.2.1;
> filename "grub/i386-pc/core.0";}
> You are NOT suggesting modification to this I presume?
> 
> Therefore I should place it in grub.cfg? The below example did not work
> either unfortunately. It gets to the BTX loader but no PXE devices are
> available (same as before)
> menuentry 'FreeBSD amd64' --class freebsd --class bsd --class os {
> insmod pxe

It should already be present in a grub core image built for PXE.

> insmod pxechainloader

This by itself does nothing; pxechainloader is a command. This is
mostly the same as using chainloader but keeping PXE stack alive.

> kfreebsd loader
> kfreebsd_loadenv device.hints    }
> 

What I mean, use "pxechainloader /your/freebsd/PXE-aware/bootloader".
Probably "pxechainloader ${path_to}/boot/pxeboot". I do not know how
*BSD bootloaders work, sorry.

