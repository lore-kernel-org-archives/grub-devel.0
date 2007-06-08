Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HwWLq-0000MH-O0
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2007 00:45:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HwWLn-0000Ll-FT
	for grub-devel@gnu.org; Fri, 08 Jun 2007 00:45:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HwWLm-0000LW-13
	for grub-devel@gnu.org; Fri, 08 Jun 2007 00:45:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HwWLl-0000LT-P1
	for grub-devel@gnu.org; Fri, 08 Jun 2007 00:45:25 -0400
Received: from ug-out-1314.google.com ([66.249.92.172])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HwWLl-0004cc-44
	for grub-devel@gnu.org; Fri, 08 Jun 2007 00:45:25 -0400
Received: by ug-out-1314.google.com with SMTP id 34so946567ugf
	for <grub-devel@gnu.org>; Thu, 07 Jun 2007 21:45:24 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Ur2UmZa7JaqD6NBHUISGn4PyjRUOTqOjV57ydTSzjvkX+zLPBlko8Zd/bRiQSkEa7AzKZzCoZ3MiyPBvezpiT89A5j+ryobT7sVbfcQtmdA/ntd3BcJZ7Q+e2YJ8Nhm2RMIwzCUFaXQZOhu5TzaxxHmAQD8Eqtm7ILa71GA+BZM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Mc3LbtLqwo3Ey0Z1UEPu3eid9U+ZnXPWZYaiqBpqwGttHU6hkiBszshRfWwDw+v44gsCYIIyxcTJkW2x0zTk63vmYtZ2OCp32m7/4VtYYGc4jN+C14gWemy8/+7/t1zBV99mgOlHSBHjhP0EB4kIZFNloIxNRRvRpvGGHRsJh20=
Received: by 10.78.201.10 with SMTP id y10mr1028147huf.1181277923863;
	Thu, 07 Jun 2007 21:45:23 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Thu, 7 Jun 2007 21:45:23 -0700 (PDT)
Message-ID: <8c0c43de0706072145k4041322u6e4c9bf5c581b84b@mail.gmail.com>
Date: Fri, 8 Jun 2007 00:45:23 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <466871EC.7010606@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <200706041604.l54G4p0v029961@correoredir01.dinaserver.com>
	<46659E30.90808@raulete.net>
	<8c0c43de0706071125y5b52c221ga3d423de823c82d5@mail.gmail.com>
	<466871EC.7010606@nic.fi>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: GSoC: CD-ROM booting options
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
X-List-Received-Date: Fri, 08 Jun 2007 04:45:27 -0000

That's what I plan on doing... I want to write a module that for now
just allows me to test various int 13h calls, look at their return
values and get a general idea of how things work.

Thanks for the idea Vesa!


Cheers!

On 07/06/07, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrote:
> Alex Roman wrote:
> > On 05/06/07, adrian15 <adrian15@raulete.net> wrote:
> >> GRUB 2 needs to support both cases, but I prefer to see something not
> >> present in GRUB Legacy implemented in GRUB 2 first.
> >
> > Good point... In any case there's some commonality between the two
> > cases and for now I'm working to see if I can read some ElTorito data
> > structures from a bootable CD... Which brings me to the question:
> >
> > Is it possible to call int 13h functions from a GRUB2 module? If yes,
> > what is the (preferred?) way to do it?
>
> You need to add new kernel thunk(s) to grub2/kern/i386/pc/startup.S and
> then make them jump to 16b real mode and then return back to protected
> mode. There are lots of examples in that file. Then make proper include
> file for your calls (most likely you can add it to existing one in this
> include file grub2/include/grub/i386/pc/biosdisk.h).
>
> I would suggest to make testing command that accesses those kernel
> thunks. This way it is easier to test out those API calls.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Alex Roman <alex.roman@gmail.com>


