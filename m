Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lAQPr-0006yZ-NI
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2021 23:50:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37800)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lAQPp-0006yO-Os
 for grub-devel@gnu.org; Thu, 11 Feb 2021 23:50:50 -0500
Received: from mail.archlinux.org ([95.216.189.61]:39432)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lAQPn-0004xF-0V
 for grub-devel@gnu.org; Thu, 11 Feb 2021 23:50:49 -0500
To: grub-devel@gnu.org
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-rsa; t=1613105443;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1wYgwx59N8JbJGyihJ/A4JcreUEfnPvAA569LJoCmto=;
 b=Dn/0RGdNCGY7ReNJZrKIEq0id3dt4pcQ5WV6cIuRw4Jogc1rjq9ki7q+rZjUs1N+sIX1Cp
 aKYXTWOUlG2+p70b0O44hUPaF0r1HYMkON6rjozSBb7ipvKaXfSZkymEIvbNUicRrJgvbm
 k0L2JnhOaoS8XOJ6esqu0ffzSLKJKd2vSi9gk6ycSsyZ/cPpofF1j7Ih7szBBNgQi6xM4s
 ZPTPIqfTH4Vtn1JE3INCZbs+azMUQItgPeNVsELX+IexGH4BU6eQlCoDErW1MNJwzV1kxB
 j9t2MPxsrg1YN9+d+iHwKWj69RwIa+2BryeqSgovzsyXXcr7YWp96ulLNb0S92jIpvyn1D
 5dLIbaOSNEYtJjk/8YU9NJzrANxZ8iMLZB3UoTmlLT6r4qB+hOd1wCsPk8fmZbU5ilYRBq
 xj3A+HoHyB9rgQoxU3LAA8ynT1QvO0/pj50RN38J703eCaQL79muezOvP87QlC1qJgtxT4
 zc0qBe030pdwu8BdJRb6bqzOTmj/HzeiQH0e4FzRSJpING5NmCWCKRhBDWfD8vtfJUX+gi
 bNSB9X623Vg+Sw0D23pQ8XqUjpx5SkVn8LGFCf+qJmTMiFkyFUlBBFs5h9ZmV1qG1YCCeZ
 IrNnIgplLY/HNkxdIQ/BKHZ7IOAy4ueRLyuo+tChdTUS+rxNqES1w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-ed25519; t=1613105443;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1wYgwx59N8JbJGyihJ/A4JcreUEfnPvAA569LJoCmto=;
 b=Mq20U3velFILqlQR1hGi1eHSTgf2sfglSF11Y7bgH8zzytttt/xcnPruc45idFZ9e9VIHQ
 0wnx9dfTJGslopCg==
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
From: Eli Schwartz <eschwartz@archlinux.org>
Subject: Re: RFC: Grub project management
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
Date: Thu, 11 Feb 2021 23:50:38 -0500
MIME-Version: 1.0
In-Reply-To: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="KTbihhWNCDBSDoKqcQHkUR5l1mAjr1kyu"
Authentication-Results: mail.archlinux.org;
 auth=pass smtp.auth=eschwartz smtp.mailfrom=eschwartz@archlinux.org
Received-SPF: pass client-ip=95.216.189.61;
 envelope-from=eschwartz@archlinux.org; helo=mail.archlinux.org
