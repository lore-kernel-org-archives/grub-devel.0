Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O4VzO-00013b-PV
	for mharc-grub-devel@gnu.org; Wed, 21 Apr 2010 05:12:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O4VzL-00010w-P5
	for grub-devel@gnu.org; Wed, 21 Apr 2010 05:12:55 -0400
Received: from [140.186.70.92] (port=50750 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O4VzF-0000vF-HD
	for grub-devel@gnu.org; Wed, 21 Apr 2010 05:12:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bean123ch@gmail.com>) id 1O4VzE-0008F3-67
	for grub-devel@gnu.org; Wed, 21 Apr 2010 05:12:49 -0400
Received: from mail-iw0-f176.google.com ([209.85.223.176]:36924)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bean123ch@gmail.com>) id 1O4VzE-0008Ej-2H
	for grub-devel@gnu.org; Wed, 21 Apr 2010 05:12:48 -0400
Received: by iwn6 with SMTP id 6so4778572iwn.26
	for <grub-devel@gnu.org>; Wed, 21 Apr 2010 02:12:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=oPQu2kCG4/BSwJ7lZF7ifwcgY+hR3Jhn202ld/IiSLk=;
	b=CMj+I0Q8VPRSdIPPd61vcqcDocaCHCb3kUZ9ivJSqbfZNBFF9QjLOAVPkkcyGBgzNm
	zcnZoLVK/bIQscZWHqWCsN5e4U4D5kBKWAMAHjkRyGHsT8pAtcAoskHa7pjKrUD8zmPb
	WBdO7efHEk7iN+GbZr7c/eembg9ZfcKDmKqKk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=IUIYg5ujeEA1qyvCFSO8pFbglK+sJjXNMJM/pH/63QcqQbtiQuKaJVGdV+ixzlHRT/
	6PXxZpArj65aZLwW5iXxkjJCf17SsL5F40DdAbknJOR+bXF6kiBR7figOrhiozYngX99
	E8Ud7orHIlVzfJnD6+jUhClexfkDzc1O032WM=
MIME-Version: 1.0
Received: by 10.231.164.205 with HTTP; Wed, 21 Apr 2010 02:12:46 -0700 (PDT)
In-Reply-To: <22824150.11271836407741.JavaMail.root@wombat>
References: <22824150.11271836407741.JavaMail.root@wombat>
Date: Wed, 21 Apr 2010 17:12:46 +0800
Received: by 10.231.150.12 with SMTP id w12mr1416002ibv.37.1271841166340; Wed, 
	21 Apr 2010 02:12:46 -0700 (PDT)
Message-ID: <p2uca0f59981004210212z9e2cc07cx3ea1c9c64f49d9cf@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 for UEFI crashes at startup when we got 8 gigabyte of 
	memory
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
X-List-Received-Date: Wed, 21 Apr 2010 09:12:56 -0000

On Wed, Apr 21, 2010 at 3:53 PM,  <gburanov@gmail.com> wrote:
> In Febryary I was testing GRUB for UEFI and noticed that it was simply cr=
ashing.
>
> See topic
> http://lists.gnu.org/archive/html/grub-devel/2010-02/msg00000.html
>
> At that time I blamed incorrect UEFI implementation on that computer (cau=
se it worked fine on another one), but now I noticed that when I took off o=
ne memory stick, everything is working fine on that special computer!!!!
>
> So, it seems that GRUB2 is crashing on computers with =A08 gb of memory (=
or more?)
>
> Is it known bug? Are there workarounds?

Hi,

You could try BURG and see if it has the same problem, binary package
for EFI is available for download at:

http://code.google.com/p/burg/downloads/list

--=20
Bean


