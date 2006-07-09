Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FzZLl-0000PR-6T
	for mharc-grub-devel@gnu.org; Sun, 09 Jul 2006 09:29:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FzZLi-0000Ny-9Q
	for grub-devel@gnu.org; Sun, 09 Jul 2006 09:29:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FzZLf-0000Nl-V1
	for grub-devel@gnu.org; Sun, 09 Jul 2006 09:29:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FzZLf-0000Ni-SZ
	for grub-devel@gnu.org; Sun, 09 Jul 2006 09:29:23 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FzZMX-00005t-Me
	for grub-devel@gnu.org; Sun, 09 Jul 2006 09:30:18 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 7565E3C9D65FC
	for <grub-devel@gnu.org>; Sun,  9 Jul 2006 17:20:55 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 508623C9D65FB
	for <grub-devel@gnu.org>; Sun,  9 Jul 2006 17:20:52 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 9 Jul 2006 15:29:17 +0200
User-Agent: KMail/1.8.2
References: <87wtarepr8.wl%jeroen@vrijschrift.org>
	<200607090311.33372.okuji@enbug.org>
	<87fyhbhtrt.wl%jeroen@vrijschrift.org>
In-Reply-To: <87fyhbhtrt.wl%jeroen@vrijschrift.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200607091529.18278.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.459206, version=0.17.2
Subject: Re: [PATCH] Set size of partition correctly in grub_disk_open()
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
X-List-Received-Date: Sun, 09 Jul 2006 13:29:26 -0000

On Sunday 09 July 2006 14:01, Jeroen Dekkers wrote:
> I don't see anything like that in the code when I grep for
> total_sectors. The only code that is using total_sectors as the size
> of the disk is the grub_disk_check_range(), but that function is also
> interested in whether the offset/size fits in the partition when
> reading from a partition. If total_sectors was the size of the
> partition, the two ifs in grub_disk_check_range() could be merged to
> just one if for both cases.

Probably the idea was only in my mind. There are so many things that are not 
implemented yet!

> Well, both users of total_sectors are assuming the semantics I'm
> proposing, which only reinforces my point that it's the more logical
> thing to do.

No. I don't think we can agree on this, since you don't see my point.

GRUB is based on an object-oriented design. In object-oriented programming, 
how attributes are stored is an implementation detail, so attributes should 
not be accessed directly from the outside. On the other hand, it is sometimes 
more convenient or just faster to access attributes directly. In this sense, 
the current code in GRUB is a mixture.

However, my wish is to enforce the object-oriented paradigm as much as 
possible. What should the disk structure store as information? Of course, 
about the disk itself. What should the partition structure as information? Of 
course, about the partition itself. What should total_sectors store? Of 
course, about the disk, since it is a part of the disk structure. Is it 
inconvenient? Then, define an accessor appropriately.

Your proposal simply breaks the rule of object-encapsulation in 
object-oriented programming, so I never agree with you about this.

BTW, that's why I recommend studying ruby to understand GRUB better. You can 
learn similar things with python, c++, php, etc., but there are very few 
languages with pure object-orientation. For example, python programmers tend 
to access attributes in an object directly from time to time, because the 
language is not very strict. In ruby, accessors are obligatory.

If you don't still agree with me, it's the end of the discussion.

Okuji


