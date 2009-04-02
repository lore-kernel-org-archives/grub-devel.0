Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LpOAw-0001Ct-E4
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2009 10:45:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LpOAv-00019w-2d
	for grub-devel@gnu.org; Thu, 02 Apr 2009 10:45:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LpOAq-0000zi-Pp
	for grub-devel@gnu.org; Thu, 02 Apr 2009 10:45:48 -0400
Received: from [199.232.76.173] (port=41008 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LpOAq-0000zG-JG
	for grub-devel@gnu.org; Thu, 02 Apr 2009 10:45:44 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:61408)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LpOAq-0006jp-1s
	for grub-devel@gnu.org; Thu, 02 Apr 2009 10:45:44 -0400
Received: by ti-out-0910.google.com with SMTP id y8so492824tia.10
	for <grub-devel@gnu.org>; Thu, 02 Apr 2009 07:45:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=SMQ5WH7a09/DpjDLxqIw9kQf3hYDEhc2U9MXatHt1XI=;
	b=oUSQDaN+Jcx+A6Uw2wXQ2i75KS6kwa+rXUpClTOycCXjQDyMfO1aA4pUcdfMzK4tit
	FmWR5qKkTSs09tPSBHfEk95CUtt0tQUSWKUv9lhqjJPP7OdEQx0wC3SVsUl2J+y3nGow
	P0546d35IwTMhB3JzH3FackoF1U3Dlcgz62Qo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=e8K058ygEVV7rknGNoDIdZJIZ4DL1qMzgy8/gi6j1cIbADVVp2+7WkjtBBmex8z5Ck
	5uXYW2TK0BU4gxCM+xhpJd3gkl4kcZvPnZuF6dJ4GTx+6mg2zGut+o1Ca8614OLNoilc
	i/UgwJAgquQ9R04eBhx2fnzBAxSzkf/Y/6g7o=
MIME-Version: 1.0
Received: by 10.110.14.12 with SMTP id 12mr109191tin.17.1238683541191; Thu, 02 
	Apr 2009 07:45:41 -0700 (PDT)
In-Reply-To: <49D4B4FE.2020806@gmail.com>
References: <49D4B4FE.2020806@gmail.com>
Date: Thu, 2 Apr 2009 22:45:41 +0800
Message-ID: <ca0f59980904020745o1fb60ba8x845f4591fea598bd@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [BUGFIX]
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
X-List-Received-Date: Thu, 02 Apr 2009 14:45:49 -0000

On Thu, Apr 2, 2009 at 8:52 PM, phcoder <phcoder@gmail.com> wrote:
> Hello symbols from command.h aren't exported correctly. Here's a bugfix. It
> compiles with it but I haven't checked yet if compiled binary works. Can
> someone familiar with build system have a look at this?

Hi,

It's a little wired, why would powerpc-ieee1275.rmk has two
kernel_elf_HEADERS in the first place ?

-- 
Bean


