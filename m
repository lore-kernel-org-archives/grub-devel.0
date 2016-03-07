Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ad1Hl-0001GK-8d
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2016 14:57:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53928)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad1Hf-0001Eb-Ai
	for grub-devel@gnu.org; Mon, 07 Mar 2016 14:57:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad1Hb-0003sB-Mk
	for grub-devel@gnu.org; Mon, 07 Mar 2016 14:57:39 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:35825)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad1Hb-0003s1-7f
	for grub-devel@gnu.org; Mon, 07 Mar 2016 14:57:35 -0500
Received: by mail-wm0-x235.google.com with SMTP id l68so102228405wml.0
	for <grub-devel@gnu.org>; Mon, 07 Mar 2016 11:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=niqcJdJmnDG+/ouFIe9GWSO2/wUxoi9Dfe9iwLCCEHM=;
	b=zBf1qKJfMlXSuIb65AC8aXbuKZD8NzC8T1pNuuMhMJms0IOQSWw0TddXNDPZSaIC2Y
	AMz6vownJnP1tDZM1af05HcNUDhYON6c8/FuJL56MtWV6PZBG1ISxbr+5aE5LFT4bBAe
	uo2uqE676BDt8H0TlSaGq0OkWNj5u3oMvw0CTtUuWPUCXQDHK4FbhJdqHH4cUK28QVBD
	vapH+6iDlxGs6KJRC0CqnBnriqdgJBXnFOYWqDf43pa465Rlj/U/K37GqT7TBXk4Kg8D
	6iSWD9SJXAfsQbmuTyZd/9tmnqHmgD0kqcTJKVdeBvGWftDKcKfqI8VVlBK7emPbbAhv
	abyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=niqcJdJmnDG+/ouFIe9GWSO2/wUxoi9Dfe9iwLCCEHM=;
	b=c5OmqSASusfTqREITWB5zpOhiJaxdM6z5JjLgfC0u//LjPM29Cz+9PgtmFEJc8ZRs6
	BuHam6t65AtMqY2MQYfkKNbHxjl/5ND5vdLecD9L+gTXpfajykLlSk0YLoFQsJBf9zcW
	PbMTD+XFftdBjaUkPpN1JX+IOLs8oj9Jy+jGw7xw8so1tdoKqiyfqnl897idUxaqvQ+x
	f4BJbC6xuDpTAEuXY4YWOMw0Ge+yvcg3nyiB/oHcaXSHlwAZOhTlPP490SPZ4g68Uf+Q
	491uA00NjgcQotOmO6ATICG8sZcWQLinM9f9WoJXLgVkzYdPWScyU1gUfECoxqggbnzn
	6Bsw==
X-Gm-Message-State: AD7BkJKhww1andTf21rTLZ0RtwP60dOHRu+Aai4UV8uxzRfbBuSiNAXygg5mK49eH0RIYDO3KUFTbfEHlXYT2g==
X-Received: by 10.28.170.137 with SMTP id t131mr15623827wme.32.1457380654055; 
	Mon, 07 Mar 2016 11:57:34 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
In-Reply-To: <20160307190016.GA13163@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Mar 2016 19:57:21 +0000
Message-ID: <CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Peter Jones <pjones@redhat.com>, Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a1144250e300540052d7ae046
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>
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
X-List-Received-Date: Mon, 07 Mar 2016 19:57:43 -0000

--001a1144250e300540052d7ae046
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le lun. 7 mars 2016 20:00, Peter Jones <pjones@redhat.com> a =C3=A9crit :

