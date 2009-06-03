Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBqsG-0000rN-Sr
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 09:51:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBqsF-0000qk-J3
	for grub-devel@gnu.org; Wed, 03 Jun 2009 09:51:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBqsA-0000oc-Ez
	for grub-devel@gnu.org; Wed, 03 Jun 2009 09:51:23 -0400
Received: from [199.232.76.173] (port=46419 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBqsA-0000oW-BI
	for grub-devel@gnu.org; Wed, 03 Jun 2009 09:51:18 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:56556)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MBqs9-0001eE-S9
	for grub-devel@gnu.org; Wed, 03 Jun 2009 09:51:18 -0400
Received: from [85.180.1.62] (e180001062.adsl.alicedsl.de [85.180.1.62])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1MBqs83KUZ-000cva; Wed, 03 Jun 2009 15:51:16 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1244035737.3429.23.camel@fz.local>
References: <1243863443.11160.10.camel@mj>
	<1243937582.3400.15.camel@fz.local> <1244035737.3429.23.camel@fz.local>
Content-Type: text/plain
Date: Wed, 03 Jun 2009 15:51:16 +0200
Message-Id: <1244037076.3429.24.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19JPdZsXadg2/OwGp/N2zhWLk1wmOOcP3dLshy
	sOEipaakahnOTOdvo04YBfn/Q7/uNVFedzxZhRb3Rjhrb8qZ6A
	aYL/6OHoMIJkZeqYirFJCGkoYp3Bs8v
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
X-List-Received-Date: Wed, 03 Jun 2009 13:51:24 -0000

Am Mittwoch, den 03.06.2009, 15:28 +0200 schrieb Felix Zielcke:
> 
> Luckly they now found a working backup from May 27 [0]
> 
> http://lists.gnu.org/archive/html/savannah-users/2009-06/msg00027.html
> I checked it out with rsync and verified it with `svnadmin verify'
> It's up to rev 2238 so we only have to do 2 commits again.

Just noticed that they actually even restored it to that backup.
I commited the 2 missing revs now, so we're back in business again.
-- 
Felix Zielcke



