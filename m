Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GupHI-00026Y-7J
	for mharc-grub-devel@gnu.org; Thu, 14 Dec 2006 07:01:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GupHG-00024o-A1
	for grub-devel@gnu.org; Thu, 14 Dec 2006 07:01:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GupHE-000230-Nk
	for grub-devel@gnu.org; Thu, 14 Dec 2006 07:01:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GupHE-00022u-KU
	for grub-devel@gnu.org; Thu, 14 Dec 2006 07:01:28 -0500
Received: from [194.109.24.22] (helo=smtp-vbr2.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GupHD-0001W8-Vd
	for grub-devel@gnu.org; Thu, 14 Dec 2006 07:01:28 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id kBEC1Qpc039426
	for <grub-devel@gnu.org>; Thu, 14 Dec 2006 13:01:27 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200612132236.kBDMaCNX019752@dell01.dinaserver.com>
	<458122F7.1040102@raulete.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 14 Dec 2006 13:12:41 +0100
In-Reply-To: <458122F7.1040102@raulete.net> (adrian15@raulete.net's message of
	"Thu, 14 Dec 2006 11:09:59 +0100")
Message-ID: <87irge7k1y.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: disk vs partition numbering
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
X-List-Received-Date: Thu, 14 Dec 2006 12:01:30 -0000

adrian15 <adrian15@raulete.net> writes:

>> On Wednesday 13 December 2006 09:59, adrian15 wrote:
>>> > For them their first hard disk (Who is going to have a zero-hard disk in
>>> > the real world. It has no sense) is C:, but you could name it 1.
>>> > And when they partition their hard disk they suppose that the first cut
>>> > it is the 1 not the 0.
>>
>> And you could name it 0.
>
> This is in computing world... but if you go to a building you go to
> the ground floor or to the 1st floor but you not do go to the 0th
> floor!

Another thing about computing world is that not everything is logical,
you don't have to deal with bits and bytes only, but also with
people.  Many operating systems start counting disks with 1.

You could argue other operating systems do other things and you will
be right.  But a decision has to be taken, which is what Okuji did.

[...]

>> But you are comparing apples with oranges here. What Windows does is
>> to count only partitions for hard disks and count only disk for
>> floppy disks and CD/DVD drives. C: is not a disk. It is a partition
>> that Windows can recognize as a primary partition. D: is a second
>> partition, regardless of whether it is in the same disk as C: or in
>> next disk, or in next next disk. So you cannot compare GRUB's scheme
>> with Windows' simply.
>
> Yes. You're right. So.. please compare the building floors scheme
> (what everyone understands) with hard disks and partitions.

It has nothing to do with floors, but it does have something to do
with counting.  No one starts counting with 0.  Except when you count
partitions, of course. ;-)

--
Marco



