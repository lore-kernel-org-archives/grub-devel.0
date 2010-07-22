Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ObzFN-0001de-Li
	for mharc-grub-devel@gnu.org; Thu, 22 Jul 2010 13:07:49 -0400
Received: from [140.186.70.92] (port=46925 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ObzFJ-0001a3-Nz
	for grub-devel@gnu.org; Thu, 22 Jul 2010 13:07:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1ObzFI-0000rB-A5
	for grub-devel@gnu.org; Thu, 22 Jul 2010 13:07:45 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:60570)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1ObzFI-0000qj-5s
	for grub-devel@gnu.org; Thu, 22 Jul 2010 13:07:44 -0400
Received: by wwb31 with SMTP id 31so1731912wwb.30
	for <grub-devel@gnu.org>; Thu, 22 Jul 2010 10:07:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=tcpbyBNUNFqWsTDFOgqGtM4Kdq7fVC+Nea9boDUEEtM=;
	b=GdGV52uxjvxe39854gwxU68UCL8f554mjbHc3lo900ClbQor0PmCl45zAVGGpGwv/1
	6Kmi3xan0rdft3F9U1kVOotCAhmn0HcWUuAJFklP4ePsWED/PrVvoG3uCxzVUPHYAqyg
	dpJGu38s3SHaBmBGVAy31u9IaYBLSftEKy/H4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=kt+2B+tex+QuCsphuO93yVCDYQOa8miQ6fmQpSnA47WxFnwIHxP26a4L/eWvB1dCOy
	mio1Y5XrpPesFB9fZZPj5w2WN79E3urQ40X/Qgfp6xS7Ds4yLFojY6fmsxGU8FXybJmm
	222p9JfL97zgzQWMou1yuGmesl9YcNLFXKKGo=
MIME-Version: 1.0
Received: by 10.216.235.106 with SMTP id t84mr2192968weq.46.1279818462142; 
	Thu, 22 Jul 2010 10:07:42 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Thu, 22 Jul 2010 10:07:42 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1007211455180.101472@oretfbsg.ybpny>
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
	<4C476C56.3070106@gmail.com>
	<alpine.GSO.2.00.1007211455180.101472@oretfbsg.ybpny>
Date: Thu, 22 Jul 2010 19:07:42 +0200
X-Google-Sender-Auth: cwaoyNwfzClckdt8SpnAOnFSdMw
Message-ID: <AANLkTinn8nQaqrqv-OO54JNrKk5gbdo-4iRbT-sAeRB1@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: ZFS on Debian GNU/kFreeBSD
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
X-List-Received-Date: Thu, 22 Jul 2010 17:07:47 -0000

Hi,

This has been on my radar for a while now, I'll have a look at it
(today I start my vacation and have some spare time (but don't hold
your breath...)).

2010/7/21, Seth Goldberg <seth.goldberg@oracle.com>:
> The main problem is that the st_dev that you'll get from a call to stat() of
> a file on a ZFS filesystem won't match the major/minor of any device in /dev
> (at least on Solaris).  You have to look deeper to figure out the pool name,
> then query the pool to figure out its devices.

I guess the API exported by libzfs can serve for this?  But first, I
have some concern about zfs.mod, I'll write a detailed mail about that
later.

> And if you're REALLY good,
> you'd invoke grub-setup for each member of a root pool mirror :).

Uhm this sounds wrong, grub-setup isn't meant to handle filesystems
(it does something like you describe for RAID1, but only because it
can rely on the storage backend being 1:1).

