Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kd39e-0002cs-Ml
	for mharc-grub-devel@gnu.org; Tue, 09 Sep 2008 09:21:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kd39d-0002cg-82
	for grub-devel@gnu.org; Tue, 09 Sep 2008 09:21:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kd39b-0002b2-Am
	for grub-devel@gnu.org; Tue, 09 Sep 2008 09:21:12 -0400
Received: from [199.232.76.173] (port=38629 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kd39a-0002ao-Te
	for grub-devel@gnu.org; Tue, 09 Sep 2008 09:21:11 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:63550)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Kd39a-0002nJ-BZ
	for grub-devel@gnu.org; Tue, 09 Sep 2008 09:21:10 -0400
Received: from [85.180.49.137] (e180049137.adsl.alicedsl.de [85.180.49.137])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1Kd39Z0o2L-0005Bm; Tue, 09 Sep 2008 15:21:09 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <48C674E0.9000302@gmail.com>
References: <48C5C870.5050709@gmail.com> <20080909123900.GB3079@thorin>
	<48C674E0.9000302@gmail.com>
Content-Type: text/plain
Date: Tue, 09 Sep 2008 15:21:07 +0200
Message-Id: <1220966467.4222.7.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19GLherLRrbPkzER4Q55jk2mPyGeMfISptyud0
	gLo2Vx/nt5ya3X8B+DyclB7QUffss2sh6ZXg9y23w8ujwkmocV
	KUFNley84o5z3Sv1A3TgIX3evcQRG8/
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [BUG] Build system broken with i386.rmk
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
X-List-Received-Date: Tue, 09 Sep 2008 13:21:13 -0000

Am Dienstag, den 09.09.2008, 15:06 +0200 schrieb phcoder:
> Robert Millan wrote:
> > Can you be more specific about what's wrong in svn?  I believe ./autogen.sh
> > should fix your local tree.
> > 
> i386-pc.mk and common.mk are regenerated if necessary by make command
> but i386.mk isn't.
> Vladimir 'phcoder' Serbinenko

Actually they are generated in autogen.sh with

for rmk in conf/*.rmk; do
  ruby genmk.rb < $rmk > `echo $rmk | sed 's/\.rmk$/.mk/'`
done

The problem is that we don't use automake stuff like this maintainer
mode
Then you would need to ./configure --enable-maintainer-mode or something
like that to enable these automatic regenerate rules in the Makefiles
Currently they're always enabled.
The problem can be some different autoconf version or something like
that or wrong timestamps.



