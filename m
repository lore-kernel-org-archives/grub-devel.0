Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fub8X-0001NO-8w
	for mharc-grub-devel@gnu.org; Sun, 25 Jun 2006 16:23:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fub8V-0001JA-KQ
	for grub-devel@gnu.org; Sun, 25 Jun 2006 16:23:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fub8T-0001FL-QM
	for grub-devel@gnu.org; Sun, 25 Jun 2006 16:23:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fub8T-0001F7-Mv
	for grub-devel@gnu.org; Sun, 25 Jun 2006 16:23:13 -0400
Received: from [217.72.192.242] (helo=fmmailgate04.web.de)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FubKC-0006Td-Bf
	for grub-devel@gnu.org; Sun, 25 Jun 2006 16:35:20 -0400
Reveived: from web.de by fmmailgate04.web.de (Postfix) with SMTP id DCB062A97D
	for <grub-devel@gnu.org>; Sun, 25 Jun 2006 22:23:11 +0200 (CEST)
Received: from [80.133.191.147] by freemailng0601.web.de with HTTP;
	Sun, 25 Jun 2006 22:23:11 +0200
Date: Sun, 25 Jun 2006 22:23:11 +0200
Message-Id: <623379195@web.de>
MIME-Version: 1.0
From: Christian Demmer <cdemmer@web.de>
To: grub-devel@gnu.org
Precedence: fm-user
Organization: http://freemail.web.de/
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: 7bit
Subject: Re: initrd in menu and command line 
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 25 Jun 2006 20:23:15 -0000

Hi,

uups ... sorry, while copy&pasting my grub.cfg it seems, I have lost some lines ....

here is my full grub.cfg (this time completely)

set timeout=3
set default=0

insmod font
insmod terminal
insmod vbe

menuentry "Kubuntu 2.6.15" {
   linux /vmlinuz-2.6.15-25-386 root=/dev/hda2 splash=silent quiet
   initrd /initrd-2.6.15-25-386
   boot
}

menuentry "Kubuntu Rescue" {
   linux /vmlinuz-2.6.15-25-386 root=/dev/hda2 splash=silent quiet rescue
   initrd /initrd-2.6.15-25-386
   boot
}

Bye,

Christian

> On Sunday 25 June 2006 14:48, Christian Demmer wrote:
>> I have the same problem as mentioned earlier regarding initrd:
>>
>> If I place initrd in the grub.cfg file, it will not be loaded. Using the
>> command line, I can easily boot my system:
>
>It is not the same problem, if you can boot it from the command line.
>
>> Athlon XP with 1 GB memory booting of the first IDE drive, /dev/hda1 aka.
>> hd0,0 is grub's root and linux /boot, /dev/hda2 aka. hd0,1 is linux root
>>
>> My grub.cfg:
>>
>> set timeout=3
>> set default
>
>Here is an error. You should put "set default=0". Currently, the scripting 
>engine is very fragile with an error.
>
>> menuentry "Linux" {
>> linux /vmlinuz quiet root=/dev/hda2
>> initrd /initrd
>> }
>
>Okuji
>

_____________________________________________________________________
Der WEB.DE SmartSurfer hilft bis zu 70% Ihrer Onlinekosten zu sparen!
http://smartsurfer.web.de/?mc=100071&distributionid=000000000071



