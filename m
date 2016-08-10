Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXXqQ-0006JV-RC
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2016 14:03:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47055)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXXqL-0006E1-GE
	for grub-devel@gnu.org; Wed, 10 Aug 2016 14:03:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXXqH-0005lm-2j
	for grub-devel@gnu.org; Wed, 10 Aug 2016 14:03:04 -0400
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:38791)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXXqG-0005lQ-Jl
	for grub-devel@gnu.org; Wed, 10 Aug 2016 14:03:01 -0400
Received: by mail-wm0-x234.google.com with SMTP id o80so120771578wme.1
	for <grub-devel@gnu.org>; Wed, 10 Aug 2016 11:03:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=ebwxE2fgYdejkaKbMqcIWahqynuP+L4cJZO8OYK5Eys=;
	b=z2SkLvD7aKQwIH2g0ljIwe0ViRozOOoRFlYLTcVQeG5cHXAXg/j59U0oLtO814loqX
	w2lp43G8Qb9iEoQrggiTKSc+moK8MfP94df7AkCbkD/L+S0uOhB/F37wg3q9IU0K1L5G
	9pSrxjDAImRsSWSILcH1n6Ds2TExdoBWH84UZPhVO6FAkpBQoXv4xtnsEeg1lv+bwyUS
	PvTuosx8zwDJXfK47800Oh6TeP9ZLximpOBpQIKEwmEIBwSBeJxw0YjWOg+kXWFmwMo3
	CaNmGQ3C6mI5cokH2ilvBwAo4edEXmrV0ebuc98aRLJuCyQDpd50KU6TCZJESZHUhMOv
	bwew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=ebwxE2fgYdejkaKbMqcIWahqynuP+L4cJZO8OYK5Eys=;
	b=JoojOrmqIJ5jDh7TsXV34UlZeu+abvi1yQ2knKe3op7wMFto3Q/Sh9NrNwtMneQjCk
	3b/emXrzChqTX6xcfliIAMB0i9buMviNsi6QiaCCyDDAFh8EC9IqTqdkh5OsXXSa8tDH
	BnK3zUpTaLBizx6jk6xk24AawTeGreyQz+yomtcKfAri+xgxltWpi4fYZvcver/NBHN0
	NUHaQplukGQgbf/FGw36mcIrF1G8uwoFoGfOBWaIKWQbG/3TjCIWuFthVT8nxKIro3kt
	f0Rplsy8HyfSof6ueAWXDGaFiJmzHns1vD5AuQx5B42gOloLiGv0YtG0R7cNOwseuhjQ
	sXxg==
X-Gm-Message-State: AEkoouvuXAQlQiSkx7mI5zwvwcoZxeUtazn+MC3k6jgxBfV//NVQMd1Dlo9PHivBN/fo2RLdbpYg8ZF3WaJPSA==
X-Received: by 10.194.57.244 with SMTP id l20mr5244816wjq.1.1470852179536;
	Wed, 10 Aug 2016 11:02:59 -0700 (PDT)
MIME-Version: 1.0
References: <9689f631-a099-9284-1929-e64dae08c5d8@oracle.com>
	<CAA91j0U37BhuJ0p2684WoDn=pTTQt5E5eY7HR1cBqVfmnijQfg@mail.gmail.com>
	<0b4dde86a81cda9262c62c6e178ea520@dds.nl>
In-Reply-To: <0b4dde86a81cda9262c62c6e178ea520@dds.nl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 Aug 2016 18:02:48 +0000
Message-ID: <CAEaD8JMHhuPuY2L=OpGeYACyFF3RF9fZUiQNgoUrUs_k7zHzgQ@mail.gmail.com>
Subject: Re: A black window pop out after I select a boot entry in grub2
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b873804adc4130539bb75ff
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 Aug 2016 18:03:09 -0000

--047d7b873804adc4130539bb75ff
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

It's not about kernel but GRUB messages

