Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1plQFL-0006fc-K3
	for mharc-grub-devel@gnu.org; Sun, 09 Apr 2023 04:17:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1plQFK-0006fU-LP
 for grub-devel@gnu.org; Sun, 09 Apr 2023 04:17:58 -0400
Received: from mail-4323.proton.ch ([185.70.43.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1plQFH-0005g6-Fs
 for grub-devel@gnu.org; Sun, 09 Apr 2023 04:17:58 -0400
Date: Sun, 09 Apr 2023 08:17:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail3; t=1681028266; x=1681287466;
 bh=hihXMhui4YV2ynI9Hg/MSDNJYbsCbImMCDoGM9ghmJo=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=PfBNqCWc8YlOT1w9q0vqminsmb9hc+Ryfdc1EuLUc6Z8nxmy4A9basXK/FoDsE/Vd
 vyYuLH1FVlqlqzEzTLT0Yr7gSG6ykjfjz4xMwC3Chsr2nURQyqe4IB9BdEuQdpvxhh
 jGM2mmm4LGu1KrPSrxSqrK7+YAG+tiJk/695RHRPzU4jaevEsCWSTjsrQgwz7KpZjK
 ETRFt1DfuZ+Lo+cnH+vy+EnKRW5kHNcVq6qrWT+ciEBb5im4NN60w9rqwchFafNL5j
 taRRO6A0vq7hk+mXYRCGBYfpDxKjLj1+SCKXhGhf5DJtWtk5g3cPykkN79wI2sC8ie
 jM/n1XdidHghQ==
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Cc: Simon Perry <grub-devel@sanxion.net>
Subject: Re: LUKS multiple passphrase retries
Message-ID: <eKo2CNMuzNmnxcuIOGlllnz1Sfv3HKe2gtoT7v_NfAJIhpyB5tOpm3I0ZiFECuDlZww5tjLvTf5Yt3HWvz3u55xlhwaPybS8a84ijeNVdL4=@fomin.one>
In-Reply-To: <d47d734124d15602817691bfbb5e01f4@sanxion.net>
References: <d47d734124d15602817691bfbb5e01f4@sanxion.net>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.23; envelope-from=maxim@fomin.one;
 helo=mail-4323.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Sun, 09 Apr 2023 08:17:58 -0000

------- Original Message -------
On Saturday, April 8th, 2023 at 2:59 AM, Simon Perry via Grub-devel <grub-d=
evel@gnu.org> wrote:
>=20
> Hi there,
>=20
> I've recently moved to using a LUKS2 encrypted boot and it's working
> great, however one of the frustrating things is that you get dropped to
> grub rescue after a single failed passphrase attempt.
>=20
> I see there was a patch proposed back in 2019, but it didn't seem to
> progress any further (and the guy's git repo has since disappeared).
>=20
> https://lists.gnu.org/archive/html/grub-devel/2019-08/msg00015.html
>=20
> Anyway, I was wondering if any future consideration would be given to
> adding a feature allowing multiple retries when entering a passphrase?
>=20
> Appreciate your time.
>=20
> Cheers.
>=20
> --
> Simon Perry (aka Pezz)
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

AFAIK this patch[1] allows to have several passphrase attempts. It was orig=
inally proposed by John Lane as a part of crypto enhancement patch set[2].
Several versions of this patch set were sent to grub-devel mailing list in =
2015-2018, but nothing was directly included into git. The patch was writte=
n
for LUKS1 version because support for LUKS2 in grub was included later. How=
ever, it seems it would be trivial to add support for LUKS2.

[1] https://lists.gnu.org/archive/html/grub-devel/2015-06/msg00113.html

[2] https://grub.johnlane.ie/

