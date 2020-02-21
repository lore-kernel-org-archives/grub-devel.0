Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j59Id-0002TN-Sc
	for mharc-grub-devel@gnu.org; Fri, 21 Feb 2020 09:29:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48535)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j59IZ-0002Qp-4l
 for grub-devel@gnu.org; Fri, 21 Feb 2020 09:29:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j59IV-0007Rs-Ns
 for grub-devel@gnu.org; Fri, 21 Feb 2020 09:28:59 -0500
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:45845)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j59IV-0007Qv-6F
 for grub-devel@gnu.org; Fri, 21 Feb 2020 09:28:55 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 571465A6;
 Fri, 21 Feb 2020 09:28:53 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Fri, 21 Feb 2020 09:28:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=/8uqqbXlH8A+Z7AUw9aGkavwJYR
 AXxYrNVs2HJQWLyg=; b=NPHgSMjSGVhP6kHAav3eh/9W6YtkTtSyZy73JUgj3dy
 exDi+z67O7v6w6bXwPoqDXGpsYkKiK/n4pwviT649qLbMelwhBtd5L5dKLGL0R5Q
 MYn0hBomrT/PDvlURPT7/s80/hZ2zBi2k6KI+CrslA/KfkVDchkzJ30qmOFyzg3d
 uRFI/s94T8mRMHMCcqS0uAHQn6U/e3Vkuvaz716mMvNiwvlfd8EDnjjkxiezq7P9
 iE3wgrpUd6Yqu9jvwhx7/Z/pTv3jwTIqBNXGSuGJ2b+yKWaelJQPK3brKcJWPLMM
 P/2PaPELkQN6CBbd5L8PPg1XzKVSj3BTTVMSQVceV0g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=/8uqqb
 XlH8A+Z7AUw9aGkavwJYRAXxYrNVs2HJQWLyg=; b=IvIQ0jjIIwx0L4evko6UTh
 1nFKNSGUIQ/nz6fpp+HMWHo+jtk5sxmOVbqp5IRq/ZRdwgJu7/OIwoCRMTvbHfFo
 1mC4s80seCgOEYsEAXgUp8e/bQriMjx2weSGQgSQTqwWZ7VTjnSgnqZ7KDuh9FSR
 AeLV4LHz/p4WW+3ZPVPToa2cu5kktZdBgG51jX6pbo6S35dcI1U6BsV9Z+dDt6xF
 uF2uBZZDtQh2exPy6Gwo8ZM+TlLtKZeHoKlZu9nTRU+O3BfXdbsKAc/l95TAhGSZ
 R+n7Y67z1grEnH58YF4ZsUaPUDWZ1Z6MfIhq6aX1glDLmX/1Fxq95+IzNsTMO4wA
 ==
X-ME-Sender: <xms:I-lPXoRL13iMaE6me9QA7r5vPaJbbh3MXXn8CQatgIMdePwU-dXJQw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrkeeggdeigecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuffhomhgrihhnpehgnh
 hurdhorhhgnecukfhppeejkedrheehrddvvddrudejnecuvehluhhsthgvrhfuihiivgep
 tdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:I-lPXnFwBZXaEJFj2QogxqvfFtJjZHO55Kcmiq-U99Ett9bXWqStbA>
 <xmx:I-lPXqdqsZdYZkI5zPWNXx8z68Yh3-1YvDcI7jgWkuPTR8yVgel8QQ>
 <xmx:I-lPXusaDMuG5pIwyNRP1vyYUOF1txyXBhmDLVqBP5v7X-rm0njcqQ>
 <xmx:JOlPXtXaMisYGcYvSV4RmVAZ3BG_cvDGUv9Dp8xu3dkSiRueKNi8eg>
