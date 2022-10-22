Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1om806-0004Bi-Ec
	for mharc-grub-devel@gnu.org; Sat, 22 Oct 2022 02:28:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1om7zw-0004B4-Hv
 for grub-devel@gnu.org; Sat, 22 Oct 2022 02:28:50 -0400
Received: from mo4-p01-ob.smtp.rzone.de ([85.215.255.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1om7zu-0000xD-MI
 for grub-devel@gnu.org; Sat, 22 Oct 2022 02:28:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1666420102;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=23FJD2PUTBFkSkSRbZ2gtwNWOatC1seYKW6e9NyIfzY=;
 b=pkOhad0GZNO5+6QCReehqHDtsYvRdRydcvP6dgfk8FiAs4TkrngDgHanvZJ7DKfWLr
 apqElnGt10YJs7Ylv1gB+NZGLQV4XTzOm1dS16w63po86pmKGAfjJJ7IKB6VpyK5DBuz
 mo9vfwKOK6vqTaaZD7/iHC0mdPHsFFhze35/bE2EyvmEJMm21Dhf8wdgqeDdTWkCfEMV
 hKFw1SACmQJ06Wvc+/kGDoid8dFVfzyR9F8+weAZYqvKjzkAmsH+O2IG8r7HjBjZm1k8
 xjC2Rrtus57bc1PwjBTe1n5OYrg2rrmnYnu+23y67rTOOictHZlacpfw23itA6e7BC9d
 Uv+g==
Authentication-Results: strato.com;
    dkim=none
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR4VUeIOBm64+d+5WUw9HQ/QxYfWfC38zdrSEMTow=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 48.2.0 AUTH)
 with ESMTPSA id z9e8dfy9M6SL7by
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Sat, 22 Oct 2022 08:28:21 +0200 (CEST)
Date: Sat, 22 Oct 2022 08:28:07 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Denton Liu <liu.denton@gmail.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, Oskari
 Pirhonen <xxc3ncoredxx@gmail.com>, mathieu.desnoyers@efficios.com,
 rharwood@redhat.com, samuel.thibault@ens-lyon.org,
 debian-bsd@lists.debian.org, xen-devel@lists.xenproject.org
Subject: Re: [PATCH v4] templates: introduce GRUB_TOP_LEVEL_* vars
Message-ID: <20221022082807.35eda90d.olaf@aepfle.de>
In-Reply-To: <Y1NpQKadAS1EgY1c@generichostname>
References: <20221017103532.845293-1-liu.denton@gmail.com>
 <20221018131235.5e70f0bc.olaf@aepfle.de>
 <Y06w0Oda0sHTHPNW@generichostname>
 <20221018161821.149ee6fd.olaf@aepfle.de>
 <Y0+CzFbQXxYiqgPC@generichostname>
 <20221020171306.45c275f9.olaf@aepfle.de>
 <Y1NpQKadAS1EgY1c@generichostname>
X-Mailer: Claws Mail 20220819T065813.516423bc hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/Pazjidgh6E1Mr6=hT1MRHjX";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Received-SPF: none client-ip=85.215.255.50; envelope-from=olaf@aepfle.de;
 helo=mo4-p01-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 22 Oct 2022 06:28:51 -0000

--Sig_/Pazjidgh6E1Mr6=hT1MRHjX
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Fri, 21 Oct 2022 20:53:36 -0700 Denton Liu <liu.denton@gmail.com>:

> Thanks for the feedback, it should be an absolute path. I can submit a
> new version of the patch later. However, before I do so, are you still
> a NAK on the general idea?

It is not clear to me how useful it will be in practice.
In the end I have no saying about what goes into grub.git.


Olaf

--Sig_/Pazjidgh6E1Mr6=hT1MRHjX
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmNTjXcACgkQ86SN7mm1
DoAUMw//TcGWCOQNUSJwXET9QTk8g5aFUsxP+XT+WNCNq7ZUfzbN5qPWZMTrfm6A
l6rO+N0+Rg/9XNGFCVzVPPf/RXxxBRPnQCEnBMwPqVqKzY+xB58YhKu7F5vs/clb
rVnz7upVLrFnEJ33kmpzLb0RHiwnwht+xzpB8d3iEs3BkUIhMYBLjrwg60nBEWtj
Y3cKltJb3Vol02ay4IT0K29mgCYXRj/nniBsMAkhFzzXfaJHi2v2jjRtjmq6HMW3
fNZ+OyjCj6TtgxKTorTBVs5QBV6JJ35+RwY0nz3XMofl9vWJxRp9XEr/rO47u6to
8y3BWOIOUWN+T296NdeNlVsyK74Nfaeb7Phkm6dl6EQqTYP932Pq3d8y+Cw555oP
CVjnCxIajHzwZBQKrFgARAkBS81/g6gRnWTLJBgXK5EQod5yO9pHX/S/BaVORiDW
Mmb4MnhU71zzDgaBFrBefKL2Quwkb8XENIHw6dm8dep5lLLURWE8rs85QhEmWl/r
afqrsFzlLE7lujnhe9HkWfUcl317fqZq7Ockizp3FKhZSqyohX43hMR6AJ+ElhuP
2J/Vj1Eo/xqaqHTMS2ghSpb61PkpVqJ0Vp9gy1Hq2Q3i/u3F7hF4q2TsT8XoTVap
7ZYHPjyT9Ipj+5bO/j+Zxo0jnQceBfkw/3gohx8vk6nzQA6K1fg=
=5hVy
-----END PGP SIGNATURE-----

--Sig_/Pazjidgh6E1Mr6=hT1MRHjX--

