Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSdO8-00080l-PP
	for mharc-grub-devel@gnu.org; Wed, 06 Jan 2010 16:25:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSdO6-0007yk-V6
	for grub-devel@gnu.org; Wed, 06 Jan 2010 16:25:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSdO2-0007ss-54
	for grub-devel@gnu.org; Wed, 06 Jan 2010 16:25:54 -0500
Received: from [199.232.76.173] (port=60985 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSdO2-0007sS-18
	for grub-devel@gnu.org; Wed, 06 Jan 2010 16:25:50 -0500
Received: from mail-fx0-f228.google.com ([209.85.220.228]:40628)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NSdO1-0006Ip-Cp
	for grub-devel@gnu.org; Wed, 06 Jan 2010 16:25:49 -0500
Received: by fxm28 with SMTP id 28so8943099fxm.26
	for <grub-devel@gnu.org>; Wed, 06 Jan 2010 13:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=3HUtT0UBKbjdbQjwgcsm1N1ED4GcH4f1gwqBsTZ2R20=;
	b=orYWRISdhhivBSf4U4PIK3sNr17D1OzceZAMWHHpC/AnHK582Fjxm6yNp5YTQTX5sZ
	iK8Jme1tk0ED1dm/kibEfA2jkWl8jpjwt0TZcQbwX4OJRi8e+lZXe7s0fpaGICvfls3E
	SIM9HrdSFGHXGjCooGtBUKNoQSTFXkwtF2Ns8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=xII+TES4yx/8xwtKxoHYVvYLkD3Inl5WSM8tzBqkpoOrncooKs2JNBy8PhZLR8XGfo
	tbAiiO75552LhUlrhZlta9pHXzxkohVz6+1jeDj+DOPgn5kLad3abpd/LIRCmtSuwpPE
	mDFwep51NjTTqmIhdFtjy07g1x3G6SF2HZ7Ow=
Received: by 10.223.4.220 with SMTP id 28mr3655783fas.18.1262813148237;
	Wed, 06 Jan 2010 13:25:48 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.172.126])
	by mx.google.com with ESMTPS id c28sm30686667fka.19.2010.01.06.13.25.47
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 06 Jan 2010 13:25:47 -0800 (PST)
Message-ID: <4B44FFD3.8090702@gmail.com>
Date: Wed, 06 Jan 2010 22:25:39 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B44EF19.7040504@gmail.com> <4B44F5D7.5000903@gmail.com>
In-Reply-To: <4B44F5D7.5000903@gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig86DF14FD72D909B6CEF3A577"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [BRANCH] Bidi support.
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
X-List-Received-Date: Wed, 06 Jan 2010 21:25:55 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig86DF14FD72D909B6CEF3A577
Content-Type: multipart/mixed;
 boundary="------------080708090605040808060300"

This is a multi-part message in MIME format.
--------------080708090605040808060300
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bruce Dubbs wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> Hello, all. I'm here to announce initial bidi support in one of my
>> branches, namely people/phcoder/bidi.=20
>
> Looks very nice.
>
Thanks
> Is there a location where the grub.cfg file that generated the image
> can be viewed?
Attached. Mostly based on Colin's overlay grub.cfg.
>
>   -- Bruce
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------080708090605040808060300
Content-Type: text/plain;
 name="grub.cfg"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename="grub.cfg"