> On Sat, Mar 05, 2016 at 11:38:00AM +0300, Andrei Borzenkov wrote:
> > 04.03.2016 23:06, Peter Jones =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > > On Wed, Mar 02, 2016 at 03:01:03PM +0000, Vladimir 'phcoder'
> Serbinenko wrote:
> > >> Hello, all. I went through the list of bugs and created a shortlist
> of bugs
> > >> that need to be looked at for 2.02. I have marked them with
> plan_release_id
> > >> set to 2.02.
> > >> Statistics: [1]
> > >> Search (with loads of false positives unfortunately): [2]
> > >> Not every bug there is a release blocker, for some of them it just
> would be
> > >> nice to know status before releasing. Some of them are probably
> already
> > >> fixed.
> > >>
> > >> Additionally I created a category "Hardware specific" [3]. Bugs ther=
e
> are
> > >> not release blockers but fixing them could benefit the release.
> > >
> > > In the interest of fixing them up eventually, here's a chunk
> > > of ones that look reasonably well-suited for upstream without much wo=
rk
> > > on them, which I've rebased against your master branch today.
> > >
> > > https://github.com/vathpela/grub2-fedora/tree/for-upstream
> > >
> > > Most of these are not critical for this release - really only 3 of
> them.
> > > Here are some notes on each; I can send them individually to the list
> if
> > > you think it's worthwhile.
> > >
> > > There are only a couple that are "critical", and we really want in th=
is
> > > release:
> > >
> > > bf4d216 Fix crash on http
> >
> > Fixed differently in 92c8f58d973a621890e302cba3d80fe0bbc208d7
>
> Oh, thanks, I missed that.
>
> > > 78b3509 Update to minilzo-2.08
> >
> > I know. But the sheer size of update makes me afraid of doing it now.
>
> Yeah, I see that concern, I'm just worried there's a CVE here we're
> missing.  FWIW we've been carrying that patch for 15 months or so
> without seeing any issue whatsoever, but then we're not building for
> more extravagant platforms - it's really just the x86, arm, and ppc
> families.
>
> > > eaa05aa Failed config now returns exit code (#1252311)
> >
> > I think it makes sense.
> >
> > > Then these are just generic network handling patches:
> > >
> > > 836b528 DHCP client ID and UUID options added.
> >
> > Use case would be interesting. You can query arbitrary option already.
> >
> > > eb1adf5 trim arp packets with abnormal size
> > >
> >
> > nb is not used anywhere in this branch, so I do not understand what thi=
s
> > code does at all.
>
> Fair enough; I'll move these two for later and try to figure them out.
> I think I do have another patch that uses the DHCP one that I didn't put =
on
> this list, but it's completely likely that I'm just carrying an old
> patch that's been supplanted by something else.
>
> > > And these are hardware specific.  They're not critical, in the sense
> > > that I can keep carrying them if you have any problems and we can wor=
k
> > > it out for the /next/ release.
> > >
> > > beee9fc Add vlan-tag support on IBM PPC machines
> >
> > Yes, openSUSE (and I think SUSE) also carries variant of this patch. We
> > probably need to revisit it.
> >
> > > 93a6fae IBM client architecture (CAS) reboot support
> >
> > Is in (open)SUSE as well
> >
> > > 297d32d for ppc, reset console display attr when clear screen
> >
> > Does not apply cleanly to upstream (is on top of some other patch?)
>
> I'm not seeing any reason this should not apply.  I think probably the
> literal nonprintable ^L in the string breaks "git am" (or "git apply"),
> and if you "git fetch" + "git cherry-pick" it works?  Or add the file to
> .gitattributes as:
>
> grub-core/term/terminfo.c binary
>
> And then do "git format-patch $commitid" and apply that result.  But
> that's a blunt enough hammer that it's not something we really want to
> /commit/ for a .c file, I would think, since it makes reading the
> patches difficult.  Also you have to fetch the remote anyway, so
> cherry-pick makes more sense.
>
> At the same time, we probably ought to change it to \x0c instead of the
> ^L.  So I've done that in my current version of the patch, but it won't
> help this time.
>
> > > 0ca5375 Disable GRUB video support for IBM power machines
> >
> > Is in (open)SUSE as well
> >
> > > 2f3c666 Add support for UEFI operating systems returned by os-prober
> >
> > We already support it for quite some time, although differently (based
> > on os-prober support).
>
> Ah, yeah, looks like f25870887b7.  Thanks.
>
> > > 05f2dc3 Make efi machines load an env block from a variable
> >
> > This needs discussion. As well, as openSUSE "store environment block in
> > btrfs reserved area" patch. And there was intention to use PV reserved
> > areas for it as well.
>
> Completely fair.  I picked an EFI variable because I was using this to
> control some debugging code that's still in progress, and it's nice that
> you can set it before the bootloader starts (or restore it using
> dmpstore, etc.)
>
> > > 1f1a695 Make "exit" take a return code.
> > >
> >
> > What about
> > https://lists.gnu.org/archive/html/grub-devel/2016-01/msg00049.html and
> > followup?
>
> Well, that's a good question.  The code in this patch is sort of a
> middle ground there - it makes GRUB_EFI_LOAD_ERROR the default, and
> makes "exit" and "exit N" both work.  So if you do "exit 0", you get no
> fallback to the next item, but "exit" alone, "exit N" for any N but 0,
> and all the failure paths in the C code all wind up showing the next
> menu item.
>
> I can make it another command if you like, but it seems like a pretty
> natural semantic for exit to have.  So the issue is that it won't do
> anything on a bunch of platforms other than what they're already doing.
> Is that a big deal?  We have plenty of commands that perform a level of
> functionality based on the underlying support.
>
> > > The rest are all about the git repo and compilers and similar.  These
> > > are well into "nice to have" for 2.02.  I can re-send them after the
> > > release, they're just what's left on my list that's pretty close to
> > > ready for upstream.
> > >
> > > cb62c40 Mark po/exclude.pot as binary so git won't try to diff
> nonprintables.
> >
> > Does it cause a problem? It does not look like there are many of them.
>
> Well, in the glorious world where we have a tarball newer than
> 0d6498a67d4 it should cause a lot fewer problems :)  But if your
> build does:
>
> tar xf grub-2.02~beta2.tar.xz
> cd grub-2.02~beta2
> git init
> git add .
> git commit -a -m grub-2.02-beta2
> git am <all the patches we want since then>
>
> Then that last step fails because nonprintables in diff really do not
> work well.  This patch makes "git format-patch" output that file's diff
> as a binary diff instead, and so it works.
>
> I wouldn't want to do this for a C file, but exclude.pot doesn't see a
> lot of changes.  And it has a lot of junk in it to begin with - that's
> what it exists for.
>
> Still, if we have actual regular releases, this isn't particularly
> important.  It's just if distros (or users) wind up applying a pile of
> patches from the repo to make their packages that it becomes an issue.
>
> > > e0bb91a Fix bzr's ignore artificats in .gitignore
>
> Did you accidentally skip this one?
>
> > > ecaecc9 Add some __unused__ where gcc 5.x is more picky about it.
> >
> > How this can become unused?
> >
> > >  grub_gettext_env_write_lang (struct grub_env_var *var
> > >                          __attribute__ ((unused)), const char *val)
> > >   {
> > >  -  grub_err_t err;
> > >  +  grub_err_t __attribute__((__unused__)) err;
> > >     err =3D grub_gettext_init_ext (&main_context, val, grub_env_get
> ("locale_dir"),
> > >                            grub_env_get ("prefix"));
> > >     if (err)
> >
> > And in normal, entry is used. So more detailed explanation how either o=
f
> > them become unused is needed (and BTW it is compiled with gcc 5.x on
> > openSUSE and apparently without errors).
>
> Yep, you're right - sorry about that, the last one should have been
> stripped out - it's the artifact of another patch that's not really
> upstreamable in its current form.  The whole first file looks valid to
> me, though?  I'll rebase it as two patches and leave one of them in
> for-upstream.
>
> > > e704140 Move bash completion script (#922997)
> >
> > Well, this is obvious compatibility question. Is there any way to detec=
t
> > it at configure time? Does bash have pkg-config or similar?
>
> I don't see anything obviously like that, unfortunately, and I'm not
> really sure in what version they switched it.
>
> > > bc5d351 Allow "fallback" to include entries by title, not just number=
.
> >
> > What about multiple entries? fallback allows them.
>
> I'm not sure I understand your question.  This still allows that if you
> treat them numerically or by id.  I suppose it's possible to break the
> value up as a list of quoted strings to test by title, but it gets messy
> with corner cases pretty quickly.  FWIW the documentation *doesn't* say
> that it allows multiple entries, but *does* say, more or less by
> accident, that you can use titles:
> -------------------------------------------------
> @node fallback
> @subsection fallback
>
> If this variable is set, it identifies a menu entry that should be
> selected if the default menu entry fails to boot.  Entries are
> identified in the same way as for @samp{default} (@pxref{default}).
> -------------------------------------------------
> and then:
> -------------------------------------------------
> @node default
> @subsection default
>
> If this variable is set, it identifies a menu entry that should be
> selected by default, possibly after a timeout (@pxref{timeout}).  The
> entry may be identified by number or by id.
>
> For example, if you have:
>
> @verbatim
> menuentry 'Example GNU/Linux distribution' --class gnu-linux --id
> example-gnu-linux {
>         ...
> }
> @end verbatim
>
> then you can make this the default using:
>
> @example
> default=3Dexample-gnu-linux
> @end example
>
> If the entry is in a submenu, then it must be identified using the
> titles of each of the submenus starting from the top level followed by
> the number or title of the menu entry itself, separated by @samp{>}.
> For example, take the following menu structure:
>
> @example
> Submenu 1
>   Menu Entry 1
>   Menu Entry 2
> Submenu 2
>   Submenu 3
>     Menu Entry 3
>     Menu Entry 4
>   Menu Entry 5
> @end example
>
> ``Menu Entry 3'' would then be identified as
> @samp{Submenu 2>Submenu 3>Menu Entry 3}.
> ...
> -------------------------------------------------
> (mildly reformatted for mail purposes.)
>
> So this patch actually brings it closer into conformance with the
> documentation, but still allows multiple fallbacks by index or id to
> work as they currently do.
>
> > > 7401bf6 Honor a symlink when generating configuration by grub2-mkconf=
ig
> >
> > Makes sense
> >
> > > 5212412 Fix bad test on GRUB_DISABLE_SUBMENU.
> >
> > What is bad here? The documented valued is "y".
>
> Actually the real issue is that we're inconsistent among many variables,
> where we use (and document) "yes", "y", and "true".  So we discovered a
> tendency to put the wrong thing in, and I got tired of it and made this
> one take either of those.  Maybe this should be addressed more
> systemically with a function to judge true or false that recognizes
> 1/true/y/yes as true?
>
> > > 73545c7 Add GRUB_DISABLE_UUID.
> >
> > If name as detected by GRUB is correct, there will be no search because
> > hints will be correct (just direct verification that device is indeed
> > correct). If name is wrong you need search, otherwise you fail to boot
> > or boot wrong binary. I do not see what we gain here.
>
> So, the bug report from our QA dept believed
> GRUB_DISABLE_LINUX_UUID=3Dtrue should accomplish this, and that it's
> pointless without it.  And I think they've kind of got a point, since if
> the user has the problem GRUB_DISABLE_LINUX_UUID was meant to solve,
> there's no reason to believe they can't have the same problem with the
> other filesystem.  We made them separate settings because one is about
> /boot and one is about / , but fundamentally they're both doing parts of
> the same thing.
>
> I'm not really disagreeing with your logic here - but if we have it
> avoiding UUIDs for one of those, it would seem like the other would also
> be something we can avoid.
>
> > >> I would also appreciate if distros would tell which patches they wou=
ld
> > >> carry if 2.02 was released as it is now. If some patches are in more
> than 1
> > >> distro we probably need to look into including them.
> > >
> > > Well, I have a bunch of patches that need to be clean up (or even
> > > re-examined), and I've also got the secure-boot branch here:
> > >
> > > https://github.com/vathpela/grub2-fedora/tree/sb
> > >
> > > Which is all the patches distros should be carrying to work with Secu=
re
> > > Boot correctly.  This branch is also recently rebased against master,
> > > though I'm not sure what the current thinking is regarding their path
> > > upstream.
> > >
> >
> > Personally I'd rather include support for it. I'm tired of linux vs.
> > linuxefi nightmare, and patches have been in the wild long enough.
>
> So what's the path forward, then?  Just make all efi use linuxefi, like
> linux vs linux16?  That's pretty close to what I've got already, except
> on arm where it's just "linux" in EFI mode as well.  But we could make
> those aliases for the same thing on that platform easily enough.  Or do
> you have something else in mind?

RedHat/Fedora config is too platform-dependent and platform is detected at
mkconfig time rather than at runtime. This is a problem as runtime and
mkconfig can be different. Case that I see often is coreboot failing due to
use of Linux16 (which is a valid protocol for coreboot and is used for
memtest but Linux crashes with it) but other cases exist, like enabling or
disabling of SCM or moving disk to another computer. Can we fix this by
introducing some helper to detect it on runtime? It can either be a
function or a real command

>
> Anyway, I've moved the patches that clearly need some more work to a
> branch called "for-upstream-wip", and fixed up the ones still in
> "for-upstream" as I've mentioned above.
>
> Thanks!
>
> --
>   Peter
>

--001a1144250e300540052d7ae046
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le lun. 7 mars 2016 20:=
00, Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com">pjones@redhat.com<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Sat,=
 Mar 05, 2016 at 11:38:00AM +0300, Andrei Borzenkov wrote:<br>
&gt; 04.03.2016 23:06, Peter Jones =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt; On Wed, Mar 02, 2016 at 03:01:03PM +0000, Vladimir &#39;phcoder&#=
39; Serbinenko wrote:<br>
&gt; &gt;&gt; Hello, all. I went through the list of bugs and created a sho=
rtlist of bugs<br>
&gt; &gt;&gt; that need to be looked at for 2.02. I have marked them with p=
lan_release_id<br>
&gt; &gt;&gt; set to 2.02.<br>
&gt; &gt;&gt; Statistics: [1]<br>
&gt; &gt;&gt; Search (with loads of false positives unfortunately): [2]<br>
&gt; &gt;&gt; Not every bug there is a release blocker, for some of them it=
 just would be<br>
&gt; &gt;&gt; nice to know status before releasing. Some of them are probab=
ly already<br>
&gt; &gt;&gt; fixed.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Additionally I created a category &quot;Hardware specific&quo=
t; [3]. Bugs there are<br>
&gt; &gt;&gt; not release blockers but fixing them could benefit the releas=
e.<br>
&gt; &gt;<br>
&gt; &gt; In the interest of fixing them up eventually, here&#39;s a chunk<=
br>
&gt; &gt; of ones that look reasonably well-suited for upstream without muc=
h work<br>
&gt; &gt; on them, which I&#39;ve rebased against your master branch today.=
<br>
&gt; &gt;<br>
&gt; &gt; <a href=3D"https://github.com/vathpela/grub2-fedora/tree/for-upst=
ream" rel=3D"noreferrer" target=3D"_blank">https://github.com/vathpela/grub=
2-fedora/tree/for-upstream</a><br>
&gt; &gt;<br>
&gt; &gt; Most of these are not critical for this release - really only 3 o=
f them.<br>
&gt; &gt; Here are some notes on each; I can send them individually to the =
list if<br>
&gt; &gt; you think it&#39;s worthwhile.<br>
&gt; &gt;<br>
&gt; &gt; There are only a couple that are &quot;critical&quot;, and we rea=
lly want in this<br>
&gt; &gt; release:<br>
&gt; &gt;<br>
&gt; &gt; bf4d216 Fix crash on http<br>
&gt;<br>
&gt; Fixed differently in 92c8f58d973a621890e302cba3d80fe0bbc208d7<br>
<br>
Oh, thanks, I missed that.<br>
<br>
&gt; &gt; 78b3509 Update to minilzo-2.08<br>
&gt;<br>
&gt; I know. But the sheer size of update makes me afraid of doing it now.<=
br>
<br>
Yeah, I see that concern, I&#39;m just worried there&#39;s a CVE here we&#3=
9;re<br>
missing.=C2=A0 FWIW we&#39;ve been carrying that patch for 15 months or so<=
br>
without seeing any issue whatsoever, but then we&#39;re not building for<br=
>
more extravagant platforms - it&#39;s really just the x86, arm, and ppc<br>
families.<br>
<br>
&gt; &gt; eaa05aa Failed config now returns exit code (#1252311)<br>
&gt;<br>
&gt; I think it makes sense.<br>
&gt;<br>
&gt; &gt; Then these are just generic network handling patches:<br>
&gt; &gt;<br>
&gt; &gt; 836b528 DHCP client ID and UUID options added.<br>
&gt;<br>
&gt; Use case would be interesting. You can query arbitrary option already.=
<br>
&gt;<br>
&gt; &gt; eb1adf5 trim arp packets with abnormal size<br>
&gt; &gt;<br>
&gt;<br>
&gt; nb is not used anywhere in this branch, so I do not understand what th=
is<br>
&gt; code does at all.<br>
<br>
Fair enough; I&#39;ll move these two for later and try to figure them out.<=
br>
I think I do have another patch that uses the DHCP one that I didn&#39;t pu=
t on<br>
this list, but it&#39;s completely likely that I&#39;m just carrying an old=
<br>
patch that&#39;s been supplanted by something else.<br>
<br>
&gt; &gt; And these are hardware specific.=C2=A0 They&#39;re not critical, =
in the sense<br>
&gt; &gt; that I can keep carrying them if you have any problems and we can=
 work<br>
&gt; &gt; it out for the /next/ release.<br>
&gt; &gt;<br>
&gt; &gt; beee9fc Add vlan-tag support on IBM PPC machines<br>
&gt;<br>
&gt; Yes, openSUSE (and I think SUSE) also carries variant of this patch. W=
e<br>
&gt; probably need to revisit it.<br>
&gt;<br>
&gt; &gt; 93a6fae IBM client architecture (CAS) reboot support<br>
&gt;<br>
&gt; Is in (open)SUSE as well<br>
&gt;<br>
&gt; &gt; 297d32d for ppc, reset console display attr when clear screen<br>
&gt;<br>
&gt; Does not apply cleanly to upstream (is on top of some other patch?)<br=
>
<br>
I&#39;m not seeing any reason this should not apply.=C2=A0 I think probably=
 the<br>
literal nonprintable ^L in the string breaks &quot;git am&quot; (or &quot;g=
it apply&quot;),<br>
and if you &quot;git fetch&quot; + &quot;git cherry-pick&quot; it works?=C2=
=A0 Or add the file to<br>
.gitattributes as:<br>
<br>
grub-core/term/terminfo.c binary<br>
<br>
And then do &quot;git format-patch $commitid&quot; and apply that result.=
=C2=A0 But<br>
that&#39;s a blunt enough hammer that it&#39;s not something we really want=
 to<br>
/commit/ for a .c file, I would think, since it makes reading the<br>
patches difficult.=C2=A0 Also you have to fetch the remote anyway, so<br>
cherry-pick makes more sense.<br>
<br>
At the same time, we probably ought to change it to \x0c instead of the<br>
^L.=C2=A0 So I&#39;ve done that in my current version of the patch, but it =
won&#39;t<br>
help this time.<br>
<br>
&gt; &gt; 0ca5375 Disable GRUB video support for IBM power machines<br>
&gt;<br>
&gt; Is in (open)SUSE as well<br>
&gt;<br>
&gt; &gt; 2f3c666 Add support for UEFI operating systems returned by os-pro=
ber<br>
&gt;<br>
&gt; We already support it for quite some time, although differently (based=
<br>
&gt; on os-prober support).<br>
<br>
Ah, yeah, looks like f25870887b7.=C2=A0 Thanks.<br>
<br>
&gt; &gt; 05f2dc3 Make efi machines load an env block from a variable<br>
&gt;<br>
&gt; This needs discussion. As well, as openSUSE &quot;store environment bl=
ock in<br>
&gt; btrfs reserved area&quot; patch. And there was intention to use PV res=
erved<br>
&gt; areas for it as well.<br>
<br>
Completely fair.=C2=A0 I picked an EFI variable because I was using this to=
<br>
control some debugging code that&#39;s still in progress, and it&#39;s nice=
 that<br>
you can set it before the bootloader starts (or restore it using<br>
dmpstore, etc.)<br>
<br>
&gt; &gt; 1f1a695 Make &quot;exit&quot; take a return code.<br>
&gt; &gt;<br>
&gt;<br>
&gt; What about<br>
&gt; <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2016-01/msg00=
049.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archiv=
e/html/grub-devel/2016-01/msg00049.html</a> and<br>
&gt; followup?<br>
<br>
Well, that&#39;s a good question.=C2=A0 The code in this patch is sort of a=
<br>
middle ground there - it makes GRUB_EFI_LOAD_ERROR the default, and<br>
makes &quot;exit&quot; and &quot;exit N&quot; both work.=C2=A0 So if you do=
 &quot;exit 0&quot;, you get no<br>
fallback to the next item, but &quot;exit&quot; alone, &quot;exit N&quot; f=
or any N but 0,<br>
and all the failure paths in the C code all wind up showing the next<br>
menu item.<br>
<br>
I can make it another command if you like, but it seems like a pretty<br>
natural semantic for exit to have.=C2=A0 So the issue is that it won&#39;t =
do<br>
anything on a bunch of platforms other than what they&#39;re already doing.=
<br>
Is that a big deal?=C2=A0 We have plenty of commands that perform a level o=
f<br>
functionality based on the underlying support.<br>
<br>
&gt; &gt; The rest are all about the git repo and compilers and similar.=C2=
=A0 These<br>
&gt; &gt; are well into &quot;nice to have&quot; for 2.02.=C2=A0 I can re-s=
end them after the<br>
&gt; &gt; release, they&#39;re just what&#39;s left on my list that&#39;s p=
retty close to<br>
&gt; &gt; ready for upstream.<br>
&gt; &gt;<br>
&gt; &gt; cb62c40 Mark po/exclude.pot as binary so git won&#39;t try to dif=
f nonprintables.<br>
&gt;<br>
&gt; Does it cause a problem? It does not look like there are many of them.=
<br>
<br>
Well, in the glorious world where we have a tarball newer than<br>
0d6498a67d4 it should cause a lot fewer problems :)=C2=A0 But if your<br>
build does:<br>
<br>
tar xf grub-2.02~beta2.tar.xz<br>
cd grub-2.02~beta2<br>
git init<br>
git add .<br>
git commit -a -m grub-2.02-beta2<br>
git am &lt;all the patches we want since then&gt;<br>
<br>
Then that last step fails because nonprintables in diff really do not<br>
work well.=C2=A0 This patch makes &quot;git format-patch&quot; output that =
file&#39;s diff<br>
as a binary diff instead, and so it works.<br>
<br>
I wouldn&#39;t want to do this for a C file, but exclude.pot doesn&#39;t se=
e a<br>
lot of changes.=C2=A0 And it has a lot of junk in it to begin with - that&#=
39;s<br>
what it exists for.<br>
<br>
Still, if we have actual regular releases, this isn&#39;t particularly<br>
important.=C2=A0 It&#39;s just if distros (or users) wind up applying a pil=
e of<br>
patches from the repo to make their packages that it becomes an issue.<br>
<br>
&gt; &gt; e0bb91a Fix bzr&#39;s ignore artificats in .gitignore<br>
<br>
Did you accidentally skip this one?<br>
<br>
&gt; &gt; ecaecc9 Add some __unused__ where gcc 5.x is more picky about it.=
<br>
&gt;<br>
&gt; How this can become unused?<br>
&gt;<br>
&gt; &gt;=C2=A0 grub_gettext_env_write_lang (struct grub_env_var *var<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 __attribute__ ((unused)), const char *val)<br>
&gt; &gt;=C2=A0 =C2=A0{<br>
&gt; &gt;=C2=A0 -=C2=A0 grub_err_t err;<br>
&gt; &gt;=C2=A0 +=C2=A0 grub_err_t __attribute__((__unused__)) err;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0err =3D grub_gettext_init_ext (&amp;main_conte=
xt, val, grub_env_get (&quot;locale_dir&quot;),<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_env_get (&quot;prefix&quot;));<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt;<br>
&gt; And in normal, entry is used. So more detailed explanation how either =
of<br>
&gt; them become unused is needed (and BTW it is compiled with gcc 5.x on<b=
r>
&gt; openSUSE and apparently without errors).<br>
<br>
Yep, you&#39;re right - sorry about that, the last one should have been<br>
stripped out - it&#39;s the artifact of another patch that&#39;s not really=
<br>
upstreamable in its current form.=C2=A0 The whole first file looks valid to=
<br>
me, though?=C2=A0 I&#39;ll rebase it as two patches and leave one of them i=
n<br>
for-upstream.<br>
<br>
&gt; &gt; e704140 Move bash completion script (#922997)<br>
&gt;<br>
&gt; Well, this is obvious compatibility question. Is there any way to dete=
ct<br>
&gt; it at configure time? Does bash have pkg-config or similar?<br>
<br>
I don&#39;t see anything obviously like that, unfortunately, and I&#39;m no=
t<br>
really sure in what version they switched it.<br>
<br>
&gt; &gt; bc5d351 Allow &quot;fallback&quot; to include entries by title, n=
ot just number.<br>
&gt;<br>
&gt; What about multiple entries? fallback allows them.<br>
<br>
I&#39;m not sure I understand your question.=C2=A0 This still allows that i=
f you<br>
treat them numerically or by id.=C2=A0 I suppose it&#39;s possible to break=
 the<br>
value up as a list of quoted strings to test by title, but it gets messy<br=
>
with corner cases pretty quickly.=C2=A0 FWIW the documentation *doesn&#39;t=
* say<br>
that it allows multiple entries, but *does* say, more or less by<br>
accident, that you can use titles:<br>
-------------------------------------------------<br>
@node fallback<br>
@subsection fallback<br>
<br>
If this variable is set, it identifies a menu entry that should be<br>
selected if the default menu entry fails to boot.=C2=A0 Entries are<br>
identified in the same way as for @samp{default} (@pxref{default}).<br>
-------------------------------------------------<br>
and then:<br>
-------------------------------------------------<br>
@node default<br>
@subsection default<br>
<br>
If this variable is set, it identifies a menu entry that should be<br>
selected by default, possibly after a timeout (@pxref{timeout}).=C2=A0 The<=
br>
entry may be identified by number or by id.<br>
<br>
For example, if you have:<br>
<br>
@verbatim<br>
menuentry &#39;Example GNU/Linux distribution&#39; --class gnu-linux --id e=
xample-gnu-linux {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ...<br>
}<br>
@end verbatim<br>
<br>
then you can make this the default using:<br>
<br>
@example<br>
default=3Dexample-gnu-linux<br>
@end example<br>
<br>
If the entry is in a submenu, then it must be identified using the<br>
titles of each of the submenus starting from the top level followed by<br>
the number or title of the menu entry itself, separated by @samp{&gt;}.<br>
For example, take the following menu structure:<br>
<br>
@example<br>
Submenu 1<br>
=C2=A0 Menu Entry 1<br>
=C2=A0 Menu Entry 2<br>
Submenu 2<br>
=C2=A0 Submenu 3<br>
=C2=A0 =C2=A0 Menu Entry 3<br>
=C2=A0 =C2=A0 Menu Entry 4<br>
=C2=A0 Menu Entry 5<br>
@end example<br>
<br>
``Menu Entry 3&#39;&#39; would then be identified as<br>
@samp{Submenu 2&gt;Submenu 3&gt;Menu Entry 3}.<br>
...<br>
-------------------------------------------------<br>
(mildly reformatted for mail purposes.)<br>
<br>
So this patch actually brings it closer into conformance with the<br>
documentation, but still allows multiple fallbacks by index or id to<br>
work as they currently do.<br>
<br>
&gt; &gt; 7401bf6 Honor a symlink when generating configuration by grub2-mk=
config<br>
&gt;<br>
&gt; Makes sense<br>
&gt;<br>
&gt; &gt; 5212412 Fix bad test on GRUB_DISABLE_SUBMENU.<br>
&gt;<br>
&gt; What is bad here? The documented valued is &quot;y&quot;.<br>
<br>
Actually the real issue is that we&#39;re inconsistent among many variables=
,<br>
where we use (and document) &quot;yes&quot;, &quot;y&quot;, and &quot;true&=
quot;.=C2=A0 So we discovered a<br>
tendency to put the wrong thing in, and I got tired of it and made this<br>
one take either of those.=C2=A0 Maybe this should be addressed more<br>
systemically with a function to judge true or false that recognizes<br>
1/true/y/yes as true?<br>
<br>
&gt; &gt; 73545c7 Add GRUB_DISABLE_UUID.<br>
&gt;<br>
&gt; If name as detected by GRUB is correct, there will be no search becaus=
e<br>
&gt; hints will be correct (just direct verification that device is indeed<=
br>
&gt; correct). If name is wrong you need search, otherwise you fail to boot=
<br>
&gt; or boot wrong binary. I do not see what we gain here.<br>
<br>
So, the bug report from our QA dept believed<br>
GRUB_DISABLE_LINUX_UUID=3Dtrue should accomplish this, and that it&#39;s<br=
>
pointless without it.=C2=A0 And I think they&#39;ve kind of got a point, si=
nce if<br>
the user has the problem GRUB_DISABLE_LINUX_UUID was meant to solve,<br>
there&#39;s no reason to believe they can&#39;t have the same problem with =
the<br>
other filesystem.=C2=A0 We made them separate settings because one is about=
<br>
/boot and one is about / , but fundamentally they&#39;re both doing parts o=
f<br>
the same thing.<br>
<br>
I&#39;m not really disagreeing with your logic here - but if we have it<br>
avoiding UUIDs for one of those, it would seem like the other would also<br=
>
be something we can avoid.<br>
<br>
&gt; &gt;&gt; I would also appreciate if distros would tell which patches t=
hey would<br>
&gt; &gt;&gt; carry if 2.02 was released as it is now. If some patches are =
in more than 1<br>
&gt; &gt;&gt; distro we probably need to look into including them.<br>
&gt; &gt;<br>
&gt; &gt; Well, I have a bunch of patches that need to be clean up (or even=
<br>
&gt; &gt; re-examined), and I&#39;ve also got the secure-boot branch here:<=
br>
&gt; &gt;<br>
&gt; &gt; <a href=3D"https://github.com/vathpela/grub2-fedora/tree/sb" rel=
=3D"noreferrer" target=3D"_blank">https://github.com/vathpela/grub2-fedora/=
tree/sb</a><br>
&gt; &gt;<br>
&gt; &gt; Which is all the patches distros should be carrying to work with =
Secure<br>
&gt; &gt; Boot correctly.=C2=A0 This branch is also recently rebased agains=
t master,<br>
&gt; &gt; though I&#39;m not sure what the current thinking is regarding th=
eir path<br>
&gt; &gt; upstream.<br>
&gt; &gt;<br>
&gt;<br>
&gt; Personally I&#39;d rather include support for it. I&#39;m tired of lin=
ux vs.<br>
&gt; linuxefi nightmare, and patches have been in the wild long enough.<br>
<br>
So what&#39;s the path forward, then?=C2=A0 Just make all efi use linuxefi,=
 like<br>
linux vs linux16?=C2=A0 That&#39;s pretty close to what I&#39;ve got alread=
y, except<br>
on arm where it&#39;s just &quot;linux&quot; in EFI mode as well.=C2=A0 But=
 we could make<br>
those aliases for the same thing on that platform easily enough.=C2=A0 Or d=
o<br>
you have something else in mind?</blockquote></div><div>RedHat/Fedora confi=
g is too platform-dependent and platform is detected at mkconfig time rathe=
r than at runtime. This is a problem as runtime and mkconfig can be differe=
nt. Case that I see often is coreboot failing due to use of Linux16 (which =
is a valid protocol for coreboot and is used for memtest but Linux crashes =
with it) but other cases exist, like enabling or disabling of SCM or moving=
 disk to another computer. Can we fix this by introducing some helper to de=
tect it on runtime? It can either be a function or a real command</div><div=
 class=3D"gmail_quote"></div><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><br>
Anyway, I&#39;ve moved the patches that clearly need some more work to a<br=
>
branch called &quot;for-upstream-wip&quot;, and fixed up the ones still in<=
br>
&quot;for-upstream&quot; as I&#39;ve mentioned above.<br>
<br>
Thanks!<br>
<br>
--<br>
=C2=A0 Peter<br>
</blockquote></div>

--001a1144250e300540052d7ae046--

