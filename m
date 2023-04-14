Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pnMj1-0000OD-39
	for mharc-grub-devel@gnu.org; Fri, 14 Apr 2023 12:56:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pnMiy-0000Ny-EN
 for grub-devel@gnu.org; Fri, 14 Apr 2023 12:56:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pnMiu-0004yQ-PK
 for grub-devel@gnu.org; Fri, 14 Apr 2023 12:56:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54420 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2185372AbjDNQ40 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Apr 2023 18:56:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Apr 2023 18:56:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v5 8/8] util/grub.d: Activate bli module on EFI
Message-ID: <20230414165622.brzxk6uzwvg76wpt@tomti.i.net-space.pl>
References: <20230330111813.480628-1-osteffen@redhat.com>
 <20230330111813.480628-9-osteffen@redhat.com>
 <20230405155653.szbw647g2i3g4mul@tomti.i.net-space.pl>
 <CA+bRGFpLiZOf7g+KL7Pv4KCFonTHzPGxAfg-akYe2+Zc2Y-Qcw@mail.gmail.com>
 <CA+bRGFrgYhQfdOmzeQoq3GsvzLiuBLU2F+GYgMfrRVUp08s-3w@mail.gmail.com>
 <20230414140004.5d7nnivpmt6zqmwi@tomti.i.net-space.pl>
 <CA+bRGFr4k=8uOWJyc-AoRExW6D59tiO9xDix9TNsojhf0tTVGg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CA+bRGFr4k=8uOWJyc-AoRExW6D59tiO9xDix9TNsojhf0tTVGg@mail.gmail.com>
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
X-List-Received-Date: Fri, 14 Apr 2023 16:56:36 -0000

Please do not send your emails in html...

On Fri, Apr 14, 2023 at 04:13:58PM +0200, Oliver Steffen wrote:

[...]

> Right now there is section "16 The list of available commands".  I could
> just add a section right after that "17 (The?) list of available modules" and
> then below that an entry for bli, explaining what it does.
> Does this sound ok?

Makes sense for me. But probably list of modules should precede list of commands.

> Shall we drop the "the" in the section titles (like it is in the rest of the
> manual)?

I would do that.

> I was a little too quick with the v6 of the series for these changes.. ;-)

Yeah, you have been fast... :-)

Daniel

