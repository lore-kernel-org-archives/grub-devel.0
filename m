Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MnLul-0007eH-3b
	for mharc-grub-devel@gnu.org; Mon, 14 Sep 2009 20:28:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MnLuj-0007dn-KT
	for grub-devel@gnu.org; Mon, 14 Sep 2009 20:28:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MnLue-0007cB-8W
	for grub-devel@gnu.org; Mon, 14 Sep 2009 20:28:56 -0400
Received: from [199.232.76.173] (port=41271 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MnLue-0007c8-29
	for grub-devel@gnu.org; Mon, 14 Sep 2009 20:28:52 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:37630)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MnLud-0008NB-Ce
	for grub-devel@gnu.org; Mon, 14 Sep 2009 20:28:51 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MnLua-0004Gk-Ps
	for grub-devel@gnu.org; Tue, 15 Sep 2009 00:28:50 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MnLuR-0007lW-00; Tue, 15 Sep 2009 01:28:39 +0100
Date: Tue, 15 Sep 2009 01:28:38 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090915002838.GT13423@riva.ucam.org>
References: <20090912125452.GB11249@thorin>
	<alpine.GSO.2.00.0909131353150.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090914153226.GA25403@thorin>
	<b1ebdcad0909141157p5d4fb743o14b807f56b35b3d8@mail.gmail.com>
	<1252955497.4336.5.camel@mj>
	<b1ebdcad0909141312m1ed21f9agabf982660c6ede66@mail.gmail.com>
	<d7ead6de0909141349n68801d92v4c2bd319b0cde7ba@mail.gmail.com>
	<b1ebdcad0909141623n5a41d770t84b6b550b37b4bb9@mail.gmail.com>
	<20090914234355.GS13423@riva.ucam.org>
	<b1ebdcad0909141656n644355desb08991ebb117d6db@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b1ebdcad0909141656n644355desb08991ebb117d6db@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: About firmware facilities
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
X-List-Received-Date: Tue, 15 Sep 2009 00:28:57 -0000

On Tue, Sep 15, 2009 at 09:26:55AM +0930, Brendan Trotter wrote:
> An OS could choose to use the information provided by GRUB, or choose
> to ignore the information provided by GRUB.

Sure, but the less code that needs to go in the boot loader the better.

> Assuming GRUB implements something that isn't hopelessly inadequate,
> I'd prefer to attempt to use the information provided by GRUB (and
> then have a fall-back). However, I may be a little unusual, in that
> I'm willing to do a lot of extra work to avoid a little unnecessary
> end-user configuration.

Don't get me wrong, I wasn't suggesting end-user configuration - I'd
rather have it in grub-mkconfig than in the core, that's all.

> With this in mind, as an OS installer developer, what form of language
> identifier would you consider the 'least hopelessly inadequate"? What
> if GRUB used the exact same language identifiers that (for e.g.)
> Ubuntu already uses?

You mean glibc locale identifiers with any territory and character set
information stripped off, and the variant stripped off unless it's
Portuguese or Chinese since those are the only currently significant
cases where language variants have significant enough differences to be
worth considering as essentially separate languages?

Oh, and locale configuration tends to go together with keyboard
configuration to some extent (at least for the purpose of setting
defaults); since text entry is possible in GRUB it makes some sense to
be able to configure the keymap, and you want to be able to pass that on
to the operating system as well. Language-to-keymap mapping is a
non-trivial problem often involving dispute resolution among local users
to figure out the most appropriate default, and, for us, the keymaps
themselves are maintained as part of the xkeyboard-config project and
change quite frequently.

Beyond the provision of some generic core facilities such as setting a
keymap, this honestly doesn't seem suitable for the boot loader core,
and nor does it seem likely to be particularly portable among anything
other than quite closely related operating systems. Of course it does
pretty much exactly what we need, but it's far too ad-hoc to live
outside a scripting language, IMO.

If GRUB made up its own set of identifiers, then somebody would have to
maintain the list, and my expectation would be that churn would be
substantial and frequent. If it used some kind of generic superset, I'd
expect that we'd end up ignoring it and doing our own thing anyway.

I've just seen this done wrongly far too many times.

Cheers,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


