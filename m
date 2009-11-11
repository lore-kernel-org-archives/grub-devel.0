Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8Hhi-00046d-7V
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 13:14:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8Hhf-00043T-OT
	for grub-devel@gnu.org; Wed, 11 Nov 2009 13:13:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8Hha-0003un-DU
	for grub-devel@gnu.org; Wed, 11 Nov 2009 13:13:59 -0500
Received: from [199.232.76.173] (port=33312 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8Hha-0003uJ-70
	for grub-devel@gnu.org; Wed, 11 Nov 2009 13:13:54 -0500
Received: from mail-yw0-f194.google.com ([209.85.211.194]:46611)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shaposhnik@gmail.com>) id 1N8HhZ-0000sM-Uo
	for grub-devel@gnu.org; Wed, 11 Nov 2009 13:13:54 -0500
Received: by ywh32 with SMTP id 32so1310383ywh.14
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 10:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=oDauPk84YraB9YdjF9A69mBH/PmIAzS1s27GSdkC5EE=;
	b=Ca+7e7qWQxC0bpI5fIn04HzT2vOQkq4oSbEYWu/KOTaP3cstDajwFAteGdbZ/uETx5
	lJTAuU25wZzHgfN/2WPWNnXQnQJNxsr/O/h8frjuLW9ccEcRwMoqBP2MSlJypiopSobZ
	5JlY4LLe5J6yyz/TOm8NpSr+YRifr7ffstmR8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=ahbxcwV5Lr7m7yem2HHNOOSq7JGtFb0Ptl5m0G2NQw50Ld9RLIqQGCVrUUzsl+mcRg
	OQFMoi4oJ9wSRC4s9JHYq4d45S0PeR/ObBeRBaCBirvN53s/54X6y8qb/3rNYu8IqbdV
	6Jx2X/N8Sslk2md0p0eE4FUt3lnOoxF3BKM3k=
MIME-Version: 1.0
Sender: shaposhnik@gmail.com
Received: by 10.150.127.18 with SMTP id z18mr3329191ybc.61.1257963232818; Wed, 
	11 Nov 2009 10:13:52 -0800 (PST)
In-Reply-To: <1257936106.2864.5.camel@fz.local>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<1257936106.2864.5.camel@fz.local>
Date: Wed, 11 Nov 2009 10:13:52 -0800
X-Google-Sender-Auth: 3379be2593ae5b36
Message-ID: <e763acc10911111013s3ce034bfucf3afaecf87a6af1@mail.gmail.com>
From: Roman Shaposhnik <roman@shaposhnik.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Roadmap for LUA support in GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 Nov 2009 18:14:00 -0000

Hi!

On Wed, Nov 11, 2009 at 2:41 AM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Dienstag, den 10.11.2009, 19:38 -0800 schrieb Roman Shaposhnik:
>> Browsing the archives of grub-devel reveals that Lua support was moved t=
o
>> grub-extras which makes me ask these two questions:
>> =A0 =A0 1. Was the decision to move Lua based exclusively on the licensi=
ng concerns?
>
> I don't think it was exclusively only decided because of the license,
> but this is the top reason for it.

I'd appreciated knowing non-licensing reasons as well.

On the licensing front, though, what was an actual issue there?
After all, Lua has a respectable FOSS license and I'm sure there's tons of
MIT-licensed software in Debian. What made Lua different?

>> =A0 =A0 2. Is there any hope of ever seeing GRUB v2 + Lua in major distr=
ibutions
>> =A0 =A0 =A0 =A0 once they start adopting GRUB v2 as a default boot loade=
r?
>
> Convince the major distributions that integrating lua in their builds is
> a good reason.

That, of course, always works -- but I was hoping to find out why maintaine=
rs
feel unconvinced ;-)

> lua.mod IIRC was 99K big and it was always included into the floppy
> rescue images.

99K doesn't seem to be a lot compared to other auxiliary modules I find
in /boot/grub on my Ubuntu.

To some extent, that's exactly the reason of my frustration -- saving 99K
on a partition full of all sorts of stuff hardly justifies withholding a us=
eful
feature. Don't take it the wrong way, though, this frustration is totally
misplaced on grub-devel, but to some extent had Lua module been part
of the core GRUB v2 I'm pretty sure distribution maintainers wouldn't have
thrown it out.

Thanks,
Roman.


