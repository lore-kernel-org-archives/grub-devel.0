Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFGm8-0004r1-D1
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 19:02:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFGm6-0004qq-1E
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:02:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFGm3-0004qe-NT
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:02:36 -0400
Received: from [199.232.76.173] (port=51127 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFGm3-0004qb-HY
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:02:35 -0400
Received: from mta11.charter.net ([216.33.127.80]:56315)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KFGm3-0003SB-4e
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:02:35 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta11.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080705230230.HGLF2622.mta11.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Sat, 5 Jul 2008 19:02:30 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080705230230.RVCI3194.aarprv06.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Sat, 5 Jul 2008 19:02:30 -0400
Message-ID: <486FFD84.5000607@isaac.cedarswampstudios.org>
Date: Sat, 05 Jul 2008 19:02:28 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>	<48612762.1090808@isaac.cedarswampstudios.org>	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>	<48616E3E.5010508@isaac.cedarswampstudios.org>	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>	<48623F1B.4090801@isaac.cedarswampstudios.org>	<ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>	<486617C1.3040705@isaac.cedarswampstudios.org>	<ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>	<486820D7.2030404@isaac.cedarswampstudios.org>
	<ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
In-Reply-To: <ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Sat, 05 Jul 2008 23:02:38 -0000

Bean wrote:
> Hi,
> 
> Perhaps you can also try the binary version at:
> 
> http://grub4dos.sourceforge.net/grub2/grub.efi.1
> 
> A friend of mine have tested in in 32-bit EFI firmware, there is no
> problem for him.

It confuses me!  I could boot it from refit as EFI.  Then it claimed to 
be GRUB 0.97.  The "help" looked slightly different that what I was 
familiar with (but I've never used grub1 so I don't know...); and 
`reboot` worked.  I didn't test more yet.. should I?

-Isaac


