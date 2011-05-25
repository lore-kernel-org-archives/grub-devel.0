Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QPJCN-0002Kw-Ah
	for mharc-grub-devel@gnu.org; Wed, 25 May 2011 14:52:51 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42739)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1QPJCL-0002Ko-Du
	for grub-devel@gnu.org; Wed, 25 May 2011 14:52:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1QPJCK-0006nJ-7Q
	for grub-devel@gnu.org; Wed, 25 May 2011 14:52:49 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:34181)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1QPJCJ-0006n8-Rn
	for grub-devel@gnu.org; Wed, 25 May 2011 14:52:48 -0400
Received: by fxm18 with SMTP id 18so36175fxm.0
	for <grub-devel@gnu.org>; Wed, 25 May 2011 11:52:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:subject:from:to:content-type:date:message-id
	:mime-version:x-mailer;
	bh=cwyH1BnimmOufLkdo14UKEBA6t7IJEb0YTLzVV7QOO4=;
	b=OjIsa1uV4xuw4dSzixa+19qT1URjea0loFiBja5TgpeIcbNKI5UIsuYs77pr5H4ufn
	c5avf9lSd05VCYCLeejk/uA0Q3nTmXUousS1cjvfcoc1yXA/EAvVO9kvRHsHePUDilqd
	VqUlCkYCCZ4sKYwkml/xkEY35dqCBTeFsw0S0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=subject:from:to:content-type:date:message-id:mime-version:x-mailer;
	b=ls/iITbUs9QhflV3eEcp+3A+66yiqahgr0tZ2zwNyxvAvM/vmBIqXUDoaYy+AAHBWa
	nIu5CUeKsQ4Or12dkqlEuDGDUsWhD6ZNZyaqz1c5Tit0z8AMXDFSfNYRwnCYTX1OxSxZ
	PfjKNrzPMpj9+KwW6oKV/ycXAO7Ae5IyvZ51g=
Received: by 10.223.73.199 with SMTP id r7mr3671055faj.118.1306349566876;
	Wed, 25 May 2011 11:52:46 -0700 (PDT)
Received: from [192.168.2.2] (p5499DF57.dip.t-dialin.net [84.153.223.87])
	by mx.google.com with ESMTPS id p15sm329933faa.17.2011.05.25.11.52.45
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 25 May 2011 11:52:46 -0700 (PDT)
Subject: [MERGE] * util/grub-mkconfig_lib.in: Add some more missing quotes.
From: Alexander Kurtz <kurtz.alex@googlemail.com>
To: grub-devel@gnu.org
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-7VtDhhI+TDBf8b1fZCZp"
Date: Wed, 25 May 2011 20:52:44 +0200
Message-ID: <1306349564.16077.3.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Wed, 25 May 2011 18:52:50 -0000


--=-7VtDhhI+TDBf8b1fZCZp
Content-Type: multipart/mixed; boundary="=-9mNRjlPPR9sb4cljhZyF"


--=-9mNRjlPPR9sb4cljhZyF
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear GRUB developers,

please merge the attached patch adding some more quoting to
grub-mkconfig_lib. This should really fix Debian bug #612417.

Best regards

Alexander Kurtz

--=-9mNRjlPPR9sb4cljhZyF
Content-Disposition: attachment; filename="grub-bzr-3320.patch"
Content-Type: text/x-patch; name="grub-bzr-3320.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

