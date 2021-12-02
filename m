Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mseOu-0007sE-FN
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2021 00:12:56 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41906)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jgross@suse.com>) id 1mseOs-0007rS-Fh
 for grub-devel@gnu.org; Thu, 02 Dec 2021 00:12:54 -0500
Received: from smtp-out1.suse.de ([195.135.220.28]:55038)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jgross@suse.com>) id 1mseOq-0001wb-CS
 for grub-devel@gnu.org; Thu, 02 Dec 2021 00:12:53 -0500
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 17D6C21763;
 Thu,  2 Dec 2021 05:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
 t=1638421969; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=pFdqQVVpbBgXpVXWFXdeZIiXDaw44OrVHUdCh8ayGXY=;
 b=hAEqZd22AUu3DcoFFHdBdgVWcGDbt+EuaSStiFQ2IZhfpMo3DKEYPT2VEz7YpxiL3lqT4N
 FBBaMqTIfEH3XPOdXKRr69X6fFsjal43L5uxrEQ8VkmsCJwqGQc/3is19Mq4L4pO5vw4XE
 KeXachrkFi6d76aCmNjIGEojl+rkr2Q=
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap2.suse-dmz.suse.de (Postfix) with ESMTPS id E059113DE4;
 Thu,  2 Dec 2021 05:12:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap2.suse-dmz.suse.de with ESMTPSA id P9CRM9BVqGEBDwAAMHmgww
 (envelope-from <jgross@suse.com>); Thu, 02 Dec 2021 05:12:48 +0000
Subject: Re: grub2 + xen + lz4 kernels
To: Shaun Reitan <shaun.reitan@ndchost.com>, Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <em3db5f780-c842-4b06-9999-dadf523ef054@desktop-19ukaum>
 <7cc0acc4-34e3-7666-5e39-9470b0f34b4a@suse.com>
 <20211130173320.jkbw4dmkzxv4r7jv@tomti.i.net-space.pl>
 <em90850003-6371-49be-8be1-49863602fbbd@desktop-19ukaum>
From: Juergen Gross <jgross@suse.com>
Message-ID: <2e82748f-d3b1-e6e0-49f7-b3880ba49feb@suse.com>
Date: Thu, 2 Dec 2021 06:12:48 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.12.0
MIME-Version: 1.0
In-Reply-To: <em90850003-6371-49be-8be1-49863602fbbd@desktop-19ukaum>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="kxHBe7ADZhcxGGnUEeOnC63crUBxQaCvT"
Received-SPF: pass client-ip=195.135.220.28; envelope-from=jgross@suse.com;
 helo=smtp-out1.suse.de
