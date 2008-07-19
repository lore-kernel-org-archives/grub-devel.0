Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKLp9-0002is-0F
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2008 19:26:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKLp7-0002ia-MT
	for grub-devel@gnu.org; Sat, 19 Jul 2008 19:26:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKLp4-0002iN-Dx
	for grub-devel@gnu.org; Sat, 19 Jul 2008 19:26:44 -0400
Received: from [199.232.76.173] (port=55724 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKLp4-0002iK-8W
	for grub-devel@gnu.org; Sat, 19 Jul 2008 19:26:42 -0400
Received: from mta31.charter.net ([216.33.127.82]:55040)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KKLp3-00045S-T0
	for grub-devel@gnu.org; Sat, 19 Jul 2008 19:26:42 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080719232630.PJUZ15793.mta31.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Sat, 19 Jul 2008 19:26:30 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080719232630.UHBY7436.aarprv04.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Sat, 19 Jul 2008 19:26:30 -0400
Message-ID: <48827823.6080801@isaac.cedarswampstudios.org>
Date: Sat, 19 Jul 2008 19:26:27 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080717212227.GA11725@pina.cat> <20080719154043.GG23778@thorin>
	<20080719172134.GA3760@pina.cat>
In-Reply-To: <20080719172134.GA3760@pina.cat>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: menu loop (patch)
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
X-List-Received-Date: Sat, 19 Jul 2008 23:26:45 -0000

Carles Pina i Estany wrote:
> fast check in KDE: it's looping
> 
> Also, Iceweasel menus are looping here (maybe because it's executed
> in KDE and there is some GTK Widget with a different behaviour? I have
> no idea)

GTK menubar-menus are looping for me.  But I'm not sure about menus that 
consist of selecting from a list in a box (maybe some login window?).  I 
don't care personally, because my GRUB-lists are not terribly long... 
hmm, if you hold down a (arrow) key in GRUB, is there auto-repeat?

-Isaac


