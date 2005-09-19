Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EHV9F-0005dV-Mw
	for mharc-grub-devel@gnu.org; Mon, 19 Sep 2005 19:34:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EHV9A-0005bE-9e
	for grub-devel@gnu.org; Mon, 19 Sep 2005 19:34:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EHV98-0005Zt-Jz
	for grub-devel@gnu.org; Mon, 19 Sep 2005 19:34:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EHV5p-0004Sz-AS
	for grub-devel@gnu.org; Mon, 19 Sep 2005 19:30:37 -0400
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EHUkp-0000Rw-Pc
	for grub-devel@gnu.org; Mon, 19 Sep 2005 19:08:56 -0400
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 6E2E170077
	for <grub-devel@gnu.org>; Tue, 20 Sep 2005 02:08:52 +0300 (EEST)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 13704-10 for <grub-devel@gnu.org>;
	Tue, 20 Sep 2005 02:08:52 +0300 (EEST)
Received: from [157.24.102.107] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 269FD7005B
	for <grub-devel@gnu.org>; Tue, 20 Sep 2005 02:08:51 +0300 (EEST)
Message-ID: <432F4599.3020108@nic.fi>
Date: Tue, 20 Sep 2005 02:11:21 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 1.0+ (Windows/20050809)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42FF3097.7030904@nic.fi>
	<200508190248.38363.okuji@enbug.org>	<432DD623.8050907@nic.fi>
	<200509192100.37584.okuji@enbug.org>
In-Reply-To: <200509192100.37584.okuji@enbug.org>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=ISO-8859-1
X-Virus-Scanned: by lut.fi
Content-Transfer-Encoding: quoted-printable
Subject: Re: vesafb terminal for testing.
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
X-List-Received-Date: Mon, 19 Sep 2005 23:34:06 -0000

Yoshinori K. Okuji wrote:
> On Sunday 18 September 2005 11:03 pm, Vesa J=E4=E4skel=E4inen wrote:
>> Sorry it took a bit longer to check those out, but after returning fro=
m
>> my vacation it took some time to get back to normal day life.
>=20
> Presumably you didn't sleep enough in your airplain...

For the first flight I tried... and for the returning flight I didn't
even try :|... A bit too small space for me :( Total travel time for a
day was something like 23 hours. But that was compensated in a couple of
days, it was the other stuff that has been keeping me away.

>> Also there was small semantic change in grub_vbe_probe, now if user
>> provides info_block parameter, it will always call VESA BIOS to get
>> information even though this would be cached in second run. I have no
>> problem with this, but out of curiosity, was there some reason for thi=
s
>> change?
>=20
> As I wrote in ChangeLog, you cannot reuse the information block over mu=
ltiple=20
> BIOS calls, because that region resides at a BIOS data area, and it is=20
> overwritten in next call. In fact, vbeinfo didn't show correct modes, u=
ntil I=20
> fixed it.

Perhaps you mixed this with vbeinfo code itself? Because in
grub_vbe_probe (in video/i386/pc/vbe.c) there has been grub_memcpy to
copy this information from scratch to local static variable
(controller_info) and then if caller provided non NULL pointer, it would
also be copied to caller's variable. And as this information is now
copied in static variable controller_info it can be used and cached for
later usage.

For me vbeinfo has always showed correct information, but if something
uses scratch area while walking that mode list it could give some nice
side effects. So making copy of those modes doesn't hurt. Perhaps this
should be hidden and be generalized a bit.

Let me think this a day or two (hopely not weeks) and I try to make a
some kind of draft how to implement this gfx stuff more nicely. I'll try
to take account ideas that have been posted to this list while making
that draft.

> But, according to Subdino, vbetest does not run twice correctly. So the=
re must=20
> be still something I looked over.

That is a bit odd I might say. Do you have any more details about this
problem? What exactly is wrong? Is there any way to reproduce this?

I will look at the code later on and see if I could spot something that
could be related to this.

Thanks,
Vesa J=E4=E4skel=E4inen


