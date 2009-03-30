Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoJdo-0002mN-7v
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2009 11:43:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoJdl-0002j7-Tz
	for grub-devel@gnu.org; Mon, 30 Mar 2009 11:43:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoJdg-0002bN-Uk
	for grub-devel@gnu.org; Mon, 30 Mar 2009 11:43:09 -0400
Received: from [199.232.76.173] (port=33583 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoJdg-0002b7-Md
	for grub-devel@gnu.org; Mon, 30 Mar 2009 11:43:04 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:30919)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LoJdg-0000zx-BU
	for grub-devel@gnu.org; Mon, 30 Mar 2009 11:43:04 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1397195tia.10
	for <grub-devel@gnu.org>; Mon, 30 Mar 2009 08:43:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=F1ZonfoaThYEiO2iyOlMtcIoniBDwRjGJbWe4h4wSDQ=;
	b=YbYkMU1U9yigtt+ojbWmY83OMoJCvxVgpmMUZf9XnnMCShOo+fya2AZiX0CGG4Zi3s
	IFFEtyOZxca9zOMrpR3XKN1rHJpXfSr/pPfaZvwdR65lS0zHMyq14Pif4uaOaHQFbrqj
	tOaQlNU12HD1Q4v99yxfUmY11fW6U7nEdoqXA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=eovdY6WpuiZlWSo7rFwXrpV3iVL/lJ3zTNvHUQHmt0NpgKot+gIuT2LTiBWt1SFlCj
	JRfgyVHL5Ual/PvjX9FBxsFFSTZi/xvNEj72RVzDvKW+8HvkcIhKoPTTCJdZSySXomCi
	5wwhWCRe9ADAoNrFmuaffWTp0WJwNwPBBVllo=
MIME-Version: 1.0
Received: by 10.110.61.16 with SMTP id j16mr8658851tia.23.1238427781323; Mon, 
	30 Mar 2009 08:43:01 -0700 (PDT)
In-Reply-To: <49CFDC60.3060706@gmail.com>
References: <200903292029.26967.okuji@enbug.org>
	<20090329.044017.240977477.davem@davemloft.net>
	<200903292155.34578.okuji@enbug.org>
	<20090329.132416.79693875.davem@davemloft.net>
	<49CFDC60.3060706@gmail.com>
Date: Mon, 30 Mar 2009 23:43:01 +0800
Message-ID: <ca0f59980903300843k3bad3dc2h4dcb3a33bf08ac2f@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of the normal mode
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
X-List-Received-Date: Mon, 30 Mar 2009 15:43:10 -0000

Hi,

I see the main objection here is about too many new modules, and the
use of script to configure boot process. But how about the new
parser/reader/menu_viewer model ? If I put them back in one
normal.mod, but keep the parts separated in source, would that be
acceptable ?

Also, some thoughts about grub2 authority. I do understand the needs
to keep source clean and safe for a boot loader, but sometimes the
process just seems too slow. For example, Colin's graphic menu patch
has been pending for almost half a year. IMO, if a patch implement a
generally useful feature, have no serious design faults, and don't
conflict with other parts of grub2, then it's safe to commit. For
small issues, we could fix it later.

Perhaps we can add a testing branch, in which developers have more
freedom to commit their work. The maintainer can review them
periodically and merge selected parts with the main branch. Many open
source project have more than one branches, perhaps it'd work with
grub2 as well.

-- 
Bean


