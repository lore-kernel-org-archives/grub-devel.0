Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N5Ghz-0007eB-6r
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2009 05:33:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N5Ghx-0007di-Qe
	for grub-devel@gnu.org; Tue, 03 Nov 2009 05:33:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5Ght-0007c1-Qs
	for grub-devel@gnu.org; Tue, 03 Nov 2009 05:33:49 -0500
Received: from [199.232.76.173] (port=56163 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5Ght-0007bu-I7
	for grub-devel@gnu.org; Tue, 03 Nov 2009 05:33:45 -0500
Received: from moutng.kundenserver.de ([212.227.126.171]:64241)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N5Ghs-0004PH-WA
	for grub-devel@gnu.org; Tue, 03 Nov 2009 05:33:45 -0500
Received: from [85.180.23.194] (e180023194.adsl.alicedsl.de [85.180.23.194])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0M371n-1MGb1k3Y1P-00seFm; Tue, 03 Nov 2009 11:33:44 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <3dcabc6941f94354cfb8f8ba8422a07d@scarlet.be>
References: <1251463992.2547.24.camel@fz.local>
	<20090828162828.GB14976@thorin> <1251482319.2547.48.camel@fz.local>
	<20090828235514.GA17856@thorin> <1251532275.2624.2.camel@fz.local>
	<1257089982.3407.1.camel@fz.local> <20091101220443.GA10713@thorin>
	<1257152083.3220.0.camel@fz.local>
	<3dcabc6941f94354cfb8f8ba8422a07d@scarlet.be>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 03 Nov 2009 11:33:42 +0100
Message-ID: <1257244422.3366.2.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/X7eAQNwR7EX3H44XSQ4GOiAJqGmmHigfSnaj
	C77yQwG9mgJzWAVVPE99338nhIznY/roGA6kCSaYu/a7RVvpZ5
	2nOco1KyfMEX4RKCp7F7Q==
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
X-List-Received-Date: Tue, 03 Nov 2009 10:33:50 -0000

Am Dienstag, den 03.11.2009, 11:21 +0100 schrieb rubisher:
> Hello Felix,
> 
> On Mon, 02 Nov 2009 09:54:43 +0100, Felix Zielcke <fzielcke@z-51.de>
> wrote:
> > Am Sonntag, den 01.11.2009, 23:04 +0100 schrieb Robert Millan:
> >> On Sun, Nov 01, 2009 at 04:39:42PM +0100, Felix Zielcke wrote:
> >> > 
> >> > I added now a comment that this shouldn't ever happen.
> >> > 
> >> > New version avaible at
> >> > bzr+ssh://bzr.savannah.gnu.org/grub/people/fzielcke/mkrelpath
> >> 
> [snip]
> 
> I am trying to build your mkrelpath branch on my ppc with debian gcc-4.4
> latest unstable release 4.4.2-1 and failed to build as far as I understand
> because isystem syntax is not correct; following diff help me to complete
> the build:

Which is the same as in trunk.

> === <> ===
> (i.e. I have to rm '=' between isystem and its arg)
> 
> I don't know if it's specific to ppc arch, sorry.
> 

Seems so, because on amd64 it works fine.
The docs say:

-isystem dir
        Search dir for header files, after all directories specified by
        -I but before the standard system directories. Mark it as a
        system directory, so that it gets the same special treatment as
        is applied to the standard system directories. If dir begins
        with =, then the = will be replaced by the sysroot prefix; see
        --sysroot and -isysroot. 

So it should be valid.
Maybe with a space between -isystem and = it works for you too.
But now that I read that I'm not so sure we actually should use =

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



