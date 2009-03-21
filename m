Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlAJP-0007KY-Mo
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 19:09:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlAJO-0007Jq-Ef
	for grub-devel@gnu.org; Sat, 21 Mar 2009 19:09:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlAJJ-0007Gv-MH
	for grub-devel@gnu.org; Sat, 21 Mar 2009 19:09:05 -0400
Received: from [199.232.76.173] (port=57309 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlAJJ-0007Gq-DF
	for grub-devel@gnu.org; Sat, 21 Mar 2009 19:09:01 -0400
Received: from aybabtu.com ([69.60.117.155]:60037)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LlAJJ-0004p0-0t
	for grub-devel@gnu.org; Sat, 21 Mar 2009 19:09:01 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LlAA3-0006fN-5A
	for grub-devel@gnu.org; Sat, 21 Mar 2009 23:59:27 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LlAJG-0007ev-3s
	for grub-devel@gnu.org; Sun, 22 Mar 2009 00:08:58 +0100
Date: Sun, 22 Mar 2009 00:08:58 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090321230858.GC19948@thorin>
References: <4992ABA6.7040200@gmail.com> <49BAEDAD.3030704@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49BAEDAD.3030704@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [Patch] Move multiboot helpers out of the kernel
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
X-List-Received-Date: Sat, 21 Mar 2009 23:09:06 -0000


Is this the last patch?  I rechecked this thread, but might have
missed something.

On Sat, Mar 14, 2009 at 12:35:09AM +0100, phcoder wrote:
> Rediffed
> 2009-03-14  Vladimir Serbinenko  <phcoder@gmail.com>
>
>      Move multiboot helper out of kernel
>
>      * conf/i386-pc.rmk: Add loader/i386/multiboot_helper.S to
>      _multiboot.mod

This should be like:

	* conf/i386-pc.rmk (_multiboot_mod_SOURCES): Add
	`loader/i386/multiboot_helper.S'.

Also, the addition of _multiboot_mod_ASFLAGS isn't mentioned.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


