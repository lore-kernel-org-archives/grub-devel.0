Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EV7Kg-0003DV-RW
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2005 08:58:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EV7Kc-00037m-4o
	for grub-devel@gnu.org; Thu, 27 Oct 2005 08:58:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EV7KZ-00034Z-4g
	for grub-devel@gnu.org; Thu, 27 Oct 2005 08:58:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EV7KX-00033D-LT
	for grub-devel@gnu.org; Thu, 27 Oct 2005 08:58:05 -0400
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EV7KX-0002uN-SV
	for grub-devel@gnu.org; Thu, 27 Oct 2005 08:58:06 -0400
Received: by drak.ucw.cz (Postfix, from userid 1015)
	id 63303194; Thu, 27 Oct 2005 14:57:56 +0200 (CEST)
Date: Thu, 27 Oct 2005 14:57:56 +0200
From: Tomas 'Ebik' Ebenlendr <ebik@drak.ucw.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20051027125756.GA21214@drak.ucw.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20051027120427.19262.qmail@web53006.mail.yahoo.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20051027120427.19262.qmail@web53006.mail.yahoo.com>
User-Agent: Mutt/1.5.9i
Subject: Re: Automatic backup with grub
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
X-List-Received-Date: Thu, 27 Oct 2005 12:58:11 -0000


You can use grub-set-default command (shipped with grub legacy), which
should be easily ported for windows (if your boot partition is readable by win).
(It is shell script.).

http://www.gnu.org/software/grub/manual/grub.html#Invoking-grub_002dset_002ddefault

Then you can do all the logic in windows (You will then have more
control over this...).

I don't know if different EOL characters matter here, but you can probably
use some clever script that does not "\r\n" instead of "\n".



-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 


