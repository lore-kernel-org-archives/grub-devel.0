Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDdiM-0002dc-AK
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 06:03:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDdiL-0002bv-42
	for grub-devel@gnu.org; Wed, 25 Jul 2007 06:03:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDdiK-0002ZQ-28
	for grub-devel@gnu.org; Wed, 25 Jul 2007 06:03:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDdiJ-0002ZE-Ul
	for grub-devel@gnu.org; Wed, 25 Jul 2007 06:03:27 -0400
Received: from khepri.openbios.org ([80.190.231.112])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@openbios.org>) id 1IDdiJ-0005j1-D4
	for grub-devel@gnu.org; Wed, 25 Jul 2007 06:03:27 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.67)
	(envelope-from <stepan@openbios.org>) id 1IDdiF-0007ef-H8
	for grub-devel@gnu.org; Wed, 25 Jul 2007 12:03:23 +0200
Date: Wed, 25 Jul 2007 12:03:23 +0200
From: Stefan Reinauer <stepan@coresystems.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070725100323.GA28527@coresystems.de>
References: <9f50a7a00707070853i459cfe90h7f2c2c51d7123266@mail.gmail.com>
	<87lkdsccco.fsf@lab.ossystems.com.br>
	<9f50a7a00707080125x37f55b59t27300292bb085be7@mail.gmail.com>
	<87d4ykfu8c.fsf@xs4all.nl>
	<9f50a7a00707241104h5c518500yb6337a4e4ff53f5@mail.gmail.com>
	<877iooajxy.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <877iooajxy.fsf@xs4all.nl>
X-Operating-System: Linux 2.6.22-rc2-git7-43-default on an x86_64
User-Agent: Mutt/1.5.16 (2007-06-09)
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: Linux 2.6 (newer, 3)
Subject: Re: [RFC] [PATCH] Add multiboot 2 capabilities
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Jul 2007 10:03:29 -0000

* Marco Gerards <mgerards@xs4all.nl> [070725 11:53]:
> "Jerone Young" <jerone@gmail.com> writes:
> 
> > I'm going to submit a new patch shortly. I'll also check it in. So it
> > will not suffer from code rot :-) Need to make sure some stuff works
> > on ppc then it'll be in. Probably tonight or tomorrow.
> 
> Great to have multiboot2!  Having multiboot2 on the PPC was actually
> the main reason I started working on GRUB 2 in the first place.
> 
> You didn't leave me much time to go over it ;-).  Do you want me to
> review it so you can fix up the GCS issues in CVS or did you take care
> of these issues already? :-)

Will grub2 still be able to boot multiboot(1) binaries on x86?

Stefan

-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/


