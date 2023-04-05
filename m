Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pk0MI-00085L-QP
	for mharc-grub-devel@gnu.org; Wed, 05 Apr 2023 06:27:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nando4eva@gmail.com>)
 id 1pk0MF-00084I-VK
 for grub-devel@gnu.org; Wed, 05 Apr 2023 06:27:16 -0400
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nando4eva@gmail.com>)
 id 1pk0MD-00049W-3x
 for grub-devel@gnu.org; Wed, 05 Apr 2023 06:27:15 -0400
Received: by mail-qt1-x831.google.com with SMTP id n14so34536678qta.10
 for <grub-devel@gnu.org>; Wed, 05 Apr 2023 03:27:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20210112; t=1680690431;
 h=mime-version:subject:references:in-reply-to:message-id:to:reply-to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=MY0+UJ+PysGctMALAGJQHqi6nbfAM7FgptqkxzH3A/o=;
 b=VbsFYWFLccpH6TBT6EDO248NO0XastgYbOlJikdUkSc0ElBb0YXZJp8Dz+cq2dDY8J
 7X2LIAIupwbTqsyAAGO9EP0yCWQax9ByHZtI8M2qr0/431pqdXvejFL8pQV/3rEoeC1w
 dT68dBTrg68teLAtS2KQLtS6qwOUYfO48PD4ARFcSMy/HdPC3QWWDPMLKRMIuH9rMg2g
 BaBosXNsJRMFoStIQrn9H/diqYYzvhisqqSdD071EWwh1sQc82eNfGi72QL1sUP8NVcZ
 Z0gPa8VVs7Eo2Xr9K7GMxMBUdUGCIBMq5vPBELT8rJ6j6VCKplijOe4UM5hSwbe6VCku
 5U3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1680690431;
 h=mime-version:subject:references:in-reply-to:message-id:to:reply-to
 :from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=MY0+UJ+PysGctMALAGJQHqi6nbfAM7FgptqkxzH3A/o=;
 b=cDPbeBXpnDQBpvOVNGVGyGg5AtXW7ZV4XDs6dwcOnhDd121F7gFgFwjGyjMJIz9ZIp
 BvVsJOYOK9HTml5+wq72GdCY0+3ijoxdvVa4a8ifvxY31qzAKPoRN4mZ2dvKO4TE7iMj
 QROLewK2Y6BGZ1sJ3fdZ0lMsOrhPZOQqEuWOzWqthxQpmWJYRWMPutCJ/0hbT2e0xlCz
 5G7MOfwokpgiO7m793kbY7q4jigLjd7iLIvbL7MKY5X++7RQWKbHJESxv/Np7U6wAuZB
 U98BHbhLwkS+fjxRUdHtMj1gsvVMKuz7GIbRWAe6MpVrk5LsM9U+LDKszwFplyxaWUWo
 Jyyw==
X-Gm-Message-State: AAQBX9cgGwQ6F4UP6mMzgNQ4+g82S6FFKw6hdqHqD/+ngBDpxc7F2nG7
 yngigH2omYlOY8PQ+nQQwCSkg4lnY48=
X-Google-Smtp-Source: AKy350a++NmqmLsmCrPHgjH2WVqHcPq5JI1jHHAqfJ1AldOBSYV3kr5kwcLhPXMmARV4Hb70fYDb7g==
X-Received: by 2002:ac8:5709:0:b0:3e6:4980:6f7e with SMTP id
 9-20020ac85709000000b003e649806f7emr3824569qtw.63.1680690430637; 
 Wed, 05 Apr 2023 03:27:10 -0700 (PDT)
