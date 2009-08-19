Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdmvs-0007Un-PC
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 11:18:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdmvr-0007UN-CZ
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:18:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdmvm-0007Sb-AH
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:18:34 -0400
Received: from [199.232.76.173] (port=59415 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdmvl-0007SQ-EL
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:18:29 -0400
Received: from mx20.gnu.org ([199.232.41.8]:53764)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mdmvj-0003ZW-Pp
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:18:29 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1Mdmvf-0000t3-4S
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:18:23 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mdmve-0007Sh-6Q
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:18:22 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mdmvd-00025J-K6
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:18:21 +0200
Date: Wed, 19 Aug 2009 17:18:21 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090819151821.GC7859@thorin>
References: <1244022215.3429.17.camel@fz.local> <1244062540.20653.11.camel@mj>
	<1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
	<d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Wed, 19 Aug 2009 15:18:35 -0000

On Tue, Aug 18, 2009 at 07:53:30PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >
> > I'm sorry, I'm very busy these days.  I don't know what message you are
> > talking about, but I still have a lot of mail to read.
> >
> > I don't insist on changing the default, as long as GRUB behaves
> > correctly.  I have verified that setting GRUB_TERMINAL_OUTPUT=console
> > in /usr/local/etc/default/grub would disable gfxterm, and that should be
> > OK.
> Why not to change default to use console? I understand that distros
> may want background image or other beatiful stuff but IMO mainstream
> should remain simple and reliable and in this case using gfxterm at
> least on some console is less reliable than old and proven console
> approach. I'm ok with providing an option to choose gfxterm but I
> don't see why it would be default in mainstream

The eye candy is nice but not so important.  For me, gfxterm should be
default on platforms where it's available, because it implements UTF-8,
which is necessary to support l10n.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


