Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IHf25-0001HR-SJ
	for mharc-grub-devel@gnu.org; Sun, 05 Aug 2007 08:16:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IHf23-0001HJ-Tx
	for grub-devel@gnu.org; Sun, 05 Aug 2007 08:16:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IHf20-0001Ek-0S
	for grub-devel@gnu.org; Sun, 05 Aug 2007 08:16:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IHf1z-0001EH-S1
	for grub-devel@gnu.org; Sun, 05 Aug 2007 08:16:23 -0400
Received: from h81172195114.kund.kommunicera.umea.se ([81.172.195.114]
	helo=micha.ume.nu) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <zorry@ume.nu>) id 1IHf1x-00026b-Um
	for grub-devel@gnu.org; Sun, 05 Aug 2007 08:16:22 -0400
Received: from localhost (micha.ume.nu [127.0.0.1])
	by micha.ume.nu (Postfix) with ESMTP id 179F114201
	for <grub-devel@gnu.org>; Sun,  5 Aug 2007 14:32:51 +0200 (CEST)
X-Virus-Scanned: amavisd-new at ume.nu
Received: from micha.ume.nu ([127.0.0.1])
	by localhost (micha.ume.nu [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id j4ylII6GYKf4 for <grub-devel@gnu.org>;
	Sun,  5 Aug 2007 14:32:45 +0200 (CEST)
Received: from MediaDator (h81172195069.kund.kommunicera.umea.se
	[81.172.195.69]) by micha.ume.nu (Postfix) with ESMTP id 3494514099
	for <grub-devel@gnu.org>; Sun,  5 Aug 2007 14:32:45 +0200 (CEST)
Message-ID: <A3F18E63267C4D9C8068958F10B9E701@MediaDator>
From: "Magnus Granberg" <zorry@ume.nu>
To: <grub-devel@gnu.org>
Date: Sun, 5 Aug 2007 14:14:28 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6000.16480
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6000.16480
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: grub-setup Segmentation fault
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
X-List-Received-Date: Sun, 05 Aug 2007 12:16:28 -0000

>> >Could you try the attached patch?
>> >
>> >-- 
>> >Robert Millan
>> >
>> It did't fix the Segmentation fault :(
>
>It wasn't supposed to.  Did you see what the patch is doing?
>
>-- 
>Robert Millan

grub-setup: info: prefix = /grub
grub-setup: info: changing current directory to /dev/mapper
grub-setup: info: 2 root_dev = vg-boot
grub-setup: info: getting the size of /boot/grub/boot.img
grub-setup: info: reading /boot/grub/boot.img
grub-setup: info: getting the size of /boot/grub/boot.img
grub-setup: info: getting the size of /boot/grub/core.img
grub-setup: info: reading /boot/grub/core.img
grub-setup: info: getting the size of /boot/grub/core.img
Segmentation fault

/Magnus



