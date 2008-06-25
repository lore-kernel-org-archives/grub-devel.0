Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBUbV-0007Vl-2R
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2008 09:00:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBUbU-0007VU-8q
	for grub-devel@gnu.org; Wed, 25 Jun 2008 09:00:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBUbS-0007V7-Ej
	for grub-devel@gnu.org; Wed, 25 Jun 2008 09:00:03 -0400
Received: from [199.232.76.173] (port=34478 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBUbS-0007V2-A2
	for grub-devel@gnu.org; Wed, 25 Jun 2008 09:00:02 -0400
Received: from mta31.charter.net ([216.33.127.82]:54458)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KBUbS-0003Mg-3w
	for grub-devel@gnu.org; Wed, 25 Jun 2008 09:00:02 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080625125948.RVUB2641.mta31.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Wed, 25 Jun 2008 08:59:48 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080625125948.BWRY3194.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Wed, 25 Jun 2008 08:59:48 -0400
Message-ID: <4862413F.1020401@isaac.cedarswampstudios.org>
Date: Wed, 25 Jun 2008 08:59:43 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>	<4860EE1F.7000207@isaac.cedarswampstudios.org>	<ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>	<48612762.1090808@isaac.cedarswampstudios.org>	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>	<48616E3E.5010508@isaac.cedarswampstudios.org>
	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>
In-Reply-To: <ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>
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
X-List-Received-Date: Wed, 25 Jun 2008 13:00:04 -0000

Bean wrote:
> I'm using the 2.6.25 kernel from debian sid, it works fine. I think
> ubuntu can use debian packages as well. To solve the screen problem,
> you need the following command line:
> 
> video=efifb agp=off
> 
> If you're interested, you can also try amd64 kernel. You can use it on
> 686 linux directly, no need to install a full amd64 system.

every time I've tried Ubuntu with a different kernel... it has problems. 
  Ubuntu has a fancy initrd, modules, lots of patches, Upstart as init, 
and who knows what assumptions about the boot process... but maybe.  I 
could use the kernel from the Ubuntu development branch, if I had any 
idea how to use APT to upgrade just a few specific things from an 
unstable package-source and not my whole system (the kernel binary 
obviously doesn't depend on system libraries, so it should be uniquely 
easy to do this...).  Do you know about debians -- if that's possible?

-Isaac


