Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zt7uS-0002sm-U0
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2015 00:44:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45077)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1Zt7uQ-0002se-Ig
	for grub-devel@gnu.org; Mon, 02 Nov 2015 00:43:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1Zt7uP-0005Wu-Js
	for grub-devel@gnu.org; Mon, 02 Nov 2015 00:43:58 -0500
Received: from mail-ob0-x236.google.com ([2607:f8b0:4003:c01::236]:36831)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1Zt7uP-0005Wp-Ea
	for grub-devel@gnu.org; Mon, 02 Nov 2015 00:43:57 -0500
Received: by obdgf3 with SMTP id gf3so22891309obd.3
	for <grub-devel@gnu.org>; Sun, 01 Nov 2015 21:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=oT+fKmphFSRdWBjGH3rw9hC4+9oec+bxgNQt5QntDlA=;
	b=KHGVp/hmvJYTAuemP3AVIKkZdK3cw17B4XaJDHy8NM6QJDSkl2CrfoJUreVzdJhC6v
	gu9WVGtEGcxYH8vtJ0zQ6VK1DZ3cFgKbglz3o45woeE9H9U5pT8eKniqvX+eRyJ1N/Wn
	O3/Fw6u5eEZ6wr8fou79xMYvePqXAv0uN5qir8uIssqE/HHI1WHw1k345CgmptIL1n/S
	bbrReS9sIQcdGIjoJufg0Pii9JqVm+5tEDdf0kYrH6Wul/4V9ZNdZasg8FrYmS1QbwdD
	h9yYywrtDVyYBu8H4IkEw0covH1t9l4PsnAlD4ISTqQYy+WYQJ0M7pEQs5myXj2cvzD1
	IS7w==
X-Received: by 10.182.16.226 with SMTP id j2mr13583626obd.4.1446443036879;
	Sun, 01 Nov 2015 21:43:56 -0800 (PST)
MIME-Version: 1.0
Received: by 10.76.76.225 with HTTP; Sun, 1 Nov 2015 21:43:17 -0800 (PST)
In-Reply-To: <CAG1y0sddEbXK8Tund9zNonL0j7rsX-Xg5szR=S9z3cjCrryJZg@mail.gmail.com>
References: <e9fe91b3173a384d2fbfd6d3e99dbaf9@localhost>
	<CAG1y0sddEbXK8Tund9zNonL0j7rsX-Xg5szR=S9z3cjCrryJZg@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Mon, 2 Nov 2015 05:43:17 +0000
Message-ID: <CAHh2SOS9zxtk=i1oGCa3X_D=MDxA44mGUsJ2VGH35uEukmeRMQ@mail.gmail.com>
Subject: Re: Exercise: Booting from a LiveUSB ISO and contents on /dev/sda6
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Nov 2015 05:43:59 -0000

On Mon, Nov 2, 2015 at 3:56 AM, Fajar A. Nugraha <list@fajar.net> wrote:
> IIRC in the past there was a requirement where the loopfile needed to be
> unfragmented? Can't remember the details though.

No such requirement exists for grub's loopback command. That was only
needed for forks of grub legacy that used "map --hook".

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

