Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ns3Cv-0006h2-Pq
	for mharc-grub-devel@gnu.org; Wed, 17 Mar 2010 20:03:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ns3Cu-0006gx-3G
	for grub-devel@gnu.org; Wed, 17 Mar 2010 20:03:24 -0400
Received: from [140.186.70.92] (port=55568 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ns3Cs-0006gl-QW
	for grub-devel@gnu.org; Wed, 17 Mar 2010 20:03:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ns3Cr-0008Kt-LX
	for grub-devel@gnu.org; Wed, 17 Mar 2010 20:03:22 -0400
Received: from mail-bw0-f221.google.com ([209.85.218.221]:40637)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ns3Cr-0008Ki-CN
	for grub-devel@gnu.org; Wed, 17 Mar 2010 20:03:21 -0400
Received: by bwz21 with SMTP id 21so1717081bwz.15
	for <grub-devel@gnu.org>; Wed, 17 Mar 2010 17:03:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=nhwDT+uP0i697ETNPRRz6LbCHXCxZAd4oIVy9Hq4MEo=;
	b=thFsW11VGiBXIWCdG7NoHGY0n5Fb6seZCXqS5tjw8AQMoLTNEs476Jv1HfEJMeLwUI
	NxWDQ/7AWGjtmES7FXOcaGXUUuoJUEkwURCBsl3zgGPzpNU8ID8KJlgqlIf3hdyYLiTA
	npnfynfCz7Ana6VmBpHcpqGLGHeAWKO8J/WvM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ZfGbQf3B0egc1+a9hD1D+ee7uVrV71m9iNM9yQPMRr3+4weUXWMZ6D+nguv1Q5KiMv
	ojQomdAlUvT83On1WBmuIaxM3BX7vG/MsVFJQxwhhd98FTqi175n4wNtvWEtcERXfbgb
	y82UUrwlGZ5BRrpl3osniN5M06RxCsKEE5aRg=
Received: by 10.204.4.135 with SMTP id 7mr1882471bkr.99.1268870600077;
	Wed, 17 Mar 2010 17:03:20 -0700 (PDT)
Received: from debian.bg45.phnet (gprs37.swisscom-mobile.ch [193.247.250.37])
	by mx.google.com with ESMTPS id 16sm5016218bwz.1.2010.03.17.17.03.17
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 17 Mar 2010 17:03:18 -0700 (PDT)
Message-ID: <4BA16DBB.7060704@gmail.com>
Date: Thu, 18 Mar 2010 01:03:07 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BA0FFCC.3000109@gmail.com> <20100317231211.GA30386@pina.cat>
In-Reply-To: <20100317231211.GA30386@pina.cat>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0CDEC1E70025626B44124447"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Broken build
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Mar 2010 00:03:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0CDEC1E70025626B44124447
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Carles Pina i Estany wrote:
> Hi,
>
> On Mar/17/2010, Bruce Dubbs wrote:
>  =20
>> With the addition of the internationalization code, building GRUB in
>> a separate directory fails.
>>    =20
>
> I'll take a look into it "soon" (next days or next week)
>
> Probably it's an easy thing, if someone checks it before please report
> :-)
>  =20
        cd $(srcdir) && $(XGETTEXT) -ctranslate --from-code=3Dutf-8 -o $@=

-f $< --keyword=3D_ --keyword=3DN_
to
        cd $(srcdir) && $(XGETTEXT) -ctranslate --from-code=3Dutf-8 -o $@=

-f po/POTFILES --keyword=3D_ --keyword=3DN_
Feel free to test & commit

> Thanks for the report,
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig0CDEC1E70025626B44124447
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuhbcIACgkQNak7dOguQgnFIgD9HWuk9VS65LOMSyAA9Yxvdv9y
+vKUeXYGhr0bJL65uboA/3uozdC4viyIPcRW+LXKPWbqHakJGeXQKPTDGp0/nkp2
=lYM0
-----END PGP SIGNATURE-----

--------------enig0CDEC1E70025626B44124447--


