Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S5esZ-0001Ky-40
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2012 10:03:43 -0500
Received: from eggs.gnu.org ([208.118.235.92]:55920)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Andreas.Vogel@anvo-it.de>) id 1S5esW-0001Jn-E4
	for grub-devel@gnu.org; Thu, 08 Mar 2012 10:03:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Andreas.Vogel@anvo-it.de>) id 1S5esL-0002Mf-Ou
	for grub-devel@gnu.org; Thu, 08 Mar 2012 10:03:40 -0500
Received: from wp191.webpack.hosteurope.de ([80.237.132.198]:32853)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Andreas.Vogel@anvo-it.de>) id 1S5esL-0002MW-Gl
	for grub-devel@gnu.org; Thu, 08 Mar 2012 10:03:29 -0500
Received: from p4fc26eb5.dip.t-dialin.net ([79.194.110.181]
	helo=neptun.omega.ssw.de); authenticated
	by wp191.webpack.hosteurope.de running ExIM with esmtpsa
	(TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	id 1S5esG-000181-9E; Thu, 08 Mar 2012 16:03:24 +0100
Received: from localhost (localhost [127.0.0.1])
	by neptun.omega.ssw.de (Postfix) with ESMTP id 833B9E180A8;
	Thu,  8 Mar 2012 16:03:23 +0100 (CET)
X-Virus-Scanned: amavisd-new at omega.ssw.de
Received: from neptun.omega.ssw.de ([127.0.0.1])
	by localhost (neptun.omega.ssw.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id bz-MWa9tMQj1; Thu,  8 Mar 2012 16:03:10 +0100 (CET)
Received: from [192.168.2.43] (p640.fritz.box [192.168.2.43])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	by neptun.omega.ssw.de (Postfix) with ESMTP id 3E49CE180A7;
	Thu,  8 Mar 2012 16:03:10 +0100 (CET)
Message-ID: <4F58CA35.2060506@anvo-it.de>
Date: Thu, 08 Mar 2012 16:03:17 +0100
From: Andreas Vogel <Andreas.Vogel@anvo-it.de>
User-Agent: Mozilla/5.0 (Windows NT 5.1;
	rv:10.0.2) Gecko/20120216 Thunderbird/10.0.2
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: [BUG] GRUBs option parsing needs fixing
References: <4F541349.7070704@anvo-it.de> <4F541723.6030105@gmail.com>
	<4F54A094.1000000@anvo-it.de> <4F54B78B.9010707@gmail.com>
	<4F54DF19.7000804@anvo-it.de> <4F58B03E.2050908@anvo-it.de>
	<4F58BEE8.3050006@gmail.com> <4F58C2E7.6080000@gmail.com>
In-Reply-To: <4F58C2E7.6080000@gmail.com>
X-Enigmail-Version: 1.3.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-bounce-key: webpack.hosteurope.de; andreas.vogel@anvo-it.de; 1331219009;
	5e72e34f; 
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 80.237.132.198
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 08 Mar 2012 15:03:41 -0000


Am 08.03.2012 15:32, schrieb Vladimir '=CF=86-coder/phcoder' Serbinenko:
> On 08.03.2012 15:15, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> On 08.03.2012 14:12, Andreas Vogel wrote:
>>> Hi all,
>>>
>>> I start a new thread with this mail in order to have a thread on its
>>> own
>>> for this subject.
>> Please don't CC Colin Watson (or me for that matter) for everything,
>> it's bad tone.
I just used Reply-All in my mail program, so please excuse me and I
really hope that i didn't offend anyone, it was not by purpose.

>>> In another thread we've already had some discussion about GRUBs optio=
n
>>> parsing. I wanna summarize and describe here about the issue.
>>>
>>> Right now I see 2 problems with GRUBs argument parsing:
>>>
>>> 1) GRUBs argument parsing is not POSIX compliant.
>> We don't follow POSIX.
But you were telling that you follow GNU, right? And regarding this
subject GNU follows POSIX, qed.