Le mer. 10 ao=C3=BBt 2016 19:57, Xen <xen@dds.nl> a =C3=A9crit :

> Andrei Borzenkov schreef op 10-08-2016 16:17:
>
> > This is terminal window (same you get when entering CLI) where
> > messages from commands are displayed (do not forget that menu entry is
> > simply list of commands, so you *are* entering CLI in a sense). There
> > is no way to disable it. Several years ago openSUSE tried to make it
> > transparent, effectively hiding it; patch was dropped although I'm
> > still not sure if this was some fundamental grub problem or simply
> > unfortunate theme design.
>
> Is this simply about the regular (Linux) terminal output that is getting
> hidden by plymouth (usually)?
>
> Personally at this point I am just worried about disabling any kernel
> messages before Plymouth can hide it.
>
> There are always a few messages that make it through in the beginning;
> usually some ATA soft reset or some PowerNow thing that doesn't work or
> something of the kind. This kinda pollutes the display when it was not
> really intended.
>
> Given my current level of expertise I would probably just patch the
> kernel to make it easier, but then you have to deal with the whole
> ordeal of kernel upgrades.
>
> They haven't (on Ubuntu/Kubuntu at least) managed to make it hidden, and
> if you install the nVidia driver which has no framebuffer driver,
> textual messages continually leak through the displayed text progress
> bar.
>
> It kinda suprises me seeing the number of patches to grub that they've
> made to make the boot experience more seemless.
>
> You can't usually read boot messages fast enough and if systemd doesn't
> make it to the "dumping everything in /var now" stage you are pretty
> much screwed in diagnosing your system.
>
> So the value of boot messages is rather limited, even when designing my
> own systemd service to do anything I consistently have to look at
> journalctl output, the boot output is too fast for me even when I know
> what to expect, and *even* when I incur a 10 second pause.
>
> Usually when something gets stuck it doesn't just get stuck, but systemd
> messages keep being repeated quickly clearing the previous log off
> screen.
>
> I question the validity of having on-screen boot messages these days;
> certainly in the number and speed they flow over the screen.
>
> If there were options for interrupting the thing using regular keys or
> being shown less but being able to expand it, it would be different.
>
> I think showing the start of SystemD (or the end of initrd) would be a
> good thing. Most people not involved with Linux will have no clue about
> these different phases. I think it would be helpful if people could
> grasp if there were two stages (or actually perhaps, three).
>
> Something like
>
> Loading pre-boot environment.
> Loading device drivers.
> Handing control over to the system.
>
>
>
> Or an expansion of that in the sense of:
>
> Loading boot environment.
> Loading device drivers.
> Unlocking encrypted system drive.
> Checking main volume for errors.
> Connecting main volume.
> Transferring control to main system.
>
> The issue is that "root filesystem" is not a concept people can
> understand. It also makes it so troublesome to diagnose or fix root
> filesystem problems because you cannot get there very easily (you need a
> separate system).
>
> To make the thing more user friendly (and therefore user-powerful) you
> would need to have at least the following:
>
> - the ability to boot into a functional initrd environment that is not
> as alienating (there are only a few concepts that are important)
> - the ability to enter this environment by shutting down your system
> (upon shutting down your system)
> - an awareness that this "filesystem" you will see is not the same as
> your actual computer system
> - ideally the ability to return to your main system after exiting the
> initrd environment, even if that means rebooting it from the environment
> (not sure if that would not complicate things further).
>
> There are basically only 2 concepts in the initrd environment:
>
> - loading and finding and unlocking your root filesystem
> - passing control over to the installed system.
>
> This would imply only a number of meaningful tasks:
>
> - crypt unlocking
> - raid assembling
> - device enumeration
> - filesystem mounting
> - and/or passing control to a system that may not even have been mounted
> yet.
>
> Such a system could be like the debian text mode installers.
>
> It deals with the same concepts as the installation.
>
> People don't understand "mounting" something. They also don't understand
> "root" filesystem. To make it meaningful "root" would have to be
> identified as a device. Windows (and DOS) did that by using drive
> letters. You were allowed to have many different roots, each pertaining
> to a device. These days you can also mount stuff in a Windows tree just
> fine.
>
> So the only conceptual difference between Linux and Windows is that
> Linux has one tree and Windows just has many. There is no other
> difference here.
>
> Linux is a single tree and Windows is a forest of up to 26 trees.
>
> Identification of devices and where they connect is usually most
> important.
>
> My real suggestion is honestly just to use drive letters or something
> that can simulate it; or to use other kinds of markings, or a new
> concept of namespaces that actually has meaning to people(?).
>
> I know there are kernel namespaces but I still don't know what they mean
> (mount namespaces) and why they are important.
>
> What you need to be user friendly is to give devices a name and to
> access them using that name as a form of namespace in which those names
> become primary access tokens.
>
> Meaning any system that uses (flat) labels or even 'namespaced' labels
> (such as "nas:media" or "remote:backup") would fit the bill here.
>
> In theory a Windows system is just:
>
> root -- A:
>       -- B:
>       -- C:
>
> The different trees are just aggregated under a root that is never
> mentioned and never used for access.
>
> If you could employ the mentioned namespace-labels as user-centric
> access tokens that are recognised on the level of the kernel,
>
> With a format such as:
>
> /:root    (non-namespaced root label)
> /this:root     (namespaced root label)
>
> /this:root/etc   (directory on namespaced root label)
>
> :root/etc   (not using absolute addressing)
>
> nas:media/...  (not using absolute addressing)
>
> You would have an easy to implement system really in which the only
> issues is : being an allowed character in filenames that mess with the
> functioning of certain tools (tar, rsync, scp).
>
> In which the character actually serves the same purpose.
>
> Under these conditions absolute targetting would be required to ensure
> that namespaces are not getting used (or labels) are not getting used by
> unpacking some tar archive that contains such filenames; and hence could
> be used to overwrite stuff that should not be targetted in that way.
>
> Ie. you unpack some filename "here:root" that is a directory and
> suddenly the contents of that directory are written to the root
> filesystem.
>
> Other than these issues there really aren't any other than the fact that
> for it to be really useful a check against these names has to be made
> for every root (/) entry lookup and every AT_CWD lookup, possibly
> slowing down lookups slightly, while not being allowed for these lookups
> to make it to any dentry cache.
>
> If you could alleviate the problems you would have a system that could
> at least be used quite proficiently as a kind of "toy" system (ie.
> consumer desktops) even if you wouldn't want that for a long time for
> harsher environments (servers).
>
> The whole thing is only meant for user convenience, after all.
>
> You would be able to integrate the various desktop environments in
> having the same "Places" infrastructure down below. No tools would need
> to be adjusted in order to use the system other than that "label" aware
> programs (I originally just called this Magical Symlinks :p) would want
> to prefix / internally (to make them absolute references) as well as
> shells as long as : remains a valid character in e.g. tar archives. Of
> course the : already creates problems on Windows systems. AT_CWD lookups
> should only be allowed for interactive use. And root entries should
> never contain a : (on the actual filesystem).
>
> Given these constraints you could have something like this working in
> no-time if you had the skills ;-).
>
> It's just that interactive tools would need to prefix / internally given
> that AT_CWD lookups like that can't really be allowed.
>
> So the only constraints are:
>
> - root entries cannot have : in them
> - interactive tools must know about it (if safety is a concern)
> - only absolute lookups using the /:name or /name:share syntax could
> ordinarily be allowed
>
> The "here" namespace could reference filesystem labels on local disks.
>
> If you labeled your filesystems "root" and "var" and "tmp" you would
> have here:root, here:var and here:tmp.
>
> Servers could have their own namespaces with shares, such as nas:media,
> nas:backup, nas:home.
>
> Such a namespace could even be tied to autofs (if it works, it doesn't
> always work for me).
>
> The way it is these namespaces would do nothing other than references
> mounted locations on the local filesystem hierarchy.
>
> But what they would provide would be a flat namespace and a namespaced
> (yes, confusing) namespace ;-) in which certain locations would become
> easier to access such as:
>
> :media will refer to /media/<user> for the current user.
>
> :home will be a bit easier to type than $HOME or ~ on many keyboard, AND
> it would work from graphical programs.
>
> A program such as CloneZilla could use :partimag instead of abusing
> /home/partimag for that.
>
> "m" could be a namespace referring to all mounted devices under :media,
> such as that m:<tab> would show a list of such devices.
>
> So you might have your Kingston USB stick under m:KINGSTON/....
>
> As well as, I guess, :media/KINGSTON/....
>
> Or :m/<tab> would do the same.
>
> Anyway.
>
> It would all be faily easy to implement by having "real" symlinks under
> /proc/sys somewhere that are getting managed by a userspace tool or
> daemon and lookups for namespace:share or namespace:device would simply
> resolve to such a directory symlink in the same way that regular
> symlinks as a path component get "expanded" until the full path is
> found.
>
> It would simply expand into a path that references /proc/sys/share or
> /proc/sys/name or something of the kind.
>
> This in turn would be a symlink that gets resolved to the actual path.
> Such that e.g.
>
> /proc/sys/share/main/root  would be a symlink pointing to / and
> resolving for :root.
>
> /proc/sys/share/nas/media would be a symlink pointing to whatever and
> resolving for nas:root/
>
> Or simply /proc/share.
>
> I don't like /sys.
>
> So the magical symlink implementation will simply catch the lookup being
> done, check for a : in it, only do it for / lookups when needed, prevent
> these lookups from being cached (they are in-memory anyway) perform a
> substitution in the path or return it as a "magical symlink" (my
> preference) that points to /proc, and let the system handle the rest.
>
> There will simply be 2 symlink resolution steps for every lookup using
> that/those names.
>
> The internal table is maintained by a module that updates /proc when
> accessed through the "management interface" and just serves these
> lookups in the meantime.
>
> Well, enough, I guess.
>
> I just think that would go a long way to making the system more
> comprehensible to an ordinary person. Another namespace could be
>
> disk:
>
> That would display all disk devices or part: that would display all
> partitions. You can go as crazy as you want.
>
> Instead of /dev/sda you would use disk:sda or even disk:a
>
> There is no interface where partitions are subdirectories of disks?
> There is no /dev/disk/sda/1/
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b873804adc4130539bb75ff
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

