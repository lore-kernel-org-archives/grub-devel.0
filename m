Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI4ec-0001jv-2o
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 11:10:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI4ea-0001it-4r
	for grub-devel@gnu.org; Thu, 24 Jan 2008 11:10:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI4eX-0001iE-J9
	for grub-devel@gnu.org; Thu, 24 Jan 2008 11:10:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI4eX-0001iB-Dn
	for grub-devel@gnu.org; Thu, 24 Jan 2008 11:10:09 -0500
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JI4eX-000570-E9
	for grub-devel@gnu.org; Thu, 24 Jan 2008 11:10:09 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0OGA7s5054074
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 17:10:08 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080123183004.GA19087@via.ecp.fr>
	<ca0f59980801240754x2c2eb506tb3db77c6430892cb@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 24 Jan 2008 17:11:27 +0100
In-Reply-To: <ca0f59980801240754x2c2eb506tb3db77c6430892cb@mail.gmail.com>
	(bean123ch@gmail.com's message of "Thu, 24 Jan 2008 23:54:17 +0800")
Message-ID: <87myqv430w.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Incomplete file listing with reiserfs partition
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
X-List-Received-Date: Thu, 24 Jan 2008 16:10:12 -0000

Bean <bean123ch@gmail.com> writes:

> On Jan 24, 2008 2:30 AM, Antoine Cellerier <dionoea+grub@via.ecp.fr> wrote:
>> Hello,
>>
>> I've been trying to use grub2 with a reiserfs partition and noticed that
>> it couldn't find all my files and folders. nyu and marco_g on IRC
>> suggested that I send a small test case. So here it comes.
>>
>> The attached disk-image.bz2 file is a 100 MB reiserfs partition with
>> folders 1, 2, 3, etc up to 199. When listing the folders in grub-emu
>> using ls (hd1)/ it only lists folders up to 163.
>>
>>   grub> ls (hd1)/164
>>   error: file not found
>>
>> Thanks for your help,
>>
>> (Looks like the first version of the email with the attached diskimage
>> didn't make it, so here it is:
>> http://people.videolan.org/~dionoea/disk-image.bz2 . It's only 57KB
>> compressed)
>
> i can see the problem here. grub_reiserfs_iterate_dir only enum items
> in a block. when the items span over a block, the rest will be lost.

Are you able to fix this?  This is one of the most important missing
features.

--
Marco



