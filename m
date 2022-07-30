Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oHrWO-0001Ul-LA
	for mharc-grub-devel@gnu.org; Sat, 30 Jul 2022 14:49:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53120)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oHrWH-0001UQ-V9
 for grub-devel@gnu.org; Sat, 30 Jul 2022 14:49:02 -0400
Received: from ip-15.mailobj.net ([213.182.54.15]:56384 helo=msg-4.mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oHrWF-00069W-Hp
 for grub-devel@gnu.org; Sat, 30 Jul 2022 14:49:01 -0400
Received: by www.mailo.com with http webmail; Sat, 30 Jul 2022
 20:48:54 +0200 (CEST)
X-EA-Auth: 5KNsO5Kk/D31Zhv96NzT5BoVuFd0stNCc6v2E4cNHIRchuPZsI3BA9KW0jfh9hVuzWodOUwGFVDRPLYspljADsI5c8dUs/N/
From: brutser@perso.be
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
 ps@pks.im
Date: Sat, 30 Jul 2022 20:48:54 +0200 (CEST)
Subject: Re: [PATCH v3 0/3] Cryptomount detached headers
X-Priority: 3
MIME-Version: 1.0
X-Mailer: COMS/EA22.05/r20220615
Message-ID: <ea-mime-62e57d16-1ffc-60743024@www.mailo.com>
In-Reply-To: <ea-mime-62e4ffd8-36bf-56c3b46c@www.mailo.com>
Content-Type: multipart/alternative;
 boundary="----=_NextPart_001_62e57d16_1ffc_648d5c1e"
Received-SPF: pass client-ip=213.182.54.15; envelope-from=brutser@perso.be;
 helo=msg-4.mailo.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Sat, 30 Jul 2022 18:49:02 -0000

------=_NextPart_001_62e57d16_1ffc_648d5c1e
Content-Type: text/plain;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Glenn,



The most obvious error that jumps out:=20

Read out of range: sector 0x32000 (attempt to read or write outside partit=
ion)


Van: brutser--- via Grub-devel <grub-devel@gnu.org>
Aan: grub-devel@gnu.org
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
Datum: 30/07/2022 11:54:32 Europe/Paris
Cc: brutser@perso.be;
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
=C2=A0=C2=A0=C2=A0ps@pks.im

Glenn,



As I had no idea how to get the debug logs from qemu, I made screenshots, =
find them attached. As this is probably something I am doing wrong, I hope =
it shows from the logs.



https://imgur.com/a/rAlfZ77




Van: Glenn Washburn <development@efficientek.com>
Aan: brutser@perso.be
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers
Datum: 29/07/2022 21:27:48 Europe/Paris
Cc: grub-devel@gnu.org;
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;
=C2=A0=C2=A0=C2=A0ps@pks.im

On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)
brutser@perso.be wrote:

>=20
> testing detached header failed:
>=20
>=20
>=20
> 1. built grub payload with following modules: ahci usb_keyboard part_msd=
os part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndael gcry_sha1 g=
cry_sha256 gcry_sha512
>=20
> 2. encrypt a partition: cryptsetup luksFormat --type luks2 -q -h sha512 =
-s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadata-size=3D16k =
--luks2-keyslots-size=3D512k /dev/sda1
>=20
> (where --luks2-metadata-size=3D16k --luks2-keyslots-size=3D512k is optio=
nal, this is just to minimize header size, but I also tested without).
>=20
> 3. from the grub cmd, i try to decrypt this partition using: cryptomount=
 -H /path/to/header (ahci0,msdos1)
>=20
>=20
>=20
> 4. I also tried luks1 encryption with detached header.
>=20
>=20
>=20
> whatever I try, I always get the same error:
>=20
> "no cryptodisk module can handle this device"
>=20
>=20
>=20
> Is this feature not 100% implemented yet, I saw people already verifying=
 the patches and would expect this to be working, so if yes, this seems lik=
e a bug.

This feature should be working in all cases, and if not there may be a
bug. I responded to your off-list email before seeing this one. I'll
repeat what I said there and let's continue this discussion on the list.

I see nothing obviously wrong with what you're doing, given the
information above. To further debug this, would you be able to send a
log of the serial output when the GRUB envvar debug is set to "all"
while running the cryptomount command? If so, please send compressed in
a reply to this email on the list.

