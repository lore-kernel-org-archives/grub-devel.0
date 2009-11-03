Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N5K53-0004Kj-N2
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2009 09:09:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N5K4w-0004H0-6M
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:09:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5K4o-0004E3-3s
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:09:43 -0500
Received: from [199.232.76.173] (port=32903 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5K4m-0004Db-21
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:09:37 -0500
Received: from moutng.kundenserver.de ([212.227.126.186]:51526)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N5K4l-0005bK-DN
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:09:35 -0500
Received: from [85.180.23.194] (e180023194.adsl.alicedsl.de [85.180.23.194])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0M7Fp4-1MByIK0g90-00xEjs; Tue, 03 Nov 2009 15:09:34 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <9780cc18280c05eadda3ae88117390eb@scarlet.be>
References: <1251463992.2547.24.camel@fz.local>
	<20090828162828.GB14976@thorin> <1251482319.2547.48.camel@fz.local>
	<20090828235514.GA17856@thorin> <1251532275.2624.2.camel@fz.local>
	<1257089982.3407.1.camel@fz.local> <20091101220443.GA10713@thorin>
	<1257152083.3220.0.camel@fz.local>
	<3dcabc6941f94354cfb8f8ba8422a07d@scarlet.be>
	<1257244422.3366.2.camel@fz.local>
	<9780cc18280c05eadda3ae88117390eb@scarlet.be>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 03 Nov 2009 15:09:33 +0100
Message-ID: <1257257373.3366.3.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19C1+MxBoX5RIcYQfMwXm70+4k9vhB4FCm0g+W
	vaGD28UHJwiRgR0T71DqPA1EcGNJ1c9CCNUCy3hFXH3CKhMBKK
	SS6EyeFJh5EMWvdmOn+/g==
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
X-List-Received-Date: Tue, 03 Nov 2009 14:09:50 -0000

Am Dienstag, den 03.11.2009, 14:51 +0100 schrieb rubisher:
> On Tue, 03 Nov 2009 11:33:42 +0100, Felix Zielcke <fzielcke@z-51.de>
> wrote:
> > Am Dienstag, den 03.11.2009, 11:21 +0100 schrieb rubisher:
> >> Hello Felix,
> >> 
> >> On Mon, 02 Nov 2009 09:54:43 +0100, Felix Zielcke <fzielcke@z-51.de>
> >> wrote:
> >> > Am Sonntag, den 01.11.2009, 23:04 +0100 schrieb Robert Millan:
> >> >> On Sun, Nov 01, 2009 at 04:39:42PM +0100, Felix Zielcke wrote:
> >> >> > 
> >> >> > I added now a comment that this shouldn't ever happen.
> >> >> > 
> >> >> > New version avaible at
> >> >> > bzr+ssh://bzr.savannah.gnu.org/grub/people/fzielcke/mkrelpath
> >> >> 
> >> [snip]
> >> 
> >> I am trying to build your mkrelpath branch on my ppc with debian
> gcc-4.4
> >> latest unstable release 4.4.2-1 and failed to build as far as I
> >> understand
> >> because isystem syntax is not correct; following diff help me to
> complete
> >> the build:
> > 
> > Which is the same as in trunk.
> right no issue to compile trunk 2676 but as following way (svn 2676):

Right trunk contains my -I($srcdir)/include fix.
merged now.
But I still have the feeling using -isystem is wrong at all or at least
the =.


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



