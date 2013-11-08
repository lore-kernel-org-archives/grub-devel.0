Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vet0P-0002g0-MQ
	for mharc-grub-devel@gnu.org; Fri, 08 Nov 2013 15:50:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48317)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1Veswv-00021H-2B
	for grub-devel@gnu.org; Fri, 08 Nov 2013 15:50:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VestP-0001H9-61
	for grub-devel@gnu.org; Fri, 08 Nov 2013 15:46:36 -0500
Received: from mail-bk0-f51.google.com ([209.85.214.51]:47417)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VestO-0001Gz-Vf
	for grub-devel@gnu.org; Fri, 08 Nov 2013 15:42:59 -0500
Received: by mail-bk0-f51.google.com with SMTP id my12so913845bkb.24
	for <grub-devel@gnu.org>; Fri, 08 Nov 2013 12:42:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
	:references:mime-version:content-type;
	bh=JfKYKtIH5AMxEhbdHV6bv5C2cmZsGK2Ig0V2lm60ooY=;
	b=PLqQy6H+GKMmdCLUNwS344MQzCBsrCnC+d3YuI7wS44RsyTGCTDabHYqfGDU78XjZx
	g7ZriOAnEzMIt/eRs3yikh6puxgdmo/jhIuMaEpbu8jQrRVz52Xlh246bPizeRfSsxAs
	7KTVRr42XF4yna2aNpwu3uiMCfbuWBjH1vsA1u2UOPB/INa3kLBDqjzW2JTRvodmAapA
	ytYF0lKMUpKvD02U+p0eampfjmkR/yI2PBVFTGK4ZtTXatNNyzDEh9oVTN11TGxotgPM
	vFqrEPt4kXcUZt7Lige/iLKi17n74hMEfW0/ZCPcD2vj/Rdx7VVXkF+gsYCqaZejcwvR
	QD4A==
X-Gm-Message-State: ALoCoQmIuegDNaun6V7ysJZ4EkelAlhBotKHEiePHnqYljhp6Ieqb+b3dlbwY+aDaWlbGyZz13tN
X-Received: by 10.204.60.66 with SMTP id o2mr12746503bkh.22.1383943377830;
	Fri, 08 Nov 2013 12:42:57 -0800 (PST)
Received: from crass-Ideapad-Z570 (pool-108-1-192-16.herntx.dsl-w.verizon.net.
	[108.1.192.16])
	by mx.google.com with ESMTPSA id w9sm6574557bkn.12.2013.11.08.12.42.56
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Fri, 08 Nov 2013 12:42:57 -0800 (PST)
Date: Fri, 8 Nov 2013 14:42:43 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Subject: Re: __stack_chk_fail in regexp is not defined
Message-ID: <20131108144243.79c1af39@crass-Ideapad-Z570>
In-Reply-To: <527D3373.9020804@gmail.com>
References: <20131108124231.3fa344de@crass-Ideapad-Z570>
	<527D3373.9020804@gmail.com>
X-Mailer: Claws Mail 3.9.1 (GTK+ 2.24.17; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/m4=sT5XhF3Cq5+D1.GXzf.K";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.51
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
X-List-Received-Date: Fri, 08 Nov 2013 20:50:12 -0000

--Sig_/m4=sT5XhF3Cq5+D1.GXzf.K
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 08 Nov 2013 19:54:43 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:

> On 08.11.2013 19:42, Glenn Washburn wrote:
> > Now, I'm getting this error while building.  Bug in the awk script?
> >=20
> > cat syminfo.lst | sort | gawk -f ./grub.git/grub-core/genmoddep.awk
> > > moddep.lst || (rm -f moddep.lst; exit 1) __stack_chk_fail in
> > > regexp is
> > not defined
> >=20
> What compiler do you use and which additional options did you pass to
> it? It inserted this function call. We need either to provide this
> function or inhibit compiler from emiting such calls.

I'm using gcc 4.7 on Ubuntu from the ubuntu-toolchain-r/test ppa.  I do
see a reference to __stack_chk_fail at
grub-core/efiemu/runtime/efiemu.c:192.  It doesn't look like that file
is generated.  Perhaps that function was accidentally added to that
file?

--Sig_/m4=sT5XhF3Cq5+D1.GXzf.K
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)

iQEcBAEBAgAGBQJSfUzDAAoJEEPj94mUXoYswrwIAIkd/MDwjpt1rUjhGk2vN/3k
hHsNXu6kcUHarpXleic78eDqgoKktiDkdzgfxbzlXqBweU6bQijGjvzklVrFvQe0
VlOoLYTw5kUgW0c1k57ICddfnTbxd5DPnjYu4Gt1jFVsDzRKkElLThivsUKutIzZ
dPETZB9dK9foLfYL6JpH88Mo53n8s36yg3935GJska/yuSl8LgRnoOQ+2A0kh6tp
tBwxxSE4V5g866iE73gOsye+kzuSr3I45xiQdWNbexTrAtnZUwcaqt1NNizwS9+x
WCq86/Cm8Ag4jODhPGK3kgUJwcdmdS8m2fbR2J4G0tNq4zaA4izPBYiAxJufHQs=
=uvCY
-----END PGP SIGNATURE-----

--Sig_/m4=sT5XhF3Cq5+D1.GXzf.K--

