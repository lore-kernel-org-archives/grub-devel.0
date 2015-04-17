Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yj2sX-0008Ks-SD
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2015 05:48:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56015)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yj2sV-0008GN-HL
	for grub-devel@gnu.org; Fri, 17 Apr 2015 05:48:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yj2sU-0001vZ-El
	for grub-devel@gnu.org; Fri, 17 Apr 2015 05:48:03 -0400
Received: from mail-qg0-x234.google.com ([2607:f8b0:400d:c04::234]:34834)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yj2sU-0001vL-9p
	for grub-devel@gnu.org; Fri, 17 Apr 2015 05:48:02 -0400
Received: by qgej70 with SMTP id j70so18725812qge.2
	for <grub-devel@gnu.org>; Fri, 17 Apr 2015 02:48:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=KMNUWZCoy7upT9hgzXmdufYxeX2YboeDwKe8R1CAAwM=;
	b=ezl9KpSR/FBfmTcB4dOvbDoYgvhVJZnvGCrAqJG2SYzsB67K8xD0d/DmT26IaYB7ir
	QMLoH+rS25sbDJ7eixcNZ3XEVovYtJ7TS/qP+bLmVaHYRpGoS0Yyd5ewM6hRGd/iu41E
	RUm16o6ZT+pZ93U2Zw7Gz0vXJ1jLP9uDwy2lOIwEH4OtK1p/jcczFwdAqM+MIJQj69U8
	fUvLi7XYxJzVcjSlqhKtAOWKjszHti9IsduigtY1Pf05A1tCviQ8VoJ0kuKWJs6wTBNT
	sdnlEKhJkwKxqcixvjFs4ZTzcZeQsHC1LYKKSBy/2iAg/fl/I5jTaZTH3vqHAZKMvPMi
	iPfQ==
MIME-Version: 1.0
X-Received: by 10.229.87.68 with SMTP id v4mr2458750qcl.6.1429264081802; Fri,
	17 Apr 2015 02:48:01 -0700 (PDT)
Received: by 10.140.142.207 with HTTP; Fri, 17 Apr 2015 02:48:01 -0700 (PDT)
In-Reply-To: <1429088709-924-1-git-send-email-mchang@suse.com>
References: <1429088709-924-1-git-send-email-mchang@suse.com>
Date: Fri, 17 Apr 2015 12:48:01 +0300
Message-ID: <CAA91j0WpjKCbRzvchm2CjR=3WkOAuyUrCEed3yNhajEH9VnYLA@mail.gmail.com>
Subject: Re: [RFC] Support DHCPv6 and UEFI IPv6 PXE
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::234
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
X-List-Received-Date: Fri, 17 Apr 2015 09:48:04 -0000

could you also include documentation update for net_bootp6 as separate
patch? Thank you.

On Wed, Apr 15, 2015 at 12:05 PM, Michael Chang <mchang@suse.com> wrote:
> Hi,
>
> This patch set tries to make support of configuring IPv6 network interface
> through the DHCPv6 protocol. A new command, net_bootp6, is therefore introduced
> to serve the purpose. You can think it as DHCPv6/IPv6 version of the existing
> net_bootp command.
>
> In addition to that, the UEFI IPv6 PXE support can be easily done by sharing
> the same routine with net_bootp6 to parse DHCPv6 Reply packet cached in the
> firmware.
>
> I'd like to know any comment on this ?
>
> Thanks,
> Michael
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

