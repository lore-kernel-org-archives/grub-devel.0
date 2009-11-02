Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4xE4-0004EU-CL
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 08:45:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4xE2-0004Dz-Dr
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:45:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4xDx-0004Bd-IW
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:45:37 -0500
Received: from [199.232.76.173] (port=51871 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4xDx-0004BP-CU
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:45:33 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44666 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4xDw-0003PS-Tx
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:45:33 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4xDq-0007hv-D5
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:45:26 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4xDt-00021Q-F7
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:45:29 +0100
Date: Mon, 2 Nov 2009 14:45:29 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091102134529.GA7765@thorin>
References: <1251463992.2547.24.camel@fz.local> <20090828162828.GB14976@thorin>
	<1251482319.2547.48.camel@fz.local> <20090828235514.GA17856@thorin>
	<1251532275.2624.2.camel@fz.local>
	<1257089982.3407.1.camel@fz.local> <20091101220443.GA10713@thorin>
	<1257152083.3220.0.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1257152083.3220.0.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Mon, 02 Nov 2009 13:45:38 -0000

On Mon, Nov 02, 2009 at 09:54:43AM +0100, Felix Zielcke wrote:
> Am Sonntag, den 01.11.2009, 23:04 +0100 schrieb Robert Millan:
> > On Sun, Nov 01, 2009 at 04:39:42PM +0100, Felix Zielcke wrote:
> > > 
> > > I added now a comment that this shouldn't ever happen.
> > > 
> > > New version avaible at
> > > bzr+ssh://bzr.savannah.gnu.org/grub/people/fzielcke/mkrelpath
> > 
> > Vladimir, could you review and consider for inclusion in experimental?  Or
> > if you're busy, let me know and I'll do it.
> > 
> > Btw, with this the "#if 0" in util/grub-probe.c can be removed.  Felix, if
> > you like you can adjust that in the same patchset, or otherwise we can just
> > do it later.
> 
> I wasn't sure if I should do it at the same time or not.
> The just grub-mkrelpath way has the advantage that if something in the
> function is still broken (which I don't think) then just grub-mkrelpath
> is broken not also grub-probe.

Don't worry, if something is broken it's better to know early about it.  We
have experimental branch for safety.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


