Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjNH8-0008G0-Eg
	for mharc-grub-devel@gnu.org; Thu, 21 Nov 2013 00:58:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54741)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VjNH1-0008Ev-Jq
	for grub-devel@gnu.org; Thu, 21 Nov 2013 00:58:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VjNGw-00064Z-4C
	for grub-devel@gnu.org; Thu, 21 Nov 2013 00:57:55 -0500
Received: from mail-ee0-f46.google.com ([74.125.83.46]:50215)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VjNGv-00064P-RB
	for grub-devel@gnu.org; Thu, 21 Nov 2013 00:57:50 -0500
Received: by mail-ee0-f46.google.com with SMTP id c4so4476274eek.33
	for <grub-devel@gnu.org>; Wed, 20 Nov 2013 21:57:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
	:references:mime-version:content-type;
	bh=cD0MxBcyYEwXmkYWC1lfeWRXCqGcQGXiWCRez+og/20=;
	b=Jz9pmLDA5A88gxFbTSP8tjsPV8fco7Ma+sXa66ZGXYyGF0hHr+pFBeJ22sMFPGkNct
	a5vAm7RQr09FfwRLiQJ1x6OtC72aXNKxNedpnoVifWQ/7bsXLoSmpdYfCRne8hPp8hRh
	CvduNWn6tih4lkVbUGU+fvtoOTqqRA5B6sH3fU6mkD91NpI9c5lB7MJuBnzJzg6vanVV
	kJ1KIfjJCQKSepSSzTau72olf5Z44F/D7O2PmQeu+fm6juVE/ZF8ptHXolSQVQ1i7Hw7
	3gdp53CCvMcro72WUkmPBvzXFjm62m/9bRgJzPACCEPIaMPc9v4fOzk3qBO3HULQPo70
	X0PQ==
X-Gm-Message-State: ALoCoQl59OBKgwa8jndzGQvNWkWd6ZqGEceVO+muwmdJ1hPAr/b6ZoRNvHP3jZ0mTVAiI54qZ44M
X-Received: by 10.14.4.200 with SMTP id 48mr1674212eej.38.1385013468226;
	Wed, 20 Nov 2013 21:57:48 -0800 (PST)
Received: from crass-Ideapad-Z570 (cpe-70-113-30-216.austin.res.rr.com.
	[70.113.30.216])
	by mx.google.com with ESMTPSA id 1sm66738658eeg.4.2013.11.20.21.57.47
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 20 Nov 2013 21:57:48 -0800 (PST)
Date: Wed, 20 Nov 2013 23:57:39 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Subject: Re: Keyfile Support for GRUBs LUKS
Message-ID: <20131120235739.51f5ccef@crass-Ideapad-Z570>
In-Reply-To: <528C6688.5010806@gmail.com>
References: <528BF7A9.8010702@ramses-pyramidenbau.de>
	<20131119193135.7b3b5d2f@crass-Ideapad-Z570>
	<20131120015540.GA35248@scollay.m5p.com>
	<20131119234312.3e95e55e@crass-Ideapad-Z570>
	<528C4D38.7050607@gmail.com>
	<20131120010244.24adbfa1@crass-Ideapad-Z570>
	<528C6688.5010806@gmail.com>
X-Mailer: Claws Mail 3.9.1 (GTK+ 2.24.20; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/Rkzngv9I9c4J/9+D3vl7JoQ";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.46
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
X-List-Received-Date: Thu, 21 Nov 2013 05:58:01 -0000

--Sig_/Rkzngv9I9c4J/9+D3vl7JoQ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 20 Nov 2013 08:36:40 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:

> On 20.11.2013 08:02, Glenn Washburn wrote:
> > On Wed, 20 Nov 2013 06:48:40 +0100
> > Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:
> >=20
> >> On 20.11.2013 06:43, Glenn Washburn wrote:
> >>> Modifying the cipher text just
> >>> manifests as random data corruption of the plain text device,
> >>> again not a security issue and nothing that signatures would
> >>> prevent.
> >> It's a security threat. Imagine you have somewhere a routine which
> >> verifies SSH-key when connecting by network. Replace it with random
> >> data. With some significant probability this decodes to valid
> >> opcodes but which do no check. Now everyone can use your SSH.
> >> encryption provides secrecy. Signatures provide verification. Using
> >> one to achieve the other will always fail.
> >>
> >=20
> > Let me see if I understand you.  Suppose an attacker can modify the
> > LUKS containers cipher text and happens to know the exact block
> > which contains the routine for verifying the ssh key.
> This is determenistic.

Are you suggesting that given a LUKS partition and no key material, it
is a deterministic process to determine where the kernel is?  Say you
steal my laptop.  Remember you can't actually read the kernel to boot
because you can't decrypt the LUKS device.

> >  The attacker then
> > writes some data to that block, which will then manifest as random
> > bytes once unencrypted.
> >=20
> > You're claiming that there's a more than insignificant probability
> > that this could cause the verification to not happen?  And thus for
> > anyone to be able to log into the system via ssh?  I hope you're not
> > suggesting that because it would be ludicrously improbable (try
> > executing data from /dev/random and see how far you get).
> It's not as low as you claim. You change only 16 bytes. And you don't
> need the resulting code to be doing anything useful, just not crash.
> In CBC modes this attack is even somewhat easier.
> Read http://www.cs.berkeley.edu/~daw/teaching/cs261-f12/misc/if.html

Very interesting reference.  However, luckily, we don't have that
situation.  It would be highly improbable that an attacker can do
cipher text modification and then see the results of that (even more
improbable that it would be repeatable).

> > Also, if this kind of threat were worth considering, why doesn't
> > LUKS address this?  It would seem fairly easy (add some HMACs in
> > the blocks).
> It's not that easy. Trouble is that you need to also prevent
> inconsistent rollback and for this you need to have a hash tree. Then
> since power failure is a possibility you need this tree to be
> consistent at every moment. Those issues are a bit easier to handle
> on FS level. ZFS supports HMACs. BtrFS perhaps will one day.
>=20

Why do you need rollbacks?  That would seem to imply versioned block
data.

Thanks for the insightful response.

--Sig_/Rkzngv9I9c4J/9+D3vl7JoQ
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)

iQEcBAEBAgAGBQJSjaDTAAoJEEPj94mUXoYsRzAH/AyOC7fI0iG+ET820tEiwq9Y
MzFkr8P7wAE0hcUYxD0mOgHXyoAcl1P0RTMsR4uuKRVxsuogjL3/XpWeAXgzh7zW
Br8v1bZIDx3HD/BhiR8wQsYeoxp3xZySx59OjnhnW3byLo8tIEe4wy0SGPdwkv1I
XJvfjuzqlqGDFSj9bleEgqAOhZRTXgOZO7+c9Y5obdAU6rxr9tKXqCaZ96R1VdzC
gsHTk9CjrpFT1m7FZeHTiRKndKcqo6juXiZVQ9j5/PoNYrYm6AXW8i7fGvRY4XKy
FTTIqDp1y/6IOZ1fzt4EuedBHBDop3JxIRT0avvGFN3wSb3nWsRxVYasM3CWPKM=
=waL1
-----END PGP SIGNATURE-----

--Sig_/Rkzngv9I9c4J/9+D3vl7JoQ--

