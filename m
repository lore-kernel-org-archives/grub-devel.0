Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iyfha-0005GA-7M
	for mharc-grub-devel@gnu.org; Sat, 01 Dec 2007 22:41:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IyfhY-0005DC-9U
	for grub-devel@gnu.org; Sat, 01 Dec 2007 22:41:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IyfhX-0005C9-Es
	for grub-devel@gnu.org; Sat, 01 Dec 2007 22:41:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IyfhX-0005Bt-9u
	for grub-devel@gnu.org; Sat, 01 Dec 2007 22:41:03 -0500
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1IyfhW-0001Vn-0T
	for grub-devel@gnu.org; Sat, 01 Dec 2007 22:41:02 -0500
Received: by bigbox.boeglin.org (Postfix, from userid 65534)
	id 54BFA9408A; Sun,  2 Dec 2007 04:41:01 +0100 (CET)
Received: from boeglin.org (localhost [127.0.0.1])
	by bigbox.boeglin.org (Postfix) with ESMTP id E526394078
	for <grub-devel@gnu.org>; Sun,  2 Dec 2007 04:41:00 +0100 (CET)
MIME-Version: 1.0
Date: Sun, 2 Dec 2007 04:41:00 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <22e0298741e5cf275d667076d18d2283@boeglin.org>
References: <2ed765c35bb7a3e57d19e67c0ee96cce@boeglin.org>
Message-Id: <20071202034100.E526394078@bigbox.boeglin.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Additional EFI definitions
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
X-List-Received-Date: Sun, 02 Dec 2007 03:41:04 -0000

<200712020112.53541.okuji@enbug.org> <22e0298741e5cf275d667076d18d2283@boeglin.org>
Message-ID: <33ee930e597930a9999f246d764d504a@boeglin.org>
X-Sender: alex@boeglin.org
User-Agent: RoundCube Webmail/0.1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

On Sun, 2 Dec 2007 03:58:40 +0100, Alexandre Boeglin <alex@boeglin.org>
wrote:
> I guess Apple uses the same code base for all its hardware, so it should
> look similar in all firmwares. If you really want to make sure that it's
> the correct function, you'd need to check that this function iterates
over
> these guids, calls schedule from the dxe service table on all of them for
> all memory mapped firmware volume, then calls dispatch in a loop, which
> would require a bit more time.

Ah, I just had a quick look at the bootcamp application in the mac mini
firmware MM11.0055.B08. Although the function itself looks different, you
can still find the exact same list of 10 guids from offset 0xc20 to 0xcc0
of the file.

And as for instance the bootcamp application has the same guid on every
firmware, I think it's fairly safe to assume there is some kind of naming
consistency.

regards,
Alex



