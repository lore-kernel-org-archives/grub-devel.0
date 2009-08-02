Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXinV-0002tW-8Q
	for mharc-grub-devel@gnu.org; Sun, 02 Aug 2009 17:40:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXinT-0002sK-L4
	for grub-devel@gnu.org; Sun, 02 Aug 2009 17:40:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXinP-0002nM-Cl
	for grub-devel@gnu.org; Sun, 02 Aug 2009 17:40:51 -0400
Received: from [199.232.76.173] (port=49800 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXinO-0002n6-Q7
	for grub-devel@gnu.org; Sun, 02 Aug 2009 17:40:46 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45447 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MXinO-0006ba-0a
	for grub-devel@gnu.org; Sun, 02 Aug 2009 17:40:46 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MXinL-0003Vm-OP
	for grub-devel@gnu.org; Sun, 02 Aug 2009 23:40:43 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MXinK-00051M-Q0
	for grub-devel@gnu.org; Sun, 02 Aug 2009 23:40:42 +0200
Date: Sun, 2 Aug 2009 23:40:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090802214042.GE15139@thorin>
References: <443004.70141.qm@web37106.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <443004.70141.qm@web37106.mail.mud.yahoo.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Finishing off Multiboot Specification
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
X-List-Received-Date: Sun, 02 Aug 2009 21:40:52 -0000

On Sun, Aug 02, 2009 at 09:51:00AM -0700, Bogdan wrote:
> 
> Hi.
> 
> I'm interested in helping out with development of GRUB 2. I am particularly interested in seeing the Multiboot Specification being updated; the old one is *very* outdated and the draft isn't actively being worked on. I'm part of both OSDev.org and BonaFide (osdever.net) communities and we'd really like to see an updated version. What can I do to help?
> 
> I assume GRUB is of primary interest here and the Multiboot Specification is mostly explaining what GRUB expects. In that case I assume there might be some things that you already implemented in GRUB that would drive the spec in a certain direction.

One of the major problems with bringing Multiboot2 to a usable state is that
its implementation is in bitrot.

The reason that brought us to this is that it shares very little code with
the Multiboot1 loader.

As a first step, I would recommend rewriting the Multiboot2 loader completely,
basing it off the Multiboot1 with some preprocessor magic for divergences.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