It&#39;s not about kernel but GRUB messages<br><br><div class=3D"gmail_quot=
e"><div dir=3D"ltr">Le mer. 10 ao=C3=BBt 2016 19:57, Xen &lt;<a href=3D"mai=
lto:xen@dds.nl">xen@dds.nl</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">Andrei Borzenkov schreef op 10-08-2016 16:17:<br>
<br>
&gt; This is terminal window (same you get when entering CLI) where<br>
&gt; messages from commands are displayed (do not forget that menu entry is=
<br>
&gt; simply list of commands, so you *are* entering CLI in a sense). There<=
br>
&gt; is no way to disable it. Several years ago openSUSE tried to make it<b=
r>
&gt; transparent, effectively hiding it; patch was dropped although I&#39;m=
<br>
&gt; still not sure if this was some fundamental grub problem or simply<br>
&gt; unfortunate theme design.<br>
<br>
Is this simply about the regular (Linux) terminal output that is getting<br=
>
hidden by plymouth (usually)?<br>
<br>
Personally at this point I am just worried about disabling any kernel<br>
messages before Plymouth can hide it.<br>
<br>
There are always a few messages that make it through in the beginning;<br>
usually some ATA soft reset or some PowerNow thing that doesn&#39;t work or=
<br>
something of the kind. This kinda pollutes the display when it was not<br>
really intended.<br>
<br>
Given my current level of expertise I would probably just patch the<br>
kernel to make it easier, but then you have to deal with the whole<br>
ordeal of kernel upgrades.<br>
<br>
They haven&#39;t (on Ubuntu/Kubuntu at least) managed to make it hidden, an=
d<br>
if you install the nVidia driver which has no framebuffer driver,<br>
textual messages continually leak through the displayed text progress<br>
bar.<br>
<br>
It kinda suprises me seeing the number of patches to grub that they&#39;ve<=
br>
made to make the boot experience more seemless.<br>
<br>
You can&#39;t usually read boot messages fast enough and if systemd doesn&#=
39;t<br>
make it to the &quot;dumping everything in /var now&quot; stage you are pre=
tty<br>
much screwed in diagnosing your system.<br>
<br>
So the value of boot messages is rather limited, even when designing my<br>
own systemd service to do anything I consistently have to look at<br>
journalctl output, the boot output is too fast for me even when I know<br>
what to expect, and *even* when I incur a 10 second pause.<br>
<br>
Usually when something gets stuck it doesn&#39;t just get stuck, but system=
d<br>
messages keep being repeated quickly clearing the previous log off<br>
screen.<br>
<br>
I question the validity of having on-screen boot messages these days;<br>
certainly in the number and speed they flow over the screen.<br>
<br>
If there were options for interrupting the thing using regular keys or<br>
being shown less but being able to expand it, it would be different.<br>
<br>
I think showing the start of SystemD (or the end of initrd) would be a<br>
good thing. Most people not involved with Linux will have no clue about<br>
these different phases. I think it would be helpful if people could<br>
grasp if there were two stages (or actually perhaps, three).<br>
<br>
Something like<br>
<br>
Loading pre-boot environment.<br>
Loading device drivers.<br>
Handing control over to the system.<br>
<br>
<br>
<br>
Or an expansion of that in the sense of:<br>
<br>
Loading boot environment.<br>
Loading device drivers.<br>
Unlocking encrypted system drive.<br>
Checking main volume for errors.<br>
Connecting main volume.<br>
Transferring control to main system.<br>
<br>
The issue is that &quot;root filesystem&quot; is not a concept people can<b=
r>
understand. It also makes it so troublesome to diagnose or fix root<br>
filesystem problems because you cannot get there very easily (you need a<br=
>
separate system).<br>
<br>
To make the thing more user friendly (and therefore user-powerful) you<br>
would need to have at least the following:<br>
<br>
- the ability to boot into a functional initrd environment that is not<br>
as alienating (there are only a few concepts that are important)<br>
- the ability to enter this environment by shutting down your system<br>
(upon shutting down your system)<br>
- an awareness that this &quot;filesystem&quot; you will see is not the sam=
e as<br>
your actual computer system<br>
- ideally the ability to return to your main system after exiting the<br>
initrd environment, even if that means rebooting it from the environment<br=
>
(not sure if that would not complicate things further).<br>
<br>
There are basically only 2 concepts in the initrd environment:<br>
<br>
- loading and finding and unlocking your root filesystem<br>
- passing control over to the installed system.<br>
<br>
This would imply only a number of meaningful tasks:<br>
<br>
- crypt unlocking<br>
- raid assembling<br>
- device enumeration<br>
- filesystem mounting<br>
- and/or passing control to a system that may not even have been mounted<br=
>
yet.<br>
<br>
Such a system could be like the debian text mode installers.<br>
<br>
It deals with the same concepts as the installation.<br>
<br>
People don&#39;t understand &quot;mounting&quot; something. They also don&#=
39;t understand<br>
&quot;root&quot; filesystem. To make it meaningful &quot;root&quot; would h=
ave to be<br>
identified as a device. Windows (and DOS) did that by using drive<br>
letters. You were allowed to have many different roots, each pertaining<br>
to a device. These days you can also mount stuff in a Windows tree just<br>
fine.<br>
<br>
So the only conceptual difference between Linux and Windows is that<br>
Linux has one tree and Windows just has many. There is no other<br>
difference here.<br>
<br>
Linux is a single tree and Windows is a forest of up to 26 trees.<br>
<br>
Identification of devices and where they connect is usually most<br>
important.<br>
<br>
My real suggestion is honestly just to use drive letters or something<br>
that can simulate it; or to use other kinds of markings, or a new<br>
concept of namespaces that actually has meaning to people(?).<br>
<br>
I know there are kernel namespaces but I still don&#39;t know what they mea=
n<br>
(mount namespaces) and why they are important.<br>
<br>
What you need to be user friendly is to give devices a name and to<br>
access them using that name as a form of namespace in which those names<br>
become primary access tokens.<br>
<br>
Meaning any system that uses (flat) labels or even &#39;namespaced&#39; lab=
els<br>
(such as &quot;nas:media&quot; or &quot;remote:backup&quot;) would fit the =
bill here.<br>
<br>
In theory a Windows system is just:<br>
<br>
root -- A:<br>
=C2=A0 =C2=A0 =C2=A0 -- B:<br>
=C2=A0 =C2=A0 =C2=A0 -- C:<br>
<br>
The different trees are just aggregated under a root that is never<br>
mentioned and never used for access.<br>
<br>
If you could employ the mentioned namespace-labels as user-centric<br>
access tokens that are recognised on the level of the kernel,<br>
<br>
With a format such as:<br>
<br>
/:root=C2=A0 =C2=A0 (non-namespaced root label)<br>
/this:root=C2=A0 =C2=A0 =C2=A0(namespaced root label)<br>
<br>
/this:root/etc=C2=A0 =C2=A0(directory on namespaced root label)<br>
<br>
:root/etc=C2=A0 =C2=A0(not using absolute addressing)<br>
<br>
nas:media/...=C2=A0 (not using absolute addressing)<br>
<br>
You would have an easy to implement system really in which the only<br>
issues is : being an allowed character in filenames that mess with the<br>
functioning of certain tools (tar, rsync, scp).<br>
<br>
In which the character actually serves the same purpose.<br>
<br>
Under these conditions absolute targetting would be required to ensure<br>
that namespaces are not getting used (or labels) are not getting used by<br=
>
unpacking some tar archive that contains such filenames; and hence could<br=
>
be used to overwrite stuff that should not be targetted in that way.<br>
<br>
Ie. you unpack some filename &quot;here:root&quot; that is a directory and<=
br>
suddenly the contents of that directory are written to the root<br>
filesystem.<br>
<br>
Other than these issues there really aren&#39;t any other than the fact tha=
t<br>
for it to be really useful a check against these names has to be made<br>
for every root (/) entry lookup and every AT_CWD lookup, possibly<br>
slowing down lookups slightly, while not being allowed for these lookups<br=
>
to make it to any dentry cache.<br>
<br>
If you could alleviate the problems you would have a system that could<br>
at least be used quite proficiently as a kind of &quot;toy&quot; system (ie=
.<br>
consumer desktops) even if you wouldn&#39;t want that for a long time for<b=
r>
harsher environments (servers).<br>
<br>
The whole thing is only meant for user convenience, after all.<br>
<br>
You would be able to integrate the various desktop environments in<br>
having the same &quot;Places&quot; infrastructure down below. No tools woul=
d need<br>
to be adjusted in order to use the system other than that &quot;label&quot;=
 aware<br>
