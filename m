Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KD6jk-00010C-3F
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 19:55:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KD6ji-0000wu-0u
	for grub-devel@gnu.org; Sun, 29 Jun 2008 19:55:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KD6jg-0000uH-MN
	for grub-devel@gnu.org; Sun, 29 Jun 2008 19:55:12 -0400
Received: from [199.232.76.173] (port=45457 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KD6jg-0000u0-HC
	for grub-devel@gnu.org; Sun, 29 Jun 2008 19:55:12 -0400
Received: from mta21.charter.net ([216.33.127.81]:33427)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KD6jg-0001JW-6D
	for grub-devel@gnu.org; Sun, 29 Jun 2008 19:55:12 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080629235503.ZIWA23078.mta21.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Sun, 29 Jun 2008 19:55:03 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080629235502.DNII4495.aarprv04.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Sun, 29 Jun 2008 19:55:02 -0400
Message-ID: <486820D7.2030404@isaac.cedarswampstudios.org>
Date: Sun, 29 Jun 2008 19:55:03 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>	<4860EE1F.7000207@isaac.cedarswampstudios.org>	<ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>	<48612762.1090808@isaac.cedarswampstudios.org>	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>	<48616E3E.5010508@isaac.cedarswampstudios.org>	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>	<48623F1B.4090801@isaac.cedarswampstudios.org>	<ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>	<486617C1.3040705@isaac.cedarswampstudios.org>
	<ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
In-Reply-To: <ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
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
X-List-Received-Date: Sun, 29 Jun 2008 23:55:14 -0000

Bean wrote:
> I wonder if there is bug in the hfsplus module. You can check it out
> with grub-fstest command:
> 
> sudo ./grub-fstest /dev/sda3 ls /
> 
> This would list the content of root directory.

outputs nothing, just a blank line, for /dev/sda2 which is my hfsplus 
(it works fine for fat16, ext3 partitions).

> You can also create a small hfs+ image and test it with grub-fstest,
> if it does have problem, you can upload the image for me to test.

not sure how to create a hfs+ image... the one I have is many gigabytes 
and came with the laptop (I just shrunk it to 30GB to fit my linuxes, is 
all).  Does Linux or MacOSX provide a way to create a small HFSJ image? 
  (also I could try going to MacOSX and turning off journalling and see 
if it affects grub2's ability to read it at all, perhaps - although for 
just reading, not writing, I doubt it makes a significant difference)

> cpuid would check if cpuid exists and set return code, there is no output.

oh, okay, then it's just the command's help description that was 
confusing me

> The result is lspci is a little strange. Is there any output before
> hanging ?

no, I hit enter and never get back a prompt or any output

> When you use video=efifb or video=vesafb. It enum pci to get
> the frame buffer address, if it doesn't hang there, it shouldn't hang
> here as well.

odd, because that definitely didn't hang (when loading linux-2.6.25 that 
is).

> 
> reboot could be a firmware related issue, I can check it out.

okay, maybe it is

> Oh btw, do you compile from source or use the binary version ?

I compile grub2 from source

-Isaac


