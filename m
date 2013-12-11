Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqiH7-0002pW-Uh
	for mharc-grub-devel@gnu.org; Wed, 11 Dec 2013 06:48:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55960)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqiH1-0002ox-Dq
	for grub-devel@gnu.org; Wed, 11 Dec 2013 06:48:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqiGw-0004fF-Dh
	for grub-devel@gnu.org; Wed, 11 Dec 2013 06:48:15 -0500
Received: from mail-ee0-f54.google.com ([74.125.83.54]:41381)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqiGw-0004f4-6r
	for grub-devel@gnu.org; Wed, 11 Dec 2013 06:48:10 -0500
Received: by mail-ee0-f54.google.com with SMTP id e51so2705756eek.27
	for <grub-devel@gnu.org>; Wed, 11 Dec 2013 03:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=cMWLxxV7QoY5w9XQvUMQRzPjQqezMsK9OzafUVovZuU=;
	b=WKM1JJQEcn5EbdHXTNX8EXI4J6/ISOQ41wC11TAih94wFnVV1i3TeJQ3n2OzOHAxMO
	W6WJHGvFjwmI5726N8RCx2bb5sMq7mD5xcBufMBM2QhBfWtUAWPAjTNsk+mF/JmQ/NTx
	7rw57Enz+8X9AxKb3uWbco1w9tBFp8RK2kY1i3qjH47s5xbGcqxJ++liLi8RvmFGUBPf
	wygw1nQx0lLFiZZeZwncMFU/eaWZrQ1PvpCL2PUwaAcRroh1u47Sh9We6Wom/z+wtAa+
	WZp+NsdkNY0LKxk9uU5QE1fkKTBo+xbWBzb2+D7hIVozXslmRliq6gp8hZglw9WgLQ3R
	GCcw==
X-Received: by 10.14.194.1 with SMTP id l1mr1209672een.103.1386762454484;
	Wed, 11 Dec 2013 03:47:34 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85]) by mx.google.com with ESMTPSA id
	z42sm52667502eeo.17.2013.12.11.03.47.32 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 11 Dec 2013 03:47:33 -0800 (PST)
Message-ID: <52A850D4.40900@gmail.com>
Date: Wed, 11 Dec 2013 12:47:32 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: Ian Campbell <Ian.Campbell@citrix.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>
	<1384360619.29080.0.camel@kazak.uk.xensource.com>
	<5283C406.7010708@gmail.com>
	<1384418221.7059.30.camel@dagon.hellion.org.uk>
In-Reply-To: <1384418221.7059.30.camel@dagon.hellion.org.uk>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="FMcx9CNekU5PJtu4qjFggan6m64bL72dD"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.54
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Wed, 11 Dec 2013 11:48:20 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--FMcx9CNekU5PJtu4qjFggan6m64bL72dD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I can't confirm for 100% now, but I'll be 90-95% at FOSDEM and if I'll
be ther I'm ok to give a talk. Is this offer still on the table?
On 14.11.2013 09:37, Ian Campbell wrote:
> On Wed, 2013-11-13 at 19:25 +0100, Vladimir '=CF=86-coder/phcoder' Serb=
inenko
> wrote:
>> On 13.11.2013 17:36, Ian Campbell wrote:
>>> On Sat, 2013-11-09 at 21:52 +0100, Vladimir '=CF=86-coder/phcoder' Se=
rbinenko
>>> wrote:
>>>> Hello, all. pvgrub2 has just became part of upstream grub as ports i=
386-xen and x86_64-xen.
>>>> http://git.savannah.gnu.org/cgit/grub.git
>>>
>>> I was just talking to some folks here and we thought this might make =
an
>>> interesting topic for a talk at fosdem e.g. in the virt and iaas room=
=2E
>>> http://lists.xen.org/archives/html/xen-devel/2013-10/msg01824.html
>>> http://www.xenproject.org/about/events/viewevent/74-fosdem-2014-virtu=
alization-and-iaas-devroom.html
>>>
>>> I guess you have some interesting war stories from doing a pv port an=
d
>>> all the kexec/launching stuff?
>>>
>> Yes, I can give a talk. Even though it's not clear to me what yet what=

>> the contents will be.
>=20
> AFAICT you did this port with only a pretty minimal amount of input fro=
m
> Xen developers, xen-devel, etc which is pretty impressive. I thought yo=
u
> might have some interesting insights into some of the murkier corners o=
f
> the Xen PV architecture, things that were easier/harder than expected,
> perhaps some general thoughts or advice on doing a PV OS port etc.
>=20
>>  Does giving a talk gives right to stay at student
>> campus there? (it's the case for some conferences but not all)
>=20
> I can't find the reference but I seem to remember seeing somewhere that=

> fosdem offer neither travel not accommodation subsidies.
>=20
> Also, this is a devroom rather than main track. When I've given a
> devroom talk in the past it was never suggested to me, but I also never=

> asked.
>=20
> Ian.
>=20
>=20



--FMcx9CNekU5PJtu4qjFggan6m64bL72dD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKoUNQACgkQmBXlbbo5nOsDrAD7B/xCrwrZPEkklvL7LEwOmeax
DZU+fRsNTw7AYINqp+UA/iIZNDaOvYheVR5QVntZIwGkfqeuRijx3PYPaLVPurH5
=EXkf
-----END PGP SIGNATURE-----

--FMcx9CNekU5PJtu4qjFggan6m64bL72dD--

