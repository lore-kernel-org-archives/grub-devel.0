Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iWjtv-0004FK-Fu
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2019 11:29:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47731)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iWjts-0004Eq-J2
 for grub-devel@gnu.org; Mon, 18 Nov 2019 11:29:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iWjtr-0002Am-Mz
 for grub-devel@gnu.org; Mon, 18 Nov 2019 11:29:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:53892)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iWjtr-0002AK-CV
 for grub-devel@gnu.org; Mon, 18 Nov 2019 11:29:15 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50372 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1932420AbfKRQ3J (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 18 Nov 2019 17:29:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 18 Nov 2019 17:29:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Max Tottenham <mtottenh@akamai.com>
Subject: Re: [PATCH v4 2/6] json: Implement wrapping interface
Message-ID: <20191118162905.jhv45wdkrru4ltyk@tomti.i.net-space.pl>
References: <cover.1572717208.git.ps@pks.im> <cover.1574066413.git.ps@pks.im>
 <126fd84083df0ec3c03106b634b9884993eabbeb.1574066413.git.ps@pks.im>
 <20191118141415.nlvlifyjgfdselyi@tomti.i.net-space.pl>
 <20191118154639.GA9603@ncase>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191118154639.GA9603@ncase>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Nov 2019 16:29:17 -0000

On Mon, Nov 18, 2019 at 04:46:45PM +0100, Patrick Steinhardt wrote:
> On Mon, Nov 18, 2019 at 03:14:15PM +0100, Daniel Kiper wrote:
> > On Mon, Nov 18, 2019 at 09:45:13AM +0100, Patrick Steinhardt wrote:
> > > +grub_size_t
> > > +grub_json_getsize (const grub_json_t *json)
> > > +{
> > > +  jsmntok_t *p = &((jsmntok_t *)json->tokens)[json->idx];
> >
> > I still have a feeling that you should check at lease *json for NULL.
> > If not json->tokens and json->idx. However, then you should return
> > grub_ssize_t.
>
> Ok, will change. I'm a bit on the edge here, though, as the
> interface is inconsistent with all the other getters. Should we
> maybe use an out-parameter instead and return `grub_err_t`?
> While it'd make the interface a bit more unwieldy, it would be
> more in line with the rest of this module's interface.

Works for me.

Daniel

