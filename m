Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lek9l-0004vE-Qg
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 01:00:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lek9k-0004uC-Cl
	for grub-devel@gnu.org; Wed, 04 Mar 2009 01:00:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lek9h-0004rK-1w
	for grub-devel@gnu.org; Wed, 04 Mar 2009 01:00:35 -0500
Received: from [199.232.76.173] (port=57254 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lek9g-0004qt-KM
	for grub-devel@gnu.org; Wed, 04 Mar 2009 01:00:32 -0500
Received: from ti-out-0910.google.com ([209.85.142.184]:3087)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lek9g-0006yF-1M
	for grub-devel@gnu.org; Wed, 04 Mar 2009 01:00:32 -0500
Received: by ti-out-0910.google.com with SMTP id j3so3153017tid.10
	for <grub-devel@gnu.org>; Tue, 03 Mar 2009 22:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ar/mjN4nNs9Gz1uAuHufSHgQu7IIWVqXWb38qMSan90=;
	b=f8tzkiQnoghjAg5/cvU8ZVsmTBx1qoie0njK+cLHYizVSFHLFAMDn+v7UnYXpX0HBo
	bvNF+a7FromaczR2myDCOhTR5JgEjZC3p9PHQFLrJ6+ctONXdIfBNhLqmXToUfK6A5tp
	bQdVtjwGQLActnhcavbc+LI09cnCHYFsFGwVA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=VgGuK2Ue/IEu8PcOAbsdH8hWl4ksRCGR4EV5U0ATBJ8j5pT3PNzzh9UlHyDD7BSrJU
	T0jWUc2kVwkzB+xhL+8xwkmURYH9UWgmmny8ZlW/k27Af/VDllvWjbyet6wNFlxePJ2X
	nTOh/esInaRAg4tWXE5FPvmJHzSzZPUGut9H4=
MIME-Version: 1.0
Received: by 10.110.3.15 with SMTP id 15mr11664546tic.43.1236146428555; Tue, 
	03 Mar 2009 22:00:28 -0800 (PST)
In-Reply-To: <1236102634.533.9.camel@mj>
References: <1236102634.533.9.camel@mj>
Date: Wed, 4 Mar 2009 14:00:28 +0800
Message-ID: <ca0f59980903032200y14c2f0bav80b2472af8c01522@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Need a better description for commands/handler.c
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
X-List-Received-Date: Wed, 04 Mar 2009 06:00:36 -0000

On Wed, Mar 4, 2009 at 1:50 AM, Pavel Roskin <proski@gnu.org> wrote:
> Hello!
>
> Could somebody please fix the first line in commands/handler.c?
> Currently, it says:
>
> /* handler.c - test module for dynamic loading */
>
> That's a copy from hello/hello.c. =A0I'm thinking of something like:
>
> /* handler.c - commands to list or select handlers */

Hi,

Thanks for noticing this, fixed it now.

--=20
Bean


