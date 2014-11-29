Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XuWYe-0007iO-CR
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2014 20:10:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51238)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XuWYW-0007iE-TP
	for grub-devel@gnu.org; Fri, 28 Nov 2014 20:10:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XuWYQ-0000Tc-Ny
	for grub-devel@gnu.org; Fri, 28 Nov 2014 20:10:36 -0500
Received: from mail-yh0-f52.google.com ([209.85.213.52]:53719)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hellismyhouse@gmail.com>) id 1XuWYQ-0000RK-Cb
	for grub-devel@gnu.org; Fri, 28 Nov 2014 20:10:30 -0500
Received: by mail-yh0-f52.google.com with SMTP id z6so3472304yhz.11
	for <grub-devel@gnu.org>; Fri, 28 Nov 2014 17:10:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=L2MfG3PN0ZX1sYsXAtRIb46kH6F4yT6MJaY8QgTtQ2Y=;
	b=BIdQczZaB8lFs4V53EBOC5VVZvvsB2AISTwK2WxnlxsHn0zUjdR63luPW3gV98lQjP
	OqD/liW0U1WXIrZLVHJzhHEPRDGPitszSn/4ol9OQZdRljCIAHikD1kephKdr1N1xQ2m
	H46qTFFcFfMIlD5xJNH+PmKBwwxDtU7/W7+Ji6V1LClUrzWEUGwq5dh4Y3ZPuACufZea
	GXP9umbfKOrIYWRyfryZCFmnVvv6VLUfuvUrWPAnZNNCKdZyqL78tFmxfpP66WyL59RZ
	9PjrEBrOq8qcgVch4SxUe3Lg1+ErspORrXDs1vMup+gTV0NwPwW9uAATNUztoG7jdin/
	yIYA==
X-Received: by 10.236.32.40 with SMTP id n28mr46697722yha.16.1417223429498;
	Fri, 28 Nov 2014 17:10:29 -0800 (PST)
MIME-Version: 1.0
From: Brugnara Daniele <daniele@brugnara.me>
Date: Sat, 29 Nov 2014 01:10:28 +0000
Message-ID: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
Subject: Remotely choose a menu entry
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c1b732152d1c0508f50b4e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.52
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
X-List-Received-Date: Sat, 29 Nov 2014 01:10:43 -0000

--001a11c1b732152d1c0508f50b4e
Content-Type: text/plain; charset=ISO-8859-1

Hi all.

I'm thinking about a system that boots with a wol packet. Who sends this
packet in 99% of cases, is far away from that computer and it could be
useful to boot into a different system instead of the default one. (please
keep in mind that changing the default option in grub is not a option for
this specific use case)

If a wol can be delivered successfully, an UDP packet containing simple
datas should be enough to achieve this.

Something like this:

- MAC: the destination device mac address
- choice: a number (can be empty)
- commandLine: a full commandline (a choice or this..)
- more? I don't know for now..

This option should be enabled in the grub.conf by the user.

What do you think about? Could this be useful? Am I missing something, like
a tool that does this automagically?

I've read about an eth-to-serial but it's not what I want.
PXE or bootp is not an option here. I don't want to manage another
server...

Thanks for your time.

Daniele.

--001a11c1b732152d1c0508f50b4e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi all.<div><br></div><div>I&#39;m thinking about a system that boots with =
a wol packet. Who sends this packet in 99% of cases, is far away from that =
computer and it could be useful to boot into a different system instead of =
the default one. (please keep in mind that changing the default option in g=
rub is not a option for this specific use case)</div><div><br></div><div>If=
 a wol can be delivered successfully, an UDP packet containing simple datas=
 should be enough to achieve this.</div><div><br></div><div>Something like =
this:</div><div><br></div><div>- MAC: the destination device mac address</d=
iv><div>- choice: a number (can be empty)</div><div>- commandLine: a full c=
ommandline (a choice or this..)</div><div>- more? I don&#39;t know for now.=
.</div><div><br></div><div>This option should be enabled in the grub.conf b=
y the user.</div><div><br></div><div>What do you think about? Could this be=
 useful? Am I missing something, like a tool that does this automagically?<=
/div><div><br></div><div>I&#39;ve read about an eth-to-serial but it&#39;s =
not what I want.</div><div>PXE or bootp is not an option here. I don&#39;t =
want to manage another server...=A0</div><div><br></div><div>Thanks for you=
r time.</div><div><br></div><div>Daniele.</div><div><br></div>

--001a11c1b732152d1c0508f50b4e--

