Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUcO6-0006dk-NT
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 03:09:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUcO5-0006dA-0u
	for grub-devel@gnu.org; Sun, 17 Aug 2008 03:09:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUcO2-0006cy-Jt
	for grub-devel@gnu.org; Sun, 17 Aug 2008 03:09:15 -0400
Received: from [199.232.76.173] (port=50912 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUcO2-0006cv-EE
	for grub-devel@gnu.org; Sun, 17 Aug 2008 03:09:14 -0400
Received: from mx20.gnu.org ([199.232.41.8]:14884)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <chaac@nic.fi>) id 1KUcO1-0000T8-JB
	for grub-devel@gnu.org; Sun, 17 Aug 2008 03:09:13 -0400
Received: from mta-out.inet.fi ([195.156.147.13] helo=kirsi2.inet.fi)
	by mx20.gnu.org with esmtp (Exim 4.60) (envelope-from <chaac@nic.fi>)
	id 1KUcNw-0004Jp-JD
	for grub-devel@gnu.org; Sun, 17 Aug 2008 03:09:08 -0400
Received: from [127.0.0.1] (88.193.32.97) by kirsi2.inet.fi (8.5.014)
	id 488DC54E00CA46A7 for grub-devel@gnu.org;
	Sun, 17 Aug 2008 10:09:03 +0300
Message-ID: <48A7CE99.10904@nic.fi>
Date: Sun, 17 Aug 2008 10:09:13 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48A6FA9A.45473C.07156@m12-70.163.com>	<5BACA85F3C9C449AA54CC447C1E5D61D@hp2003>
	<ca0f59980808162105h44401cfbu64d5290fc0499c67@mail.gmail.com>
In-Reply-To: <ca0f59980808162105h44401cfbu64d5290fc0499c67@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] romfs support for Grub2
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
X-List-Received-Date: Sun, 17 Aug 2008 07:09:17 -0000

Bean wrote:
> On Sun, Aug 17, 2008 at 10:43 AM, y.volta <f22_storm@163.com> wrote:
>> btw, i think the grub_dprintf should output to non-display device, this will make debuging more easier and comfort . i think the low-cost device is a com-port. for, now time virtual machine software has this legancy device full supported.
>> the freeldr coming with ReactOS have this kind of function (only display a string, but can do kernal debug also )
> 
> Please don't define new debug mechanism. grub_dprintf may not be the
> best, but it's already used through grub2, just keep it that way.

Hmm.. How about if we define new targets for dprintf?

Like you load module debug_vmware/qemu/serial/or something common. Then
it would provide new environment variable where you can set target of
dprintf. Though dprintf would then need to provide hook to allow
redirecting of those, but that should not be big deal.