Received: from sonic315-22.consmr.mail.ne1.yahoo.com
 (sonic315-22.consmr.mail.ne1.yahoo.com. [66.163.190.148])
 by smtp.gmail.com with ESMTPSA id
 p9-20020a05620a22e900b0074a6692c584sm386191qki.69.2023.04.05.03.27.09
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 05 Apr 2023 03:27:10 -0700 (PDT)
X-YMail-OSG: 3CQyhOoVM1nPZexZwHp4XGwnHGzmHZvEw.VUovMXo5Dphf5_xfCg2yDpny7MMOS
 6EYWL5lRT0avOU3ppZBiAFjV2eHtFMG223dr7WBFhMwwTWESV0oR2uWUVdPTvmYnfJ.3cyY5.7Pb
 uTPEj5zNu3KepezgZNbiuYSh7EP98aToonREk9e9SseKc1hNExGtApnUdbL73GN5ZoUmL74fiVF8
 SqsGh2onR2cD9HEFbCCSYsZpik_T2IIrCoRjgT8TCV9Cby09VzE5AVcFfvG1v1YsshUOSjPC69QZ
 7oMvAYgnJHESKnidxQQAi7EVenGrEil5Grs_qdqzvfm6mGDl28LTxIxAuzB0ih7F3MQG__8qTEVF
 mR6iNMymfUAysiR5r6ZxDL5Rxr8jHUN5LSXnh2u0GoXlEVKIAsXQt5twf7PL_NfcPeg4npd97gU1
 udRuBcqDDo8JoOX7OJ4MZRaSdkQfm9cHb_NMyErT_c3.ZfI8nBwvSAiEAz4ryy.2TfUmivzHY7BH
 vxj4E88W0HU.LZnzCRUnK1BEJjDubOZlpmUt_xHHbjZu2EWsXvYNERgSRNa0HaSfWK2.j25Hk68m
 dal.hSdMSEgErEbznrITMD.E82mwkI.tcT02qnV6ooJUsHqpUNxs76HzLjCVGJ7WTKGwoCe0V4Nb
 RjaLrZ4SvZpY7Oyylp3Dfl8FHDoONKrF_g6rpCNpqxj7QYfEW9lWpCPARcwWPeHisDvjfsQdfX2R
 jI7nqwLQnEVyCDRXharOGV2w0s80yBuMmkds_IOTJOS.onbJUdAP9blPsox1nR9Aa86fYSWOBLcp
 KAy5Nn4nGC6.TK_ckNjdj03Ea2YhAkJuvNhiWIqhu8PEbbCgWGmoNmdunmVsswd2z4Qppt6Ted1t
 p6V0aTYzYmyib7VijhP.z27TlmBWEG5RDJaYBn8ZhgWO1cTDeDiHnlxo_l0_HIE3KXAmYSNuj7RY
 FB9U9va102ugFijy39q.S9KPVLSArQO.Oz0Lps3qm4ZFhX8.ubQdrlyAPDYCgAEOrWSqjLciqGEr
 I007T5XibuW.V5e.WMnhn.zGti4TIKBbYPEkpbctXoxQJmriYLxklgzRhnzapVZ5n1hvmgFp3WYJ
 Lnu7KKhV1X0YVCwT0KJA_ZuUeH56HbJ7s0TdpEO9f5_bkqz3X9X9fkdPBviinksvbbwdMInmXlBG
 KYXhH9tmbh0IViLdMXHMUXYDvm_3j0RuqHoVGZ5Sf0mJc6RgaC2i6AhL2qbS0mEWSd6elUmLU80n
 R4lNGM2GtyO7nq4tNVGmmf7c85WnKZkJGShSQe74iEk0b_cbChEIKlRqs44v56LnWVsGyb8g71XP
 Z6KfN0OOPX1SxzdxSKkI.rKBQ7Pm.dnf2UM2kYXZdcKg.Z6odfxP.6HoTceV7ueSagZ3J9QrFYiL
 zXPVnmt9zuEqcgk2lK5kdBECMXbwaKzapfWSwVp70fS1IsUkZT_GJPFz9WOesdlY6o7PXkiiKEbT
 MMCGVULxOfvykxDbvbMgetwsTJjzFj_iO6KYqnNIzxTrrysYFMwxmXYsJz2oBi07jcaLe4bjHALq
 lKm0Yo4y4Q34HrX2hyMzAhIbkzDOHmAk0Z.NbAbaSvO7ZwrO4a6DLDdb9JF4pQtGy39HxM34gnLe
 iSwc2hyyUBhHhNKd.FFsNSodxFeiFS8nhPyJ1abT1Vr6SHHXG.HpcEVQlYVJZwmj3xdygPxIMqng
 wP_4H25UhVGfeqEKJOs8Xa0wLoNO8JdCK9UtPZOLLgJ5HuiHpNFg2BAwUF4E4xHGugJxLLkMCajc
 uC585pbCpididEwkwuFj.GNKZR4StmkERizK5iwCu_h3SOzLWcKoSjDFKgWCbnKYvamFjg.wT7Fw
 _KM74d99qnBUNEKkQjctSnGOKxuyINWDFEzYnlsfHxgWlz4xa4TAH4mNEavY4WiQLrJG3tqqm3Jr
 Klsc5DAGMSAispcI32zSbA9Qf2ww2A_wGDTmrgXU_fnnfNKnJpv_9ioRTL7higEk.QB3gEAs21xF
 bPnuvGC3Hx92oO0YcSdpfnvV3.Nk6pIAtyZiNoloqqs0T6gu26LalvynWbK0zWjdgAELlXYNKIoy
 0XcdzUtsO9NfWZoRMBHlQMEXrjAjjZK63razPvvio.LqXoim4HzCVJ6VneBHmb0gneAgO2m33KWp
 Q5EBDFlHvFLMgLVHLr_dMOsSNCpIQiZ9QUffruCxGvvuM6AV.WEHtLNvmRAsMZGQc4zuQiweYds9
 axhEKdC8PbZ_uU91i1lI.2fkonyzEgtHsQ4Vzzvh.xhuPZybqpnv3dU9nsliyr1QEXpMj2Mj2W11
 9cArwovSTmY_1dA--
