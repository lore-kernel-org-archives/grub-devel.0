Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6bE5-0005PR-Cz
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2016 05:44:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37597)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6bE3-0005PG-3n
	for grub-devel@gnu.org; Tue, 15 Nov 2016 05:44:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6bDz-000850-8R
	for grub-devel@gnu.org; Tue, 15 Nov 2016 05:44:27 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:50132)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c6bDy-00081x-TK
	for grub-devel@gnu.org; Tue, 15 Nov 2016 05:44:23 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1666655AbcKOKoQ (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 Nov 2016 11:44:16 +0100
Date: Tue, 15 Nov 2016 11:44:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: arvidjaar@gmail.com, phcoder@gmail.com, grub-devel@gnu.org
Cc: aaro.koskinen@iki.fi
Subject: Re: powerpc-ieee1275 and grub-mkfont dependency
Message-ID: <20161115104416.GA16470@router-fw-old.local.net-space.pl>
References: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
	<20161109184654.GA30214@router-fw-old.local.net-space.pl>
	<20161109215200.mjtlexywyfnctqz4@raspberrypi-2.musicnaut.iki.fi>
	<CAA91j0URv_T8k39D-Z45ZdScvrwBE35_enJvioHU43acqc28uQ@mail.gmail.com>
	<20161114221318.ub2oow2yjkwe3s5e@raspberrypi-2.musicnaut.iki.fi>
	<bdbc20b7-ec98-4c96-ed8f-624d414c6c3b@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bdbc20b7-ec98-4c96-ed8f-624d414c6c3b@gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Tue, 15 Nov 2016 10:44:28 -0000

On Tue, Nov 15, 2016 at 06:45:58AM +0300, Andrei Borzenkov wrote:
> 15.11.2016 01:13, Aaro Koskinen ??????????:
> > Hi,
> >
> > On Thu, Nov 10, 2016 at 04:53:23PM +0300, Andrei Borzenkov wrote:
> >> I do not like it, sorry. If this platform supports framebuffer we
> >> should build grub with framebuffer. If you do not (want to) use it -
> >> fine, nobody forces you to do it. But on this path we get
> >> proliferation of slightly different incompatible binaries in the wild.
> >
> > What's then the point of having --disable-grub-mkfont (or any
> > --disable/enable-* option)?
> >
>
> Non of them change boot time code. They affect only user space tools.
> User space varies greatly, some simply miss support for some features
> (like having device-mapper libraries on native Windows build). But you
> always get identical boot time code.

Why we need identical boot time code?

Daniel

