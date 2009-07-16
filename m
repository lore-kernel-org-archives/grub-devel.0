Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRTXv-0002sH-Pu
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 12:10:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRTXt-0002qm-4m
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:10:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRTXn-0002mY-I4
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:10:55 -0400
Received: from [199.232.76.173] (port=40941 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRTXn-0002mH-A0
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:10:51 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:34717)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRTXn-0004Il-1L
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:10:51 -0400
Received: by ewy17 with SMTP id 17so101480ewy.42
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 09:10:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=JvMb/V2z+oG4DwuTCVem+wSD33sWYk3t41cWU/R5090=;
	b=OjISK3UCT12qsYnvucuM7n6CQlUdDInplKPNPOLzkzdbXbhKfVSW0T0l908P2sKKn9
	P+aBrEG6O99jqkeIRsF9eDn/Exl71uYbg0MQvpnG+KdtCtgniRCF6z9rcivr2HbOtsSu
	MEJgAc5Ma4mdwicKnkBT7w3p0JsDeCJBjYcQ8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=FIqN4P5lzgKAaG50lVmJgN7q/JTSUJnoV1BvL96a/m+gjLTopgbhGG7nrH3jDqHj1M
	2+vF7begA+1Q+AQeUWmeP9rWnQmTgxahmnMgij8oRqCsjQDdcMSaNPvhtEtPQeRlnfBz
	dj0ED5N27diFBsqRJrm2T3zaeESukXK34Ny1Q=
MIME-Version: 1.0
Received: by 10.210.110.5 with SMTP id i5mr9674023ebc.58.1247760648446; Thu, 
	16 Jul 2009 09:10:48 -0700 (PDT)
In-Reply-To: <20090716152313.GA6771@thorin>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
	<20090714175752.GC10523@thorin> <1247594966.26209.1.camel@mj>
	<ca0f59980907141117s55a4ba09v1776f34163387e4d@mail.gmail.com>
	<20090716152313.GA6771@thorin>
Date: Thu, 16 Jul 2009 18:10:48 +0200
Message-ID: <d7ead6de0907160910q49597440u7b2cb5aa243e4e2@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: please stop this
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
X-List-Received-Date: Thu, 16 Jul 2009 16:10:57 -0000

On Thu, Jul 16, 2009 at 5:23 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Jul 15, 2009 at 02:17:39AM +0800, Bean wrote:
>> On Wed, Jul 15, 2009 at 2:09 AM, Pavel Roskin<proski@gnu.org> wrote:
>> > On Tue, 2009-07-14 at 19:57 +0200, Robert Millan wrote:
>> >
>> >> I agree that we have a problem due to lack of leadership, but this is=
 not
>> >> acceptable. =A0Marco is busy right now (traveling), so please put thi=
s on hold
>> >> untill he's back, then we can discuss it.
>> >
>> > I agree that we should not rush with such changes. =A0However, publish=
ing
>> > patches for discussion and testing is a good thing and should not be
>> > discouraged.
>>
>> Hi,
>>
>> Yeah, I don't mean to push it. In fact, I've created a git repository
>> for my temporary work
>>
>> http://repo.or.cz/w/grub2/bean.git
>
> Hi,
>
> Usually, I only go through the trouble of implementing things when it's
> clear they will be merged in some form. =A0But I understand it's not
> the same for everyone. =A0So if I missunderstood, please accept my apolog=
y.
In some cases actually implementing something is needed to know
whether it will give an advantage
>
> In any case, this kind of changes need wider consensus, and including the
> maintainers in it.
The problem is that most comments are in the form "maybe I agree maybe
I don't". Such kind of discussions may never result in consensus.
Useful patches lying in bitrot somewhere on the list is unfortunately
something common. We need a better organisation and more dynamism if
we want project to advance. New maintainer can make these changes
happen. And generally I tend to accept a rule "absent person is wrong
and agrees". Not because I don't respect other people but just because
I don't see why project would eternally wait for someone to come by. I
think that main rules are Sane-o-cracy and Do-o-cracy: As long as
choice is sane and expandable doer decides
> =A0And in general, I think we should hold off from big
> restructuring at this time. =A0Using branches is a good idea IMHO (be it
> "someone's branch" or "pupa2" or whatever).
Having too many branches per developer may prevent GRUB from being
GRand and Unified.
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


