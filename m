Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Br0vq-0005ZR-QB
	for mharc-grub-devel@gnu.org; Sat, 31 Jul 2004 16:58:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Br0vo-0005ZK-SW
	for grub-devel@gnu.org; Sat, 31 Jul 2004 16:58:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Br0vn-0005Z8-7n
	for Grub-devel@gnu.org; Sat, 31 Jul 2004 16:58:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Br0vn-0005Z5-5w
	for Grub-devel@gnu.org; Sat, 31 Jul 2004 16:58:15 -0400
Received: from [66.70.117.40] (helo=marmalade.cyberjellyfish.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Br0rg-0003VT-74
	for Grub-devel@gnu.org; Sat, 31 Jul 2004 16:54:00 -0400
Received: from ciel.cyberjellyfish.net (ciel.cyberjellyfish.net
	[66.186.20.150])
	by marmalade.cyberjellyfish.com (8.10.2/8.10.2) with ESMTP id
	i6VKrsD17962; Sat, 31 Jul 2004 13:53:54 -0700
Received: from winxp.digitalinfra.co.jp (l209145.ppp.asahi-net.or.jp
	[218.219.209.145])
	by ciel.cyberjellyfish.net (8.11.6/8.11.6) with SMTP id i6VKq0t32374;
	Sat, 31 Jul 2004 13:52:00 -0700
Message-Id: <200407312053.AA01655@winxp.digitalinfra.co.jp>
Date: Sun, 01 Aug 2004 05:53:51 +0900
To: Peter Stuge <stuge-linuxbios@cdy.org>, matt@rolec.ltd.uk
From: "Digital Infra, Inc." <okajima@digitalinfra.co.jp>
In-Reply-To: <20040730154015.GA26882@foo.birdnet.se>
References: <20040730154015.GA26882@foo.birdnet.se>
MIME-Version: 1.0
X-Mailer: AL-Mail32 Version 1.13
Content-Type: text/plain; charset=us-ascii
Cc: Grub-devel@gnu.org, Linuxbios@clustermatic.org
Subject: Re: Linux from NTLDR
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
X-List-Received-Date: Sat, 31 Jul 2004 20:58:17 -0000


Thank you Stuge, Jarvis, for replying me.

Sorry, I lost very imporant point in the previous mail.

What we has been committing is,
   1. Install Linux partitiln as a very big file on NTFS.
      In other words, you can install Linux without creating
      a new partition dedicated to Linux.
   2. Boot Linux from that big file by NTLDR.

What you told me is right and useful but it is not I am disucussing.
It is about booting Linux from Linux partition with NTLDR.
What I am seeking is, booting from NTFS partition.


First, We ( Okajima and Topologi Linux guys ) believe that current Linux
distribution has a fault for newbies. It requies a new partition and
Grub (or Lilo) installed to their MBR. You can understand how much this
is painful for newbies?
Then, we started creating a newbie friendily Linux.

We has succeeded for some degree. We has booted Linux by Grub. And there has been 
MLD which is a very similar commercial distribution using Lilo.
Both technology is almost same. They map absolute sector numbers of stage2
to stage1. This works if you dont defrag. But if someone defrag? it does not boot.

We did has been wanting to eliminate this problem.
And it comes.
A hacker named Tinybit solves. His boot loader can load Grub stage2
on NTFS without sector mapping.  Good......Thanks, Tinybit.

But even his great code still has a problem. Grub can not understand all of NTFS.
Even with his code, some NTFS partition does not boot.
I am seeking solving this problem.
My proposal is this.
  1. We already succeeded to boot Grub stage2 from NTLDR directly.
  2. The format of grub2 we used is same as .com file of MSDOS.
  3. Then, if we have vmlinux.com, I think we can boot vmlinux directly.
  4. If it boots, we can boot any vmlinux on NTFS/IDE drive which current
     linux can handle. Because, if once we boot any linux, we can use kexec
     to boot another linux.

Huuuah. Tired with writing long (wrong?) English.

Okay? So I want your opinion.

1. What do you think about my project?
2. Can you give me any hints?
3. Do you know something like vmlinux.com?


Sorry for LinuxBIOS guys. This seems to be not related to an embedded matter.
But, If you are a cluster computing guy, making Linux newbie friendly would be 
your profit. More people come to Linux, you get more grid node automatically.

FYI, check these URLs.
http://www.topologilinux.com/
http://www.mlb.co.jp/linux/support-mld7/hwtest.html
ftp://www.mlb.co.jp/pub/linux/mld7/mld7hwtest.exe  (Free Sample version of MLD)
http://denbbs.angelskyarea.com/YaBB.cgi?board=discuss;action=display;num=
1087892282;start=195


                    --- Okajima. Tokyo, Japan.


---------------------------------------------------------------------

>On Fri, Jul 30, 2004 at 04:07:58PM +0100, Matt Jarvis wrote:
>> A cursory google throws up loads of stuff about doing this :
>> 
>> http://www.devhood.com/tutorials/tutorial_details.aspx?tutorial_id=313
>> 
>> http://jaeger.morpheus.net/linux/ntldr.html
>> 
>> Personally I would use grub, but each to their own...
>
>Without reading any of the above, this is what I do:
>
># in Linux
>dd if=/dev/hda of=/boot/bootsect.lix bs=512 count=1
>cat << EOF > /etc/lilo.conf
>lba32
>boot=/boot/bootsect.lix
>root=/dev/hda2
>read-only
>image=/usr/src/linux-2.6.7/arch/i386/boot/bzImage
>  label=lix267
>EOF
>lilo
>
># then copy /boot/bootsect.lix to wherever Windows thinks is C:\
># and add this line to C:\boot.ini in the appropriate section.
>C:\bootsect.lix=Linux
>
>I can see how using GRUB would be especially beneficial under these
>circumstances but I much prefer LILO anyway. Call me old-fashioned
>if you like. :)
>
>
>//Peter
>_______________________________________________
>Linuxbios mailing list
>Linuxbios@clustermatic.org
>http://www.clustermatic.org/mailman/listinfo/linuxbios
>


