Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vrsmj-0006Kn-LA
	for mharc-grub-devel@gnu.org; Sat, 14 Dec 2013 12:13:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vrsmb-0006Jq-FB
	for grub-devel@gnu.org; Sat, 14 Dec 2013 12:13:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VrsmV-0008H3-Fn
	for grub-devel@gnu.org; Sat, 14 Dec 2013 12:13:41 -0500
Received: from mail-qc0-f175.google.com ([209.85.216.175]:43675)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VrsmV-0008Gy-CM
	for grub-devel@gnu.org; Sat, 14 Dec 2013 12:13:35 -0500
Received: by mail-qc0-f175.google.com with SMTP id e9so2506625qcy.20
	for <grub-devel@gnu.org>; Sat, 14 Dec 2013 09:13:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=5gxq7ZOBaNIMtxqUeC/uGG0ptmE+yYPAEtdtIP5ffqQ=;
	b=PHagpzcihcV16F/UIXAUrz3U4mqZ+UbyvdkszoV1UGIt6SJs/uh9T2OAA4+Kl/QPKI
	P997/jA/bqrqstSc7FAws0i+aU2Ko3yba7EOYU8YbWEfU7jUhJxuzb2rvsDFmaBasNKg
	0C8ZehQr9dmaKYCrr3JkVzn0f3bMRx9gxJhRJYfUn+NaQ8C/UBvWa+tbAdsFXtmhsy5z
	ELT1IzItZJXTNuUYraECCeV4pI7A85qaYB+v2BjcgzQx8XfmAacienTBYBmD99eT4WPq
	+eqRor0IvYtzS8Q63kVqEX+BXSjdJLIkNgQlSFPjqwEvV/jw1t0zkxGXy9s12wEt3fkj
	/t5w==
X-Gm-Message-State: ALoCoQmsa7LJQfKS/q+ZjG1YfnzIb2oZLXYF8qbp8f+aG5ieY22kf3zy+vVj4vHnr3tpDxN/bC/z
X-Received: by 10.224.34.71 with SMTP id k7mr16496161qad.15.1387041214370;
	Sat, 14 Dec 2013 09:13:34 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id a5sm21734289qae.2.2013.12.14.09.13.32
	for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sat, 14 Dec 2013 09:13:33 -0800 (PST)
Date: Sat, 14 Dec 2013 18:13:50 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [Xen-devel] pvgrub2 is merged
Message-ID: <20131214171350.GT22356@rocoto.smurfnet.nu>
References: <527EA084.6000706@gmail.com>
	<1384360619.29080.0.camel@kazak.uk.xensource.com>
	<5283C406.7010708@gmail.com>
	<1384418221.7059.30.camel@dagon.hellion.org.uk>
	<52A850D4.40900@gmail.com>
	<1386762709.30271.60.camel@kazak.uk.xensource.com>
	<52A8527B.2090402@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52A8527B.2090402@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.175
Cc: Ian Campbell <Ian.Campbell@citrix.com>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Sat, 14 Dec 2013 17:13:47 -0000

On Wed, Dec 11, 2013 at 12:54:35PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 11.12.2013 12:51, Ian Campbell wrote:
> >> I can't confirm for 100% now, but I'll be 90-95% at FOSDEM and if I'll
> >> be ther I'm ok to give a talk. Is this offer still on the table?
> > 
> > I'm afraid the deadline for submissions has passed (IIRC it was 1
> > December, at least for the virt devroom).
> 
> Ok, np

Just a thought - but the Distribution devroom call for participation is
still open (until 22 Dec). It might not be entirely off-topic there.

/
    Leif

