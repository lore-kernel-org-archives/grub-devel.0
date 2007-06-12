Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hy78o-0000vj-Vx
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2007 10:14:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hy78m-0000ul-T0
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:14:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hy78m-0000uT-Dp
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:14:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hy78m-0000uP-5d
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:14:36 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hy78l-00016D-KI
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:14:35 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Hy78k-0000LW-Dj
	for grub-devel@gnu.org; Tue, 12 Jun 2007 16:14:34 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Hy79b-0000dD-8N
	for grub-devel@gnu.org; Tue, 12 Jun 2007 16:15:27 +0200
Date: Tue, 12 Jun 2007 16:15:27 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070612141527.GB1754@aragorn>
References: <466E8A04.5060904@raulete.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <466E8A04.5060904@raulete.net>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: how to add a new command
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
X-List-Received-Date: Tue, 12 Jun 2007 14:14:37 -0000

On Tue, Jun 12, 2007 at 01:56:52PM +0200, adrian15 wrote:
> 	Once I write a new command like map.c or pause.c how am I supposed to
> add it to the standard grub?
> 	Should I write the makefiles manually?! or should I use some of the 
> 	.sh
> files at the grub2 source code root folder?

Look at how other commands are hooked in.  rgrep(1) is your friend :-)

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


