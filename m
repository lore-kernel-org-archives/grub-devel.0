Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFE3FC2FC0E
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 08:53:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWYkn-00021P-CI; Thu, 17 Aug 2023 04:53:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWYkl-00021D-Jy
 for grub-devel@gnu.org; Thu, 17 Aug 2023 04:53:15 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.24])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWYki-0000Ed-Fp
 for grub-devel@gnu.org; Thu, 17 Aug 2023 04:53:15 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1692262388; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=LYF+qtphsgUiTqSitGpB2ihxM8OoxntHytLId2tORpoUo2QbXJ9eML+iHnex7t3zu9
 0etFjWkMVMT+ceGO8UBZBytl+7MgmOlN/t015AXRl9mLn7oFVruUmcThtDQPhHPtqTy4
 9jPdUHuWie2OyNbhnewY07xNbxnbp9P2vsEQnFa1mfJx15+JpKaKX3c+GR2S18qxSP3K
 IAtnjMgBmAnjJBspa3EFGjpL0Z973nlMmN6Jn0RLBf9iL0qaYoUOWcuRPhtXPRrrexgs
 0ElbrpGjk8wFnK3QMN+PjgtxuKFTDA9nwj23OCYMlb1vFbLbQbPEhNYPkEFFzanET1Na
 jSPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1692262388;
 s=strato-dkim-0002; d=strato.com;
 h=Message-ID:Subject:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=9jd0KY3Rkj2oacko+sLDgM/B3XUChMIU8dGtvuNFN8o=;
 b=inXdKNwVWUasCDAEbCkv3ilNBy9TqONjJy9Ukvngb2Z2TIece3ubC44TtJarWLjqz1
 2T3G+lDGU7YVkqx1RtKdmuYIXXFh7V3pxZhWBFdjm/zHKzuhjGyHT383t2U7wM+Fq2N/
 lQLYR51BAH2oK92YbaAE+WjaDCHTfkvKgjMut44lmVoJMyk4RCDRhzSfJ8UqpwKqhGMc
 ip73Cbu6tE2896wjymv1yAJnr604r0IrVAQJoW/Nsduc7eCeMcYnQwQCsSQZMn5rNa3a
 kstlbwsiEeEHN726NyJd43VdY4wRvnYj9TkOyYwmIQzLMQPAM8RWLowxeXjmyh22XGef
 A1yQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1692262388;
 s=strato-dkim-0002; d=aepfle.de;
 h=Message-ID:Subject:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=9jd0KY3Rkj2oacko+sLDgM/B3XUChMIU8dGtvuNFN8o=;
 b=gRFwrkod5r12OZ+0IsWygdlx0+Z1AkEskInTsxQd24eMccpX4oPEoAlR66i1HacDXs
 quzgnXI2tC2W2R+csWWD9qTzxBnLEELMMQZ3aiObkoRctYIMaNR7s62GD0Y+UdL9tts4
 JTUnv+Kz2sUU1uf0QgY5JYp+Oyoqv42jDnPH8yZF2eFfapQ72PuvEd73I5QQWwKpk6di
 zpW7XCH7DGmqbER5JwCyNJBpjm/1aBXNSuBqTSUfYmZK3Fd8N8cxO0/lhuP+ND598wEf
 3pTEGk46irGVUsAarYtUeqxZJryDnqlgBmC6dQU700zlLfcfwC20iqJ2TCf9WGRnLtyb
 agYA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1692262388;
 s=strato-dkim-0003; d=aepfle.de;
 h=Message-ID:Subject:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=9jd0KY3Rkj2oacko+sLDgM/B3XUChMIU8dGtvuNFN8o=;
 b=kO+TQhxQfn5KazaTrIco8rXCJdHqbV3pDEpfAbBc9/MGjyfWCm630/fmla86sdEPXD
 RKsbmuLAE5KrOElc3WDg==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5W0GIOBLsFlYBLP6a70ck8itmkUBIgogr7HPCVw=="
