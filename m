Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CzeBd-0003i7-QK
	for mharc-grub-devel@gnu.org; Fri, 11 Feb 2005 12:02:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cze8r-0002z9-BB
	for grub-devel@gnu.org; Fri, 11 Feb 2005 11:59:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cze8d-0002rJ-4e
	for grub-devel@gnu.org; Fri, 11 Feb 2005 11:59:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cze8b-0002nx-Cb
	for grub-devel@gnu.org; Fri, 11 Feb 2005 11:59:25 -0500
Received: from [213.165.64.20] (helo=mail.gmx.net)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1Czdnj-0003zM-PE
	for grub-devel@gnu.org; Fri, 11 Feb 2005 11:37:58 -0500
Received: (qmail invoked by alias); 11 Feb 2005 16:37:49 -0000
Received: from p3EE0E0A9.dip.t-dialin.net (EHLO pc1.trash.bin) (62.224.224.169)
	by mail.gmx.net (mp010) with SMTP; 11 Feb 2005 17:37:49 +0100
X-Authenticated: #19855039
Received: from pc8.trash.bin (pc8.trash.bin [192.168.4.8])
	by pc1.trash.bin (Postfix) with ESMTP id 8F6EB4B99
	for <grub-devel@gnu.org>; Fri, 11 Feb 2005 17:37:45 +0100 (CET)
Received: by pc8.trash.bin (Postfix, from userid 500)
	id 20AAB4516B6; Fri, 11 Feb 2005 17:37:45 +0100 (CET)
Date: Fri, 11 Feb 2005 17:37:44 +0100
From: Marc-Jano Knopp <pub_ml_grub-devel@marc-jano.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050211163744.GC1290@mjk.myfqdn.de>
References: <20050207121011.GC1380@mjk.myfqdn.de>
	<200502102024.08157.okuji@enbug.org>
	<20050210215112.GE3832@mjk.myfqdn.de>
	<200502111038.56290.okuji@enbug.org>
	<20050211120946.GA1290@mjk.myfqdn.de> <420CC284.1040900@list.ru>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <420CC284.1040900@list.ru>
User-Agent: Mutt/1.5.1i
X-Y-GMX-Trusted: 0
Subject: Re: [Suggestion] LILO-like direct menu item access && scripting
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
X-List-Received-Date: Fri, 11 Feb 2005 17:02:30 -0000

On Fri, 11 Feb 2005 at 15:34 (+0100), Serbinenko Vladimir wrote:
> Marc-Jano Knopp wrote:
> >On Fri, 11 Feb 2005 at 10:38 (+0100), Yoshinori K. Okuji wrote:
> >>On Thursday 10 February 2005 22:51, Marc-Jano Knopp wrote:
> >>
> >>>But as your mail left a few things open (Select or execute? Normal
> >>>keys or keys with modifier? Single-letter-keys or strings?), the
> >>>discussion about this would have had to be continued anyway. :-)
> >>>     
> >>I prefer to execute it when a shortcut key is pressed. Why not?
> >
> >Because then it would not be possible to edit menu items blindly.
> >For example, I could not blindly add boot parameters to the Linux
> >kernel (runlevel, root=<whatever>, etc.) to override the default
> >settings (which I do, indeed, e.g. for my SCSI testing machine
> >which varying disks with varying partition layout connected, so that
> >fixed menu items don't help).
> >
> I think the best choice to do it is to bind a key like C-p to add 
> parameters to the entry. Then theese parameters will be accessible as 
> $1, $2, ... ($0 is a label of menu entry)

Accessible to whom or what?

My scenario would be something like this:

1. Hit 's' to enter select-menu-entry-by-name mode (optional)
2. Type "linux" and hit [Return] to select (not execute) menu item
   "Linux 2.4"
3. Hit 'e' to edit. Now the cursor could be at the end of the line
   by default, so that I just need to type for example:
4. " root=/dev/sdf" [Return]
5. Hit [Return] again (or 'b') to boot.


Best regards

  Marc-Jano


