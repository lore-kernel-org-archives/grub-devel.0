Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1adPTu-00067U-NH
	for mharc-grub-devel@gnu.org; Tue, 08 Mar 2016 16:47:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45366)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1adPTq-00066r-Fv
	for grub-devel@gnu.org; Tue, 08 Mar 2016 16:47:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1adPTm-0000Ax-BA
	for grub-devel@gnu.org; Tue, 08 Mar 2016 16:47:50 -0500
Received: from mx1.redhat.com ([209.132.183.28]:55825)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1adPTm-00009z-1K
	for grub-devel@gnu.org; Tue, 08 Mar 2016 16:47:46 -0500
Received: from int-mx09.intmail.prod.int.phx2.redhat.com
	(int-mx09.intmail.prod.int.phx2.redhat.com [10.5.11.22])
	by mx1.redhat.com (Postfix) with ESMTPS id 84131C00DE10;
	Tue,  8 Mar 2016 21:47:44 +0000 (UTC)
Received: from redhat.com ([10.3.112.5])
	by int-mx09.intmail.prod.int.phx2.redhat.com (8.14.4/8.14.4) with ESMTP
	id u28LldVV002609
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=NO); Tue, 8 Mar 2016 16:47:42 -0500
Date: Tue, 8 Mar 2016 16:47:39 -0500
From: Peter Jones <pjones@redhat.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
Message-ID: <20160308214738.GA31913@redhat.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com> <56DF127C.10305@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <56DF127C.10305@gmail.com>
User-Agent: Mutt/1.5.24 (2015-08-30)
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.22
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.132.183.28
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	Colin Watson <cjwatson@debian.org>,
	The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 08 Mar 2016 21:47:52 -0000

On Tue, Mar 08, 2016 at 08:57:16PM +0300, Andrei Borzenkov wrote:
> 07.03.2016 22:00, Peter Jones =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> ...
> >=20
> >>> And these are hardware specific.  They're not critical, in the sens=
e
> >>> that I can keep carrying them if you have any problems and we can w=
ork
> >>> it out for the /next/ release.
> >>>
> >>> beee9fc Add vlan-tag support on IBM PPC machines
> >>
> >> Yes, openSUSE (and I think SUSE) also carries variant of this patch.=
 We
> >> probably need to revisit it.
> >>
>=20
> It looks like there are quite a lot of different patches floating
> around. We have one in next branch; I just sent some cleanup against
> this code and would be interested in review. I would also appreciate if
> we all could settle on a single version, hopefully what we (will) have
> in next.

Okay.

>> >>> 1f1a695 Make "exit" take a return code.
> >>>
> >>
> >> What about
> >> https://lists.gnu.org/archive/html/grub-devel/2016-01/msg00049.html =
and
> >> followup?
> >=20
> > Well, that's a good question.  The code in this patch is sort of a
> > middle ground there - it makes GRUB_EFI_LOAD_ERROR the default, and
> > makes "exit" and "exit N" both work.  So if you do "exit 0", you get =
no
> > fallback to the next item, but "exit" alone, "exit N" for any N but 0=
,
> > and all the failure paths in the C code all wind up showing the next
> > menu item.
> >=20
> > I can make it another command if you like, but it seems like a pretty
> > natural semantic for exit to have.  So the issue is that it won't do
> > anything on a bunch of platforms other than what they're already doin=
g.
> > Is that a big deal?  We have plenty of commands that perform a level =
of
> > functionality based on the underlying support.
> >=20
>=20
> As long as EFI is the only platform that has notion of "returning to
> menu" what is the value of code bloat for other platforms? We'd need
> then invent exit codes or options etc and it really is not worth it, at
> least now.

I guess that's a fair point, but I still think the semantics of "the
command to exit with an exit code isn't exit" is pretty weird.  Would
you have an objection to two implementations with some #ifdef things
going on to determine which you get at build time, to avoid the bloat on
other platforms?

> >>> e0bb91a Fix bzr's ignore artificats in .gitignore
> >=20
> > Did you accidentally skip this one?
> >
>=20
> Not really but it is a lot of churn in something I do not really care
> about :) Could you split it in two - alpha sorting and actual changes,
> this makes it easier to see what is changed.

Okay, will do.

