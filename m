Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6mFw-0003wo-PV
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2016 17:31:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46625)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1c6mFu-0003ue-8l
	for grub-devel@gnu.org; Tue, 15 Nov 2016 17:31:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1c6mFr-00007g-4d
	for grub-devel@gnu.org; Tue, 15 Nov 2016 17:31:06 -0500
Received: from emh02.mail.saunalahti.fi ([62.142.5.108]:54827)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <aaro.koskinen@iki.fi>)
	id 1c6mFq-0008RL-Ui
	for grub-devel@gnu.org; Tue, 15 Nov 2016 17:31:03 -0500
Received: from raspberrypi-2.musicnaut.iki.fi
	(85-76-167-108-nat.elisa-mobile.fi [85.76.167.108])
	by emh02.mail.saunalahti.fi (Postfix) with ESMTP id A523123400C;
	Wed, 16 Nov 2016 00:30:53 +0200 (EET)
Date: Wed, 16 Nov 2016 00:30:53 +0200
From: Aaro Koskinen <aaro.koskinen@iki.fi>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: powerpc-ieee1275 and grub-mkfont dependency
Message-ID: <20161115223052.3env5jirpyjopd3s@raspberrypi-2.musicnaut.iki.fi>
References: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
	<20161109184654.GA30214@router-fw-old.local.net-space.pl>
	<20161109215200.mjtlexywyfnctqz4@raspberrypi-2.musicnaut.iki.fi>
	<CAA91j0URv_T8k39D-Z45ZdScvrwBE35_enJvioHU43acqc28uQ@mail.gmail.com>
	<20161114221318.ub2oow2yjkwe3s5e@raspberrypi-2.musicnaut.iki.fi>
	<bdbc20b7-ec98-4c96-ed8f-624d414c6c3b@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <bdbc20b7-ec98-4c96-ed8f-624d414c6c3b@gmail.com>
User-Agent: NeoMutt/20161014 (1.7.1)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 62.142.5.108
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Nov 2016 22:31:07 -0000

Hi,

On Tue, Nov 15, 2016 at 06:45:58AM +0300, Andrei Borzenkov wrote:
> 15.11.2016 01:13, Aaro Koskinen =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > On Thu, Nov 10, 2016 at 04:53:23PM +0300, Andrei Borzenkov wrote:
> >> I do not like it, sorry. If this platform supports framebuffer we
> >> should build grub with framebuffer. If you do not (want to) use it -
> >> fine, nobody forces you to do it. But on this path we get
> >> proliferation of slightly different incompatible binaries in the wil=
d.
> >=20
> > What's then the point of having --disable-grub-mkfont (or any
> > --disable/enable-* option)?
>=20
> Non of them change boot time code. They affect only user space tools.
> User space varies greatly, some simply miss support for some features
> (like having device-mapper libraries on native Windows build). But you
> always get identical boot time code.

OK, I think I understand. And that makes sense from maintainer point
of view. But as an user I don't want to build stuff I will never
need. Especially when it forces me to build/install/maintain 5-10
additional packages thanks to dependencies.

And you're right, nobody forces me to use grub - I just realized that
openfirmware can boot Linux directly. On an old G4 Mac there are size
limitations but I can probably craft a minimal kernel and chain load
with kexec... This way I wouldn't need to worry about how to build grub
in the future.

Thanks,

A.