aW5zbW9kIGJpb3NkaXNrCmluc21vZCBwYwppbnNtb2QgZm9udAppbnNtb2QgdmJlCmluc21v
ZCBnZnh0ZXJtCmluc21vZCB2aWRlb3Rlc3QKaW5zbW9kIHRnYQppbnNtb2QgcG5nCmluc21v
ZCBnZnhtZW51Cgojc2V0IGdmeG1vZGU9IjY0MHg0ODAiCmdmeG1vZGU9IjgwMHg2MDAiCgps
b2FkZm9udCAvYm9vdC9ncnViL2ZvbnRzL2dudS11bmlmb250LTIwMDgtMDQtMDZfdGFnZ2Vk
LnBmMgpsb2FkZm9udCAvYm9vdC9ncnViL3RoZW1lcy9kZWJpYW4tbGVubnkvdmVyYV9zYW5z
XzEwLnBmMgpsb2FkZm9udCAvYm9vdC9ncnViL3RoZW1lcy9kZWJpYW4tbGVubnkvdmVyYV9z
YW5zXzEyLnBmMgpsb2FkZm9udCAvYm9vdC9ncnViL3RoZW1lcy9kZWJpYW4tbGVubnkvdmVy
YV9zYW5zX2JvbGRfMTQucGYyCgpnZnh0ZXJtX2ZvbnQ9InVuaWZvbnQgUmVndWxhciAxNiIK
CnNlcmlhbAp0ZXJtaW5hbF9pbnB1dCBjb25zb2xlIHNlcmlhbAp0ZXJtaW5hbF9vdXRwdXQg
Z2Z4dGVybSBzZXJpYWwKCiNtZW51dmlld2VyPSJ0ZXh0IgojcHJlZml4PSIvYm9vdC9ncnVi
IgppY29uZGlyPS9ib290L2dydWIvdGhlbWVzL2ljb25zLwoKIyBTZXQgdGhlIGluaXRpYWwg
Z2Z4bWVudSB0aGVtZS4KI3RoZW1lPSIvYm9vdC9ncnViL3RoZW1lcy91YnVudHUyL3RoZW1l
LnR4dCIKdGhlbWU9Ii9ib290L2dydWIvdGhlbWVzL2RlYmlhbi1sZW5ueS90aGVtZS50eHQi
CiN0aGVtZT0iL2Jvb3QvZ3J1Yi90aGVtZXMvdWJ1bnR1MS90aGVtZS50eHQiCgojdGhlbWU9
Ii9ib290L2dydWIvdGhlbWVzL3dpbnRlci90aGVtZS50eHQiCiN0aGVtZT0iL2Jvb3QvZ3J1
Yi90aGVtZXMvcHJvdG8vdGhlbWUudHh0IgojdGhlbWU9Ii9ib290L2dydWIvdGhlbWVzL3Vi
dW50dWdsb3cvdGhlbWUudHh0IjsgZ2Z4bW9kZT0iMTAyNHg3NjgiCgojIENob29zZSB0aGUg
Zm9udCBmb3IgZ2Z4dGVybS4KCiMjIyMjIyMjIyMjIyMjIyMjIyMjCiMjIyMgQkVHSU4gTUVO
VSAjIyMjCgp0aW1lb3V0PTgKZGVmYXVsdD0iMyIKZmFsbGJhY2s9IjIgMSIKCm1lbnVlbnRy
eSAiT3BlblNVU0Ug15TXqdeg15QgMjAxMCDXmNeV15HXlCDXnNea4oCsIiAtLWNsYXNzIG9w
ZW5zdXNlIC0tY2xhc3MgbGludXggLS1jbGFzcyBvcyB7CiAgZWNobyAiT3BlblNVU0U6IFBy
ZXNzIEVudGVyLiIKICByZWFkCn0KbWVudWVudHJ5ICJHZW50b28gTGludXgiIC0tY2xhc3Mg
Z2VudG9vIC0tY2xhc3MgbGludXggLS1jbGFzcyBvcyB7CiAgZWNobyAiR2VudG9vOiBQcmVz
cyBFbnRlci4iCiAgcmVhZAp9Cm1lbnVlbnRyeSAiVWJ1bnR1IDguMDQiIC0tY2xhc3MgdWJ1
bnR1IC0tY2xhc3MgbGludXggLS1jbGFzcyBvcyB7CiAgZWNobyAiVWJ1bnR1OiBQcmVzcyBF
bnRlci4iCiAgcmVhZAp9Cm1lbnVlbnRyeSAiS3VidW50dSA4LjA0IiAtLWNsYXNzIGt1YnVu
dHUgLS1jbGFzcyBsaW51eCAtLWNsYXNzIG9zIHsKICBlY2hvICJLdWJ1bnR1OiBQcmVzcyBF
bnRlci4iCiAgcmVhZAp9Cm1lbnVlbnRyeSAiTGludXggTWludCIgLS1jbGFzcyBsaW51eG1p
bnQgLS1jbGFzcyBsaW51eCAtLWNsYXNzIG9zIHsKICBlY2hvICJMaW51eCBNaW50OiBQcmVz
cyBFbnRlci4iCiAgcmVhZAp9Cm1lbnVlbnRyeSAiU2FiYXlvbiIgLS1jbGFzcyBzYWJheW9u
IC0tY2xhc3MgbGludXggLS1jbGFzcyBvcyB7CiAgZWNobyAiR2VudG9vOiBQcmVzcyBFbnRl
ci4iCiAgcmVhZAp9Cm1lbnVlbnRyeSAiRGViaWFuIiAtLWNsYXNzIGRlYmlhbiAtLWNsYXNz
IGxpbnV4IC0tY2xhc3Mgb3MgewogIGVjaG8gIkRlYmlhbjogUHJlc3MgRW50ZXIuIgogIHJl
YWQKfQptZW51ZW50cnkgIldpbmRvd3MgWFAiIC0tY2xhc3MgIndpbmRvd3MgeHAiIC0tY2xh
c3Mgd2luZG93cyAtLWNsYXNzIG9zIHsKICBlY2hvICJXaW5kb3dzIFhQOiBQcmVzcyBFbnRl
ci4iCiAgcmVhZAp9CiMgQ2hpbmVzZSAmIFVURi04IHRlc3QgZnJvbSBDYXJib24gSmlhby4K
bWVudWVudHJ5ICLku47noaznm5jnmoTnrKzkuIDkuLvliIbljLrlkK/liqgiIC0tY2xhc3Mg
IndpbmRvd3MgeHAiIC0tY2xhc3Mgd2luZG93cyAtLWNsYXNzIG9zIHsKICBlY2hvICJXaW5k
b3dzIFhQLCBDaGluZXNlIFVURi04IG1lbnUgaXRlbSB0ZXN0OiBQcmVzcyBFbnRlci4iCiAg
cmVhZAp9Cm1lbnVlbnRyeSAiQml0bWFwIGdyYXBoaWNzIHRlc3QiIHsKICB2aWRlb3Rlc3Qg
LWQgYml0bWFwcwp9Cm1lbnVlbnRyeSAiU3dpdGNoIHRvIHRleHQgbWVudSIgewogIHVuc2V0
IHRoZW1lCn0KbWVudWVudHJ5ICJTd2l0Y2ggdG8gZ3JhcGhpY2FsIG1lbnUiIHsKICBzZXQg
dGhlbWU9Ii9ib290L2dydWIvdGhlbWVzL3dpbnRlci90aGVtZS50eHQiCn0KCiMjIyMgIEVO
RCBNRU5VICAjIyMjCiMjIyMjIyMjIyMjIyMjIyMjIyMjCgo=
--------------080708090605040808060300--

--------------enig86DF14FD72D909B6CEF3A577
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktE/9oACgkQNak7dOguQglrbQD9G0V8C87MNY9wZGcxOFXLRSD5
Ep0a7tjeSnJsTkEtVacBAJKcLNQ9zmGoIN9R5EgXiJMHWqRLWiMFfrGh9zOUckV/
=yzwu
-----END PGP SIGNATURE-----

--------------enig86DF14FD72D909B6CEF3A577--


