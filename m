Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PFdrQ-0007ac-FB
	for mharc-grub-devel@gnu.org; Mon, 08 Nov 2010 21:23:00 -0500
Received: from [140.186.70.92] (port=53624 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PFdrO-0007aU-Ab
	for grub-devel@gnu.org; Mon, 08 Nov 2010 21:22:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wpdster@gmail.com>) id 1PFdrN-000550-FE
	for grub-devel@gnu.org; Mon, 08 Nov 2010 21:22:58 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:43147)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wpdster@gmail.com>) id 1PFdrN-00054u-9e
	for grub-devel@gnu.org; Mon, 08 Nov 2010 21:22:57 -0500
Received: by fxm20 with SMTP id 20so543331fxm.0
	for <grub-devel@gnu.org>; Mon, 08 Nov 2010 18:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=Zw9Y4yOPFlooT3XiwP2RhvUujCOcL19ZLQf69krBqQU=;
	b=AvJGzdluPmb3NL8GBwuqHPUuNM24KBrWM3AaA/ObsLvH8yjnpWSsZCoG79Sav9plDr
	byl9JPG1D2QPQdwc0nyKe8eFuC4hAVXnXsq6ys/ZVpjJjkZB/Lrk4VFVGF42+zhbKMca
	tSAK9iUCMIChOl2rS81rOcS04btp8dHpjTdM4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=FqvJ6RANMPWFN6IB/PXly+NKcnMkqZCVvFkKQivOcl4BWwXEJAUuokRB7LtDtunKwG
	pg5J6FUY8IOFXY+skh7ld1f3uX1kkyDsJqfZm26HlTPDXTqjq3z76a60yr7KddyWxovN
	Z/k7UNE96PFTHoSCJrqmFEd6L6BQz9kgTb524=
Received: by 10.223.78.143 with SMTP id l15mr4532080fak.30.1289269375294; Mon,
	08 Nov 2010 18:22:55 -0800 (PST)
MIME-Version: 1.0
Received: by 10.223.115.17 with HTTP; Mon, 8 Nov 2010 18:22:35 -0800 (PST)
From: Patrick Doyle <wpdster@gmail.com>
Date: Mon, 8 Nov 2010 21:22:35 -0500
Message-ID: <AANLkTikBUUtAZkncguy5SKkabu+4Rzgt1hKQ_b208pdR@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: How to configure grub2 to boot identical kernel with different
	kernel parameters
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
X-List-Received-Date: Tue, 09 Nov 2010 02:22:59 -0000

I would like to configure my grub2 setup on Ubuntu 10.04 such that I
can boot with one of two different sets of kernel parameters.  I am at
a loss as to what terms I should feed into Google to explain to me how
to do this, so I figured I'd just ask you folks.

Sometimes I want to boot with the default set of parameters (as
specified with GRUB_CMDLINE_LINUX_DEFAULT in /etc/default/grub, and
sometimes I want to boot with a different set of parameters.

Currently, I just go into edit mode and type in the parameters.  Most
of the time I type them correctly.  I would prefer to dummy-proof this
process.

--wpd

