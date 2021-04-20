Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYx4F-0002TS-09
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2021 16:33:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36048)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lYx49-0002TJ-52
 for grub-devel@gnu.org; Tue, 20 Apr 2021 16:33:50 -0400
Received: from mail.archlinux.org ([95.216.189.61]:59936)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lYx45-0003PJ-0q
 for grub-devel@gnu.org; Tue, 20 Apr 2021 16:33:48 -0400
To: grub-devel@gnu.org
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-rsa; t=1618950822;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=8sGhXMUcWbPkCsbLJAeOS8cGhD+iAteaOaYOcPpNm00=;
 b=iM+Oey+Qmx89zmKcy9dIqAOLfFjzbncAUODhZck6fWldk444fszbI48edu/1osXGNVmb3r
 QKkCchvUgHgE8jnrRZHC7RWqnyPXz9GjA2pGHmSLrHK3pwtuCsneLg80Pu3tbJoUbvjoSG
 2G5sJg62L0zhVt1yOYVT5BljGzNjigPUGXAWyNjJ6FtOjUrKRMDCGrGKfuWB/OIadTS8K4
 yYDLtsPqq6zZjM9BhtOq4UHcjcesdLVbue/E/pUYC7vEQja58RUrjhCUema0p6skQbwj++
 oCA/BW8lleBtNoiS+WG3n1+sDR7zqA1LLM3ONoMet3ZwNZS4Gr61y9hf43ikXEPAoUYWSW
 pYN313vlBmRwApgGfvyWUvCy5nEH/sMZ5ZsZNXgEXmmq+iwrjrZXtuyENJVJ8DwdOJBT7l
 08lLOuzLsYh3tYG6Z0yHUTlsz4BGviM/LL3YlNUfuBg9vnxCenc6vSbs3EhlDs3pSB80QO
 rT7VXwPX9nlYAdeA6lgBEOGW3mjnZC2s6WZAcKVU7kuOibdNov7pv8coJ4l8QqLT8mciDa
 fC2DLjmiVIWiyuz5j4q4dJDU1ZZpOi7SamHEbCWqDK5R9TR+UnTgN4HL99dZ8DA5qCCVdA
 GOU50TpMj/3AZndTv6euayVPrvFykFdOz1mUdd7sGy3tvSBhrUV5A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-ed25519; t=1618950822;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=8sGhXMUcWbPkCsbLJAeOS8cGhD+iAteaOaYOcPpNm00=;
 b=YEMRHo2BzetPOUzjXKBW8HoHPuh0fZRK05YIR6o90n0ILeKURbqeO/1fWCrUJpNrti75OO
 LTENdMDjUaknwMCQ==
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
 <ab89f445-2c34-436b-11a5-943f07046de1@slint.fr>
 <20210420135316.z5y4hukixhgkkp6w@tomti.i.net-space.pl>
 <3159d36f-be1c-5d8e-e5f5-3a1a5acac4a2@slint.fr>
 <f7a9cebc-fa0f-27d1-5de9-d80e5938eb6c@physik.fu-berlin.de>
From: Eli Schwartz <eschwartz@archlinux.org>
Subject: Re: GRUB 2.06
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <8f09b519-c8fb-a1af-0daa-3a249c0538da@archlinux.org>
Date: Tue, 20 Apr 2021 16:33:37 -0400
MIME-Version: 1.0
In-Reply-To: <f7a9cebc-fa0f-27d1-5de9-d80e5938eb6c@physik.fu-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="MGXP46YKCRwuUxJLzzH2uREYQEaHm0y57"
Authentication-Results: mail.archlinux.org;
 auth=pass smtp.auth=eschwartz smtp.mailfrom=eschwartz@archlinux.org
Received-SPF: pass client-ip=95.216.189.61;
 envelope-from=eschwartz@archlinux.org; helo=mail.archlinux.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-List-Received-Date: Tue, 20 Apr 2021 20:33:51 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--MGXP46YKCRwuUxJLzzH2uREYQEaHm0y57
Content-Type: multipart/mixed; boundary="nXNuj99Jngq1Yl5ZTN39ODOUysMpftvQ3";
 protected-headers="v1"
From: Eli Schwartz <eschwartz@archlinux.org>
To: grub-devel@gnu.org
Message-ID: <8f09b519-c8fb-a1af-0daa-3a249c0538da@archlinux.org>
Subject: Re: GRUB 2.06
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
 <ab89f445-2c34-436b-11a5-943f07046de1@slint.fr>
 <20210420135316.z5y4hukixhgkkp6w@tomti.i.net-space.pl>
 <3159d36f-be1c-5d8e-e5f5-3a1a5acac4a2@slint.fr>
 <f7a9cebc-fa0f-27d1-5de9-d80e5938eb6c@physik.fu-berlin.de>
In-Reply-To: <f7a9cebc-fa0f-27d1-5de9-d80e5938eb6c@physik.fu-berlin.de>

