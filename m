Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQVZE-00057h-K7
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2022 11:11:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46520)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1oQVZB-00055d-Hj
 for grub-devel@gnu.org; Tue, 23 Aug 2022 11:11:45 -0400
Received: from ci74p00im-qukt09090302.me.com ([17.57.156.21]:7863)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1oQVZ9-0006cW-Su
 for grub-devel@gnu.org; Tue, 23 Aug 2022 11:11:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai;
 t=1661267498; bh=iNbAjv5Cw+nJ0ERrMocgDSf4Lf38Pb4Nv4dIxy/Xhg4=;
 h=From:Content-Type:Mime-Version:Subject:Date:To:Message-Id;
 b=EjG1exyN4bMXXRyH9Dz2OvQTu8AW+mL71Kqh+DmDWO3hBtrtMkDxLbnTUKf/3chbX
 cur43cnYou79Tj3AYPStMuwpyQDGYEXDVvduoV4XDsTK+iNQmAB2+wJmkP9NXWbr0O
 vJJAGRAF2kzTz1X3/FIaqZ4CD4rEuiqaavlV/NLFJHz+21xLH0XHpoD4fFlLyAzuDs
 tPRaMjdnWNxMkGnudwl7oQ3kTUdakG7pHzko1bbNq/xO4YdpN8EM2oBME8f+s3Ztsg
 1ZfLnPDDIJuMWPbRD6OYvZ0als/c5BXPj6FWVYuF6fFG5xNkdJISxvCRovPHP1zYC4
 G/ustRSGmnIyQ==
Received: from smtpclient.apple (ci77p00im-dlb-asmtp-mailmevip.me.com
 [17.57.156.26])
 by ci74p00im-qukt09090302.me.com (Postfix) with ESMTPSA id 62EC85BC0466
 for <grub-devel@gnu.org>; Tue, 23 Aug 2022 15:11:37 +0000 (UTC)
From: Toomas Soome <tsoome@me.com>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3696.120.41.1.1\))
Subject: Re: Lagging cursor in GRUB menu with HiDPI display
Date: Tue, 23 Aug 2022 18:11:34 +0300
References: <d363d122-f176-cadf-12b2-95307fbfdeb2@molgen.mpg.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <d363d122-f176-cadf-12b2-95307fbfdeb2@molgen.mpg.de>
Message-Id: <DAE59291-6A04-4029-82A4-E9C297D1F3C8@me.com>
X-Mailer: Apple Mail (2.3696.120.41.1.1)
X-Proofpoint-ORIG-GUID: MF3vJuAIgifHKZ1RlZR_pfIPytx49-WM
X-Proofpoint-GUID: MF3vJuAIgifHKZ1RlZR_pfIPytx49-WM
X-Proofpoint-Virus-Version: =?UTF-8?Q?vendor=3Dfsecure_engine=3D1.1.170-22c6f66c430a71ce266a39bfe25bc?=
 =?UTF-8?Q?2903e8d5c8f:6.0.138,18.0.572,17.11.62.513.0000000_definitions?=
 =?UTF-8?Q?=3D2020-02-14=5F11:2020-02-14=5F02,2020-02-14=5F11,2021-12-02?=
 =?UTF-8?Q?=5F01_signatures=3D0?=
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=691
 bulkscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0
 mlxscore=0 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2206140000 definitions=main-2208230062
Received-SPF: pass client-ip=17.57.156.21; envelope-from=tsoome@me.com;
 helo=ci74p00im-qukt09090302.me.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 23 Aug 2022 15:11:45 -0000



> On 23. Aug 2022, at 18:01, Paul Menzel <pmenzel@molgen.mpg.de> wrote:
>=20
> Dear GRUB folks,
>=20
>=20
> Trying to navigate the GRUB menu on a HiDPI display (GOP driver), in =
this case a Dell XPS 13 9370, the cursor response is quite lagging. =
Especially in the edit mode (c) moving around a line is quite slow. Each =
step takes, I=E2=80=99d say, half a second.
>=20
> Using a font with a bigger size, it=E2=80=99s still reproducible.
>=20
> Is that a known problems, and do you know of workarounds?
>=20
>=20

Would need to make sure, we are not reading from video memory.

rgds,
toomas


