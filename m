Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5AUg-0003VW-9c
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2011 01:32:30 -0400
Received: from [140.186.70.92] (port=56465 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q55la-0000fO-Lu
	for grub-devel@gnu.org; Wed, 30 Mar 2011 20:29:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bugzilla@colorremedies.com>) id 1Q55lY-0003w3-DA
	for grub-devel@gnu.org; Wed, 30 Mar 2011 20:29:38 -0400
Received: from qmta04.westchester.pa.mail.comcast.net ([76.96.62.40]:39010)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bugzilla@colorremedies.com>) id 1Q55lY-0003vm-8t
	for grub-devel@gnu.org; Wed, 30 Mar 2011 20:29:36 -0400
Received: from omta23.westchester.pa.mail.comcast.net ([76.96.62.74])
	by qmta04.westchester.pa.mail.comcast.net with comcast
	id RcUg1g0041c6gX854cVaZz; Thu, 31 Mar 2011 00:29:34 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.119.66])
	by omta23.westchester.pa.mail.comcast.net with comcast
	id RcVY1g00B1S2VG83jcVZ1K; Thu, 31 Mar 2011 00:29:34 +0000
From: Chris Murphy <bugzilla@colorremedies.com>
Content-Type: multipart/alternative; boundary=Apple-Mail-20--1045859680
Date: Wed, 30 Mar 2011 18:29:31 -0600
Message-Id: <797D65C0-7105-4988-B773-6EFB49E57B26@colorremedies.com>
To: grub-devel@gnu.org,
 help-grub@gnu.org
Mime-Version: 1.0 (Apple Message framework v1082.1)
X-Mailer: Apple Mail (2.1082.1)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.62.40
X-Mailman-Approved-At: Thu, 31 Mar 2011 01:32:26 -0400
Cc: 
Subject: Testing On Macbook on enbug.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 31 Mar 2011 00:29:39 -0000


--Apple-Mail-20--1045859680
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

re: http://grub.enbug.org/TestingOnMacbook
I am wondering who the author of this page is, and if it's possible to =
get a more clear step by step of how a Macbook Pro 4,1 =96 one of the =
testing configurations on that page =96 was configured to successfully =
boot Linux in EFI native mode. So far I have been unable to reproduce it =
based on the information provided on that page, and have found no other =
guides or resources indicating it's possible.

See Ben Skaggs take on this "I think you'll find the binary driver will =
also fail in this case with "NVRM: failed to copy vbios to system =
memory". Unless there's some other magic way of retrieving the VBIOS =
image on these machines, there's not a lot we can do."
https://bugzilla.redhat.com/show_bug.cgi?id=3D493754#c12

An advantage of GRUB2 here is the ability to use loadbios. But I have =
not been successful at getting this to work as described.


Also see:
http://bugzilla.redhat.com/show_bug.cgi?id=3D691609
Basically this problem blocks Live CD's from natively EFI booting a =
large class of EFI supporting hardware. But even if it's not possible to =
get this to work with Live CD, it would be nice if a clear step by step =
were documented with best practice to get this working after a e.g. text =
only installation (under EFI native booting) were performed.


Chris Murphy=

--Apple-Mail-20--1045859680
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=windows-1252

<html><body style=3D"word-wrap: break-word; -webkit-nbsp-mode: space; =
-webkit-line-break: after-white-space; "><pre class=3D"bz_comment_text" =
id=3D"comment_text_13">re: <a =
href=3D"http://grub.enbug.org/TestingOnMacbook">http://grub.enbug.org/Test=
ingOnMacbook</a></pre><div>I am wondering who the author of this page =
is, and if it's possible to get a more clear step by step of how a =
Macbook Pro 4,1 <span class=3D"Apple-style-span" style=3D"font-size: =
11px; ">=96</span> one of the testing configurations on that page =96 =
was configured to successfully boot Linux in EFI native mode. So far I =
have been unable to reproduce it based on the information provided on =
that page, and have found no other guides or resources indicating it's =
possible.</div><div><br></div><div>See Ben Skaggs take on this "<span =
class=3D"Apple-style-span" style=3D"font-family: monospace; white-space: =
pre; ">I think you'll find the binary driver will also fail in this case =
with "NVRM: </span><span class=3D"Apple-style-span" style=3D"font-family: =
monospace; white-space: pre; ">failed to copy vbios to system memory". =
</span><span class=3D"Apple-style-span" style=3D"font-family: monospace; =
white-space: pre; ">Unless there's some other magic way of retrieving =
the VBIOS image on these </span><span class=3D"Apple-style-span" =
style=3D"font-family: monospace; white-space: pre; ">machines, there's =
not a lot we can do."</span></div><div><a =
href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D493754#c12">https://=
bugzilla.redhat.com/show_bug.cgi?id=3D493754#c12</a></div><div><br></div><=
div>An advantage of GRUB2 here is the ability to use loadbios. But I =
have not been successful at getting this to work as =
described.</div><div><br></div><div><br></div><div>Also =
see:</div><div><div><a =
href=3D"http://bugzilla.redhat.com/show_bug.cgi?id=3D691609">http://bugzil=
la.redhat.com/show_bug.cgi?id=3D691609</a></div></div><div>Basically =
this problem blocks Live CD's from natively EFI booting a large class of =
EFI supporting hardware. But even if it's not possible to get this to =
work with Live CD, it would be nice if a clear step by step were =
documented with best practice to get this working after a e.g. text only =
installation (under EFI native booting) were =
performed.</div><div><br></div><div><br></div><div>Chris =
Murphy</div></body></html>=

--Apple-Mail-20--1045859680--

