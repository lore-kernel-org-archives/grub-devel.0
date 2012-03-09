Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S683i-0007vU-3Y
	for mharc-grub-devel@gnu.org; Fri, 09 Mar 2012 17:13:10 -0500
Received: from eggs.gnu.org ([208.118.235.92]:39223)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S683f-0007v1-CS
	for grub-devel@gnu.org; Fri, 09 Mar 2012 17:13:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S683d-0005RD-6I
	for grub-devel@gnu.org; Fri, 09 Mar 2012 17:13:06 -0500
Received: from mail-wi0-f177.google.com ([209.85.212.177]:36340)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S683c-0005R7-QC
	for grub-devel@gnu.org; Fri, 09 Mar 2012 17:13:05 -0500
Received: by wibhj13 with SMTP id hj13so831405wib.12
	for <grub-devel@gnu.org>; Fri, 09 Mar 2012 14:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=7QD4YNdH6iB8viMpFDZLPuCo6RT7mw+lEPNGVYm+3Go=;
	b=0l1lQHsfb924PfPJQ0FesJIkcU8b2otumT+YsWdsctWm7GxKUiX3OCXkyI3Yc7ptjA
	/TYmPihwMwfhZ2uwycN3R51w7hOrxnUw+9vPWVH9MfVt71gx3JvhRdDUdKU6RAARNOQM
	lBW2GEsTjR1kyQloTFlRJPNTMC8NJhlNeddwMAdlRI6+ub5I4X1JgXF9oNrJVH+MwbWY
	9vRWuDuELasNL/JXn/8u30ttZ56Lccu1LWsUZERKO5nFz30M6R92YGaBikNHvVimyqSk
	H+Dea8F2bVXzUfI88XDKxfESQ0V7zMlunw4TgTzh9mtj/vMhZjFT+mFIi1hqetuFSyCx
	upIQ==
Received: by 10.180.106.9 with SMTP id gq9mr8457437wib.17.1331331182605;
	Fri, 09 Mar 2012 14:13:02 -0800 (PST)
Received: from fedora.x201.phnet (60-68.203-62.cust.bluewin.ch. [62.203.68.60])
	by mx.google.com with ESMTPS id n8sm16062374wix.10.2012.03.09.14.13.00
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 09 Mar 2012 14:13:01 -0800 (PST)
Message-ID: <4F5A8065.5070706@gmail.com>
Date: Fri, 09 Mar 2012 23:12:53 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Helping upgrading Grub2's documentation
References: <4F57E833.1060501@gmail.com>
	<CAHh2SOQh1Tqb1P4tGddKfuuFQjo7svr11QU56yDSSk5ztGTwTA@mail.gmail.com>
In-Reply-To: <CAHh2SOQh1Tqb1P4tGddKfuuFQjo7svr11QU56yDSSk5ztGTwTA@mail.gmail.com>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig82880896533BD66F54DECAAE"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Fri, 09 Mar 2012 22:13:08 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig82880896533BD66F54DECAAE
Content-Type: multipart/mixed;
 boundary="------------030005090807000001020601"

This is a multi-part message in MIME format.
--------------030005090807000001020601
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08.03.2012 10:19, Jordan Uggla wrote:
> You can get a "full" list by running "pager=3D1; help" from the grub
> shell. This is obviously not ideal, and will only include commands
> available for the platform you're using, for instance grub-pc won't
> include the "appleloader" command. Hopefully someone else can give you
> a better list.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------030005090807000001020601
Content-Type: text/plain;
 name="cmdlist.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="cmdlist.txt"

