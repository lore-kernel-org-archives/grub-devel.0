Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSxAm-00027o-VG
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 13:33:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSxAk-00025O-Na
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:33:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSxAi-00022J-Pw
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:33:26 -0500
Received: from [199.232.76.173] (port=51231 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSxAi-00021y-FS
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:33:24 -0500
Received: from adelie.canonical.com ([91.189.90.139]:54504)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <colin.king@canonical.com>) id 1NSxAi-0006Mf-3F
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:33:24 -0500
Received: from hutte.canonical.com ([91.189.90.181])
	by adelie.canonical.com with esmtp (Exim 4.69 #1 (Debian))
	id 1NSxAg-0003ee-Ji; Thu, 07 Jan 2010 18:33:22 +0000
Received: from cpc2-craw3-0-0-cust718.croy.cable.virginmedia.com
	([82.44.34.207] helo=[192.168.1.21])
	by hutte.canonical.com with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.69)
	(envelope-from <colin.king@canonical.com>)
	id 1NSxAg-0006s1-GJ; Thu, 07 Jan 2010 18:33:22 +0000
From: Colin Ian King <colin.king@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20091224210007.GA12122@thorin>
References: <1257772954.2145.82.camel@lenovo> <4B2E8967.1050405@gmail.com>
	<20091224210007.GA12122@thorin>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 07 Jan 2010 18:33:21 +0000
Message-ID: <1262889201.2391.2.camel@lenovo>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.2 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub EFI ia32 in QEMU using TianoCore EFI BIOS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Jan 2010 18:33:27 -0000

Hi,

I couldn't boot the EFI BIOS image from the qemu-tianocore-x64.tar.lzma
tarball. I used version 0.11.0 of QEMU. Any ideas?

Colin

On Thu, 2009-12-24 at 22:00 +0100, Robert Millan wrote:
> On Sun, Dec 20, 2009 at 09:30:31PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> > Colin Ian King wrote:
> > > Hi,
> > >        =20
> > > I've noticed only just recently that an EFI BIOS has been ported to
> > > QEMU http://www.qemu.org/efi-bios.tar.bz2 from the TianoCore EFI
> > > sources.
> > >  =20
> > This file is quite old. Try this
> > http://download.savannah.gnu.org/releases-noredirect/grub/phcoder/qemu-=
tianocore-x64.tar.lzma
> > (note: it's 64-bit so you need qemu-system-x86_64)
>=20
> If someone needs to link to this, please use the mirrored URL:
>=20
>   http://download.savannah.gnu.org/releases/grub/phcoder/qemu-tianocore-x=
64.tar.lzma
>=20
> -noredirect is mostly for mirrors to pull from.
>=20




