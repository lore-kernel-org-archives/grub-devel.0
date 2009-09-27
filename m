Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrkRr-0006Bq-TL
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 23:29:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrkRq-0006AN-IM
	for grub-devel@gnu.org; Sat, 26 Sep 2009 23:29:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrkRl-00065k-6X
	for grub-devel@gnu.org; Sat, 26 Sep 2009 23:29:17 -0400
Received: from [199.232.76.173] (port=40151 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrkRl-00065h-1K
	for grub-devel@gnu.org; Sat, 26 Sep 2009 23:29:13 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:44258)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bergwolf@gmail.com>) id 1MrkRk-0005AN-LH
	for grub-devel@gnu.org; Sat, 26 Sep 2009 23:29:12 -0400
Received: by pxi40 with SMTP id 40so4567507pxi.24
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 20:29:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=ZOzkrlcGveB0B43fNonHBYRkOzRXmsBVqX/+n4rTb4o=;
	b=YSsyyGHFa4+lwC6OApEgWdX8V8uVDxw/kCtggNwFy3TvYi9wyEPQevd6wJURMzINzX
	GCdPr5Av0dluR5J4bFMxb/LQlrpgkq38w5IqeaE52i3C47aA74rSdhx8Yi/Hw216DIFa
	OqG0GHS7xia/vFVktWfsNTHTxJHsHvu41iPUc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=mHMuhYDGfAlpJxgvwAxindi4DAk5M6LJy5RD+L3hHCgOaM/1Cwb/I5mcjDq6Y5IA36
	1SHCZ3lk/mNlfygMctA2GDywtVE4d8BVXEz2/N5Mjw6m738depvC7u7RD0+c/Rw23mwj
	IXx7Qu9XIQB/xxXw+LsXa5/QjpWheRRGg/dBg=
MIME-Version: 1.0
Received: by 10.114.250.4 with SMTP id x4mr2914733wah.113.1254022151109; Sat, 
	26 Sep 2009 20:29:11 -0700 (PDT)
In-Reply-To: <20090925150136.GQ13423@riva.ucam.org>
References: <4ABBC1F5.70808@redhat.com> <20090924202146.GA16412@thorin>
	<20090924223810.GA2638@brong.net> <20090925140951.GA6318@thorin>
	<20090925150136.GQ13423@riva.ucam.org>
Date: Sun, 27 Sep 2009 11:29:11 +0800
Message-ID: <6149e97b0909262029w30fe3adcq591515f0f2b156c4@mail.gmail.com>
From: Peng Tao <bergwolf@gmail.com>
To: Colin Watson <cjwatson@ubuntu.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Bron Gondwana <brong@fastmail.fm>, Ric Wheeler <rwheeler@redhat.com>,
	The development of BTRFS <linux-btrfs@vger.kernel.org>,
	Chris Mason <chris.mason@oracle.com>
Subject: Re: grub-0.97: btrfs multidevice support [PATCH]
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
X-List-Received-Date: Sun, 27 Sep 2009 03:29:18 -0000

On Fri, Sep 25, 2009 at 11:01 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Fri, Sep 25, 2009 at 04:09:51PM +0200, Robert Millan wrote:
>> On Fri, Sep 25, 2009 at 08:38:10AM +1000, Bron Gondwana wrote:
>> > On Thu, Sep 24, 2009 at 10:21:46PM +0200, Robert Millan wrote:
>> > > I'm sorry but GRUB Legacy is not maintained. =C2=A0At least not by u=
s; =C2=A0we've
>> > > deprecated it in favour of GRUB 2.
>> > >
>> > > It is also being abandoned by distributors, so I wouldn't recommend =
that you
>> > > put any effort in developing for it.
>> >
>> > You've been spouting this line for years, and yet my Ubuntu 10.4 machi=
ne
>> > uses, guess what, GRUB 1.
>
> I assume you typoed, since there's no such thing as Ubuntu 10.4 yet.
> When there is (well, 10.04 anyway), it will use GRUB 2 by default.
>
>> > Edward - please do continue to develop patches for GRUB 1 (the one tha=
t
>> > still actually works plenty well enough for lots of people) and ignore=
 the
>> > naysayers who are happy to throw out backwards compatibility.
>
> It would be great if somebody could take up Edward's work and port it to
> GRUB 2. If nobody else does then I'd be interested in doing so myself,
> although I will not be able to start for a month or two from now.
Is there any guild lines for porting GPLv2 code to GRUB2? I've looked
at the GRUB2 wiki but very few things are documented there
(http://grub.enbug.org/). I'd like to see what it would take to port
the patches. If I can afford it, I'd like to try.
>
>
> Robert is working hard on making GRUB 2 usable, and is just advising
> Edward that, right now, there is no upstream for GRUB Legacy who could
> either accept or usefully comment on his patch. It would of course be
> possible for some people (presumably mostly the distributors who rely on
> it) to get together and declare themselves the new upstream for GRUB
> Legacy, but most of the people who might be interested in such things
> seem to have either lost interest or thrown their weight behind GRUB 2
> upstream. Certainly this distributor right here is in the latter camp as
> it seems much more likely to produce a result that meets our needs in
> the end. (Plus, I think such a revitalised upstream would be a caretaker
> at best, and wouldn't really be able to effectively work on some of the
> major issues that have dogged distributors of GRUB Legacy for years
> without reinventing the wheel of GRUB 2.)
>
> This isn't naysaying those people who post patches for GRUB Legacy - but
> given the reality that nobody is maintaining GRUB Legacy upstream right
> now, which is better, to have your patch ignored or to receive a note
> saying that it's against an unmaintained target? I'd go for not being
> ignored any day.
>
> --
> Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [=
cjwatson@ubuntu.com]
> --
> To unsubscribe from this list: send the line "unsubscribe linux-btrfs" in
> the body of a message to majordomo@vger.kernel.org
> More majordomo info at =C2=A0http://vger.kernel.org/majordomo-info.html
>



--=20
Cheers,
Peng Tao
State Key Laboratory of Networking and Switching Technology
Beijing Univ. of Posts and Telecoms.


