Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XmR0L-00058I-S1
	for mharc-grub-devel@gnu.org; Thu, 06 Nov 2014 12:37:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41899)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1XmR0C-00055X-LD
	for grub-devel@gnu.org; Thu, 06 Nov 2014 12:37:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1XmR08-0002jk-1M
	for grub-devel@gnu.org; Thu, 06 Nov 2014 12:37:44 -0500
Received: from mail-ig0-x232.google.com ([2607:f8b0:4001:c05::232]:33838)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1XmR07-0002j8-RZ
	for grub-devel@gnu.org; Thu, 06 Nov 2014 12:37:39 -0500
Received: by mail-ig0-f178.google.com with SMTP id a13so3827387igq.11
	for <grub-devel@gnu.org>; Thu, 06 Nov 2014 09:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=AWthrtyKS0yLZURb+DMPZIzxBMnojeFrc5hM0UnpTug=;
	b=cxGiayGfXuUchGwR7fIhqgFjSKPPCh5HvNcRA8bMFySEIKBLXYHT9LpZcKwiRM95XK
	yZjSK+7niesbgHGv+asVxY43ZxFmqoha1DvmqBtk4uF6/lYgbpr0Udd4kvy9ZIvNslh7
	a5U/Ql5Q3T8pTZC7YYoy+c7qJgrp4VemaD+hXbQZSB1qy+sBapC+IZbh3kSOAjLpcxAl
	RpoEXlF3LlzRDJhHSo3gOPbsggpb153Iyr1ic2/KgHsxHd18Ki8XzTCrpic3x6u4pkGg
	VESau4iBsPGdQIQC+5b7UzI2pHGLjaBEKuQ5GlbZ8FzREBQNyOmAFea2RExF3YJ0e0qk
	Mu4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=AWthrtyKS0yLZURb+DMPZIzxBMnojeFrc5hM0UnpTug=;
	b=fv3NW5Mtao/zg72JFNyCbd4NffG08XaPRsYIIPcPmPCa3pKL38PHyigoFX9DK95BqU
	lyQwUK18BCHZjzrLxOOjcEkHxmabh6ZXM5ZsQs6Kk0ODhzIJ1PQDIl71GIb+ZVtLJi2O
	CMZDpu1daZ8Ahj3VGNRlNoWFf17VCVlTzVXyA6QTaVmM+0Sb3rZC6k7SHjRrFure4/2J
	1/8syMJJzCQEXRAxaC/fKg2fr+ChL3fLIgr9Rtbt3gFdDIBu1NA+nUZrtXGLNWTrhzrM
	pTtElHDu7hnW8y7G8KbZElM8audHV69R9zv4LYdxHxgSF3we+OzHdFnSvA4M45cYJe8/
	K5EA==
X-Gm-Message-State: ALoCoQnRp3qYC9FRf1HybjAlbp04Xfa5y6V05qYWbftn/IXhAuqLyUTkhugQW+Lz8mXFBtXvox6k
MIME-Version: 1.0
X-Received: by 10.42.30.7 with SMTP id t7mr13057814icc.66.1415295458727; Thu,
	06 Nov 2014 09:37:38 -0800 (PST)
Received: by 10.64.32.132 with HTTP; Thu, 6 Nov 2014 09:37:38 -0800 (PST)
In-Reply-To: <20141106143849.GO24110@csclub.uwaterloo.ca>
References: <1415257274.6322.50.camel@users.sourceforge.net>
	<20141106143849.GO24110@csclub.uwaterloo.ca>
Date: Thu, 6 Nov 2014 09:37:38 -0800
Message-ID: <CADtfRCWt5C4R0s45kO=YKpAmFSBX0q5RVVdXO6CjQTBX93n00A@mail.gmail.com>
Subject: Re: Best practices for bisecting GRUB and cherry-picking?
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf301d3b60120c39050734275f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::232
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
X-List-Received-Date: Thu, 06 Nov 2014 17:37:51 -0000

--20cf301d3b60120c39050734275f
Content-Type: text/plain; charset=UTF-8

If you're just trying to identify where the problem was introduced, and
don't mind working from a cloned repository, you can use git's
"filter-branch" to rewrite a clone of the repo to be as though the
Changelog file never existed.

git clone git://git.savannah.gnu.org/grub.git grub-upstream
git clone grub-upstream grub-no-changelog
cd grub-no-changelog
git filter-branch -d /dev/shm/git --index-filter "git rm -qrf --cached
--ignore-unmatch ChangeLog" --prune-empty HEAD

Hrmmm.. that failed thusly:
Rewrite 21b9992685e4fa58f818610b6b13c22cb2f85ec7 (2966/8756)fatal: empty
ident name (for <>) not allowed
could not write rewritten commit

I don't have time to hunt it down (and it is likely not of interest to you,
but rather to the upstream maintainers), but further clobbering history we
can just trample the author names. Starting over:

git clone git://git.savannah.gnu.org/grub.git grub-upstream
git clone grub-upstream grub-no-changelog
cd grub-no-changelog

git filter-branch -d /dev/shm/git --env-filter '
export GIT_AUTHOR_NAME="User Name"
export GIT_AUTHOR_EMAIL="email@example.com"
export GIT_COMMITTER_NAME="User Name"
export GIT_COMMITTER_EMAIL="email@example.com"
' HEAD

git filter-branch -f -d /dev/shm/git --index-filter "git rm -qrf --cached
--ignore-unmatch ChangeLog" --prune-empty HEAD


You now have a repo with no ChangeLog file, so bisecting should be easier.

Here's a more in-depth explanation of how this kind of thing really works:
http://jonmccune.wordpress.com/2012/06/17/code-release-history-and-aesthetics-with-git-filter-branch-and-friends/

