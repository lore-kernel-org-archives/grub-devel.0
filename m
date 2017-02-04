Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ca7od-0004yN-Jp
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2017 16:24:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53255)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0208a322d3=mjg59@cavan.codon.org.uk>)
	id 1ca7ob-0004y6-E2
	for grub-devel@gnu.org; Sat, 04 Feb 2017 16:24:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=0208a322d3=mjg59@cavan.codon.org.uk>)
	id 1ca7oY-0008WO-8Z
	for grub-devel@gnu.org; Sat, 04 Feb 2017 16:24:13 -0500
Received: from cavan.codon.org.uk ([93.93.128.6]:47238)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71)
	(envelope-from <prvs=0208a322d3=mjg59@cavan.codon.org.uk>)
	id 1ca7oY-0008T2-0t
	for grub-devel@gnu.org; Sat, 04 Feb 2017 16:24:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; 
	h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:To:From:Date;
	bh=1J2M7EDDhqyEAye9602QyoeK7Wo1j8i8FZrCuNJ0CX0=; 
	b=iF359ru+EPo+HbZLSRi5WNPp3PJch6SwDBdxMcZkcBkzHre8z72s0QZRaCzzwOtDFfntDY2OSQcDqF+T+KVXl3OWllWs0ax2hUn12874QNmXb+JhVuolYoZysfYIwgQMu0J0qhdv4+xVbQUm0bM1qn6rFDe9gtUx6kh9Ue+pkF8=;
Received: from mjg59 by cavan.codon.org.uk with local (Exim 4.80)
	(envelope-from <mjg59@cavan.codon.org.uk>) id 1ca7oO-00032Y-7S
	for grub-devel@gnu.org; Sat, 04 Feb 2017 21:24:00 +0000
Date: Sat, 4 Feb 2017 21:24:00 +0000
From: Matthew Garrett <mjg59@srcf.ucam.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Support for TPM measurements on UEFI systems
Message-ID: <20170204212359.GA11656@srcf.ucam.org>
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
	<CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: mjg59@cavan.codon.org.uk
X-SA-Exim-Scanned: No (on cavan.codon.org.uk); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 93.93.128.6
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
X-List-Received-Date: Sat, 04 Feb 2017 21:24:14 -0000

On Fri, Jan 27, 2017 at 09:08:33PM +0000, Vladimir 'phcoder' Serbinenko wrote:

> I must have accidentally deleted it on the server. I'll reupload it when
> I'll have access to the laptop in question on Monday

Hi,

Did you have any luck digging this up?

-- 
Matthew Garrett | mjg59@srcf.ucam.org

