Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N29gT-0006Tm-Qp
	for mharc-grub-devel@gnu.org; Sun, 25 Oct 2009 16:27:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N29gO-0006RZ-Pl
	for grub-devel@gnu.org; Sun, 25 Oct 2009 16:27:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N29gK-0006Pd-TG
	for grub-devel@gnu.org; Sun, 25 Oct 2009 16:27:16 -0400
Received: from [199.232.76.173] (port=42384 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N29gK-0006PS-38
	for grub-devel@gnu.org; Sun, 25 Oct 2009 16:27:16 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:35679)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1N29gJ-00044h-PR
	for grub-devel@gnu.org; Sun, 25 Oct 2009 16:27:15 -0400
Received: by fg-out-1718.google.com with SMTP id e21so683274fga.12
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 13:27:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=v2RYMpChnDnHvhh8M7CDpD2bxGfUMINpzCbutwkp+r0=;
	b=HLvj5SWGmz3AXA0k1jhFZp/dtb0HUn6oJ6jxzbLpmNwoyRdelSiK2QFNi9xX9P5LYv
	xbXaSGX/v+DffmONfsE719gynPFu+Koop8iQKmqtlgHJgmGKq9VPj15t5raUPAy7bvBk
	T9A6VPuZnM/OeM8BZp4t6UN9go7n7+fK1CqE0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=tNHV0Ov00j+j1Hh90oa81Uz5P0LHHCYG2r8NLDHzLTqREk2ZuKxlHhrrlRyZLvk9ej
	dsxF5qcuESZ1JQLtJBL7iCGBpL452Qw4AV5OV9q6XpgHyGtoRVGavbT+pyU2Bq/U6cde
	vid8zflpw0kTqr896NDiZVjbSd9PgQVAI8tFs=
MIME-Version: 1.0
Received: by 10.86.18.34 with SMTP id 34mr7686519fgr.2.1256502433233; Sun, 25 
	Oct 2009 13:27:13 -0700 (PDT)
Date: Sun, 25 Oct 2009 20:27:13 +0000
Message-ID: <ad2655cb0910251327n6badfcf2ic8877bd6b3452b4f@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub2 problems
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
X-List-Received-Date: Sun, 25 Oct 2009 20:27:23 -0000

Hi,

What is the dependancy of the grub boot loader and the grub.cfg file.
I had a perfectly working grub2 install.
I changed my grub.cfg file, assuming that grub would automatically use
the new one, but grub failed to boot showing massed of errors in the
grub.cfg file it saw.
This was fixed by re-installing grub2 using grub-install.  (ubuntu karmic)

Is this a grub bug, or is it by design?

Kind Regards

James


