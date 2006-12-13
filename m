Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GubJU-0001TM-3Y
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 16:06:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GubJR-0001S0-Rb
	for grub-devel@gnu.org; Wed, 13 Dec 2006 16:06:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GubJP-0001QP-BN
	for grub-devel@gnu.org; Wed, 13 Dec 2006 16:06:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GubJP-0001QH-78
	for grub-devel@gnu.org; Wed, 13 Dec 2006 16:06:47 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GubJO-0004xx-QV
	for grub-devel@gnu.org; Wed, 13 Dec 2006 16:06:47 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 9BA363CD0BB20
	for <grub-devel@gnu.org>; Thu, 14 Dec 2006 01:04:21 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 695203CD0BB18
	for <grub-devel@gnu.org>; Thu, 14 Dec 2006 01:04:21 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 13 Dec 2006 22:06:45 +0100
User-Agent: KMail/1.8.2
References: <200612130008.kBD08fRl027411@dell01.dinaserver.com>
	<457FC0D7.2060806@raulete.net>
In-Reply-To: <457FC0D7.2060806@raulete.net>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200612132206.45216.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.496730, version=0.17.2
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
X-List-Received-Date: Wed, 13 Dec 2006 21:06:50 -0000

On Wednesday 13 December 2006 09:59, adrian15 wrote:
> For them their first hard disk (Who is going to have a zero-hard disk in
> the real world. It has no sense) is C:, but you could name it 1.
> And when they partition their hard disk they suppose that the first cut
> it is the 1 not the 0.

And you could name it 0.

> About your arguments... mine are: Grub2 users are not unix OS or its
> sysadmins but Windows ones. Grub2 should address to this kind of users
> in my opinnion.

Hmm... I don't agree that most users are Windows users. AFAIK, most Windows 
users stick to the default selector (ntldr), and does not try to see how GRUB 
works at all.

But you are comparing apples with oranges here. What Windows does is to count 
only partitions for hard disks and count only disk for floppy disks and 
CD/DVD drives. C: is not a disk. It is a partition that Windows can recognize 
as a primary partition. D: is a second partition, regardless of whether it is 
in the same disk as C: or in next disk, or in next next disk. So you cannot 
compare GRUB's scheme with Windows' simply.

Personally, I think it is really unfortunate that the way of Windows is of no 
use. Really no use. If Windows were not that crap, everybody else could 
follow the same way, and everybody would be quite happy.

Okuji


