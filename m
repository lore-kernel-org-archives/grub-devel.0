Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N71wb-00085l-L1
	for mharc-grub-devel@gnu.org; Sun, 08 Nov 2009 02:12:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N71wY-00083f-Ua
	for grub-devel@gnu.org; Sun, 08 Nov 2009 02:12:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N71wU-0007zP-SI
	for grub-devel@gnu.org; Sun, 08 Nov 2009 02:12:10 -0500
Received: from [199.232.76.173] (port=60049 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N71wU-0007zC-N8
	for grub-devel@gnu.org; Sun, 08 Nov 2009 02:12:06 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:50582)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1N71wU-0003IJ-FV
	for grub-devel@gnu.org; Sun, 08 Nov 2009 02:12:06 -0500
Received: by yxe29 with SMTP id 29so2162571yxe.14
	for <grub-devel@gnu.org>; Sat, 07 Nov 2009 23:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=fLkjGfN6TjzootajT+J+CzMFRuG+DjwlHwHwtE/dMVw=;
	b=Zv4l2fuMdjSrVI2RZybaANoGu13Jv19UnvtEM1m8AhKdH9oSrAfpShzmEFvUU3wyqt
	fOz7uFiDcXrVnnnXikKMyspi3z/yrtXffe+7VevajhJEvoC/LXXGMMVvO4A9kplwk/Wf
	2PSaxBYdo7f/o1XhSFEBzhjWcKV/fXW6d5MzI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=P7hvgvI6IANaHG0cwdVGNs5CDexlOFVB1Y3jnBeFoo/gOmKoMg8go53YotqDRXXmiu
	dmF8ddbyLKxXIl3+WEmdMGU610v+1isD03rlJIOw1TX9S1who/xVSp2Mz5zZzz3YMnp1
	dDAKjPSFJbOPr9iYLVV+9aWhq5ru/XiBxDLm4=
Received: by 10.91.161.31 with SMTP id n31mr12228950ago.29.1257664325526;
	Sat, 07 Nov 2009 23:12:05 -0800 (PST)
Received: from shiva.selfip.org ([115.187.39.129])
	by mx.google.com with ESMTPS id 15sm752511yxh.22.2009.11.07.23.12.01
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 07 Nov 2009 23:12:03 -0800 (PST)
Date: Sun, 8 Nov 2009 12:34:14 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20091108123414.5f9b94fd@shiva.selfip.org>
In-Reply-To: <ca0f59980911020915s6fb7942dn81f7e7835ce1c2dc@mail.gmail.com>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
	<ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
	<20091028222531.6bb05d8f@shiva.selfip.org>
	<4AE8BD29.8010005@gmail.com>
	<20091031103245.516cfe87@shiva.selfip.org>
	<ca0f59980910302347k9b9cc37nbbade14b5a9148d6@mail.gmail.com>
	<4AEC0A31.3060501@gmail.com>
	<20091031172409.5c4c8b6b@shiva.selfip.org>
	<ca0f59980911020915s6fb7942dn81f7e7835ce1c2dc@mail.gmail.com>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.2; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Any tutorial to configure grub menu interface ?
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
X-List-Received-Date: Sun, 08 Nov 2009 07:12:11 -0000

On Tue, 3 Nov 2009 01:15:22 +0800
Bean <bean123ch@gmail.com> wrote:

> On Sat, Oct 31, 2009 at 7:54 PM, J. Bakshi <bakshi12@gmail.com> wrote:
> > On Sat, 31 Oct 2009 10:58:09 +0100
> > Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:
> >
> >> Bean wrote:
> >> > On Sat, Oct 31, 2009 at 1:02 PM, J. Bakshi <bakshi12@gmail.com>
> >> > wrote:
> >> >> On Wed, 28 Oct 2009 22:52:41 +0100
> >> >> Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:
> >> >>
> >> >>
> >> >>> J. Bakshi wrote:
> >> >>>
> >> >>>> On Wed, 28 Oct 2009 04:01:05 +0800
> >> >>>> Bean <bean123ch@gmail.com> wrote:
> >> >>>>
> >> >>>>
> >> >>>>
> >> >>>>> On Tue, Oct 27, 2009 at 10:41 PM, J. Bakshi
> >> >>>>> <bakshi12@gmail.com> wrote:
> >> >>>>>
> >> >>>>>
> >> >>>>>> I wonder if there is any tutorial to crate cool grub menu
> >> >>>>>> interface. Can we use the grub2 2009 summer project to get
> >> >>>>>> those fancy interfaces ?
> >> >>>>>>
> >> >>>>>>
> >> >>>>> Hi,
> >> >>>>>
> >> >>>>> There are actually two menu system. Colin has written a fancy
> >> >>>>> menu patch as part of gsoc project, you can still get the
> >> >>>>> code from http://grub.gibibit.com/, there are also some docs
> >> >>>>> there. It looks good, but a little slow, and some feature
> >> >>>>> like edit boot command hasn't been implemented.
> >> >>>>>
> >> >>>>> Recently, I have rewritten the menu system and it's almost
> >> >>>>> done by now. The project is hosted at
> >> >>>>> https://launchpad.net/burg, you can also follow this post in
> >> >>>>> ubuntu forum:
> >> >>>>>
> >> >>>>> http://ubuntuforums.org/showthread.php?t=3D1248647
> >> >>>>>
> >> >>>>> I plans to add some doc on menu config soon.
> >> >>>>>
> >> >>>>>
> >> >>>>>
> >> >>>> Hello Bean,
> >> >>>>
> >> >>>> It is nice to know about your project. I hope it can be in
> >> >>>> main line grub soon. Eagerly waiting for that and also for
> >> >>>> your doc.
> >> >>>>
> >> >>>>
> >> >>>>
> >> >>> Till now Bean ignored all our requests to work on merging these
> >> >>> changes in the mainline or experimental. Unless he
> >> >>> collaborates on merging there is nothing we can do.
> >> >>>
> >> >> Bean, may I request you merge your great work in mainline
> >> >> grub2 ? A Lot of grub2 users like me are really interested to
> >> >> try your great work in =A0grub2.
> >> >
> >> > Hi,
> >> >
> >> > It's not that I don't merge it to mainline, but parts of my
> >> > branch is not considered appropriate for grub2. So someone can
> >> > just pull my branch, review it and merge whatever part they want.
> >> >
> >> >
> >> Ok, then the next weekend I'll do the cherrypicking. This weekend I
> >> just have no time for it (I'm on regional ACM)
> >>
> >>
> >
> > so grub2 users, be ready to enjoy some really cool menu interfaces
> > with better control. Thanks a lot to you all developers to give us
> > such a great boot loader.
>=20
> Hi,
>=20
> I just write a document on configuration of the new menu system:
>=20
> https://help.ubuntu.com/community/Burg
>=20

Thanks a lot=20



