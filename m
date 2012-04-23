Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMBks-0005ao-R9
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 01:24:06 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42353)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SMBkq-0005aQ-FR
	for grub-devel@gnu.org; Mon, 23 Apr 2012 01:24:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SMBko-0001Mp-Df
	for grub-devel@gnu.org; Mon, 23 Apr 2012 01:24:04 -0400
Received: from qmta04.emeryville.ca.mail.comcast.net ([76.96.30.40]:59162)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SMBko-0001Lx-4o
	for grub-devel@gnu.org; Mon, 23 Apr 2012 01:24:02 -0400
Received: from omta04.emeryville.ca.mail.comcast.net ([76.96.30.35])
	by qmta04.emeryville.ca.mail.comcast.net with comcast
	id 1HPh1j0050lTkoCA4HPy91; Mon, 23 Apr 2012 05:23:58 +0000
Received: from [192.168.1.145] ([24.9.202.143])
	by omta04.emeryville.ca.mail.comcast.net with comcast
	id 1HPw1j00e368SEo8QHPxL6; Mon, 23 Apr 2012 05:23:58 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1084)
Subject: Re: Some suggestions for improvements in GRUB
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAAHgbjqi-e2yKwu9UnarWi1rEnU4LXC7nkDgoghRjuWO8gB1oA@mail.gmail.com>
Date: Sun, 22 Apr 2012 23:23:56 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <C63F7EDB-9660-4EBA-92F0-DF940D8938B8@colorremedies.com>
References: <CAAHgbjqi-e2yKwu9UnarWi1rEnU4LXC7nkDgoghRjuWO8gB1oA@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1084)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.40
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
X-List-Received-Date: Mon, 23 Apr 2012 05:24:05 -0000


On Apr 22, 2012, at 12:49 PM, Karthik Krishna wrote:

> Hi there,
>=20
> I am an engineering student from India. I have been using Linux =
Distros for some time. With its varied uses i have come to like GRUB =
very much. But i wish to say that there are certain things that are not =
user friendly and needs a bit of change.
>=20
> First of all, if a drive is deleted or edited using any partition =
manager, GRUB does not know anything about it. And so in the ensuing =
part of booting, it shows a boot error. i have been seeing this as my =
friends keep coming to me to "FIX" their boot. The problem lies in =
GRUB's steep learning curve in the  fixing department. when the grub =
error screen comes up, one has to come up with a plan to go to the =
internet and see the required grub error codes and relevant data to fix =
it. Thereby restoring grubs working.  But the thing is you need an =
another PC/laptop with a working internet to see the codes or relevant =
data. i have been doing this for some time. i see that people who wish =
to use Linux have a hard time using it fully, especially when it comes =
to its boot-loader.
>=20
> The onset of boot-loader problems really bogs down the motivation to =
move forward.
>=20
> So I wish to develop GRUB a bit so that it may be easy to use even in =
the case of error handling. I just dont know where to start. I know =
assembly, a bit of c and c++. I have heard of nasm and used gcc. So how =
do i develop it? I wanted to make a code that automatically detects =
partitions and checks it with a library of partitions to see if it has =
been changed or not. So that way the user is given the freedom of not =
doing anything rather letting GRUB doing the work for the user. i can =
develop the code using a simple algorithm. i want to make grub more =
smarter when it comes to handling errors and freeing the user.


Brilliant.=20

I've been wondering if it's possible to get the existing grub-mkconfig =
script and os-prober code, etc. wrapped into a GRUB module, and have it =
dynamically create a grub.cfg at boot time. It would not need to write =
out a grub.cfg, but use it as a "master" cfg, while incorporating any =
located grub.cfg on-disk in a separate menu. That way, there's both.=20

But I agree, I know way way way way too much about GRUB to get reliable =
booting. mkconfig is leap years beyond the asylum of having to hand =
write menu.lst but even more automatic is better.

For UEFI systems, I think GRUB2 is way too complicated, IMO. "All" =
that's needed there is a way to make up for the fact so many UEFI =
implementations have no interface to choose the bootloader for other =
OS's. And a prettier menu, kinda like rEFIt (now rEFInd) or the way =
Apple does it, for basic mode UI would be so much of a better =
experience. Fine, have an advanced menu to get to for people who need a =
GRUB prompt, but I don't think most users need to be interacting with =
GRUB as much as they have been historically.


Chris Murphy=

