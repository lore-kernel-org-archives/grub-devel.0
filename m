Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f4bqR-00022D-E5
	for mharc-grub-devel@gnu.org; Fri, 06 Apr 2018 20:36:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55299)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0635c09a80=mjg59@cavan.codon.org.uk>)
	id 1f4bqP-00021r-Pi
	for grub-devel@gnu.org; Fri, 06 Apr 2018 20:36:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=0635c09a80=mjg59@cavan.codon.org.uk>)
	id 1f4bqP-00014F-07
	for grub-devel@gnu.org; Fri, 06 Apr 2018 20:36:37 -0400
Received: from cavan.codon.org.uk ([2a00:1098:0:80:1000:c:0:1]:42888)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71)
	(envelope-from <prvs=0635c09a80=mjg59@cavan.codon.org.uk>)
	id 1f4bqO-0000wv-Lf
	for grub-devel@gnu.org; Fri, 06 Apr 2018 20:36:36 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; 
	h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date;
	bh=l+ZLoqx282SfUzBz7rVgPUxe7pTNowFtjBNbMj5XgMQ=; 
	b=vwEvOzcZUe9pqdbCh1Tg4GP+u5wkoTG4M9ZlNMqILQZ1JmW6L0Xk6dEaruGGQl3WCBva3ilyjeRUGmi58WXTPnOI6ZUztnpE3ssHjJF+4RLuw+QIoc6wtUxbVd5e5OKUAa4fhWAOnoSxL9GvcHk6hQZm4ea3En9x/Wtv1sfZiSw=;
Received: from mjg59 by cavan.codon.org.uk with local (Exim 4.84_2)
	(envelope-from <mjg59@cavan.codon.org.uk>)
	id 1f4bqG-0006RG-7t; Sat, 07 Apr 2018 01:36:28 +0100
Date: Sat, 7 Apr 2018 01:36:28 +0100
From: Matthew Garrett <mjg59@srcf.ucam.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Javier Martinez Canillas <javierm@redhat.com>, leif.lindholm@linaro.org,
	keng-yu.lin@hpe.com, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: Add TPM measured boot support
Message-ID: <20180407003628.GA24458@srcf.ucam.org>
References: <20170705211957.116885-1-mjg59@google.com>
	<20170720224111.GA5619@srcf.ucam.org>
	<20170721143216.GA861@router-fw-old.local.net-space.pl>
	<a26e90ca-430a-ad96-81fe-d78b2a638352@redhat.com>
	<20180123114514.GA6684@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180123114514.GA6684@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: mjg59@cavan.codon.org.uk
X-SA-Exim-Scanned: No (on cavan.codon.org.uk); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1098:0:80:1000:c:0:1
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
X-List-Received-Date: Sat, 07 Apr 2018 00:36:38 -0000

On Tue, Jan 23, 2018 at 12:45:14PM +0100, Daniel Kiper wrote:

> Sadly yes. Sorry about that. However, this is still on my radar. I hope that
> I come back to work on this in a few weeks.

Hi Daniel,

Any news on this front? Thanks!

-- 
Matthew Garrett | mjg59@srcf.ucam.org

