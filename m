Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjf7t-0003DO-Vl
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2020 04:33:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45256)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jjf7s-0003Br-J4
 for grub-devel@gnu.org; Fri, 12 Jun 2020 04:33:24 -0400
Received: from new4-smtp.messagingengine.com ([66.111.4.230]:38635)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jjf7q-0003ML-Hf
 for grub-devel@gnu.org; Fri, 12 Jun 2020 04:33:24 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailnew.nyi.internal (Postfix) with ESMTP id 05E6A580112;
 Fri, 12 Jun 2020 04:33:20 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Fri, 12 Jun 2020 04:33:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=v/OJdvo5FLaGNNZ6tzTFwYGDtvv
 VdMlEYlwuTPPqsDo=; b=pcLr5bgiYe/+1lwVe2xEHg2j7i3wEdX6iqH/I6WnT07
 G5dPBC/wX2lrpeHeaNvXfWro0rYjqeptPJeLZWWerbFcQYxGGL03Tfuc/kQMzemI
 vsphMKrCjCb4YrYXFvRYRv8I0UMqIi/NtasLhUJOlg+OOScJMRLlbpZY1Rl8vx6T
 2cPiHVFUI80kq79E0ORAj/xXLcAqRGZ0eJSaK6NPCvPcaxe8GKW6xoMz+/e4iwUP
 52a/3ZltYc0xlTokId+2sWbWGQ8uhVqkPHSmljShVR0YPuSzARGKrjzbTte7+WGc
 TjVw6yQeQydg+ul5TFNwKv4q9OVwAtdasK2YuB+AkXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=v/OJdv
 o5FLaGNNZ6tzTFwYGDtvvVdMlEYlwuTPPqsDo=; b=ggUbqUXCeyaAe/cvvwllQb
 SY4Qh69tVUyNy7/7LxesfITqHVkoi8xbOeJTSQko0VPy4U072ce9o2Hz/5VBh7X3
 66v73/DZtz0ZDWVfYZBQWYl2iAa5EZEfH0NvolcmtNeRcQULcx7YdA5C7sJKzY/i
 c3vGlMFie3q0x3aJaloCgNm2hOVY9g5rbgQZPQExBWJyzE/XDhcM9ZJxfwF8Nr8n
 TuhLa709oPwWMLNtbKnqbiukzTy2AFZiheFB+qSaP0E7/4lWIMBLdB0mWunW+xiZ
 6xSIGGyVsmgL4LTWVEYwLcIXRDbnWmwPN9h8awWHh25AqjXU4ebdR4BWRL5iw6kA
 ==
X-ME-Sender: <xms:xT3jXpuBTK5GbmSEqYEXh8g3QEmG3ubINLO6Cfcc7s4IUKIxhsUZ_A>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudeiuddgtdeiucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepjeejrddufedruddurddvtdehnecuvehluhhsthgvrhfuihiivgeptdenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:xT3jXieN3h8S_ZxiZt6o0fWLuEruzrvwTxqna6Kq3F0VLY4QBWn1IA>
 <xmx:xT3jXsx7521vWXCIxs2Eu31ljf7PV-_UUALfWacl0TU_TSfHRh3lZQ>
 <xmx:xT3jXgNqvBHZ8ngEINq0ho1GuAZoL4khAYVEEboh0_amj2f0ukzqvw>
 <xmx:0D3jXvfRisFA0wdXgaakgC4D_jBBld8EbrB37OZur5s-3zb2hHttkA>
Received: from vm-mail.pks.im (x4d0d0bcd.dyn.telefonica.de [77.13.11.205])
 by mail.messagingengine.com (Postfix) with ESMTPA id 34A3330618B7;
 Fri, 12 Jun 2020 04:33:09 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 01356e40
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Fri, 12 Jun 2020 08:33:03 +0000 (UTC)
Date: Fri, 12 Jun 2020 10:33:45 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] forgotten in Subject, Was:  v5 for detached headers and
 key files
Message-ID: <20200612083345.GA834@ncase.pks.intern>
References: <20200611161807.4802-1-GNUtoo@cyberdimension.org>
 <20200612073000.77ca1ae5@primarylaptop.localdomain>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="xHFwDpU9dbj6ez1V"
Content-Disposition: inline
In-Reply-To: <20200612073000.77ca1ae5@primarylaptop.localdomain>
Received-SPF: pass client-ip=66.111.4.230; envelope-from=ps@pks.im;
 helo=new4-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/12 04:33:20
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 12 Jun 2020 08:33:24 -0000


--xHFwDpU9dbj6ez1V
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Jun 12, 2020 at 07:30:00AM +0200, Denis 'GNUtoo' Carikli wrote:
> On Thu, 11 Jun 2020 18:18:01 +0200
> Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org> wrote:
>=20
> Hi,
>=20
> The patches Subject ends up like that because I forgot the PATCH in
> git format-patch --subject-prefix:
> > Subject: [v5][ 1/6] cryptodisk: luks: unify grub_cryptodisk_dev
> > function names
>=20
> Do I have to do something about it? Or should I instead leave it like
> that and hope that people don't filter it out because they don't
> contain [PATCH].

Instead of manually adjusting the prefix, you can just say `git
format-patch -v5` to set the patch set's version. I noticed that earlier
but forgot to point this out to you.

Patrick

--xHFwDpU9dbj6ez1V
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7jPegACgkQVbJhu7ck
PpTsmQ/+Mz7oMB5PRXpR8tIybzxULACxJe3c1a0qInZKcfyjxwWx4H0ErKRMZhgb
+Mew6dYohGnIPdR5qFR0yBGv4cotef3+kvrYwcunDDFcf9Esa37S3tHwlceJGspS
SVJsIg0Jcq0/5GYtmJIdEhjjDNQHE83uDJh/Pen9rlbe0e/dmmo9Yu1Qp+k1I+Rf
wnELPyBAyj9e5tYrdhTSe3S5CJtbikYLTVPC8z+KRWZj3n6zxX2jw8wwzumdm0N+
hbq9/GFaFBxQCt15+hSHnPXZLxuzZe304XZNOpw1WtqqtCpwM+TytggbDZPHXEkR
K6bfgGoeE8Hrl+8l618gLgijp1Q3cYgcpmLvz3FVeg77IoTPEJjXzx3H6aSy+/Zj
ysZThUvF4zRZP29ODw7WeFF/GhCmnBGFcxA6qYIFJqitzeaxegUd5tw963n0Lapk
pnq8yEroTa3I3S5JKi9XTUCUuvE8v6f1/6rUlsC5n55Y3fQ62i92LT5ddK7Be+v1
kAg8EGjc2ImlYCehYq3BX29OfFslsgQarqQp4cmj6aoETdIpuKa8lRz/djw37nqU
y68AjsZnwD95V3DPgjg+njphDi4rr+7A9EjCxYXfE0DeI+RR9vKWwdFl9NEr40+0
14ArDB/LFtNDfTyJX67qlIR/5fTIEoUtPcrE3fqbzpIzwtWBv3c=
=KtNU
-----END PGP SIGNATURE-----

--xHFwDpU9dbj6ez1V--

