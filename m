Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lB5qq-00026K-OF
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2021 20:05:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46026)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lB5qo-00025F-Bw
 for grub-devel@gnu.org; Sat, 13 Feb 2021 20:05:27 -0500
Received: from mail.archlinux.org ([95.216.189.61]:34214)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lB5qm-0003Ss-2y
 for grub-devel@gnu.org; Sat, 13 Feb 2021 20:05:26 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-ed25519; t=1613264718;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=GG0mquu08i6PD2U27ovUq0yTY3EKJhFc9uHt7JPlcBE=;
 b=YjzCX3ab1mlWEeSO3lhQh52WTmGWfisoKilK2qfBiR2aOJB07fpHUGnmnazfDeouI14GmK
 mYkLuNZllVJJY9BQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-rsa; t=1613264718;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=GG0mquu08i6PD2U27ovUq0yTY3EKJhFc9uHt7JPlcBE=;
 b=SUvaUNYcY3PHBduGCbRBkNn9LWTY7D8oS0WO3tlyDkwnW84KmgIYmXOjjKXGyFZs4E07s/
 24K83IloX441vhOqzk++m6LKjkjSOVX7IMkazd+IIN7FL2USRsHXiyKobmIMFKKCprwaR4
 sKon+F1cKyINivQBhIy6N5dcZ29wnpghuIYz8dYkMHBiXXcqgXB5YDQGBkZzKKuVwmfZSK
 ScHDSac/5cjN4Tln66E0JS434fLZ1LyAxPagt8LMOtiRufPj2a0jiaJa91rrMgeVThxj0X
 0iSviDSNwxkQathMnds6EgvHs3t1dFvL5HSJt99w3IW7CxuqU/qzKlcDKRPAUHJ1xsLHT4
 trHHHmzW0vpt+izAZoClkTb/nyfjhKvIBl52ECmZ0pIrYxHzDcEgd7hVxtLjrLmEb8QbCT
 o5ptwFvq3oDMupy8Y8G7sRFxF5ajlXVsGwCd9zzf1krARMQEjKXDIlIubgYJT3wmeCNRK5
 DhCHr/9Qf48rHnnuhdPnwB7RuPbyaAot4gtS44us8R+iIGLYL8p2Ge3B/cRiQUVQo0QFQj
 82lrFsT+g3if8N/NjPx0KTeoRJb7OJ6/PD4skkpvnwV+jHsdgCooPWIydcfqOqj84HtY3j
 n/zi1uGQfRt3Al5UY884OH7mUxJwacwPBVvWXQt70bGomuZk2BgA8=
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
 <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
 <babe7ea8-599f-93f4-b253-edda80fc1cc6@archlinux.org>
 <20210212220011.584d4ba0@crass-HP-ZBook-15-G2>
From: Eli Schwartz <eschwartz@archlinux.org>
Subject: Re: RFC: Grub project management
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <1ef7d51c-26d9-2bbd-f9ea-9b35bd889469@archlinux.org>
Date: Sat, 13 Feb 2021 20:05:11 -0500
MIME-Version: 1.0
In-Reply-To: <20210212220011.584d4ba0@crass-HP-ZBook-15-G2>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="Ws6mASy1K9PWk7IWujBx5ib8DtRpiitRD"
Authentication-Results: mail.archlinux.org;
 auth=pass smtp.auth=eschwartz smtp.mailfrom=eschwartz@archlinux.org
Received-SPF: pass client-ip=95.216.189.61;
 envelope-from=eschwartz@archlinux.org; helo=mail.archlinux.org
