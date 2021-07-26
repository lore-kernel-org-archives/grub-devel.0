Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m84L5-0003qB-TL
	for mharc-grub-devel@gnu.org; Mon, 26 Jul 2021 13:24:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50900)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jam_roma@yahoo.com>)
 id 1m84L3-0003pp-TI
 for grub-devel@gnu.org; Mon, 26 Jul 2021 13:24:26 -0400
Received: from sonic303-24.consmr.mail.gq1.yahoo.com ([98.137.64.205]:39815)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jam_roma@yahoo.com>)
 id 1m84L1-0005Ji-Ba
 for grub-devel@gnu.org; Mon, 26 Jul 2021 13:24:25 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1627320260; bh=C5VdPO9WXaDiIymn4ECDdlrtc8iEHIxOs3NADm1qebw=;
 h=Date:From:Reply-To:To:Subject:References:From:Subject:Reply-To;
 b=edTPtauaU+Hv1LDTFcbinRJlPXP1jKuJVzLsROnuGL+xHzIqqeGxAi2YncaiAXnzeN7roJ5tGAo2VrG7KeUhQP9QTJxR/EpanXUPmdJOeuvjMcwSNHyO8YzmrzU2qyK2Y76QU1T6BGBpNjKfmL1e7jzNNy7AmLtvAleKOmHSn/FRdXyMLnkettKVkVzDYUjwagka2Cs7+j32m0Kv1gMh3S//kQ6wYTuMRosaB2jvEqlvw4HcI8177JFNxiv5rI3RFRlYqneoVyajvswShlIAcbqFKn287Ld8rmb5L0VR2qR7eZCwIMXBS1FzR+zuqzrnj7tQJuGVtd0VH+zKf8nH5A==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1627320260; bh=I75Rq9g2uRypifllcDAnX8psCsP+xfidG1WiNbk1zze=;
 h=X-Sonic-MF:Date:From:To:Subject:From:Subject;
 b=kkRKXlNm4A+LD6VoAcUwVqxKSPSV8TnG262nD1u2W7mL++x9iXJgwtV4EjpJS26ufB8f7Y0PWi4H18b08bA7MPF1blds9iAP36sTUScsWJrhfAwQNKH6c4SHtboszwKyioqOq5TYnVHA6PLT5EH5JFtgi9TEzyA1xOVk0wwWcZbXO2k2MqT3kO0MEo0ghdKKjAfM/2N3Dm5NyUEZ1SiEyMRfWBVTRkK/mGUxZgc9Y7Kw0F7wGh5YylqepLPiYGanIFSS60AY6KX6N20G+p823rQVwR+HOJpfdTS3fvRa/HIA09fjBAeOlS/yQwg2+OJsRXS3bFG9D5I9Nr30PEZW/w==