If you can't because of hardware issues, would you be able to replicate
this in QEMU and grab the serial output from there? If you can boot the
system via other means, you should be able to use the raw disks (the
one with the LUKS volume and the other with the filesystem containing
the header file).

Glenn


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel
_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel


------=_NextPart_001_62e57d16_1ffc_648d5c1e
Content-Type: text/html;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div>Glenn,</div><div><br></div><div>The most obvious error that jumps out:=
 <br></div><div>Read out of range: sector 0x32000 (attempt to read or write=
 outside partition)</div><br><br><blockquote type=3D"cite" style=3D"margin:=
0 0 0 0.5em;border-left:1px #00f solid;padding-left:1em;">Van: brutser--- v=
ia Grub-devel &lt;grub-devel@gnu.org&gt;<br>
Aan: grub-devel@gnu.org<br>
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
Datum: 30/07/2022 11:54:32 Europe/Paris<br>
Cc: brutser@perso.be;<br>
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
=C2=A0=C2=A0=C2=A0ps@pks.im<br>
<br>
<div>Glenn,</div><div><br></div><div>As I had no idea how to get the debug=
 logs from qemu, I made screenshots, find them attached. As this is probabl=
y something I am doing wrong, I hope it shows from the logs.</div><div><br>=
</div><div><a href=3D"https://imgur.com/a/rAlfZ77" rel=3D"noreferrer noopen=
er">https://imgur.com/a/rAlfZ77</a></div><div><br></div><br><blockquote typ=
e=3D"cite" style=3D"margin:0 0 0 0.5em;border-left:1px #00f solid;padding-l=
eft:1em;">Van: Glenn Washburn &lt;development@efficientek.com&gt;<br>
Aan: brutser@perso.be<br>
Onderwerp: Re: [PATCH v3 0/3] Cryptomount detached headers<br>
Datum: 29/07/2022 21:27:48 Europe/Paris<br>
Cc: grub-devel@gnu.org;<br>
=C2=A0=C2=A0=C2=A0dkiper@net-space.pl;<br>
=C2=A0=C2=A0=C2=A0ps@pks.im<br>
<br>
On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)<br>
brutser@perso.be wrote:<br>
<br>
&gt; <br>
&gt; testing detached header failed:<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; 1. built grub payload with following modules: ahci usb_keyboard part_=
msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndael gcry_sha=
1 gcry_sha256 gcry_sha512<br>
&gt; <br>
&gt; 2. encrypt a partition: cryptsetup luksFormat --type luks2 -q -h sha5=
12 -s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadata-size=3D1=
6k --luks2-keyslots-size=3D512k /dev/sda1<br>
&gt; <br>
&gt; (where --luks2-metadata-size=3D16k --luks2-keyslots-size=3D512k is op=
tional, this is just to minimize header size, but I also tested without).<b=
r>
&gt; <br>
&gt; 3. from the grub cmd, i try to decrypt this partition using: cryptomo=
unt -H /path/to/header (ahci0,msdos1)<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; 4. I also tried luks1 encryption with detached header.<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; whatever I try, I always get the same error:<br>
&gt; <br>
&gt; &quot;no cryptodisk module can handle this device&quot;<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; Is this feature not 100% implemented yet, I saw people already verify=
ing the patches and would expect this to be working, so if yes, this seems =
like a bug.<br>
<br>
This feature should be working in all cases, and if not there may be a<br>=

bug. I responded to your off-list email before seeing this one. I'll<br>
repeat what I said there and let's continue this discussion on the list.<b=
r>
<br>
I see nothing obviously wrong with what you're doing, given the<br>
information above. To further debug this, would you be able to send a<br>
log of the serial output when the GRUB envvar debug is set to &quot;all&qu=
ot;<br>
while running the cryptomount command? If so, please send compressed in<br=
>
a reply to this email on the list.<br>
<br>
If you can't because of hardware issues, would you be able to replicate<br=
>
this in QEMU and grab the serial output from there? If you can boot the<br=
>
system via other means, you should be able to use the raw disks (the<br>
one with the LUKS volume and the other with the filesystem containing<br>
the header file).<br>
<br>
Glenn<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
Grub-devel@gnu.org<br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"noref=
errer noopener">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br></=
blockquote>

_______________________________________________<br>
Grub-devel mailing list<br>
Grub-devel@gnu.org<br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"noref=
errer noopener">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br></=
blockquote>

------=_NextPart_001_62e57d16_1ffc_648d5c1e--



