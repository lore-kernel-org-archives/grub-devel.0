Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNXIV-0007p5-02
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2009 14:55:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNXIS-0007od-4R
	for grub-devel@gnu.org; Wed, 23 Dec 2009 14:55:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNXIN-0007o5-Ex
	for grub-devel@gnu.org; Wed, 23 Dec 2009 14:54:59 -0500
Received: from [199.232.76.173] (port=54414 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNXIN-0007o0-Ao
	for grub-devel@gnu.org; Wed, 23 Dec 2009 14:54:55 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:35910)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <btrotter@gmail.com>) id 1NNXIN-0008PT-98
	for grub-devel@gnu.org; Wed, 23 Dec 2009 14:54:55 -0500
Received: by pwi1 with SMTP id 1so5313132pwi.26
	for <grub-devel@gnu.org>; Wed, 23 Dec 2009 11:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=gPyxO4fvSMC5tAfzUYVikwGg+m7RrflEFRYHI2Mwir8=;
	b=kS/KhJBH7QNfVYY49f7KgrmlH2K7NPcx79UG5aPk2RWX+xLRV1a3yREDqAtj4QLEEd
	ugAe6rmaK5BiZxxnxmRNlfW8TFEks0osO7/oz45JJPCvF1NkbvFmr4VIKMBFaw/alwH7
	us0cyCA0r5MrVHx3xsjvfeaHO+QGlx9IdLhR0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=TxZMuM1/c7ZxYEb3lxtBz4gU4jFXOUkfqAdo/iNhyJpQjJUffnSzVsjLhCddq1aCAW
	vkBHjnygr5GThUjXwrllKnS8jeGGjaDUg+wZ8YqabJMjxGAuBhCdoVfp8FBNrJpJStcr
	8j1hs+D32KJ7cph+RGdyey7puOg1VJBDwN8k8=
MIME-Version: 1.0
Received: by 10.115.85.6 with SMTP id n6mr7105650wal.74.1261598093333; Wed, 23 
	Dec 2009 11:54:53 -0800 (PST)
In-Reply-To: <585705.43081.qm@web94108.mail.in2.yahoo.com>
References: <585705.43081.qm@web94108.mail.in2.yahoo.com>
Date: Thu, 24 Dec 2009 06:24:53 +1030
Message-ID: <b1ebdcad0912231154w6b749b2bw2c29270dfd310935@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: help ragarding Multiprocessor(MP) Configuration Table
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 23 Dec 2009 19:55:00 -0000

Hi,

On Thu, Dec 24, 2009 at 1:09 AM, mandar naik <mandarn25@yahoo.co.in> wrote:
> So we wanted to know how & what MP information is made available to grub =
on
> Intel core2duo architecture if MP Floating Point=A0structure & MP
> configuration table are not present.
> If Intel core2duo architecture is one of default configuration type then =
is
> it possible to modify smp-imps.c file to=A0use default configuration sett=
ings.
> Also we would like to know if there is similar SMP support provided in GR=
UB
> 1.97.
> Thanking in anticipation,

The "default configurations" mentioned in Intel's Multi-Processor
Specification haven't been used for over 15 years.

About a decade ago everything started shifting to ACPI, and in the
last few years I've seen a few systems without Intel's (much older) MP
Specification tables or with dummy/incomplete MP specification tables
(although they are still rare - almost all modern computers have both
MP and ACPI). The ACPI tables include a "Multiple APIC Description
Table" which tells you everything that the MP Tables did, and modern
software should check for ACPI tables and use them (and should only
use MP Specification tables if no ACPI tables are found).

Modifying GRUB to suit your specific hardware is a bad idea
(especially when the problem is your software and not the hardware,
firmware or GRUB); and learning how to make software that doesn't work
on other computers and stops working when you change some of the BIOS
settings is also a bad idea.

Use the ACPI tables.


Cheers,

Brendan


