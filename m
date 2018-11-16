Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gNemn-0007Qj-Kq
	for mharc-grub-devel@gnu.org; Fri, 16 Nov 2018 09:07:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53631)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gNeml-0007QT-Cs
	for grub-devel@gnu.org; Fri, 16 Nov 2018 09:07:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gNemh-0007Za-EZ
	for grub-devel@gnu.org; Fri, 16 Nov 2018 09:07:51 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44421)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gNemd-0007VW-Po
	for grub-devel@gnu.org; Fri, 16 Nov 2018 09:07:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48772 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S904307AbeKPOHj (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 16 Nov 2018 15:07:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 16 Nov 2018 15:07:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Fu Wei Fu <fu.wei@linaro.org>
Cc: Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Julien Grall <julien.grall@arm.com>
Subject: Re: [PATCH 0/5] Fix non-x86 builds after verifiers framework merged
Message-ID: <20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Fri, 16 Nov 2018 14:07:52 -0000

On Fri, Nov 16, 2018 at 10:31:08AM +0800, Fu Wei Fu wrote:
> Hi Leif,
>
> Great thanks for your information, will do ASAP when I am back home.

I have pushed fixes into the master, so, please take a look at it.

Daniel

