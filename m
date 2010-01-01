Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQgSY-0003Dx-Hw
	for mharc-grub-devel@gnu.org; Fri, 01 Jan 2010 07:18:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQgSW-0003C5-UY
	for grub-devel@gnu.org; Fri, 01 Jan 2010 07:18:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NQgSR-00038B-Mw
	for grub-devel@gnu.org; Fri, 01 Jan 2010 07:18:24 -0500
Received: from [199.232.76.173] (port=49146 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NQgSR-000387-Jk
	for grub-devel@gnu.org; Fri, 01 Jan 2010 07:18:19 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45822 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NQgSR-0007E9-CI
	for grub-devel@gnu.org; Fri, 01 Jan 2010 07:18:19 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NQgSP-0005wV-DR
	for grub-devel@gnu.org; Fri, 01 Jan 2010 13:18:17 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NQgSO-0002Gc-TM
	for grub-devel@gnu.org; Fri, 01 Jan 2010 13:18:16 +0100
Date: Fri, 1 Jan 2010 13:18:16 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100101121816.GM3692@thorin>
References: <4B17A304.5000204@gmail.com>
	<ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>
	<4B398DD5.3070804@gmail.com>
	<ea1996ba0912282127l17bc365di41958c22750d250@mail.gmail.com>
	<4B3B9BD4.3090800@gmail.com>
	<ea1996ba0912301535o358544bbq81f8982fe6a2a6f8@mail.gmail.com>
	<4B3BE74F.1090403@gmail.com>
	<ea1996ba0912301630rd53524fu9c13ae52d1d5cb5d@mail.gmail.com>
	<4B3C8A19.90603@gmail.com>
	<ea1996ba0912311004v78310a0qc161e9eb0a951912@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ea1996ba0912311004v78310a0qc161e9eb0a951912@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub.info
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 Jan 2010 12:18:25 -0000

On Thu, Dec 31, 2009 at 01:04:47PM -0500, Bruce O. Benson wrote:
> 2009/12/31 Vladimir 'φ-coder/phcoder' Serbinenko <phcoder@gmail.com>
> 
> > Bruce O. Benson wrote:
> > >
> > > 2009/12/30 Bruce Dubbs <bruce.dubbs@gmail.com
> > > <mailto:bruce.dubbs@gmail.com>>
> > >
> > >     Bruce O. Benson wrote:
> > > All contributors can safely, legally add/merge/move stuff there if
> > > desired, delete anything/everything I wrote, add attributions I could
> > > not find, etc.
> > >
> > It's not how it works. For the documentation to be accepted to GNU
> > project contributors have to sign legal papers.
> > Now I'm going to comment on value of manual:
> > "Installation via Package Management" is distribution-specific so it's
> > inappropriate for upstream manual
> > "Building / Installation from Source" is a part of INSTALL and we
> > already have this
> > "Utilities" - description of tools is inappropriate. User doesn't care
> > if it's ELF or text file but how to use them.
> > "Pre-Boot" - is wrong. MBR doesn't point anywhere it's executable code.
> > "grub-rescue" part is wrong too
> > "Lua shell" is part of grub-extras, not grub itself.
> > In whole the manual is vague, contains inappropriate or inexact
> > information.
> > If we merge any part of this manual into bzr we would need to proofread
> > every patch
> >
> 
> This is the typical problem of contributing complaints vs. code.

Bruce, there's absolutely no problem with Vladimir helping with review of
code, documentation and proposals in general.  In fact, I find this very
helpful.

You too are welcome to provide your feedback and participate in the
discussions.  If you do this, I will appreciate that you stay on topic
and respectful to others.

Thank you

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


