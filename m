Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP2bY-0002Nk-6m
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 10:04:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42666)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oP2bV-0002Lw-8Z
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:04:05 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:46735)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oP2bR-0008Bb-BV
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:04:04 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oP2b5-0044Sl-EW; Fri, 19 Aug 2022 16:03:39 +0200
Received: from p57bd967e.dip0.t-ipconnect.de ([87.189.150.126]
 helo=smtpclient.apple) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1oP2b5-0043TI-7Z; Fri, 19 Aug 2022 16:03:39 +0200
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] Remove HFS support
Date: Fri, 19 Aug 2022 16:03:38 +0200
Message-Id: <0F68F479-0EC8-4BF8-B21D-81B5FC725226@physik.fu-berlin.de>
References: <20220819135755.vpfkmfyvysmdbzov@tomti.i.net-space.pl>
Cc: Daniel Axtens <dja@axtens.net>
In-Reply-To: <20220819135755.vpfkmfyvysmdbzov@tomti.i.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (19G82)
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.150.126
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 19 Aug 2022 14:04:05 -0000



> On Aug 19, 2022, at 3:59 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> =EF=BB=BFOn Fri, Aug 19, 2022 at 11:38:26PM +1000, Daniel Axtens wrote:
>> HFS is so so very old now. According to Wikipedia, HFS was
>> introduced in 1985 and the successor HFS+ came out in January
>> 1998. Mac OS dropped support for writing HFS in 2009 and dropped
>> support for reading HFS in 2019 with macOS 10.15.
>>=20
>> Grub's support for it doesn't survive contact with a fuzzer, and
>> the issues involve some horrible mess of mutual recursion that
>> would be time-consuming to sort out.
>>=20
>> HFS has been disabled under lockdown since commit 1c15848838d9
>> ("fs/hfs: Disable under lockdown") which was part of an earlier
>> spin of security fixes.
>>=20
>> I think it's time to consign HFS to the dustbin of history. It's
>> firmly in the category of retrocomputing at this stage.
>>=20
>> This should not affect HFS+.
>>=20
>> There's a little bit of mess remaining: the macbless runtime
>> command and HFS+ need the HFS headers for embedded volume support.
>> I don't think that's really deployed any more, as it would have
>> been part of the HFS->HFS+ transition, but I'm not really game to
>> mess with either, in particular as macbless writes(!) to disk live.
>> (I'm fairly sure the grub-macbless tool invokes code from the
>> macbless module as well.)
>>=20
>> Signed-off-by: Daniel Axtens <dja@axtens.net>
>=20
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>=20
> Daniel, thank you for preparing this patch!
>=20
> If I do not hear any major objections in the following weeks I will
> merge this patch or a variant of it in the second half of September.

We=E2=80=99re still formatting our /boot partitions for Debian PowerPC for P=
owerMacs using HFS, so this change would be a breaking change for us.

So, that would be a no from Debian=E2=80=99s side.

Adrian=