Received: from sender by smtp.strato.de (RZmta 49.6.6 AUTH)
 with ESMTPSA id tf602fz7H8r835k
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate) for <grub-devel@gnu.org>;
 Thu, 17 Aug 2023 10:53:08 +0200 (CEST)
Date: Thu, 17 Aug 2023 10:52:58 +0200
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: regression in cryptomount -u
Message-ID: <20230817105037.13760a4a.olaf@aepfle.de>
X-Mailer: Claws Mail 20230724T063118.58ae3d58 hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.24; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1578171747925180873=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1578171747925180873==
Content-Type: multipart/signed; boundary="Sig_/bJu7tBaLXqougNtNsYQ1wee";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/bJu7tBaLXqougNtNsYQ1wee
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Prior commit 3cf2e848bc03 ("disk/cryptodisk: Allows UUIDs to be compared
in a dash-insensitive manner") the grub.cfg below worked as expected:
create a menu, which if selected tries to open the specified partition
and does further processing. In case the passphrase was wrong, it would
just return and offer the menu again.

With the commit above, the specified partition is opened, but cryptomount
returns an error. As a result no further processing is done, the menu is
shown again. It needs to be selected once more to do the actual processing.

This change works for me:

--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1236,7 +1236,7 @@ grub_cryptodisk_scan_device (const char *name,
   dev =3D grub_cryptodisk_scan_device_real (name, source, cargs);
   if (dev)
     {
-      ret =3D (cargs->search_uuid !=3D NULL && grub_strcasecmp (cargs->sea=
rch_uuid, dev->uuid) =3D=3D 0);
+      ret =3D cargs->search_uuid && !grub_uuidcasecmp(cargs->search_uuid, =
dev->uuid, sizeof(dev->uuid));
       goto cleanup;
     }
=20


submenu x {
  insmod luks
  if cryptomount -u ${uuid_without_dashes} ; then
    do_work
  fi
}


Olaf

--Sig_/bJu7tBaLXqougNtNsYQ1wee
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmTd3+oACgkQ86SN7mm1
DoDKAg//avr0pfkkqmRmr1YM8HpECiC121kcdnpGJtYOe93rLaAYPtV49wSNdl33
UIOxsZULAJNw4enXs59izPislM/QkzkkriG6Pf4DvAB6y56QB/eqZUqjZQ8R4boW
23yZRIAbgfzOa1nhviIYbfYMvOTcJIIzC76NCkRDTqqnwi7s6DV46Nn3mdwEQzD0
Thec4IKnJ2jJ7H6q/N5QbJiL8DQcZjM8GRh6vx8mQwbsmlHJk2avHJqebxnaOLOs
h/PI+O3z91Ms5cG887uHsv/1DIOuasaBGry9GnV7wfd4fnNG4PSOJbVf6+5JJKgm
86vHUlbGt52OfU/Mk8DwBq0+o5OjQd5Cs+CvOZ2PI9KH6JdrJIKaQO8SnmCareVo
mdPZTTHfw+idJJYsWvnUkde7fBxG0ekt1Y8B+8xe4MGGwV/tgmGtQDdjvrZHvhQ2
7wr62y1Y9QrbsvQ183a1cTcl465yhI+N4kCbSUbN+dB0ORRJp1EDMacm5K3QaJAb
SdAmpYTlw453FhR4NW9smBN/cb58FsW28FVreoxhcZE7BxsuXJOsQZ3WMpb42f+E
x03zkQAUTGrOxvNQSxI2BTofdeAQAnG5nwQ1DnxHoGZDgFDHl8SPvReXCn/WQ+84
1g6ripcwXjw+WTSE6+DNDBgi36+8hyNOg2vFQcN/VZLHKWW4Uu8=
=s9hR
-----END PGP SIGNATURE-----

--Sig_/bJu7tBaLXqougNtNsYQ1wee--


--===============1578171747925180873==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1578171747925180873==--

