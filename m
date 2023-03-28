Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ph9y1-0006K8-FO
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2023 10:06:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nando4eva1@gmail.com>)
 id 1ph62h-0007XC-9B
 for grub-devel@gnu.org; Tue, 28 Mar 2023 05:55:03 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nando4eva1@gmail.com>)
 id 1ph62f-00041E-KK
 for grub-devel@gnu.org; Tue, 28 Mar 2023 05:55:03 -0400
Received: by mail-ed1-x52b.google.com with SMTP id eg48so47032303edb.13
 for <grub-devel@gnu.org>; Tue, 28 Mar 2023 02:55:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20210112; t=1679997299;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=CFXHVrmZjwYRVjrEddDEzhJh7ox4wOSyOhEwTyGKFrI=;
 b=oAFiSFw+1kOJoVSU6Ae/T4bbj/+cILJWTOBptpybQWERMsEjTqC8sTG3Yl53574jkN
 +9RewcKAlxDQPrfQCA18cSrlDHz7NlwlUn4mETHAVwfawwAw2FE9/5nF18vZkdAhceLf
 VYWUc6lgX9+owe4aks2HWXpqTQJ+R985f26S3GuLNz2KheqxjRuqDsj4cP4G6ARNo11L
 a4ZKcLeUqBBh69OKf8BU3mva4IThPM2fAdILH8lUNiVXkGOU27BqQkGf7xEpwtiOJI/c
 8PbxbT+KMFbnKp8PM1ttsgAi8alIXOWJap/7haj7h38U9XgBv1sQMuOQKP7s+qCNzDBh
 Nxcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1679997299;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CFXHVrmZjwYRVjrEddDEzhJh7ox4wOSyOhEwTyGKFrI=;
 b=lOwI/N0XMhH43pIoojQR4MlRNQoUkeVa0Fm9b/3g4TRv53bxyNfmzyckjs85KKuD4u
 C9kF75+ceE+UFV2PJlleZSQGuc+A/T23hwdOxzk3DN+VLidc7VtEpnEpnsHpeT9NT9XO
 NmpFYx2QSoReTLFPO1pjKnlkNHr28tTkKVU0b5iCrgudCDYfTGpC1H64c2yZJIDj2x+1
 lVgCkDpjXmvGEJCcUB3Ybs1u6NfuuQeIiJeyvy7X4V56H1LnCPu/A2fHDwZT1NAoZXkL
 igbrHc5QefttSADY90WzGpt3Tiv6a12VfXtzSYj4iOHtHr+JrFMGz01x+vwW21s0uJ9C
 TYWQ==
X-Gm-Message-State: AAQBX9fPaKG0Sgh1MJfbiuZ/Zj0xqL7rZBv4C2HrDpHp9pkf6VLtjF5w
 XEW6MK9LodrWGDUtCcmYsCpvDg7bN8GjObRNTmra7zmgkNA=
X-Google-Smtp-Source: AKy350aXojoFcguV83baxVySQ6aokJlhjYeuRNw1aY3BPthN/BeSnm6UGGHKl/d5IiDQ27sqs0tZyg5nQo7PeVybdxw=
X-Received: by 2002:a50:9f09:0:b0:501:d3a2:b4ae with SMTP id
 b9-20020a509f09000000b00501d3a2b4aemr7364476edf.7.1679997298698; Tue, 28 Mar
 2023 02:54:58 -0700 (PDT)
MIME-Version: 1.0
From: Paul Stanley <nando4eva1@gmail.com>
Date: Tue, 28 Mar 2023 20:54:42 +1100
Message-ID: <CAAxce2x=HMr3AXiXUi3gSnUER_wvFB-HALD1GGZtGOPgGVYnjQ@mail.gmail.com>
Subject: enhancement request: setpci.mod to work on PCIe registers (0xfff) -
 currently limited to PCI registers (0xff)
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000366ecc05f7f2daba"
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=nando4eva1@gmail.com; helo=mail-ed1-x52b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 28 Mar 2023 10:06:28 -0400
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
X-List-Received-Date: Tue, 28 Mar 2023 09:55:03 -0000

--000000000000366ecc05f7f2daba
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

--000000000000366ecc05f7f2daba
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

--000000000000366ecc05f7f2daba--

