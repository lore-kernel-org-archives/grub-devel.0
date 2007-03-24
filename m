Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HVFDx-0000HD-7L
	for mharc-grub-devel@gnu.org; Sat, 24 Mar 2007 19:00:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HVFDu-0000Gc-Ms
	for grub-devel@gnu.org; Sat, 24 Mar 2007 19:00:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HVFDs-0000Fu-QK
	for grub-devel@gnu.org; Sat, 24 Mar 2007 19:00:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HVFDs-0000Fr-KW
	for grub-devel@gnu.org; Sat, 24 Mar 2007 18:00:32 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HVFBn-0004hB-WA
	for grub-devel@gnu.org; Sat, 24 Mar 2007 18:58:24 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 781503CF02C85
	for <grub-devel@gnu.org>; Sun, 25 Mar 2007 04:39:36 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 011A63CF02C7D
	for <grub-devel@gnu.org>; Sun, 25 Mar 2007 04:39:00 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 24 Mar 2007 23:57:44 +0100
User-Agent: KMail/1.8.2
References: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
	<e12e59640703230846o3a948dcdk2b6f9bbdd4a9d82a@mail.gmail.com>
In-Reply-To: <e12e59640703230846o3a948dcdk2b6f9bbdd4a9d82a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200703242357.44745.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000000, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Two SoC ideas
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
X-List-Received-Date: Sat, 24 Mar 2007 23:00:35 -0000

On Friday 23 March 2007 16:46, Wei Shen wrote:
> 1) Simple file editing
>
> I think it is useful to add file edit function to Grub. Thus, if a config
> file which is required to boot the OS successfully is mistakenly written,
> we can still correct it in Grub and need not to reboot from the floppy or
> cdrom just for the correcting.
> I know it would greately increase the complexity of Grub to support a
> writable file system. However, if file writing does not change the block
> number of a file, things are much simpler. Since most config files are
> small (occupying only one block), I think the solution will work.

If you don't change the file size, it would work mostly. And this is exactly 
how "savedefault" works in GRUB Legacy.

But I am a bit pessimistic with this approach. For example, ZFS computes a 
checksum for every block, and embeds the information into a parent node. This 
means that, when GRUB modifies any bit of data, GRUB must recompute a 
checksum and write it to somewhere appropriate. Otherwise, a filesystem would 
be corrupted.

Theoretically speaking, nothing prevents GRUB from doing that. But this 
illustrates that GRUB must deal with writing very carefully, and the 
semantics depends on each filesystem. I do not know if a kind of volume 
manager, such as LVM, performs this kind of check, but if it does, we need to 
support it as well.

So this work is not as trivial as at the first glance, although we need it for 
"savedefault" definitely.

> 2) *addr* option for module command
>
> Add nn option: "*addr* = *value*" to the module command. If the
> *addr*option is specified, Grub will load the module to address
> *value* instead of the default address.

We discussed this in bug-grub a long time ago. If you are interested, please 
look at the archive, and search by "modaddr".

In summary, I do not like this, because it is a non-standard extension to 
Multiboot Specification. If you depend on this feature, your users would be 
restricted to using GRUB, and they would not be able to use any other 
Multiboot-compliant boot loaders. This is against the spirit of the Multiboot 
Specification, which addresses portability problems in boot protocols.

So this must be accomplished as a part of Multiboot Specification. Otherwise, 
I do not want to accept it.

Thanks,
Okuji