--nXNuj99Jngq1Yl5ZTN39ODOUysMpftvQ3
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 4/20/21 1:48 PM, John Paul Adrian Glaubitz wrote:
> I think it's reasonable to expect from a distribution that they
> backport upstream fixes, at least in Debian, openSUSE and Fedora, it
> isn't a problem.

I think it is unreasonable -- backporting upstream fixes is a sign that
upstream software has failed to be usable out of the box, and needs to
release more often.

If a distro is being *forced* to backport 200+ patches, we've officially
entered the Madness Place:

https://build.opensuse.org/package/view_file/Base:System/grub2/grub2.spec=

lines 174 - 395 (9 pages of source files, most named 0001?)

https://src.fedoraproject.org/rpms/grub2/tree/rawhide
carefully numbered list of patches 0001 - 0198

https://salsa.debian.org/grub-team/grub/-/blob/master/debian/patches/seri=
es
patch series of 219 patches

=2E..

I'm sorry? Claiming that distros "are capable of backporting, therefore
it's reasonable to expect it is their job to do so" is completely
missing the point.

Claiming that for these distros "it isn't a problem" to roll a patchset
for elaborate backport lists, based on I guess the evidence that they've
done so, unjustly conflates "we like doing this" with "we were forced to
do this with much gnashing of teeth".

I can't point to citations where either one has been said, but I somehow
doubt the former viewpoint is the one distro maintainers are holding.
(Well, I'm given to understand Debian maintainers seem to actively enjoy
having many patches. So I guess I shouldn't be *too* surprised that a
Debian Developer is insisting that people maintain downstream patches.)

"Basically insulting except not outright" a person who would like to see
more frequent (read: any) maintenance releases because I dunno, clearly
they're just irresponsible at running a distro if they're afraid of
importing 200 patches in one go, is kind of really bad.

This is a real problem that grub really has. Whyever that might be a
problem (the standard reason is lack of developer time) can be seen as
forgivable, because software development is hard and all too often
unrewarding, and demanding more releases may not actually be feasible in
practice.

But I'd really, really, really like to NOT see victim blaming and
holding the current state of affairs as some kind of joyous ideal which
must be held sacred, because pooh-pooh anyone who dares post to the list
merely asking if such a thing might be possible -- it's your own darned
job, noob, stop being unreasonable and lern2patch, reasonable distros
will reasonably patch.

(I think it bears mentioning again -- 200+ patches. *200*. At what point
is there more patches than source code?)

=2E..

Anyway, a grub 2.04.1 would have been fantastic 6 months or a year ago.
At this point, people should just use 2.06-rc1, there is not much point
in trying to stabilize a maintenance release in the middle of the
freeze/RC cycle for 2.06 as the same effort is better spent getting 2.06
out the door.

But I'm pretty sure there have been previous threads discussing the hope
of maintenance releases, and a tentative statement by the project
maintainers that they will try to do so going forward.

So hopefully the situation will be better going forward.

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--nXNuj99Jngq1Yl5ZTN39ODOUysMpftvQ3--

--MGXP46YKCRwuUxJLzzH2uREYQEaHm0y57
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEYEETBMCdNmKDQO7/zrFn77VyK9YFAmB/OqIACgkQzrFn77Vy
K9a/Lw/8Cou1kyb7sEXg1Z2fj4cGZh4BWfd8NwBozRl9ckzSelAdg4Mep+CQRlrs
sbY3fv3TCF2YcJt++hS6RkpcfLsOxjDFv7y8sE2zX2gYAxYkepRnvp7+A2DloW99
TmEDuYxy+4YdWIZHgBVyHhjdTo/3xUwTw8eDDx6cpkohTORFxeRtOE/L/C8IaniP
6oIcMn5AJcbmCARd7EBR7U1dmN+JW4pfbmAUOeTFzvlK8TdpZchmMv63FxtHwvWY
ckRGHZU30KbCVZgxwCcrG8glMCGA62A4n2ggtVToGnkPqj4JxXtYRquOHzA1m3qW
vIGJaJlHs5XKumpV0H0nxQP7oXv4x60/csmfPHuRxIQfFDpgPy8ZMkI2fqISegRC
ySZfK7FgxX9Z/zotaM81zSgXEfqS2fS1gVTdwtCIxv4u6VYjAeXD+ROlQiZekVf5
rZWc0BZifiXpH9juoSfFrUy3ZGps8tJp4J3oKigrTBSbnoWDTYaf5qwAF0TzE+1b
L6E1ff2GHGYBz66SnEr6LYvMFjNCJAf6TMcIamI/6WmH+XkDWWXhCMKsplc32CAH
zzH9TugrUtPQyryYOwZGZqWrlVG4uNH7+KDbBlEQJVbApsqCYy1OF5Zi048UdGIj
RcD6i67cAoSKt0fAmtDBszEOEJ5hQgnfNzqHqNkcW9sNjfk9vGU=
=L6+U
-----END PGP SIGNATURE-----

--MGXP46YKCRwuUxJLzzH2uREYQEaHm0y57--