X-YMail-OSG: NUL77pkVM1mJgz.0ACf3a2bvta3eQJGg79XQrSUbesG.it15BRHjnlhNHjtIzpg
 lSzXt1ZJkCM2.MFYy4nnE0XbPn..FaVNnEzXGalpvdNVzjK.QmCncWPafYWTqi4Af4mSDIXluCbx
 UokkRB3HxUMDgnCwrz4JbJRoIWX5YelfoOExeN7.GZhuo3VQf7lXV6_.sT7nG1T2Eq_krhFU_h.d
 IEDkANn4wdZWcurTd6Nxi3rwYXtGO4ktBXp28SYWCWWCfXlNOEERfvrF9nV_ggrEFc70atXStUhl
 xLvTP5.M1e1nvcotvbk7m5peIuycKcMVEiJb9RNyXTvqu0RYI0rBqfxeBQAtrYBdoAoy939Jmz9M
 jLhRrmgTWvXyUYD9nBVtxnLpxRpH73koacnEtEHFULoesg8nWGJUKPpM0qscyVKsX4cgmQPzkK3a
 dwcq_b7FFqiI8vUgQ7BMMr997gVtKJoO3gtlxsUAo9bsPmfJpHfTzruOYxvl9Z._VmXQYCR.DF.B
 1_bTQFD6n_Ppm9a4OAa7yqLHJlv0F.GktJ7UgLkiPxYhCY1nA0YK7b0J3gTKFVa8ZMXWsSd.vf2Q
 n7lFDoWUJGqltNQbHPFMUPYtfKBplALT0Ybgpa53_zgoDEBjIkP4hmwFZyGuTBxW.fx.ogqoeDA_
 GJse6tXgxqDe4Gm6Y2Lb_sRR6BPkJ1avyu6g.iq41VVFxTXRVz3xRORjqsmVc9EPPz_OytKA2C8L
 ooGUe9sDIZwn_kmPCeA93EtM1LKGfWhKEnLAWSdoRtm5IlYV418DpLhxVrCADQT5RElyUvw_hAqS
 9lgastHfOTS27OytKwL.gT9cV_6ehU7SSl7cY4dIb3t2XQPVSH31qYvJe7CddDPtTm4NLqVmK.xW
 JBhFbRsjVugTUX3IyCzZUMet4MUKmifvTuEnQ3DFaakywHAiqtDuZ8Bb3KmQuKDDaP0tDO4s9QJb
 Uf.Fj1rf1KVmtDdPRRNdoS_o8ACJWjfvDw770eE1kdzJd5rE3uc7yp.v1DUBJVSZhquLAYFs_pUJ
 lLtzsCj4pRzSNf9zAbYKkjm172SGAjA_D_5r9PqqCvkkPVIvQS.mxJkiXWA91pbWR_zQn1yX0kYr
 DITeiLp5nTiZUON5WrbVdElZfbQAIi7.GTn.8xCMkmPpm7HRkAxoHMixIPq1DkL7eVGUq_3KpFEI
 RmWIvQHMO7Ic7WDXoF3dVHZ5eDlmKomZJw16hIyulx1rQ2o6RGOyWHkryHg_BAlKaFPMb9GOHOtb
 sPZOi89E4NN.WpXXC1GRjHKHsBkTj6iY1pXJHYR1UxW0NMDwSEf3244waeO07SG_uhgFAve7n5zP
 gYv_gZr5AbaNu1pCuaSfiXCYKjFyl1TE.f.TN8qcMu9rYgyJISg0.guqFJaVjfEang93uzWpdyQ9
 9YOxlDhJ207.SRQWFLzqoNTbvM43YYjEb9Rg_daWSXuskxxJ3b8Yx5UTBoxXoqV.GWIWm1daYFbw
 21l56BRd4ItzIf86YiNwkQh_h7grQSD6eEck2On4l0GePtkdR_zQnJAZQFGc1zwJyTgp4JCePlwW
 NTrl_XY3itvVF1f7qxokuEvhHsqo9dX7hS7ncfQZJVeFFlJiD3PbBMyXGLYypXR8D.xA2aQTKUdt
 ToTpuIqfnNUSlB_yBHsuP2GwCRGYLToMgFsAoCI5B1No.Th0tqo77OgJLutp_LT2FraNBFKH6svb
 v1oRIhiyd4J5NmaUv1pK1FIFZha5uI8b89GPxgeB7aR35n_oOlcsSFaX3lEQpYkcGrPdNDT6hGAw
 NTH9Q4d1I5MqgqQlB5CpgNjLBiHxERd7QRLVC3nsynciz4e27tU2IKjgT1MCy1QPGXUgpphRBdsy
 VwQ_m57DddMLyWnakORl3uZbeJXa0ph1Vgyc4pfGpVxVUA3Xzcpm6aCY1DmeHdJcCOYqEx__lrgl
 _B9Dc9acgiVTekdBjd7iZz2PAGoHhDocTJW399wsLPk323M8o5orsT2dPSJW9NSHkwQ7Gd_alAsH
 tUcu8M3L7QD9alNSaETHs5GgFIbb4i7wEgjvEC1HtSv34wuJUxko_C0k7oyY0AnXu1_OY6.UfJn0
 pdxPK192EFxf9hTp8TDQWLw2heoaVLIMzbHrlWPXE8fcR4l13jBAeHQ3DEcf2bd8dpEpAcLfSnER
 GUWHMLcUEOyvikE7hvSH6C81JV8AVenyIqfYMYO_HHWVok_P8l2cG6akerSaXYUa90dGHd_LOlHd
 QvIkSxaKUZDq6xXZJ4lDiY4xRC2plOy7dML6N.4Xn.QEt9nQU75NSAjRrIt0a9XmxDYDSvsjDxsN
 aHdBbEyOHhMa0XMhPDR4bcrlLo4Y8d2Y.DvMRTINQA3S0i47hg2CfHMHTK6coGaRRXQ2iCEZ7rKK
 gpxOGxurQyTXpNaC6AozDQagy3.WomSWcZPcrfAUjkEMQ3Lg2
