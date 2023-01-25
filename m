Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pKlHf-0000jB-IB
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2023 14:18:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pKlHW-0000in-AL
 for grub-devel@gnu.org; Wed, 25 Jan 2023 14:18:02 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pKlHN-0005rZ-LO
 for grub-devel@gnu.org; Wed, 25 Jan 2023 14:17:55 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49400 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2173791AbjAYTRr (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Jan 2023 20:17:47 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Jan 2023 20:17:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org,
 Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>,
 Josselin Poiret <dev@jpoiret.xyz>, Fabian Vogt <fvogt@suse.de>
Subject: Re: [PATCH 0/4] LUKS1/2 testing in fs-tester and LUKS2 support in
 grub-probe
Message-ID: <20230125191743.hkqlchww5gga3bac@tomti.i.net-space.pl>
References: <20230112230510.1319896-1-development@efficientek.com>
 <Y8EW78advUmG8en+@xps>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <Y8EW78advUmG8en+@xps>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 25 Jan 2023 19:18:02 -0000

On Fri, Jan 13, 2023 at 09:31:43AM +0100, Patrick Steinhardt wrote:
> On Thu, Jan 12, 2023 at 05:05:06PM -0600, Glenn Washburn wrote:
> > This series adds the testing of LUKS 1 and 2 encrypted container to the
> > user-space fs tester. While this does replicate some of the testing done
> > by grub_cmd_cryptomount, and is less flexible, it is run natively (that is
> > without need for virtualization). It also tests the added LUKS2 support in
> > grub-probe, unlike grub_cmd_cryptomount which does not test any user-space
> > grub components.
> >
> > All of these patches have previously been sent to the list. Only patch 4 has
> > been slightly modified to fix some issues. Since utility of any one is greatly
> > enhanced, and in the case of patch 4 required, by the others, I think it makes
> > sense to evaluate them together.
>
> Yeah, makes sense to have them all in one place.
>
> > Fabian has noted a memory leak with error handling when using LUKS2 with a
> > null_cipher[1]. Since this isn't something that I expect to happen in the wild
> > (why would you use an unencrypted LUKS container?) and even if it does occur
> > grub-probe is exiting, so the leak would be very short lived, I don't think
> > this is something that we need to worry about. It wouldn't be that hard to fix
> > though, just annoying and add a little more complexity to the source.
> >
> > The corresponding patches can be found in the order of this series here:
> >  1: [PATCH v3] disk/cryptodisk: When cheatmounting, use the sector info of the cheat device
> >     https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00106.html
> >  2: [PATCH v6 1/2] devmapper/getroot: Have devmapper recognize LUKS2
> >     https://lists.gnu.org/archive/html/grub-devel/2022-07/msg00036.html
> >  3: [PATCH v6 2/2] devmapper/getroot: Set up cheated LUKS2 cryptodisk mount from DM parameters
> >     https://lists.gnu.org/archive/html/grub-devel/2022-07/msg00038.html
> >  4: [PATCH v4] grub-fs-tester: Add luks1 and luks2 support
> >     https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00127.html
>
> For all patches:
>
>     Reviewed-by: Patrick Steinhardt <ps@pks.im>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

