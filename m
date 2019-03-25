Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8DJ0-0001B9-V4
	for mharc-grub-devel@gnu.org; Sun, 24 Mar 2019 20:17:34 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42673)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1h8DIy-00016h-7H
	for grub-devel@gnu.org; Sun, 24 Mar 2019 20:17:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1h8D93-00046D-2k
	for grub-devel@gnu.org; Sun, 24 Mar 2019 20:07:18 -0400
Received: from cheddar.halon.org.uk ([93.93.131.118]:52022)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <steve@einval.com>) id 1h8D90-00045f-Nl
	for grub-devel@gnu.org; Sun, 24 Mar 2019 20:07:15 -0400
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <steve@einval.com>) id 1h8D8w-0002fZ-C3
	for grub-devel@gnu.org; Mon, 25 Mar 2019 00:07:10 +0000
Received: from steve by tack.einval.org with local (Exim 4.92)
	(envelope-from <steve@einval.com>) id 1h8D8B-0003XP-El
	for grub-devel@gnu.org; Mon, 25 Mar 2019 00:06:23 +0000
Date: Mon, 25 Mar 2019 00:06:23 +0000
From: Steve McIntyre <steve@einval.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/2] Minimise writes to EFI variable storage
Message-ID: <20190325000618.GM30322@tack.einval.com>
References: <20190311150449.zs6rb54xqoknvrvb@riva.ucam.org>
	<20190311150546.rsvqgykwquozdpiv@riva.ucam.org>
	<20190313010714.GC4119@tack.einval.com>
	<20190322232915.g3s5wzfatonxnfvi@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190322232915.g3s5wzfatonxnfvi@riva.ucam.org>
X-attached: none
User-Agent: Mutt/1.10.1 (2018-07-13)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 93.93.131.118
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Mar 2019 00:17:33 -0000

On Fri, Mar 22, 2019 at 11:29:15PM +0000, Colin Watson wrote:
>On Wed, Mar 13, 2019 at 01:07:20AM +0000, Steve McIntyre wrote:
>> On Mon, Mar 11, 2019 at 03:05:46PM +0000, Colin Watson wrote:
>> >+/* Boot option attributes.  */
>> >+#define LOAD_OPTION_ACTIVE 0x00000001
>> >+
>> >+/* GUIDs.  */
>> >+#define BLKX_UNKNOWN_GUID \
>> >+  EFI_GUID (0x47c7b225, 0xc42a, 0x11d2, 0x8e57, 0x00, 0xa0, 0xc9, 0x69, \
>> >+	    0x72, 0x3b)
>> 
>> Ugh. I'm assuming the mahic numbers here are not exposed usefully by
>> efivar or efiboot?
>
>Sadly not, as far as I can see.

:-( That sounds like a clear bug, then. IMHO it's clearly part of the
interface that they should be providing.

>> So new_efi_variable() is using xmalloc() so it's safe if the
>> allocation fails. But what happens if efi_get_variable() fails - do
>> you need to free all the members by calling free_efi_variable() rather
>> than simply free() here?
>
>Quite right, and there was a similar bug in another place.  I'll send a
>v2 fixing this and your comment about my grub_lltoa change.

ACK, and then a v3. Will look again shortly...

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
Welcome my son, welcome to the machine.


