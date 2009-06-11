Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEoGE-0000dt-Ii
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 13:40:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEoGD-0000bI-A5
	for grub-devel@gnu.org; Thu, 11 Jun 2009 13:40:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEoG8-0000Sw-8f
	for grub-devel@gnu.org; Thu, 11 Jun 2009 13:40:20 -0400
Received: from [199.232.76.173] (port=56117 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEoG8-0000Sf-38
	for grub-devel@gnu.org; Thu, 11 Jun 2009 13:40:16 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:60451)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MEoG7-0006xA-HK
	for grub-devel@gnu.org; Thu, 11 Jun 2009 13:40:15 -0400
Received: by fxm17 with SMTP id 17so2318598fxm.42
	for <grub-devel@gnu.org>; Thu, 11 Jun 2009 10:40:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=wx0fvjM5XXT9XGQLofVqYhy30PuyjIIYOIvZK+rV5W0=;
	b=nuWQC4dtzdYREbYJu21DaxKRHc97tBuzt44Y/LAN+a/oktRNn8hT3vNYYsXXEXS85d
	aGNf44KpM92pN5eCJtDuoY+i1fnwKjP6qCqMyx/aMcRqCeUx5vTc8fa494k4XWP/XVzY
	iFjHMyU7IVELPSxBK4cPQfA+vh+5AhnESCZQg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=DG1LgpmtAiYQZVvzuzHUpvC4TnfPOFSz28NmgZ1lmQzvtpGwv022+SJdry1E0dsggx
	hA0zYryosfUpaWIb25mni5OE1Y9ecvGTyPuI9oCMXVCiNyetrJRKIAHeVBxal4V1Ji7K
	Ptr2v7iikoIs+OeMP6AbssNJzLdJd/2aJr50M=
MIME-Version: 1.0
Received: by 10.204.59.12 with SMTP id j12mr2742435bkh.29.1244742014199; Thu, 
	11 Jun 2009 10:40:14 -0700 (PDT)
In-Reply-To: <1244741127.24612.19.camel@mj>
References: <1244741127.24612.19.camel@mj>
Date: Thu, 11 Jun 2009 19:40:14 +0200
Message-ID: <d7ead6de0906111040m3a82db0ai581482936ae64832@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Warning free build achieved for most platforms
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
X-List-Received-Date: Thu, 11 Jun 2009 17:40:21 -0000

Hello

On Thu, Jun 11, 2009 at 7:25 PM, Pavel Roskin<proski@gnu.org> wrote:
> Hello!
>
> As of now, GRUB builds without warnings for all platforms except
> i386-coreboot. =A0The build is done using gcc 4.4.0 for i386 and x86_64
> and gcc 4.3.3 for PowerPC and SPARC64.
>
It's not entirely true. If you compile under FreeBSD you see a bunch
of warnings coming from the code inside #ifdef __FreeBSD__. Similar
thing happens with Apple's toolchain. It includes warnings
specifically added with #warning to inform about missing not-critical
part of code.
> If we want to use -Werror, now it's the time. =A0In fact, it would be goo=
d
> for the coreboot code too, as its warnings are actually errors.
The problem with -Werror is that different compiling environments
generate different warnings. On gentoo we need either to remove nested
functions or use -Wno-nested-functions.
-Werror could benefit for better code but may happen to break
compilation on some platforms and will make #warning unusable. Such
#warning's are useful because they say the users of less popular
platforms how they can help grub.
I can fix the warnings with FreeBSD. I'll look again at the warnings
with Apple's toolchain but I would actually prefer not to enable
-Werror with Apple's cc because sometimes it generates strange
warnings
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


