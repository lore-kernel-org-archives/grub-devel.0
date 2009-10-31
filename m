Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N47kI-0005qq-Kg
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 02:47:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N47kG-0005pM-6X
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:47:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N47kB-0005ok-Km
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:47:27 -0400
Received: from [199.232.76.173] (port=36571 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N47kB-0005oc-Gq
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:47:23 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55493)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1N47kA-0000P0-RD
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:47:23 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N47k9-0006iw-Gg
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:47:21 -0400
Received: by pzk30 with SMTP id 30so2444846pzk.24
	for <grub-devel@gnu.org>; Fri, 30 Oct 2009 23:47:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=yROPBoxBl5MmYRZ3xBtFv8CfXZkU9DN5juMQQdSHP8w=;
	b=LAKs3NmwyQWNs+uoFpouI8HtsSIUdmS4K5XQNNVkQuwhNOz9JVJFw074RlUiQNNQM2
	z+ss5/CTDfRQpc/JM2M1oJd2ByVwETpWqGdq/CpoaMB44UCmb3lapidvquLUJY/rzck0
	jirpp2Iz673J2OQTTTXoWcMYALClFDITDO9PY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xydNqhTvKS0KdrKQE0toPE4Igs50qCjGhs5TGCVDB7IXwEAr6IFbhOzurstBpdjYw8
	RhiZBDl44X6qG3F2XoxgjGHh6/Syi13Sx3l01Cn7lcw01W89Z/4BwNgsMldaOKvNQLf6
	hz5Kzx+ozuFMrjSimV6z8MxYB8P0LJD3txtvA=
MIME-Version: 1.0
Received: by 10.140.157.13 with SMTP id f13mr110298rve.149.1256971639621; Fri, 
	30 Oct 2009 23:47:19 -0700 (PDT)
In-Reply-To: <20091031103245.516cfe87@shiva.selfip.org>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
	<ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
	<20091028222531.6bb05d8f@shiva.selfip.org>
	<4AE8BD29.8010005@gmail.com>
	<20091031103245.516cfe87@shiva.selfip.org>
Date: Sat, 31 Oct 2009 14:47:19 +0800
Message-ID: <ca0f59980910302347k9b9cc37nbbade14b5a9148d6@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Sat, 31 Oct 2009 06:47:28 -0000

On Sat, Oct 31, 2009 at 1:02 PM, J. Bakshi <bakshi12@gmail.com> wrote:
> On Wed, 28 Oct 2009 22:52:41 +0100
> Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:
>
>> J. Bakshi wrote:
>> > On Wed, 28 Oct 2009 04:01:05 +0800
>> > Bean <bean123ch@gmail.com> wrote:
>> >
>> >
>> >> On Tue, Oct 27, 2009 at 10:41 PM, J. Bakshi <bakshi12@gmail.com>
>> >> wrote:
>> >>
>> >>> I wonder if there is any tutorial to crate cool grub menu
>> >>> interface. Can we use the grub2 2009 summer project to get those
>> >>> fancy interfaces ?
>> >>>
>> >> Hi,
>> >>
>> >> There are actually two menu system. Colin has written a fancy menu
>> >> patch as part of gsoc project, you can still get the code from
>> >> http://grub.gibibit.com/, there are also some docs there. It looks
>> >> good, but a little slow, and some feature like edit boot command
>> >> hasn't been implemented.
>> >>
>> >> Recently, I have rewritten the menu system and it's almost done by
>> >> now. The project is hosted at https://launchpad.net/burg, you can
>> >> also follow this post in ubuntu forum:
>> >>
>> >> http://ubuntuforums.org/showthread.php?t=3D1248647
>> >>
>> >> I plans to add some doc on menu config soon.
>> >>
>> >>
>> >
>> > Hello Bean,
>> >
>> > It is nice to know about your project. I hope it can be in main
>> > line grub soon. Eagerly waiting for that and also for your doc.
>> >
>> >
>> Till now Bean ignored all our requests to work on merging these
>> changes in the mainline or experimental. Unless he collaborates on
>> merging there is nothing we can do.
>
> Bean, may I request you merge your great work in mainline grub2 ? A Lot o=
f grub2 users like me are really interested to try your great work in =A0gr=
ub2.

Hi,

It's not that I don't merge it to mainline, but parts of my branch is
not considered appropriate for grub2. So someone can just pull my
branch, review it and merge whatever part they want.

--=20
Bean

My repository: https://launchpad.net/burg


