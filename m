Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3ZNn-0003kM-QY
	for mharc-grub-devel@gnu.org; Tue, 03 Jun 2008 12:29:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3ZNm-0003k9-BK
	for grub-devel@gnu.org; Tue, 03 Jun 2008 12:29:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3ZNk-0003jx-Sp
	for grub-devel@gnu.org; Tue, 03 Jun 2008 12:29:09 -0400
Received: from [199.232.76.173] (port=47996 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3ZNk-0003ju-L7
	for grub-devel@gnu.org; Tue, 03 Jun 2008 12:29:08 -0400
Received: from mta21.charter.net ([216.33.127.81]:43013)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K3ZNk-0006uq-C7
	for grub-devel@gnu.org; Tue, 03 Jun 2008 12:29:08 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080603162904.FCXV23078.mta21.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Tue, 3 Jun 2008 12:29:04 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080603162904.PXRW3194.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Tue, 3 Jun 2008 12:29:04 -0400
Message-ID: <48457141.3020405@isaac.cedarswampstudios.org>
Date: Tue, 03 Jun 2008 12:28:49 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4840123A.5020003@isaac.cedarswampstudios.org>	<48402600.8090805@isaac.cedarswampstudios.org>	<ca0f59980805300917n69ec5010s5c89dd30bf15b9e9@mail.gmail.com>	<48402B87.6060201@isaac.cedarswampstudios.org>	<20080530192626.GA29768@thorin>	<48406B3F.1070704@isaac.cedarswampstudios.org>	<20080531093501.GA6619@thorin>	<48419F91.3070408@isaac.cedarswampstudios.org>	<20080531192640.GA25920@thorin>	<4841C728.5070008@isaac.cedarswampstudios.org>
	<ca0f59980806022306s18ce9fc2y32aff0f645aea128@mail.gmail.com>
In-Reply-To: <ca0f59980806022306s18ce9fc2y32aff0f645aea128@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Tue, 03 Jun 2008 16:29:10 -0000

Bean wrote:
> Hi,
> 
> The problem with initrd is that it can't allocate enough memory.
> Please try the following patch, it will show some info that could be
> be useful in debugging.

linux (hd0,4)/vmlinuz
     [Linux-EFI, setup=0x2a00, size=0x1d2798]
initrd (hd0,4)/initrd.img
   679000 1ffeffff 832


