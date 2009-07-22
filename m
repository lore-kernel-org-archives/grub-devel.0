Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTg1w-0006DK-Qd
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:55:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTg1u-0006D0-U7
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:55:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTg1q-0006CO-Jw
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:55:02 -0400
Received: from [199.232.76.173] (port=48312 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTg1q-0006CL-2o
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:54:58 -0400
Received: from aybabtu.com ([69.60.117.155]:40085)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MTg1p-0007GA-Hi
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:54:57 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTew2-0007BL-QB
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:44:55 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTg1m-0002O5-O0
	for grub-devel@gnu.org; Wed, 22 Jul 2009 19:54:54 +0200
Date: Wed, 22 Jul 2009 19:54:54 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090722175454.GN8706@thorin>
References: <4A65D044.7090905@earthlink.net> <1248187353.7790.1.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1248187353.7790.1.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Grub2 problem?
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
X-List-Received-Date: Wed, 22 Jul 2009 17:55:03 -0000

On Tue, Jul 21, 2009 at 04:42:33PM +0200, Felix Zielcke wrote:
> 
> The picture clearly shows that he has now to use --force option if he
> really wants blocklists.

I wonder why did that person get this error.  The message quoted below
suggests this is a GPT, but the error message says MSDOS-style label.

Perhaps this is an hybrid label?  GRUB should recognize this as GPT, but
it seems that it recognizes it as MSDOS-style instead.


> > Subject: 6.2 alpha: grub install failure
> >    Date: Mon, 20 Jul 2009 23:31:22 +0100
> >    From: M.S.Colclough <m.s.colclough@bham.ac.uk>
> >    Reply-To: zenwalk-vip@lists.zenwalk.org
> >    To: zenwalk-vip@lists.zenwalk.org
> > 
> > 
> > 
> > I installed 6.2 alpha on a pc that had 6.0 and lilo (no previous install
> > problems).  All defaults, Autopartition, followed by grub to MBR.
> > "Something went wrong" said the message.  Indeed it has: installation
> > looks OK, but unbootable (a broken lilo message: L 99).  sg2conf.log
> > mutters about no post-mbr gap (see attached screenshot).
> > 
> > Somebody on the archlinux forums suggests "parted 1 set bios_grub on".
> > I didn't try this because parted on the install disk is broken (no
> > libparted)
> > 
> > Mark
> > 
> > --------------------
> > 
> > 
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> 
> 
> -- 
> Felix Zielcke
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


