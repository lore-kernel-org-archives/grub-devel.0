Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C3A88C3DA6E
	for <grub-devel@archiver.kernel.org>; Sat, 23 Dec 2023 04:39:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGtmc-0005P4-U6; Fri, 22 Dec 2023 23:38:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGtmb-0005Of-0N
 for grub-devel@gnu.org; Fri, 22 Dec 2023 23:38:41 -0500
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGtmZ-0001JC-6A
 for grub-devel@gnu.org; Fri, 22 Dec 2023 23:38:40 -0500
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-a26db3be219so803466b.0
 for <grub-devel@gnu.org>; Fri, 22 Dec 2023 20:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1703306316; x=1703911116; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1YzYHkDZ+ZhNmh2/OCsGqJl9axPpoeGMJGuSMMSIFSA=;
 b=HjknmQHnOa5U29pV8O6beDDVSeBGWujST70QkkHYCdBskH/Fgx+1nlPFFaAEcWNQ7N
 rNpajvgfDMClyqbCudAAbKIDFHbzMRyjnsbmmwpIGtSIBD2C845tWENcR+uEgkF0xJJM
 xfpl7hJwgGD81Ej95KHvWtelwWkQmYQnJ87p7/6U27DmY3Ic/Tbq5bddJy67ZWdOVvo9
 V0UeKJnCu9N9v6TvNWndnk2jiHqcvSvybSPPowUihP5umZnHo6aM6FCStevgBu3yYz1X
 x4rniACwxqI0U05BvvxTs/7r5SHZuV8kEYGVkOH5EKaxFas/3+x0vE2oFu41dAMzJcJr
 KM8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703306316; x=1703911116;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=1YzYHkDZ+ZhNmh2/OCsGqJl9axPpoeGMJGuSMMSIFSA=;
 b=Nmed6aF1X+RqZHUPDGItZZaQtzqfIEpaKMez3MqIQwJrDCAy8gMaRlibK3eKO0uxKi
 eK67iR3IDl60upGTMIwHXC3bem6bSnU0kFJ/gDPb+H7FcAZ/9AB+jh6vEaw8rwWgtnO+
 GdFVBGyNDASnJV1UB6MX30+rhLioaxCv0HRVRYK4wQiDbwpWAp42Hzg3zEW6qP5/FFyT
 HO/a4JAiyS1jOrvUTqrDKsgyBHXk2L55VDXIo1HlC9ptzNJJeGhCjn1o5NWTceIFztPQ
 KVZ/qSZKUDwV+67KCqS21lDbsZIkB3za/nMtfkIbw2fS/AratdWou03BNkfcmKhVPTp5
 FLVg==
X-Gm-Message-State: AOJu0YyrHKLEp+qSeZ6xlEtJy0sJI6b7x5xOWsjzrO+XScL9WT2G/G4r
 3nheU/zd+IpX6ArlhdXDxSo=
X-Google-Smtp-Source: AGHT+IEESPbUSP+fETtkPv0nCNi5x7kTs28IDomh82WuGD7lyZrqJJ/k3hHN9kueZqiG5eRF5y0tjA==
X-Received: by 2002:a17:906:df52:b0:a19:a409:37dc with SMTP id
 if18-20020a170906df5200b00a19a40937dcmr2228522ejc.53.1703306316391; 
 Fri, 22 Dec 2023 20:38:36 -0800 (PST)
Received: from dj3ntoo (70.sub-97-147-62.myvzw.com. [97.147.62.70])
 by smtp.gmail.com with ESMTPSA id
 wh15-20020a170906fd0f00b00a26b37e0e7fsm1547694ejb.60.2023.12.22.20.38.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 22 Dec 2023 20:38:35 -0800 (PST)
Date: Fri, 22 Dec 2023 22:38:29 -0600
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, alexander.burmashev@oracle.com, phcoder@gmail.com,
 distributions@lists.linux.dev
Subject: Re: GRUB 2.12 released
Message-ID: <ZYZkRS-fBQR0pLD_@dj3ntoo>
Mail-Followup-To: Daniel Kiper <daniel.kiper@oracle.com>,
 grub-devel@gnu.org, alexander.burmashev@oracle.com,
 phcoder@gmail.com, distributions@lists.linux.dev
References: <ZYMgIWh22neEPu2y@tomti.i.net-space.pl> <ZYPpezkAFb3us9D2@dj3ntoo>
 <ZYW1rXvSjDAQMsiY@tomti.i.net-space.pl>
MIME-Version: 1.0
In-Reply-To: <ZYW1rXvSjDAQMsiY@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-ej1-x62d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============7088509303530001240=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============7088509303530001240==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="+ysAnYD1wH2/e1NM"
Content-Disposition: inline


--+ysAnYD1wH2/e1NM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 22, 2023 at 17:13:33 +0100, Daniel Kiper wrote:
> On Thu, Dec 21, 2023 at 01:30:03AM -0600, Oskari Pirhonen wrote:
> > On Wed, Dec 20, 2023 at 18:10:57 +0100, Daniel Kiper wrote:
> > > Hi all,
> > >
> > > GRUB maintainers are proud to announce GRUB 2.12 that has been just r=
eleased.
> > > You can find list of new features and major fixes since release 2.06 =
in the
> > > NEWS file.
> > >
> > > We would like to thank all the people who have contributed to the pro=
ject.
> > >
> >
> > First of all, congrats on releasing. It's been a long time in the
>=20
> Thank you!
>=20
> > making. But...
>=20
> Yeah, I am not happy with that too. I hope we will be releasing yearly
> starting from now and shorten release candence at point when it is
> needed/possible/...
>=20

This is good to hear. I know there's distro maintainers who don't enjoy
having to keep large patch sets on top of the releases.

> > > The tarball is available at https://ftp.gnu.org/gnu/grub/grub-2.12.ta=
r.xz
> > > and its signature at https://ftp.gnu.org/gnu/grub/grub-2.12.tar.xz.sig
> > >
> >
> > The release tarball fails to build because the grub-core/extra_deps.lst
> > file is not included in it. I just sent a patch which fixes it (at least
> > on my end).
> >
> > Hopefully it works for others too and a new release can be made.
>=20
> I have just pushed your patch. If more issues will pop up then maybe
> I will cut a minor release.
>=20
> Daniel

CC'd distributions list in case there's people there who don't watch
this list but might be interested in knowing why the release tarball
fails.

FYI for them, the missing file is grub-core/extra_deps.lst and, at the
time of writing, contains the following line:

    depends bli part_gpt

- Oskari

--+ysAnYD1wH2/e1NM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZYZkQAAKCRCp8he9GGIf
EWo6AQDWzoZIwaRTSishNoKHGBvghriJ6HsDSes9nTAHxPutvgD+JO/uTvaUemwI
tBCpYeLTn5UlZ5SxoDgJXEHH3x9TIg0=
=cxPd
-----END PGP SIGNATURE-----

--+ysAnYD1wH2/e1NM--


--===============7088509303530001240==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7088509303530001240==--

