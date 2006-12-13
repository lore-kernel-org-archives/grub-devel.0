Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuQ4c-0001ux-JA
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 04:06:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuQ4a-0001tb-MB
	for grub-devel@gnu.org; Wed, 13 Dec 2006 04:06:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuQ4Z-0001s7-Ct
	for grub-devel@gnu.org; Wed, 13 Dec 2006 04:06:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuQ4Z-0001rw-2y
	for grub-devel@gnu.org; Wed, 13 Dec 2006 04:06:43 -0500
Received: from [193.144.10.29] (helo=relay1.udl.es)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GuQ4Y-0003ax-EY
	for grub-devel@gnu.org; Wed, 13 Dec 2006 04:06:42 -0500
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay1.udl.es (8.13.7/8.13.7) with ESMTP id kBD96Qrx018139
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 10:06:31 +0100
Received: from [172.16.51.15] (PL-CAP015.udl.net [172.16.51.15])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id kBD8x4q10986
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 09:59:08 +0100 (MET)
Message-ID: <457FC0D7.2060806@raulete.net>
Date: Wed, 13 Dec 2006 09:59:03 +0100
From: adrian15 <adrian15@raulete.net>
User-Agent: Thunderbird 1.5.0.8 (X11/20061107)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <200612130008.kBD08fRl027411@dell01.dinaserver.com>
In-Reply-To: <200612130008.kBD08fRl027411@dell01.dinaserver.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-1.6
	(relay1.udl.es [10.69.4.19]); Wed, 13 Dec 2006 10:06:31 +0100 (CET)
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
X-List-Received-Date: Wed, 13 Dec 2006 09:06:45 -0000

> On Saturday 09 December 2006 01:17, Hollis Blanchard wrote:
>> > On Tue, 2006-12-05 at 20:46 +0100, Yoshinori K. Okuji wrote:
> As you know very well, GRUB Legacy follows the former. I decided to change it 
> to the latter in GRUB 2, as I don't have to care about compatibilities with 
> GRUB Legacy so much, and I learned that theoretical beauty is often just a 
> masturbation when coming to the user interfaces with experience.
 >
 > But which is more important in a long run: easy for existing users
> to migrate to GRUB 2, or easy for new comers to adapt GRUB 2? How difficult 
> is it that existing users know GRUB now follows the same rule as others? How 
> difficult is it that beginners study a rule different from others, so not 
> intuitive at all?

If Gnu/Linux it is as good as it seems the most of the people that are 
going to begin to use grub2 would be the ones that come from migrating 
from Windows.

For them their first hard disk (Who is going to have a zero-hard disk in 
the real world. It has no sense) is C:, but you could name it 1.
And when they partition their hard disk they suppose that the first cut 
it is the 1 not the 0.

I advise to use the hard disk from 1 and partition from 1 convention on 
grub2.

About your arguments... mine are: Grub2 users are not unix OS or its 
sysadmins but Windows ones. Grub2 should address to this kind of users 
in my opinnion.

Nevertheless sysadmins will learn (reading the manual) how to make grub 
work but normal users will complain because if it is not straightforward 
it is not worthy.


adrian15


