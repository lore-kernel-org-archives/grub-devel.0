Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gtYum-0004VO-1U
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2019 09:20:00 -0500
Received: from eggs.gnu.org ([209.51.188.92]:56371)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <moocan2112@yahoo.fr>) id 1gtYuj-0004SY-4W
	for grub-devel@gnu.org; Tue, 12 Feb 2019 09:19:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <moocan2112@yahoo.fr>) id 1gtYuh-0008Cv-Cf
	for grub-devel@gnu.org; Tue, 12 Feb 2019 09:19:56 -0500
Received: from sonic308-18.consmr.mail.ir2.yahoo.com ([77.238.178.146]:34350)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <moocan2112@yahoo.fr>) id 1gtYuh-0007YP-22
	for grub-devel@gnu.org; Tue, 12 Feb 2019 09:19:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.fr; s=s2048;
	t=1549981178; bh=fH5V1rQBtXhRKnONyrQrAYA23k8fRne6cWDIZLX5RsI=;
	h=Date:From:To:Subject:References:From:Subject;
	b=Prx7VcMqg0wSrE4SqDTEAEYPkD/LgtbUVHJ/TLhGj0W9QHz1Uap5qrkrdvtYnIqoP7rhrSioyMescIQcATTeSxuKSRufN/4frVgOAfsx5cfdzLce0kh5Zyuf0J4H4yYRY5lrPQWY+KgLsceRgL3U9WAMMzEOBDYjpxnjhug0j20kdwH+gV3vZoKuee9N0kvrghSL3Of+iKl+gF0OJrVWhJOcpUKwsHvDPYCzkoLSthviY9KwLzXiu3u3D5iLbdlfmMhEnuFLUdpHVhMyJjF3U3CRxiwaWRPFwpTiVPXMjOmOZ/pi0Z9OgGGQdkv/wKMw6253Nwziy4gVtLt4o4OiKg==
X-YMail-OSG: MRtaMccVM1mVwg4dPXRPokA0_Fj996D79rMLw0OyJBieZXICtprSTTNVpjFHxyO
	Fc1L1QAopBoYtdUTaon9Q4PTzbRCvFx9p7__JTFyD2_71l9UA0s7DOhzA7WQNCSOHwQssvRcd1.R
	IQNIsXoOdh9KzY22LNfftnrTkpaBtB3pya_eAhQPnWwrnSAtZoxL9L260tVzERHwnIDsFehDBjV5
	t3AEBYYWYa6KSmcWdGUPNB2KDtm4YIOBBxuKc1MV.igm3afrKsdSajpJk.SKnuCjNhEaTX3WzSYY
	lm8eyF0UYsNGQYSAXqnwJCLU.nsJGuZCXEY9q.g5hkQ3lAKH3TsFmSU3Lvko8f5W_Bdu8kl1B0lS
	FP1SCKYzvJWkvF_pmnkK2Z_D7QNFkmtYv5NN1fSbpOygY3NgyGjoWUxJALNljdGCAaGM30d8VOvZ
	26MBNm04qd7tEXGaU8hWN26J1WT8YmeaeZcjy0iIw9cyS3CAVgO8vNLCetQG1RYCe9qZmu931SP5
	VS2efxpFAb37kAKWywVGjf_TaCXain4UJC2u2q8sGBLQ0IhRT8WckSTV5VimlEgrEb71iI1baQR0
	iKP4qKfthqkUVk1snDLqTYy4myoybk9rj5psWo.7JLXy4GcQTYNbbhnOz_.OgrYBDz.viomwVkPC
	LxxvB8ILVb6v9sZGiykdqG6HmbmFoYUJqnbRVo3WS.ggIw3DJg.T5i8IzS.SlOFLA0X6yg0bPpfg
	rrJQpoAnaP5UvTUtNOmKvpqGAPLzlJ_w.D6DRiJnZDkkqbzTyWDSR9xNvdnI6A_g1L0CIXQMJrdF
	hFOiT12D7J4E9lOPV4KOp2JecAKFRQW5OSWWFQF6tjU6a_haK.Bvh5hjilNEzGWEU_qUATp3gliM
	F3T8_7JV8iT.F8pBGaMx3s2xM5hQfYxMuH3mBjk5s17lBMUlW0KzaaL6aWitQPAPHG5EEmeJbcF.
	H44S5iJhASXIs5OXpbNUzBwwOVgRXUXB3tRuUr5tBUUTtt4NoBooCXmOQk2jHwpYtzF88i..HBUX
	gINAXlWYEFPISuzTiKuGRxiPxE0ZKlMr1SuUcTAA1ueqBPmV65Z3dVfXS
