Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p196z-0005Ij-HI
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2022 11:42:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p196x-0005IX-BE
 for grub-devel@gnu.org; Fri, 02 Dec 2022 11:42:03 -0500
Received: from mail-40136.proton.ch ([185.70.40.136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p196t-0002q1-NP
 for grub-devel@gnu.org; Fri, 02 Dec 2022 11:42:03 -0500
Date: Fri, 02 Dec 2022 16:41:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1669999315; x=1670258515;
 bh=Umy2WRXiHHcWPempnKaU7h76gWOobM4vSyWQrwk4BK8=;
 h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=KQ4aNypULLQdFg5lnTv0ZqogVBfsf56RBKpntyn/kXpS/gqyiiZ2NulkXclcVxbLl
 5RksbRZPWgvc8vFNQ4OGE4tPxdOgjMZKQVQPp11Upomf2cLSZGwnPAJraALiAtmM0w
 8ToDXCywdMu63ftIx6RVgrCrJe6cXGuURIH/JgtH4Lr5q+OF5iGPWhecs7947jYpEH
 njMkH1TNinOt0f2WgsKkUxbQyIPvmNj7PhEWL/80bpHYWyMV6WMN1Pdx/rn6iBVza6
 RRNaFvJtUiQtHq3bUooqoYr6F2tYhOOiz9sDANO7VubdfFRr3xqtVCDuY/lMjY1CGE
 k06zFVkbB5BeQ==
To: Daniel Kiper <dkiper@net-space.pl>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "development@efficientek.com" <development@efficientek.com>,
 "ps@pks.im" <ps@pks.im>
From: Maxim Fomin <maxim@fomin.one>
Subject: Re: [PATCH v8 1/1] plainmount: Support plain encryption mode
Message-ID: <GgmwaDqoi70BzlLanwr3oeYt2hFqM6m3RichpDeopy5r1DYLxyk8bfkOKlc4hn0nFtfbIrBczA7UXGUymGLjij4y85bljAQR66gFfQp5uk0=@fomin.one>
In-Reply-To: <20221129171311.k5yrlmmt4c4bo4r5@tomti.i.net-space.pl>
References: <Pian8HpJegzocpJKHjWe98E1W8p1DlME3xI7znFsEdSHczFuhwxc9MpDvocwBzn7F1mFW0D2Lz3ak_Udhq7zguuw2CJ_Ntgy9Z6pVVCW7fY=@fomin.one>
 <20221129171311.k5yrlmmt4c4bo4r5@tomti.i.net-space.pl>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.136; envelope-from=maxim@fomin.one;
 helo=mail-40136.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 02 Dec 2022 16:42:03 -0000

------- Original Message -------
On Tuesday, November 29th, 2022 at 20:13, Daniel Kiper <dkiper@net-space.pl=
> wrote:

> Hmmm... Why do you say "Writing data" here if the GRUB does not support
> filesystems writes except grubenv file? I think it should be clarified
> what you mean or dropped if it is wrong in this context. Otherwise it is
> confusing.

I do not know 100% of GRUB to be sure that none of modules can write data
(can be used to write data) to unformatted disk partitions. Note, the risk
here is not to write to some proper fs, but to write data at arbitrary disk
or partition location which happens to be incorrectly decrypted fs containi=
ng
some data (wrongly decrypted plain mode device looks like random data). If
there is nothing in GRUB which can write data at arbitrary disk locations,
then the sentence can be indeed removed. Although writing data at arbitrary
locations is a strange thing to do, doing so on unformatted disk/partition =
is
safe, while doing so on incorrectly decrypted in plain mode device will dam=
age
encrypted data. If using plain mode considered expert level, then the warni=
ng
may be not needed because it is assumed that a user knows what he is doing.


> > +/ Configure cryptodisk uuid */
> > +static void plainmount_set_uuid (grub_cryptodisk_t dev, const char use=
r_uuid)
> > +{
> > + grub_size_t pos =3D 0;
> > +
> > + / Size of user_uuid is checked in main func */
> > + if (user_uuid !=3D NULL)
> > + grub_memcpy (dev->uuid, user_uuid, grub_strlen (user_uuid));
>=20
>=20
> I think grub_strcpy() instead of grub_memcpy() would be more natural in
> string contexts. And then you do not need grub_strlen().

OK.
=20
> Is it safe to assume here that dev->uuid has been zeroed earlier?

It seems Glenn has already answered here.

> > + / Check uuid length */
> > + if (state[OPTION_UUID].set && grub_strlen (state[OPTION_UUID].arg) >
> > + sizeof (PLAINMOUNT_DEFAULT_UUID))
> > + return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > + N_("specified UUID exceeds maximum size"));
>=20
>=20
> What will happen if somebody passes shorter, probably non-valid, UUID?
> I think we should check UUID is not shorter than something too.

It seems there is agreement to check that UUID size is longer than 1 and le=
ss
than PLAINMOUNT_UUID - 1.

Best regards,
Maxim Fomin