LgpbCjkxNXJlc29sdXRpb24KYWNwaQphcHBsZWxvYWRlcgphdXRoZW50aWNhdGUKYmFja2dy
b3VuZF9jb2xvcgpiYWNrZ3JvdW5kX2ltYWdlCmJhY2t0cmFjZQpiYWRyYW0KYmxvY2tsaXN0
CmJvb3QKYnJlYWsKY2FjaGVpbmZvCmNhdApjaGFpbmxvYWRlcgpjbGVhcgpjbW9zY2xlYW4K
Y21vc3Rlc3QKY21wCmNvbmZpZ2ZpbGUKY29udGludWUKY3B1aWQKY3JjCmNyeXB0b21vdW50
CmN1dG1lbQpkYXRlCmRyaXZlbWFwCmR1bXAKZWNobwplZmllbXVfbG9hZGNvcmUKZWZpZW11
X3ByZXBhcmUKZWZpZW11X3VubG9hZApleGl0CmV4cG9ydApleHRyYWN0X2VudHJpZXNfY29u
ZmlnZmlsZQpleHRyYWN0X2VudHJpZXNfc291cmNlCmV4dHJhY3RfbGVnYWN5X2VudHJpZXNf
Y29uZmlnZmlsZQpleHRyYWN0X2xlZ2FjeV9lbnRyaWVzX3NvdXJjZQpmYWtlYmlvcwpmYWxz
ZQpmaXhfdmlkZW8KZnBzd2EKZnJlZWRvcwpmdW5jdGlvbmFsX3Rlc3QKZ2Ric3R1YgpnZGJz
dHViX2JyZWFrCmdkYnN0dWJfc3RvcApncHRzeW5jCmhhbHQKaGFzaHN1bQpoZHBhcm0KaGVs
bG8KaGVscApoZXhkdW1wCmluYgppbml0cmQKaW5pdHJkMTYKaW5sCmluc21vZAppbncKanBl
Z3Rlc3QKa2V5bWFwCmtleXN0YXR1cwprZnJlZWJzZAprZnJlZWJzZF9sb2FkZW52CmtmcmVl
YnNkX21vZHVsZQprZnJlZWJzZF9tb2R1bGVfZWxmCmtuZXRic2QKa25ldGJzZF9tb2R1bGUK
a25ldGJzZF9tb2R1bGVfZWxmCmtvcGVuYnNkCmtvcGVuYnNkX3JhbWRpc2sKbGVnYWN5X2No
ZWNrX3Bhc3N3b3JkCmxlZ2FjeV9jb25maWdmaWxlCmxlZ2FjeV9pbml0cmQKbGVnYWN5X2lu
aXRyZF9ub3VuemlwCmxlZ2FjeV9rZXJuZWwKbGVnYWN5X3Bhc3N3b3JkCmxlZ2FjeV9zb3Vy
Y2UKbGludXgKbGludXgxNgpsaXN0X2Vudgpsb2FkYmlvcwpsb2FkX2Vudgpsb2FkZm9udAps
b29wYmFjawpscwpsc2FjcGkKbHNhcG0KbHNkZXYKbHNlZmltbWFwCmxzZWZpc3lzdGFiCmxz
Zm9udHMKbHNtbWFwCmxzbW9kCmxzcGNpCmxzc2FsCmxzc3BkCmx1YQptZDVzdW0KbWVudWVu
dHJ5Cm1vZHVsZQptb2R1bGUyCm11bHRpYm9vdAptdWx0aWJvb3QyCm5ldF9hZGRfYWRkcgpu
ZXRfYWRkX2RucwpuZXRfYWRkX3JvdXRlCm5ldF9ib290cApuZXRfZGVsX2FkZHIKbmV0X2Rl
bF9kbnMKbmV0X2RlbF9yb3V0ZQpuZXRfZ2V0X2RoY3Bfb3B0aW9uCm5ldF9pcHY2X2F1dG9j
b25mCm5ldF9sc19hZGRyCm5ldF9sc19jYXJkcwpuZXRfbHNfZG5zCm5ldF9sc19yb3V0ZXMK
bmV0X25zbG9va3VwCm5vcm1hbApub3JtYWxfZXhpdApudGxkcgpvdXRiCm91dGwKb3V0dwpw
YXJ0dG9vbApwYXNzd29yZApwYXNzd29yZF9wYmtkZjIKcGFzc3dvcmRfc2NyeXB0CnBsYW45
CnBsYXkKcG5ndGVzdApwcm9iZQpweGVjaGFpbmxvYWRlcgpyZWFkCnJlYWRfYnl0ZQpyZWFk
X2R3b3JkCnJlYWRfd29yZApyZWJvb3QKcmVnZXhwCnJldHVybgpybW1vZApzYXZlX2Vudgpz
ZWFyY2gKc2VuZGtleQpzZXJpYWwKc2V0CnNldHBhcmFtcwpzZXRwY2kKc2hhMXN1bQpzaGEy
NTZzdW0Kc2hhNTEyc3VtCnNoaWZ0CnNsZWVwCnNvdXJjZQpzdWJtZW51CnN1c3BlbmQKdGVy
bWluYWxfaW5wdXQKdGVybWluYWxfb3V0cHV0CnRlcm1pbmZvCnRlc3QKdGVzdF9ibG9ja2Fy
Zwp0ZXN0bG9hZAp0Z2F0ZXN0CnRpbWUKdHJ1ZQp1bnNldAp1c2IKdmJlaW5mbwp2YmV0ZXN0
CnZpZGVvaW5mbwp2aWRlb3Rlc3QKd3JpdGVfYnl0ZQp3cml0ZV9kd29yZAp3cml0ZV93b3Jk
CnhudV9kZXZwcm9wX2xvYWQKeG51X2tlcm5lbAp4bnVfa2VybmVsNjQKeG51X2tleHQKeG51
X2tleHRkaXIKeG51X21rZXh0CnhudV9yYW1kaXNrCnhudV9yZXN1bWUKeG51X3NwbGFzaAp4
bnVfdXVpZAp6ZnMtYm9vdGZzCnpmc2luZm8KemZza2V5Cg==
--------------030005090807000001020601--

--------------enig82880896533BD66F54DECAAE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9agGUACgkQNak7dOguQglquwD/QZ9R/vCZ2rZ+zRPUylOIqfww
0Bh2QZyJfCrWEYC0zt4BALlTjIkCwmmVvQOjx+n7DOANq0l0u6Vlp5/lPvOHZESR
=mVYJ
-----END PGP SIGNATURE-----

--------------enig82880896533BD66F54DECAAE--

