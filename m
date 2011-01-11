Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PcSbZ-0003jp-Vi
	for mharc-grub-devel@gnu.org; Mon, 10 Jan 2011 20:00:58 -0500
Received: from [140.186.70.92] (port=51680 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PcSbW-0003jP-OL
	for grub-devel@gnu.org; Mon, 10 Jan 2011 20:00:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mttza1@gmail.com>) id 1PcSbV-0008Kr-Ls
	for grub-devel@gnu.org; Mon, 10 Jan 2011 20:00:54 -0500
Received: from mail-qw0-f41.google.com ([209.85.216.41]:55081)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mttza1@gmail.com>) id 1PcSbV-0008Kk-Ie
	for grub-devel@gnu.org; Mon, 10 Jan 2011 20:00:53 -0500
Received: by qwa26 with SMTP id 26so19889777qwa.0
	for <grub-devel@gnu.org>; Mon, 10 Jan 2011 17:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=8f4kLHFI711oGt7gQaSZWtoXv9L8o/eDedDD50DX6eE=;
	b=K2FeHQZhhGEWlKYX5fls1ojMRoaxkHvq6hfPF7o+bHb/HJsikEf5Wi2h7kfgB4mgMG
	KjgE1v+/dzdMOn3nFxsRGwgBWYJLQnjtKcgt2uQDYRp8ZkYgj3Lexjf0s/RcKaiFCwgr
	vDTf8Yp0B1HDHHlflGxPi0tGx1Ddr3CBkZa5k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=D1wzjV9PNVuhZYnDN9HtC1FxZUgdkMuDY/2Kli3yW/s7jjFSBroMwDAWTxDoA1QHdn
	pY+jla+equCeRWQKY2QgnEg8lXGBbPdXGe8/LoilvVVjmX6MxjFzXYjNxL9d7NgWh4Qb
	1vwH2MeBsw3T4u6u0qvnpGQmOy+iWtsdGtGcs=
MIME-Version: 1.0
Received: by 10.224.2.79 with SMTP id 15mr27730859qai.177.1294707652373; Mon,
	10 Jan 2011 17:00:52 -0800 (PST)
Received: by 10.220.168.200 with HTTP; Mon, 10 Jan 2011 17:00:52 -0800 (PST)
Date: Tue, 11 Jan 2011 01:00:52 +0000
Message-ID: <AANLkTinPjNVd4nvJL1zw1X2cUKJm0ZR+oF4z84Y9M24a@mail.gmail.com>
From: Matt Sturgeon <mttza1@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0015175ca98ab52cbe0499879df5
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Example theme mentioned in manual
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
X-List-Received-Date: Tue, 11 Jan 2011 01:00:55 -0000

--0015175ca98ab52cbe0499879df5
Content-Type: text/plain; charset=ISO-8859-1

Hi,
I was looking atthe GRUB Manual (1.99) trying to work out how to install a
theme, and I noticed in the first section of chapter 6 a
"docs/example_theme" mentioned which I cannot find anyware. Ive looked in
Bazaar repos, and downstream (Ubuntu) source/binary packages (I couldnt find
the upstream source for 1.99).


So, this could be a bug - example_theme not packaged - or it could be
another - incorrect referance in manual.


Also is there no official GRUB Theme? If I had an example_theme I'd be happy
to develop an official theme.

--0015175ca98ab52cbe0499879df5
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>Hi,<br>
I was looking atthe GRUB Manual (1.99) trying to work out how to install a =
theme, and I noticed in the first section of chapter 6 a &quot;docs/example=
_theme&quot; mentioned which I cannot find anyware. Ive looked in Bazaar re=
pos, and downstream (Ubuntu) source/binary packages (I couldnt find the ups=
tream source for 1.99).</p>
<p><br></p><p>So, this could be a bug - example_theme not packaged - or it =
could be another - incorrect referance in manual.</p><p><br></p><p>Also is =
there no official GRUB Theme? If I had an example_theme I&#39;d be happy to=
 develop an official theme.<br>
</p>

--0015175ca98ab52cbe0499879df5--

