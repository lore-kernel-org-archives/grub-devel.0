Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYyZ4-0001oP-PX
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 04:43:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYyZ1-0001ks-SB
	for grub-devel@gnu.org; Thu, 06 Aug 2009 04:43:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYyYw-0001gB-P0
	for Grub-devel@gnu.org; Thu, 06 Aug 2009 04:43:07 -0400
Received: from [199.232.76.173] (port=49283 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYyYw-0001f3-JY
	for Grub-devel@gnu.org; Thu, 06 Aug 2009 04:43:02 -0400
Received: from mail-pz0-f199.google.com ([209.85.222.199]:49598)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MYyYt-0007aS-Ss
	for Grub-devel@gnu.org; Thu, 06 Aug 2009 04:43:00 -0400
Received: by pzk37 with SMTP id 37so758187pzk.26
	for <Grub-devel@gnu.org>; Thu, 06 Aug 2009 01:42:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=UgSnlvo0VUrfhUl6sY5Vm/IlpXNu3Hr1JW1Q5+qxpEg=;
	b=hhO8AYBlNwPL5RRboHUmbJdAQiCFc7TllGZ0WdNjLfhs0z/DqShOwC3DGkzW2tc9Nv
	pmeK+ia1qReZKy4waGwcIluN0kVSqKyD9PkJouv2pdlAdT7vC2HHZNRRdaC9gW35RotU
	lj6BdZ1gDDEln/KIWRKoKoIixXsgazinNyDKg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=RlgiBu1cX3hm9SAgeVGJo1hkSKV4CHuuxPAsboocui5c75h8nYgUmfhe7fj1qWe13Y
	0KnhCptzaQyeg77tbavsNdSqqEmvY7zSQKFwGz0G/ysYRtOm0MJOD9GlfHaQJ/CoOWTf
	vQ6S5eaRseq+joX2s67c56++t4vedk+P3Mn1U=
MIME-Version: 1.0
Received: by 10.114.171.14 with SMTP id t14mr13202605wae.80.1249548178287; 
	Thu, 06 Aug 2009 01:42:58 -0700 (PDT)
Date: Thu, 6 Aug 2009 14:12:58 +0530
Message-ID: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: Grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: booting iso image having syslinux
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 06 Aug 2009 08:43:08 -0000

Hello list,

GRUB2 has a cool feature to boot .iso image.  It is really a cool
option as we can simply put the .iso and test it without making a cd.
Some of the .iso has syslinux inbuilt. Like live .iso of gparted and
dban. How can we manage those .iso ? We need to call the syslinux.cfg
in those distros to get the boot option ( ex- dban ). Could any one
kindly focus on this issue ?

Thanks


