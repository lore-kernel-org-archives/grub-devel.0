Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HrWkX-0001zj-6S
	for mharc-grub-devel@gnu.org; Fri, 25 May 2007 06:10:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HrWkV-0001ze-Og
	for grub-devel@gnu.org; Fri, 25 May 2007 06:10:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HrWkT-0001zS-2Y
	for grub-devel@gnu.org; Fri, 25 May 2007 06:10:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HrWkS-0001zP-W4
	for grub-devel@gnu.org; Fri, 25 May 2007 06:10:17 -0400
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1HrWkS-00027j-IM
	for grub-devel@gnu.org; Fri, 25 May 2007 06:10:16 -0400
Received: from root by ciao.gmane.org with local (Exim 4.43)
	id 1HrWkE-0002aY-9X
	for grub-devel@gnu.org; Fri, 25 May 2007 12:10:02 +0200
Received: from cable-87-78-194-224.netcologne.de ([87.78.194.224])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 25 May 2007 12:10:02 +0200
Received: from patrick by cable-87-78-194-224.netcologne.de with local (Gmexim
	0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 25 May 2007 12:10:02 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Patrick Georgi <patrick@georgi-clan.de>
Date: Fri, 25 May 2007 11:06:49 +0200
Message-ID: <f368tj$avp$1@sea.gmane.org>
References: <10779735.post@talk.nabble.com> <20070524160348.GA13048@aragorn>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: cable-87-78-194-224.netcologne.de
User-Agent: Thunderbird 2.0b2 (X11/20070411)
In-Reply-To: <20070524160348.GA13048@aragorn>
Sender: news <news@sea.gmane.org>
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: TPM chip and Grub bootloader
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
X-List-Received-Date: Fri, 25 May 2007 10:10:19 -0000

Robert Millan schrieb:
> On Thu, May 24, 2007 at 01:41:31AM -0700, karmo wrote:
>> hi
>> i want to program Grub to use the TPM chip to load certified Operating
>> System (like windows or redhat, it doesn't matter....but perhaps i will use
>> a redhat versione).
>> can you give me documents about how to do this?
> 
> Is that related to Digital Restriction Management?  (just curious)
The TPM trust chain has multiple uses, somewhat related to each other:
1. bind executables to a system state (as defined by a hash over BIOS 
image, boot loader, kernel, a set of drivers, ...)
2. bind the keystore in the TPM chip to that system state

As so often, it can be used for, and against the user. Binding certain 
data to a machine (eg. certificates) and making it non-trivial to get at 
them.
The bad side is that the system state lock means some kind of lock-in 
(read your encrypted data on two different systems on the same machine? 
well, they lead to different system states, so the keys you need aren't 
available).

it also didn't help in the early state of TPM, that some media industry 
chills "proposed" lots of "extensions" to the basic TPM model that would 
make a media player intrusion proof (right in front of the press that 
took their wet dreams at face value and part of the specs), and that 
some misleading and downright wrong papers by opponents (the infamous 
"tcpa faq") became popular.


Patrick Georgi



