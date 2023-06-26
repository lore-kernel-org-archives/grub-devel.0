Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qDmhZ-0002JW-DL
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2023 09:56:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qDmhX-0002IV-FT
 for grub-devel@gnu.org; Mon, 26 Jun 2023 09:56:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qDmhW-0006kI-27
 for grub-devel@gnu.org; Mon, 26 Jun 2023 09:56:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39340 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2190589AbjFZN4N (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 26 Jun 2023 15:56:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 26 Jun 2023 15:56:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: grub-devel@gnu.org, Thomas Frauendorfer <thomas.frauendorfer@gmail.com>,
 ardb@kernel.org
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
Message-ID: <20230626135612.74gm5owbxccjjjhe@tomti.i.net-space.pl>
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAChj19NW+TsbNC0ZfDQ4czpqeAzKimVU-xiE2xWa3EnN1OW5Xg@mail.gmail.com>
 <CAHfPjO_O1RvU_oKQDrhfLMZUkd2_dMSxi2tPGr2KEFF-srs=Eg@mail.gmail.com>
 <20230626122835.ezpunlwozix2pcy6@tomti.i.net-space.pl>
 <CAHfPjO_n2oaZoLHb_0_dw0cm8=1BRrPLwx_PQkHLp=UPXw3xnA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHfPjO_n2oaZoLHb_0_dw0cm8=1BRrPLwx_PQkHLp=UPXw3xnA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 26 Jun 2023 13:56:19 -0000

On Mon, Jun 26, 2023 at 03:14:18PM +0200, Tobias Powalowski via Grub-devel wrote:
> Am Mo., 26. Juni 2023 um 14:28 Uhr schrieb Daniel Kiper <dkiper@net-space.pl>:
>      Hey,
>
>      Thomas, good point. I completely missed that.
>
>      Tobias, please try Ard patch with the change suggested by Thomas. If
>      you
>      have not done that yet...
>
>      Daniel
>
> Hi Daniel, Thomas and Ard,
> yes both together work :)

Great! Thanks a lot for the report and testing. I will prepare fixes in
the following days. They can be different then the ones proposed here
due to other reports about LoadFile2 failures. You will be CC-ed.

> Sorry haven't tested it earlier with both enabled.

No worries.

Daniel