-Jon






On Thu, Nov 6, 2014 at 6:38 AM, Lennart Sorensen <
lsorense@csclub.uwaterloo.ca> wrote:

> On Thu, Nov 06, 2014 at 08:01:14AM +0100, Paul Menzel wrote:
> > Dear GRUB folks,
> >
> >
> > trying to a bisect a regression of AHCI on the ASRock E350M1 with
> > coreboot and GRUB as firmware, `ChangeLog` poses a problem when
> > resetting to an older commit and then cherry-picking certain commits to
> > fix other problems. The problem is that of course conflicts are shown.
> >
> > Do you know how to circumvent that to avoid manually resolving the
> > conflicts?
>
> Changelog entries should NEVER be part of the code commit since it forces
> your commits to only be able to applied in one order.  And the git log
> should already be your changelog so the changelog serves no purpose
> other than to make life difficult for people.
>
> Same goes for version numbers in source files.
>
> --
> Len Sorensen
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--20cf301d3b60120c39050734275f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">If you&#39;re just trying to identify where the problem wa=
s introduced, and don&#39;t mind working from a cloned repository, you can =
use git&#39;s &quot;filter-branch&quot; to rewrite a clone of the repo to b=
e as though the Changelog file never existed.<div><br></div><div>git clone =
git://<a href=3D"http://git.savannah.gnu.org/grub.git" target=3D"_blank">gi=
t.savannah.gnu.org/grub.git</a> grub-upstream<br></div><div>git clone grub-=
upstream grub-no-changelog</div><div>cd grub-no-changelog=C2=A0</div><div>g=
it filter-branch -d /dev/shm/git --index-filter &quot;git rm -qrf --cached =
--ignore-unmatch ChangeLog&quot; --prune-empty HEAD<br></div><div><br></div=
><div>Hrmmm.. that failed thusly:</div><div>Rewrite 21b9992685e4fa58f818610=
b6b13c22cb2f85ec7 (2966/8756)fatal: empty ident name (for &lt;&gt;) not all=
owed</div><div>could not write rewritten commit</div><div><br></div><div>I =
don&#39;t have time to hunt it down (and it is likely not of interest to yo=
u, but rather to the upstream maintainers), but further clobbering history =
we can just trample the author names. Starting over:</div><div><div><br></d=
iv><div><div>git clone git://<a href=3D"http://git.savannah.gnu.org/grub.gi=
t" target=3D"_blank">git.savannah.gnu.org/grub.git</a>=C2=A0grub-upstream<b=
r></div><div>git clone grub-upstream grub-no-changelog</div><div>cd grub-no=
-changelog=C2=A0</div><div><br></div></div><div>git filter-branch -d /dev/s=
hm/git --env-filter &#39;</div><div>export GIT_AUTHOR_NAME=3D&quot;User Nam=
e&quot;<br></div><div>export GIT_AUTHOR_EMAIL=3D&quot;<a href=3D"mailto:ema=
il@example.com">email@example.com</a>&quot;</div><div>export GIT_COMMITTER_=
NAME=3D&quot;User Name&quot;</div><div>export GIT_COMMITTER_EMAIL=3D&quot;<=
a href=3D"mailto:email@example.com">email@example.com</a>&quot;</div><div>&=
#39; HEAD</div></div><div><br></div><div><div>git filter-branch -f -d /dev/=
shm/git --index-filter &quot;git rm -qrf --cached --ignore-unmatch ChangeLo=
g&quot; --prune-empty HEAD<br></div></div><div><br></div><div><br></div><di=
v>You now have a repo with no ChangeLog file, so bisecting should be easier=
.</div><div><br></div><div>Here&#39;s a more in-depth explanation of how th=
is kind of thing really works:=C2=A0</div><div><a href=3D"http://jonmccune.=
wordpress.com/2012/06/17/code-release-history-and-aesthetics-with-git-filte=
r-branch-and-friends/">http://jonmccune.wordpress.com/2012/06/17/code-relea=
se-history-and-aesthetics-with-git-filter-branch-and-friends/</a><br></div>=
<div><br></div><div>-Jon</div><div><br></div><div><br></div><div><br></div>=
<div><br></div><div><br></div><div class=3D"gmail_extra"><br><div class=3D"=
gmail_quote">On Thu, Nov 6, 2014 at 6:38 AM, Lennart Sorensen <span dir=3D"=
ltr">&lt;<a href=3D"mailto:lsorense@csclub.uwaterloo.ca" target=3D"_blank">=
lsorense@csclub.uwaterloo.ca</a>&gt;</span> wrote:<br><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border=
-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex"><div=
><div>On Thu, Nov 06, 2014 at 08:01:14AM +0100, Paul Menzel wrote:<br>
&gt; Dear GRUB folks,<br>
&gt;<br>
&gt;<br>
&gt; trying to a bisect a regression of AHCI on the ASRock E350M1 with<br>
&gt; coreboot and GRUB as firmware, `ChangeLog` poses a problem when<br>
&gt; resetting to an older commit and then cherry-picking certain commits t=
o<br>
&gt; fix other problems. The problem is that of course conflicts are shown.=
<br>
&gt;<br>
&gt; Do you know how to circumvent that to avoid manually resolving the<br>
&gt; conflicts?<br>
<br>
</div></div>Changelog entries should NEVER be part of the code commit since=
 it forces<br>
your commits to only be able to applied in one order.=C2=A0 And the git log=
<br>
should already be your changelog so the changelog serves no purpose<br>
other than to make life difficult for people.<br>
<br>
Same goes for version numbers in source files.<br>
<span><font color=3D"#888888"><br>
--<br>
Len Sorensen<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></span></blockquote></div><br></div></div>

--20cf301d3b60120c39050734275f--

