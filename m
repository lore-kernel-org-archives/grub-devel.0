Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NWvjC-0006VG-Iu
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2010 12:49:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NWvjA-0006UX-Hc
	for grub-devel@gnu.org; Mon, 18 Jan 2010 12:49:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NWvj9-0006Tr-AK
	for grub-devel@gnu.org; Mon, 18 Jan 2010 12:49:23 -0500
Received: from [199.232.76.173] (port=45429 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NWvj8-0006Tk-Pz
	for grub-devel@gnu.org; Mon, 18 Jan 2010 12:49:22 -0500
Received: from gator297.hostgator.com ([74.53.228.114]:54675)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1NWvj8-0005tE-31
	for grub-devel@gnu.org; Mon, 18 Jan 2010 12:49:22 -0500
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type;
	b=K/INxXZRkYJm4jV8q5eJH+qviy8/zZQ/Big+B2vhBIG/1JiYh+m8KAtz9lO9N9jhuaI6Ewbt8IYsgiTdqvAXN0BCAFMBmFAU5RxNkRGXoPkoz5MlYuIhfC53cQn7OXBH;
Received: from spk.venturedesignservices.com ([65.61.115.34]:56945 helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1NWvj4-00063l-3U; Mon, 18 Jan 2010 11:49:18 -0600
Date: Mon, 18 Jan 2010 09:49:15 -0800
From: Colin D Bennett <colin@gibibit.com>
To: BVK Chaitanya <bvk.groups@gmail.com>
Message-ID: <20100118094915.342a0469@svelte>
In-Reply-To: <d019d53c1001140131v7c451e56o9f21e3cd2d2eb3ea@mail.gmail.com>
References: <d019d53c1001140131v7c451e56o9f21e3cd2d2eb3ea@mail.gmail.com>
X-Mailer: Claws Mail 3.7.2 (GTK+ 2.18.3; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/6Kr3kgk8GMlLJC7zs=A_iFd";
	protocol="application/pgp-signature"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel@gnu.org
Subject: Re: Bazaar workflow for GRUB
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
X-List-Received-Date: Mon, 18 Jan 2010 17:49:24 -0000

--Sig_/6Kr3kgk8GMlLJC7zs=A_iFd
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 14 Jan 2010 15:01:41 +0530
BVK Chaitanya <bvk.groups@gmail.com> wrote:

> Hi,
>=20
>=20
> Attached is the initial version of workflow document for GRUB
> contributions.  I am yet to get right DVCS right, so I suspect it
> might have minor differences from what other developers are following
> already.
>=20
> Let me know your comments.
>=20
> GNU GRUB Workflow
>=20
> GNU GRUB project recently switched its VCS from subversion to modern
> distributed VCS, Bazaar.  Distributed nature of Bazaar provides much
> better support for working off-line and independently than Subversion.
> So GRUB developers now recommend below workflows for contributors.
>=20
> * For Occasional Contributors
>=20
> This workflow is recommended for users/developers who want to fix
> just-one GRUB issue.  This involves a trunk checkout, some local
> commits (as necessary for fixing the issue) and sending the patch to
> [[http://lists.gnu.org/archive/html/grub-devel][grub-devel]] mailing
> list.  GRUB maintainers would take care of committing it to the trunk.

I would avoid using the word =E2=80=9Ccheckout=E2=80=9D except when an actu=
al Bazaar
checkout (heavyweight or lightweight) is being used.  I think the
workflow you describe (avoiding checkouts) keeps things simpler since
checkouts behave differently than branches in some cases, and branches
with the =E2=80=9Cpull=E2=80=9D command can do everything that a regular ch=
eckout can.

> If any changes are suggested by others in the mailing list, developer
> can then implement them as many times as necessary and can send the
> updated patch.
>=20
> Note that, since GNU GRUB project is based on volunteer work, a patch
> may not immediately get committed into the trunk.  So after a patch is
> mailed to the mailing list and accepted by others, it is safe to
> assume it would be eventually gets committed to the trunk.
>=20
> An example workflow would look as below:
>=20
> #+BEGIN_SRC shell-script
> $ bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub grub
> $ cd grub
>=20
> # ... hack hack hack ...
> grub$ bzr commit -m 'fixed my issue'
>=20
> # ... ah, you forgot adding somefile ...
> grub$ bzr commit -m 'added missing somefile'
>=20
> # create a patch and send to mailing list
> grub$ bzr diff -r submit: > ~/my-issue-fix.diff

Why not use =E2=80=9Cbzr send -o ~/my-issue-fix.patch=E2=80=9D to create a =
merge
directive+patch+revision bundle?  The benefit of bzr send over plain bzr
diff is that individual revisions within the change are preserved,
which can provide richer history.  Merge directives can simply be
applied with =E2=80=9Cbzr merge my-issue-fix.patch=E2=80=9D.

As well as including detailed revision data (including file move/rename
operations), a merge directive also indicates to Bazaar the base
revision of GRUB trunk that the patch's revisions are made against;
making merging it much easier in case other changes have been made to
GRUB trunk in the interval before the patch is committed to trunk.
Bazaar will automatically do a real three-way merge with a merge
directive, whereas applying a patch with the regular =E2=80=9Cpatch=E2=80=
=9D command
would not have as much information and would make the user do much more
work in the even of a conflict.

It is also easy to discard sub-revisions when merging a revision bundle
into mainline, if for some reason the committer so desires.

> # update as per review comments
> grub$ bzr commit  -m 'updated as per review comments'
>=20
> # create a new patch and resend to mailing list
> grub$ bzr diff -r submit: > ~/my-issue-fix-updated.diff
> #+END_SRC
>=20
> Notice that GRUB 2 is =3Dtrunk/grub=3D directory, instead of =3Dtrunk=3D
> itself.
>=20
> * For Regular GRUB Contributors
>=20
> Regular GRUB developers are advised to work in separate branches for
> each bug fix or feature they work on.  They need to merge the trunk
> periodically into their branches until their work gets reviewed and
> merged into the trunk.  So it would be more beneficial to keep a
> pristine trunk locally.
>=20
> For example:

I would recommend or at least mention the option of creating a shared
repository before branching the remote branch.  Whenever a branch is
downloaded to a directory underneath a shared repository in the
directory hierarchy, its revisions are stored in the shared repository
instead of directly in the branch directory.  This means the you can
cheaply clone the branch (or download other remote branches related to
it, for instance) and the common revisions will not be duplicated on
your hard disk or re-transferred across the network.

Before executing the =E2=80=9Cbzr branch=E2=80=9D command, run =E2=80=9Cbzr=
 init-repo .=E2=80=9D in a
directory under which you wish to put your branches.  After this, all
other commands will be the same whether a shared repository is in use
or not.

> #+BEGIN_SRC shell-script
> # Make a pristine trunk mirror
> $ bzr branch sftp://username@bzr.sv.gnu.org/srv/bzr/grub/trunk/grub/
> trunk
>=20
> # Create feature branches from trunk
> $ bzr branch trunk feature-foo
> $ cd feature-foo
>=20
> # ... hack on feature-foo ...
> feature-foo$ bzr commit -m 'initial foo support
> # ... hack more ...
> feature-foo$ bzr commit -m 'more of foo'
>=20
> # create a patch for review
> feature-foo$ bzr diff -r submit: > ~/feature-foo.diff

Again I would strongly recommend using bzr send instead of bzr diff.

> # add code review suggestions
> feature-foo$ bzr commit -m 'added code review suggestions'
>=20
> # its too long, pull-in trunk
> feature-foo$ bzr merge ../trunk
>=20
> # resolve conflicts
> feature-foo$ bzr commit -m 'merged trunk'
>=20
> # send updated patch for review again
> feature-foo$ bzr diff -r submit: > ~/feature-foo-updated.diff
>=20
> # when review finishes, push it to branches
> feature-foo$ bzr push
> sftp://username@bzr.sv.gnu.org/srv/bzr/grub/branches/feature-foo
> #+END_SRC
>=20
> Workflow for multiple features would also look similar to above,
> except that pristine trunk checkout is not necessary.
>=20
> Sometimes it might be useful to push partially complete feature
> branches to bzr.sv.gnu.org/srv/bzr/grub/branches before it can be
> reviewed.
>=20
> ** Experimental Branch
>=20
> When a feature development is complete, i.e. code is reviewed and
> accepted, it goes through a staging branch, =3Dexperimental=3D where it
> gets tested for sometime before it is migrated into the trunk.
>=20
> This staging area would allow the trunk branch always in a valid and
> releasable state.
>=20
> ** Handling inter-dependent features
>=20
> Sometimes one feature may depend on another feature which is not yet
> merged into the trunk; in these scenarios also, it is advised to
> create all feature branches from trunk.  A dependant branch can pull
> in its dependencies appropriately.
>=20
> A dependant branch can be committed to trunk only after all feature
> branches it depends on are committed into trunk.  Any changes happened
> in its dependencies can be pulled in later by performing a periodic
> trunk merge.
>=20
> Taking =3Dbzr diff=3D of a feature branch can become tricky if it has
> merges from multiple feature branches, so developers should try to
> minimize such dependencies across features.
>=20
> ** Using Per Developer Branches
>=20
> GRUB developers can make use per developer branches to share their
> incomplete works with others or to be able to work from different
> machines at different places.  After creating a per developer branch,
> following /centralized/ workflow model using "bzr checkout" is
> sufficient.
>=20
> For example:
>=20
> #+BEGIN_SRC shell-script
>=20
> # Create a per developer branch
> $ bzr branch sftp://username@bzr.sv.gnu.org/srv/bzr/grub/trunk/grub/ \
>     sftp://username@bzr.sv.gnu.org/srv/bzr/grub/branches/feature-foo
>=20
> # Checkout a copy
> $ bzr checkout
> sftp://username@bzr.sv.gnu.org/srv/bzr/grub/branches/feature-foo $ cd
> feature-foo
>=20
> # ... hack hack hack ...
> feature-foo$ bzr commit -m 'commit message'
> #+END_SRC
>=20
> In this model, every =3Dbzr commit=3D updates the repository at the
> server.  In cases when internet connection is not available,
> developers can make use of "bzr commit --local" command to commit
> locally.

Do you want to mention how GRUB committers should merge features to the
official trunk branch?  I think the appropriate process, assuming
(1) either a merge directive or a feature branch provides the change
the we want to merge, and (2) we already have a local mirror branch of
GRUB's trunk branch:

  # 1. Update local trunk mirror.
  cd trunk
  bzr pull

  # 2. Merge the feature branch or merge directive.
  bzr merge URL_OF_BRANCH
  # (Or bzr merge /path/to/merge_directive.patch)
  # If there are conflicts reported, fix them and use =E2=80=9Cbzr resolve=
=E2=80=9D to
  # mark them as resolved.
  [ make grub ... and test it ]

  # 3. Commit the change locally.
  bzr commit

  # 4. Push to the upstream trunk.
  bzr push :parent
  #   (The :parent argument can be omitted after the first time you do
  #   this, since Bazaar will remember the given location from that
  #   point on as the =E2=80=9Cpush location=E2=80=9D for the local branch.)
  # Note that in the unlikely event that someone happened to commit to
  # upstream trunk in the meantime since you did =E2=80=9Cbzr pull=E2=80=9D=
, Bazaar
  # will tell you that the branches have diverged.  You should try
  # again, doing =E2=80=9Cbzr pull --overwrite=E2=80=9D and go back to step=
 2.

When you are done pushing your change to upstream trunk, running
=E2=80=9Cbzr missing=E2=80=9D in your local trunk mirror should indicate th=
ere are no
extra or missing revisions in your local trunk.


Good work on the document!

Regards,
Colin

--Sig_/6Kr3kgk8GMlLJC7zs=A_iFd
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAktUnxsACgkQokx8fzcGbYfWoQCfbsZitGPnSstUe3PhmeKm8VZ7
qVoAoJ4SNuDPQFG47nwdqT/R92QHF/++
=iqzV
-----END PGP SIGNATURE-----

--Sig_/6Kr3kgk8GMlLJC7zs=A_iFd--


