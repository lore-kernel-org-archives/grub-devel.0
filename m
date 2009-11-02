Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4sgf-00071l-78
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 03:54:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4sgc-000710-RC
	for grub-devel@gnu.org; Mon, 02 Nov 2009 03:54:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4sgY-00070Y-8d
	for grub-devel@gnu.org; Mon, 02 Nov 2009 03:54:50 -0500
Received: from [199.232.76.173] (port=44731 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4sgY-00070V-3w
	for grub-devel@gnu.org; Mon, 02 Nov 2009 03:54:46 -0500
Received: from moutng.kundenserver.de ([212.227.126.187]:60425)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N4sgX-0008Fu-Hh
	for grub-devel@gnu.org; Mon, 02 Nov 2009 03:54:45 -0500
Received: from [85.180.15.159] (e180015159.adsl.alicedsl.de [85.180.15.159])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MgJKE-1Mq4os0jJ8-00Ntsn; Mon, 02 Nov 2009 09:54:44 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20091101220443.GA10713@thorin>
References: <1251463992.2547.24.camel@fz.local>
	<20090828162828.GB14976@thorin> <1251482319.2547.48.camel@fz.local>
	<20090828235514.GA17856@thorin> <1251532275.2624.2.camel@fz.local>
	<1257089982.3407.1.camel@fz.local>  <20091101220443.GA10713@thorin>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 02 Nov 2009 09:54:43 +0100
Message-ID: <1257152083.3220.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+dl2ronOCkOKVRt5EalmyFqLFsBgK9WtiHP5f
	wjvZDHBcKKQavOjSTbET9HgfC9uPEu7bvffei8nOtfNSDZXMlx
	8qwdjXvbxEWTFaiFhEEKw==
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
X-List-Received-Date: Mon, 02 Nov 2009 08:54:51 -0000

Am Sonntag, den 01.11.2009, 23:04 +0100 schrieb Robert Millan:
> On Sun, Nov 01, 2009 at 04:39:42PM +0100, Felix Zielcke wrote:
> > 
> > I added now a comment that this shouldn't ever happen.
> > 
> > New version avaible at
> > bzr+ssh://bzr.savannah.gnu.org/grub/people/fzielcke/mkrelpath
> 
> Vladimir, could you review and consider for inclusion in experimental?  Or
> if you're busy, let me know and I'll do it.
> 
> Btw, with this the "#if 0" in util/grub-probe.c can be removed.  Felix, if
> you like you can adjust that in the same patchset, or otherwise we can just
> do it later.

I wasn't sure if I should do it at the same time or not.
The just grub-mkrelpath way has the advantage that if something in the
function is still broken (which I don't think) then just grub-mkrelpath
is broken not also grub-probe.


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



