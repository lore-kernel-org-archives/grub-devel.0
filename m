Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NILUI-0008RX-VZ
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 07:17:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NILUG-0008PS-V2
	for grub-devel@gnu.org; Wed, 09 Dec 2009 07:17:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NILUC-0008JC-0F
	for grub-devel@gnu.org; Wed, 09 Dec 2009 07:17:44 -0500
Received: from [199.232.76.173] (port=39390 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NILUB-0008Ik-Nv
	for grub-devel@gnu.org; Wed, 09 Dec 2009 07:17:39 -0500
Received: from mailout02.t-online.de ([194.25.134.17]:48837)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1NILU9-00020J-Hw
	for grub-devel@gnu.org; Wed, 09 Dec 2009 07:17:38 -0500
Received: from fwd04.aul.t-online.de by mailout02.t-online.de with smtp 
	id 1NILU8-0005nk-03; Wed, 09 Dec 2009 13:17:36 +0100
Received: from localhost
	(bKCQesZDrh4exkeshrPvzADqDq07syHs-z1IE4VpPxuTmaw3l7HTTpj-PffAkZfZFv@[172.20.101.250])
	by fwd04.aul.t-online.de
	with esmtp id 1NILU5-1tskuO0; Wed, 9 Dec 2009 13:17:33 +0100
MIME-Version: 1.0
Received: from 194.45.13.131:37787 by cmpweb31.aul.t-online.de with HTTP/1.1
	(Kommunikationscenter V9-3-0-7 on API V3-6-0-6)
In-Reply-To: <4116f8730912081527x68a1b08fna00a51c761814e46@mail.gmail.com>
References: <4116f8730912081527x68a1b08fna00a51c761814e46@mail.gmail.com>
Date: Wed, 09 Dec 2009 13:17:33 +0100
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-3-0-7
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1NILU5-1tskuO0@fwd04.aul.t-online.de>
X-ID: bKCQesZDrh4exkeshrPvzADqDq07syHs-z1IE4VpPxuTmaw3l7HTTpj-PffAkZfZFv@t-dialin.net
X-TOI-MSGID: e286a458-1b21-425e-a7b0-d8b59e2a2688
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Request: hdparm module with -X <transfer mode>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Dec 2009 12:17:45 -0000

Nando wrote:
> 
> I was pleasantly surprised when I saw a hdparm module as part of
> grub2. So I tried the -X 
> parameter as is provided by the linux command line finding it
> isn't implemented. eg:
> 
> # hdparm -X udma5 /dev/sda
> 
> Can the development team consider adding this feature? A number of
> ppl's bios is incorrectly setting interfaces to UDMA2/MDMA2,
> particularly on pata optical drive interfaces which users are using a
> 2.5" HDDs instead via an optical bay caddy. The workaround being to
> wait for a (slow) Linux/Windows boot and then typing the above
> commandline. Doing this at the grub2 bootloader level being more
> preferable.
> 

OK, added to my local TODO list :-)

Please note that GRUB hdparm does only work in conjunction with the
ata+ata_pthru modules because a PC BIOS does not provide any ATA
pass-through functionality. A 'hdparm -X' would only help if the actual
boot works with ata.mod instead of biosdisk.mod.

-- 
Regards,
Christian Franke





