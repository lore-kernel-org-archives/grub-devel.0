Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OMqQM-0006al-B3
	for mharc-grub-devel@gnu.org; Thu, 10 Jun 2010 18:40:34 -0400
Received: from [140.186.70.92] (port=58279 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OMqQI-0006Rb-Jv
	for grub-devel@gnu.org; Thu, 10 Jun 2010 18:40:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <gregoire.sutre@gmail.com>) id 1OMqBR-0002qg-EL
	for grub-devel@gnu.org; Thu, 10 Jun 2010 18:25:11 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:61916)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <gregoire.sutre@gmail.com>) id 1OMqBR-0002qN-AG
	for grub-devel@gnu.org; Thu, 10 Jun 2010 18:25:09 -0400
Received: by wwb34 with SMTP id 34so339160wwb.0
	for <grub-devel@gnu.org>; Thu, 10 Jun 2010 15:25:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=NGWrjsAoiNhC06X3YkdoVLsn97jMTk9N6ryEa79/znA=;
	b=cJnKe2XC4rs/Le40Nsqb7YTYs6eplFC3pLiW47nzryyi72hcr27lYNrwN1DF5pWnxY
	ZHRi+JfxYe7MzGARXKE99SRqivfp/rFzFcB0LyROMhi9+v5lcVFuzbimvria6FpoQqbl
	epR3CfjfSFPJv0nG9eAHbE0DuMB2FxIOjVhdQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=sOjyYjaWQ76tfsf+D31yfhIag0dK2BtcTxro7MiZ9qL4chRFBGFM2uBnfm4L+eae7b
	lGlsG85R779SEkS4Iefh7ubhH3q+m5vJfWpExnW/9taHejRxn62AqQfC95qPWeT1pt8H
	FTVGnqRusqulqaF3PJYxSccKb19Ued932Th7w=
Received: by 10.227.136.71 with SMTP id q7mr926586wbt.67.1276208707277;
	Thu, 10 Jun 2010 15:25:07 -0700 (PDT)
Received: from [192.168.1.50] ([88.160.112.182])
	by mx.google.com with ESMTPS id b17sm3457199wbd.1.2010.06.10.15.25.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 10 Jun 2010 15:25:06 -0700 (PDT)
Message-ID: <4C116645.8060306@gmail.com>
Date: Fri, 11 Jun 2010 00:25:09 +0200
From: =?ISO-8859-1?Q?Gr=E9goire_Sutre?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [grub-setup] New procedure to choose the embedding area
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Jun 2010 22:40:32 -0000

Hi,

[ This is an extended summary of discussions that took place on irc. ]

The current version of grub-setup requires an msdos or gpt partitioning
scheme, and is not compatible with hybrid partitioning schemes (i.e. two
top-level disklabels).

Some disklabels have a specific partition type for bootstrap code, e.g.
gpt and bsd.  Apple partitions have a type that is actually a string (32
chars), so we could use a specific type for grub bootstrap code (e.g.
`Grub_Bootstrap' or simply `Grub').  Maybe there are other disklabels
(among those supported by GRUB) with a specific partition type for boot
partitions.

As you know, there isn't a specific partition type for bootstrap code in
msdos disklabels.  The current implementation of grub-setup embeds after
the MBR when the detected disklabel is msdos.  But this is fragile:
many tools do not hesitate to write in this area regardless of what is
there.

Ideally, grub-setup should use a dedicated boot partition if it finds
one, and embed after the MBR only as a last resort.  Still, we must be
careful with dedicated boot partitions when there are several top-level
disklabels: the disklabel containing the dedicated boot partition could
be obsolete (e.g. a leftover from some prior installation).  In that
case, we may overwrite user data when embedding in the boot partition.
So we should check that the boot partition does not overlap another
partition.

To sum up, the new procedure to select the embedding area would be:

  1. FOREACH top-level partition p    /* i.e. p->parent == NULL */
  2.    IF p is a dedicated (gpt|bsd|apple|...) boot partition AND
           p does not overlap with another top-level partition
  3.    THEN
  4.       return p
     /* No appropriate top-level dedicated boot partition. */
     /* Handle the standard msdos case as an exception. */
  5. IF the disk contains a single top-level disklabel, and this
        disklabel is an msdos one
  6. THEN
  7.    return [1, n-1] where n is the minimal start sector of the
                        top-level partitions
     /* Do not try to be too smart...  Abort! :-) */
  8. explain to the user why no embedding area could be found
  9. return NULL

The first FOREACH loop discards nested partitions, so it would miss for
instance a dedicated boot partition (hd0,msdos2,bsd7).  It would
instead try to embed in the post-MBR gap, which may fail or be more
risky than in the nested dedicated boot partition.

What do you think regarding this issue?  Should we accept any dedicated
boot partition, even if it is nested?

This message is only a proposition, and I look forward to your comments
and suggestions.

Grégoire


