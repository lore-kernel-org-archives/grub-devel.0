Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ph649-00007u-6V
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2023 05:56:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nando4eva@gmail.com>)
 id 1ph646-00006q-Vn
 for grub-devel@gnu.org; Tue, 28 Mar 2023 05:56:31 -0400
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nando4eva@gmail.com>)
 id 1ph645-0004MV-Ep
 for grub-devel@gnu.org; Tue, 28 Mar 2023 05:56:30 -0400
Received: by mail-lf1-x12f.google.com with SMTP id x17so15038330lfu.5
 for <grub-devel@gnu.org>; Tue, 28 Mar 2023 02:56:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20210112; t=1679997386;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=dKh0XZVCvPHh/v1npuH9FOizOU4xCCMEdnh/F26UQiw=;
 b=dcqeu01oZnuKtFERW2ZB9cuunU3SJVRiBkJunCgkYvaUNZuPbFiVh42SkQR28Fwajn
 HgrazfiyX0BBvr/5WCYrFERZ/OGqGZwF6nYuPgpoY47yTcgV9fVfN512BZcvz0zn9s/M
 k4v8YmsdQt97bRAOO1VllKXDyt983m7VaqzOYRm30U6BK6IToMproIbM8+GAn+ve/zWP
 d5LaUn9cObdPkWEBSlZ0On7gXAu9zx2somjV6thN3UXpdMh1mwR8zYBfIkrXf/LIgdeo
 Uk9sRiU1Q/jYmFoMdDA3QGA2dYMXdpruqtMrWb/Ao34gAImAyCAiDC2BlWvYYaYX/ZZL
 k4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1679997386;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=dKh0XZVCvPHh/v1npuH9FOizOU4xCCMEdnh/F26UQiw=;
 b=zNHj/WTK2HnEKgDEco12T6FKj2hDc+bV6ZaoqhYIcd2dmrMmkhk9qhNdXrAN1pdden
 UOQK9+ABMhLRMr6Y7uatzABXbKTgkPRSOf/A0untqqtnwsAHNW2ZwrnKcx9GKykjLVc6
 +7b2ukjhJQMZQiM3Pyte2vCk3WNoDdmJQ+2Cj3+UYfLD8duIWDSArzda4+ZYGgUBZgFm
 onoGeNNo7Saal9xF/j3eiOt6Q03cJfB3dnkeWizpleGwGLbxcRQpMxa04ksTCBjy/I89
 67txQffBK3Ucfn0w0hWqcamlMVc9I128gRlwVv5eWh6DLInT7TFHBdhfGd2zP/gvysug
 tquQ==
X-Gm-Message-State: AAQBX9cbRy7/CE02CPXopChm22quSZwnefP8tIDwwPyDJappQxRyZa5u
 5Zv9dwlbtnXjuOUEn8gcgY4pGLqXiJImkvKuKQ50g4hb
X-Google-Smtp-Source: AKy350beS2FSx8Wri+dMTB/P2DiCoJnZKPraRUCTyTMJKoiIHudlZehBCBR8StzVNdY9r37VEF6nmqOQr+0bmjWxKV4=
X-Received: by 2002:ac2:5a5c:0:b0:4e8:46a1:21a7 with SMTP id
 r28-20020ac25a5c000000b004e846a121a7mr4484133lfn.6.1679997386493; Tue, 28 Mar
 2023 02:56:26 -0700 (PDT)
MIME-Version: 1.0
From: Nando <nando4eva@gmail.com>
Date: Tue, 28 Mar 2023 20:56:10 +1100
Message-ID: <CAA7dOE4ap+pk+8Zofxyb_rg6f6WGbutqbcjpoqk=dEejzasLjg@mail.gmail.com>
Subject: enhancement request: setpci.mod to work on PCIe registers (0xfff) -
 currently limited to PCI registers (0xff)
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000007210fc05f7f2df4b"
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=nando4eva@gmail.com; helo=mail-lf1-x12f.google.com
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
X-List-Received-Date: Tue, 28 Mar 2023 09:56:31 -0000

--0000000000007210fc05f7f2df4b
Content-Type: text/plain; charset="UTF-8"

Hello everybody,

As per title, setpci.mod's setpci command can read/write up to 0xFF
registers but returns an incorrect (0xFF) value for any registers beyond
0xFF.. There is a 4K PCIe configuration space (0xFFF) per device.

eg:
setpci -s 0:1f.0 0xf0.l -> returns correct value
setpci -s 0:1f.0 0x200.l -> returns 0xff (incorrect)

Extending setpci.mod in this way would bring it's functionality in line
with EFI Shells 'mm' command that can read/write all 4K PCIe registers, as
well as pciutils' setpci command that can do the same.

Thank you

--0000000000007210fc05f7f2df4b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail-D_F gmail-ab_CI en_0 gmail-H_6Fd5 gmai=
l-W_6Fd5 gmail-lv_1IWXzk gmail-h_Z13pql2 gmail-h4_2d9T5e"></div><div class=
=3D"gmail-I_ZkbNhI gmail-D_FY gmail-W_6D6F"><div class=3D"gmail-X_6MGW"></d=
iv><div class=3D"gmail-msg-body gmail-P_wpofO gmail-mq_AS"><div class=3D"gm=
ail-jb_0 gmail-X_6MGW gmail-N_6Fd5"><div><div id=3D"gmail-yiv1059360327"><d=
iv><div style=3D"font-family:verdana,helvetica,sans-serif;font-size:13px" c=
lass=3D"gmail-yiv1059360327yahoo-style-wrap"><div dir=3D"ltr"><div><div dir=
=3D"ltr">Hello everybody,</div><div dir=3D"ltr"><br></div><div>As
 per title, setpci.mod&#39;s setpci command can read/write up to 0xFF=20
registers but returns an incorrect (0xFF) value for any registers beyond
 0xFF.. There is a 4K PCIe configuration space (0xFFF) per device.</div><di=
v dir=3D"ltr"><br></div><div dir=3D"ltr">eg: <br></div><div dir=3D"ltr">set=
pci -s 0:1f.0 0xf0.l -&gt; returns correct value</div><div dir=3D"ltr">setp=
ci -s 0:1f.0 0x200.l -&gt; returns 0xff (incorrect)</div><div dir=3D"ltr"><=
br></div><div>Extending
 setpci.mod in this way would bring it&#39;s functionality in line with EFI=
=20
Shells &#39;mm&#39; command that can read/write all 4K PCIe registers, as w=
ell=20
as pciutils&#39; setpci command that can do the same.</div><div><br></div><=
div dir=3D"ltr">Thank you</div></div></div></div></div></div></div></div></=
div></div>

</div>

--0000000000007210fc05f7f2df4b--