Received: from vm-mail (x4e371611.dyn.telefonica.de [78.55.22.17])
 by mail.messagingengine.com (Postfix) with ESMTPA id D7CE93060C21;
 Fri, 21 Feb 2020 09:28:50 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id b725c495
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Fri, 21 Feb 2020 14:28:47 +0000 (UTC)
Date: Fri, 21 Feb 2020 15:29:18 +0100
From: Patrick Steinhardt <ps@pks.im>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, gmazyland@gmail.com,
 leif@nuviainc.com, agraf@csgraf.de, pjones@redhat.com,
 mjg59@google.com, phcoder@gmail.com
Subject: Re: [PATCH v2 0/6] Support Argon2 KDF in LUKS2
Message-ID: <20200221142918.GA4671@ncase>
References: <cover.1580998938.git.ps@pks.im> <cover.1582221462.git.ps@pks.im>
 <20200221122620.nyejj7mpqdsdriil@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="zYM0uCDKw75PZbzx"
Content-Disposition: inline
In-Reply-To: <20200221122620.nyejj7mpqdsdriil@tomti.i.net-space.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.24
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
X-List-Received-Date: Fri, 21 Feb 2020 14:29:02 -0000


--zYM0uCDKw75PZbzx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Feb 21, 2020 at 01:26:20PM +0100, Daniel Kiper wrote:
> On Thu, Feb 20, 2020 at 07:00:48PM +0100, Patrick Steinhardt wrote:
> > One thing I'm not sure about here is whether it's fine to declare the
> > argon2 mod's license as GPLv3. The code is licensed under CC0/Apache
> > 2.0, where the latter is compatible with GPLv3. But I don't know whether
> > it's legit to just say "Yeah, this mod is a GPLv3 one".
>=20
> Could you give me a reference to the doc/spec or what not which says that
> it is legit to do that? I will consult this with GNU legal folks.

With "that" you probably mean combining Apache 2.0 and GPLv3, right?
I've taken this from GNU's list of licenses [1], which explicitly
mentions Apache 2.0 as compatible with version 3 of the GNU GPL.

Patrick

[1]: https://www.gnu.org/licenses/license-list.html#apache2

--zYM0uCDKw75PZbzx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEtmscHsieVjl9VyNUEXxntp6r8SwFAl5P6TwACgkQEXxntp6r
8SzouA//STDVaOTfVkgkRkRPjtTW81yLW274hLbZhfPzPF+aZJXD/TiWG6H9CNKz
+BuX29dZ6OdrSKrlXpUb6fUQmsKxlyWFxm2SV9wZyrV3vmqoSQAicnQfsdGhSUS1
21zR/J7lhbKuIb2wUmFfn3vNNihD4rwP/aczXCy3p9sBC9GIiS15gK2uC17FgD+A
W1W7+9kEX/Kp4+fZWJ0KccjnB/NRRbadxZsmeHxh6F81ACAG7WtoiQn6XGfsgrJm
DOHlu/pOyqYxk2/wezsjzWYEpff7etPukAon5DVlijPZHzghq9RZxLIVQpQTKPZg
n9QadG0v9yVqVNHVQ3wjAjSNZUnTkXy3lqxVAEO7LHfwPvP0X+kgsYEXwJ/wIBUS
4b7oOKF2JJrr4ZNHBMYFNTxhvuT2qHQKwhmIJNOTg8YBuEkVhRROkCo6VcaVWXqz
DRfzWrU2SUEtEnYdsZ2eind+98gAltBgsGHRJiZKBziSF+sswYT5gJj/8K8LGpAY
dflBq1ZpAjsYDmMOcIQloAsIBnqruZsmSFzTTut3fGrRqwuHDlrAPZaceDh815C6
fA2aCtuntOwijlA8n0RHTyjeIII5UIqgqv6nJ7TLnNu0TX+9aC7xS0hdMmJlBB3P
rt00rwlRLUc/QcX3CcbNzrtxF2GS0PobP296kyUcr5nzc2d/7X8=
=6HKa
-----END PGP SIGNATURE-----

--zYM0uCDKw75PZbzx--

