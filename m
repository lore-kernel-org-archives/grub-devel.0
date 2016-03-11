Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeQkv-0003lB-09
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 12:21:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38176)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeQkq-0003kC-US
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:21:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeQkp-0002PX-2P
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:21:36 -0500
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:37380)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeQko-0002Om-Mv
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:21:34 -0500
Received: by mail-wm0-x232.google.com with SMTP id p65so26178690wmp.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 09:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:cc;
	bh=rYnf3C40Ipasx9HDCNh8fvwg4iG8paD4vubvKN3Aw1s=;
	b=ZFfFymIiXj1h/0T2zov8G3eNf5rE9cUC545G6JrBUnW9wW/4jzgelCGYjJmxd4EGag
	FdUZK94qiZ+RHT5NA4xfOSPwr0X/gfHtk9gUXGa1kaSKMbVOp6qMtPwV8Mdb4hWLCb9C
	nup2wM/sLA2nN/7sXxlv+EhWsViwVb2f9z4qj7ZeyYCv56HFnImd3Hv9gYZIRcKisCLg
	ziQXDt2t6bNxwLkJX+X94AD1RUyGRUyxxrPkWv/VqBFezuvXf1luCnFgUHpVQ0VtRFJr
	h20msSKFyzaDa7UogETEm3XUFIiK3A2P9Xc1AcuIiaDN31nTT1kSIYkWd/H1pS9pmOxv
	/vNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to:cc;
	bh=rYnf3C40Ipasx9HDCNh8fvwg4iG8paD4vubvKN3Aw1s=;
	b=iuHeRacmxSPakLpAgtTX8rmgkuNA4Bfgwjl0zyW9v2ADbAjQpVI3iUR2PscXXOBMhJ
	Qp52yLlZlfC1Z5bCCAZ17BHTCadVMIGED2Ybvd0RO+DuKAcssUmvfy+KXtzWFoCBSwzZ
	GRUPt9OIGcyUqqjtqqr8v8BSZdx2MonlYIhm61Etgbm7gN1LXAvo6www26pmUsiBAfvt
	BjurngfJ0B1p0bfjKHxPs4tnilYJkpfih7nG2lhKqAKGrVCP0opVERg7wkTgyUy1qoVB
	GIHeyENlAA/eH/ZTxsk3cd3XCyo486EJyPpvKBO1ASmyuIITgsCvZv1o3tvkIYWjdAg+
	MFlQ==
X-Gm-Message-State: AD7BkJJSHzYmO8CSAaFu4zV59BQXcy2qNUDCeVwCtkBn6AF/NS0WYKpSPtCEU1kZo0Ct33grxc4D2KTL0YiWtQ==
MIME-Version: 1.0
X-Received: by 10.28.93.79 with SMTP id r76mr4272550wmb.32.1457716869000; Fri,
	11 Mar 2016 09:21:09 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 09:21:08 -0800 (PST)
Date: Fri, 11 Mar 2016 18:21:08 +0100
Message-ID: <CAEaD8JPZ56kqZ+_=aaZFSZ=cyK2PJikud-dT9Kn+o_DV+BEHKw@mail.gmail.com>
Subject: Fedora patches [was Re: Bugs and tasks for 2.02[~rc1]]
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Peter Jones <pjones@redhat.com>
Content-Type: multipart/alternative; boundary=001a1145b40c28f7f7052dc928e8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::232
Cc: Andrey Borzenkov <arvidjaar@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>,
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
X-List-Received-Date: Fri, 11 Mar 2016 17:21:39 -0000

--001a1145b40c28f7f7052dc928e8
Content-Type: text/plain; charset=UTF-8

On Friday, March 4, 2016, Peter Jones <pjones@redhat.com> wrote:

