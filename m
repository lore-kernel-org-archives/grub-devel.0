Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4z2M-0006zg-4p
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 10:41:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4z2K-0006zF-FR
	for grub-devel@gnu.org; Mon, 02 Nov 2009 10:41:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4z2F-0006xx-Dr
	for grub-devel@gnu.org; Mon, 02 Nov 2009 10:41:39 -0500
Received: from [199.232.76.173] (port=43255 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4z2E-0006xh-Vb
	for grub-devel@gnu.org; Mon, 02 Nov 2009 10:41:35 -0500
Received: from moutng.kundenserver.de ([212.227.126.187]:50487)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N4z2D-0006jY-W9
	for grub-devel@gnu.org; Mon, 02 Nov 2009 10:41:34 -0500
Received: from [85.180.16.139] (e180016139.adsl.alicedsl.de [85.180.16.139])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MEaVh-1Myb6g03Xl-00FwSa; Mon, 02 Nov 2009 16:41:31 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20091102134529.GA7765@thorin>
References: <1251463992.2547.24.camel@fz.local>
	<20090828162828.GB14976@thorin> <1251482319.2547.48.camel@fz.local>
	<20090828235514.GA17856@thorin> <1251532275.2624.2.camel@fz.local>
	<1257089982.3407.1.camel@fz.local> <20091101220443.GA10713@thorin>
	<1257152083.3220.0.camel@fz.local>  <20091102134529.GA7765@thorin>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 02 Nov 2009 16:41:30 +0100
Message-ID: <1257176490.3299.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18Bf6zh5dviGvbJv7r4VeFcx6A8WG3oz7GiwUQ
	vGbe2rwt75nmaeQrnoekQ0wVXxVr0XRHv8QJ9FJZJZ+Cd3orIO
	DgvzcACdPLcSK/mQB0Obg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATH] grub-mkrelpath
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Nov 2009 15:41:40 -0000

Am Montag, den 02.11.2009, 14:45 +0100 schrieb Robert Millan:
> > I wasn't sure if I should do it at the same time or not.
> > The just grub-mkrelpath way has the advantage that if something in
> the
> > function is still broken (which I don't think) then just
> grub-mkrelpath
> > is broken not also grub-probe.
> 
> Don't worry, if something is broken it's better to know early about
> it.  We
> have experimental branch for safety. 

I just pushed the grub-probe change.
Works also for me.
and I also changed the `reading %s via GRUB facilities' info message to
use the grub_path instead of the OS path.
IMO it's more useful then showing twice the same path.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



