Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4Fw6-0007OQ-7G
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 11:32:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4Fw4-0007OD-UB
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:32:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4Fvz-0007Mo-Jp
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:32:11 -0400
Received: from [199.232.76.173] (port=41837 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4Fvz-0007Ml-EN
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:32:07 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:62289)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N4Fvy-0000Gv-Sf
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:32:07 -0400
Received: from [85.180.16.168] (e180016168.adsl.alicedsl.de [85.180.16.168])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0Ld1ZU-1MMQmz3I5w-00iJG0; Sat, 31 Oct 2009 16:32:06 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4AEC53A9.6040907@dupondje.be>
References: <4AEC53A9.6040907@dupondje.be>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 31 Oct 2009 16:32:04 +0100
Message-ID: <1257003124.3186.29.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19nSq2TSoTg/tahsIHMrylgjpJ2VN9qtTQoeyi
	NE1/OOCvp5qX/ENXeOqruAdKF+/mjzvM8iRmo67UxMKEwNIOaz
	TcLLerYetnxqa3yqdUa7A==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: GRUB2 and DMRAID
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
X-List-Received-Date: Sat, 31 Oct 2009 15:32:13 -0000

Am Samstag, den 31.10.2009, 16:11 +0100 schrieb Jean-Louis Dupond:
> Is there already a possibility to get DMRAID working with GRUB2?
> Even when the /boot device is on a DMRAID partition.
> 
> Seems like we have already a dmraid_nvidia module, but that doesn't work?

That module is only useful with ata.mod, which isn't the default.
With default biosdisk.mod the BIOS handles the RAID for us.
All the GRUB modules have nothing to do with handling the OS specific
things like device names.

> It would be very nice to get grub2 & dmraid working nicely together.
> As we are now stuck to grub1 for that.

On Debian BTS and Launchpad there's a bug about this. And maybe even
Savannah.

The main problem is that our way to map Linux devices to GRUB devices
doestn't work with multipath and dmraid devices.

There's a first patch I made for nvidia_ pdc_ and some isw_ devices, but
that's the wrong approach.


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



