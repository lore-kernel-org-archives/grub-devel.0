Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LTeAE-0002em-1P
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2009 10:23:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LTeAC-0002e0-4W
	for grub-devel@gnu.org; Sun, 01 Feb 2009 10:23:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LTeAA-0002dT-87
	for grub-devel@gnu.org; Sun, 01 Feb 2009 10:23:11 -0500
Received: from [199.232.76.173] (port=43487 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LTeAA-0002dQ-4z
	for grub-devel@gnu.org; Sun, 01 Feb 2009 10:23:10 -0500
Received: from moutng.kundenserver.de ([212.227.126.187]:59061)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LTeA9-0001Ak-KW
	for grub-devel@gnu.org; Sun, 01 Feb 2009 10:23:09 -0500
Received: from [85.180.18.72] (e180018072.adsl.alicedsl.de [85.180.18.72])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1LTeA81Jzb-0003G4; Sun, 01 Feb 2009 16:23:08 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4985BA25.4080506@earthlink.net>
References: <498525F5.7060609@earthlink.net> <498561A1.4090407@nic.fi>
	<4985BA25.4080506@earthlink.net>
Content-Type: text/plain
Date: Sun, 01 Feb 2009 16:23:10 +0100
Message-Id: <1233501790.3440.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/7fI0iYr0K3NYN8MpP4shtrW3juJcgWarKZ4J
	/Iz6il7C+FDB9jbEqlFapnqdFEoZa+Qjm2PWu8RM/HJuNNqbXJ
	XRG2rhNjpxUYl3ZA49Xbdac4/zjtw6Q
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Help with Grub2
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
X-List-Received-Date: Sun, 01 Feb 2009 15:23:12 -0000

Am Sonntag, den 01.02.2009, 10:05 -0500 schrieb BandiPat:
> Ok, thanks for the suggestion and I do wish it had been that easy, but I 
> still get the grub rescue prompt only.  If I try to do "insmod normal", 
> I get "error:  out of partition".
> 
> Here is my lsmod results:

> xfs         1

What exact grub2 version do you use? There was a bug with out of
partition and XFS but that should be fixed since months.

-- 
Felix Zielcke