IyBCYXphYXIgbWVyZ2UgZGlyZWN0aXZlIGZvcm1hdCAyIChCYXphYXIgMC45MCkNCiMgcmV2aXNp
b25faWQ6IGt1cnR6LmFsZXhAZ29vZ2xlbWFpbC5jb20tMjAxMTA1MjUxNzQyNTEtXA0KIyAgIGxz
ajNyYzEyZm5xdmRsOXcNCiMgdGFyZ2V0X2JyYW5jaDogaHR0cDovL2J6ci5zYXZhbm5haC5nbnUu
b3JnL3IvZ3J1Yi90cnVuay9ncnViLw0KIyB0ZXN0YW1lbnRfc2hhMTogM2Y0YzYxMzljMDcwMWEx
ZjdiN2QyMTJiYWIyNzViMGEzMDU4ZTMzMw0KIyB0aW1lc3RhbXA6IDIwMTEtMDUtMjUgMjA6NDg6
NTMgKzAyMDANCiMgYmFzZV9yZXZpc2lvbl9pZDogcGhjb2RlckBnbWFpbC5jb20tMjAxMTA1MjEw
NTA1NDYteWg4YjRvazdpbWYyZzdwMg0KIyANCiMgQmVnaW4gcGF0Y2gNCj09PSBtb2RpZmllZCBm
aWxlICd1dGlsL2dydWItbWtjb25maWdfbGliLmluJw0KLS0tIHV0aWwvZ3J1Yi1ta2NvbmZpZ19s
aWIuaW4JMjAxMS0wNC0xMCAxMzozMDo0NSArMDAwMA0KKysrIHV0aWwvZ3J1Yi1ta2NvbmZpZ19s
aWIuaW4JMjAxMS0wNS0yNSAxNzo0Mjo1MSArMDAwMA0KQEAgLTYzLDcgKzYzLDcgQEANCiANCiAg
ICMgLi4uIG9yIGlmIHdlIGNhbid0IGZpZ3VyZSBvdXQgdGhlIGFic3RyYWN0aW9uIG1vZHVsZSwg
Zm9yIGV4YW1wbGUgaWYNCiAgICMgbWVtYmVybGlzdCBmYWlscyBvbiBhbiBMVk0gdm9sdW1lIGdy
b3VwLg0KLSAgaWYgJHtncnViX3Byb2JlfSAtdCBhYnN0cmFjdGlvbiAkcGF0aCA+IC9kZXYvbnVs
bCAyPiYxIDsgdGhlbiA6IDsgZWxzZQ0KKyAgaWYgIiR7Z3J1Yl9wcm9iZX0iIC10IGFic3RyYWN0
aW9uICIkcGF0aCIgPiAvZGV2L251bGwgMj4mMSA7IHRoZW4gOiA7IGVsc2UNCiAgICAgcmV0dXJu
IDENCiAgIGZpDQogDQoNCiMgQmVnaW4gYnVuZGxlDQpJeUJDWVhwaFlYSWdjbVYyYVhOcGIyNGdZ
blZ1Wkd4bElIWTBDaU1LUWxwb09URkJXU1pUV1J2cytmVUFBWG5mZ0FBUVZYUC8vM0lJDQpBQUMv
Ly8vNlVBTjIxYlZXMEJac2hKUW1VMHhNakV4R21VeFBSVFpUYUUwSHBNQ1NRalFhUjZaUnFORFNC
Nk1vMm85UU1RWVlrRXlKDQprbmt5RFUwRFFHUnBvQWFCZ05BQUFOQUFBQUFBTUJvQUFCb0FBQUFB
Rk54dysxZlF6ZFFOVzNBQ21MN1lhUWRjM1RsaE0xOFlzTTF2DQprdjNDSTJJNEprbzlFT05Udmll
elI2OGNlRHhPUzlFSG9TNmY3azlzYms3bnZzRzR1UkVwc2k4dGQwcC9CR3RmdDEzVlhpaUtZUzhO
DQpTNzFSNEpUcEVnUmphNTVkZkhMdmtEbHlOdkJMQ0NTSUx6Z0hHdDZDTE9HVTZpOHZRcURRZkUz
bG0rRktxMkw4ekNoZnRubGZRbW9QDQpkaXNPRWNmTFVJclQ0T29wcjhSUlZGaEhJMkhvdjVLTkJl
VWpsVXUwTUN2M1QyRVhxcjFZNDZnNklBeThTcXFnTE1CYVlQQmlVWnJsDQpSZGdteVZaQUhDbHpT
Y0cvQldRMGM2Q2ZNV2s3S1B6dDF5VHRXZ1ltMDFuV3BadGhlcG9USU1Yc2NZRzZuQVl2aUduUzVK
UW1hMmxtDQpFYnN5Rk1MYkRIeUtzQVF4WlNFM2JwZGN0dWVDM3Jtc0ZhVk10NXIzRmw4WmVDbWVQ
VGN1cUNxcTlqQ2RvQ3N2bmU4SFQyYW9aSnJPDQpyb1U1d28yQmhGakFCb3FBa0JSQmtoNkRLbzdT
MmRoaDc1cGV2QVBsS0xLUTBNR0hkc1RKcDJoNEJsNTczakJwQ2kzbk56OGFIS2xtDQpWcEtBVlNP
Q1hobk96YnhraTRadUgrVjRjcURaSHB3V1p6ckNJNXZJUTh0d2FSUm5IZVFQeHhmSlpxZ3pFTGtp
ZnlCOU5XbmJua1RrDQo4YTVReU40ZkZKQjlnWmJqekZKRm82Yk1XOUR4cU1XODczNGM4N2JXWk5s
akREcER4c0x0MDlES2VadDlLTUdaZXJUcFVsVElZSmkyDQpsMXJRdnhkamVQekJJQTlSVXdjbkxt
VjBES1diU3lNc0R2ZHJlS0pweUd1VUF2UndTK0VpSGJMNlkzMVZmSDNUTndiZ3p2dnBUUzExDQo0
TXE3ZlNaQ3pFMkE2eElZMU1QRlA3QjJDZlY4NFV4WjNoa0hFYlV3Vm1wWUpyd3FDOHZHVGFKTVVM
WUV3T2FGb29sMVM2MHZySUhkDQpOamMxZlVXTlVqQUlKYjArK2VTT3paaHhHakNNU2tKVW9zRWhH
TGdFNGhoUnpBN2FDSG81Mkw1MTZRRk1uZ1hFaDZpUnVZQzBtZ2F3DQpMcVQwblk4Nks0d09hOUkv
cnhCd0VxTVhkdW83VjdVS1NibUs2OWlXcWdOM3NKdHNFVWVFaDJrcGpWY3ptdVdoN2F3TGhPVDQ5
cnR1DQpSN214czdnZFlLSytPT1d2RzVzQTJOVEtlajNma20yck9ST2l1ZTBMNWtqdnhDU1pyR1Uz
Q1ZIOS9kYi8vbWxYalBTSXIwNE53bUpFDQoyS1lScXdDdlNRdTN0K3hkeVJUaFFrQnZzK2ZVDQo=