X-Spam_score_int: -49
X-Spam_score: -5.0
X-Spam_bar: -----
X-Spam_report: (-5.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.569,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Feb 2021 04:50:50 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--KTbihhWNCDBSDoKqcQHkUR5l1mAjr1kyu
Content-Type: multipart/mixed; boundary="60NNKZIoWXjidI1GAy9QKsy79wkX6ACOT";
 protected-headers="v1"
From: Eli Schwartz <eschwartz@archlinux.org>
To: grub-devel@gnu.org
Message-ID: <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
Subject: Re: RFC: Grub project management
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
In-Reply-To: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>

--60NNKZIoWXjidI1GAy9QKsy79wkX6ACOT
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 2/11/21 10:53 PM, Glenn Washburn wrote:
> Hi fellow GRUB developers,
>=20
> I want to start by recognizing that most people who are involved with
> the project maintenance are doing so on a voluntary basis (or at least
> that's my assumption) and people have busy lives. Its a mostly
> thankless job, so thank you guys for all the time spent keeping this
> essential project alive. I hope that the following will not be construe=
d
> as judging anyone, but merely taking account of where we've been, where=

> we are, and how to move forward.
>=20
> TLDR; Check out https://gitlab.com/gnu-grub/grub and do merge requests
> with changes rebased on to feature/gitlab-testing against
> feature/gitlab-testing to get automatic CI testing.
>=20
> I believe I speak for more than just myself when I say that the current=

> development process leaves much to be desired. GRUB has been in a
> feature freeze since last March, with the release being pushed
> rescheduled several times and now looks like its projected to be in
> March (assuming its not pushed back again). I get the impression that
> Daniel is overloaded with non-GRUB responsibilities. I also wonder if
> part of the issue is concerned about making a release which he believes=

> hasn't had sufficient testing.
>=20
> Daniel, could you please clarify what needs to be done to get the
> release out the door and what the community can do to help expedite
> this process?
>=20
> In the meantime, patches are being sent to the list which will not be
> considered for acceptance until the release is out and feature freeze
> lifted. Does anyone believe that someone is going to go back to last
> March and check all the submitted patches to see about including them?
> I judge the answer to be no. So patches will be continually falling
> into a blackhole. What we need is an issue/merge management system so
> things don't get lost, or can easily be found.
>=20
> GRUB currently uses the Savannah GNU project hosting site. And while I
> love GNU philosophy and the role that Savannah has played for free
> software projects, it is showing its age and not ideal for a modern
> development process. My two big pain points is that it does not do
> merge requests and the bug tracker is an unpleasant experience when
> compared to modern ones. If you've ever tried to search for a bug,
> you'll know what I mean. So unfortunately, I think its time to say
> goodbye Savannah.
>=20
> Another issue, as I see it, is the testing. The only testing that I'm
> aware of is the travis CI, which is only a build test, and Adrian's
> testing for debian, which does do the make check tests but is missing
> filesystem testing and qemu tests for most architectures. Ideally, the
> make check tests should be done within travis, but we're not there yet.=

> This process feels closed and non-transparent to me, which I find
> undesirable in general, but especially so for a free software project
> which is the corner-stone of the linux community. And I'm not saying
> that that is intentional on the part of those working on those tests.
> So, for one, it would be nice to have publicly accessible the status of=

> Travis runs. And may be it is, but why isn't it obvious?
>=20
> Based on what I've gathered from the list and private conversations
> (which isn't much), the travis is only really run as a prep for making
> a release. If that's true, the process fails to use the main point of a=

> continuous integration system. I would like GRUB to get to a place
> where every commit is run through CI (at least the build test). In the
> short term, it would be nice to kick off a CI job every time master
> changes.
>=20
> It would be even more nice if we could integrate the merge tracking
> system with the CI system so that merge requests automatically kick off=

> a CI job to see if the proposed changes pass both the build test and
> functional make check tests.
>=20
> I believe, and my sincere hope, is that by resolving these issues we
> can speed up the development cycle. I have a lot of changes that I've
> been waiting months to submit to the list. I don't think it should take=

> a mountain of patience to get changes accepted. The GRUB project and
> its users are worse off for it.
>=20
> It is in consideration of all the above that I've setup a system on
> GitLab that addresses all these concerns and more. I also believe that
> GitLab was founded as a more ethical company that would be
> more compatible with a GNU software project than most other project
> hosting sites. I chose to use GitLab's builtin CI because it has what
> appears to be unlimited free resources (although resource constrained
> to an extent) for open source accounts.
>=20
> I've setup an unofficial GNU GRUB group and project repository at
> https://gitlab.com/gnu-grub/grub. It is currently configured to mirror
> the official repository. I have created a few merge requests that are
> real examples to show what the process would look like.
>=20
> The most important merge request is the one adding the GitLab CI
> feature (https://gitlab.com/gnu-grub/grub/-/merge_requests/2). This is
> a merge request created from a branch in the repo, as opposed to one
> from a fork. Because it has the .gitlab-ci.yml file configured to run
> the CI on merge requests, a "Detached merge request pipeline" is kicked=

> off. The results of that can be seen on the merge request page with a
> link to the pipeline and jobs so that failing jobs can be quickly found=

> and debugged. The last job in the pipeline outputs a summary of
> architectures for which "make check" tests were run and different kinds=

> of test failures, for a quick overview. Importantly, the GitLab CI
> config runs "make check" tests successfully for 8 targets: arm-efi,
> arm64-efi, i386-efi, i386-pc, i386-qemu, powerpc-ieee1275,
> sparc64-ieee1275, and x86_64-efi.
>=20
> Another merge request is titled "Add basic support for xHCI USB
> controllers and non root xHCI hubs." As noted in the description, this
> is a patch series I took off the list authored by Patrick Rudolph. The
> merge request pipeline fails for the x86_64-efi build, but all the
> others succeed. I suspect that the gcc being used (10.1.0) is newer tha=
n
> the one developed on and this gcc may be grumpier. These errors can be
> fixed, the pushed to the same branch and another CI job will be started=

> to test the updated merge request automatically.
>=20
> Until the GitLab CI feature is merge into master, merge requests should=

> be rebased onto the feature/gitlab-testing branch and merged requested
> against that branch (not master). This is needed so that the merge
> request does not show the GitLab CI commits as part of the merge
> request. Once the GitLab CI feature has been merged into master, merge
> requests can be off master and against master, as one normally would.
> One can see that this has been done for all the current merge requests.=

>=20
> For patches that people don't want to disappear on the list, I think a
> merge request can help mitigate that. Also since the merge request is
> effectively a whole commit tree, instead of some free floating diffs,
> we can know precisely which commit its based off of (master? or last
> stable?).
>=20
> This is not intended to change the current patch submission
> requirements for the project. Patches will still need to be sent to the=

> list and will be reviewed on the list. I think for non-trivial patches
> it should be required to make a merge request as well so that the CI
> passing is a requirement. I hope that by enforcing a passing CI that
> maintainer and reviewer time is saved by ensuring that patch series
> pass the sniff test.

Sending patches to both the mailing list and a gitlab repo "for CI
purposes" seems confusingly redundant.

It would probably make more sense to use a patchwork configured to run
CI on incoming patches, and maybe even respond to the mailing list with
status reports.

e.g.

https://lists.sr.ht/~sircmpwn/sr.ht-dev/patches/20108

(Using a patchwork also prevents patches from disappearing!)

> This is currently not officially part of the GRUB project, so creating
> issues, for instance, should still be done on Savannah. I'll be sending=

> out a patch series to the list soon with the changes used to integrate
> GRUB into GitLab's CI.
>=20
> If you've made it this far, congratulations! I hope we can put this to
> good use and help speed up GRUB's development cycle.
>=20
> Glenn


--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--60NNKZIoWXjidI1GAy9QKsy79wkX6ACOT--

--KTbihhWNCDBSDoKqcQHkUR5l1mAjr1kyu
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEYEETBMCdNmKDQO7/zrFn77VyK9YFAmAmCR8ACgkQzrFn77Vy
K9ap9A//VOjme6Nt3jadJmglC2+Y+bS26w43TMd2qq4+sXXT/1Gp44QhzMtR9N0M
3zgmo+qgV1cfF9C5pZSverEZGt7nKCd5GuGKE6LqMuONk/r2mI6ePqqm8XcPl0QG
qtmkopQbt+LwNuIT+V/kMR/VM5CaS/msHvS6NQPmflqpfgQYzUsqMjuSFw8z5wjI
kMAhJCsSM22NnCUl/62oPk2PyR2B4I1VIhDeESjk5LaMJKXlFP6xcZGHl6KePeZG
qE7Anj5uNlF2rWvTbPi/NexV65qFmanPy4j2CtVYe3w6sQdNIP3xkbBGbappymkw
bkhSUPJp5Kt2YD/Bwe4c6KmRmlUkR7cUBrotNdmERJgziY9eWobZieXCAzRRKVNe
GL9bc8oiRUZcN1x0e3k2/2D63V5LXRyqJgS65hDFKhHUDvTIxLj3rM22l2U27fvl
kAp1IAV5drRLCW7qCpsJmO21elHyWMWQVTGaB3dtzOAMmnPQRXLOWpnBt1UhzQsD
z5yYp3NrQ4FRA9jcdfMs0UmmDRCm3tVFEQtdjltmZJ65UvW4TVFJk89HzR8+fDPg
Eqnpn/fP2lOWYB4rhbYdnKR0bgSNM9xLR5jaaUrqvKJgVrK80wXbel5zftfNvZcK
y1axFV8pebn1oSA1Iv+fCA76cWGLGkpJh07JgU5zKgbykXycKCw=
=w+un
-----END PGP SIGNATURE-----

--KTbihhWNCDBSDoKqcQHkUR5l1mAjr1kyu--

