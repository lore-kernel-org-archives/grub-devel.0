Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DIpfS-0006yz-8N
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2005 11:08:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DIpfM-0006wU-26
	for grub-devel@gnu.org; Tue, 05 Apr 2005 11:08:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DIpfE-0006so-NT
	for grub-devel@gnu.org; Tue, 05 Apr 2005 11:08:25 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DIpfE-0006pJ-7M
	for grub-devel@gnu.org; Tue, 05 Apr 2005 11:08:24 -0400
Received: from [32.97.110.130] (helo=e32.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DIq8P-0001mF-RL
	for grub-devel@gnu.org; Tue, 05 Apr 2005 11:38:34 -0400
Received: from westrelay03.boulder.ibm.com (westrelay03.boulder.ibm.com
	[9.17.195.12])
	by e32.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j35FcE5j703992
	for <grub-devel@gnu.org>; Tue, 5 Apr 2005 11:38:14 -0400
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by westrelay03.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j35FcDCK168682
	for <grub-devel@gnu.org>; Tue, 5 Apr 2005 09:38:13 -0600
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j35FcDew008839
	for <grub-devel@gnu.org>; Tue, 5 Apr 2005 09:38:13 -0600
Received: from [192.168.0.101] (sig-9-65-60-217.mts.ibm.com [9.65.60.217])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j35FcDQ7008826
	for <grub-devel@gnu.org>; Tue, 5 Apr 2005 09:38:13 -0600
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <87sm25aes8.fsf@student.han.nl>
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<87sm25aes8.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <fe73d799c2648a8440de50177a22dcac@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 5 Apr 2005 10:38:11 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
Subject: Re: partition layouts - symlinks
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
X-List-Received-Date: Tue, 05 Apr 2005 15:08:33 -0000

On Apr 5, 2005, at 2:00 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> The other possibility is to have all of /boot as a firmware-native
>> filesystem. I think that's not ideal though, because those filesystems
>> (HFS+, FAT) might not support features like symlinks or Unix-style
>> permissions, or may not be as well-tested as Linux-native filesystems.
>
> HFS+ supports symlinks, FAT does not (unless you use UMSDOS, which is
> not supported).  For every symlink capable filesystem GRUB 2 supports,
> symlink support was implemented.

I think you misunderstand this point. I am not worried about GRUB's 
filesystem support. I am worried about how some Linux distributions 
like to install several kernels (e.g. vmlinux-foo-smp, vmlinux-foo) and 
then create a plain "vmlinux" symlink to the default. That cannot work 
on FAT.

Similarly, reliance on Unix file permissions in /boot will not work 
with FAT. Admittedly this may be less important, as non-root users 
probably have no business in /boot at all, so mount-specified 
permissions may be adequate.

What about fsck on /boot? Aren't these all good reasons to keep /boot 
as a Linux-native filesystem?

-Hollis



