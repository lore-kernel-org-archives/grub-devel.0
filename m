Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FsH9i-00015K-S5
	for mharc-grub-devel@gnu.org; Mon, 19 Jun 2006 06:38:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FsH9g-00011W-NU
	for grub-devel@gnu.org; Mon, 19 Jun 2006 06:38:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FsH9f-0000yR-5n
	for grub-devel@gnu.org; Mon, 19 Jun 2006 06:38:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FsH9e-0000yA-Om
	for grub-devel@gnu.org; Mon, 19 Jun 2006 06:38:50 -0400
Received: from [217.72.192.234] (helo=fmmailgate03.web.de)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FsHJv-0008O2-Uj
	for grub-devel@gnu.org; Mon, 19 Jun 2006 06:49:28 -0400
Received: from smtp07.web.de (fmsmtp07.dlan.cinetic.de [172.20.5.215])
	by fmmailgate03.web.de (Postfix) with ESMTP id D385E333B8B
	for <grub-devel@gnu.org>; Mon, 19 Jun 2006 12:38:49 +0200 (CEST)
Received: from [80.138.20.135] (helo=[192.168.255.114])
	by smtp07.web.de with esmtp (TLSv1:EXP1024-RC4-SHA:128)
	(WEB.DE 4.107 #114) id 1FsH9d-0003Vl-00
	for grub-devel@gnu.org; Mon, 19 Jun 2006 12:38:49 +0200
From: Anes Lihovac <anes.lihovac@web.de>
Organization: Rangee GmbH
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 19 Jun 2006 12:38:28 +0200
User-Agent: KMail/1.9.3
References: <200606191125.04836.anes.lihovac@web.de>
In-Reply-To: <200606191125.04836.anes.lihovac@web.de>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200606191238.28799.anes.lihovac@web.de>
Sender: anes.lihovac@web.de
X-Sender: anes.lihovac@web.de
Subject: Re: No Menu in 1.94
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
X-List-Received-Date: Mon, 19 Jun 2006 10:38:53 -0000

Hi

Someone on irc.freenode.org, #grub helped me. 
Thanks daChaac.

The Syntax for menu looks like this:

set timeout=3

insmod font
insmod terminal
insmod vbe
insmod gfxterm

menuentry "Linux" {
        linux /bzImage root=/dev/ram splash=silent vga=791 quiet
        initrd /loader.img
        boot
}

Regards
Anes


