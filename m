Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYwW3-0002Wl-MM
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2021 15:58:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56712)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lYwW1-0002WG-U9
 for grub-devel@gnu.org; Tue, 20 Apr 2021 15:58:33 -0400
Received: from mail.archlinux.org ([95.216.189.61]:56234)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lYwVv-0007DM-MG
 for grub-devel@gnu.org; Tue, 20 Apr 2021 15:58:33 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Didier Spaier <didier@slint.fr>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-rsa; t=1618948703;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QfU/ca317/lZbBCQqp4UlwuGhmvPIdJLVMvvnG/9II0=;
 b=gL0bPs/njEI/C65izklVaNSgI3zT23p+VfIL2JFT0voU/5+zaTNX+QNUSv1I1oFeFI51y1
 GROTG1XEmnHjylktHhU2c/Pltdi6q91Kizh2ahs7/zIefkyH4zgGKqxllrBmiy3ofyNshy
 wv8yi56PjaT6s8xOPHHt3ia5B1j/K08GPZj0W+qEbPnmBo4POLEM6MUBhYw3V3kuyq7BTX
 JLVDSx1i4UZdV7Xy/dZq8RSF0ydeNgJ85ApcHaOhJOkQTJZ6X+WVmGiz60egPKY1jzC/I9
 cPFSK/oNhxkEogjYuyrYsb0hal3zqQGIvOzPIqeqwBXAmdK09O/tmhr7ys7eysHDPqspV/
 cqIg6oriCf4HmffuIgkE1w1efRQ3jf+ZPtX8Gt4rhyqLJm+TrasCzg6CmlfmmsPwzXNPdF
 Nd21TzyIkixRUWsoWLmlnKoEyoihI/ntgr0FZzLcNY7OnQOuryQ4ptKpGtLTI6zPXBZBUw
 G7qLPFeIMCSsQIPpfiIHoimoDeKkWxIm+lOJuChTghUu81GxwDouoGMOyEc2M0deqNjWeG
 kVW9P9HJHGZUYx1ywo4I+xo3n47ECIACm6e7hVJvQDDpblnkELYcvtFfh9hBF1xDtQ8Zp1
 +1PXH4PGoLGhzhDLSENqA+OzZZfH8ESWWMJgnXamKHTszk9r+7nRU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-ed25519; t=1618948703;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QfU/ca317/lZbBCQqp4UlwuGhmvPIdJLVMvvnG/9II0=;
 b=CU321t4/Nod90mA742Oba7f5iNC9XhAk0Pc5nj1ut2cWsEqRZlpqKAv+GVz3TUSux+0JJs
 fM5BuQHYULq5Z+DQ==
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
From: Eli Schwartz <eschwartz@archlinux.org>
Subject: Re: GRUB 2.06
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <37a49ee9-f684-2c6c-5f58-c1d48f55cfe3@archlinux.org>
Date: Tue, 20 Apr 2021 15:58:18 -0400
MIME-Version: 1.0
In-Reply-To: <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="frrttCxvjJrcyZ7xnlGCgsYybd0RMiEjV"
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
X-List-Received-Date: Tue, 20 Apr 2021 19:58:34 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--frrttCxvjJrcyZ7xnlGCgsYybd0RMiEjV
Content-Type: multipart/mixed; boundary="IWrYDokTs9I3qqhU78vyjYDbPnM7mCf6x";
 protected-headers="v1"
From: Eli Schwartz <eschwartz@archlinux.org>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Didier Spaier <didier@slint.fr>
Message-ID: <37a49ee9-f684-2c6c-5f58-c1d48f55cfe3@archlinux.org>
Subject: Re: GRUB 2.06
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
In-Reply-To: <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>

--IWrYDokTs9I3qqhU78vyjYDbPnM7mCf6x
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 4/8/21 3:28 PM, Didier Spaier wrote:
> I am fine with shipping GRUB up to some commit in Slint, but not all
> distributions accept to do that, or to carry a zillion patches as does
> Debian.
>=20
> As result, end users complain "GRUB is broken" whereas a patch that fix=20
the
> issue of which they suffer of has been committed upstream a long time a=
go.
>=20
> An example that comes to mind is:
> 6643507ce30f775008e093580f0c9499dfb2c485
>=20
> Folks running Slackware-current also suffer of it:
> https://https://www.linuxquestions.org/questions/slackware-14/requests-=
for-current-14-2-15-0-a-4175620463/#post6236544www.linuxquestions.org/que=
stions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236=
544

Can you *please* not do this?

References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
In-Reply-To: <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>

And randomly top-posting on top of a completely unrelated thread that
you've hit "reply to" despite having no connection to your actual reply.

There is zero benefit to this, and it's seriously inconvenient to people
who have seemingly disappearing emails due to threading.


=2E..

Now, on to your actual discussion. Seems to me like you're using a very
confusing way of saying:

"It would be very nice if grub would commit to creating a maintenance
branch and publish periodic 2.04.1, 2.04.2, 2.04.3 style releases when
the most recent stable release is completely unsuitable for use. As a
distro maintainer, it's really awkward to have to hunt down dozens of
patches that fix important bugs, which the grub developers know are
critical, but every distro needs to painfully rediscover through the
brute force approach because no one is publicizing a list of
FYI-these-patches-are-really-important-and-you-really-should-backport-the=
m".

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--IWrYDokTs9I3qqhU78vyjYDbPnM7mCf6x--

--frrttCxvjJrcyZ7xnlGCgsYybd0RMiEjV
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEYEETBMCdNmKDQO7/zrFn77VyK9YFAmB/MlsACgkQzrFn77Vy
K9YsLRAAo3WVYywFN+HynRLouxygFG3eqqeVAAgmtlTHONp6pKAoAWPo1ahZZITB
MTJJr/TXON3lru1ML9sbsnQ4hH4P4f5eAvWGfkdmm9eGK6nsCYAJ3ZnFiwakmH5P
kU8xIZ8CEJQrTEQsYf6PxCpYJH++TjWKSb4BANfAB7SVSLNZd56glqEUYAoFgNTA
KAbFEHhB19Zm9kwTDo/g7ugyItQPiypqKnMwCsdjX1Far+2YR8VW6MDMfu+slQL4
ypIdoMx0I+Ixyvk3rMwwaVtYSXp1Qx17Oi5djafYkGzmDSppLmaPeu1Zx5N091g1
btvURd+6PADqpMc+gBljP1rkXNzVvB09oABY4yL6HqwDvuWh22R8nzLTlW7yo3Dw
OmQX2AQfXp3c4+0p2X1Avn5biPpiCDBlY1aQXH1jmKZK8bv7Hh1BjHNkUSh7quH7
JSQV1Ut5yjP4YCvXBHlQ0K0UJJB36JD2RDE95wodVLnd/KwsE+9L97RTJCHKcvWL
Ts9i8rFQ4t9TPQVm6C98m8Roy/9Jn75aQKOGE522iSrQ72VY6z2A9Q1cFtNpAUul
DDhQKsuEONqqQDXQXFGW1x0uy+TjIWzwyyXFZnRURF6TPW2TxS4Y7sGPE89Xoe3V
0Uj0pwJBOu9eW9j6k4JmAl1PIGf36ul/I0HLdmVkop/VfPYIdZ0=
=cQDj
-----END PGP SIGNATURE-----

--frrttCxvjJrcyZ7xnlGCgsYybd0RMiEjV--

