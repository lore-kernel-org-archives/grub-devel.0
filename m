Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lp04R-0005qE-Oe
	for mharc-grub-devel@gnu.org; Wed, 01 Apr 2009 09:01:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lp04L-0005ps-QP
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:01:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lp04D-0005op-LP
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:01:23 -0400
Received: from [199.232.76.173] (port=39690 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lp04B-0005oX-Su
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:01:15 -0400
Received: from aybabtu.com ([69.60.117.155]:58438)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Lp04B-0008QP-Au
	for grub-devel@gnu.org; Wed, 01 Apr 2009 09:01:15 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Loztt-0006mw-Q6; Wed, 01 Apr 2009 14:50:38 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Lp047-0007Jk-MQ; Wed, 01 Apr 2009 15:01:11 +0200
Date: Wed, 1 Apr 2009 15:01:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090401130111.GB27958@thorin>
References: <20090325.211352.91562933.davem@davemloft.net>
	<20090328133948.GE8493@thorin> <200903282334.25339.okuji@enbug.org>
	<20090401.011740.248544906.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090401.011740.248544906.davem@davemloft.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: okuji@enbug.org
Subject: Re: [PATCH]: grub: Fix sparc64 setjmp implementation, update
	grub_setjmp() attributes.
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
X-List-Received-Date: Wed, 01 Apr 2009 13:01:28 -0000

On Wed, Apr 01, 2009 at 01:17:40AM -0700, David Miller wrote:
> From: "Yoshinori K. Okuji" <okuji@enbug.org>
> Date: Sat, 28 Mar 2009 23:34:25 +0900
> 
> > On Saturday 28 March 2009 22:39:48 Robert Millan wrote:
> > > Unless there's someone else in the list who is knowledgeable about sparc
> > > assembly and is going to review this part of David's patch, I'm going to
> > > assume it's fine and check it in.
> > >
> > > This also goes for future patches sent by David.  So if you will speak,
> > > do it now :-)
> > 
> > I know a bit, but not that much. So I vote for that we just trust him. ;)
> 
> Ping?

Committed.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


