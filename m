Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O31ZJ-0002PI-8a
	for mharc-grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O31ZH-0002Ov-Ek
	for grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:51 -0400
Received: from [140.186.70.92] (port=37816 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O31ZF-0002OP-Qi
	for grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bakshi12@gmail.com>) id 1O31ZE-0000MZ-9b
	for grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:49 -0400
Received: from mail-yx0-f178.google.com ([209.85.210.178]:64236)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bakshi12@gmail.com>) id 1O31ZE-0000MN-6t
	for grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:48 -0400
Received: by yxe8 with SMTP id 8so1670799yxe.26
	for <grub-devel@gnu.org>; Fri, 16 Apr 2010 23:31:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=qe2YLPABOEcqObed0Ab7OBgqLn+s5WRU8zML9H5cJRY=;
	b=jzBiYx5od00Ph9TCEjpa2TYWXphGDBzUCGo8yDkKp+LOfK+aHRkgDJEdR3KpOw4twP
	sPQAybPiOpYyiAnehxSfQKoItySdRx8KYV+1J9cCe1sG9xXnH2b4phdR0YfQJ9CUB9OS
	cRv+xI8H1yZm95RNP6TYrtuMIA/cjMzNAwYFw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=gxDPSgzTjyyrlj7xuN7xcS6wTGfEx6dGtt6R9s2OhBj39tf0REL05VCrDL6yka/Jux
	f95nRm1fT61MmolQ+tcLfWLpLekJDMzw+7Okk9g9HnmK/bdQSdwQSkVLzBWlB7t4XTKU
	XoyGffz/ZGD6tx9oseGw2qj0u39090zGKY9mM=
Received: by 10.101.179.22 with SMTP id g22mr5781651anp.192.1271485906533;
	Fri, 16 Apr 2010 23:31:46 -0700 (PDT)
Received: from shiva.selfip.org ([203.171.242.10])
	by mx.google.com with ESMTPS id b10sm20332793ana.6.2010.04.16.23.31.43
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 16 Apr 2010 23:31:45 -0700 (PDT)
Date: Sat, 17 Apr 2010 12:01:38 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20100417120138.50fafabc@shiva.selfip.org>
In-Reply-To: <1271482788.16191.4.camel@simon-laptop>
References: <1271482788.16191.4.camel@simon-laptop>
X-Mailer: Claws Mail 3.7.5 (GTK+ 2.20.0; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub overview/tutorial available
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
X-List-Received-Date: Sat, 17 Apr 2010 06:31:52 -0000

On Sat, 17 Apr 2010 17:39:48 +1200
Simon Kitching <simon.kitching@xnet.co.nz> wrote:

> Hi All,
> 
> Just FYI, I've written up what I've learned about Grub during the last
> few weeks and put it up here:
> 
> http://people.apache.org/~skitching/MineOfInformation/linux/Booting_Linux_on_x86_with_Grub2.html
> 
> This is more detailed than simple "user level", but doesn't get into
> any code details. More at the "advanced sysadmin" level perhaps.
> 
> Any feedback/corrections welcome; I'm fairly new to Grub so probably
> have some mistakes in there.
> 
> Regards,
> Simon

Hello Simon,

nice piece of work. thanks for the article. It would be nice if you stress on gfxterm too. It is the area where we still lacking relevant information. just my thought.

thanks


