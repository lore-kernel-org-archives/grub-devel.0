Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1addhc-0000l1-JC
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2016 07:59:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59682)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1adZJk-0002QE-UU
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:18:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1adZJf-0003Hm-H1
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:18:04 -0500
Received: from foss.arm.com ([217.140.101.70]:37516)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1adZJf-0003Hc-BI
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:17:59 -0500
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 57AA349;
	Wed,  9 Mar 2016 00:10:07 -0800 (PST)
Received: from 172-4-178-98.lightspeed.rcsntx.sbcglobal.net
	(usa-sjc-mx-foss1.foss.arm.com [217.140.101.70])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 905813F25E;
	Wed,  9 Mar 2016 00:11:00 -0800 (PST)
Subject: Re: [Xen-devel] [PATCH v3 4/4] arm64: update the introduction of xen
	boot commands in docs/grub.texi
To: Fu Wei <fu.wei@linaro.org>, Andrei Borzenkov <arvidjaar@gmail.com>
References: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
	<1456485211-32695-5-git-send-email-fu.wei@linaro.org>
	<56D1DC36.1020603@gmail.com>
	<CADyBb7twhey+DdauyMbZS8LieeB8WjdbU=G94zMi8Hc_yjuEUg@mail.gmail.com>
	<CADyBb7uRe=m_LcGpNQNRf9jZa=-yEGRu-kzeR3Apv+xR7soCeQ@mail.gmail.com>
	<56DE854C.9010506@gmail.com>
	<CADyBb7uK9aGuBDCvG_Yv9BJwTx9uvbzxajkv-Hy8BibR3W=J+A@mail.gmail.com>
From: Julien Grall <julien.grall@arm.com>
Message-ID: <56DFDA8E.3090503@arm.com>
Date: Wed, 9 Mar 2016 15:10:54 +0700
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.11; rv:38.0)
	Gecko/20100101 Thunderbird/38.6.0
MIME-Version: 1.0
In-Reply-To: <CADyBb7uK9aGuBDCvG_Yv9BJwTx9uvbzxajkv-Hy8BibR3W=J+A@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.140.101.70
X-Mailman-Approved-At: Wed, 09 Mar 2016 07:58:59 -0500
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Julien Grall <julien.grall@linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Jon Masters <jcm@redhat.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Mar 2016 08:18:10 -0000

Hi,

On 08/03/2016 23:37, Fu Wei wrote:
> On 8 March 2016 at 14:54, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> So speaking of loading additional modules/lack of initrd on ARM, I thinks that
> will (only) affect loading XSM.
> For this, I have discussed of that with Julien, I think :
> (1) the first module must be kernel
> (2) the second module must be initrd, if we have initrd
> (3) Start from the 2nd module, XEN will detect that if the module is a XSM by
> the XSM binary signature. if we get XSM as the second module, that
> means we have not initrd.

We need to update Xen for point (3). Fu Wei, could you send a patch for 
this?

> please correct me if I misunderstand it

I'm fine with this plan, it matches the x86 behavior.

Cheers,

-- 
Julien Grall

