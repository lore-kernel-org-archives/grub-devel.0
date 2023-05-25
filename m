Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q24WY-00070t-I1
	for mharc-grub-devel@gnu.org; Thu, 25 May 2023 02:32:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1q24WW-0006zQ-EC
 for grub-devel@gnu.org; Thu, 25 May 2023 02:32:32 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1q24WU-0005H0-7u
 for grub-devel@gnu.org; Thu, 25 May 2023 02:32:32 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1q24W9-003tBC-13; Thu, 25 May 2023 08:32:09 +0200
Received: from p57bd9704.dip0.t-ipconnect.de ([87.189.151.4]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1q24W8-003CND-QK; Thu, 25 May 2023 08:32:08 +0200
Message-ID: <e5ca76e787ce286691d65f331f54bc447944341b.camel@physik.fu-berlin.de>
Subject: Re: Fix for grub-switch-to-blscfg
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Konstantin Vlasov <konstantin.vlasov@virtuozzo.com>
Date: Thu, 25 May 2023 08:32:07 +0200
In-Reply-To: <1786154250.20230524235401@virtuozzo.com>
References: <1786154250.20230524235401@virtuozzo.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.1 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.151.4
X-ZEDAT-Hint: PO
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
X-List-Received-Date: Thu, 25 May 2023 06:32:32 -0000

Hello Konstantin!

On Wed, 2023-05-24 at 23:54 +0300, Konstantin Vlasov via Grub-devel wrote:
> We've discovered that there are some inconsistencies in the=20
> grub-switch-to-blscfg tool, that lead to generating invalid BLS configs, =
when=20
> /boot is not a separate partition.
>=20
> The attached patch fixes it.

Please send patches in-line using the git-send-email feature.

Also, I would suggest splitting up the patch into two as they fix two logic=
ally
independent issues. =C2=BBFixed grub-switch-to-blscfg=C2=AB is also not a v=
ery good title
for a commit message.

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

