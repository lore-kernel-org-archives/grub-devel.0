Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuTN6-0005Gj-8A
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 07:38:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuTN4-0005G5-TY
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:38:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuTN2-0005FU-Dt
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:38:01 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuTN2-0005FR-AI
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:38:00 -0500
Received: from [194.109.24.30] (helo=smtp-vbr10.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuTN1-0004MS-RJ
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:38:00 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr10.xs4all.nl (8.13.8/8.13.8) with ESMTP id kBDCbvlI033435
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 13:37:58 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <457303C0.6090701@inf.tu-dresden.de>
	<200612031925.30257.okuji@enbug.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 13 Dec 2006 13:49:10 +0100
In-Reply-To: <200612031925.30257.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 3 Dec 2006 19:25:29 +0100")
Message-ID: <87zm9syn95.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: EFI-dualbooting OSX and Linux on iMac with T7400-CPU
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
X-List-Received-Date: Wed, 13 Dec 2006 12:38:03 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Sunday 03 December 2006 18:05, Eeri Kask wrote:
>> After creating 4 partitions with MacOSX installation CD (and installing
>> OSX) I installed Gentoo 2006.1 x86_64 onto the 4th partition (i.e.
>> /dev/sda5; in OSX invisible FAT32 partition counts as /dev/sda1).
>> Now I am kindly looking for help in making linux EFI-bootable using grub2.
>
> Oh, great. :)
>
>> Grub comes and gives lots of errors:
>>
>> (line 2-2)
>> syntax error
>> Incorrect command
>> ...
>> (line 12-12)
>> Press any key to continue...
>
> Hmm.. I think you need to put the open braces in the same line as "menuentry" 
> commands.

This is a bug, I will write it down somewhere...  We need a real BTS
soon. :-)

--
Marco



