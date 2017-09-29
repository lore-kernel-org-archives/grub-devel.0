Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dy1ka-0003f4-H0
	for mharc-grub-devel@gnu.org; Fri, 29 Sep 2017 16:19:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50299)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=438a79e6a=George.Dunlap@citrix.com>)
	id 1dxwtg-00055e-T4
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:08:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=438a79e6a=George.Dunlap@citrix.com>)
	id 1dxwtd-0008OH-KH
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:08:12 -0400
Received: from smtp.eu.citrix.com ([185.25.65.24]:60712)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <prvs=438a79e6a=George.Dunlap@citrix.com>)
	id 1dxwtd-0008MR-Ae
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:08:09 -0400
X-IronPort-AV: E=Sophos;i="5.42,452,1500940800"; d="scan'208";a="53722638"
X-Gm-Message-State: AMCzsaXyi+bwP1QcvW1Gr4WWgcgSJRBRlqK39wi69LdY3lziACsf7cJw
	dfyN0t06cNFcUObuCJURkXMPZ4xDNuQhQADxdPQ=
X-Google-Smtp-Source: AOwi7QA3ujhHg4twXQcQCUeWbccEqe2TooxmRZgYt1HB8p+E73wx9vHryQpws+QuHNeZqa3g68DUYksm8eiYJeqXO8E=
X-Received: by 10.200.40.19 with SMTP id 19mr6390770qtq.314.1506697644766;
	Fri, 29 Sep 2017 08:07:24 -0700 (PDT)
MIME-Version: 1.0
In-Reply-To: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
References: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
From: George Dunlap <george.dunlap@citrix.com>
Date: Fri, 29 Sep 2017 16:07:24 +0100
X-Gmail-Original-Message-ID: <CAFLBxZY35wzafcD8dhq5nM0BoDQMKSF3Nc=+i1vygi+6WUL1Mg@mail.gmail.com>
Message-ID: <CAFLBxZY35wzafcD8dhq5nM0BoDQMKSF3Nc=+i1vygi+6WUL1Mg@mail.gmail.com>
Subject: Re: [Xen-devel] Xen PVH support in grub2
To: Juergen Gross <jgross@suse.com>
CC: The development of GNU GRUB <grub-devel@gnu.org>, xen-devel
	<xen-devel@lists.xenproject.org>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
X-ClientProxiedBy: FTLPEX02CAS01.citrite.net (10.13.99.120) To
	AMSPEX02CL01.citrite.net (10.69.22.125)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 185.25.65.24
X-Mailman-Approved-At: Fri, 29 Sep 2017 16:19:04 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 29 Sep 2017 15:08:13 -0000

On Fri, Sep 29, 2017 at 3:46 PM, Juergen Gross <jgross@suse.com> wrote:
> I'm thinking about to add support for Xen PVH guests to grub2.
>
> Basically I see two options how to do it:
>
> a) add PVH support to current grub.xen (both, 32- and 64-bit), in
>    order to use the same grub binary for either pv-domains or
>    pvh-domains
> b) create a new variant grub.xenpvh capable only to boot pvh-domains
>
> Are there any preferences which way to go?

Well from a user perspective, it's better to have fewer binaries, and
from a builder / distro perspective it's better to have fewer builds.
So I would only do 'b' if 'a' is significantly more complicated.

 -George