Received: from sonic.gate.mail.ne1.yahoo.com by
	sonic308.consmr.mail.ir2.yahoo.com with HTTP;
	Tue, 12 Feb 2019 14:19:38 +0000
Date: Tue, 12 Feb 2019 14:19:09 +0000 (UTC)
From: moo can <moocan2112@yahoo.fr>
To: grub-devel@gnu.org
Message-ID: <973261476.3839473.1549981149458@mail.yahoo.com>
Subject: Setparams built-in command advices
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_3839472_1334900719.1549981149456"
References: <973261476.3839473.1549981149458.ref@mail.yahoo.com>
X-Mailer: WebService/1.1.13027 YMailNorrin Mozilla/5.0 (Windows NT 10.0; Win64;
	x64; rv:63.0) Gecko/20100101 Firefox/63.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 77.238.178.146
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Feb 2019 14:19:58 -0000

------=_Part_3839472_1334900719.1549981149456
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Dear Developers,
I'm trying to use the setparams built-in command.
Documentations say:  =20
   - setparams [arg] =E2=80=A6
      -   =20
Replace positional parameters starting with $1 with arguments tosetparams.


so I'm trying this:
setparams 'fr-FR'
set grub_kblayout_file=3D${grub_kblayouts_path}/$1.gkb

Results is:
file not found: /boot/grub/kblayouts/.gkb

where $grub_kblayouts_path is already set to "/boot/grub/kblayouts" which i=
s containing so keyboard layouts which are working.
I have search setparams example but does not find anything.
Thanks you for your help
Kind RegardsFabien


------=_Part_3839472_1334900719.1549981149456
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div class=3D"ydp7262edc0yahoo-style-wrap" style=
=3D"font-family: Helvetica Neue, Helvetica, Arial, sans-serif; font-size: 1=
3px;">Dear Developers,</div><div class=3D"ydp7262edc0yahoo-style-wrap" styl=
e=3D"font-family: Helvetica Neue, Helvetica, Arial, sans-serif; font-size: =
13px;"><br></div><div class=3D"ydp7262edc0yahoo-style-wrap" style=3D"font-f=
amily: Helvetica Neue, Helvetica, Arial, sans-serif; font-size: 13px;">I'm =
trying to use the setparams built-in command.</div><div class=3D"ydp7262edc=
0yahoo-style-wrap" style=3D"font-family: Helvetica Neue, Helvetica, Arial, =
sans-serif; font-size: 13px;"><br></div><div class=3D"ydp7262edc0yahoo-styl=
e-wrap" style=3D"font-family: Helvetica Neue, Helvetica, Arial, sans-serif;=
 font-size: 13px;">Documentations say:</div><div class=3D"ydp7262edc0yahoo-=
style-wrap" style=3D"font-family: Helvetica Neue, Helvetica, Arial, sans-se=
rif; font-size: 13px;"><span><dl><dt>setparams [<code>arg</code>] =E2=80=A6=
</dt><dd><p>Replace positional parameters starting with <code>$1</code> wit=
h arguments to
<code>setparams</code>.
</p>
</dd></dl></span><div><br></div><div>so I'm trying this:</div><div><br></di=
v><div><span>setparams 'fr-FR'<br></span><div><span>set grub_kblayout_file=
=3D${grub_kblayouts_path}/$1.gkb<br></span></div><div><span><br></span></di=
v><div><span>Results is:<br></span></div><div><span>file not found: <span>/=
boot/grub/kblayouts/.gkb</span><br></span></div><div><br></div><div><div>wh=
ere <span><span>$grub_kblayouts_path</span></span> is already set to "/boot=
/grub/kblayouts" which is containing so keyboard layouts which are working.=
</div><div><br></div><div>I have search setparams example but does not find=
 anything.</div><div><br></div><div>Thanks you for your help</div><div><br>=
</div><div>Kind Regards</div><div>Fabien<br></div><div><br></div><span></sp=
an></div></div></div></body></html>
------=_Part_3839472_1334900719.1549981149456--

