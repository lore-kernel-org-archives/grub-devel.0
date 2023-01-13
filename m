Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGFC1-0004jG-LK
	for mharc-grub-devel@gnu.org; Fri, 13 Jan 2023 03:13:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1pGFBz-0004iH-Sf
 for grub-devel@gnu.org; Fri, 13 Jan 2023 03:13:40 -0500
Received: from out1-smtp.messagingengine.com ([66.111.4.25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1pGFBy-0007W1-6j
 for grub-devel@gnu.org; Fri, 13 Jan 2023 03:13:39 -0500
Received: from compute6.internal (compute6.nyi.internal [10.202.2.47])
 by mailout.nyi.internal (Postfix) with ESMTP id 0AE0C5C014F;
 Fri, 13 Jan 2023 03:13:36 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute6.internal (MEProxy); Fri, 13 Jan 2023 03:13:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm3; t=1673597616; x=1673684016; bh=bnZofj2nzt
 iWusVTDnFN+iNo4Hw+zNq7AaCetcI11pM=; b=Q9AVVEPSqZhPOMDnka8iaGSgsY
 N0LkURFhAn422qJUW4g3e1kJK/KVjR+jtOri0uiHAj37rvhapifLC5ynsKt3rK29
 tQVifZg0AKCgewHL0VYYSJWNUUNKE2ZAzOyArdGLf5rPzxvI5tRmXwfQAp2N9Hq+
 A2KZQLgcJX8Dg4BOh00q3zcg0AM8TIBTPbK+JelmDq1CE4nmwLj7GgRxvkGgrdZE
 lhCveJWuZ34BdLbArA5SBvYOS+N9aAmGAKMa3GxTztF0n2ktfWwrzjEovz03ZFoS
 lXZvtp/jqRtHuoUEPz4crmxiN+ZWIFR8+9kxpy+JIRUStI+j+8W31EIiKALA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm3; t=1673597616; x=1673684016; bh=bnZofj2nztiWusVTDnFN+iNo4Hw+
 zNq7AaCetcI11pM=; b=BIBfCiF7rlHxv0fq5XKaxKXlROreBHZ6gsSk95P3LR0Y
 NfWoA+Q9AI3f1+2Oa/SD2CD4Vwy8tJn01NIX0rkkTdEhWkEOEfbRzgXNk8NMsOzD
 Z0cRE4rHTP9AmQ6VTPD0KKbvfC7C4IyLMfAJXk8ijt/3fhW2s/YgwrAOoTipFRjW
 dPCzdErYUm/I2xRit/v8bZ8XktWLBVxCyJft/aX/9HIU3yUbmqrBDm9bd7KEtJTW
 C+pqAAa7fcgCbEI2qxXLTgOhc0SD/iQT67m8g8i6F6ZqplGIS83rCk2Y1qGTOFIx
 FZzh6MA6q2yZKR024NpDXuNpN5Z7rW0e0ygd7Z31gg==
X-ME-Sender: <xms:rxLBYwwI-P5TJGsiZ1fq92Fx0bBCE6Sv_LEss7Tc8G-XKgulDQKHxA>
 <xme:rxLBY0RR3IGNx0NKpB0iemg5728EB8rZC0Rpagr6Z20zE_aaWOwhibKA7OIsyrZOM
 8Q2a6uNCy8sIPqDpQ>
X-ME-Received: <xmr:rxLBYyUK4hXPghuazGcXJh_SPpL4b05pGzj2K5dZV8hiIl-mY5Slrxol1tjWMK0iHwb0Kzf78CptwANvJPYIh-db_wgIAvioazOZjp1m5VI>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvhedrleejgdduudekucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvfevuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepueektdevtdffveeljeetgfehheeigeekleduvdeffeeghefgledttdehjeelffet
 necuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhsse
 hpkhhsrdhimh
X-ME-Proxy: <xmx:rxLBY-j7WhvR_0F9hbkn_xBZ7xyxScrUDD_3ECwz7Pr-f1z2yfk_gg>
 <xmx:rxLBYyB2MwoBqtaculTUsvOlkHJH85nJiHIbhFy8Nvjy_gd_zGG-Mw>
 <xmx:rxLBY_KncLryxxpZNjbsmkBOhnE00VWd_2g0x9IorxKwwSouKLcp_A>
 <xmx:sBLBY9pmFtFH3LjVeB5c5CcKCnEoz3LQVgqsI1YDFfaH9AmlOscpFQ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 13 Jan 2023 03:13:34 -0500 (EST)
Received: by pks.im (OpenSMTPD) with ESMTPSA id 145db36a
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Fri, 13 Jan 2023 08:13:21 +0000 (UTC)
Date: Fri, 13 Jan 2023 09:13:30 +0100
From: Patrick Steinhardt <ps@pks.im>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH 0/6] Cryptomount testing
Message-ID: <Y8ESqpqoNXCIJNqQ@xps>
References: <20230110220900.1248367-1-development@efficientek.com>
 <20230112162324.3i5ktxsnseyss4la@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="rlkMb5ZTDihOwXbk"
Content-Disposition: inline
In-Reply-To: <20230112162324.3i5ktxsnseyss4la@tomti.i.net-space.pl>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 Jan 2023 08:13:40 -0000


--rlkMb5ZTDihOwXbk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Jan 12, 2023 at 05:23:24PM +0100, Daniel Kiper wrote:
> On Tue, Jan 10, 2023 at 04:08:54PM -0600, Glenn Washburn wrote:
> > This patch series adds a variety of functional cryptomount LUKS1/2 test=
s by
> > creating a LUKS container on the host and verifying that data inside ca=
n be
> > read accurately from a virtualized GRUB. This should be especially usef=
ul
> > when we eventually get around to upgrading the gcrypt library.
> >
> > Glenn
> >
> > Glenn Washburn (6):
> >   grub-shell: Set exit status to qemu exit status
> >   grub-shell: Only cleanup working directory file if QEMU does not fail
> >     or timeout
> >   grub-shell: Allow specifying non-default trim line contents
> >   grub-shell: Trim line should always be matched from the beginning of
> >     the line
> >   grub-shell: Add halt_cmd variable to testcase namespace
> >   tests: Add cryptomount functional test
>=20
> For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...
>=20
> Thank you for adding the LUKS tests.
>=20
> Daniel

Seconded, thanks a bunch for these!

Patrick

--rlkMb5ZTDihOwXbk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmPBEqkACgkQVbJhu7ck
PpTlpw/8DJK+3ZpHkycVty+uo4B+bMMy5b7TTmEmcNXRrlrowk+UGEv8JpE+Z9GO
jDLR50yEDRnz47tkRUhAU2unBvriut9+JUgLz1zzuUk2wSBk5LLj6JHfAMIbTlix
QPfGN3dV5kVNHfywyDUz8vONvlCxF36zzObg6hVDCbqcv1bVpvUATqAsPInTMp63
Su4/zf9dgaRVP6J+xAYiNPsGqksNM39wXHS/1JJrcA+2s9Y8L0AsZYYzdYI39Oku
SVBy2MBYuIB+C/6nE89oqfCiDoP5ac/u/UJybq+gW6frnFkvOU3MTAWIewUcXe2Y
EKiULdUnVuDrqiTS1RygAEcTAdKQ5WbzzW8MNG5iSKsmLD0dPaawOj7/2Brm/haN
r9OTjrQqaB2EFQFAY3250THLOzDXPOo+eQZ9rRqn4i6mJdoOm4n6X6wpcClCu38a
ep832+d9d5x8OaooKy5eVtpQTS3mi1mEtPrhQgyQvCHUNdPKedmGi6khP0C1Zw6D
y0WzbSsxBN0IeWjURNnQIvZWRoRMMARSDE38DmPV4PMYg34nzOCRCguQJZ+GlCuk
vRc7YYOSZBEX/h8D5y/CQsVHii+e+LppdvJewEphgwn+CVtDgBPfTnE3vmnxSanZ
z6GJgMNDwPSh4PIv/xMMVAMsyBY1VxBgzxvy/QZPwn8xLEKWblU=
=FGDJ
-----END PGP SIGNATURE-----

--rlkMb5ZTDihOwXbk--