X-Sonic-MF: <nando4eva@gmail.com>
X-Sonic-ID: b696ddbe-d9fa-4ecb-a395-31b8e1d3e8ab
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic315.consmr.mail.ne1.yahoo.com with HTTP; Wed, 5 Apr 2023 10:27:09 +0000
Date: Wed, 5 Apr 2023 10:27:04 +0000 (UTC)
From: "nando4eva@gmail.com" <nando4eva@gmail.com>
Reply-To: "nando4eva@gmail.com" <nando4eva@gmail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Message-ID: <325386898.2379990.1680690424182@mail.yahoo.com>
In-Reply-To: <CAA7dOE4ap+pk+8Zofxyb_rg6f6WGbutqbcjpoqk=dEejzasLjg@mail.gmail.com>
References: <CAA7dOE4ap+pk+8Zofxyb_rg6f6WGbutqbcjpoqk=dEejzasLjg.ref@mail.gmail.com>
 <CAA7dOE4ap+pk+8Zofxyb_rg6f6WGbutqbcjpoqk=dEejzasLjg@mail.gmail.com>
Subject: Re: enhancement request: setpci.mod to work on PCIe registers
 (0xfff) - currently limited to PCI registers (0xff)
MIME-Version: 1.0
Content-Type: multipart/alternative; 
 boundary="----=_Part_2379989_505155333.1680690424181"
X-Mailer: WebService/1.1.21284 YMailNorrin
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=nando4eva@gmail.com; helo=mail-qt1-x831.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 05 Apr 2023 10:27:16 -0000

------=_Part_2379989_505155333.1680690424181
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

 Have found the problem is grub2's setpci uses I/O-mapped read/write which =
are limited up to PCI register 0xff. Below is the offending code:

static inline grub_uint8_t
grub_pci_read_byte (grub_pci_address_t addr)
{
=C2=A0 grub_outl (addr & ~3, GRUB_PCI_ADDR_REG);
=C2=A0 return grub_inb (GRUB_PCI_DATA_REG + (addr & 3));
}
The solution: To modify grub2 code to do memory mapped read/write to PCIe r=
egister 0x209 (or up to full 4k) using formula along the lines of:

address=3DRCBA + -s [[[[<domain>]:]<bus>]:][<slot>][.[<func>]] .. whatever =
it is.
PCIUtil's setpci does allow 4k register read/writes,=C2=A0 so there is a co=
de base for it already.

    On Tuesday, 28 March 2023 at 08:56:10 pm AEDT, Nando <nando4eva@gmail.c=
om> wrote: =20
=20
 Hello everybody,
As per title, setpci.mod's setpci command can read/write up to 0xFF registe=
rs but returns an incorrect (0xFF) value for any registers beyond 0xFF.. Th=
ere is a 4K PCIe configuration space (0xFFF) per device.
eg:=20
setpci -s 0:1f.0 0xf0.l -> returns correct valuesetpci -s 0:1f.0 0x200.l ->=
 returns 0xff (incorrect)
Extending setpci.mod in this way would bring it's functionality in line wit=
h EFI Shells 'mm' command that can read/write all 4K PCIe registers, as wel=
l as pciutils' setpci command that can do the same.
Thank you =20
------=_Part_2379989_505155333.1680690424181
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div class=3D"ydp3d685f5fyahoo-style-wrap" style=
=3D"font-family:verdana, helvetica, sans-serif;font-size:13px;"><div></div>
        <div dir=3D"ltr" data-setdir=3D"false"><div><div dir=3D"ltr"><b>Hav=
