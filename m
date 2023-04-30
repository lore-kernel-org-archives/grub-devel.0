Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ptDtM-0003l0-7W
	for mharc-grub-devel@gnu.org; Sun, 30 Apr 2023 16:43:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <riku.viitanen@protonmail.com>)
 id 1ptDtJ-0003kl-HU
 for grub-devel@gnu.org; Sun, 30 Apr 2023 16:43:29 -0400
Received: from mail-40132.protonmail.ch ([185.70.40.132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <riku.viitanen@protonmail.com>)
 id 1ptDtH-00022z-Dx
 for grub-devel@gnu.org; Sun, 30 Apr 2023 16:43:29 -0400
Date: Sun, 30 Apr 2023 20:42:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1682887397; x=1683146597;
 bh=qX+waoy3xIFUzmRPsVa4ehj6CghABvNvvpwBVGMpn6w=;
 h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=TCKTZSPr2gT9B2O5YcCaIrBUNIq9CURuZGdrj6gI4S49SuyzZ0OgdHEC4lwKmGO51
 O2uXlTwHrZzqhy2r+vIGift5PAr4W+HxxDa9tVEThmn2bn29j9hcbqmT+FwkAqj7fi
 plrNWgx46cKheVJ2uXPkjQCAOGaaM5eBZPIUjcg0253oINnS5ddfOdBTfH5D+tkCuy
 Y17XIL5zUB2wivFqhpCoWpqJtSwUj212bw4/1zmVKZOZTqV76tDf8Dy5G5jEPe2TWC
 7MPSPeuZE3TsZM27yPz5VYUhd0gG0TmE3TVGZ2xY9RBBqbeRznO00MPbxznRne5pNZ
 1whwBK5LPqXaQ==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
From: Riku Viitanen <riku.viitanen@protonmail.com>
Subject: Fw: Re: [PATCH] at_keyboard.c: add timeout to fix hang on hp
 elitebooks
Message-ID: <09Cq0oPS6tfKEi7kX3szno-maBkrrlt5sw_0ZTx8RkQJO9P1RkmYfxgFZXznm-mDJi22qBmpGl5UB_GuRX1z3viPKyvxnnubaSqEySFdq_o=@protonmail.com>
In-Reply-To: <2W2qlB65nrHB5tFX14PgPuTRjhVZnZvubg9ecvWkYBZBT07EVg4qu9UNBkFZ95a6qXDL4ed19YqFVtwUAWT759LKW7_n6PRGDyKOcMwExU0=@protonmail.com>
References: <1hKFRqQO-qcal79uSN_p8A2NPRFBX2uzL79Y9suL8wIK6t-0lGCVsBfND7DCarxzD3_RR3GzlNXIalnDK_Qf0-gNvgb_-Xh_oCI867XyV2s=@protonmail.com>
 <20230428133806.x6z6vxrlv2abr7yw@tomti.i.net-space.pl>
 <2W2qlB65nrHB5tFX14PgPuTRjhVZnZvubg9ecvWkYBZBT07EVg4qu9UNBkFZ95a6qXDL4ed19YqFVtwUAWT759LKW7_n6PRGDyKOcMwExU0=@protonmail.com>
Feedback-ID: 17651516:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.132;
 envelope-from=riku.viitanen@protonmail.com; helo=mail-40132.protonmail.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Sun, 30 Apr 2023 20:43:30 -0000

I accidentally replied to Daniel Kiper only.

------- Forwarded Message -------
From: Riku Viitanen <riku.viitanen@protonmail.com>
Date: On Sunday, April 30th, 2023 at 15.26
Subject: Re: [PATCH] at_keyboard.c: add timeout to fix hang on hp elitebook=
s
To: Daniel Kiper <dkiper@net-space.pl>


> On Friday, April 28th, 2023 at 16.38, Daniel Kiper dkiper@net-space.pl wr=
ote:
>=20
> > On Sun, Apr 23, 2023 at 09:59:34AM +0000, Riku Viitanen via Grub-devel =
wrote:
> >=20
> > > This fixes GRUB on Coreboot on HP EliteBooks by implementing
> > > a 200ms timeout. GRUB used to hang. See: https://ticket.coreboot.org/=
issues/141
> >=20
> > Missing Signed-off-by. May I add it on your behalf?
> >=20
> > Otherwise Reviewed-by: Daniel Kiper daniel.kiper@oracle.com
> >=20
> > Daniel
>=20
>=20
> You may.
>=20
> Signed-off-by: Riku Viitanen riku.viitanen@protonmail.com

