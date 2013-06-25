Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UrJeu-0006wX-Kh
	for mharc-grub-devel@gnu.org; Mon, 24 Jun 2013 23:11:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56490)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1UrJeq-0006wO-TU
	for grub-devel@gnu.org; Mon, 24 Jun 2013 23:11:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1UrJep-0008GN-CR
	for grub-devel@gnu.org; Mon, 24 Jun 2013 23:11:04 -0400
Received: from mx1.mokafive.com ([38.99.58.15]:7315)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1UrJep-0008GG-4A
	for grub-devel@gnu.org; Mon, 24 Jun 2013 23:11:03 -0400
Received: from localhost (10.83.71.41) by mail.moka5.com (10.83.66.81) with
	Microsoft SMTP Server id 8.3.264.0; Mon, 24 Jun 2013 19:50:43 -0700
Date: Mon, 24 Jun 2013 19:50:39 -0700
From: Geoffrey Thomas <gthomas@mokafive.com>
X-X-Sender: gthomas@salmon-of-wisdom.skyblue-technologies.com
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Moving from Bazaar (bzr) to git
In-Reply-To: <1371924016.6521.24.camel@mattotaupa>
Message-ID: <alpine.DEB.2.02.1306241839240.8008@salmon-of-wisdom.skyblue-technologies.com>
References: <1371924016.6521.24.camel@mattotaupa>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="1393174855-1008360215-1372126405=:8008"
Content-ID: <alpine.DEB.2.02.1306241913290.8008@salmon-of-wisdom.skyblue-technologies.com>
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 38.99.58.15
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
X-List-Received-Date: Tue, 25 Jun 2013 03:11:07 -0000

--1393174855-1008360215-1372126405=:8008
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE
Content-ID: <alpine.DEB.2.02.1306241913291.8008@salmon-of-wisdom.skyblue-technologies.com>

On Sat, 22 Jun 2013, Paul Menzel wrote:

> Hopefully everyone will agree, that git is the most popular one in the
> FOSS world (Linux, freedesktop.org, GNOME, KDE, =E2=80=A6) and a lot of p=
eople
> are now familiar with the basic git commands. So using Bazaar is one
> more thing to deal with for new contributors before making a
> contribution to GRUB. (I know there is git-bzr-ng, but it is still one
> more step.)
>
> Talking to Vladimir and Colin in #grub, they did not oppose a migration
> to git and Vladimir asked me to bring it up on the list.
>
> Does anyone have experience with such a move and how to do it on
> Savannah? Could you please share these? That would be great.

I did a conversion via bzr fast-export | git fast-import a while ago for=20
my workplace, so that we could internally use git for development (so we=20
all don't have to learn yet another VCS). Our priorities have shifted so=20
we haven't hacked on GRUB for a while, but this thread inspired me to dust=
=20
off the conversion, and re-attempt setting up a cronjob to do the import.=
=20
I believe I now have it working and it should push new commits every hour:

   https://github.com/mokafive/grub

I'd be thrilled for GRUB to adopt that history -- let me know if it looks=
=20
reasonable. Until there's a move to git, I intend to keep the URL working,=
=20
so feel free to clone and format-patch from there. I'll try not to break=20
history, but if someone points out that something got mis-imported, I'll=20
fix that, which will involve rewriting history.

I haven't handled branches, because they don't look very active and=20
honestly I don't yet understand bzr branching. I think handling it is=20
straightforward, though, so I will figure that out if someone asks.

If you're curious about the details, the scripts I used for the conversion=
=20
are at the end of the email; consider them freely usable with no=20
restrictions. Here are the issues I ran into:

* For some reason, git packs the fast-import very, very poorly, causing=20
the .git directory to balloon to over a gigabyte (for comparison, the .bzr=
=20
directory is 21M). Running `git gc --aggressive` fixes it and drops .git=20
to more like 20M. Note that Github seems to preserve the packing you send=
=20
it, so if you make a new repo on the Github web interface, clones _from_=20
there will be gargantuan if you don't run the aggressive GC before the=20
first time you push. I don't seem to need to rerun the GC on incremental=20
imports, fortunately.

* A couple of commits (like=20
cjwatson@ubuntu.com-20110330103133-rwadssw622rhkogw / b38045f in my=20
import) seem to have an empty author name or email, when fast-exported,=20
but a valid committer. So I set the author to the committer.

* .bzrignore needs to become .gitignore, so I changed that in each commit=
=20
so that checking out older commits works reasonably. bzr has some built-in=
=20
defaults that git doesn't, that GRUB makes use of (like *.o), so I added=20
those. Also, .bzrignore itself was listed in .bzrignore, which strikes me=
=20
as odd.

* I couldn't easily figure out how to make filter-branch resume from a=20
certain point. Fortunately it doesn't take _that_ long to filter the whole=
=20
thing, and is consistent. I think you can do this with .git/info/replace,=
=20
if you really care, though.

There's nothing Github-specific about the import, so it should upload to=20
Savannah just fine. I can post the "marks" files, for converting between=20
bzr and git commit names, if people find them useful.

As probably implied by the fact that I did this, I'm a fan of moving, both=
=20
because git is significantly more popular and because I find the UI better=
=20
than bzr's (although that may just be familiarity).

--=20
Geoffrey Thomas
gthomas@mokafive.com

[gthomas@hobgoblin grub]$ crontab -l
0 * * * * chronic /home/gthomas/src/grub/import.sh
[gthomas@hobgoblin grub]$ cat import.sh
#!/bin/sh

set -e

cd ~/src/grub/bzr
bzr up
cd ~/src/grub/git
bzr fast-export --branch=3Dimport --marks=3D../bzr-marks ../bzr | git fast-=
import --import-marks-if-exists=3D../git-marks --export-marks=3D../git-mark=
s --quiet
git reset --hard
=2E./filter.sh
git reset --hard
git push github HEAD:upstream
[gthomas@hobgoblin grub]$ cat filter.sh
#!/bin/sh

set -e

export default_ignores=3D$(python -c "from bzrlib import ignores; print \"\=
\n\".join(ignores.USER_DEFAULTS)")

git update-ref -m "New upstream" refs/heads/upstream import
git checkout upstream
git reset --hard

dir=3D$(mktemp -d --tmpdir=3D${XDG_RUNTIME_DIR:-/tmp} filter-branch.XXXXXX)
git filter-branch -f -d "$dir" --env-filter '
     export GIT_AUTHOR_NAME=3D${GIT_AUTHOR_NAME:-$GIT_COMMITTER_NAME}
     export GIT_AUTHOR_EMAIL=3D${GIT_AUTHOR_EMAIL:-$GIT_COMMITTER_EMAIL}
    ' --index-filter '
     flag=3D0
     if git checkout .bzrignore 2>/dev/null; then
         sed "s/^\*\*\///" .bzrignore | grep -v .bzrignore > .gitignore
         echo "$default_ignores" >> .gitignore
         git rm -qf .bzrignore
         git diff .gitignore
         git add .gitignore
         if git show --pretty=3Dformat: --name-only "$GIT_COMMIT" | grep -F=
xq .bzrignore; then
             flag=3D1
         fi
     fi' --msg-filter '
     cat
     if [ "$flag" =3D 1 ]; then
         echo
         echo "[git importer: converted .bzrignore to .gitignore]"
     fi'
--1393174855-1008360215-1372126405=:8008--

