Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n3v9f-0008AW-1s
	for mharc-grub-devel@gnu.org; Sun, 02 Jan 2022 02:19:47 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35716)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1n3v9b-0008AH-Bb
 for grub-devel@gnu.org; Sun, 02 Jan 2022 02:19:43 -0500
Received: from mail-4323.proton.ch ([185.70.43.23]:29462)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1n3v9Y-0007O7-4w
 for grub-devel@gnu.org; Sun, 02 Jan 2022 02:19:42 -0500
Date: Sun, 02 Jan 2022 07:19:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1641107974;
 bh=I2/r347GBuYVepbR3mzb3WuZlhFv140GP6J2Esq336c=;
 h=Date:To:From:Reply-To:Subject:Message-ID:In-Reply-To:References:
 From:To:Cc;
 b=heR8l8ZW7dHi66fDU8hhFzjbFkH449AH/HTpkt83JhdtBJTHFv6izLET9lrOQUdBx
 Rd15x1heRY0FWrGeB/Trxs8UIQ8CbmUbRfcG+FPL+vSw3hUkSzJcqycnktvxOpd4c3
 OeL2pB0Lr7M7MbPx882DUaRayd9cXKx2SFcsOOPneDNKbdayXX3JP5MnUu5foUyBmJ
 qyMRdO8x/HNcOTo5nsloRm38ulL+0k2R35AkW1PJoAQJnrBR00WdGmq6ayerJMWrn3
 Wk8p5MjT0t4SiW3NjXCJzX9cuacrVP5bW/jI3YK30tm47FvH8g3BYdXVJaAwgLg1A3
 zT2v8SB+HxmMw==
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: [PATCH v8 0/7] Cryptodisk detached headers and key files
Message-ID: <J5K3u8JpWePRU_4gBWex4bRQeO0QKKyrnb9j44qVdn06WKK8smIeKrj2Kh5z7tMrvTxBG3NIiwEkwh2YFCbI2XFhRtCTv-kzmeE7vz9zlCc=@fomin.one>
In-Reply-To: <cover.1641092534.git.development@efficientek.com>
References: <cover.1641092534.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.23; envelope-from=maxim@fomin.one;
 helo=mail-4323.proton.ch
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Sun, 02 Jan 2022 07:19:44 -0000

=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90 Original Me=
ssage =E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90

On Sunday, January 2nd, 2022 at 3:52 AM, Glenn Washburn <development@effici=
entek.com> wrote:

> This patch series is an updated version of the v7 sent by Denis Carikli w=
ith
>
> modifications to reflect changes in argument passing to crypto backends. =
The
>
> previous patch #6 titled "Add support for LUKS1 key files" has been remov=
ed
>
> as its not needed anymore. Patches #6 and #7 are new, for updating the
>
> cryptomount help string and adding support for detached headers in the LU=
KS2
>
> crypto backend, respectively.
>
> I modified the commit tags from v7 as seemed appropriate to me, but they =
may
>
> not be desirable as-is.
>
> Glenn
>

Thanks for updating these patches.
I remember several attempts to introduce detached headers/keyfile in recent=
 years and didn't believe it was going to happen anytime soon. Hope these p=
atches will be merged in the next grub release.

Best regards,
Maxim Fomin

