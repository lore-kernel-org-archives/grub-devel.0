Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSF2g-0003Ec-Cg
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 14:53:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSF2e-0003Ag-9K
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:53:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSF2Z-000369-De
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:53:51 -0400
Received: from [199.232.76.173] (port=44593 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSF2Z-00035v-9H
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:53:47 -0400
Received: from mail-fx0-f215.google.com ([209.85.220.215]:54929)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSF2Y-0003bF-Jr
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:53:46 -0400
Received: by fxm11 with SMTP id 11so616901fxm.42
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 11:53:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=UG4nr5M2xnqd6O4wUKbm0cxjwq3/tRo2AvzeJ5axf/U=;
	b=keQm5cGmj3fhb1nMeClhetjicrRhc3+kJ37E28JVLg2YkKkXf/wdkNKv7WQIlfJ60J
	vKLLKEjsN9z0UJjtuMqG7Ldo9gfGbM3oXsth0qWuxiRGh/WZp3MEgey5E0VtDApcYAlo
	jxxlNGpgMCEN63ni4rDrgm+NCP1cA38H5AxDk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BGVbrI0qHESn+NzgJWGdwskyPsMzJvQakmDOXHgBtnVgZr1eDntHlEmlhl845flfs3
	E5dyMV9OO0vrjKFyuM33lHcTNUBWhhD4HoIVmTlLjdieX6NiM/VwDJK0KsgJlsljgdiF
	YoEcNfe7i/Uv8jkwemCzFWtvUSv9USwdPSu34=
MIME-Version: 1.0
Received: by 10.204.117.65 with SMTP id p1mr2359793bkq.91.1247943224961; Sat, 
	18 Jul 2009 11:53:44 -0700 (PDT)
In-Reply-To: <20090718181532.GB8867@thorin>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
	<20090714175752.GC10523@thorin> <1247594966.26209.1.camel@mj>
	<ca0f59980907141117s55a4ba09v1776f34163387e4d@mail.gmail.com>
	<20090716152313.GA6771@thorin>
	<d7ead6de0907160910q49597440u7b2cb5aa243e4e2@mail.gmail.com>
	<20090718181532.GB8867@thorin>
Date: Sat, 18 Jul 2009 20:53:44 +0200
Message-ID: <d7ead6de0907181153j72ce2597m2a289d82db2b8d67@mail.gmail.com>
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
X-List-Received-Date: Sat, 18 Jul 2009 18:53:52 -0000

>> > In any case, this kind of changes need wider consensus, and including =
the
>> > maintainers in it.
>> The problem is that most comments are in the form "maybe I agree maybe
>> I don't". Such kind of discussions may never result in consensus.
>> Useful patches lying in bitrot somewhere on the list is unfortunately
>> something common. We need a better organisation and more dynamism if
>> we want project to advance. New maintainer can make these changes
>> happen. And generally I tend to accept a rule "absent person is wrong
>> and agrees". Not because I don't respect other people but just because
>> I don't see why project would eternally wait for someone to come by. I
>> think that main rules are Sane-o-cracy and Do-o-cracy: As long as
>> choice is sane and expandable doer decides
>
> I agree we need better organisation, but I don't think even more dynamism=
 is
> the answer. =A0Actually I think we've got _more_ dynamism than we can han=
dle
> (I don't think dynamism is bad, but we have to acknowledge our limits).
>
> Some people do lots of work, sometimes things we obviously want, and
> sometimes design changes that need careful review and analisys. =A0The
> problem is that our resources to do the latter are not a la par with the
> amount of contribution we receive.
I don't think that grub as a project isn't able to handle incoming
patches. I think that lack of organisation just wastes the effort.
Perhaps we could use some kind of core team approach. One example is
to designate N core team members and need a confirmation of floor
(N/2) core members for design changes and no oppositions and that at
least one weak passed after such consensus and a confirmation of one
core team member for ordinary patches or in case if author is in core
team and no further replies one weak that patch is laying on the list.
This way even if some core members are on vacation the system
continues to work
>
> What we have now is that often a single person comes up with an idea that
> changes GRUB in significant ways, it is proposed, and because we lack the
> resources to review it it's not reviewed, or only barely so. =A0Then the
> "absent person is wrong and agrees" rule prevails, change is merged, and
> we may later find that this is not really what we wanted.
>
> Marco's been in Catalonia this week. =A0Last thursday he came to Barcelon=
a and
> we had some talk about the situation with GRUB. =A0I can assure you that =
he's
> concerned about this. =A0He sees this "maintainer's not here so let's do =
what
> ever we want" approach as a problem, although it's pretty understandable
> given the situation (he acknoledges that as well).
>
If he'll be soonish available for discussion we should wait for him
and discuss this altogether.
> I think the "Unified" means it supports multiple filesystems, the Multibo=
ot
> standard, etc, allowing it to support a wide variety of OSes.
Exactly. And if patches have problems to get in we risk not to recieve
features the project merits and gets loads of forks (=3Dfragmentation
instead of unification) instead
> =A0But it's just
> a word anyway...
>
> IMO, branches are useful sometimes, because they make it easier to experi=
ment
> with new things without risk of breaking our core functionality.
>
Could we perhaps create a developement branch in svn to share code easier?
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


