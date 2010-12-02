Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PODpq-00015F-Rn
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2010 13:24:50 -0500
Received: from [140.186.70.92] (port=53359 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PODpl-00010l-DM
	for grub-devel@gnu.org; Thu, 02 Dec 2010 13:24:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1PODpk-0008Id-Cm
	for grub-devel@gnu.org; Thu, 02 Dec 2010 13:24:45 -0500
Received: from mail-yw0-f41.google.com ([209.85.213.41]:52546)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1PODpk-0008IK-AR
	for grub-devel@gnu.org; Thu, 02 Dec 2010 13:24:44 -0500
Received: by ywk9 with SMTP id 9so87935ywk.0
	for <grub-devel@gnu.org>; Thu, 02 Dec 2010 10:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=Q2/z4mS7garhDLS8bWR8qkOEj9Il3ynvgz+NDOqyrYw=;
	b=tlIsI3tr1rZ4bvXVjIMwaKywcz1B8EnCsyuhzdAUt615gJ2UdjJwy0A/g1Y18QD5Nn
	Tn2U0asVbw98lOEzYaY42/TR87so29TrLdSYvQiWv8i7XIg+gPTGUsN6nAW22uLpW761
	HYcgBlzoOqwA/IdGeql8+qYZOfy8OQhTkyctA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=j5/VvesvAvkPouaEI3S37oG8MBZ7youZKDtqxKCWk9VAsrSMGI3Gim+SI3oulKWVyP
	cCLBrFiH9iIeULMbK/cGobHRR3IaTrznhIiS1DZHWgsMfIdiFWNQ3XXiRwvWKo0upI9N
	dqoLIcQl4KT/fYeuIbXlgLonPcNKwIXLxUWK4=
Received: by 10.42.177.135 with SMTP id bi7mr140653icb.469.1291314281624; Thu,
	02 Dec 2010 10:24:41 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.240.137 with HTTP; Thu, 2 Dec 2010 10:24:21 -0800 (PST)
In-Reply-To: <AANLkTimy=6UqfWMnXHKK1DVNaxpEZU7CvMpneUHKor3e@mail.gmail.com>
References: <AANLkTimy=6UqfWMnXHKK1DVNaxpEZU7CvMpneUHKor3e@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Thu, 2 Dec 2010 23:54:21 +0530
Message-ID: <AANLkTikZ0WWJJHjx45wg3pbPKLqkxcpmBueUpEbw5QOG@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: ZFS imported into GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Dec 2010 18:24:48 -0000

What about other grub-extras?

Lua is under MIT license. Although I am not well versed in all these
licensing/legal issues, isn't MIT license compatible with GPL.

gPXE/Etherboot is under GPL2.

915resolution and ntldr-img (which is grub4dos functionality - right?)
are under GPL3 (COPYING files in the respective repos).

Many users and packagers don't know about the existence of
grub-extras, especially about lua and zfs. If there are no legal
issues there is no point in keeping them in separate repos. Regards.

Keshav

On Thu, Dec 2, 2010 at 16:54, Robert Millan <rmh@gnu.org> wrote:
> Hi,
>
> Following our new strategy with regard to Oracle code, we (GRUB
> maintainers) have decided to grant an exception to our usual policy and
> import ZFS code from grub-extras into official GRUB.
>
> Our usual policy is to require copyright assignment for all new code, so
> that FSF can use it to defend users' freedom in court. =C2=A0If that's no=
t
> possible, at least a disclaimer asserting authorship (i.e. that no
> copyright infringement has been committed). =C2=A0The purpose of this, as
> always, is ensuring that GRUB is a legally safe codebase.
>
> The ZFS code that has been imported into GRUB derives from the
> OpenSolaris version of GRUB Legacy. =C2=A0On one hand, this code was rele=
ased
> to the public under the terms of the GNU GPL. =C2=A0On the other, binary
> releases of Solaris included this modified GRUB, and as a result
> Oracle/Sun is bound by the GPL.
>
> We believe that these two factors give us very strong reassurance that:
>
> a) Oracle owns the copyright to this code
> and
> b) Oracle is licensing it under GPL
>
> and therefore it is completely safe to use this in GRUB.
>
> We're looking forward to this code import will foster collaboration on
> ZFS support for GRUB. =C2=A0Our understanding is that next version of
> Solaris will ship with GRUB 2, and so we expect the whole OpenSolaris
> ecosystem to do this move as well. =C2=A0We encourage downstream distribu=
tors
> to anticipate this by preparing their transition from the old, legacy
> version of GRUB (0.97) which is no longer supported by GRUB developers.
>
>
> Finally, a word about patents. =C2=A0Software patents are terribly harmfu=
l to
> free software, and to IT in general. =C2=A0We believe they should be
> abolished. =C2=A0However, until that happens, we need to take measures to
> protect our users. =C2=A0We recognize it is practically impossible for en=
d
> users to archieve a situation where they're completely safe from patent
> infringement (even if they pay so-called "patent taxes" to specific
> companies).
>
> However, we encourage our users to make careful choices when importing
> technology that is designed in an in-door development model (rather
> than in the community), because it's prone to be heavily patented.
>
> This is the reason why, when we (the GNU project) developed the GPL, we
> included certain provisions in it to ensure a patent holder can't
> benefit from the freedoms we gave them and at the same time use patents
> to undermine these freedoms for others.
>
> Thanks to this, and due to the fact that Oracle is bound to the terms
> of the GNU GPL when it comes to GRUB, we believe this renders patents
> covering ZFS basically harmless to GRUB users. =C2=A0If the patents
> covering GRUB are held by Oracle, they can't use them against GRUB
> users, and if they're held by other parties, the GPL provisions will
> prevent Oracle from paying a tax only for themselves, so if they will
> fight alongside the community instead of betraying it.
>
> Let this serve as yet another example on why so-called "permissive"
> licenses aren't always a guarantee that the code covered by them can be
> used freely. =C2=A0If you intend for your code to be free for all users,
> always use the latest version of the GPL.
>
> --
> Robert Millan
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

