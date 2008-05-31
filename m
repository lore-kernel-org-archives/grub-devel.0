Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2PuH-00050M-55
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 08:09:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2PuE-0004zW-83
	for grub-devel@gnu.org; Sat, 31 May 2008 08:09:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2PuD-0004zI-Os
	for grub-devel@gnu.org; Sat, 31 May 2008 08:09:53 -0400
Received: from [199.232.76.173] (port=52539 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2PuC-0004zF-UR
	for grub-devel@gnu.org; Sat, 31 May 2008 08:09:52 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:41700)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K2PuC-0005M6-0s
	for grub-devel@gnu.org; Sat, 31 May 2008 08:09:52 -0400
Received: by ti-out-0910.google.com with SMTP id u5so120420tia.10
	for <grub-devel@gnu.org>; Sat, 31 May 2008 05:09:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=LS61jqkkpafA2Mq+fw/3DpbvtZyeanSaBhrpl3R8nks=;
	b=cjCg17Zb3oBFwvyAXfgz+teD8OszPcYt24RDOKEvHWomTp299utF+YD7CT7UxUNjlbeVsuQsdlFzSerEMcmCf/uJdb4ZJXUY5rqV58S72R6ECuVvhAYkUtrbU/XXgn01EAgNCNx9c7/CG0FUS/G0XzjZ48LoCVTwREXYwE+zJtY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=GOmFD14GQJD7nTBP31QerVVwAf8Yx6UDSM/jcULrgruc9U6r/s+45UG7FA3riJx2hNA/B9+Cw8KAW5sNpJX1SkM5ecCCVRzaj3nXTRYei+NbfboaOk3sxF9jFluJTDPAuDcdOTw9nkuYttpHeN59h9uR6Ur4FPwc2Dfjt+Y6m+c=
Received: by 10.110.53.14 with SMTP id b14mr915587tia.8.1212235790389;
	Sat, 31 May 2008 05:09:50 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 31 May 2008 05:09:50 -0700 (PDT)
Message-ID: <ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
Date: Sat, 31 May 2008 20:09:50 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080531113901.GA20946@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<20080531101042.GF6619@thorin>
	<ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
	<20080531113901.GA20946@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Environment block support for grub2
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
X-List-Received-Date: Sat, 31 May 2008 12:09:54 -0000

On Sat, May 31, 2008 at 7:39 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> I think the method is sound;  what I'm complaining about (and it's not
> something specific to your patch) is that we're referring to two different
> things by the same name ("root"), and even put them in the same variable.
>
> In the initialization phase, "root" is the device that contains our GRUB
> directory.
>
> Afterwards, "root" is the device we're currently accessing (be it for loading
> fonts, backgrounds, Linux images, whatever).
>
> If "root" means "just a placeholder for whatever device we're acessing at the
> moment", then it would make sense, but in our code (i.e. in the names we're
> giving to commands and functions) it's assumed to mean "the device containing
> /boot/grub".
>
> So what do we want to do with this?  Should we have different variables for
> each thing (and in that case, is "root" for initial stage or for grub.cfg)
> or should we use "root" as a placeholder for any path reference, and adjust
> our function names etc to reflect that?

root is used in loaders as well, we shouldn't change its name. We
could use another variable to store the root device at initial stage,
it could actually be useful as it always points to the boot media.
Perhaps we can name it "boot". What's your idea ?

-- 
Bean


