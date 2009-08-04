Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYQLY-0006Fq-Hk
	for mharc-grub-devel@gnu.org; Tue, 04 Aug 2009 16:10:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYQLW-0006Cm-Oj
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:10:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYQLS-000694-Dg
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:10:54 -0400
Received: from [199.232.76.173] (port=35746 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYQLS-000691-7d
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:10:50 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:57554)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MYQLR-0006Dt-Jy
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:10:50 -0400
Received: from [85.180.44.155] (e180044155.adsl.alicedsl.de [85.180.44.155])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1MYQLQ2ZgC-000p1J; Tue, 04 Aug 2009 22:10:48 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1248815646.3682.1.camel@fz.local>
References: <1248544051.3667.14.camel@fz.local>
	<20090728180004.GG32726@thorin>  <1248815646.3682.1.camel@fz.local>
Content-Type: text/plain
Date: Tue, 04 Aug 2009 22:11:45 +0200
Message-Id: <1249416705.3524.35.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX190jM4JVqFB5RghjxjwyWiZyTk8PvY9QmDmnOA
	qYC5+MZZdFM1+cMBWE3xfhI2pGaFddEk8WiqDEpHbn3NtRIRo2
	MAGHUmLjAPDbwHu31TqAw==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: search --help says --file is default but it fails when not
 specified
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
X-List-Received-Date: Tue, 04 Aug 2009 20:10:55 -0000

Am Dienstag, den 28.07.2009, 23:14 +0200 schrieb Felix Zielcke:
> Am Dienstag, den 28.07.2009, 20:00 +0200 schrieb Robert Millan:
> > On Sat, Jul 25, 2009 at 07:47:31PM +0200, Felix Zielcke wrote:
> > > Currently help output of search says that --file option is the default
> > > but a `search /file' fails with `unspecified search type'.
> > > So which behaviour do we want?
> > 
> > I'd stick with what we used to have, unless it's trouble supporting that
> > from a technical POV.
> > 
> 
> Ah just saw that you changed that behaviour in r2361, but you forgot to
> update the help text.
> 

I just removed now the `(default)' string from the help output.

-- 
Felix Zielcke
Proud Debian Maintainer



