Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6PVO-0007yj-GU
	for mharc-grub-devel@gnu.org; Mon, 14 Nov 2016 17:13:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34129)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1c6PVM-0007yd-71
	for grub-devel@gnu.org; Mon, 14 Nov 2016 17:13:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1c6PVJ-0004bB-05
	for grub-devel@gnu.org; Mon, 14 Nov 2016 17:13:32 -0500
Received: from emh03.mail.saunalahti.fi ([62.142.5.109]:37880)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <aaro.koskinen@iki.fi>)
	id 1c6PVI-0004RK-PY
	for grub-devel@gnu.org; Mon, 14 Nov 2016 17:13:28 -0500
Received: from raspberrypi-2.musicnaut.iki.fi
	(85-76-167-108-nat.elisa-mobile.fi [85.76.167.108])
	by emh03.mail.saunalahti.fi (Postfix) with ESMTP id 17CD218878C;
	Tue, 15 Nov 2016 00:13:18 +0200 (EET)
Date: Tue, 15 Nov 2016 00:13:18 +0200
From: Aaro Koskinen <aaro.koskinen@iki.fi>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: powerpc-ieee1275 and grub-mkfont dependency
Message-ID: <20161114221318.ub2oow2yjkwe3s5e@raspberrypi-2.musicnaut.iki.fi>
References: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
	<20161109184654.GA30214@router-fw-old.local.net-space.pl>
	<20161109215200.mjtlexywyfnctqz4@raspberrypi-2.musicnaut.iki.fi>
	<CAA91j0URv_T8k39D-Z45ZdScvrwBE35_enJvioHU43acqc28uQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA91j0URv_T8k39D-Z45ZdScvrwBE35_enJvioHU43acqc28uQ@mail.gmail.com>
User-Agent: NeoMutt/20161014 (1.7.1)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 62.142.5.109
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
X-List-Received-Date: Mon, 14 Nov 2016 22:13:33 -0000

Hi,

On Thu, Nov 10, 2016 at 04:53:23PM +0300, Andrei Borzenkov wrote:
> I do not like it, sorry. If this platform supports framebuffer we
> should build grub with framebuffer. If you do not (want to) use it -
> fine, nobody forces you to do it. But on this path we get
> proliferation of slightly different incompatible binaries in the wild.

What's then the point of having --disable-grub-mkfont (or any
--disable/enable-* option)?

A.

