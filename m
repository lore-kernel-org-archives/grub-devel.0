Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CydED-0001uX-8H
	for mharc-grub-devel@gnu.org; Tue, 08 Feb 2005 16:49:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CydEA-0001th-DD
	for grub-devel@gnu.org; Tue, 08 Feb 2005 16:48:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CydE8-0001tF-Vs
	for grub-devel@gnu.org; Tue, 08 Feb 2005 16:48:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cycod-0007kY-6p
	for grub-devel@gnu.org; Tue, 08 Feb 2005 16:22:35 -0500
Received: from [213.165.64.20] (helo=mail.gmx.net)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1CycPn-0005WT-1D
	for grub-devel@gnu.org; Tue, 08 Feb 2005 15:56:55 -0500
Received: (qmail invoked by alias); 08 Feb 2005 20:56:52 -0000
Received: from p3EE0FFC0.dip.t-dialin.net (EHLO pc1.trash.bin) (62.224.255.192)
	by mail.gmx.net (mp026) with SMTP; 08 Feb 2005 21:56:52 +0100
X-Authenticated: #19855039
Received: from pc8.trash.bin (pc8.trash.bin [192.168.4.8])
	by pc1.trash.bin (Postfix) with ESMTP id CCEC74B99
	for <grub-devel@gnu.org>; Tue,  8 Feb 2005 21:56:49 +0100 (CET)
Received: by pc8.trash.bin (Postfix, from userid 500)
	id 80650465911; Tue,  8 Feb 2005 21:56:49 +0100 (CET)
Date: Tue, 8 Feb 2005 21:56:49 +0100
From: Marc-Jano Knopp <pub_ml_grub-devel@marc-jano.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050208205649.GG5907@mjk.myfqdn.de>
References: <20050207121011.GC1380@mjk.myfqdn.de> <42077EA1.5090403@list.ru>
	<87is54tgum.fsf@marco.marco-g.com>
	<20050207232414.GG1380@mjk.myfqdn.de> <42089381.4040302@list.ru>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <42089381.4040302@list.ru>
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
X-List-Received-Date: Tue, 08 Feb 2005 21:48:59 -0000

On Tue, 08 Feb 2005 at 11:25 (+0100), Serbinenko Vladimir wrote:

> What if additionally make a command "runentry" And then you could 
> blindly go to console and execute
> grub>runentry suse

Not good, I think. What if I want to append a boot parameter to a
menu entry (like Linux runlevel)? Then I have to select the entry
first, not directly run it.

Now please don't suggest a command "selectentry". :-}

There's no problem which such commands, except that they are a little
too long IMHO. If there was a shortcut of some kind...

Still, no-one has told me yet why implementing a LILO menu mode is a
problem. Is it a technical problem? Then refactor your code. ;-) Is
it an ergonomical problem, does it introduce something the user does
not expect?

Please talk to me! :-)


Best regards

  Marc-Jano


