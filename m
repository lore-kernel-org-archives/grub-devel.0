Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUIIi-0001qj-I3
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2016 13:18:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38037)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUIIg-0001nn-GH
	for grub-devel@gnu.org; Fri, 12 Feb 2016 13:18:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUIIf-0007lR-Ms
	for grub-devel@gnu.org; Fri, 12 Feb 2016 13:18:38 -0500
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:37419)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUIIf-0007ko-FN
	for grub-devel@gnu.org; Fri, 12 Feb 2016 13:18:37 -0500
Received: by mail-wm0-x22f.google.com with SMTP id g62so30405816wme.0
	for <grub-devel@gnu.org>; Fri, 12 Feb 2016 10:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=yEYGls6AYObYdM3MRHrSA3+XLisCCM0hEShlgzVZruw=;
	b=BXG5bvMcnDXZNp737r+pPAS6mfnEkqgPlntWgvI7Yvmut6Qtjc4e/vRLci7lvKMnv4
	splgOrRF/YJU8sw8zgPhLEi+K0mIhQEcp/UVk6v4b/WHMhpFJTWDEfu1QqqA4XeaPlsz
	RHP8KdlvVprpEHs/oQklKLoTopwc9VffqNvO7WmB6W5RiRkeyPeQiDlutypeJXBrMBIn
	r5dItyQI5EkL8CRBamnyJN/6M41+f3RqMS3XICXMbMU5bOetZclsj37RmvMg2v253sh1
	NOI4ZIziQipjTYprGlFKe1ZOUy7DFvFZBjq6nzE5C9mDUZ5/ZBtKP+28vZpCpXvtESYe
	oycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type;
	bh=yEYGls6AYObYdM3MRHrSA3+XLisCCM0hEShlgzVZruw=;
	b=cWSNcbLGXad66CQ88H9LIEYgkZGAPvCIYOgDuer/Qc/XRXBqY/aU4E8BjF/rPwsiPi
	PJd1vvBGk4pS/kQx8f6eSoqwB+sDZpwymfIuetlt+JzFzwkcXw1ZBNtknnBzbut8On5w
	uhBHk8UDu5+ZnxAE1ykzWU25oNTZtqnyMTOx8FiMCO0JuLyo7Ge6bhmk5PnZQzzEUGo2
	kkLt7vYFFM1zHskB5wJ672suM02Txc01VFI9Dz0zc8AwrtBOIZFj3BCMJ5N7S9FBQFwg
	lL9bHq9tRM6bWyQqyZqV5hKwX8fCmZDeCJ0qwjCNJlvwb24WwjKT8eV1V26YJP6aWZso
	yfFQ==
X-Gm-Message-State: AG10YOT4+4bAaBwe/qD3I0lTS+pyDcBUE06e5oeAgj/ZGVrOwCTTFiwUvWOngDBWNDrayQ==
X-Received: by 10.194.186.170 with SMTP id fl10mr3610255wjc.29.1455301116820; 
	Fri, 12 Feb 2016 10:18:36 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:a2a8:cdff:fe64:b3b5?
	([2620:0:105f:fd00:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	p125sm2904466wmd.16.2016.02.12.10.18.35 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 12 Feb 2016 10:18:35 -0800 (PST)
Subject: Re: CMOS_ADDRESS of ThinkVantage
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <55BE3726.1040206@web.de>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56BE21EE.5020802@gmail.com>
Date: Fri, 12 Feb 2016 19:18:22 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.5.0
MIME-Version: 1.0
In-Reply-To: <55BE3726.1040206@web.de>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="eg287PLQsDe4EMtVeiwlCEEPAeBtKENtk"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22f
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
X-List-Received-Date: Fri, 12 Feb 2016 18:18:39 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--eg287PLQsDe4EMtVeiwlCEEPAeBtKENtk
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 02.08.2015 17:28, Andreas Freimuth wrote:
> Hi,
>=20
> i just wonted to contribute the correct CMOS address for the
> ThinkVantage-Button for:
>=20
> LENOVO ThinkPad T410s (2912W1C)
>=20
> it is:
>=20
> GRUB_BUTTON_CMOS_ADDRESS=3D101:3
>=20
Added to docs, thank you
> Regards
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--eg287PLQsDe4EMtVeiwlCEEPAeBtKENtk
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAla+Ie4ACgkQmBXlbbo5nOt8DAD/d/rVFjcriGXVQB6bgK1kF1e/
ea0ZQCTLPibOMJm/ASwA/iaSZS0lLhc9vdcsGMApjjCl5TVKzNU5AMl7S8Tj93s6
=dTnq
-----END PGP SIGNATURE-----

--eg287PLQsDe4EMtVeiwlCEEPAeBtKENtk--

