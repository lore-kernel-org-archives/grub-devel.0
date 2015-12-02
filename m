Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a475z-0005uw-5A
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2015 08:05:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58163)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a475t-0005ko-5s
	for grub-devel@gnu.org; Wed, 02 Dec 2015 08:05:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a475s-0006ZQ-3M
	for grub-devel@gnu.org; Wed, 02 Dec 2015 08:05:13 -0500
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:33475)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a475r-0006Yv-Rp
	for grub-devel@gnu.org; Wed, 02 Dec 2015 08:05:12 -0500
Received: by wmec201 with SMTP id c201so252197972wme.0
	for <grub-devel@gnu.org>; Wed, 02 Dec 2015 05:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=XI5v+rE46iBWt7ex+ssIQBN9wZJqGtLkYGxFPzMvF+M=;
	b=k6l6oJBHLVyE/wXvbBQIxm8VSmyuVmiyHca7Cypnf7kIbFIo9OCzVaUdsMqGizVZd+
	0lyrN99kK9wa84KLe959oeccB8QXz5iFrXBVYzSv64ztbgeYgWQuinKThyvI8ctUqXCE
	Zu+FvJAG4JzZeXSz9XF42GdnRBDoVd9fKQ5vVapAH25vd9u+48bbkuNDvRv8JU1AbYxB
	xSDZTFVJdeh4D7dFsOHcBbcXDhKY4R7zhCJ25eS/WjtnOTr9mzfMi42h+QxHsTCcvZyx
	pWbM/F/qEtbRTPzo8yKHkRaUYt3hH0PMTTJp+c5LHWki0K5mvBM8uo0xKXok1d8NKH36
	OuSg==
MIME-Version: 1.0
X-Received: by 10.28.126.197 with SMTP id z188mr5984682wmc.88.1449061511202;
	Wed, 02 Dec 2015 05:05:11 -0800 (PST)
Received: by 10.27.30.149 with HTTP; Wed, 2 Dec 2015 05:05:10 -0800 (PST)
Received: by 10.27.30.149 with HTTP; Wed, 2 Dec 2015 05:05:10 -0800 (PST)
In-Reply-To: <CAA91j0X8f5pcMwha3OmW4ca9gMY53PcuT7szHr088Jt2QKW_0A@mail.gmail.com>
References: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
	<CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
	<CAA0a8nUtS1TQBPpY2qaRfz3KmrwSFWZJDCWBCu9rAXn424E4oQ@mail.gmail.com>
	<563999B9.7020108@gmail.com>
	<CAKCeAn-6deosYohUDGnwR6JimC7YWhOzFJi=ovyJ=14GJn2QeA@mail.gmail.com>
	<CALrw=nFgzf9Ymbrm2S7LHy2R_2h+xP2X8pibc9CjGZ=VSnd+fw@mail.gmail.com>
	<5643845E.9060204@gmail.com>
	<CALrw=nHa3ZHLeeNd0FzYRAqFDLgD8_R0GQsspTnB-CFHjdDNMQ@mail.gmail.com>
	<CALrw=nE39PP7D1N-E=FceMdKy7K7Z=kfgG2Trcfjg-CQw6DP5A@mail.gmail.com>
	<5646B275.5040707@gmail.com> <56586384.1030504@gmail.com>
	<CALrw=nF5-e62xHQq7NByUUNsPi7iv4EqYc=qUF4VCf=4NJd8nw@mail.gmail.com>
	<565ABE97.5060109@gmail.com>
	<CALrw=nFBWQvSUmKXSLV5HSqtu1xQmbxsZgBk+mYXTgzVQk4aMA@mail.gmail.com>
	<CAA91j0X8f5pcMwha3OmW4ca9gMY53PcuT7szHr088Jt2QKW_0A@mail.gmail.com>
Date: Wed, 2 Dec 2015 14:05:10 +0100
Message-ID: <CAEaD8JMO4S5oti15hOSu=VyiWkgpLs7Jqfu05WW0-5cybnuVUw@mail.gmail.com>
Subject: Re: Grub get and set efi variables
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11419caaa20ee20525e9ec68
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Wed, 02 Dec 2015 13:05:17 -0000

--001a11419caaa20ee20525e9ec68
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 2 d=C3=A9c. 2015 2:01 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=
=A9crit :

>

> On Wed, Dec 2, 2015 at 3:53 PM, Ignat Korchagin <ignat@cloudflare.com>
wrote:

> > Let's add utf16 later then (if needed). I also noticed a typo in one

> > error string in my above patch (it was checking that command receives

> > one argument, but prints that two arguments expected), so here is the

> > updated one.

> >

>

> It is much more difficult to remove anything than to add it later.

> Unless we have use case right now, I'd skip it.

>

> > So, finally, should I remove the "raw" parser (as per Vladimir's

> > request). Personally, I would keep it. It might be useful to modify

> > the hexdump command, that it can dump the contents of a variable. Then

> > those pieces will fit together: storing raw value in the variable and

> > examining it with hexdump cmd.

> >

>

> hexdump does not support showing variable if that is what you mean. By

> the same logic, unless we have current use case we probably should not

> add it initially.

>

We don't even support storing non-utf8 in a variable. So please skip it

> _______________________________________________

> Grub-devel mailing list

> Grub-devel@gnu.org

> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11419caaa20ee20525e9ec68
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p></p><p>Le=C2=A02 d=C3=A9c. 2015 2:01 PM, &quot;Andrei Borzenkov&quot; &l=
t;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=
=A9crit=C2=A0:</p><p>&gt;</p><p>&gt; On Wed, Dec 2, 2015 at 3:53 PM, Ignat =
Korchagin &lt;<a href=3D"mailto:ignat@cloudflare.com">ignat@cloudflare.com<=
/a>&gt; wrote:</p><p>&gt; &gt; Let&#39;s add utf16 later then (if needed). =
I also noticed a typo in one</p><p>&gt; &gt; error string in my above patch=
 (it was checking that command receives</p><p>&gt; &gt; one argument, but p=
rints that two arguments expected), so here is the</p><p>&gt; &gt; updated =
one.</p><p>&gt; &gt;</p><p>&gt;</p><p>&gt; It is much more difficult to rem=
ove anything than to add it later.</p><p>&gt; Unless we have use case right=
 now, I&#39;d skip it.</p><p>&gt;</p><p>&gt; &gt; So, finally, should I rem=
ove the &quot;raw&quot; parser (as per Vladimir&#39;s</p><p>&gt; &gt; reque=
st). Personally, I would keep it. It might be useful to modify</p><p>&gt; &=
gt; the hexdump command, that it can dump the contents of a variable. Then<=
/p><p>&gt; &gt; those pieces will fit together: storing raw value in the va=
riable and</p><p>&gt; &gt; examining it with hexdump cmd.</p><p>&gt; &gt;</=
p><p>&gt;</p><p>&gt; hexdump does not support showing variable if that is w=
hat you mean. By</p><p>&gt; the same logic, unless we have current use case=
 we probably should not</p><p>&gt; add it initially.</p><p>&gt;</p><p>We do=
n&#39;t even support storing non-utf8 in a variable. So please skip it</p><=
p>&gt; _______________________________________________</p><p>&gt; Grub-deve=
l mailing list</p><p>&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@=
gnu.org</a></p><p>&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/gr=
ub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a></p>

--001a11419caaa20ee20525e9ec68--