X-Spam_score_int: -49
X-Spam_score: -5.0
X-Spam_bar: -----
X-Spam_report: (-5.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.57,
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
X-List-Received-Date: Sun, 14 Feb 2021 01:05:27 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Ws6mASy1K9PWk7IWujBx5ib8DtRpiitRD
Content-Type: multipart/mixed; boundary="Ts3n93SO1leRasxgBYg4Z7V68nTHKxp99";
 protected-headers="v1"
From: Eli Schwartz <eschwartz@archlinux.org>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Message-ID: <1ef7d51c-26d9-2bbd-f9ea-9b35bd889469@archlinux.org>
Subject: Re: RFC: Grub project management
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
 <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
 <babe7ea8-599f-93f4-b253-edda80fc1cc6@archlinux.org>
 <20210212220011.584d4ba0@crass-HP-ZBook-15-G2>
In-Reply-To: <20210212220011.584d4ba0@crass-HP-ZBook-15-G2>

--Ts3n93SO1leRasxgBYg4Z7V68nTHKxp99
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 2/12/21 11:00 PM, Glenn Washburn wrote:
> I poked around on a sourcehut account a little and its not obvious that=

> can can integrate with an existing mailing list. It looks like it
> expects to host the mailinglist. I'm thinking there might be a way to
> configure it act like a peer mailinglist, where it would receive
> email from grub-devel and emails it received would be sent to
> grub-devel.

You can import mailing lists via mbox and switch over; I think you can
probably talk to sourcehut to figure out mirroring (I think by
subscribing a sourcehut mailing list to another mailing list)?

> Reading more about patchwork, it seems to have its own set of issues,
> partly revolving around using a mailing list of development as we do.
> see: https://lwn.net/Articles/773456/

No, that's not "partly". That's just an argument against mailing lists.
They note that the ozlabs patchwork project does not know if a patch is
accepted or rejected, which is actually false -- you just need to update
the status separately. The sourcehut lists patchwork-equivalent supports
this, but also supports sending an X-Sourcehut-Patchset-Update header
when replying to the mailing list, to update a patch status (e.g.
"thanks, pulled"), and intends to eventually support automatically
detecting patches applied in git and mark them as applied.

"It is also hard to keep Patchwork in sync with multiple inboxes, so it
is not well suited to group maintainership."

I don't... even understand this sentence, so I couldn't judge its accurac=
y.

"Because of the mailing-list-based workflow, more spam has to be created
to give that feedback on the build and test status of patches. Patchwork
does show CI status but it is not necessarily obvious since it is also
buried in results for patches that are not relevant for various reasons."=


I didn't realize for CI to give feedback via mail counts as "spam".
Aside for that, it's literally repeating the "patchwork bad because no
'patch is accepted' status". Which I've already pointed out is dead
wrong. Patchwork automatically filters out and default-hides patches
marked as applied, so you don't see them. A well-maintained patchwork
only shows pending patches (and their CI status too!) -- you just have
to, well, maintain it.

Overall, the ONLY conclusion I can come up with from your link is
"mailing lists are bad for development because patches via email are
distasteful". Which is a valid opinion for one to hold -- not everyone
likes mailing lists, not everyone *needs* to like mailing lists -- but
it's not really a useful opinion to try convincing people who like
mailing lists, to ditch them.

>> Aside: the evaluation is *very* critical of gitlab.com, though it
>> considers self-hosted gitlab CE should alleviate a bunch of the listed=

>> concerns.
>=20
> That evaluation wasn't clear on where the captcha was used. I can't
> recall ever seeing a captcha on their site, certainly not on a regular
> basis. I wonder how hard the GNU position would be against using GitLab=

> in the manner I suggest (modifying my original comment about requiring
> merge requests for CI, but having it optional). Most of their
> complaints seem to be around javascript. Would that be alleviated by
> using scripts to do things via the API?

I doubt it. https://www.gnu.org/software/repo-criteria.html is rather
clear that requiring javascript for the site to work well is inherently
bad even if it's LibreJS-compliant (but is somewhat neutral on the topic
of whether optional, libre javascript for people who unfathomably *like*
it is evil)... and saying "well, we will never ever visit the site, only
use scripts to interact via the API" is quite missing the point, I'd
say. Do you expect people looking for CI status for patches to not visit
gitlab.com, only run a script to curl CI status over the API?

I'm not personally familiar with the captcha argument, and honestly, my
personal standards on multiple repo-criteria counts are lower than the
GNU or FSF projects. :)

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--Ts3n93SO1leRasxgBYg4Z7V68nTHKxp99--

--Ws6mASy1K9PWk7IWujBx5ib8DtRpiitRD
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEYEETBMCdNmKDQO7/zrFn77VyK9YFAmAod0gACgkQzrFn77Vy
K9bQMhAA447LqDnS1m3xeJxTctgczmsdfJudgnHe6C70uK4Kwlxn7/H4Msfh4N0G
8NGDhDUM7PMq04hl3LRpN3tq87ekbaHF8c/djohwugnSGRzke3SSxqe/Nj/MtHjN
6znC1h18kfopO2C2N6MfjLr3+bRQFiL1YyamUcymhpgUqvM2OgakJmLgj5GIygS/
vQLeaPYggozQ34bFiwwSH6kYbl13xxAJTZR0vvySQ3TvUWh8zO8A4rlxSE1xbbEW
pPVxyqPbIi157UfbIPkY7TdaicajW2Mwd0YqBgoUPNlfXdIRhvV17ckcep6SYPpm
HmPhyd3Wbgo5Vb3cVf7ddMNEll0ELuLnCHNVNBNJuantF/tPAGWvhlZtlYLijZ/b
RvRvwJDFYSaGTVRVbetV5ZdfpG/jVvZ/31biJG45DgxXMlJlEUWTtk5QS0olLtze
ec6A+QdGuembADHe6vmBCz0bQFUSOoYcCVhcVT1K8az+QgKbqM5AEBfC5OVmvQJg
PQ+a5TeC2qvNqfljk+AN3Lhw7ymf4gIcaZcfPLg8NhKUrgKCiSLasvi/a6Ev8GSO
c1NPmv8qJR3KFHJNyrCW8RBrs3kJR/RM5ZLGM4oNvX2PpH6oEPYejki9O7uJvqrG
raTENV7eqBcJe6EvSb5A65ZOBzWU1Lw+iTHum8OWqj+iLXYG+Ew=
=YY4F
-----END PGP SIGNATURE-----

--Ws6mASy1K9PWk7IWujBx5ib8DtRpiitRD--

