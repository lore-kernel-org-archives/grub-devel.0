Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BRsE7-0006eA-MX
	for mharc-grub-devel@gnu.org; Sun, 23 May 2004 08:37:15 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BRr2F-0006Gu-Aq
	for grub-devel@gnu.org; Sun, 23 May 2004 07:20:55 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BRqfm-0002W7-LH
	for grub-devel@gnu.org; Sun, 23 May 2004 06:58:14 -0400
Received: from [80.190.231.112] (helo=khepri.openbios.org)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1BRp3G-0001W1-V1
	for grub-devel@gnu.org; Sun, 23 May 2004 05:13:56 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.22)
	id 1BRp6R-0002yW-5C
	for grub-devel@gnu.org; Sun, 23 May 2004 11:17:07 +0200
Date: Sun, 23 May 2004 11:17:07 +0200
From: Stefan Reinauer <stepan@openbios.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040523091707.GA10926@openbios.org>
References: <87zna0mxir.fsf@marco.marco-g.com>
	<200405221622.35420.timothy.baldwin1@tesco.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200405221622.35420.timothy.baldwin1@tesco.net>
X-Operating-System: Linux 2.6.5-12.7-smp on an x86_64
User-Agent: Mutt/1.5.5.1i
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff, (Düff)
Subject: Re: PPC Port
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 23 May 2004 12:37:03 -0000

* Timothy Baldwin <timothy.baldwin1@tesco.net> [040522 17:22]:
> > - Johan's ieee1275 functions.
> 
> Why is all the ieee1272 code under "powerpc" directories? ieee1272 is not PPC 
> specific.

I agree. IEEE1275-1994 specific code should go in an extra directory.
But this is probably not going to be special if Grub2 wants to become
portable to a large number of platforms. 

What about creating a directory "firmware" which contains several
firmware backend interfaces. Thus might be: IEEE1275-1994 (Open
Firmware), EFI, ARC, ...

EFI is already used by some x86 machines, and it's the only firmware
available for IPF. ARC has been used on Alpha and Mips machines. Open
Firmware is available for basically all platforms, the most wide spread
are sparc and ppc.

   Stefan