e found the problem is </b>grub2's setpci uses <span style=3D"background-co=
lor:rgb(253, 239, 43);">I/O-mapped read/write</span> which are <span style=
=3D"background-color:rgb(253, 239, 43);">limited up to PCI register 0xff</s=
pan>. Below is the offending code:<br clear=3D"none"></div><br clear=3D"non=
e"><div dir=3D"ltr"><div>static inline grub_uint8_t<br clear=3D"none">grub_=
pci_read_byte (grub_pci_address_t addr)<br clear=3D"none">{<br clear=3D"non=
e">&nbsp; grub_outl (addr &amp; ~3, GRUB_PCI_ADDR_REG);<br clear=3D"none">&=
nbsp; return grub_inb (GRUB_PCI_DATA_REG + (addr &amp; 3));<br clear=3D"non=
e">}</div><div><br clear=3D"none"></div><div dir=3D"ltr"><b>The solution: <=
/b>To modify grub2 code to do <span><span style=3D"background-color:rgb(253=
, 239, 43);">memory mapped </span></span>read/write to PCIe register 0x209 =
(or up to full 4k) using formula along the lines of:<br clear=3D"none"></di=
v><div dir=3D"ltr"><br clear=3D"none"></div><div dir=3D"ltr">address=3DRCBA=
 + <span><b>-s [[[[&lt;domain&gt;]:]&lt;bus&gt;]:][&lt;slot&gt;][.[&lt;func=
&gt;]]</b></span> .. whatever it is.</div><div dir=3D"ltr"><br clear=3D"non=
e"></div><span style=3D"background-color:rgb(255, 255, 255);"><span style=
=3D"background-color:rgb(253, 239, 43);">PCIUtil's setpci </span>does allow=
 4k register read/writes,&nbsp; so there is a code base for it already.</sp=
an></div></div><div><br></div></div><div><br></div>
       =20
        </div><div id=3D"yahoo_quoted_0723128842" class=3D"yahoo_quoted">
            <div style=3D"font-family:'Helvetica Neue', Helvetica, Arial, s=
ans-serif;font-size:13px;color:#26282a;">
               =20
                <div>
                    On Tuesday, 28 March 2023 at 08:56:10 pm AEDT, Nando &l=
t;nando4eva@gmail.com&gt; wrote:
                </div>
                <div><br></div>
                <div><br></div>
                <div><div id=3D"yiv3988570246"><div dir=3D"ltr"><div class=
=3D"yiv3988570246gmail-D_F yiv3988570246gmail-ab_CI yiv3988570246en_0 yiv39=
88570246gmail-H_6Fd5 yiv3988570246gmail-W_6Fd5 yiv3988570246gmail-lv_1IWXzk=
 yiv3988570246gmail-h_Z13pql2 yiv3988570246gmail-h4_2d9T5e"></div><div clas=
s=3D"yiv3988570246gmail-I_ZkbNhI yiv3988570246gmail-D_FY yiv3988570246gmail=
-W_6D6F"><div class=3D"yiv3988570246gmail-X_6MGW"></div><div class=3D"yiv39=
88570246gmail-msg-body yiv3988570246gmail-P_wpofO yiv3988570246gmail-mq_AS"=
><div class=3D"yiv3988570246gmail-jb_0 yiv3988570246gmail-X_6MGW yiv3988570=
246gmail-N_6Fd5"><div><div id=3D"yiv3988570246gmail-yiv1059360327"><div><di=
v style=3D"font-family:verdana, helvetica, sans-serif;font-size:13px;" clas=
s=3D"yiv3988570246gmail-yiv1059360327yahoo-style-wrap"><div dir=3D"ltr"><di=
v><div dir=3D"ltr">Hello everybody,</div><div dir=3D"ltr"><br></div><div>As
 per title, setpci.mod's setpci command can read/write up to 0xFF=20
registers but returns an incorrect (0xFF) value for any registers beyond
 0xFF.. There is a 4K PCIe configuration space (0xFFF) per device.</div><di=
v dir=3D"ltr"><br></div><div dir=3D"ltr">eg: <br></div><div dir=3D"ltr">set=
pci -s 0:1f.0 0xf0.l -&gt; returns correct value</div><div dir=3D"ltr">setp=
ci -s 0:1f.0 0x200.l -&gt; returns 0xff (incorrect)</div><div dir=3D"ltr"><=
br></div><div>Extending
 setpci.mod in this way would bring it's functionality in line with EFI=20
Shells 'mm' command that can read/write all 4K PCIe registers, as well=20
as pciutils' setpci command that can do the same.</div><div><br></div><div =
dir=3D"ltr">Thank you</div></div></div></div></div></div></div></div></div>=
</div>

</div>
</div></div>
            </div>
        </div></body></html>
------=_Part_2379989_505155333.1680690424181--

