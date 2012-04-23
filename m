Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SN4co-0005oG-Qg
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 11:59:26 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeffrey.sheinberg@gmail.com>) id 1SN4ci-0005lf-CF
	for grub-devel@gnu.org; Wed, 25 Apr 2012 11:59:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeffrey.sheinberg@gmail.com>) id 1SN4cc-0005f6-7c
	for grub-devel@gnu.org; Wed, 25 Apr 2012 11:59:19 -0400
Received: from mail-qa0-f41.google.com ([209.85.216.41]:62791)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeffrey.sheinberg@gmail.com>) id 1SN4cc-0005et-12
	for grub-devel@gnu.org; Wed, 25 Apr 2012 11:59:14 -0400
Received: by qabg27 with SMTP id g27so1535423qab.0
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 08:59:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:from:resent-from:resent-date:resent-message-id:resent-to
	:date:to:subject:message-id:mail-followup-to:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=/rVZBq9kmZfLOB5TC6/eYO36R47oJugwRvgg5redSwM=;
	b=D8kpS/gXRIeMT7jk+cljwgqDL7H0TYZDNgrdnxFAwFhGdRkfy6Z2k0lmTIrWafw/Ej
	pzf04NWCg9EyL56dKP5G7KeaC1ys93mGLOJDpREUZwPwpo4sbZzZIrBoKlUvMrEPasmr
	rsrZknGOpEWVDC2amRVs1ovXA1KlWRiR9sERRiDDH8aaNwhNQ09kMjuHFOJbnQhEYTJV
	bIK7DLIk0ZTsOLjb7IEtrSAm4YrCvaQ+qtN+5mHySgBiMJC8gUiQ/IX5/pglyw2o23PN
	naxhZyTk+IYpDB/qJRIkAUNbLm3Bbq7vC2vD43jmkihfF24WEogEpBA89wAnqcFbSYKp
	KpLg==
Received: by 10.224.179.201 with SMTP id br9mr2571449qab.34.1335369551497;
	Wed, 25 Apr 2012 08:59:11 -0700 (PDT)
Received: from l2.bsrd.net (pool-96-246-16-16.nycmny.fios.verizon.net.
	[96.246.16.16])
	by mx.google.com with ESMTPS id df8sm883282qab.6.2012.04.25.08.59.10
	(version=TLSv1/SSLv3 cipher=AES128-SHA);
	Wed, 25 Apr 2012 08:59:11 -0700 (PDT)
Sender: Jeffrey Sheinberg <jeffrey.sheinberg@gmail.com>
From: jeff@bsrd.net
Received: by l2.bsrd.net (Postfix, from userid 1001)
	id 4DE17379; Wed, 25 Apr 2012 11:59:09 -0400 (EDT)
Resent-From: Jeffrey Sheinberg <jeff@l2.bsrd.net>
Resent-Date: Wed, 25 Apr 2012 11:59:09 -0400
Resent-Message-ID: <20120425155909.GB8929@l2.bsrd.net>
Resent-To: grub-devel@gnu.org
Date: Mon, 23 Apr 2012 16:02:00 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] bug fix for ntfs
Message-ID: <20120423200200.GA5450@l2.bsrd.net>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
	<CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
	<4F9583E7.8060500@gmail.com>
	<CAF-6-Q1nXp8e2aEuXBDxdLJ3V_fiSABP9k0LVfc4UQB5311=Sg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAF-6-Q1nXp8e2aEuXBDxdLJ3V_fiSABP9k0LVfc4UQB5311=Sg@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.41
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
X-List-Received-Date: Wed, 25 Apr 2012 15:59:25 -0000
Message-ID: <20120423200200.Ifjb0vq9mZKr0Nm376ZaC-nDbcKQgKKKEXiHWGHjH9A@z>

On Tue, Apr 24, 2012 at 12:54:03AM +0800, Bean wrote:

> Actually there is no problem. Windows 7 stores boot files in one
> partition and system files in another, so you won't find Windows
> directory in the boot partition. I constantly forget about it.
 
One cannot assume that the Windows 7 bootmgr files are stored on a
partition that is different from the Windows 7 system files.

If there is no existing primary partition on the boot drive that
contains the bootmgr files, and if the installer is directed to install
to an existing primary partition on that same boot drive, then the
bootmgr files and the system files will both be installed to that
existing partition.

-- 
Jeffrey Sheinberg


