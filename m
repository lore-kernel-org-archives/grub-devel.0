Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWTM4-0003Nx-6k
	for mharc-grub-devel@gnu.org; Tue, 04 Mar 2008 04:22:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWTM2-0003Np-G6
	for grub-devel@gnu.org; Tue, 04 Mar 2008 04:22:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWTM0-0003NZ-Mu
	for grub-devel@gnu.org; Tue, 04 Mar 2008 04:22:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWTM0-0003NP-Hz
	for grub-devel@gnu.org; Tue, 04 Mar 2008 04:22:32 -0500
Received: from mailout02.sul.t-online.de ([194.25.134.17]
	helo=mailout02.sul.t-online.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1JWTM0-00085j-68
	for grub-devel@gnu.org; Tue, 04 Mar 2008 04:22:32 -0500
Received: from fwd25.aul.t-online.de by mailout02.sul.t-online.com with smtp 
	id 1JWTLv-0005Jm-00; Tue, 04 Mar 2008 10:22:27 +0100
Received: from localhost
	(T53YEUZVYh6AEUUy9xWHAHdRWNA+Thc4lNeWB+9-N2GhnkMxO3IgUISX91roc7-QLH@[172.20.101.250])
	by fwd25.aul.t-online.de
	with esmtp id 1JWTLX-0ywX2G0; Tue, 4 Mar 2008 10:22:03 +0100
MIME-Version: 1.0
Date: Tue, 04 Mar 2008 10:22:03 +0100
To: grub-devel@gnu.org
X-Priority: 3
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-4
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1JWTLX-0ywX2G0@fwd25.aul.t-online.de>
X-ID: T53YEUZVYh6AEUUy9xWHAHdRWNA+Thc4lNeWB+9-N2GhnkMxO3IgUISX91roc7-QLH@t-dialin.net
X-TOI-MSGID: 968a627c-bcbb-42ff-b9ad-522e5eb944d3
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Create floppy emulation boot CD  with grub-mkimage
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
X-List-Received-Date: Tue, 04 Mar 2008 09:22:34 -0000

Kalamatee wrote:
> 
> Doesnt "El Torito" mean using no emulation?   
> 

--emulation=(floppy|none)  selects "El Torito" emulation mode (2|0)

"El Torito" Standard 1.0 (1995) specifies 5 emulation modes:

0  No Emulation
1  1.2MB Floppy
2  1.44MB Floppy
3  2.88MB Floppy
4  Hard Disk (drive 0x80)

See:
http://www.phoenix.com/NR/rdonlyres/98D3219C-9CC9-4DF5-B496-A286D893E36A/0/specscdrom.pdf

Christian