--=-9mNRjlPPR9sb4cljhZyF--

--=-7VtDhhI+TDBf8b1fZCZp
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQIcBAABAgAGBQJN3U/8AAoJECmUnEL6df6RGmYP/RYcidQiL2lLP3YtQxHh7ttI
y4VrWjsiM9/dCirTbIMk2JO6QSeVO3BllPpxUFzce7q7g6f76dnaLVc05nFOAOYT
uYcG95ZSpCtUor7czlA6Luy1bWgg9nVx86tSNr1bg/JMQEcc9JhxfDL0x5WD+uhz
JZCHg6pDTClH6ILBs1/89rDB2AsybP1GZGz3EetprlusHgfJs8+Xa2ZbKToIGuz8
0z1X3Zf4YCwzypPf+cYbQWpHWitjdp6XSiGFHacxm9XKXbrZa1zvOrxxei0gwC08
fLmZq2lfv5fsZ+gJGfSG9IYCk8iYcJOCTArt61kzoT2CT6rNE2NGUYxTlZTSAxY8
xxbeuuJXJzguZyZMcyaylt1tpZ9axlrEUe1eh63TwGUOf34KvgOmEjLtyrxUzZmP
bejcTdLLwrZHFmdGncaSQqxZAehjFtNPI78MWq9xGrxMgEQe4MezhFvXKO5macQt
auJYWCxX44GstP8AkHihg793Nz/b68j62rVbdCeZn0E9Jj5KjKjuhYkSNr0Ux8Lb
DHudndjc7pdpaQkvYLfxvfW4SG70NNPkIswdPLQEoxNJWTU1bdykbR4OGybGrCWj
DizgY7s8n/KfnoWxHfvnkcCi+zHKlNisS7GpMxTCnwzlm62o6DI/1AKwyqYyvpAA
k85d6p9RqGXtbfVIwgOz
=pzy1
-----END PGP SIGNATURE-----

--=-7VtDhhI+TDBf8b1fZCZp--