X-Spam_score_int: -65
X-Spam_score: -6.6
X-Spam_bar: ------
X-Spam_report: (-6.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-2.211,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 02 Dec 2021 05:12:54 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--kxHBe7ADZhcxGGnUEeOnC63crUBxQaCvT
Content-Type: multipart/mixed; boundary="p0WDVWlkkvmKum1oUTmxfnagfasdXZtcJ";
 protected-headers="v1"
From: Juergen Gross <jgross@suse.com>
To: Shaun Reitan <shaun.reitan@ndchost.com>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Message-ID: <2e82748f-d3b1-e6e0-49f7-b3880ba49feb@suse.com>
Subject: Re: grub2 + xen + lz4 kernels
References: <em3db5f780-c842-4b06-9999-dadf523ef054@desktop-19ukaum>
 <7cc0acc4-34e3-7666-5e39-9470b0f34b4a@suse.com>
 <20211130173320.jkbw4dmkzxv4r7jv@tomti.i.net-space.pl>
 <em90850003-6371-49be-8be1-49863602fbbd@desktop-19ukaum>
In-Reply-To: <em90850003-6371-49be-8be1-49863602fbbd@desktop-19ukaum>

--p0WDVWlkkvmKum1oUTmxfnagfasdXZtcJ
Content-Type: multipart/mixed;
 boundary="------------274E5915E2732ABB6AA1727B"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------274E5915E2732ABB6AA1727B
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 01.12.21 20:24, Shaun Reitan wrote:
> Hi Daniel thanks for your reply!=C2=A0 You mentioned finding a new LZ4 =

> library but grub2 already looks to support lz4 compressed kernels. The =

> issue is that they don't look to be supported under the Xen platform=20
> with a target of x86_64.

Grub does "support" lz4 compressed kernels by letting them decompress
themselves.

This can't work with Xen PV mode as grub needs to access the ELF notes
in the compressed part of the kernel, so grub needs to do some
decompressing itself.


Juergen

--------------274E5915E2732ABB6AA1727B
Content-Type: application/pgp-keys;
 name="OpenPGP_0xB0DE9DD628BF132F.asc"
Content-Transfer-Encoding: quoted-printable
Content-Description: OpenPGP public key
Content-Disposition: attachment;
 filename="OpenPGP_0xB0DE9DD628BF132F.asc"

-----BEGIN PGP PUBLIC KEY BLOCK-----

xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOBy=
cWx
w3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJvedYm8O=
f8Z
d621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJNwQpd369y=
9bf
IhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvxXP3FAp2pkW0xq=
G7/
377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEBAAHNHEp1ZXJnZW4gR=
3Jv
c3MgPGpnQHBmdXBmLm5ldD7CwHkEEwECACMFAlOMcBYCGwMHCwkIBwMCAQYVCAIJCgsEFgIDA=
QIe
AQIXgAAKCRCw3p3WKL8TL0KdB/93FcIZ3GCNwFU0u3EjNbNjmXBKDY4FUGNQH2lvWAUy+dnyT=
hpw
dtF/jQ6j9RwE8VP0+NXcYpGJDWlNb9/JmYqLiX2Q3TyevpB0CA3dbBQp0OW0fgCetToGIQrg0=
MbD
1C/sEOv8Mr4NAfbauXjZlvTj30H2jO0u+6WGM6nHwbh2l5O8ZiHkH32iaSTfN7Eu5RnNVUJbv=
oPH
Z8SlM4KWm8rG+lIkGurqqu5gu8q8ZMKdsdGC4bBxdQKDKHEFExLJK/nRPFmAuGlId1E3fe10v=
5QL
+qHI3EIPtyfE7i9Hz6rVwi7lWKgh7pe0ZvatAudZ+JNIlBKptb64FaiIOAWDCx1SzR9KdWVyZ=
2Vu
IEdyb3NzIDxqZ3Jvc3NAc3VzZS5jb20+wsB5BBMBAgAjBQJTjHCvAhsDBwsJCAcDAgEGFQgCC=
QoL
BBYCAwECHgECF4AACgkQsN6d1ii/Ey/HmQf/RtI7kv5A2PS4RF7HoZhPVPogNVbC4YA6lW7Dr=
Wf0
teC0RR3MzXfy6pJ+7KLgkqMlrAbN/8Dvjoz78X+5vhH/rDLa9BuZQlhFmvcGtCF8eR0T1v0nC=
/nu
AFVGy+67q2DH8As3KPu0344TBDpAvr2uYM4tSqxK4DURx5INz4ZZ0WNFHcqsfvlGJALDeE0Lh=
ITT
d9jLzdDad1pQSToCnLl6SBJZjDOX9QQcyUigZFtCXFst4dlsvddrxyqT1f17+2cFSdu7+ynLm=
XBK
7abQ3rwJY8SbRO2iRulogc5vr/RLMMlscDAiDkaFQWLoqHHOdfO9rURssHNN8WkMnQfvUewRz=
80h
SnVlcmdlbiBHcm9zcyA8amdyb3NzQG5vdmVsbC5jb20+wsB5BBMBAgAjBQJTjHDXAhsDBwsJC=
AcD
AgEGFQgCCQoLBBYCAwECHgECF4AACgkQsN6d1ii/Ey8PUQf/ehmgCI9jB9hlgexLvgOtf7PJn=
FOX
gMLdBQgBlVPO3/D9R8LtF9DBAFPNhlrsfIG/SqICoRCqUcJ96Pn3P7UUinFG/I0ECGF4EvTE1=
jnD
kfJZr6jrbjgyoZHiw/4BNwSTL9rWASyLgqlA8u1mf+c2yUwcGhgkRAd1gOwungxcwzwqgljf0=
N51
N5JfVRHRtyfwq/ge+YEkDGcTU6Y0sPOuj4Dyfm8fJzdfHNQsWq3PnczLVELStJNdapwPOoE+l=
otu
fe3AM2vAEYJ9rTz3Cki4JFUsgLkHFqGZarrPGi1eyQcXeluldO3m91NK/1xMI3/+8jbO0tsn1=
tqS
EUGIJi7ox80eSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuZGU+wsB5BBMBAgAjBQJTjHDrA=
hsD
BwsJCAcDAgEGFQgCCQoLBBYCAwECHgECF4AACgkQsN6d1ii/Ey+LhQf9GL45eU5vOowA2u5N3=
g3O
ZUEBmDHVVbqMtzwlmNC4k9Kx39r5s2vcFl4tXqW7g9/ViXYuiDXb0RfUpZiIUW89siKrkzmQ5=
dM7
wRqzgJpJwK8Bn2MIxAKArekWpiCKvBOB/Cc+3EXE78XdlxLyOi/NrmSGRIov0karw2RzMNOu5=
D+j
LRZQd1Sv27AR+IP3I8U4aqnhLpwhK7MEy9oCILlgZ1QZe49kpcumcZKORmzBTNh30FVKK1Evm=
V2x
AKDoaEOgQB4iFQLhJCdP1I5aSgM5IVFdn7v5YgEYuJYx37IoN1EblHI//x/e2AaIHpzK5h88N=
Eaw
QsaNRpNSrcfbFmAg987ATQRTjHAWAQgAyzH6AOODMBjgfWE9VeCgsrwH3exNAU32gLq2xvjpW=
nHI
s98ndPUDpnoxWQugJ6MpMncr0xSwFmHEgnSEjK/PAjppgmyc57BwKII3sV4on+gDVFJR6Y8ZR=
wgn
BC5mVM6JjQ5xDk8WRXljExRfUX9pNhdE5eBOZJrDRoLUmmjDtKzWaDhIg/+1Hzz93X4fCQkNV=
bVF
LELU9bMaLPBG/x5q4iYZ2k2ex6d47YE1ZFdMm6YBYMOljGkZKwYde5ldM9mo45mmwe0icXKLk=
pEd
IXKTZeKDO+Hdv1aqFuAcccTg9RXDQjmwhC3yEmrmcfl0+rPghO0Iv3OOImwTEe4co3c1mwARA=
QAB
wsBfBBgBAgAJBQJTjHAWAhsMAAoJELDendYovxMvQ/gH/1ha96vm4P/L+bQpJwrZ/dneZcmEw=
Tbe
8YFsw2V/Buv6Z4Mysln3nQK5ZadD534CF7TDVft7fC4tU4PONxF5D+/tvgkPfDAfF77zy2AH1=
vJz
Q1fOU8lYFpZXTXIHb+559UqvIB8AdgR3SAJGHHt4RKA0F7f5ipYBBrC6cyXJyyoprT10EMvU8=
VGi
wXvTyJz3fjoYsdFzpWPlJEBRMedCot60g5dmbdrZ5DWClAr0yau47zpWj3enf1tLWaqcsuylW=
svi
uGjKGw7KHQd3bxALOknAp4dN3QwBYCKuZ7AddY9yjynVaD5X7nF9nO5BjR/i1DG86lem3iBDX=
zXs
ZDn8R38=3D
=3D2wuH
-----END PGP PUBLIC KEY BLOCK-----

--------------274E5915E2732ABB6AA1727B--

--p0WDVWlkkvmKum1oUTmxfnagfasdXZtcJ--

--kxHBe7ADZhcxGGnUEeOnC63crUBxQaCvT
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmGoVdAFAwAAAAAACgkQsN6d1ii/Ey9A
OAgAj/SzdBpNgxTkqTj0ynLzF/KswCik+gSL/ywGMl72ivk2a0YRdu0aMVpFFjMEemN2+PaQBIyc
0cfHd7YRRkfqOyVW0dzga4WrcDhhmC0PYrwH4NqyAcmRYNddrehqt3l+WkmzNSy80t1KGOfl9ClU
y2eeuWKWIDDByPwu4O+akeiXAHk5YDO2sHLy4ubdfsDgE23UtaVIFSMARgYv1rYAT2KW3zULfA66
K6Y5m74biGnli+zZ7zze9IS8gWZnPMhbogz9NThjCCoUQ0PeXvTzxY7GkbVFdkVsU/hpvZhcesFQ
W4g8qrwR84C/FhQBRbhFQ2qO02vXoFpBxgN8eupGTA==
=XczJ
-----END PGP SIGNATURE-----

--kxHBe7ADZhcxGGnUEeOnC63crUBxQaCvT--

