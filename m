Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k6b22-0001Og-EQ
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2020 10:50:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42196)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jam_roma@yahoo.com>)
 id 1k6b21-0001Nw-9r
 for grub-devel@gnu.org; Fri, 14 Aug 2020 10:50:09 -0400
Received: from sonic312-23.consmr.mail.gq1.yahoo.com ([98.137.69.204]:46789)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jam_roma@yahoo.com>)
 id 1k6b1y-0002oJ-Nc
 for grub-devel@gnu.org; Fri, 14 Aug 2020 10:50:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1597416603; bh=rquxdZ0l5u/mtUNRMeuKpV0etxrWP2q/SwFvb/DmqRY=;
 h=Date:From:Reply-To:To:Cc:In-Reply-To:References:Subject:From:Subject;
 b=AQ44pJmLEyVlaj7vkX7WIuER+07bBk78tnCmdQtwklGVmxJ0nEjQyTe0ahOSPAg7rDpe2CyRRzFB4wSta9nAy/gCAwahtKE4/9xTQrP/IAw2j0P2p8Pedh7F+v1Cqjb+jKKLHHPMP31MAKpT4Ly1Qd4gCKF69y7QF5NnHMXJF/3Gkp3ubv+jEcPY03vkCeE4YJTuiImhlKZlyBj7InHo8EHVLTfR9AU4jIYKy08cb5Fc5oY58zzEw5gzIUN4JNkQNmcIX4Y5EFjwm++75tDj5JBmyve+2z4REX2+tEetzSFRqIf6oswN8G0uCYSz0aro4S+t+ff2xzr0wvXiiAvurg==
X-YMail-OSG: jRViigIVM1mATALHVNcm2_vrQ7Zua6HiD8vgXxHq20AodkTh.Bhq_zfFo9XpoT1
 pBwHbSl73QFLnUm5rt.YjEvpIfXqakyJ665fvbk_3Ln4Msc4e4R9CAyBOlODBdj3UJ_zO1hL8qQT
 Wf41_O.Iw4TiCxB3R2mGvpGJvcAZOoTfodjasXrgKJG85HUh0.LVrcv0i647V.YvZWwMdCCIv1iO
 IXjm_kO6Jv0ZVWbSy7t2Sr1Ag18d8CFnftwPZ8oJOvOMAstRr8rKyLulq.2T8iFAVorPNDHp1qna
 MNmMfofZb5jwodU8RKDg1rdc2dlfKR6tRKuylvjrmkBYxmb.LLzRYv1LHhIyy4_B49a.YEYTvMBD
 NXzSGfoewicJPHysKK2E5IXuO6Fj8qmaeXa.Ik7SKJ4Y1K3JzFyu.J2uXMftOLFhRji1CrfZPj5Y
 jK9wn4m_5ol3wm81o6kbLk8d4Ux.ryAm4s_zECFR6B.kdml8t4V2DJ_JtOgptpG8UyfbHAKOmMuM
 Ae9RUMDPAVRkGAFCIG5IaJ_0OLoiVBFWT_5fkMKT9_tQ_n2aCGb_8kDLwYK_1EcN3I5FZaCMMJ3g
 kNfdugkFxRGT32w8Tw83kzVWjSiAC__HdtaLvb5vfhgHxneCXcu6R5RQdjaDvFVxsenQd5ypQ_3_
 buN8IgauTc83AYtThcjxek3tCs_NmtsLi7svznQtHRXixZbYz57m.h10xZw2zpfJKpujCIYP5nDk
 oOtA.nMU653Cz9EWDG8VonP3kAWg1LXMhhEEQnhGDnBC1t.5cc3YYLczaavTDpVnh6KpdAmBex3B
 I9sNUhqkz6KEWm9MYg79Cx98tt3CVaXihRkBvFMUwLCNwy3SnkGapaH5xiIFe7KiQ6xc2Hey73k2
 NZPAGZh9esGvDXhrGuzTn5z9XhG4joQvxOQ1ZGjFgwet85UcjMjeByZbj4aVrPJBmTOgMT2LJiM6
 Uan0VrzoW6cPG6ohuXxYMIAfdv8mngPGsVmziakeuwjTH5Q0q_xffuhW5sdFD..PrYTrU2hGzhOQ
 5MlP4Iz3tQhxzA.KPHcThHQmiK.ZrBOGA2oCrFtNg6NBrz9n2dthQ43NZdepO3fsZstanhPRcHL_
 BhyYHm7toTpdkVt1IEVG_XC.vBJlhWxKE9Lhk4fVR6AuUWEk.mAPP1h9fci1KGYFCv4mcUF5BUaU
 hqChjTcPW1iufqmpWV8QrmsAECDNd6vhEHYtLx5k3h2unWhpuaA3VC8bmdqnaLixHrwR2UIPkW86
 w8rVxKZvqRzAaOSc9A2KqdILEYPMyjfP93MIrYKLjfytAjVciCcZVk_tzr7zruwstgP7VIJlDunL
 qRygU0YC1jqjAjQVfEc3WDYn9oGBzhCOuNAUWE5.dhXuTtS37iTWHjmKr.rtnipe4ThrXaSQAMry
 qA6h2lE0oAcZcy5O5TA--
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic312.consmr.mail.gq1.yahoo.com with HTTP; Fri, 14 Aug 2020 14:50:03 +0000
Date: Fri, 14 Aug 2020 14:50:02 +0000 (UTC)
From: Roma Jam <jam_roma@yahoo.com>
Reply-To: jam_roma@yahoo.com
To: grub-devel@gnu.org
Cc: Jan Suhr | Nitrokey <jan@nitrokey.com>
Message-ID: <1575682050.1653002.1597416602344@mail.yahoo.com>
In-Reply-To: <bf600c79-7e57-5a57-4e54-8b37751fb81e@nitrokey.com>
References: <bf600c79-7e57-5a57-4e54-8b37751fb81e@nitrokey.com>
Subject: Re: announcing XHCI support (USB 3.0)
MIME-Version: 1.0
Content-Type: multipart/alternative; 
 boundary="----=_Part_1653001_1937793542.1597416602343"