programs (I originally just called this Magical Symlinks :p) would want<br>
to prefix / internally (to make them absolute references) as well as<br>
shells as long as : remains a valid character in e.g. tar archives. Of<br>
course the : already creates problems on Windows systems. AT_CWD lookups<br=
>
should only be allowed for interactive use. And root entries should<br>
never contain a : (on the actual filesystem).<br>
<br>
Given these constraints you could have something like this working in<br>
no-time if you had the skills ;-).<br>
<br>
It&#39;s just that interactive tools would need to prefix / internally give=
n<br>
that AT_CWD lookups like that can&#39;t really be allowed.<br>
<br>
So the only constraints are:<br>
<br>
- root entries cannot have : in them<br>
- interactive tools must know about it (if safety is a concern)<br>
- only absolute lookups using the /:name or /name:share syntax could<br>
ordinarily be allowed<br>
<br>
The &quot;here&quot; namespace could reference filesystem labels on local d=
isks.<br>
<br>
If you labeled your filesystems &quot;root&quot; and &quot;var&quot; and &q=
uot;tmp&quot; you would<br>
have here:root, here:var and here:tmp.<br>
<br>
Servers could have their own namespaces with shares, such as nas:media,<br>
nas:backup, nas:home.<br>
<br>
Such a namespace could even be tied to autofs (if it works, it doesn&#39;t<=
br>
always work for me).<br>
<br>
The way it is these namespaces would do nothing other than references<br>
mounted locations on the local filesystem hierarchy.<br>
<br>
But what they would provide would be a flat namespace and a namespaced<br>
(yes, confusing) namespace ;-) in which certain locations would become<br>
easier to access such as:<br>
<br>
:media will refer to /media/&lt;user&gt; for the current user.<br>
<br>
:home will be a bit easier to type than $HOME or ~ on many keyboard, AND<br=
>
it would work from graphical programs.<br>
<br>
A program such as CloneZilla could use :partimag instead of abusing<br>
/home/partimag for that.<br>
<br>
&quot;m&quot; could be a namespace referring to all mounted devices under :=
media,<br>
such as that m:&lt;tab&gt; would show a list of such devices.<br>
<br>
So you might have your Kingston USB stick under m:KINGSTON/....<br>
<br>
As well as, I guess, :media/KINGSTON/....<br>
<br>
Or :m/&lt;tab&gt; would do the same.<br>
<br>
Anyway.<br>
<br>
It would all be faily easy to implement by having &quot;real&quot; symlinks=
 under<br>
