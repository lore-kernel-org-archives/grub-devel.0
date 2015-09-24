Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZfBTj-0004HF-0V
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2015 14:42:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32799)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fzielcke@z-51.de>) id 1ZfBTf-0004Ep-Gr
	for grub-devel@gnu.org; Thu, 24 Sep 2015 14:42:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fzielcke@z-51.de>) id 1ZfBTa-0003n7-Hu
	for grub-devel@gnu.org; Thu, 24 Sep 2015 14:42:43 -0400
Received: from mail.z-51.de ([78.46.183.42]:43199)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fzielcke@z-51.de>) id 1ZfBTa-0003lF-9L
	for grub-devel@gnu.org; Thu, 24 Sep 2015 14:42:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=z-51.de;
	s=exim; 
	h=Content-Transfer-Encoding:Mime-Version:Date:Content-Type:References:In-Reply-To:To:From:Subject:Message-ID;
	bh=+eIJhGAhr8mbKfLC495x90ORM9q6OQjTZPakDol6O+I=; 
	b=eKXS7qnoVQwbRh1aaW0hW3nHvBTlUdxmaXliQgbmjgAlNUiHzfVbkuzO0OJCgjYvWV/AcItE9h3L7JT2V1wK61fDmsJwVP8lL/uQo4F8zVS3k7XPVhXlhVENSEcApqGqwHNuWKB0U9q1yS5zeHd+PRxjp9KMvEfLQ8zzXokh31k=;
Received: from tmo-103-170.customers.d1-online.com ([80.187.103.170]
	helo=helios)
	by mail.z-51.de with esmtpsa (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(Exim 4.84) (envelope-from <fzielcke@z-51.de>) id 1ZfBTR-0002fB-Qm
	for grub-devel@gnu.org; Thu, 24 Sep 2015 20:42:29 +0200
Message-ID: <1443120147.1951.18.camel@z-51.de>
Subject: Re: Development practices?
From: Felix Zielcke <fzielcke@z-51.de>
To: grub-devel@gnu.org
In-Reply-To: <20150922182800.GA14331@l.oracle.com>
References: <20150903193429.GA19514@l.oracle.com>
	<20150908175702.GA20019@l.oracle.com>
	<1441820865.2932.12.camel@z-51.de>
	<55F2E685.3070900@gmail.com> <20150911144833.GA16333@l.oracle.com>
	<55F2F05E.90503@gmail.com> <20150911153453.GB21981@l.oracle.com>
	<20150922182800.GA14331@l.oracle.com>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 24 Sep 2015 20:42:27 +0200
Mime-Version: 1.0
X-Mailer: Evolution 3.16.5-1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 78.46.183.42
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
X-List-Received-Date: Thu, 24 Sep 2015 18:42:44 -0000

Am Dienstag, den 22.09.2015, 14:28 -0400 schrieb Konrad Rzeszutek Wilk:
> > What if the companies that employ the committers allowed one day a
> week
> > to focus on GRUB2 review/maintaince/etc? Would that help?
> > 
> > Or is it unrealistic to expect that from committers employer's?
> > 
> 
> ping?

Well my company only pays me for my in-firm training I make there.
Due to the fact I'm not a full employee, I don't think I need to ask if
I get some time paid for doing general Debian/GNU stuff. Instead of
stuff with which the company earns its money