> >>> ecaecc9 Add some __unused__ where gcc 5.x is more picky about it.
> >>
> >> How this can become unused?
> >>
> >>>  grub_gettext_env_write_lang (struct grub_env_var *var
> >>>   			     __attribute__ ((unused)), const char *val)
> >>>   {
> >>>  -  grub_err_t err;
> >>>  +  grub_err_t __attribute__((__unused__)) err;
> >>>     err =3D grub_gettext_init_ext (&main_context, val, grub_env_get=
 ("locale_dir"),
> >>>   			       grub_env_get ("prefix"));
> >>>     if (err)
> >>
> >> And in normal, entry is used. So more detailed explanation how eithe=
r of
> >> them become unused is needed (and BTW it is compiled with gcc 5.x on
> >> openSUSE and apparently without errors).
> >=20
> > Yep, you're right - sorry about that, the last one should have been
> > stripped out - it's the artifact of another patch that's not really
> > upstreamable in its current form.  The whole first file looks valid t=
o
> > me, though?=20
>=20
> Huh? The about quote is from the first file. How can "err" be unused if
> it is assigned and checked on the next line?

Okay, clearly I got confused there because the other file /was/ the
problem I described.  But the same actually applies to this one as well,
so I'm going to move it out of this branch as well.  Basically I've got
some UI patches I'm carrying from our desktop team that accomplish what
they wanted to visually, but they're not really very good patches, which
is why I didn't push those.  One of them removes the error printing
between initializing locale_dir and secondary_locale_dir.  But that
patch isn't something I think is suitable for upstream as it is written,
and I didn't realize this patch depended on that one.

Sorry about that.  I've folded them together in my tree now, so that
I'll remember to fix that when I'm cleaning those up.

> > I'll rebase it as two patches and leave one of them in
> > for-upstream.
> >=20
> >>> e704140 Move bash completion script (#922997)
> >>
> >> Well, this is obvious compatibility question. Is there any way to de=
tect
> >> it at configure time? Does bash have pkg-config or similar?
> >=20
> > I don't see anything obviously like that, unfortunately, and I'm not
> > really sure in what version they switched it.
> >=20
>=20
> There is.
>=20
> bor@bor-Latitude-E5450:~/src/systemd$ pkg-config --variable
> completionsdir bash-completion
> /usr/share/bash-completion/completions
>=20
> Could you add configure.ac option that checks for it and defaults to
> current value?

Gah, it's in bash-completion not in bash.  Well, anyway: sure thing,
I'll fix up configure.ac, though I'm not that well versed in autoconf.
Currently what I have is here, and I welcome any feedback:
https://github.com/vathpela/grub2-fedora/commit/04844de3eb04f

Note that I've built that version but not actually tested it yet.

> >>> bc5d351 Allow "fallback" to include entries by title, not just numb=
er.
> >>
> >> What about multiple entries? fallback allows them.
> >=20
> > I'm not sure I understand your question.  This still allows that if y=
ou
>=20
> Currently you can have
>=20
> fallback=3D"1 2 3 4"
>=20
> Your patch treats full value of "fallback" as a single title.
>=20
> > treat them numerically or by id.  I suppose it's possible to break th=
e
> > value up as a list of quoted strings to test by title, but it gets me=
ssy
> > with corner cases pretty quickly.
>=20
> We usually accept ids everywhere numbers or titles are accepted; and id=
s
> can quite sensibly be split in multiple entries.
>=20
> >  FWIW the documentation *doesn't* say
> > that it allows multiple entries, but *does* say, more or less by
> > accident, that you can use titles:
>=20
> We can also fix documentation :)
>=20
> We usually favor ids over names or titles. But that also can become
> pretty much hairy with submenus. So I think this needs some discussion
> about design.

Alright; I've moved it to my -wip branch.  At the same time I've updated
it to address your concern, I think, so if you want to have a look:
https://github.com/vathpela/grub2-fedora/commit/8c93aae4e

> >>> 5212412 Fix bad test on GRUB_DISABLE_SUBMENU.
> >>
> >> What is bad here? The documented valued is "y".
> >=20
> > Actually the real issue is that we're inconsistent among many variabl=
es,
> > where we use (and document) "yes", "y", and "true".  So we discovered=
 a
> > tendency to put the wrong thing in, and I got tired of it and made th=
is
> > one take either of those.  Maybe this should be addressed more
> > systemically with a function to judge true or false that recognizes
> > 1/true/y/yes as true?
>=20
> This came up before and I personally am fine with generic function that
> checks boolean value (C version is needed as well). Something for post-=
2.02.

Agreed.

> >>> 73545c7 Add GRUB_DISABLE_UUID.
> >>
> >> If name as detected by GRUB is correct, there will be no search beca=
use
> >> hints will be correct (just direct verification that device is indee=
d
> >> correct). If name is wrong you need search, otherwise you fail to bo=
ot
> >> or boot wrong binary. I do not see what we gain here.
> >=20
> > So, the bug report from our QA dept believed
> > GRUB_DISABLE_LINUX_UUID=3Dtrue should accomplish this, and that it's
> > pointless without it.  And I think they've kind of got a point, since=
 if
> > the user has the problem GRUB_DISABLE_LINUX_UUID was meant to solve,
> > there's no reason to believe they can't have the same problem with th=
e
> > other filesystem.  We made them separate settings because one is abou=
t
> > /boot and one is about / , but fundamentally they're both doing parts=
 of
> > the same thing.
> >=20
>=20
> Not really. Linux UUIDs cannot be used without initrd, so if you have
> monolithic kernel without initrd you cannot really use UUIDs for root.
> So you can disable them in this case.
>=20
> It really needs some more details about problem it was intended to solv=
e.

Original bug is here:
https://bugzilla.redhat.com/show_bug.cgi?id=3D1027833 .  I'm not
personally very invested in this one, except inasmuch as it's in my
tree and I'd like that diff to get smaller over time... :)

--=20
  Peter