> On Wed, Mar 02, 2016 at 03:01:03PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > Hello, all. I went through the list of bugs and created a shortlist of
> bugs
> > that need to be looked at for 2.02. I have marked them with
> plan_release_id
> > set to 2.02.
> > Statistics: [1]
> > Search (with loads of false positives unfortunately): [2]
> > Not every bug there is a release blocker, for some of them it just would
> be
> > nice to know status before releasing. Some of them are probably already
> > fixed.
> >
> > Additionally I created a category "Hardware specific" [3]. Bugs there are
> > not release blockers but fixing them could benefit the release.
>
> In the interest of fixing them up eventually, here's a chunk
> of ones that look reasonably well-suited for upstream without much work
> on them, which I've rebased against your master branch today.
>
> https://github.com/vathpela/grub2-fedora/tree/for-upstream
>
> Most of these are not critical for this release - really only 3 of them.
> Here are some notes on each; I can send them individually to the list if
> you think it's worthwhile.
>
> There are only a couple that are "critical", and we really want in this
> release:
>
> bf4d216 Fix crash on http
> 78b3509 Update to minilzo-2.08
> eaa05aa Failed config now returns exit code (#1252311)
>
Cherry-picked this one

>
> Then these are just generic network handling patches:
>
> 836b528 DHCP client ID and UUID options added.
>
I didn't see it in for-upstream

> eb1adf5 trim arp packets with abnormal size
>
 Didn't see it either but the last version I've seen just trims it at
arbitrary size rather than checking size fields for sanity then, cutting at
min (old_size, sum_of_all_size_fields) which is a proper solution. Can we
get it cleaned up?

>
> And these are hardware specific.  They're not critical, in the sense
> that I can keep carrying them if you have any problems and we can work
> it out for the /next/ release.
>
> beee9fc Add vlan-tag support on IBM PPC machines
> 93a6fae IBM client architecture (CAS) reboot support
>
This patch is bad. See how it reallocates script in cas_reboot but never
modifies caller variable. Caller may acccess freed space. More high-level
problem: can machine get stuck in CAS reboot cycle? How would user request
GRUB not to respect the settings and go to console or menu instead?

> 297d32d for ppc, reset console display attr when clear screen
>
 Why is this hardware-specific? Sounds like we miss setting of terminal
mode to non-highlighted somewhere. On no other terminal cls resets
highlight status. This changes user-visible behaviour.

> 0ca5375 Disable GRUB video support for IBM power machines
>
> Are there IBM machines with display output or are they all servers? Can we
be more fine-grained on disabling video?

> 2f3c666 Add support for UEFI operating systems returned by os-prober
>
I'm interested in this one but it's not in for-upstream.

> 05f2dc3 Make efi machines load an env block from a variable
>



> 1f1a695 Make "exit" take a return code.
>
I think that making exit behave differently on EFI is a bad thing. Look at
how ridicoulous code for single-casing halt has got. No other platform uses
exit with code either.

>
>
> cb62c40 Mark po/exclude.pot as binary so git won't try to diff
> nonprintables.
>
I don't see it in for-upstream

> e0bb91a Fix bzr's ignore artificats in .gitignore
>
This one looks generally good. I think Andrei's suggestion for split is
reasonable but not absolutely required. Just tell me which way to commit
it.

> ecaecc9 Add some __unused__ where gcc 5.x is more picky about it.
>
don't see it

> e704140 Move bash completion script (#922997)
>
Can we keep old directory in case of missing pkg-config?

> bc5d351 Allow "fallback" to include entries by title, not just number.
>
I share Andrei's concerns

> 7401bf6 Honor a symlink when generating configuration by grub2-mkconfig
>
Cherry-picked it.

> 5212412 Fix bad test on GRUB_DISABLE_SUBMENU.
>
Don't see it.

> 73545c7 Add GRUB_DISABLE_UUID.
>
Don't see it


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a1145b40c28f7f7052dc928e8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Friday, March 4, 2016, Peter Jones &lt;<a href=3D"mailto:pjones@=
redhat.com">pjones@redhat.com</a>&gt; wrote:<br><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">On Wed, Mar 02, 2016 at 03:01:03PM +0000, Vladimir &#39;phcoder&#39; Se=
rbinenko wrote:<br>
&gt; Hello, all. I went through the list of bugs and created a shortlist of=
 bugs<br>
&gt; that need to be looked at for 2.02. I have marked them with plan_relea=
se_id<br>
&gt; set to 2.02.<br>
&gt; Statistics: [1]<br>
&gt; Search (with loads of false positives unfortunately): [2]<br>
&gt; Not every bug there is a release blocker, for some of them it just wou=
ld be<br>
&gt; nice to know status before releasing. Some of them are probably alread=
y<br>
&gt; fixed.<br>
&gt;<br>
&gt; Additionally I created a category &quot;Hardware specific&quot; [3]. B=
ugs there are<br>
&gt; not release blockers but fixing them could benefit the release.<br>
<br>
In the interest of fixing them up eventually, here&#39;s a chunk<br>
of ones that look reasonably well-suited for upstream without much work<br>
on them, which I&#39;ve rebased against your master branch today.<br>
<br>
<a href=3D"https://github.com/vathpela/grub2-fedora/tree/for-upstream" targ=
et=3D"_blank">https://github.com/vathpela/grub2-fedora/tree/for-upstream</a=
><br>
<br>
Most of these are not critical for this release - really only 3 of them.<br=
>
Here are some notes on each; I can send them individually to the list if<br=
>
you think it&#39;s worthwhile.<br>
<br>
There are only a couple that are &quot;critical&quot;, and we really want i=
n this<br>
release:<br>
<br>
bf4d216 Fix crash on http<br>
78b3509 Update to minilzo-2.08<br>
eaa05aa Failed config now returns exit code (#1252311)<br></blockquote><div=
>Cherry-picked this one=C2=A0</div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Then these are just generic network handling patches:<br>
<br>
836b528 DHCP client ID and UUID options added.<br></blockquote><div>I didn&=
#39;t see it in for-upstream=C2=A0</div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
eb1adf5 trim arp packets with abnormal size<br></blockquote><div>=C2=A0Didn=
&#39;t see it either but the last version I&#39;ve seen just trims it at ar=
bitrary size rather than checking size fields for sanity then, cutting at m=
in (old_size, sum_of_all_size_fields) which is a proper solution. Can we ge=
t it cleaned up?</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
And these are hardware specific.=C2=A0 They&#39;re not critical, in the sen=
se<br>
that I can keep carrying them if you have any problems and we can work<br>
it out for the /next/ release.<br>
<br>
beee9fc Add vlan-tag support on IBM PPC machines<br>
93a6fae IBM client architecture (CAS) reboot support<br></blockquote><div>T=
his patch is bad. See how it reallocates script in cas_reboot but never mod=
ifies caller variable. Caller may acccess freed space. More high-level prob=
lem: can machine get stuck in CAS reboot cycle? How would user request GRUB=
 not to respect the settings and go to console or menu instead?=C2=A0</div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
297d32d for ppc, reset console display attr when clear screen<br></blockquo=
te><div>=C2=A0Why is this hardware-specific? Sounds like we miss setting of=
 terminal mode to non-highlighted somewhere. On no other terminal cls reset=
s highlight status. This changes user-visible behaviour.</div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">
0ca5375 Disable GRUB video support for IBM power machines<br>
<br></blockquote><div>Are there IBM machines with display output or are the=
y all servers? Can we be more fine-grained on disabling video?</div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">
2f3c666 Add support for UEFI operating systems returned by os-prober<br></b=
lockquote><div>I&#39;m interested in this one but it&#39;s not in for-upstr=
eam.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex">
05f2dc3 Make efi machines load an env block from a variable<br></blockquote=
><div>=C2=A0</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
1f1a695 Make &quot;exit&quot; take a return code.<br></blockquote><div>I th=
ink that making exit behave differently on EFI is a bad thing. Look at how =
ridicoulous code for single-casing halt has got. No other platform uses exi=
t with code either.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br>
<br>
cb62c40 Mark po/exclude.pot as binary so git won&#39;t try to diff nonprint=
ables.<br></blockquote><div>I don&#39;t see it in for-upstream=C2=A0</div><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">
e0bb91a Fix bzr&#39;s ignore artificats in .gitignore<br></blockquote><div>=
This one looks generally good. I think Andrei&#39;s suggestion for split is=
 reasonable but not absolutely required. Just tell me which way to commit i=
t.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
ecaecc9 Add some __unused__ where gcc 5.x is more picky about it.<br></bloc=
kquote><div>don&#39;t see it=C2=A0</div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
e704140 Move bash completion script (#922997)<br></blockquote><div>Can we k=
eep old directory in case of missing pkg-config?=C2=A0</div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
bc5d351 Allow &quot;fallback&quot; to include entries by title, not just nu=
mber.<br></blockquote><div>I share Andrei&#39;s concerns=C2=A0</div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">
7401bf6 Honor a symlink when generating configuration by grub2-mkconfig<br>=
</blockquote><div>Cherry-picked it.=C2=A0</div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">
5212412 Fix bad test on GRUB_DISABLE_SUBMENU.<br></blockquote><div>Don&#39;=
t see it.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
73545c7 Add GRUB_DISABLE_UUID.<br></blockquote><div>Don&#39;t see it=C2=A0<=
/div><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br><br=
>

--001a1145b40c28f7f7052dc928e8--

