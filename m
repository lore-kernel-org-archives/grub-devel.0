Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CKHDC-0005Sf-Rq
	for mharc-grub-devel@gnu.org; Wed, 20 Oct 2004 10:13:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CKHD9-0005QO-Mt
	for grub-devel@gnu.org; Wed, 20 Oct 2004 10:13:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CKHD7-0005PS-Rm
	for grub-devel@gnu.org; Wed, 20 Oct 2004 10:13:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CKHD7-0005Ox-GJ
	for grub-devel@gnu.org; Wed, 20 Oct 2004 10:13:05 -0400
Received: from [207.217.120.149] (helo=asmtp-a063f33.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CKH52-00014S-KI
	for grub-devel@gnu.org; Wed, 20 Oct 2004 10:04:44 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f33.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1CKH51-0000I7-UC
	for grub-devel@gnu.org; Wed, 20 Oct 2004 07:04:44 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87zn2hrcj3.fsf@marco.marco-g.com>
References: <BA753978-223D-11D9-AB55-000A95A0560C@penguinppc.org>
	<87zn2hrcj3.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <FCC87996-22A0-11D9-AB55-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 20 Oct 2004 09:04:41 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79c3b21d0c460738d7a557f75d438eaa47350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: device syntax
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
X-List-Received-Date: Wed, 20 Oct 2004 14:13:08 -0000

On Oct 20, 2004, at 3:58 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> I was thinking about how GRUB specifies device paths using
>> "(device,partition)/path" syntax. That's a problem because Open
>> Firmware device paths can contain commas. The legal character list is
>> the alphanumerics plus ", . _ + -". My Mac's video card is named
>> "ATY,Rage128y", and I'm pretty sure I've seen disks with commas in
>> their names.
>
> Does this problem occur for disks as well in practice?

On my briQ, the hda devalias is "/pci@FF500000/isa@6/ide@i1f0/disk@0,0".

-Hollis



