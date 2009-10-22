Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N14Uy-0002Lo-VK
	for mharc-grub-devel@gnu.org; Thu, 22 Oct 2009 16:43:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N14Uw-0002Jc-Tb
	for grub-devel@gnu.org; Thu, 22 Oct 2009 16:43:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N14Us-0002DV-3S
	for grub-devel@gnu.org; Thu, 22 Oct 2009 16:43:02 -0400
Received: from [199.232.76.173] (port=43501 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N14Ur-0002DF-Ru
	for grub-devel@gnu.org; Thu, 22 Oct 2009 16:42:57 -0400
Received: from mail-fx0-f228.google.com ([209.85.220.228]:38484)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jordan.uggla@gmail.com>) id 1N14Ur-0007Ig-4Z
	for grub-devel@gnu.org; Thu, 22 Oct 2009 16:42:57 -0400
Received: by fxm28 with SMTP id 28so9774510fxm.42
	for <grub-devel@gnu.org>; Thu, 22 Oct 2009 13:42:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:message-id
	:subject:to:content-type;
	bh=Pk/sF3xEYOj0QKKTJOuJaPnQha45uaMRv3+3eJXTZkU=;
	b=PcpqWDGt1zW0kcTskSnpfW2G5M9NbPltdfej4b8NsXcYAFQucfxxw5LFhwqaWxVb+K
	o34XSKqRZJOXOFPqVSutrBBi0iwAK14l0aHzI3vu6pbWohssnRtdz2XJv1d7xygCYQCg
	aiZB+DnXS45HgpPtZxUTfMT1M0zID/d/lwWNw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=Ot9R6orrwmxkoWSo+oHhzelnm2xKNM3mINkAyPNERsTJhpy44cSBnTfRXIrsv1lt7N
	GTxvuglE6stxQ/DbNqmWy0ZAA2+7Np6iZvzocEKhOeDcaN7f0qDeXZ/i5VO8U+cfcR0x
	pMHe07CKilkXdZjrvpJ+4kRNBll52u/Q8imH0=
MIME-Version: 1.0
Received: by 10.204.148.78 with SMTP id o14mr10097984bkv.83.1256244168766; 
	Thu, 22 Oct 2009 13:42:48 -0700 (PDT)
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Thu, 22 Oct 2009 13:42:28 -0700
Message-ID: <9dd6c8710910221342t35874973r8585250443a7b682@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Sourcing scripts from lua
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
X-List-Received-Date: Thu, 22 Oct 2009 20:43:03 -0000

Hi everyone,

Is there a good way to source lua scripts from within lua? I've tried
require() but the function doesn't exist. loadfile() and loadstring()
exist but always return nil.

--
Jordan Uggla ( Jordan_U on irc.freenode.net )


