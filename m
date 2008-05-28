Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1MTe-0007UQ-UD
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 10:18:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1MTc-0007TQ-H8
	for grub-devel@gnu.org; Wed, 28 May 2008 10:18:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1MTb-0007Sx-Ti
	for grub-devel@gnu.org; Wed, 28 May 2008 10:18:04 -0400
Received: from [199.232.76.173] (port=40725 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1MTb-0007Sn-OU
	for grub-devel@gnu.org; Wed, 28 May 2008 10:18:03 -0400
Received: from aybabtu.com ([69.60.117.155]:33745)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K1MTb-000559-Sq
	for grub-devel@gnu.org; Wed, 28 May 2008 10:18:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K1MTL-0006sr-9G
	for grub-devel@gnu.org; Wed, 28 May 2008 16:17:48 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K1MT9-0007LR-Gr
	for grub-devel@gnu.org; Wed, 28 May 2008 16:17:35 +0200
Date: Wed, 28 May 2008 16:17:35 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080528141735.GI26495@thorin>
References: <48398A66.5010902@isaac.cedarswampstudios.org>
	<ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>
	<483ABA62.6080308@isaac.cedarswampstudios.org>
	<ca0f59980805260723r12e3b828y7a45b89c48786fe7@mail.gmail.com>
	<483B0B53.1090001@isaac.cedarswampstudios.org>
	<ca0f59980805261243k5a4baf59m61d6b8539bcc4c64@mail.gmail.com>
	<483BDDD2.1010608@isaac.cedarswampstudios.org>
	<ca0f59980805270338qfd3492cnc100759195b51a42@mail.gmail.com>
	<483BF949.6020708@isaac.cedarswampstudios.org>
	<ca0f59980805270523w7b28818ewc789d16d00588b91@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980805270523w7b28818ewc789d16d00588b91@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: x86_64 EFI support for grub2 ?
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
X-List-Received-Date: Wed, 28 May 2008 14:18:04 -0000

On Tue, May 27, 2008 at 08:23:09PM +0800, Bean wrote:
> 
> It's possible to create multiple arch image, but it requires some
> extra work. We need to compile i386-efi and x86_64-efi separately,
> then use a tool to merge them. This can't be done in a single step.

Why not just drop the -m32 and always build "native" images?  So if you
build the i386-efi target on i386, you get a 32-bit image and if you build
it on x86_64 you get a 64-bit one?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


