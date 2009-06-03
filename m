Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBqWh-0007uH-EX
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 09:29:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBqWf-0007u3-V2
	for grub-devel@gnu.org; Wed, 03 Jun 2009 09:29:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBqWa-0007tQ-ML
	for grub-devel@gnu.org; Wed, 03 Jun 2009 09:29:04 -0400
Received: from [199.232.76.173] (port=54118 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBqWa-0007tN-H7
	for grub-devel@gnu.org; Wed, 03 Jun 2009 09:29:00 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:51764)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MBqWa-0005Jm-2i
	for grub-devel@gnu.org; Wed, 03 Jun 2009 09:29:00 -0400
Received: from [85.180.1.62] (e180001062.adsl.alicedsl.de [85.180.1.62])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MKv5w-1MBqWY2Y0u-0000lO; Wed, 03 Jun 2009 15:28:58 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1243937582.3400.15.camel@fz.local>
References: <1243863443.11160.10.camel@mj> <1243937582.3400.15.camel@fz.local>
Content-Type: text/plain
Date: Wed, 03 Jun 2009 15:28:57 +0200
Message-Id: <1244035737.3429.23.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18NIJhGdz3NJVBtBNCiCmFHrBk+2YhwnJ6qWeH
	mJXHQA+XxrbUf7gfxHCAa5JvNG6Bb9YXyDPa1o+EvCYOfGzYi8
	JJZNCNazgiqXqsKo54tDA==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Wed, 03 Jun 2009 13:29:06 -0000

Am Dienstag, den 02.06.2009, 12:13 +0200 schrieb Felix Zielcke:
> Savannah has recovered now:
> https://savannah.gnu.org/forum/forum.php?forum_id=5828
> 
> I checked out both their SVN backups with rsync.
> The April one seems to be really working but the incomplete May not:
> $ svnadmin verify grub-new
> svnadmin: No such revision 0
> The April one is up to rev 2148.
> 
> So now we have to decide what to do.

Luckly they now found a working backup from May 27 [0]

http://lists.gnu.org/archive/html/savannah-users/2009-06/msg00027.html
I checked it out with rsync and verified it with `svnadmin verify'
It's up to rev 2238 so we only have to do 2 commits again.

-- 
Felix Zielcke



