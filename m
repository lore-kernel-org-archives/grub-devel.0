Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nx7HE-0004qI-U6
	for mharc-grub-devel@gnu.org; Fri, 03 Jun 2022 09:23:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55844)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sinfinity85@gmail.com>)
 id 1nx4Vm-0000WD-UI
 for grub-devel@gnu.org; Fri, 03 Jun 2022 06:26:35 -0400
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e]:38800)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sinfinity85@gmail.com>)
 id 1nx4Vf-0000Dg-CR
 for grub-devel@gnu.org; Fri, 03 Jun 2022 06:26:29 -0400
Received: by mail-lf1-x12e.google.com with SMTP id a2so5798360lfg.5
 for <grub-devel@gnu.org>; Fri, 03 Jun 2022 03:26:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=QIk25lB2b3ADgggH9m1n0YZ/VYVoYF2ruXoaCRowh3Y=;
 b=RvyEGl0PUulPSVczqxYGHjnhQN1P0ppH44uguRqjrvDV/mpHgwdjFzX1q1TgdvOjFN
 MRFjSqd4GBVu83WtiS0sj10l1pvY27lfuypQ+oa/3rDY6JMTC3x96y716ggjfEoSehxW
 ro/xIlJf0FEm8MvUBYMf4c5XXyeB3tSLGhIc/ZX0Ol33W91kxJJemQgf34ilOtMSGvki
 TyFSlU/7Os7Sv+gLb4rR5kxrJN2NDh1rtYo+OSszKwj2SMkUlbDL6i/eSCRH2PQoT2h9
 EOnYKWKEA4Nl2GELAB/d84a92RaEBZ+ZAciQcQRLhc3Ye/d8FBCHYRcAlaKjCm1oScTc
 nnFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=QIk25lB2b3ADgggH9m1n0YZ/VYVoYF2ruXoaCRowh3Y=;
 b=ssU4t/F81/jqbFdJtYVmSJ3CdCjrpOMwE/E5poMb5NbR9BbXbVNZV6TPPjamxEkOf8
 NwJhNjATSsl9rTSq0/jj9e8aVnqss50ztXpGWXxXU8Wuu8XPCAET1fgEkFtkfXiM9aID
 gVNJWy9uAxoUnuLZoxBYDalKfSp448oWPMS/HZZn03Rcre11e4mCRUO3t4vGzjsJui/7
 o91yGr0Z0oiQcH9rT0YErLMjJ0r3mnD4S0rjqczdfjTu74TthLX4dD0fQ3n26O4p+j2B
 7SJ1TtBZCWwnKh0RMAGa49IQEHJcry7ZYa4uQK9omjoQMYeXV41rrgsEYRII2GfXXl9D
 EB3w==
X-Gm-Message-State: AOAM531h72pnoulKqOtxr9rfH8PdylWQTkrUvwsw0xFgYfvQ7ALDF8Vn
 DXlFt9WqYEzB0G0OZNSHxTxz/CMboVRw/gcMKvcz3kU0
X-Google-Smtp-Source: ABdhPJz9Zk+QuBam4MTto4jxmpaldvh0Ysv5CF3XRiNbIUrYkikWzARyVIz2+O45Q3BtxLgEBKCJXXa36G6UqSniaW4=
X-Received: by 2002:a05:6512:224b:b0:478:6e54:a99e with SMTP id
 i11-20020a056512224b00b004786e54a99emr6496817lfu.181.1654251981859; Fri, 03
 Jun 2022 03:26:21 -0700 (PDT)
MIME-Version: 1.0
From: sinfinity 85 <sinfinity85@gmail.com>
Date: Fri, 3 Jun 2022 15:56:10 +0530
Message-ID: <CAP3OdJQ199vcHaRKokMGjtaM7mz9gvLikGoDWo9F=L1Gv6V6xg@mail.gmail.com>
Subject: Support for unsealing TPM keys in GRUB
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000bf743105e0888daa"
Received-SPF: pass client-ip=2a00:1450:4864:20::12e;
 envelope-from=sinfinity85@gmail.com; helo=mail-lf1-x12e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 03 Jun 2022 09:23:44 -0400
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
X-List-Received-Date: Fri, 03 Jun 2022 10:26:35 -0000

--000000000000bf743105e0888daa
Content-Type: text/plain; charset="UTF-8"

Hi
We need to unseal TPM keys in GRUB2 (2.0.4) in order to decrypt the kernel
and load it. But, I see that there's no support for unsealing keys in GRUB2.
However,  support for unsealing keys is present in TrustedGrub.Has anyone
tried to incorporate this into the GRUB2 source? Would there be any
challenges to this?

Thanks,
Ram.

--000000000000bf743105e0888daa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi<div>We need to unseal TPM keys in GRUB2 (2.0.4) in orde=
r to decrypt the kernel and load it. But, I see that there&#39;s no support=
 for unsealing keys in GRUB2.</div><div>However, =C2=A0support for unsealin=
g keys is present in TrustedGrub.Has anyone tried to incorporate this into =
the GRUB2 source? Would there be any challenges to this?</div><div><br></di=
v><div>Thanks,</div><div>Ram.</div></div>

--000000000000bf743105e0888daa--