/proc/sys somewhere that are getting managed by a userspace tool or<br>
daemon and lookups for namespace:share or namespace:device would simply<br>
resolve to such a directory symlink in the same way that regular<br>
symlinks as a path component get &quot;expanded&quot; until the full path i=
s<br>
found.<br>
<br>
It would simply expand into a path that references /proc/sys/share or<br>
/proc/sys/name or something of the kind.<br>
<br>
This in turn would be a symlink that gets resolved to the actual path.<br>
Such that e.g.<br>
<br>
/proc/sys/share/main/root=C2=A0 would be a symlink pointing to / and<br>
resolving for :root.<br>
<br>
/proc/sys/share/nas/media would be a symlink pointing to whatever and<br>
resolving for nas:root/<br>
<br>
Or simply /proc/share.<br>
<br>
I don&#39;t like /sys.<br>
<br>
So the magical symlink implementation will simply catch the lookup being<br=
>
done, check for a : in it, only do it for / lookups when needed, prevent<br=
>
these lookups from being cached (they are in-memory anyway) perform a<br>
substitution in the path or return it as a &quot;magical symlink&quot; (my<=
br>
preference) that points to /proc, and let the system handle the rest.<br>
<br>
There will simply be 2 symlink resolution steps for every lookup using<br>
that/those names.<br>
<br>
The internal table is maintained by a module that updates /proc when<br>
accessed through the &quot;management interface&quot; and just serves these=
<br>
lookups in the meantime.<br>
<br>
Well, enough, I guess.<br>
<br>
I just think that would go a long way to making the system more<br>
comprehensible to an ordinary person. Another namespace could be<br>
<br>
disk:<br>
<br>
That would display all disk devices or part: that would display all<br>
partitions. You can go as crazy as you want.<br>
<br>
Instead of /dev/sda you would use disk:sda or even disk:a<br>
<br>
There is no interface where partitions are subdirectories of disks?<br>
There is no /dev/disk/sda/1/<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7b873804adc4130539bb75ff--

