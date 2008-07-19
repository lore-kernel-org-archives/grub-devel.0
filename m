Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKLuE-0005zT-2H
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2008 19:32:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKLuC-0005zO-Hb
	for grub-devel@gnu.org; Sat, 19 Jul 2008 19:32:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKLuA-0005yK-14
	for grub-devel@gnu.org; Sat, 19 Jul 2008 19:31:59 -0400
Received: from [199.232.76.173] (port=42386 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKLu9-0005yC-S2
	for grub-devel@gnu.org; Sat, 19 Jul 2008 19:31:57 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:53755
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KKLu9-0005PC-Dq
	for grub-devel@gnu.org; Sat, 19 Jul 2008 19:31:57 -0400
Received: from pinux (unknown [192.168.0.111])
	by mail.pina.cat (Postfix) with ESMTP id C590A288F2FDE
	for <grub-devel@gnu.org>; Sun, 20 Jul 2008 01:31:56 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id EFF0424108; Sun, 20 Jul 2008 01:31:55 +0200 (CEST)
Date: Sun, 20 Jul 2008 01:31:55 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080719233155.GA16216@pina.cat>
References: <20080717212227.GA11725@pina.cat> <20080719154043.GG23778@thorin>
	<20080719172134.GA3760@pina.cat>
	<48827823.6080801@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48827823.6080801@isaac.cedarswampstudios.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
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
X-List-Received-Date: Sat, 19 Jul 2008 23:32:00 -0000


Hello,

On Jul/19/2008, Isaac Dupree wrote:
> Carles Pina i Estany wrote:
>> fast check in KDE: it's looping
>>
>> Also, Iceweasel menus are looping here (maybe because it's executed
>> in KDE and there is some GTK Widget with a different behaviour? I have
>> no idea)
>
> GTK menubar-menus are looping for me.  But I'm not sure about menus that  
> consist of selecting from a list in a box (maybe some login window?).  I  
> don't care personally, because my GRUB-lists are not terribly long...  
> hmm, if you hold down a (arrow) key in GRUB, is there auto-repeat?

no, there isn't auto-repeat (this is what the patch that we are talking
does).

GRUB-lists shouldn't be terrible long, but quite users needs to go from
the first option to the last option quite often (at least is what i
see).

-- 
Carles Pina i Estany		GPG id: 0x8CBDAE64
	http://pinux.info	Manresa - Barcelona


