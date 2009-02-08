Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWFAO-0004aJ-Fc
	for mharc-grub-devel@gnu.org; Sun, 08 Feb 2009 14:18:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWFAM-0004ZU-Ec
	for grub-devel@gnu.org; Sun, 08 Feb 2009 14:18:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWFAK-0004Xq-2G
	for grub-devel@gnu.org; Sun, 08 Feb 2009 14:18:05 -0500
Received: from [199.232.76.173] (port=59822 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWFAJ-0004Xn-SC
	for grub-devel@gnu.org; Sun, 08 Feb 2009 14:18:03 -0500
Received: from moutng.kundenserver.de ([212.227.126.187]:62808)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LWFAJ-0006gT-DN
	for grub-devel@gnu.org; Sun, 08 Feb 2009 14:18:03 -0500
Received: from [85.180.55.22] (e180055022.adsl.alicedsl.de [85.180.55.22])
	by mrelayeu.kundenserver.de (node=mrelayeu3) with ESMTP (Nemesis)
	id 0MKxQS-1LWFAI1y5o-0006HR; Sun, 08 Feb 2009 20:18:02 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090208180217.GB22127@thorin>
References: <1233866360.3426.31.camel@fz.local>
	<20090207225222.GU6343@thorin> <1234083823.3429.3.camel@fz.local>
	<20090208180217.GB22127@thorin>
Content-Type: text/plain
Date: Sun, 08 Feb 2009 20:18:07 +0100
Message-Id: <1234120687.3429.9.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/kUm0nPejqKfGiQD16eVwQjD0780yRBy5oYiR
	dsXBBrebNrFqd/6x/iOOS4CJwVXRDhr+hpnpUZBltNgeX4JG81
	Fzy/YHGD44WVNxmmXGNGl2MdClYhMT4
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] try to avoid false positives on FAT filesystem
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
X-List-Received-Date: Sun, 08 Feb 2009 19:18:06 -0000

Am Sonntag, den 08.02.2009, 19:02 +0100 schrieb Robert Millan:

> 
> This looks different than what you described:
> 
> > Here's a little patch to check if
> > bpb.version_specific.fat12_or_fat16.fstype or
> > bpb.version_specific.fat32.fstype has the string FAT12/FAT16/FAT32

Uhm for this change I did provide a full patch with the code change.

-- 
Felix Zielcke



