Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N50VG-0007Bu-8i
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 12:15:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N50V9-0007AL-Uw
	for grub-devel@gnu.org; Mon, 02 Nov 2009 12:15:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N50V4-00078F-68
	for grub-devel@gnu.org; Mon, 02 Nov 2009 12:15:31 -0500
Received: from [199.232.76.173] (port=47848 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N50V2-00077m-DK
	for grub-devel@gnu.org; Mon, 02 Nov 2009 12:15:24 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:41307)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N50V1-0004Ul-AK
	for grub-devel@gnu.org; Mon, 02 Nov 2009 12:15:23 -0500
Received: by mail-pw0-f47.google.com with SMTP id 10so2061370pwj.26
	for <grub-devel@gnu.org>; Mon, 02 Nov 2009 09:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=VG5JKKOelSE7h4tktCnJlGpaKL5bybiOyr0ZxFIg6MY=;
	b=kTf3KNc/70cjyzIXBfw0g9gOQdMSEBdPqADeiQWOgEULm77JA+BMlREbVaOYeC1+Tw
	Rdk1uUmZQ4t0LTYCwbWoijZD7o0syuPRDzE9hfGegCNRa5VUjnGu8PTCRjXx8WTu6psr
	RDnX11Jmd8gpA4loe9Y/DqrW4ivxK/kscac+0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=L5VOSBKXqZNO9Es5uajZ6YCdk1AIFR8TMei60OdTiVvMSCr3YbcwYmVBC4HctepkKl
	xgMp+0zgkWNUPlgWsFuCfdsONTdZajFWcFbOEfB1jF7kkibfZTlvEybbPoK3awdRUd6d
	XsZWSJnFyUa44xItYSNmRk+NaMFgwAmgWQ7UQ=
MIME-Version: 1.0
Received: by 10.140.187.8 with SMTP id k8mr345198rvf.98.1257182122980; Mon, 02 
	Nov 2009 09:15:22 -0800 (PST)
In-Reply-To: <20091031172409.5c4c8b6b@shiva.selfip.org>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
	<ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
	<20091028222531.6bb05d8f@shiva.selfip.org>
	<4AE8BD29.8010005@gmail.com>
	<20091031103245.516cfe87@shiva.selfip.org>
	<ca0f59980910302347k9b9cc37nbbade14b5a9148d6@mail.gmail.com>
	<4AEC0A31.3060501@gmail.com>
	<20091031172409.5c4c8b6b@shiva.selfip.org>
Date: Tue, 3 Nov 2009 01:15:22 +0800
Message-ID: <ca0f59980911020915s6fb7942dn81f7e7835ce1c2dc@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 02 Nov 2009 17:15:32 -0000

On Sat, Oct 31, 2009 at 7:54 PM, J. Bakshi <bakshi12@gmail.com> wrote:
> On Sat, 31 Oct 2009 10:58:09 +0100
> Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:
>
>> Bean wrote:
>> > On Sat, Oct 31, 2009 at 1:02 PM, J. Bakshi <bakshi12@gmail.com>
>> > wrote:
>> >> On Wed, 28 Oct 2009 22:52:41 +0100
>> >> Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:
>> >>
>> >>
>> >>> J. Bakshi wrote:
>> >>>
>> >>>> On Wed, 28 Oct 2009 04:01:05 +0800
>> >>>> Bean <bean123ch@gmail.com> wrote:
>> >>>>
>> >>>>
>> >>>>
>> >>>>> On Tue, Oct 27, 2009 at 10:41 PM, J. Bakshi <bakshi12@gmail.com>
>> >>>>> wrote:
>> >>>>>
>> >>>>>
>> >>>>>> I wonder if there is any tutorial to crate cool grub menu
>> >>>>>> interface. Can we use the grub2 2009 summer project to get
>> >>>>>> those fancy interfaces ?
>> >>>>>>
>> >>>>>>
>> >>>>> Hi,
>> >>>>>
>> >>>>> There are actually two menu system. Colin has written a fancy
>> >>>>> menu patch as part of gsoc project, you can still get the code
>> >>>>> from http://grub.gibibit.com/, there are also some docs there.
>> >>>>> It looks good, but a little slow, and some feature like edit
>> >>>>> boot command hasn't been implemented.
>> >>>>>
>> >>>>> Recently, I have rewritten the menu system and it's almost done
>> >>>>> by now. The project is hosted at https://launchpad.net/burg,
>> >>>>> you can also follow this post in ubuntu forum:
>> >>>>>
>> >>>>> http://ubuntuforums.org/showthread.php?t=3D1248647
>> >>>>>
>> >>>>> I plans to add some doc on menu config soon.
>> >>>>>
>> >>>>>
>> >>>>>
>> >>>> Hello Bean,
>> >>>>
>> >>>> It is nice to know about your project. I hope it can be in main
>> >>>> line grub soon. Eagerly waiting for that and also for your doc.
>> >>>>
>> >>>>
>> >>>>
>> >>> Till now Bean ignored all our requests to work on merging these
>> >>> changes in the mainline or experimental. Unless he collaborates on
>> >>> merging there is nothing we can do.
>> >>>
>> >> Bean, may I request you merge your great work in mainline grub2 ?
>> >> A Lot of grub2 users like me are really interested to try your
>> >> great work in =A0grub2.
>> >
>> > Hi,
>> >
>> > It's not that I don't merge it to mainline, but parts of my branch
>> > is not considered appropriate for grub2. So someone can just pull my
>> > branch, review it and merge whatever part they want.
>> >
>> >
>> Ok, then the next weekend I'll do the cherrypicking. This weekend I
>> just have no time for it (I'm on regional ACM)
>>
>>
>
> so grub2 users, be ready to enjoy some really cool menu interfaces with b=
etter control. Thanks a lot to you all developers to give us such a great b=
oot loader.

Hi,

I just write a document on configuration of the new menu system:

https://help.ubuntu.com/community/Burg

--=20
Bean

My repository: https://launchpad.net/burg