X-Mailer: WebService/1.1.16455 YMailNodin Mozilla/5.0 (Windows NT 10.0; Win64;
 x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/84.0.4147.125
 Safari/537.36
Received-SPF: pass client-ip=98.137.69.204; envelope-from=jam_roma@yahoo.com;
 helo=sonic312-23.consmr.mail.gq1.yahoo.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/14 10:50:03
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-1,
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
X-List-Received-Date: Fri, 14 Aug 2020 14:50:09 -0000

------=_Part_1653001_1937793542.1597416602343
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

 Hi, Jan

Thank you so much! It is fabulous! 
This is exactly what we were looking for. 
Also, we have tested it on some computers with xhci and some of them are working and the other part are not.
Unfortunately, we do not know why for now, but we are going to fix it and make it works on all machines that we have. 

By the way, compiling from repo is possible only while -Werror turned off. But I am pretty sure that you already know it)

Anyway, I want to say thank you for sharing repo and to 9elements team for such a great development.

Is it possible to connect with you direct via email and create a pull request to your repo with some fixes in the future?
     On Thursday, August 13, 2020, 05:52:58 PM GMT+3, Jan Suhr | Nitrokey via Grub-devel <grub-devel@gnu.org> wrote:  
 
 Hi!
We just published our development of XHCI (USB 3.0) support for GRUB
[1]. It was tested with Supermicro X11SSH-TF. Currently it's a fork of
GRUB and we would like to get it merged into mainline GRUB. Any
interest, feedback?

This fork was developed for us by 9elements. Many thanks to their
skilled developers!

Best regards,
Jan

[1] https://github.com/Nitrokey/grub

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel
  
------=_Part_1653001_1937793542.1597416602343
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div>                Hi, Jan<br><br>Thank you so much! It is fabulous! <br>=
This is exactly what we were looking for. <br>Also, we have tested it on so=
me computers with xhci and some of them are working and the other part are =
not.<br>Unfortunately, we do not know why for now, but we are going to fix =
it and make it works on all machines that we have. <br><br>By the way, comp=
iling from repo is possible only while -Werror turned off. But I am pretty =
sure that you already know it)<br><br>Anyway, I want to say thank you for s=
haring repo and to 9elements team for such a great development.<br><br>Is i=
t possible to connect with you direct via email and create a pull request t=
o your repo with some fixes in the future?<br>            </div>           =
 <div class=3D"yahoo_quoted" style=3D"margin:10px 0px 0px 0.8ex;border-left=
:1px solid #ccc;padding-left:1ex;">                        <div style=3D"fo=
nt-family:'Helvetica Neue', Helvetica, Arial, sans-serif;font-size:13px;col=
or:#26282a;">                                <div>                    On Th=
ursday, August 13, 2020, 05:52:58 PM GMT+3, Jan Suhr | Nitrokey via Grub-de=
vel &lt;grub-devel@gnu.org&gt; wrote:                </div>                =
<div><br></div>                <div><br></div>                <div><div dir=
=3D"ltr">Hi!<br></div><div dir=3D"ltr">We just published our development of=
 XHCI (USB 3.0) support for GRUB<br></div><div dir=3D"ltr">[1]. It was test=
ed with Supermicro X11SSH-TF. Currently it's a fork of<br></div><div dir=3D=
"ltr">GRUB and we would like to get it merged into mainline GRUB. Any<br></=
div><div dir=3D"ltr">interest, feedback?<br></div><div dir=3D"ltr"><br></di=
v><div dir=3D"ltr">This fork was developed for us by 9elements. Many thanks=
 to their<br></div><div dir=3D"ltr">skilled developers!<br></div><div dir=
=3D"ltr"><br></div><div dir=3D"ltr">Best regards,<br></div><div dir=3D"ltr"=
>Jan<br></div><div dir=3D"ltr"><br></div><div dir=3D"ltr">[1] <a href=3D"ht=
tps://github.com/Nitrokey/grub" target=3D"_blank">https://github.com/Nitrok=
ey/grub</a><br></div><div dir=3D"ltr"><br></div><div dir=3D"ltr">__________=
_____________________________________<br></div><div dir=3D"ltr">Grub-devel =
mailing list<br></div><div dir=3D"ltr"><a ymailto=3D"mailto:Grub-devel@gnu.=
org" href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br></div><di=
v dir=3D"ltr"><a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
 target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br=
></div></div>            </div>                </div>
------=_Part_1653001_1937793542.1597416602343--

