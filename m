Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nc3Xf-0002Cq-98
	for mharc-grub-devel@gnu.org; Mon, 01 Feb 2010 16:10:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nc3Xd-0002CZ-O5
	for grub-devel@gnu.org; Mon, 01 Feb 2010 16:10:41 -0500
Received: from [199.232.76.173] (port=45409 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nc3Xd-0002CR-9H
	for grub-devel@gnu.org; Mon, 01 Feb 2010 16:10:41 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <carles@pina.cat>) id 1Nc3Xc-0004Xe-Go
	for grub-devel@gnu.org; Mon, 01 Feb 2010 16:10:41 -0500
Received: from relay2-d.mail.gandi.net ([217.70.183.194]:37803)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>)
	id 1Nc3Xb-0004XE-Ap; Mon, 01 Feb 2010 16:10:39 -0500
Received: from mail.pina.cat (197.Red-80-32-81.staticIP.rima-tde.net
	[80.32.81.197])
	by relay2-d.mail.gandi.net (Postfix) with ESMTPA id 99AFF22519D;
	Mon,  1 Feb 2010 22:10:37 +0100 (CET)
Received: from pinux (cpc2-hari6-0-0-cust86.hari.cable.virginmedia.com
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id 02C38288F2FE7;
	Mon,  1 Feb 2010 22:10:37 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 0A866F7EFB; Mon,  1 Feb 2010 21:10:36 +0000 (GMT)
Date: Mon, 1 Feb 2010 21:10:36 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100201211035.GB25239@pina.cat>
References: <79829cc61002011021w333fc348i194b1093db9896e4@mail.gmail.com>
	<20100201200719.GA24156@pina.cat>
	<79829cc61002011220s5d9a661bg1eea6f82c112b89@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <79829cc61002011220s5d9a661bg1eea6f82c112b89@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: help-grub@gnu.org
Subject: Re: The next TestGettext step?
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
X-List-Received-Date: Mon, 01 Feb 2010 21:10:42 -0000


Hi,

Do you mind if we move this thread to help-grub mailing list?:
http://lists.gnu.org/mailman/listinfo/help-grub

(I've updated the Wiki according to it too)

Sorry for the subscribes-unsubscribes cycle. I send this mail CCed
there, from now on I will reply in this thread only there.

On Feb/01/2010, Jorma Karvonen wrote:

> I had already installed grub2 with ./configure -prefix=/usr/local and
> could not find grub-mkrescue in img directory.

grub-mkrescue should not be in img/ directory, it should be in
/usr/local/bin or in the same directory that you compiled Grub.

Could you repeat the steps and same time copying-pasting what you type
to an email?

And try to use exactly the same steps that I described on the Wiki
unless you have some reason to try something else. Or do the same steps
and if you want to adjust something we do it after that.

More people used that and worked fine, but of course, but it was with
another Ubuntu or Debian.

Thanks!

-- 
Carles Pina i Estany
	http://pinux.info