X-Sonic-MF: <jam_roma@yahoo.com>
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.gq1.yahoo.com with HTTP; Mon, 26 Jul 2021 17:24:20 +0000
Date: Mon, 26 Jul 2021 17:24:17 +0000 (UTC)
From: Roma Jam <jam_roma@yahoo.com>
Reply-To: Roma Jam <jam_roma@yahoo.com>
To: The Development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <1997824.1141070.1627320257386@mail.yahoo.com>
Subject: grub2 - get drive parameters
MIME-Version: 1.0
Content-Type: multipart/alternative; 
 boundary="----=_Part_1141069_2008682324.1627320257385"
References: <1997824.1141070.1627320257386.ref@mail.yahoo.com>
X-Mailer: WebService/1.1.18736 YMailNorrin
Received-SPF: pass client-ip=98.137.64.205; envelope-from=jam_roma@yahoo.com;
 helo=sonic303-24.consmr.mail.gq1.yahoo.com
X-Spam_score_int: 6
X-Spam_score: 0.6
X-Spam_bar: /
X-Spam_report: (0.6 / 5.0 requ) BAYES_50=0.8, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 26 Jul 2021 17:24:26 -0000

------=_Part_1141069_2008682324.1627320257385
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Dear Grub-devel Subscribers,

Hi everyone!

Is there any option to get information of disks in system from grub2?=C2=A0
I'm looking for disk parameters such as name, product and serial which is r=
eturned with INQUIRY scsi request.=C2=A0
Are there any other options but to use nativedisk with my own implementatio=
n of custom (extended) INQUIRY response parsing?
Anyway, I'll be gratefull for any sugestions and thankfull for any reply to=
 me via this emal.

Sincerely,
Roman.

------=_Part_1141069_2008682324.1627320257385
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div class=3D"yahoo-style-wrap" style=3D"font-fami=
ly:lucida console, sans-serif;font-size:16px;"><div dir=3D"ltr" data-setdir=
=3D"false"><div><div dir=3D"ltr" style=3D"font-family: &quot;Helvetica Neue=
&quot;, Helvetica, Arial, sans-serif;">Dear Grub-devel Subscribers,<br></di=
v><div dir=3D"ltr" style=3D"font-family: &quot;Helvetica Neue&quot;, Helvet=
ica, Arial, sans-serif;"><br></div><div dir=3D"ltr" style=3D"font-family: &=
quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif;">Hi everyone!<br><=
/div><div dir=3D"ltr" style=3D"font-family: &quot;Helvetica Neue&quot;, Hel=
vetica, Arial, sans-serif;"><br></div><div dir=3D"ltr" style=3D"font-family=
: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif;" data-setdir=3D=
"false">Is there any option to get information of disks in system from grub=
2?&nbsp;</div><div dir=3D"ltr" style=3D"font-family: &quot;Helvetica Neue&q=
uot;, Helvetica, Arial, sans-serif;" data-setdir=3D"false"><br></div><div d=
ir=3D"ltr" style=3D"font-family: &quot;Helvetica Neue&quot;, Helvetica, Ari=
al, sans-serif;" data-setdir=3D"false">I'm looking for disk parameters such=
 as name, product and serial which is returned with INQUIRY scsi request.&n=
bsp;</div><div dir=3D"ltr" style=3D"font-family: &quot;Helvetica Neue&quot;=
, Helvetica, Arial, sans-serif;" data-setdir=3D"false"><br></div><div dir=
=3D"ltr" style=3D"font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial=
, sans-serif;" data-setdir=3D"false">Are there any other options but to use=
 nativedisk with my own implementation of custom (extended) INQUIRY respons=
e parsing?</div><div dir=3D"ltr" style=3D"font-family: &quot;Helvetica Neue=
&quot;, Helvetica, Arial, sans-serif;" data-setdir=3D"false"><br></div><div=
 dir=3D"ltr" style=3D"font-family: &quot;Helvetica Neue&quot;, Helvetica, A=
rial, sans-serif;">Anyway, I'll be gratefull for any sugestions and thankfu=
ll for any reply to me via this emal.<br></div><div dir=3D"ltr" style=3D"fo=
nt-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif;"><br><=
/div><div dir=3D"ltr" style=3D"font-family: &quot;Helvetica Neue&quot;, Hel=
vetica, Arial, sans-serif;">Sincerely,<br></div><div dir=3D"ltr" style=3D"f=
ont-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif;">Roma=
n.</div></div><br></div></div></body></html>
------=_Part_1141069_2008682324.1627320257385--

