Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XvPhk-0008NL-Pm
	for mharc-grub-devel@gnu.org; Mon, 01 Dec 2014 07:03:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44690)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XvPhh-0008Ly-6t
	for grub-devel@gnu.org; Mon, 01 Dec 2014 07:03:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XvPhg-0008Iz-6c
	for grub-devel@gnu.org; Mon, 01 Dec 2014 07:03:45 -0500
Received: from mail-yk0-x233.google.com ([2607:f8b0:4002:c07::233]:33080)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XvPhg-0008IJ-1s
	for grub-devel@gnu.org; Mon, 01 Dec 2014 07:03:44 -0500
Received: by mail-yk0-f179.google.com with SMTP id 19so4624262ykq.24
	for <grub-devel@gnu.org>; Mon, 01 Dec 2014 04:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:date:message-id:subject:from:to:content-type;
	bh=sxN2mzhpOQy2WLWAI+IV3XgwV7bCQ2MBo0ugEwdXvB0=;
	b=WeeNwrKyZwjID+jJFIJsg7ptj6T8ewg6/aBOtWWipQWM6Z6CnykndkTO9ZoUMt/SBT
	8CuhNkJskSvn9J3qpoEh66vIddVEwA2THnDBA2zRAw9kEtphdYJ2C+bzk5ANo1sQzlBc
	qTbYswvQecfJDAkRZ06YVKAcNTbDuqC4U+/w2Zdt7u7h7oC3CzM+60Kjn2RLXKKnXHbW
	zttHdvb9Huk1dMG4hvG8l8Joz1egIWpKb7XwR0YfilEJk9hW55LckNOZ9WJjZ72C1ZG+
	OejYp2eZD+T4xUt9JqrMj1pne2yZ9OUy161MyLWa59IHgqONI+m1zPht3gKuSSV4FC4q
	YxIQ==
MIME-Version: 1.0
X-Received: by 10.170.211.10 with SMTP id c10mr26135208ykf.40.1417435422063;
	Mon, 01 Dec 2014 04:03:42 -0800 (PST)
Sender: hellismyhouse@gmail.com
Received: by 10.170.54.78 with HTTP; Mon, 1 Dec 2014 04:03:42 -0800 (PST)
Date: Mon, 1 Dec 2014 13:03:42 +0100
X-Google-Sender-Auth: 5TsPcv7yrwtSzqUqnJraHi3jqkE
Message-ID: <CAODAU+rr5TW+Gomf9s2YVxCVa32wyoAGd+pzP3cTSj7wcfhAJQ@mail.gmail.com>
Subject: RE: Remotely choose a menu entry
From: Brugnara Daniele <daniele@brugnara.me>
To: Parmeshwr_Prasad@Dell.com, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a1139f69ad30292050926666c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::233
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
X-List-Received-Date: Mon, 01 Dec 2014 12:03:46 -0000

--001a1139f69ad30292050926666c
Content-Type: text/plain; charset=ISO-8859-1

You have simply misunderstood me. I'm trying to explain deeply :)

When grub starts, it asks for a choice, lets take this, as an example:

1) Linux
2) Linux (mem test ecc)
3) Windows 7
4) Windows Server 2000

I want grub to listen for an encrypted UDP packet that emulate an human
choice.

Continuing the example:

1) send a WOL to aa:bb:cc:dd:ee:ff
2) start an UDP loop to the same mac address, to start the 3rd grub menu'
choice (in this example, windows 7)
3) when grub receive that UDP packet, successfully decrypts it and it is
sure that this packet is trusted (rsa or what you want), selects that menu
choice
4) grub boots the selected item.

No files are passed in any way. I'm telling GRUB to boot a specific and
preconfigured entry.

In the UDP packet, I'm thinking to insert a grub command line. This is very
similar to pressing E when grub asks what to do at boot.

I'm not sure of why you have wrote about kernel files. I never wrote about
sending files because this should be done by a PXE or bootp but this is NOT
my goal.

Another very useful thing, should be that GRUB sends an encrypted UDP
packet with his menu configuration in order to do a reasonable choice from
a third party application.

Many thanks for your time.

Daniele.

--001a1139f69ad30292050926666c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">You have simply misunderstood me. I&#39;m trying to explai=
n deeply :)<div><br></div><div>When grub starts, it asks for a choice, lets=
 take this, as an example:</div><div><br></div><div>1) Linux</div><div>2) L=
inux (mem test ecc)</div><div>3) Windows 7</div><div>4) Windows Server 2000=
</div><div><br></div><div>I want grub to listen for an encrypted UDP packet=
 that emulate an human choice.</div><div><br></div><div>Continuing the exam=
ple:</div><div><br></div><div>1) send a WOL to aa:bb:cc:dd:ee:ff</div><div>=
2) start an UDP loop to the same mac address, to start the 3rd grub menu&#3=
9; choice (in this example, windows 7)</div><div>3) when grub receive that =
UDP packet, successfully decrypts it and it is sure that this packet is tru=
sted (rsa or what you want), selects that menu choice</div><div>4) grub boo=
ts the selected item.</div><div><br></div><div>No files are passed in any w=
ay. I&#39;m telling GRUB to boot a specific and preconfigured entry.=A0</di=
v><div><br></div><div>In the UDP packet, I&#39;m thinking to insert a grub =
command line. This is very similar to pressing E when grub asks what to do =
at boot.</div><div><br></div><div>I&#39;m not sure of why you have wrote ab=
out kernel files. I never wrote about sending files because this should be =
done by a PXE or bootp but this is NOT my goal.</div><div><br></div><div>An=
other very useful thing, should be that GRUB sends an encrypted UDP packet =
with his menu configuration in order to do a reasonable choice from a third=
 party application.</div><div><br></div><div>Many thanks for your time.</di=
v><div><br></div><div>Daniele.</div><div><br></div><div><br></div></div>

--001a1139f69ad30292050926666c--

