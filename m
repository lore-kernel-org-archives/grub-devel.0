Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KbJS7-0005gJ-V2
	for mharc-grub-devel@gnu.org; Thu, 04 Sep 2008 14:21:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KbJS5-0005gA-NV
	for grub-devel@gnu.org; Thu, 04 Sep 2008 14:21:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KbJS3-0005fy-8X
	for grub-devel@gnu.org; Thu, 04 Sep 2008 14:21:04 -0400
Received: from [199.232.76.173] (port=40162 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KbJS3-0005fv-27
	for grub-devel@gnu.org; Thu, 04 Sep 2008 14:21:03 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:61693)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KbJS2-0006l4-K0
	for grub-devel@gnu.org; Thu, 04 Sep 2008 14:21:03 -0400
Received: from [85.180.61.73] (e180061073.adsl.alicedsl.de [85.180.61.73])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1KbJS11dq9-00077W; Thu, 04 Sep 2008 20:21:01 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1220355051.5555.9.camel@dv>
References: <1219403324.4450.37.camel@fz.local>
	<20080822125823.GC20330@thorin>  <1219410801.4450.56.camel@fz.local>
	<1220050444.11557.11.camel@fz.local>  <1220051014.7979.6.camel@dv>
	<1220088538.10913.9.camel@fz.local>  <1220148681.7450.14.camel@dv>
	<1220353928.4101.26.camel@fz.local>  <1220355051.5555.9.camel@dv>
Content-Type: text/plain
Date: Thu, 04 Sep 2008 20:21:00 +0200
Message-Id: <1220552460.18782.43.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19M49ma63lmwkCIi1iHB3baw8NOCPXmtcZYx4g
	TO2L0jyQziKby3U+fhbBYMd8hYlsh1VKA9yrqdyakpKEbfE7F/
	5OarOC2NqcQquiJVd8ocaoCXEpsGkZ+
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [RFC] DISTLIST and gendistlist.sh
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
X-List-Received-Date: Thu, 04 Sep 2008 18:21:06 -0000

Am Dienstag, den 02.09.2008, 07:30 -0400 schrieb Pavel Roskin:

> If I was releasing GRUB, I would avoid using DISTLIST even temporarily.
> I would use a separate script for making releases that would:
> 
> 1) call "svn export" to create a clean tree
> 2) create generated files
> 3) remove non-distributable files (e.g. gendistlist.sh)
> 4) package the tree

If I compile my own Debian package I use `svn export' for upstream SVN
and `svn export' for our debian trunk and then just compile it. (Debian
package calls always ./autogen.sh)

> I think the best approach would be to allow everyone with a svn
> directory create the release tarball.  This way, many people will be
> able to test the release process.  The requirement to having Subversion
> is not really a big deal, and it saves the need to keep DISTLIST in the
> repository.

Now that I read a bit about `automake' in the past, it seems the current
approach is more the GNU way.

I think also that the SVN approach would be the better one.
Shouldn't be too hard to replace that `make
dist'/DISTLIST/gendistlist.sh stuff with a small script which uses SVN
for this.



-- 
Felix Zielcke



