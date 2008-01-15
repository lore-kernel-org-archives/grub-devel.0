Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEqpe-0004Xb-8Q
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 13:48:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEqpb-0004WK-AS
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:48:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEqpY-0004Vx-Px
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:48:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEqpY-0004Vs-Kr
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:48:12 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JEqpY-000055-5X
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:48:12 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JEqpQ-0002CZ-Jh
	for grub-devel@gnu.org; Tue, 15 Jan 2008 18:48:04 +0000
Received: from cable-87-78-194-234.netcologne.de ([87.78.194.234])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 18:48:04 +0000
Received: from patrick by cable-87-78-194-234.netcologne.de with local (Gmexim
	0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 18:48:04 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Patrick Georgi <patrick@georgi-clan.de>
Date: Tue, 15 Jan 2008 18:47:54 +0000 (UTC)
Message-ID: <fmiv4q$vo1$3@ger.gmane.org>
References: <fmaua9$kp5$1@ger.gmane.org> <20080115180547.GA21853@thorin>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: cable-87-78-194-234.netcologne.de
User-Agent: Pan/0.129 (Benson & Hedges Moscow Gold)
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Using GRUB2 with CoreBoot (formerly known as LinuxBIOS) 1/4:
	Find tables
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
X-List-Received-Date: Tue, 15 Jan 2008 18:48:15 -0000

Am Tue, 15 Jan 2008 19:05:47 +0100 schrieb Robert Millan:
> Is the "LBIO" signature schedule to change due to CoreBoot rename? 
> Should we check for another one as well?
I'm not sure if the rename extends to that, given that it's an 
incompatible interface change.
I'd go with just "LBIO" for the time being, it will take a while until 
the rename is completed anyway. If things change, I'll tell you, okay?


Regards,
Patrick Georgi



