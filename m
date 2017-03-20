Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cpug7-0007VF-DQ
	for mharc-grub-devel@gnu.org; Mon, 20 Mar 2017 06:36:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33967)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cpug5-0007V8-Ao
	for grub-devel@gnu.org; Mon, 20 Mar 2017 06:36:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cpug0-0004jh-Ds
	for grub-devel@gnu.org; Mon, 20 Mar 2017 06:36:41 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:55764)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cpug0-0004iP-1n
	for grub-devel@gnu.org; Mon, 20 Mar 2017 06:36:36 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1773723AbdCTKgb (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 20 Mar 2017 11:36:31 +0100
Date: Mon, 20 Mar 2017 11:36:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: gailu96@gmail.com
Subject: Re: Disable graphics completly
Message-ID: <20170320103631.GA17308@router-fw-old.local.net-space.pl>
References: <CAOifn+3Be1+dvdw5kzoqPKt1dVhEt0XAOiLCGxQXoW_U+O62dg@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOifn+3Be1+dvdw5kzoqPKt1dVhEt0XAOiLCGxQXoW_U+O62dg@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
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
X-List-Received-Date: Mon, 20 Mar 2017 10:36:42 -0000

On Mon, Mar 20, 2017 at 02:58:01PM +0530, Gailu Singh wrote:
> Hi Experts,
>
> We are using coreboot + grub to load Linux. We display splash screen in
> coreboot but this splash screen is wiped out by GRUB. Our requirement is to
> continue same splash screen (loaded by coreboot) on display until Linux
> booting is completed. Grub console/menu is needed on on serial port but not
> on display
>
> Is this possible? If yes how can I achieve it in grub.cfg.

I am not sure but you can try to not load any of video modules
and fiddle with terminal_input and terminal_output commands.

Daniel

