Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qN9uI-000279-2J
	for mharc-grub-devel@gnu.org; Sat, 22 Jul 2023 06:32:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qN9uG-00026q-GH
 for grub-devel@gnu.org; Sat, 22 Jul 2023 06:32:12 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qN9uE-0006C1-Uz
 for grub-devel@gnu.org; Sat, 22 Jul 2023 06:32:12 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qN9uD-002cIY-R6; Sat, 22 Jul 2023 12:32:09 +0200
Received: from p57bd9184.dip0.t-ipconnect.de ([87.189.145.132]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1qN9uD-002svw-Jv; Sat, 22 Jul 2023 12:32:09 +0200
Message-ID: <0b007ea5147045d85fa1d68fb4cd005435998534.camel@physik.fu-berlin.de>
Subject: Re: grub FTBFS on ia64: awk: ./genmoddep.awk: line 106: function
 asorti never defined
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: debian-ia64 <debian-ia64@lists.debian.org>
Date: Sat, 22 Jul 2023 12:32:08 +0200
In-Reply-To: <692a5774c7ccb70a16cfcb68faddd03d6dd4bc37.camel@physik.fu-berlin.de>
References: <473c3635068d314941bdbd13f4577c19fc766935.camel@physik.fu-berlin.de>
 <692a5774c7ccb70a16cfcb68faddd03d6dd4bc37.camel@physik.fu-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.145.132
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
X-List-Received-Date: Sat, 22 Jul 2023 10:32:12 -0000

Hi!

On Sat, 2023-07-22 at 12:25 +0200, John Paul Adrian Glaubitz wrote:
> On Sat, 2023-07-22 at 12:16 +0200, John Paul Adrian Glaubitz wrote:
> > Hi!
> >=20
> > The current build of grub fails on ia64 with:
> > (...)
> > Any idea?
>=20
> OK, seems like this was just related to mawk vs. gawk. Builds fine with g=
awk.

While GRUB builds fine on ia64, the bootloader itself does not work:

HP Smart Array P400 Controller     (version 7.24)  1 Logical Drive
1794-Drive Array - Array Accelerator Battery Charge Low
     Array Accelerator Posted-Write Cache is temporarily disabled.
     Array Accelerator batteries have failed to charge and should be replac=
ed

Loading.: grub                                                             =
=20
Starting: grub                                                             =
=20
7 0 0x00006B 0x000000000000001E unexpected trap                            =
                                                                           =
                     7 0 0x000066
0x000000000000001E trap taken, number in ext PE                 =20
7 0 0x00003C 0x0000000000005A00 trap taken, offset in ext PE

Stops right there.

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

